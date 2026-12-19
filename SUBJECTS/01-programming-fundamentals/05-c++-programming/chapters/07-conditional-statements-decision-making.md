# 💻 Chapter 07 — Conditional Statements & Decision Making

> Teaching Programs to Think, Evaluate Conditions and Make Decisions 🧠⚡

---

# 🎯 1. Welcome to Decision-Making in C++!

Hey programmer! 👋💙

Ek simple situation imagine karo.

Tum ek Student Result Management System develop kar rahe ho.

Application ko student ke marks ke basis par result decide karna hai:

| Marks | Result |
|---|---|
| 90–100 | Excellent |
| 75–89 | Very Good |
| 60–74 | Good |
| 40–59 | Pass |
| Below 40 | Fail |

Ab socho, kya application har student ko same result de sakti hai?

Bilkul nahi!

Application ko marks check karne honge aur uske according decision lena hoga.

Programming mein isi concept ko **Decision Making** kehte hain.

## 🧠 Learning Outcomes

Is chapter ke end tak tum:

- Conditional statements ka purpose samajh paoge.
- `if` statement use kar paoge.
- `if-else` statements implement kar paoge.
- Nested `if` statements understand kar paoge.
- `else-if` ladder use kar paoge.
- Multiple conditions combine kar paoge.
- `switch` statement implement kar paoge.
- `break` and `default` ka role samajh paoge.
- Nested `switch` statements identify kar paoge.
- Input validation logic design kar paoge.
- Real-world decision-making programs implement kar paoge.

Chalo, computer ko decisions lena sikhate hain! 🚀

---

# 2. What Is Decision Making?

### Definition

Decision making is the process of selecting different execution paths based on whether specified conditions are true or false.

Simple language:

**Program kisi condition ko check karta hai aur uske result ke according decide karta hai ki kaunsa code execute hoga.**

Example:

```cpp
int age = 20;

if (age >= 18) {
    std::cout << "Eligible";
}
```

Yahan:

1. Program `age >= 18` check karta hai.
2. Condition true hai.
3. `if` block execute hota hai.
4. Output `Eligible` aata hai.

### Why Do We Need Decision Making?

Real applications ko different situations handle karni hoti hain.

| Application | Decision |
|---|---|
| ATM | Balance sufficient hai ya nahi? |
| Login System | Credentials valid hain ya nahi? |
| E-commerce | Discount applicable hai ya nahi? |
| Student Portal | Student pass hai ya fail? |
| Banking | Transaction allowed hai ya blocked? |
| Gaming | Player alive hai ya eliminated? |
| Android Application | Permission granted hai ya denied? |

Notice something?

Almost every useful application contains decision-making logic.

---

# 3. The `if` Statement

Let's begin with the simplest conditional statement.

### Definition

The `if` statement executes a block of code only when its condition evaluates to true.

### Syntax

```cpp
if (condition) {

    // Code executes when condition is true

}
```

### Example

```cpp
#include <iostream>

int main() {

    int age = 20;

    if (age >= 18) {

        std::cout << "You are eligible to vote.";

    }

    return 0;
}
```

### Output

```text
You are eligible to vote.
```

### Understanding the Execution

```text
          START
            |
            v
       Check age >= 18
            |
       +----+----+
       |         |
      TRUE      FALSE
       |         |
       v         |
  Execute if     |
    block        |
       |         |
       +----+----+
            |
            v
           END
```

Agar condition true hai, block execute hoga.

Agar condition false hai, block skip ho jayega.

### Experiment Time! 🔬

Change:

```cpp
int age = 20;
```

To:

```cpp
int age = 15;
```

Ab kya hoga?

Condition false ho jayegi, so `if` block execute nahi hoga.

No output.

### Practical Uses

- Checking minimum age.
- Validating account status.
- Checking available inventory.
- Testing whether a number is positive.
- Verifying application permissions.

---

# 4. The `if-else` Statement

Ab ek interesting problem solve karte hain.

Suppose a student has scored 32 marks.

Application ko decide karna hai:

- Marks 40 or above: Pass.
- Otherwise: Fail.

Sirf `if` use karoge toh false condition ke liye separate action define nahi hoga.

Yahan `if-else` useful hota hai.

### Definition

The `if-else` statement selects one of two execution paths based on a condition.

### Syntax

```cpp
if (condition) {

    // Executes when condition is true

}
else {

    // Executes when condition is false

}
```

### Example

```cpp
#include <iostream>

int main() {

    int marks = 32;

    if (marks >= 40) {

        std::cout << "PASS";

    }
    else {

        std::cout << "FAIL";

    }

    return 0;
}
```

### Output

```text
FAIL
```

### Flowchart

```text
             START
               |
               v
         Check marks >= 40
               |
          +----+----+
          |         |
         TRUE      FALSE
          |         |
          v         v
      Display    Display
       PASS       FAIL
          |         |
          +----+----+
               |
               v
              END
```

### Real-World Understanding

ATM application mein:

```cpp
if (balance >= withdrawalAmount) {

    std::cout << "Withdrawal Allowed";

}
else {

    std::cout << "Insufficient Balance";

}
```

Application situation ke according different actions perform karti hai.

### Important Point

`if-else` mein exactly one of the two branches executes.

Provided program execution reaches the conditional statement.

---

# 5. The `if-else-if` Ladder

Ab situation thodi complex karte hain. 😎

Imagine tum university grading system bana rahe ho.

| Percentage | Grade |
|---|---|
| 90 or above | A+ |
| 80–89 | A |
| 70–79 | B |
| 60–69 | C |
| 40–59 | D |
| Below 40 | F |

Ab sirf two branches sufficient nahi hain.

Humein multiple conditions check karni hongi.

Yahan `if-else-if` ladder use hoti hai.

### Syntax

```cpp
if (condition1) {

    // First condition true

}
else if (condition2) {

    // Second condition true

}
else if (condition3) {

    // Third condition true

}
else {

    // No previous condition was true

}
```

### Example — Grading System

```cpp
#include <iostream>

int main() {

    int marks = 85;

    if (marks >= 90) {

        std::cout << "Grade A+";

    }
    else if (marks >= 80) {

        std::cout << "Grade A";

    }
    else if (marks >= 70) {

        std::cout << "Grade B";

    }
    else if (marks >= 60) {

        std::cout << "Grade C";

    }
    else if (marks >= 40) {

        std::cout << "Grade D";

    }
    else {

        std::cout << "Grade F";

    }

    return 0;
}
```

### Output

```text
Grade A
```

### How Does It Work?

Program conditions ko top to bottom check karta hai.

```text
marks >= 90?  FALSE
       |
       v
marks >= 80?  TRUE
       |
       v
Display Grade A
       |
       v
Skip remaining branches
```

Once a condition is true, its corresponding block executes and the remaining branches of that chain are skipped.

### Important: Order Matters!

Consider this incorrect arrangement:

```cpp
if (marks >= 40) {

    std::cout << "Pass";

}
else if (marks >= 90) {

    std::cout << "Excellent";

}
```

Suppose:

```cpp
int marks = 95;
```

Output:

```text
Pass
```

Why?

Because `marks >= 40` is already true.

The second condition is never checked.

Correct arrangement:

```cpp
if (marks >= 90) {

    std::cout << "Excellent";

}
else if (marks >= 40) {

    std::cout << "Pass";

}
else {

    std::cout << "Fail";

}
```

**Engineering Lesson:** Conditions should be arranged according to their logical priority.

---

# 6. Nested `if` Statements

Now let's move to nested decision-making.

Imagine an application that allows a user to access a premium dashboard only when:

1. The user is logged in.
2. The account is verified.
3. The subscription is active.

We could combine conditions using `&&`.

But sometimes complex workflows are easier to represent through nested decisions.

### Definition

A nested `if` statement is an `if` statement placed inside another `if` or `else` block.

### Syntax

```cpp
if (condition1) {

    if (condition2) {

        // Executes when both conditions are true

    }

}
```

### Example

```cpp
#include <iostream>

int main() {

    bool isLoggedIn = true;
    bool isVerified = true;

    if (isLoggedIn) {

        std::cout << "Login Successful\n";

        if (isVerified) {

            std::cout << "Dashboard Access Granted";

        }

    }

    return 0;
}
```

### Output

```text
Login Successful
Dashboard Access Granted
```

### Flowchart

```text
             START
               |
               v
          Is Logged In?
               |
          +----+----+
          |         |
         TRUE      FALSE
          |
          v
       Is Verified?
          |
     +----+----+
     |         |
    TRUE      FALSE
     |         |
     v         v
  Grant     Verification
  Access       Required
     |         |
     +----+----+
          |
          v
         END
```

### What If Login Is False?

The inner `if` is never reached.

This is an important property of nested conditions.

### When Should You Use Nested `if`?

- Multi-step authentication.
- Permission checking.
- Complex validation.
- Workflow management.
- Game-state decisions.

### Nested `if` vs Logical AND

These two examples can express similar requirements:

Nested version:

```cpp
if (isLoggedIn) {

    if (isVerified) {

        std::cout << "Access Granted";

    }

}
```

Combined version:

```cpp
if (isLoggedIn && isVerified) {

    std::cout << "Access Granted";

}
```

Which one is better?

It depends on the workflow.

If you need different actions after the first condition, nested logic may be more suitable.

If you only need to check both conditions together, a combined condition is often simpler.

---

# 7. Multiple Conditions in Decision Making

Real applications rarely depend on only one condition.

Let's build a driving eligibility checker.

Requirements:

- Age must be at least 18.
- Applicant must have a valid license.

```cpp
#include <iostream>

int main() {

    int age = 20;
    bool hasLicense = true;

    if (age >= 18 && hasLicense) {

        std::cout << "Driving Allowed";

    }
    else {

        std::cout << "Driving Not Allowed";

    }

    return 0;
}
```

### Why `&&`?

Because both conditions must be true.

Now imagine an application that permits login through either:

- Email authentication.
- Google authentication.

```cpp
if (emailAuthenticated || googleAuthenticated) {

    std::cout << "Login Successful";

}
```

Here OR is appropriate because either authentication route is sufficient for the simplified example.

### Important Engineering Detail

Actual authentication systems need secure credential validation and server-side authorization.

A Boolean example demonstrates decision logic, not a complete authentication system.

---

# 8. The `switch` Statement

Ab ek different type of decision-making structure explore karte hain.

Suppose you're developing a calculator.

User selects:

```text
1. Addition
2. Subtraction
3. Multiplication
4. Division
```

You need to execute different code based on the selected menu option.

One approach is an `if-else-if` ladder.

But for selecting among discrete values, C++ provides the `switch` statement.

### Definition

The `switch` statement selects one execution path based on the value of an integral or enumeration expression.

### Syntax

```cpp
switch (expression) {

    case constant1:

        // Code

        break;

    case constant2:

        // Code

        break;

    default:

        // Default code

}
```

### Important Components

| Component | Purpose |
|---|---|
| `switch` | Selects based on expression value |
| `case` | Defines a possible matching value |
| `break` | Exits the switch statement |
| `default` | Handles unmatched values |

### Example — Day Selection

```cpp
#include <iostream>

int main() {

    int day = 3;

    switch (day) {

        case 1:
            std::cout << "Monday";
            break;

        case 2:
            std::cout << "Tuesday";
            break;

        case 3:
            std::cout << "Wednesday";
            break;

        case 4:
            std::cout << "Thursday";
            break;

        case 5:
            std::cout << "Friday";
            break;

        default:
            std::cout << "Invalid Day";

    }

    return 0;
}
```

### Output

```text
Wednesday
```

### How Does It Work?

1. Program evaluates `day`.
2. Its value is `3`.
3. The matching `case 3` is selected.
4. `Wednesday` is printed.
5. `break` exits the switch.

Simple!

---

# 9. Understanding `break` in Switch

This is one of the most important switch concepts.

What happens if we remove `break`?

Example:

```cpp
#include <iostream>

int main() {

    int number = 2;

    switch (number) {

        case 1:
            std::cout << "One\n";

        case 2:
            std::cout << "Two\n";

        case 3:
            std::cout << "Three\n";

        default:
            std::cout << "Default\n";

    }

    return 0;
}
```

### Output

```text
Two
Three
Default
```

Why?

Because execution continues into subsequent cases when there is no terminating statement.

This behaviour is called **Fallthrough**.

### Correct Version

```cpp
switch (number) {

    case 1:
        std::cout << "One\n";
        break;

    case 2:
        std::cout << "Two\n";
        break;

    case 3:
        std::cout << "Three\n";
        break;

    default:
        std::cout << "Default\n";

}
```

### Important!

`break` exits the nearest enclosing loop or switch statement.

In a `switch`, it prevents unintended fallthrough.

Modern C++ also supports explicit fallthrough annotations:

```cpp
[[fallthrough]];
```

This is useful when fallthrough is intentional and should be documented.

---

# 10. Understanding `default`

What if the user enters an invalid menu option?

Example:

```cpp
int choice = 9;
```

Our calculator only supports choices 1–4.

The `default` block handles values that do not match any case.

```cpp
switch (choice) {

    case 1:
        std::cout << "Addition";
        break;

    case 2:
        std::cout << "Subtraction";
        break;

    default:
        std::cout << "Invalid Choice";

}
```

Output:

```text
Invalid Choice
```

### Important Points

- `default` is optional.
- A switch can contain at most one `default` label.
- It executes when no case matches and control reaches the switch.
- It does not need to be written at the end, although that is a common convention.

---

# 11. Multiple Cases Sharing One Block

Imagine a simple application that groups weekdays and weekends.

```cpp
int day = 6;

switch (day) {

    case 1:
    case 2:
    case 3:
    case 4:
    case 5:

        std::cout << "Weekday";
        break;

    case 6:
    case 7:

        std::cout << "Weekend";
        break;

    default:

        std::cout << "Invalid Day";

}
```

Output:

```text
Weekend
```

Here multiple case labels lead to the same execution block.

This is a common and useful pattern.

---

# 12. What Types Can Be Used in `switch`?

The switch controlling expression must have an integral or enumeration type after the required conversions.

Common examples:

```cpp
int choice = 2;
char grade = 'A';
```

Both can be used.

Example:

```cpp
char grade = 'A';

switch (grade) {

    case 'A':
        std::cout << "Excellent";
        break;

    case 'B':
        std::cout << "Good";
        break;

    default:
        std::cout << "Other Grade";

}
```

### Can We Use `double`?

This is not valid:

```cpp
double value = 2.5;

switch (value) {

    case 2.5:
        std::cout << "Two Point Five";
        break;

}
```

A floating-point value cannot directly be used as the controlling expression of a standard C++ switch statement.

For such cases, use `if-else` or another suitable design.

---

# 13. Nested `switch` Statements

Just as we can nest `if` statements, we can also place a switch inside another switch.

### Example — Application Menu

```cpp
#include <iostream>

int main() {

    int category = 1;
    int choice = 2;

    switch (category) {

        case 1:

            std::cout << "Student Services\n";

            switch (choice) {

                case 1:
                    std::cout << "View Profile";
                    break;

                case 2:
                    std::cout << "View Result";
                    break;

                default:
                    std::cout << "Invalid Student Option";

            }

            break;

        case 2:

            std::cout << "Admin Services";
            break;

        default:

            std::cout << "Invalid Category";

    }

    return 0;
}
```

Output:

```text
Student Services
View Result
```

### Important

A `break` inside the inner switch exits only the inner switch.

The outer switch continues according to its own control flow.

This is a very important detail for nested structures.

---

# 14. `if-else` vs `switch`

AKTU exams and technical interviews often ask this comparison.

| Feature | `if-else` | `switch` |
|---|---|---|
| Condition | Can use complex Boolean expressions | Selects using a discrete expression value |
| Comparisons | Supports relational and logical conditions | Matches case values |
| Data types | Supports conditions involving different suitable types | Integral and enumeration controlling expressions |
| Ranges | Easy to check ranges | Does not directly support ranges |
| Multiple conditions | Supports `&&`, `||`, etc. | Uses case labels |
| Fallthrough | Not applicable in the same way | Possible without a terminating statement |

### Example: Range Checking

Use `if-else`:

```cpp
if (marks >= 90) {

    std::cout << "A+";

}
else if (marks >= 80) {

    std::cout << "A";

}
```

### Example: Menu Selection

Use `switch`:

```cpp
switch (choice) {

    case 1:
        std::cout << "Add";
        break;

    case 2:
        std::cout << "Delete";
        break;

}
```

### Engineering Rule

Use the structure that communicates the requirement most clearly.

There is no universal rule that `switch` is always faster or better than `if-else`.

Compiler optimisations and the specific problem matter.

---

# 15. Input Validation — A Real Engineering Skill

Now let's move from classroom examples to actual software behaviour.

Imagine a banking application accepts an amount from the user.

Can the application blindly accept any input?

No!

Possible problems:

- Amount is negative.
- Amount is zero.
- Amount exceeds balance.
- Account is inactive.

We need validation.

### Example — Withdrawal Validation

```cpp
#include <iostream>

int main() {

    double balance = 10000.0;
    double withdrawalAmount = 3000.0;

    bool accountActive = true;

    if (!accountActive) {

        std::cout << "Account is inactive";

    }
    else if (withdrawalAmount <= 0) {

        std::cout << "Invalid withdrawal amount";

    }
    else if (withdrawalAmount > balance) {

        std::cout << "Insufficient balance";

    }
    else {

        balance -= withdrawalAmount;

        std::cout << "Withdrawal successful\n";

        std::cout << "Remaining balance: "
                  << balance;

    }

    return 0;
}
```

### Output

```text
Withdrawal successful
Remaining balance: 7000
```

### Let's Think Like Engineers

Why did we check account status first?

Because inactive accounts should not proceed with withdrawal validation.

Why check amount before balance?

Because zero or negative withdrawal amounts should be rejected as invalid requests.

Why use `else-if`?

Because once one rejection condition is identified, the remaining branches should not execute.

### Production-Level Considerations

A real banking system also needs:

- Server-side transaction validation.
- Atomic balance updates.
- Concurrency control.
- Authorization.
- Audit logging.
- Fraud detection.
- Transaction rollback.
- Secure handling of monetary values.

Our example demonstrates decision logic, not a complete banking implementation.

---

# 16. Common Programming Mistakes

Let's inspect mistakes that beginners frequently make.

## Mistake 1 — Using `=` Instead of `==`

Incorrect:

```cpp
if (age = 18) {

    std::cout << "Eligible";

}
```

Here assignment occurs instead of equality comparison.

For this example, `age` becomes `18`, and the resulting condition evaluates as true.

Correct:

```cpp
if (age == 18) {

    std::cout << "Eligible";

}
```

## Mistake 2 — Missing Braces

Consider:

```cpp
if (marks >= 40)
    std::cout << "Pass";

    std::cout << "Result Checked";
```

Only the first statement belongs to the `if`.

The second statement executes regardless of the condition.

Better:

```cpp
if (marks >= 40) {

    std::cout << "Pass";

    std::cout << "Result Checked";

}
```

Using braces consistently improves readability and prevents accidental mistakes.

## Mistake 3 — Incorrect Condition Order

Incorrect:

```cpp
if (marks >= 40) {

    std::cout << "Pass";

}
else if (marks >= 90) {

    std::cout << "Excellent";

}
```

The second condition is unreachable for marks of 90 or above because the first condition already matches.

Correct: check the higher threshold first.

## Mistake 4 — Forgetting `break` in Switch

Without `break`, execution may continue into subsequent case labels.

Use `break` unless fallthrough is intentional.

## Mistake 5 — Incorrect Range Logic

Suppose you want to check whether marks are between 40 and 100.

Incorrect:

```cpp
if (marks >= 40 && 100) {

    std::cout << "Valid";

}
```

The value `100` is a non-zero integer and therefore converts to true.

The expression does not perform the intended upper-bound comparison.

Correct:

```cpp
if (marks >= 40 && marks <= 100) {

    std::cout << "Valid";

}
```

**Remember:** Every comparison must be written explicitly.

---

# 17. Complete Practical Project — Student Grading System

Ab ek complete mini-project banate hain! 🎓

### Problem Statement

Develop a program that:

1. Accepts student marks.
2. Validates the marks.
3. Calculates the grade.
4. Displays pass/fail status.

### Implementation

```cpp
#include <iostream>

int main() {

    int marks;

    std::cout << "Enter marks (0-100): ";

    std::cin >> marks;

    if (marks < 0 || marks > 100) {

        std::cout << "Invalid Marks";

    }
    else if (marks >= 90) {

        std::cout << "Grade: A+\n";
        std::cout << "Result: Pass";

    }
    else if (marks >= 80) {

        std::cout << "Grade: A\n";
        std::cout << "Result: Pass";

    }
    else if (marks >= 70) {

        std::cout << "Grade: B\n";
        std::cout << "Result: Pass";

    }
    else if (marks >= 60) {

        std::cout << "Grade: C\n";
        std::cout << "Result: Pass";

    }
    else if (marks >= 40) {

        std::cout << "Grade: D\n";
        std::cout << "Result: Pass";

    }
    else {

        std::cout << "Grade: F\n";
        std::cout << "Result: Fail";

    }

    return 0;
}
```

### Sample Input

```text
Enter marks (0-100): 85
```

### Output

```text
Grade: A
Result: Pass
```

### Engineering Analysis

**Input validation:**

```cpp
marks < 0 || marks > 100
```

Rejects invalid marks.

**Grade selection:**

The `else-if` ladder evaluates grade boundaries from highest to lowest.

**Default failure case:**

If marks are below 40, the final `else` executes.

### Test Cases

| Input | Expected Result |
|---:|---|
| -5 | Invalid Marks |
| 0 | Grade F |
| 39 | Grade F |
| 40 | Grade D |
| 59 | Grade D |
| 60 | Grade C |
| 70 | Grade B |
| 80 | Grade A |
| 90 | Grade A+ |
| 100 | Grade A+ |
| 105 | Invalid Marks |

Testing boundary values is especially important.

A program that works for 85 marks may still contain bugs at 39, 40, 89 or 90.

---

# 18. Complete Practical Project — Menu-Driven Calculator

Now let's use `switch`.

### Problem Statement

Create a calculator supporting:

1. Addition.
2. Subtraction.
3. Multiplication.
4. Division.

### Implementation

```cpp
#include <iostream>

int main() {

    double a, b;

    int choice;

    std::cout << "===== CALCULATOR =====\n";

    std::cout << "1. Addition\n";
    std::cout << "2. Subtraction\n";
    std::cout << "3. Multiplication\n";
    std::cout << "4. Division\n";

    std::cout << "Enter your choice: ";

    std::cin >> choice;

    std::cout << "Enter two numbers: ";

    std::cin >> a >> b;

    switch (choice) {

        case 1:

            std::cout << "Result: " << a + b;
            break;

        case 2:

            std::cout << "Result: " << a - b;
            break;

        case 3:

            std::cout << "Result: " << a * b;
            break;

        case 4:

            if (b == 0) {

                std::cout << "Division by zero is not allowed";

            }
            else {

                std::cout << "Result: " << a / b;

            }

            break;

        default:

            std::cout << "Invalid Choice";

    }

    return 0;
}
```

### Sample Execution

```text
===== CALCULATOR =====

1. Addition
2. Subtraction
3. Multiplication
4. Division

Enter your choice: 1

Enter two numbers: 20 10

Result: 30
```

### What Did We Learn?

- `switch` handles menu selection.
- `case` identifies the requested operation.
- `if` validates division.
- `break` prevents unwanted fallthrough.
- `default` handles invalid menu selections.

Notice how different conditional structures work together in one program!

---

# 19. Industry Reality Check — Access Control Logic Bug

Let's simulate a hypothetical software engineering scenario. 🔐

### Context

A company develops an internal administration application.

The requirement says:

> Only authenticated users with administrator privileges should access the administration panel.

### Incorrect Implementation

```cpp
if (isAuthenticated || isAdmin) {

    openAdminPanel();

}
```

### Problem

The application uses OR instead of AND.

This means:

- Authenticated non-admin users may pass.
- Unauthenticated admin-flagged users may also pass.

The logical requirement is not implemented correctly.

### Root-Cause Analysis

The engineering team investigates:

1. What does the access policy require?
2. Which Boolean operator was implemented?
3. Are all combinations tested?
4. Are authentication and authorization separated?
5. Can the client manipulate local state?

### Corrected Logical Condition

```cpp
if (isAuthenticated && isAdmin) {

    openAdminPanel();

}
```

### Test Matrix

| Authenticated | Admin | Access |
|---|---|---|
| false | false | Denied |
| false | true | Denied |
| true | false | Denied |
| true | true | Allowed |

### Engineering Solution

- Define access requirements precisely.
- Implement the correct Boolean expression.
- Test all combinations.
- Enforce authorization on the trusted server.
- Log security-sensitive access attempts.

### Trade-Off

Nested conditions can make complex authorization policies easier to structure, but overly complicated decision trees are difficult to review.

Use clear, testable logic.

**Industry Lesson:** Conditional statements are not just academic syntax. They directly influence application behaviour, permissions and security.

---

# 20. Practical Laboratory — Train Your Decision-Making Skills

Ab tumhari actual practice start hoti hai! 😂💙

Har problem ko solve karne se pehle ye three steps follow karo:

1. Understand the requirement.
2. Identify the conditions.
3. Decide which conditional structure fits.

## Lab 01 — Positive, Negative or Zero

Accept an integer.

Determine whether it is:

- Positive.
- Negative.
- Zero.

Use `if-else-if`.

## Lab 02 — Even or Odd

Accept a number and determine whether it is even or odd.

Use the modulus operator.

## Lab 03 — Maximum of Two Numbers

Accept two integers and print the greater number.

Handle the equal case.

## Lab 04 — Maximum of Three Numbers

Accept three numbers and determine the greatest.

Use nested conditions or logical expressions.

## Lab 05 — Student Grading System

Implement grade boundaries from 0 to 100.

Validate the input first.

## Lab 06 — Leap Year Checker

Write a program to determine whether a year is a leap year.

Use these rules:

- Divisible by 400: Leap year.
- Otherwise, divisible by 100: Not a leap year.
- Otherwise, divisible by 4: Leap year.
- Otherwise: Not a leap year.

Hint: Combine `%`, `&&`, `||` and `if-else`.

## Lab 07 — Electricity Bill Calculator

Create a simplified billing system.

Use these hypothetical rates:

| Units | Rate |
|---|---:|
| First 100 units | ₹2/unit |
| Next 100 units | ₹3/unit |
| Above 200 units | ₹5/unit |

Calculate the bill progressively.

Hint: Use an `if-else-if` structure and carefully calculate each slab.

## Lab 08 — Menu-Driven Calculator

Implement a calculator using `switch`.

Handle division by zero.

## Lab 09 — ATM Withdrawal Validation

Check:

- Account status.
- Withdrawal amount.
- Available balance.
- Withdrawal eligibility.

Use multiple conditions.

## Lab 10 — Login Decision System

Create a simplified system with:

```cpp
bool isAuthenticated;
bool isVerified;
bool isAdmin;
```

Allow the administration panel only when all required conditions are satisfied.

---

# 21. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define decision making in C++.
2. What is an `if` statement?
3. Explain `if-else`.
4. What is an `else-if` ladder?
5. Define nested `if`.
6. What is a `switch` statement?
7. Explain `case` and `default`.
8. What is the purpose of `break`?
9. Define fallthrough.
10. Can a `double` expression be directly used in a `switch` statement?
11. Differentiate `if-else` and `switch`.
12. What is nested `switch`?
13. Why is input validation important?

## Important Long Questions

1. Explain different conditional statements in C++ with examples.
2. Explain `if-else-if` ladder with a suitable flowchart.
3. Explain nested `if` with an example.
4. Describe the syntax and working of the `switch` statement.
5. Differentiate `if-else` and `switch`.
6. Explain fallthrough in switch statements.
7. Explain nested switch statements.
8. Describe decision-making techniques used in C++.

## Important Programming Questions

- Program to check even or odd.
- Program to find the greatest of three numbers.
- Program to check leap year.
- Program to calculate student grades.
- Program to create a menu-driven calculator.
- Program to validate ATM withdrawal.
- Program to calculate electricity bills.
- Program to classify positive, negative and zero values.

---

# 22. GATE-Oriented Conceptual Questions 🧠

### Q1. Which statement executes a block only when a condition is true?

**Answer:** `if`.

### Q2. What happens when no condition in an `if-else-if` ladder is true and an `else` exists?

**Answer:** The `else` block executes.

### Q3. What is the purpose of `break` in a switch?

**Answer:** It terminates the nearest enclosing switch statement.

### Q4. What happens if `break` is omitted?

**Answer:** Execution may continue into subsequent case labels. This is called fallthrough.

### Q5. Can a switch statement use a floating-point controlling expression?

**Answer:** No. The controlling expression must have an integral or enumeration type after the required conversions.

### Q6. Can multiple case labels share one block?

**Answer:** Yes.

### Q7. Does a `break` inside a nested switch exit the outer switch?

**Answer:** No. It exits only the nearest enclosing switch or loop.

### Q8. Which is more suitable for checking ranges?

**Answer:** Usually `if-else`, because it naturally supports relational expressions.

### Q9. Is `default` compulsory?

**Answer:** No.

### Q10. Does `switch` always execute faster than `if-else`?

**Answer:** No. Performance depends on the compiler, optimisation and structure of the code.

---

# 23. Interview Questions 💼

**Q1. What is decision making in programming?**

It is the process of selecting execution paths based on evaluated conditions.

**Q2. What is the difference between `if` and `if-else`?**

`if` executes a block when its condition is true. `if-else` provides an alternative branch when the condition is false.

**Q3. What is a nested `if`?**

An `if` statement placed inside another conditional block.

**Q4. When should we use an `else-if` ladder?**

When multiple mutually exclusive conditions need to be evaluated in sequence.

**Q5. When should we use switch?**

When selecting among discrete integral or enumeration values.

**Q6. What is fallthrough?**

It is the continuation of execution into subsequent switch case labels when no terminating statement stops it.

**Q7. Can switch handle ranges?**

Not directly. Use `if-else` for range-based conditions.

**Q8. What is the difference between nested if and logical AND?**

Both can express combined requirements, but nested conditions allow separate actions at intermediate decision stages.

**Q9. Why is input validation important?**

It prevents invalid data from entering application workflows and helps enforce business rules.

**Q10. Why should decision logic be tested?**

Because a single incorrect condition or operator can cause unexpected program behaviour.

---

# 🏆 24. Chapter Completion Checklist

Before moving to Chapter 08, verify that you can:

- [ ] Explain decision-making.
- [ ] Use `if`.
- [ ] Use `if-else`.
- [ ] Implement an `else-if` ladder.
- [ ] Use nested `if`.
- [ ] Combine logical conditions.
- [ ] Implement `switch`.
- [ ] Use `case`.
- [ ] Understand `break`.
- [ ] Understand `default`.
- [ ] Explain fallthrough.
- [ ] Use multiple case labels.
- [ ] Implement nested switch.
- [ ] Differentiate `if-else` and `switch`.
- [ ] Validate user input.
- [ ] Build a grading system.
- [ ] Build a menu-driven calculator.
- [ ] Implement an ATM withdrawal validation example.
- [ ] Test boundary conditions.
- [ ] Debug incorrect conditions.

---

# ❤️ 25. Final Takeaway — You're Building Programming Logic!

Yaar, ek baar apni progress dekho. 😭💙

Chapter 05 mein humne data types seekhe.

Chapter 06 mein humne operators aur expressions seekhe.

Aur aaj humne in expressions ko use karke programs ko decisions lena sikhaya.

Ab tum ye logic samajh sakte ho:

```cpp
if (balance >= withdrawalAmount) {

    balance -= withdrawalAmount;

    std::cout << "Transaction Successful";

}
else {

    std::cout << "Insufficient Balance";

}
```

Ye sirf C++ syntax nahi hai.

Ye ek real-world requirement ka computational implementation hai.

### Ek Important Engineering Principle

> **Good programming begins when you stop memorising statements and start translating requirements into logical decisions.**

Aur please, mistakes se darna mat. 😂

Agar tumhara `if-else` pehli baar mein work nahi karta, toh conditions ko paper par likho, test cases banao aur debugger se execution observe karo.

Yahi actual engineering workflow hai. ❤️

---

# 🚀 NEXT CHAPTER

# Chapter 08 — Loops, Nested Loops & Loop Control

Next chapter mein hum computer ko repetitive tasks efficiently perform karna sikhaayenge.

Topics:

- Why loops are needed.
- `while` loop.
- `do-while` loop.
- `for` loop.
- Nested loops.
- `break` and `continue`.
- Infinite loops.
- Loop tracing.
- Pattern printing.
- Input-controlled and counter-controlled loops.
- Practical iteration problems.

And yes, hum pattern printing bhi deeply understand karenge — sirf stars print nahi karenge, uske peeche ka logic build karenge. ⭐😂

**Next chapter mein computer ko baar-baar same task karwana seekhenge, without writing the same code again and again!** 💻🔥
