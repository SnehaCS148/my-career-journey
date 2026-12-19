# 😂 Chapter 07 — Conditional Statements & Decision Making

### ☕ Java Programming Internship — Day 07

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Practical Developer  
**Mission:** Teach Java how to make decisions.

---

# 🎬 1. Welcome to Your New Internship Task!

Imagine tum ek software company mein internship kar rahe ho.

Your senior developer gives you a task:

> "We are developing a Student Result Management System. The application must automatically calculate grades based on students' marks."

Tum laptop open karte ho. 💻

**Senior:** Can you make Java decide whether a student has passed?

**You:** Yes, sir! 😎

**Senior:** What if the student scores 95?

**You:** Grade A!

**Senior:** What if the student scores 30?

**You:** Fail!

**Senior:** What if the student scores 65?

**You:** Grade B?

**Senior:** Good. Now implement it.

**You:** Sir, Java ko kaise pata chalega ki 95 par A aur 30 par Fail dena hai?

**Senior:** That's exactly what you will learn today! 😂

### 🎯 Today's Learning Objectives

By the end of this chapter, you should understand:

1. What decision-making means in programming.
2. Conditional statements.
3. `if` statement.
4. `if-else` statement.
5. `else-if` ladder.
6. Nested `if`.
7. `switch` statement.
8. Modern switch expressions.
9. `break` and `continue`.
10. Nested conditions and logical operators.
11. Common decision-making bugs.
12. How to build a Student Grade Management System.

---

# 🧸 2. What Is Decision Making?

Imagine your mother says:

"If it is raining, take an umbrella."

Now you check the weather.

- Raining? Take umbrella. ☔
- Not raining? No umbrella needed. 🌞

You are making a decision based on a condition.

Programming works similarly.

### Definition

Decision making in programming is the process of selecting a particular execution path based on whether a specified condition evaluates to true or false.

Simple language:

**Condition check karo → Result dekho → Uske according action perform karo.**

### How Java Makes Decisions

```text
          START
            |
            ▼
      Check Condition
            |
       ┌────┴────┐
       |         |
      TRUE      FALSE
       |         |
       ▼         ▼
   Action A   Action B
       |         |
       └────┬────┘
            |
            ▼
           END
```

### Example

```java
int age = 20;

if (age >= 18) {

    System.out.println("You can vote.");

}
```

Output:

```text
You can vote.
```

Why?

Because:

```java
20 >= 18
```

is `true`.

Therefore, Java executes the statement inside the `if` block.

### Important Concept

Java conditions must produce a boolean result:

```java
true
```

or

```java
false
```

Unlike some other languages, Java does not treat integers such as `0` or `1` as boolean conditions.

---

# 🚦 3. The if Statement — First Decision Maker

Imagine a robot standing outside a school.

Its instruction:

"If the school gate is open, enter."

The robot checks the condition.

If true → Enter.

If false → Do nothing.

This is exactly how the `if` statement works.

### Definition

The `if` statement executes a block of code only when its condition evaluates to true.

### Syntax

```java
if (condition) {

    // Code executes when condition is true

}
```

### Example 1 — Check Age

```java
public class Main {

    public static void main(String[] args) {

        int age = 20;

        if (age >= 18) {

            System.out.println("You are eligible to vote.");

        }

    }

}
```

Output:

```text
You are eligible to vote.
```

### Dry Run

| Step | Operation | Result |
|---|---|---|
| 1 | `age = 20` | 20 |
| 2 | `age >= 18` | true |
| 3 | Enter if block | Yes |
| 4 | Print message | Executed |

### Example 2 — Check Student Marks

```java
public class Main {

    public static void main(String[] args) {

        int marks = 95;

        if (marks >= 90) {

            System.out.println("Excellent Performance!");

        }

    }

}
```

Output:

```text
Excellent Performance!
```

### What If Condition Is False?

```java
int marks = 50;

if (marks >= 90) {

    System.out.println("Excellent Performance!");

}
```

Output:

```text
```

Nothing is printed.

Why?

Because the condition is false, so Java skips the entire block.

### 🧠 Internship Practice

Create a program that checks whether:

- A user has sufficient account balance.
- A student has scored at least 40 marks.
- A product is in stock.
- A person is old enough to register.

---

# 🚦 4. The if-else Statement — Two Choices

Now imagine the school gate robot.

Its instructions:

- If gate is open → Enter.
- Otherwise → Wait outside.

There are two possible paths.

This is where `if-else` comes in.

### Definition

The `if-else` statement executes one block when the condition is true and another block when the condition is false.

### Syntax

```java
if (condition) {

    // Executes when condition is true

} else {

    // Executes when condition is false

}
```

### Example — Pass or Fail

```java
public class Main {

    public static void main(String[] args) {

        int marks = 35;

        if (marks >= 40) {

            System.out.println("PASS");

        } else {

            System.out.println("FAIL");

        }

    }

}
```

Output:

```text
FAIL
```

### Dry Run

```text
marks = 35

Condition:
35 >= 40

Result:
false

Therefore:
Execute ELSE block.
```

### Another Example — Even or Odd

```java
public class Main {

    public static void main(String[] args) {

        int number = 7;

        if (number % 2 == 0) {

            System.out.println("Even Number");

        } else {

            System.out.println("Odd Number");

        }

    }

}
```

Output:

```text
Odd Number
```

### Real-World Applications

- Login success/failure.
- Payment success/failure.
- Account active/inactive.
- Student pass/fail.
- Product available/unavailable.

### 🧠 Developer Tip

Use `if-else` when exactly one of two alternative paths should execute.

---

# 🪜 5. The else-if Ladder — Multiple Decisions

Now things become interesting! 😂

Imagine a teacher gives grades according to marks.

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| 40–59 | E |
| Below 40 | Fail |

There are multiple possibilities.

Using many separate `if` statements is not the best solution because several conditions might execute independently.

We need an `else-if` ladder.

### Definition

An else-if ladder is a decision-making structure that checks multiple conditions in sequence and executes the first block whose condition evaluates to true.

### Syntax

```java
if (condition1) {

    // Code 1

} else if (condition2) {

    // Code 2

} else if (condition3) {

    // Code 3

} else {

    // Default code

}
```

### Example — Student Grade Calculator

```java
public class Main {

    public static void main(String[] args) {

        int marks = 85;

        if (marks >= 90) {

            System.out.println("Grade A");

        } else if (marks >= 80) {

            System.out.println("Grade B");

        } else if (marks >= 70) {

            System.out.println("Grade C");

        } else if (marks >= 60) {

            System.out.println("Grade D");

        } else if (marks >= 40) {

            System.out.println("Grade E");

        } else {

            System.out.println("Fail");

        }

    }

}
```

Output:

```text
Grade B
```

### How Does Java Execute It?

Our marks:

```java
int marks = 85;
```

Java checks:

| Condition | Result |
|---|---|
| `marks >= 90` | false |
| `marks >= 80` | true |
| `marks >= 70` | Not checked |
| `marks >= 60` | Not checked |
| `marks >= 40` | Not checked |

Why?

Because Java found the first true condition.

It executes that block and skips the remaining ladder.

### Visual Flowchart

```text
             START
               |
               ▼
          marks >= 90?
           /       \
         YES        NO
          |          |
          ▼          ▼
       Grade A   marks >= 80?
                   /      \
                 YES       NO
                  |         |
                  ▼         ▼
               Grade B  marks >= 70?
                           /      \
                         YES       NO
                          |         |
                          ▼         ▼
                       Grade C   Continue
```

The same process continues for the remaining conditions.

### ⚠️ Very Important: Condition Ordering

Incorrect:

```java
if (marks >= 40) {

    System.out.println("Grade E");

} else if (marks >= 90) {

    System.out.println("Grade A");

}
```

For marks = 95, Java prints:

```text
Grade E
```

Why?

Because 95 is already greater than 40.

Java executes the first true condition.

Correct:

```java
if (marks >= 90) {

    System.out.println("Grade A");

} else if (marks >= 40) {

    System.out.println("Grade E");

}
```

### Professional Rule

When using range-based conditions, arrange them carefully so that more specific or higher-priority conditions are not accidentally hidden by broader conditions.

---

# 🪆 6. Nested if — An if Inside Another if

Imagine a school has an admission system.

The school checks:

1. Is the student registered?
2. If registered, are their documents verified?
3. If verified, allow admission.

One decision is inside another decision.

This is called nested `if`.

### Definition

A nested if statement is an if statement placed inside another if or else block.

### Syntax

```java
if (condition1) {

    if (condition2) {

        // Code executes if both conditions are true

    }

}
```

### Example — Admission Eligibility

```java
public class Main {

    public static void main(String[] args) {

        boolean registered = true;

        boolean documentsVerified = true;

        if (registered) {

            System.out.println("Registration Successful");

            if (documentsVerified) {

                System.out.println("Admission Approved");

            } else {

                System.out.println("Document Verification Pending");

            }

        } else {

            System.out.println("Please Register First");

        }

    }

}
```

Output:

```text
Registration Successful
Admission Approved
```

### Dry Run

| Step | Condition | Result |
|---|---|---|
| 1 | `registered` | true |
| 2 | Enter outer if | Yes |
| 3 | `documentsVerified` | true |
| 4 | Enter inner if | Yes |
| 5 | Print admission message | Executed |

### Real-World Applications

Nested conditions are useful in:

- Multi-step login validation.
- Admission systems.
- Payment authorization.
- Access-control systems.
- Form validation.

### ⚠️ Professional Warning

Avoid unnecessarily deep nesting.

Too many nested conditions make code difficult to understand and maintain.

For complex business rules, consider guard clauses, helper methods or other clearer structures.

---

# 🎮 7. switch Statement — Multiple Choices, One Selector

Imagine tumhare phone mein settings menu hai.

You select:

1. Wi-Fi.
2. Bluetooth.
3. Display.
4. Sound.

Each selection performs a different operation.

The `switch` statement is useful when one expression is compared against multiple possible values.

### Definition

The switch statement selects one execution path based on the value of a selector expression.

### Syntax

```java
switch (expression) {

    case value1:

        // Code

        break;

    case value2:

        // Code

        break;

    default:

        // Default code

}
```

### Example — Day Selection

```java
public class Main {

    public static void main(String[] args) {

        int day = 3;

        switch (day) {

            case 1:
                System.out.println("Monday");
                break;

            case 2:
                System.out.println("Tuesday");
                break;

            case 3:
                System.out.println("Wednesday");
                break;

            case 4:
                System.out.println("Thursday");
                break;

            case 5:
                System.out.println("Friday");
                break;

            default:
                System.out.println("Invalid Day");

        }

    }

}
```

Output:

```text
Wednesday
```

### How Does It Work?

Java checks the selector:

```java
day = 3;
```

It matches:

```java
case 3:
```

Then executes:

```java
System.out.println("Wednesday");
```

After that, `break` exits the switch statement.

### What Is break?

Imagine a school assembly.

Teacher says:

"Once your class has been announced, leave the assembly line."

`break` stops execution of the current switch or loop.

In a traditional switch statement, it prevents execution from falling through into subsequent case labels.

### What Happens Without break?

```java
int day = 2;

switch (day) {

    case 1:
        System.out.println("Monday");

    case 2:
        System.out.println("Tuesday");

    case 3:
        System.out.println("Wednesday");

    default:
        System.out.println("Invalid");

}
```

Output:

```text
Tuesday
Wednesday
Invalid
```

This is called **fall-through**.

Once Java enters `case 2`, it continues executing subsequent statements until it reaches a suitable exit point or the end of the switch.

### ⚠️ Important

Fall-through can be intentional, but accidental fall-through is a common bug.

Use `break` when you want to exit a traditional switch case.

---

# 🧩 8. Multiple Case Labels

Sometimes different values should perform the same operation.

Example:

Monday to Friday → Working Day.

Saturday and Sunday → Weekend.

### Traditional Switch

```java
int day = 6;

switch (day) {

    case 1:
    case 2:
    case 3:
    case 4:
    case 5:

        System.out.println("Working Day");
        break;

    case 6:
    case 7:

        System.out.println("Weekend");
        break;

    default:

        System.out.println("Invalid Day");

}
```

Output:

```text
Weekend
```

### Modern Switch Label Syntax

Modern Java supports comma-separated case labels.

```java
int day = 6;

switch (day) {

    case 1, 2, 3, 4, 5 -> System.out.println("Working Day");

    case 6, 7 -> System.out.println("Weekend");

    default -> System.out.println("Invalid Day");

}
```

This syntax is available in modern Java versions.

It avoids traditional fall-through between arrow-style cases.

---

# 🚀 9. Modern Switch Expressions

Now let's learn something used in modern Java development.

Traditional switch statements execute statements.

Modern switch expressions can also produce a value.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int day = 3;

        String result = switch (day) {

            case 1 -> "Monday";

            case 2 -> "Tuesday";

            case 3 -> "Wednesday";

            case 4 -> "Thursday";

            case 5 -> "Friday";

            default -> "Weekend or Invalid Day";

        };

        System.out.println(result);

    }

}
```

Output:

```text
Wednesday
```

### Why Is This Useful?

Instead of declaring a variable and assigning it separately in every case, the switch expression directly returns a value.

### Using yield

For multiple statements inside a switch expression, use `yield` to produce the value.

```java
int marks = 85;

String grade = switch (marks / 10) {

    case 10, 9 -> "A";

    case 8 -> "B";

    case 7 -> "C";

    case 6 -> "D";

    case 5, 4 -> "E";

    default -> {

        System.out.println("Below passing range");

        yield "Fail";

    }

};

System.out.println(grade);
```

Output:

```text
B
```

### Important Version Note

- Traditional switch statements have been available since early Java.
- Switch expressions became a permanent language feature in Java 14.
- Arrow-style switch labels are part of modern switch syntax.
- Pattern matching in switch is a separate advanced feature and became permanent in Java 21.

For now, master traditional switch and modern switch expressions first.

---

# 🔄 10. break and continue — Control the Flow

These two statements are extremely important in loops.

Imagine you are searching for your name in a list of 100 students.

Once you find your name, you don't need to continue searching.

That is where `break` helps.

Now imagine you want to skip absent students and continue checking the remaining students.

That is where `continue` helps.

## 10.1 break Statement

### Definition

The `break` statement immediately terminates the nearest enclosing loop or switch statement.

Example:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

            if (i == 3) {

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
```

When `i` becomes 3, Java executes `break`.

The loop stops immediately.

## 10.2 continue Statement

### Definition

The `continue` statement skips the remaining statements in the current loop iteration and proceeds with the next iteration.

Example:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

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

When `i` becomes 3, Java skips the print statement for that iteration.

The loop continues.

### break vs continue

| Feature | break | continue |
|---|---|---|
| Purpose | Terminates the nearest loop or switch | Skips current loop iteration |
| Loop behavior | Stops | Continues with next iteration |
| Used in switch | Yes | No |
| Used in loops | Yes | Yes |

### Real-Life Example

Imagine a shopping cart containing 5 products.

- `break`: Stop processing the entire cart.
- `continue`: Skip one invalid product and process the next one.

### Important

A labeled `break` or `continue` can affect an enclosing labeled statement, but that is an advanced topic. We will focus on ordinary usage first.

---

# 🧠 11. Combining Conditions With Logical Operators

Remember Chapter 06?

We learned:

- `&&`
- `||`
- `!`

Now we will use them inside conditional statements.

### Example — Login System

Requirements:

A user can log in if:

- Username is correct.
- Password is correct.
- Account is active.

```java
public class Main {

    public static void main(String[] args) {

        boolean usernameCorrect = true;

        boolean passwordCorrect = true;

        boolean accountActive = true;

        if (usernameCorrect && passwordCorrect && accountActive) {

            System.out.println("Login Successful");

        } else {

            System.out.println("Login Failed");

        }

    }

}
```

Output:

```text
Login Successful
```

### Example — Special Access

A user can access a resource if:

- They are an administrator OR
- They have special permission.

```java
boolean isAdmin = false;

boolean hasPermission = true;

if (isAdmin || hasPermission) {

    System.out.println("Access Granted");

} else {

    System.out.println("Access Denied");

}
```

Output:

```text
Access Granted
```

### Example — NOT Operator

```java
boolean isBlocked = false;

if (!isBlocked) {

    System.out.println("Account Active");

}
```

Output:

```text
Account Active
```

### 🧠 Engineering Lesson

Conditional statements and logical operators work together to implement business rules.

This is one of the most common patterns in backend development.

---

# ⚠️ 12. Common Conditional Statement Mistakes

Let's debug some beginner mistakes.

## Bug 01 — Using = Instead of ==

Incorrect:

```java
int age = 20;

if (age = 18) {

    System.out.println("Eligible");

}
```

Compilation error.

Why?

`=` is assignment, and Java expects a boolean condition inside `if`.

Correct:

```java
if (age == 18) {

    System.out.println("Eligible");

}
```

## Bug 02 — Semicolon After if

Incorrect:

```java
int marks = 90;

if (marks >= 40);

{

    System.out.println("Pass");

}
```

Output:

```text
Pass
```

The semicolon creates an empty `if` statement.

The following block is independent and executes normally.

Correct:

```java
if (marks >= 40) {

    System.out.println("Pass");

}
```

## Bug 03 — Wrong Condition Ordering

Incorrect:

```java
int marks = 95;

if (marks >= 40) {

    System.out.println("Pass");

} else if (marks >= 90) {

    System.out.println("Grade A");

}
```

The Grade A condition is never reached for 95.

Correct:

```java
if (marks >= 90) {

    System.out.println("Grade A");

} else if (marks >= 40) {

    System.out.println("Pass");

}
```

## Bug 04 — Missing Braces

Consider:

```java
if (marks >= 40)
    System.out.println("Pass");

    System.out.println("Congratulations");
```

Only the first statement belongs to the `if`.

The second statement executes regardless of the condition.

Professional practice: use braces consistently, even for one-line blocks.

## Bug 05 — Invalid Range Logic

Incorrect:

```java
if (marks >= 40 || marks <= 100) {

    System.out.println("Valid Marks");

}
```

This condition is true for almost every integer because a value generally satisfies at least one side.

Correct:

```java
if (marks >= 40 && marks <= 100) {

    System.out.println("Valid Marks");

}
```

For a valid marks range from 0 to 100:

```java
if (marks >= 0 && marks <= 100) {

    System.out.println("Valid Marks");

} else {

    System.out.println("Invalid Marks");

}
```

---

# 🧪 13. Practical Internship Lab — Student Grade Management System

Your senior developer now gives you a proper task.

### Project Requirement

Build a Student Grade Management System.

The program must:

1. Accept a student's marks.
2. Validate the marks.
3. Calculate the grade.
4. Display pass or fail.
5. Display an appropriate performance message.

### Step 1 — Create Main.java

### Step 2 — Implement the Code

```java
public class Main {

    public static void main(String[] args) {

        int marks = 85;

        if (marks < 0 || marks > 100) {

            System.out.println("Invalid Marks");

        } else if (marks >= 90) {

            System.out.println("Grade A");

            System.out.println("Excellent Performance!");

        } else if (marks >= 80) {

            System.out.println("Grade B");

            System.out.println("Very Good Performance!");

        } else if (marks >= 70) {

            System.out.println("Grade C");

            System.out.println("Good Performance!");

        } else if (marks >= 60) {

            System.out.println("Grade D");

            System.out.println("Average Performance!");

        } else if (marks >= 40) {

            System.out.println("Grade E");

            System.out.println("You Passed!");

        } else {

            System.out.println("FAIL");

            System.out.println("Better Luck Next Time!");

        }

    }

}
```

### Expected Output

```text
Grade B
Very Good Performance!
```

### Step 3 — Test Multiple Cases

| Marks | Expected Result |
|---:|---|
| -5 | Invalid Marks |
| 0 | FAIL |
| 39 | FAIL |
| 40 | Grade E |
| 59 | Grade E |
| 60 | Grade D |
| 70 | Grade C |
| 80 | Grade B |
| 90 | Grade A |
| 100 | Grade A |
| 105 | Invalid Marks |

### Step 4 — Engineering Review

Ask yourself:

- What happens if marks are negative?
- What happens if marks exceed 100?
- What happens exactly at 40?
- What happens exactly at 90?
- Does every valid input produce exactly one grade?

These are called boundary-value checks.

A professional developer tests boundary values because bugs often hide at the edges of conditions.

---

# 🏢 14. Industry Reality Check

## 🧪 Hypothetical Scenario — Banking Application Incorrectly Blocks Customers

Imagine your company develops a banking application.

The application should allow transactions if:

- The account is active.
- The customer is authenticated.
- The transaction amount is valid.

A developer writes:

```java
boolean accountActive = true;

boolean authenticated = true;

double amount = 5000;

if (accountActive || authenticated && amount > 0) {

    System.out.println("Transaction Allowed");

} else {

    System.out.println("Transaction Rejected");

}
```

The code compiles.

But there is a problem.

### 🔍 Step 1 — Identify the Business Rule

The requirement says all three conditions must be true.

Correct logical requirement:

```text
Account Active
AND
Authenticated
AND
Valid Amount
```

### 🔍 Step 2 — Find the Root Cause

The developer used:

```java
||
```

instead of:

```java
&&
```

Also, `&&` has higher precedence than `||`.

The original expression is grouped as:

```java
accountActive || (authenticated && amount > 0)
```

This can allow a transaction merely because the account is active, even if authentication fails.

### 🛠️ Step 3 — Correct the Code

```java
boolean accountActive = true;

boolean authenticated = true;

double amount = 5000;

if (accountActive && authenticated && amount > 0) {

    System.out.println("Transaction Allowed");

} else {

    System.out.println("Transaction Rejected");

}
```

### 🧪 Step 4 — Test Cases

| Account Active | Authenticated | Amount | Expected |
|---|---|---:|---|
| true | true | 5000 | Allowed |
| true | false | 5000 | Rejected |
| false | true | 5000 | Rejected |
| true | true | -100 | Rejected |
| false | false | 5000 | Rejected |

### Step 5 — Production Engineering Considerations

A real banking system needs much more than an `if` statement.

It must also consider:

- Secure authentication.
- Authorization.
- Transaction consistency.
- Concurrent transactions.
- Account balances.
- Audit logs.
- Fraud detection.
- Error handling.

### 💼 Career Connection

Decision-making logic is used in:

- Banking systems.
- E-commerce applications.
- Android applications.
- Authentication systems.
- Student management software.
- Backend APIs.
- Operating-system services.

A single incorrect condition can become a serious production bug.

---

# 🧰 15. Professional Coding Practices

### Rule 01 — Use Meaningful Boolean Variables

Less readable:

```java
if (a && b && c) {

    System.out.println("Approved");

}
```

Better:

```java
boolean isRegistered = true;

boolean documentsVerified = true;

boolean paymentCompleted = true;

if (isRegistered && documentsVerified && paymentCompleted) {

    System.out.println("Approved");

}
```

### Rule 02 — Use Braces

Prefer:

```java
if (marks >= 40) {

    System.out.println("Pass");

}
```

Even when the block contains only one statement.

### Rule 03 — Avoid Deep Nesting

Instead of putting too many conditions inside each other, consider guard clauses.

Example:

```java
int marks = 85;

if (marks < 0 || marks > 100) {

    System.out.println("Invalid Marks");

    return;

}

if (marks >= 40) {

    System.out.println("Pass");

} else {

    System.out.println("Fail");

}
```

The `return` statement exits the current method.

### Rule 04 — Validate User Input

Never assume that user input is always valid.

Check:

- Negative values.
- Values beyond allowed limits.
- Missing values.
- Unexpected input types.

### Rule 05 — Keep Business Rules Clear

Don't write complicated conditions without explaining what they mean.

Use meaningful variables and helper methods when necessary.

---

# 🧪 16. Testing Your Decision-Making Logic

A developer must not test only the happy path.

Imagine your grade calculator works perfectly for marks = 90.

Does that mean the application is correct?

No!

You should test multiple scenarios.

### Testing Categories

| Testing Type | Example |
|---|---|
| Normal test | Marks = 75 |
| Boundary test | Marks = 40 |
| Invalid input test | Marks = -10 |
| Upper boundary | Marks = 100 |
| Out-of-range test | Marks = 120 |
| Logical test | Account inactive |

### Example Test Matrix

For a condition:

```java
if (marks >= 40 && marks <= 100)
```

| Marks | First Condition | Second Condition | Final Result |
|---:|---|---|---|
| -1 | false | true | false |
| 0 | false | true | false |
| 39 | false | true | false |
| 40 | true | true | true |
| 75 | true | true | true |
| 100 | true | true | true |
| 101 | true | false | false |

### Developer Lesson

A correct program is not just one that works for one input.

It should behave correctly across the entire valid input range and reject invalid inputs appropriately.

---

# 🎓 17. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define decision-making statements in Java.
2. What is an if statement?
3. Define if-else statement.
4. What is an else-if ladder?
5. Define nested if.
6. What is a switch statement?
7. What is the purpose of break?
8. Differentiate between break and continue.
9. What is the default case in switch?
10. What is a switch expression?

## Important 5-Mark Questions

1. Explain if and if-else statements with examples.
2. Explain the else-if ladder.
3. Explain nested if with an example.
4. Explain switch statement with syntax and example.
5. Differentiate between if-else ladder and switch.
6. Explain break and continue statements.
7. Explain modern switch expressions.

## Important 10-Mark Questions

1. Explain various decision-making statements in Java with suitable examples.
2. Explain if, if-else, nested if and else-if ladder.
3. Explain switch statement with syntax, flowchart and example.
4. Differentiate between switch and if-else ladder.
5. Write a Java program to calculate student grades using conditional statements.
6. Explain break and continue with suitable examples.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark question about decision-making statements, use:

1. Introduction.
2. Definition.
3. Classification.
4. Syntax of each statement.
5. Flowchart.
6. Java program.
7. Output.
8. Comparison table.
9. Applications.

Always include a program and explain its output.

---

# 🧩 18. Internship Assignments

Now your practical evaluation begins.

Try to implement these independently.

## 🟢 Assignment 01 — Beginner

### Task: Positive, Negative or Zero Checker

Build a program that checks whether a number is:

- Positive.
- Negative.
- Zero.

Requirements:

- Use `if`.
- Use `else-if`.
- Use `else`.
- Test at least five different values.

Skills tested:

- Basic conditions.
- Relational operators.
- Decision-making flow.

## 🟡 Assignment 02 — Intermediate

### Task: ATM Menu System

Create a simple ATM menu.

Options:

1. Check Balance.
2. Deposit Money.
3. Withdraw Money.
4. Exit.

Use:

- `switch`.
- `if-else`.
- Arithmetic operators.
- Input validation.

Suggested rules:

- Initial balance: ₹10,000.
- Deposit amount must be positive.
- Withdrawal must not exceed available balance.
- Invalid menu choices must display an error.

Skills tested:

- Switch statements.
- Nested conditions.
- Business rules.
- Input validation.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Student Result Management System

Build a complete student grading application.

Requirements:

1. Accept marks for five subjects.
2. Validate every subject's marks between 0 and 100.
3. Calculate total marks.
4. Calculate percentage.
5. Determine pass or fail.
6. If the student fails any subject, show the failed subjects.
7. Assign an overall grade.
8. Display a performance message.
9. Handle invalid input.
10. Test boundary values.

Suggested grading policy:

| Percentage | Grade |
|---|---|
| 90–100 | A |
| 80–89.99 | B |
| 70–79.99 | C |
| 60–69.99 | D |
| 40–59.99 | E |
| Below 40 | Fail |

For this assignment, define clearly whether passing requires at least 40 in every subject.

Skills tested:

- Conditional statements.
- Logical operators.
- Arithmetic.
- Input validation.
- Business logic.
- Testing.
- Program design.

---

# 🧠 19. Final Knowledge Check

Try answering without looking at the chapter.

1. What is decision making in programming?
2. What is the purpose of an if statement?
3. Differentiate between if and if-else.
4. What is an else-if ladder?
5. Why does condition ordering matter?
6. What is nested if?
7. Explain switch statement.
8. What is fall-through?
9. What is the purpose of break?
10. What is the difference between break and continue?
11. What is a switch expression?
12. What is the purpose of yield?
13. Why should developers validate user input?
14. What are boundary-value tests?
15. Why should deep nesting be avoided?

---

# 🏁 20. Internship Day 07 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| if | Execute code conditionally |
| if-else | Handle two alternative paths |
| else-if | Handle multiple conditions |
| Nested if | Implement dependent decisions |
| switch | Handle multiple selector values |
| Switch expressions | Produce values from switch |
| break | Exit a loop or switch |
| continue | Skip a loop iteration |
| Logical conditions | Combine multiple requirements |
| Validation | Reject invalid input |
| Debugging | Find incorrect conditions |
| Testing | Verify boundary values |

---

# 🎉 Congratulations, Junior Java Developer!

Today you taught Java how to make decisions.

You learned:

- `if`
- `if-else`
- `else-if`
- Nested `if`
- `switch`
- Modern switch expressions
- `break`
- `continue`
- Logical conditions
- Input validation
- Boundary testing
- Real-world business logic

### 🏅 Remember This!

A computer doesn't make decisions like a human.

It follows the conditions and instructions written by the programmer.

**Your job as a developer is to translate real-world rules into correct, readable and testable program logic.**

That is software engineering. 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 08 — Loops, Nested Loops & Loop Control

Imagine tumhe 100 students ke names print karne hain.

Will you write:

```java
System.out.println("Student 1");

System.out.println("Student 2");

System.out.println("Student 3");
```

100 times?

NOOOOO! 😭😂

Java has a better solution.

In the next chapter, we will learn:

- `for` loop.
- `while` loop.
- `do-while` loop.
- Nested loops.
- Infinite loops.
- `break`.
- `continue`.
- Loop dry runs.
- Pattern printing.
- Practical automation tasks.

And we will build a Student Attendance Processing System.

**See you in Internship Day 08!** ☕💻
