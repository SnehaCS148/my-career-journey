# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🚀 CHAPTER 07 — Conditional Statements & Decision Making

> 🎯 **Internship Day 07:** Teaching JavaScript how to make decisions based on conditions.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand decision-making in programming.
- Understand conditional statements.
- Use the `if` statement.
- Use `if-else` statements.
- Use the `else-if` ladder.
- Implement nested conditional statements.
- Understand the `switch` statement.
- Use the ternary operator.
- Understand truthy and falsy conditions.
- Apply logical operators in decision-making.
- Validate user input.
- Build practical decision-making programs.
- Debug common conditional logic errors.

💡 **Engineering objective:** Learn how to translate real-world rules into reliable program logic.

---

# 🧠 2. What Is Decision Making in Programming?

Imagine you're developing a college examination management system.

The system needs to decide:

- Is a student eligible for an examination?
- Has the student passed?
- Is attendance sufficient?
- Should the student receive a grade?
- Should access be granted or denied?

A computer cannot understand these situations automatically.

We must provide rules.

For example:

```text
IF attendance >= 75
    Student is eligible
ELSE
    Student is not eligible
```

This is decision-making logic.

### 📖 Definition

Decision-making is the process of selecting which instructions should execute based on whether a specified condition is true or false.

In JavaScript, conditional statements control program execution.

### Real-Life Analogy

Imagine:

🚦 Traffic signal:

- Green → Go.
- Red → Stop.
- Yellow → Slow down and prepare to stop.

The action depends on the current condition.

Programming works similarly.

---

# 🧩 3. Understanding Conditions

A condition is an expression that determines whether something is true or false.

Example:

```javascript
let age = 20;

console.log(age >= 18);
```

Output:

```text
true
```

Why?

Because 20 is greater than or equal to 18.

Another example:

```javascript
let marks = 35;

console.log(marks >= 40);
```

Output:

```text
false
```

Because 35 is less than 40.

### Common Comparison Conditions

| Condition | Meaning |
|---|---|
| `age > 18` | Age is greater than 18 |
| `age < 18` | Age is less than 18 |
| `age >= 18` | Age is at least 18 |
| `age <= 18` | Age is at most 18 |
| `age === 18` | Age is exactly 18 |
| `age !== 18` | Age is not equal to 18 |

Conditions frequently use comparison and logical operators from Chapter 06.

---

# 🔹 4. The if Statement

The `if` statement executes a block of code only when its condition is truthy.

### Syntax

```javascript
if (condition) {
    // Code executes if condition is truthy
}
```

### Example 1: Basic if

```javascript
let age = 20;

if (age >= 18) {
    console.log("You are eligible to vote.");
}
```

Output:

```text
You are eligible to vote.
```

### Dry Run

| Step | Operation | Result |
|---|---|---|
| 1 | `age = 20` | Age becomes 20 |
| 2 | Check `age >= 18` | `true` |
| 3 | Enter the if block | Yes |
| 4 | Execute `console.log()` | Message displayed |

### Example 2: Condition Is False

```javascript
let age = 15;

if (age >= 18) {
    console.log("You are eligible to vote.");
}
```

Output:

```text
```

Nothing is displayed.

Why?

Because the condition is false, so the block is skipped.

### Example 3: Multiple Statements

```javascript
let marks = 85;

if (marks >= 40) {
    console.log("Congratulations!");

    console.log("You passed.");

    console.log("Keep learning.");
}
```

Output:

```text
Congratulations!
You passed.
Keep learning.
```

All three statements belong to the same block.

💡 **Important:** Curly braces are recommended even when an `if` statement contains only one statement. They reduce mistakes when code is modified later.

---

# 🔹 5. The if-else Statement

What happens when the condition is false?

Sometimes we need an alternative action.

That is where `else` comes in.

### Syntax

```javascript
if (condition) {
    // Executes when condition is truthy
} else {
    // Executes when condition is falsy
}
```

### Example

```javascript
let age = 16;

if (age >= 18) {
    console.log("You are an adult.");
} else {
    console.log("You are a minor.");
}
```

Output:

```text
You are a minor.
```

### Dry Run

```text
age = 16

Check: age >= 18

16 >= 18

false

Execute else block.
```

### Another Example: Pass or Fail

```javascript
let marks = 35;

if (marks >= 40) {
    console.log("PASS");
} else {
    console.log("FAIL");
}
```

Output:

```text
FAIL
```

### Flowchart

```text
       START
         |
         v
    Check Condition
         |
      +--+--+
      |     |
     YES    NO
      |     |
      v     v
   Execute Execute
   if block else block
      |     |
      +--+--+
         |
         v
        END
```

### When Should You Use if-else?

Use it when there are exactly two alternative paths.

Examples:

- Login successful / unsuccessful.
- Pass / fail.
- Available / unavailable.
- Eligible / not eligible.

---

# 🔹 6. The else-if Ladder

What if we have more than two possible outcomes?

Consider an examination grading system.

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| Below 60 | F |

An ordinary `if-else` is not enough to express all these choices conveniently.

We can use an `else-if` ladder.

### Syntax

```javascript
if (condition1) {
    // First condition
} else if (condition2) {
    // Second condition
} else if (condition3) {
    // Third condition
} else {
    // Default condition
}
```

### Example: Student Grading System

```javascript
let marks = 85;

if (marks >= 90) {
    console.log("Grade A");
} else if (marks >= 80) {
    console.log("Grade B");
} else if (marks >= 70) {
    console.log("Grade C");
} else if (marks >= 60) {
    console.log("Grade D");
} else {
    console.log("Grade F");
}
```

Output:

```text
Grade B
```

### How Does It Work?

JavaScript checks conditions from top to bottom.

For `marks = 85`:

| Condition | Result |
|---|---|
| `marks >= 90` | false |
| `marks >= 80` | true |
| `marks >= 70` | Not checked |
| `marks >= 60` | Not checked |
| `else` | Not executed |

Once a condition matches, its block executes and the remaining branches are skipped.

### ⚠️ Important: Order Matters!

Incorrect:

```javascript
let marks = 95;

if (marks >= 60) {
    console.log("Grade D");
} else if (marks >= 90) {
    console.log("Grade A");
}
```

Output:

```text
Grade D
```

Why?

95 is greater than 60, so the first condition matches.

JavaScript never reaches the second condition.

Correct:

```javascript
let marks = 95;

if (marks >= 90) {
    console.log("Grade A");
} else if (marks >= 60) {
    console.log("Grade D");
}
```

Output:

```text
Grade A
```

💡 Engineering lesson: Always order mutually exclusive range checks carefully.

---

# 🔹 7. Nested if Statements

A nested `if` means placing one conditional statement inside another conditional block.

Imagine a college admission system.

A student must:

1. Meet the minimum age requirement.
2. Meet the minimum examination marks requirement.

### Example

```javascript
let age = 20;

let marks = 85;

if (age >= 18) {

    if (marks >= 60) {
        console.log("Admission approved.");
    } else {
        console.log("Insufficient marks.");
    }

} else {
    console.log("Age requirement not satisfied.");
}
```

Output:

```text
Admission approved.
```

### Dry Run

First condition:

```javascript
age >= 18
```

Result:

```text
true
```

Enter the outer block.

Second condition:

```javascript
marks >= 60
```

Result:

```text
true
```

Enter the inner block.

Final output:

```text
Admission approved.
```

### Another Scenario

```javascript
let age = 17;

let marks = 85;

if (age >= 18) {

    if (marks >= 60) {
        console.log("Admission approved.");
    } else {
        console.log("Insufficient marks.");
    }

} else {
    console.log("Age requirement not satisfied.");
}
```

Output:

```text
Age requirement not satisfied.
```

The inner condition is never evaluated because the outer condition is false.

### When Should You Use Nested if?

Use nested conditions when a decision depends on another decision.

Examples:

- Authentication followed by authorization.
- Eligibility followed by document verification.
- Payment verification followed by order confirmation.

⚠️ Avoid excessive nesting. Deeply nested code becomes difficult to understand and maintain.

---

# 🔗 8. Using Logical Operators in Conditions

Sometimes one condition is not enough.

We can combine multiple conditions using logical operators.

Remember:

- `&&` → AND
- `||` → OR
- `!` → NOT

## 8.1 Logical AND

Both conditions must be truthy.

Example:

```javascript
let age = 20;

let hasID = true;

if (age >= 18 && hasID) {
    console.log("Entry allowed.");
} else {
    console.log("Entry denied.");
}
```

Output:

```text
Entry allowed.
```

If either condition is false, the `if` block is skipped.

## 8.2 Logical OR

At least one condition must be truthy.

Example:

```javascript
let hasEmail = false;

let hasPhone = true;

if (hasEmail || hasPhone) {
    console.log("Contact information available.");
} else {
    console.log("Contact information missing.");
}
```

Output:

```text
Contact information available.
```

## 8.3 Logical NOT

NOT reverses the truthiness of a value.

Example:

```javascript
let isBlocked = false;

if (!isBlocked) {
    console.log("Account is active.");
}
```

Output:

```text
Account is active.
```

### Practical Comparison

| Situation | Operator |
|---|---|
| Must satisfy all conditions | `&&` |
| Must satisfy at least one condition | `||` |
| Must reverse a condition | `!` |

### Engineering Example: Login Validation

```javascript
let username = "aman";

let password = "12345";

let isAccountActive = true;

if (
    username === "aman" &&
    password === "12345" &&
    isAccountActive
) {
    console.log("Login successful.");
} else {
    console.log("Login failed.");
}
```

Output:

```text
Login successful.
```

⚠️ This is a learning example only. Real authentication systems must never store or verify passwords using hardcoded frontend credentials.

---

# 🔀 9. The switch Statement

Sometimes we need to compare one expression against several possible values.

A `switch` statement is useful for this.

### Syntax

```javascript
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

### Example: Day of the Week

```javascript
let day = 3;

switch (day) {

    case 1:
        console.log("Monday");
        break;

    case 2:
        console.log("Tuesday");
        break;

    case 3:
        console.log("Wednesday");
        break;

    case 4:
        console.log("Thursday");
        break;

    case 5:
        console.log("Friday");
        break;

    default:
        console.log("Invalid day");
}
```

Output:

```text
Wednesday
```

### How Does switch Work?

1. JavaScript evaluates the switch expression.
2. It compares the result against each `case`.
3. It uses strict equality comparison.
4. When a matching case is found, execution begins there.
5. `break` exits the switch.
6. If no case matches, `default` executes if present.

### 9.1 Why Is break Important?

Consider:

```javascript
let day = 2;

switch (day) {

    case 1:
        console.log("Monday");

    case 2:
        console.log("Tuesday");

    case 3:
        console.log("Wednesday");

    default:
        console.log("Invalid day");
}
```

Output:

```text
Tuesday
Wednesday
Invalid day
```

Why?

Because there is no `break`.

JavaScript continues executing subsequent case statements.

This behaviour is called **Fall-through**.

Correct:

```javascript
let day = 2;

switch (day) {

    case 1:
        console.log("Monday");
        break;

    case 2:
        console.log("Tuesday");
        break;

    case 3:
        console.log("Wednesday");
        break;

    default:
        console.log("Invalid day");
}
```

Output:

```text
Tuesday
```

### 9.2 Multiple Cases

Multiple cases can share the same execution block.

Example:

```javascript
let day = "Saturday";

switch (day) {

    case "Saturday":
    case "Sunday":
        console.log("Weekend");
        break;

    default:
        console.log("Working day");
}
```

Output:

```text
Weekend
```

### 9.3 switch vs if-else

| if-else | switch |
|---|---|
| Supports complex conditions | Compares one expression against case values |
| Supports ranges | Usually used for discrete values |
| Supports logical operators directly | Uses case matching |
| Useful for eligibility rules | Useful for menu selections |

💡 Choose the construct that makes your decision logic easiest to read.

---

# ⚡ 10. The Ternary Operator

The ternary operator is a compact alternative to a simple `if-else`.

It is called ternary because it uses three operands.

### Syntax

```javascript
condition ? expressionIfTrue : expressionIfFalse;
```

### Example

```javascript
let age = 20;

let result = age >= 18 ? "Adult" : "Minor";

console.log(result);
```

Output:

```text
Adult
```

### How Does It Work?

```text
Condition: age >= 18

       |
       v
   Is it true?
     /    \
   YES     NO
    |       |
    v       v
  Adult   Minor
```

### Equivalent if-else

Ternary:

```javascript
let age = 20;

let result = age >= 18 ? "Adult" : "Minor";
```

if-else:

```javascript
let age = 20;

let result;

if (age >= 18) {
    result = "Adult";
} else {
    result = "Minor";
}
```

Both produce the same result.

### Practical Example: Pass or Fail

```javascript
let marks = 75;

let result = marks >= 40 ? "PASS" : "FAIL";

console.log(result);
```

Output:

```text
PASS
```

### ⚠️ Avoid Deeply Nested Ternary Operators

Difficult to read:

```javascript
let grade = marks >= 90
    ? "A"
    : marks >= 80
        ? "B"
        : marks >= 70
            ? "C"
            : "F";
```

For complex decisions, use an `if-else` ladder.

Professional code should prioritize readability.

---

# 🧠 11. Truthy and Falsy Conditions

Remember Chapter 06?

JavaScript can evaluate values in Boolean contexts.

An `if` statement does not require the condition to be explicitly written as `true` or `false`.

Example:

```javascript
let username = "Aman";

if (username) {
    console.log("Username exists.");
}
```

Output:

```text
Username exists.
```

The non-empty string is truthy.

### Falsy Values

JavaScript has eight falsy values:

| Value | Boolean Result |
|---|---|
| `false` | false |
| `0` | false |
| `-0` | false |
| `0n` | false |
| `""` | false |
| `null` | false |
| `undefined` | false |
| `NaN` | false |

Most other values are truthy.

### Example 1: Empty String

```javascript
let username = "";

if (username) {
    console.log("Username available");
} else {
    console.log("Username missing");
}
```

Output:

```text
Username missing
```

### Example 2: Zero

```javascript
let score = 0;

if (score) {
    console.log("Score exists");
} else {
    console.log("Score is zero or falsy");
}
```

Output:

```text
Score is zero or falsy
```

⚠️ Be careful: this code does not distinguish zero from other falsy values.

If zero is a valid score, use an explicit comparison:

```javascript
if (score === 0) {
    console.log("Score is zero");
}
```

### Example 3: Empty Array

```javascript
let subjects = [];

if (subjects) {
    console.log("Subjects variable exists");
}
```

Output:

```text
Subjects variable exists
```

Why?

Empty arrays are truthy.

If you want to check whether an array contains elements:

```javascript
if (subjects.length > 0) {
    console.log("Subjects are available");
} else {
    console.log("No subjects found");
}
```

---

# 🛡️ 12. Conditional Input Validation

Real applications must validate input before using it.

Imagine a student registration form.

We need to check:

- Is the student's name entered?
- Is the age valid?
- Are marks within the permitted range?

Example:

```javascript
"use strict";

const studentName = "Aman";

const age = 20;

const marks = 85;

if (studentName.trim() === "") {

    console.log("Name is required.");

} else if (!Number.isFinite(age) || age <= 0) {

    console.log("Invalid age.");

} else if (!Number.isFinite(marks) || marks < 0 || marks > 100) {

    console.log("Invalid marks.");

} else {

    console.log("Student information is valid.");
}
```

Output:

```text
Student information is valid.
```

### Why Is Validation Important?

Suppose a user enters:

```text
Age = -500
Marks = 250
```

The values may be valid JavaScript numbers, but they are invalid for our application.

This demonstrates an important distinction:

**Valid data type ≠ Valid application data.**

---

# 🧪 13. Practical Lab 01 — Student Eligibility System

Let's build a small decision-making program.

### Requirements

A student is eligible when:

- Attendance is at least 75%.
- Assignment submission is completed.

### Code

```javascript
"use strict";

const attendance = 85;

const assignmentSubmitted = true;

if (attendance >= 75 && assignmentSubmitted) {

    console.log("Student is eligible for examination.");

} else {

    console.log("Student is not eligible for examination.");

}
```

Output:

```text
Student is eligible for examination.
```

### Test Different Inputs

| Attendance | Assignment | Expected |
|---:|---|---|
| 85 | true | Eligible |
| 70 | true | Not eligible |
| 85 | false | Not eligible |
| 70 | false | Not eligible |

### Engineering Task

Change the values and test every row.

Don't assume the code works just because one test passes.

---

# 🧪 14. Practical Lab 02 — Examination Grading System

### Requirements

Create a grading system:

| Marks | Grade |
|---|---|
| 90–100 | A+ |
| 80–89 | A |
| 70–79 | B |
| 60–69 | C |
| 40–59 | D |
| 0–39 | F |

Invalid marks must be rejected.

### Implementation

```javascript
"use strict";

const marks = 85;

if (!Number.isFinite(marks) || marks < 0 || marks > 100) {

    console.log("Invalid marks.");

} else if (marks >= 90) {

    console.log("Grade A+");

} else if (marks >= 80) {

    console.log("Grade A");

} else if (marks >= 70) {

    console.log("Grade B");

} else if (marks >= 60) {

    console.log("Grade C");

} else if (marks >= 40) {

    console.log("Grade D");

} else {

    console.log("Grade F");

}
```

Output:

```text
Grade A
```

### Testing Strategy

Test the boundaries:

```text
0
39
40
59
60
69
70
79
80
89
90
100
101
```

Why test boundaries?

Because many conditional errors occur at range limits.

For example, using `>` instead of `>=` may incorrectly classify a student who scored exactly 90.

---

# 🧪 15. Practical Lab 03 — Simple Calculator

Let's build a calculator using `switch`.

### Requirements

Support:

- Addition.
- Subtraction.
- Multiplication.
- Division.

### Code

```javascript
"use strict";

const num1 = 20;

const num2 = 10;

const operator = "*";

switch (operator) {

    case "+":
        console.log(num1 + num2);
        break;

    case "-":
        console.log(num1 - num2);
        break;

    case "*":
        console.log(num1 * num2);
        break;

    case "/":

        if (num2 === 0) {
            console.log("Cannot divide by zero.");
        } else {
            console.log(num1 / num2);
        }

        break;

    default:
        console.log("Invalid operator.");

}
```

Output:

```text
200
```

### What Did We Practise?

- `switch`
- `case`
- `break`
- `default`
- Nested conditions
- Arithmetic operators
- Input validation

---

# 🧪 16. Practical Lab 04 — Login Decision System

Let's create a simplified authentication decision example.

### Code

```javascript
"use strict";

const username = "aman";

const passwordProvided = true;

const accountActive = true;

if (!username) {

    console.log("Username is required.");

} else if (!passwordProvided) {

    console.log("Password is required.");

} else if (!accountActive) {

    console.log("Account is disabled.");

} else {

    console.log("Authentication conditions satisfied.");

}
```

Output:

```text
Authentication conditions satisfied.
```

⚠️ This is a simplified decision-logic exercise. Actual authentication must be performed securely by a backend, with proper password hashing, session/token handling and authorization checks.

---

# 🐛 17. Common Conditional Programming Mistakes

## Mistake 1: Using Assignment Instead of Comparison

Incorrect:

```javascript
let age = 20;

if (age = 18) {
    console.log("Eligible");
}
```

This assigns 18 to `age`.

It does not compare the age.

Correct:

```javascript
if (age === 18) {
    console.log("Age is exactly 18");
}
```

## Mistake 2: Incorrect Condition Ordering

Incorrect:

```javascript
let marks = 95;

if (marks >= 40) {
    console.log("Pass");
} else if (marks >= 90) {
    console.log("Excellent");
}
```

The second condition is unreachable for marks of 95.

Correct:

```javascript
if (marks >= 90) {
    console.log("Excellent");
} else if (marks >= 40) {
    console.log("Pass");
}
```

## Mistake 3: Forgetting break in switch

Incorrect:

```javascript
switch (day) {
    case 1:
        console.log("Monday");

    case 2:
        console.log("Tuesday");
}
```

Without `break`, execution falls through.

## Mistake 4: Confusing && and ||

Incorrect:

```javascript
if (age >= 18 || hasID) {
    console.log("Access granted");
}
```

If both conditions are mandatory, `||` is incorrect.

Correct:

```javascript
if (age >= 18 && hasID) {
    console.log("Access granted");
}
```

## Mistake 5: Ignoring Invalid Inputs

Incorrect:

```javascript
let marks = -50;

if (marks >= 40) {
    console.log("Pass");
} else {
    console.log("Fail");
}
```

The code classifies invalid marks as a failure.

Better:

```javascript
if (marks < 0 || marks > 100) {
    console.log("Invalid marks");
} else if (marks >= 40) {
    console.log("Pass");
} else {
    console.log("Fail");
}
```

---

# 🏢 18. Hypothetical Industry Reality Check

## Scenario: Incorrect Access Granted in a College Portal

Imagine a development team is building an examination portal.

The portal should allow students to download their admit cards only when:

- Their registration is verified.
- Their attendance meets the required threshold.
- Their examination fee is paid.

A developer writes:

```javascript
const registrationVerified = true;

const attendance = 60;

const feePaid = false;

if (
    registrationVerified ||
    attendance >= 75 ||
    feePaid
) {
    console.log("Admit card available.");
} else {
    console.log("Admit card unavailable.");
}
```

### 🚨 Production Problem

The application grants access even though attendance and payment requirements are not satisfied.

### 🔍 Root Cause

The developer used:

```javascript
||
```

But all three conditions must be satisfied.

### 🛠️ Correct Implementation

```javascript
const registrationVerified = true;

const attendance = 60;

const feePaid = false;

if (
    registrationVerified &&
    attendance >= 75 &&
    feePaid
) {
    console.log("Admit card available.");
} else {
    console.log("Admit card unavailable.");
}
```

Output:

```text
Admit card unavailable.
```

### 🧪 Testing

| Registration | Attendance | Fee | Expected |
|---|---:|---|---|
| true | 80 | true | Available |
| true | 60 | true | Unavailable |
| true | 80 | false | Unavailable |
| false | 90 | true | Unavailable |

### Engineering Solution

A professional implementation should:

1. Translate business requirements into explicit conditions.
2. Review logical operators carefully.
3. Validate attendance and payment data.
4. Test all meaningful combinations.
5. Enforce access control on the backend.
6. Add automated tests for authorization rules.

### Career Connection

This type of logic is relevant to:

- Authentication.
- Authorization.
- Payment processing.
- Student management applications.
- Access control systems.
- Backend API development.

💡 A single incorrect logical operator can create a serious security or business-logic vulnerability.

**This is a hypothetical scenario designed for engineering practice.**

---

# 🎓 19. AKTU Examination Preparation

## 2-Mark Questions

1. Define conditional statements.
2. What is an `if` statement?
3. What is an `if-else` statement?
4. Define nested if.
5. What is an else-if ladder?
6. What is a switch statement?
7. What is the purpose of break in switch?
8. Define the ternary operator.

## 5-Mark Questions

1. Explain if-else statements with examples.
2. Explain the else-if ladder with a suitable grading example.
3. Explain nested if statements.
4. Explain switch-case statements with examples.
5. Differentiate between if-else and switch.
6. Explain the ternary operator with examples.
7. Explain the use of logical operators in decision-making.

## 10-Mark Questions

1. Explain different conditional statements in JavaScript with suitable examples.
2. Explain if, if-else, nested if and else-if ladder with flowcharts and examples.
3. Explain switch statements and compare them with if-else.
4. Develop a JavaScript program to implement a student grading system.
5. Explain logical operators and their applications in conditional decision-making.

### 📝 Exam Writing Strategy

For a 10-mark answer:

1. Write the definition.
2. Explain the syntax.
3. Draw the flowchart where relevant.
4. Provide a JavaScript program.
5. Show expected output.
6. Explain the execution.

---

# 💼 20. Interview Preparation

### Q1. What are conditional statements?

Conditional statements control program execution by executing different blocks depending on whether specified conditions are truthy or falsy.

### Q2. What is the difference between if-else and else-if?

`if-else` selects between two paths, whereas an else-if ladder allows multiple conditions to be checked sequentially.

### Q3. What is nested if?

A nested if is a conditional statement placed inside another conditional block.

### Q4. What is the purpose of break in switch?

`break` exits the switch statement and prevents execution from falling through into subsequent cases.

### Q5. What happens if break is omitted?

Execution continues into subsequent cases until a break or the end of the switch is reached.

### Q6. What is the ternary operator?

It is a conditional operator that evaluates a condition and produces one of two expressions depending on the result.

### Q7. Can an if statement accept a string?

Yes. JavaScript converts the condition to a Boolean context. A non-empty string is truthy, while an empty string is falsy.

### Q8. When should you use switch instead of if-else?

Use switch when comparing one expression against several discrete possible values. Use if-else for ranges and more complex conditions.

---

# 🧠 21. Knowledge Check — Your Turn!

Now it's your turn to think like a developer.

Do not immediately execute the programs. Predict their outputs and explain your reasoning.

## Challenge 1 — Basic if-else

```javascript
let age = 17;

if (age >= 18) {
    console.log("Adult");
} else {
    console.log("Minor");
}
```

What is the output?

## Challenge 2 — else-if Ladder

```javascript
let marks = 90;

if (marks >= 60) {
    console.log("Grade C");
} else if (marks >= 80) {
    console.log("Grade B");
} else if (marks >= 90) {
    console.log("Grade A");
} else {
    console.log("Fail");
}
```

What is the output?

Why are the higher grades never reached?

## Challenge 3 — Logical Operators

```javascript
let age = 20;

let hasID = false;

if (age >= 18 && hasID) {
    console.log("Access Granted");
} else {
    console.log("Access Denied");
}
```

Explain why the condition is false.

## Challenge 4 — switch Fall-through

```javascript
let number = 2;

switch (number) {
    case 1:
        console.log("One");

    case 2:
        console.log("Two");

    case 3:
        console.log("Three");

    default:
        console.log("Default");
}
```

Predict the complete output.

Explain fall-through.

## Challenge 5 — Ternary Operator

```javascript
let score = 75;

let result = score >= 40 ? "Pass" : "Fail";

console.log(result);
```

What is the output?

Rewrite this using if-else.

## Challenge 6 — Truthy and Falsy

Predict the output:

```javascript
let username = "";

if (username) {
    console.log("Welcome");
} else {
    console.log("Enter username");
}
```

What changes if `username` becomes `"Aman"`?

## Challenge 7 — Engineering Challenge

Build a **College Admission Eligibility System**.

Requirements:

- Student age must be at least 17.
- Mathematics marks must be at least 50.
- Physics marks must be at least 50.
- The student must have completed the application form.

Your program should display:

- `Admission Approved`
- `Admission Rejected`

Also display a meaningful reason when admission is rejected.

Use:

- `if`
- `else-if`
- `&&`
- `||`

Test at least four different combinations.

---

# 🏆 22. Difficulty Levels

| Level | Challenge | Skills Tested |
|---|---|---|
| 🟢 Beginner | Write a pass/fail program | Basic conditions |
| 🟡 Intermediate | Create a grading system | Multiple conditions |
| 🔴 Engineering Challenge | Build an admission eligibility system | Business logic and validation |

---

# ✅ 23. Chapter Completion Checklist

- [ ] I understand decision-making.
- [ ] I understand conditions.
- [ ] I can use if statements.
- [ ] I can use if-else statements.
- [ ] I can create else-if ladders.
- [ ] I understand nested conditions.
- [ ] I can combine conditions using logical operators.
- [ ] I understand switch-case.
- [ ] I understand break and fall-through.
- [ ] I can use the ternary operator.
- [ ] I understand truthy and falsy conditions.
- [ ] I can validate application data.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 24. What's Next?

## CHAPTER 08 — Loops, Iteration & Loop Control

Now that we know how programs make decisions, let's teach them how to repeat operations.

Topics:

- Why loops are needed.
- `for` loop.
- `while` loop.
- `do-while` loop.
- Nested loops.
- `break` statement.
- `continue` statement.
- Infinite loops.
- Loop dry runs.
- Pattern-based programming exercises.
- Practical data-processing examples.

🔥 **Internship Day 08:** Learning how to automate repetitive operations.

---

> 💡 **Final Engineering Advice**
>
> A conditional statement is more than an `if` keyword.
>
> It represents a business rule translated into executable logic.
>
> Learn to convert real-world requirements into precise conditions, test every possible path and avoid assumptions.
>
> That's how reliable software is built. 🚀
