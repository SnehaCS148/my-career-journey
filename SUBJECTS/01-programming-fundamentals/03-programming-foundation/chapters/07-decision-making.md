# 🚀 MODULE 03 — C PROGRAMMING FOUNDATIONS

# CHAPTER 07 — DECISION MAKING: if, else, NESTED if, switch

> 🎯 **Engineering Mission:** Design programs that evaluate conditions and execute appropriate instructions based on runtime decisions.

---

# 🧭 0. WELCOME TO THE DECISION ENGINEERING TEAM!

Oye developer! 😂

Imagine kar ki hum ek college examination management system develop kar rahe hain.

System ko student ke marks check karke result decide karna hai.

Rules:

- Marks 40 ya usse zyada → PASS.
- Marks 40 se kam → FAIL.

Ab computer ko kaise pata chalega ki kaunsa message display karna hai?

Yahan conditional statements ka role aata hai.

## 🎯 Learning Outcomes

Chapter complete hone ke baad tu:

- Decision-making ka concept samajh sakega.
- `if` statement implement kar sakega.
- `if-else` construct use kar sakega.
- Nested `if` design kar sakega.
- `else-if` ladder implement kar sakega.
- `switch` statement use kar sakega.
- `break` aur `default` ka role samajh sakega.
- Conditions ko logically combine kar sakega.
- Decision flowcharts draw kar sakega.
- Common conditional bugs debug kar sakega.
- Real-world decision-based applications build kar sakega.

---

# PART 01 — INTRODUCTION TO DECISION MAKING

## 1. What is Decision Making?

Programming mein decision making ka matlab hai kisi condition ko evaluate karke decide karna ki program kaunsa statement ya block execute karega.

**Decision making is a control-flow mechanism that allows a program to select different execution paths based on conditions.**

Example:

```c id="u4r4bz"
int age = 20;

if (age >= 18)
{
    printf("Eligible to vote");
}
```

Yahan program check karta hai:

```text id="5smj3u"
Is age >= 18?
       |
   ┌───┴───┐
   |       |
  YES      NO
   |       |
Execute  Skip
if body  if body
```

Agar condition true hai, body execute hogi.

Agar false hai, body skip ho jayegi.

### 🧠 Real-World Examples

| Application | Decision |
|---|---|
| Banking | Balance sufficient hai? |
| College ERP | Student eligible hai? |
| E-commerce | Discount applicable hai? |
| Games | Player alive hai? |
| Authentication | Credentials valid hain? |
| Traffic control | Signal red hai ya green? |

### 🫵 Quick Question!

Agar:

```c id="a7t0yp"
int temperature = 45;
```

Aur condition hai:

```c id="8xw2zu"
temperature > 40
```

Toh condition true hogi ya false?

<details>
<summary>👀 Answer Reveal 😂</summary>

True, because 45 is greater than 40.

</details>

---

# PART 02 — THE if STATEMENT

## 2. What is an if Statement?

`if` statement ek condition evaluate karta hai.

Condition true hone par associated statement execute hota hai.

### Syntax

```c id="89a72f"
if (condition)
{
    // Statements
}
```

### Flowchart

```text id="c28p7b"
       START
         |
         v
    ┌─────────┐
    │Condition│
    └─────────┘
      /     \
   TRUE     FALSE
    |         |
    v         |
 Execute      |
 if body      |
    |         |
    └────┬────┘
         |
         v
        END
```

### Example 1 — Positive Number

```c id="2f1v8d"
#include <stdio.h>

int main(void)
{
    int number = 10;

    if (number > 0)
    {
        printf("Positive number\n");
    }

    return 0;
}
```

Output:

```text id="j83nvm"
Positive number
```

### Dry Run

| Step | Operation | Result |
|---|---|---|
| 1 | `number = 10` | 10 |
| 2 | `number > 0` | True |
| 3 | Execute if body | Yes |
| 4 | Print message | Positive number |

### Example 2 — Condition False

```c id="0t6ywt"
#include <stdio.h>

int main(void)
{
    int number = -5;

    if (number > 0)
    {
        printf("Positive number\n");
    }

    printf("Program completed\n");

    return 0;
}
```

Output:

```text id="4t1rrj"
Program completed
```

Because `number > 0` is false, the `if` body is skipped.

### Important Rule

C mein zero false hota hai aur nonzero true.

Example:

```c id="ik06pv"
if (5)
{
    printf("True");
}
```

Output:

```text id="v5p2tr"
True
```

```c id="1g6e2g"
if (0)
{
    printf("True");
}
```

No output from the `if` body.

---

# PART 03 — if-else STATEMENT

## 3. What is if-else?

Bhai, ab program ke paas two possible execution paths hain! 😂

Agar condition true hai → `if` block.

Agar condition false hai → `else` block.

### Syntax

```c id="y8m46q"
if (condition)
{
    // True block
}
else
{
    // False block
}
```

### Flowchart

```text id="v74j80"
          START
            |
            v
       ┌─────────┐
       │Condition│
       └─────────┘
         /     \
      TRUE     FALSE
       |         |
       v         v
    ┌──────┐  ┌──────┐
    │ if   │  │ else │
    │ body │  │ body │
    └──────┘  └──────┘
        \       /
         \     /
           |
           v
          END
```

### Example — Even or Odd

```c id="7yizox"
#include <stdio.h>

int main(void)
{
    int number;

    printf("Enter a number: ");

    if (scanf("%d", &number) != 1)
    {
        printf("Invalid input!\n");
        return 1;
    }

    if (number % 2 == 0)
    {
        printf("Even number\n");
    }
    else
    {
        printf("Odd number\n");
    }

    return 0;
}
```

Input:

```text id="b5g8s3"
Enter a number: 17
```

Output:

```text id="4d0z8z"
Odd number
```

### Dry Run

Input:

```text id="0r38w4"
17
```

Condition:

```c id="4x4k2y"
17 % 2 == 0
```

Calculation:

```text id="j6s8l3"
17 % 2 = 1

1 == 0

FALSE
```

Therefore `else` block executes.

### Engineering Application — Voting Eligibility

```c id="gq5g25"
#include <stdio.h>

int main(void)
{
    int age;

    printf("Enter your age: ");

    if (scanf("%d", &age) != 1)
    {
        printf("Invalid input!\n");
        return 1;
    }

    if (age >= 18)
    {
        printf("You are eligible to vote.\n");
    }
    else
    {
        printf("You are not eligible to vote.\n");
    }

    return 0;
}
```

---

# PART 04 — NESTED if STATEMENT

## 4. What is Nested if?

Nested `if` ka matlab hai ek `if` statement ke andar another `if` statement.

Jab ek decision ke baad additional decision lena ho, tab nested `if` useful hota hai.

### Syntax

```c id="5h70yp"
if (condition1)
{
    if (condition2)
    {
        // Statements
    }
}
```

### Visual Structure

```text id="nv34zg"
        Condition 1
             |
       ┌─────┴─────┐
       |           |
      TRUE        FALSE
       |
       v
   Condition 2
       |
  ┌────┴────┐
  |         |
 TRUE      FALSE
  |         |
  v         v
Execute   Skip
```

### Example — Login Validation

Suppose:

- Username correct hona chahiye.
- Password bhi correct hona chahiye.

```c id="v88y8v"
#include <stdio.h>

int main(void)
{
    int username_valid = 1;
    int password_valid = 1;

    if (username_valid)
    {
        if (password_valid)
        {
            printf("Login successful!\n");
        }
        else
        {
            printf("Incorrect password!\n");
        }
    }
    else
    {
        printf("Invalid username!\n");
    }

    return 0;
}
```

Output:

```text id="8f75gy"
Login successful!
```

### Dry Run

| Condition | Value | Execution |
|---|---:|---|
| `username_valid` | 1 | Enter outer if |
| `password_valid` | 1 | Enter inner if |
| Print | — | Login successful |

### Another Example — Largest of Three Numbers

```c id="5m2p2j"
#include <stdio.h>

int main(void)
{
    int a, b, c;

    printf("Enter three numbers: ");

    if (scanf("%d %d %d", &a, &b, &c) != 3)
    {
        printf("Invalid input!\n");
        return 1;
    }

    if (a >= b)
    {
        if (a >= c)
        {
            printf("Largest = %d\n", a);
        }
        else
        {
            printf("Largest = %d\n", c);
        }
    }
    else
    {
        if (b >= c)
        {
            printf("Largest = %d\n", b);
        }
        else
        {
            printf("Largest = %d\n", c);
        }
    }

    return 0;
}
```

Input:

```text id="xf1j7p"
10 25 15
```

Output:

```text id="i9b9dt"
Largest = 25
```

### 🧠 Your Turn!

Agar:

```c id="t3k6tr"
int a = 10;
int b = 20;
```

Aur:

```c id="q0o12r"
if (a > 5)
{
    if (b > 15)
    {
        printf("Hello");
    }
}
```

Kya print hoga?

<details>
<summary>👀 Reveal Answer</summary>

```text id="g0j2x2"
Hello
```

Both conditions are true.

</details>

---

# PART 05 — else-if LADDER

## 5. What is an else-if Ladder?

Ab maan le student ke marks ke according grade determine karna hai.

Rules:

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| Below 60 | F |

Kya har condition ke liye separate nested `if` likhenge?

Likhenge toh code spaghetti ban sakta hai! 😂🍝

Yahan `else-if` ladder useful hai.

### Syntax

```c id="r6y1zs"
if (condition1)
{
    // Block 1
}
else if (condition2)
{
    // Block 2
}
else if (condition3)
{
    // Block 3
}
else
{
    // Default block
}
```

### Flowchart

```text id="9h0j6k"
          START
            |
            v
       Condition 1?
        /       \
      YES        NO
       |          |
       v          v
    Block 1   Condition 2?
                /     \
              YES      NO
               |        |
               v        v
            Block 2  Condition 3?
                       /      \
                     YES       NO
                      |         |
                      v         v
                   Block 3   Else Block
                      |         |
                      └────┬────┘
                           |
                           v
                          END
```

### Example — Student Grading System

```c id="g2e3rh"
#include <stdio.h>

int main(void)
{
    int marks;

    printf("Enter marks: ");

    if (scanf("%d", &marks) != 1)
    {
        printf("Invalid input!\n");
        return 1;
    }

    if (marks < 0 || marks > 100)
    {
        printf("Invalid marks!\n");
    }
    else if (marks >= 90)
    {
        printf("Grade A\n");
    }
    else if (marks >= 80)
    {
        printf("Grade B\n");
    }
    else if (marks >= 70)
    {
        printf("Grade C\n");
    }
    else if (marks >= 60)
    {
        printf("Grade D\n");
    }
    else
    {
        printf("Grade F\n");
    }

    return 0;
}
```

Input:

```text id="j6x9nn"
Enter marks: 85
```

Output:

```text id="i3u7ja"
Grade B
```

### Dry Run

| Step | Condition | Result |
|---|---|---|
| 1 | `marks < 0 || marks > 100` | False |
| 2 | `marks >= 90` | False |
| 3 | `marks >= 80` | True |
| 4 | Execute Grade B | Yes |

Once a branch is selected, the remaining branches in that chain are skipped.

### ⚠️ Important Rule: Order Matters!

Incorrect:

```c id="7o6d5m"
if (marks >= 60)
{
    printf("Grade D");
}
else if (marks >= 90)
{
    printf("Grade A");
}
```

For marks 95, first condition is already true.

Output:

```text id="2bq7vw"
Grade D
```

Correct:

```c id="2f3y0m"
if (marks >= 90)
{
    printf("Grade A");
}
else if (marks >= 60)
{
    printf("Grade D");
}
```

**Professional Rule:** Specific or higher-priority ranges should be checked before broader overlapping ranges.

---

# PART 06 — switch STATEMENT

## 6. What is switch?

Jab ek expression ke possible values ke basis par different branches execute karni ho, `switch` useful hota hai.

Example:

Menu-driven calculator:

```text id="q0w3tz"
1. Addition
2. Subtraction
3. Multiplication
4. Division
```

User choice enter karega aur program corresponding operation execute karega.

### Syntax

```c id="5ozv2n"
switch (expression)
{
    case constant1:
        // Statements
        break;

    case constant2:
        // Statements
        break;

    default:
        // Default statements
}
```

### Important Components

| Component | Purpose |
|---|---|
| `switch` | Expression select karta hai |
| `case` | Possible constant value define karta hai |
| `break` | Switch execution se exit karta hai |
| `default` | No matching case hone par execute hota hai |

### Flowchart

```text id="h8w6d9"
          START
            |
            v
       Switch Value
            |
      ┌─────┼─────┐
      |     |     |
    Case1 Case2 Default
      |     |     |
      v     v     v
    Block Block  Block
      |     |     |
      └─────┼─────┘
            |
            v
           END
```

### Example — Day Selection

```c id="2yd8hx"
#include <stdio.h>

int main(void)
{
    int day;

    printf("Enter day number (1-7): ");

    if (scanf("%d", &day) != 1)
    {
        printf("Invalid input!\n");
        return 1;
    }

    switch (day)
    {
        case 1:
            printf("Monday\n");
            break;

        case 2:
            printf("Tuesday\n");
            break;

        case 3:
            printf("Wednesday\n");
            break;

        case 4:
            printf("Thursday\n");
            break;

        case 5:
            printf("Friday\n");
            break;

        case 6:
            printf("Saturday\n");
            break;

        case 7:
            printf("Sunday\n");
            break;

        default:
            printf("Invalid day number!\n");
    }

    return 0;
}
```

Input:

```text id="4n3yjd"
3
```

Output:

```text id="gj0f02"
Wednesday
```

---

## 7. Understanding break in switch

Bhai, `break` bhool gaya toh switch ka behaviour surprising ho sakta hai! 😂

Example:

```c id="2as1mv"
#include <stdio.h>

int main(void)
{
    int choice = 1;

    switch (choice)
    {
        case 1:
            printf("One\n");

        case 2:
            printf("Two\n");

        case 3:
            printf("Three\n");
    }

    return 0;
}
```

Output:

```text id="1umxup"
One
Two
Three
```

WHY?

Because matching `case 1` ke baad execution continue hota hai.

`break` nahi tha, toh control next case labels ke through fall through karta gaya.

### Correct Version

```c id="ngngcz"
switch (choice)
{
    case 1:
        printf("One\n");
        break;

    case 2:
        printf("Two\n");
        break;

    case 3:
        printf("Three\n");
        break;
}
```

Output:

```text id="5yrn2q"
One
```

### What is Fall-Through?

Jab ek case execute hone ke baad control next case ke statements mein continue karta hai, use fall-through kehte hain.

Kabhi-kabhi intentional fall-through useful hota hai.

Example:

```c id="2d13mi"
switch (grade)
{
    case 'A':
    case 'B':
        printf("Good performance\n");
        break;

    case 'C':
        printf("Average performance\n");
        break;

    default:
        printf("Needs improvement\n");
}
```

Yahan A aur B same block execute karte hain.

---

## 8. Rules of switch Statement

Important AKTU topic! 📚

1. `switch` expression ka type integer ya enumeration type hona chahiye, including permitted integer types such as `char`.
2. `case` labels constant expressions hone chahiye.
3. Case labels unique hone chahiye within the switch.
4. `break` optional hai.
5. `default` optional hai.
6. `default` usually unmatched values handle karta hai.
7. Case labels arbitrary runtime variables use nahi kar sakte.
8. `switch` directly strings compare nahi karta.
9. `case` labels ke andar suitable constant expressions use kiye ja sakte hain.
10. Switch ke control expression aur case values ke integer conversions relevant hote hain.

### Invalid Example

```c id="78b3t4"
int x = 10;
int y = 20;

switch (x)
{
    case y:
        printf("Hello");
}
```

Problem: `y` is not an integer constant expression suitable for a case label.

---

# PART 07 — NESTED SWITCH AND SWITCH VS if-else

## 9. Nested switch

Ek switch ke andar doosra switch use kiya ja sakta hai.

Example:

```c id="z66gjt"
#include <stdio.h>

int main(void)
{
    int category = 1;
    int option = 2;

    switch (category)
    {
        case 1:
            switch (option)
            {
                case 1:
                    printf("Student Profile\n");
                    break;

                case 2:
                    printf("Student Marks\n");
                    break;

                default:
                    printf("Invalid student option\n");
            }
            break;

        case 2:
            printf("Teacher Module\n");
            break;

        default:
            printf("Invalid category\n");
    }

    return 0;
}
```

Output:

```text id="w6m6jv"
Student Marks
```

### Important

Inner switch ka `break` inner switch se exit karta hai.

Outer switch ka `break` outer switch se exit karta hai.

---

## 10. switch vs if-else

| Feature | if-else | switch |
|---|---|---|
| Conditions | Complex expressions | Discrete constant values |
| Relational conditions | Supported | Not directly in case labels |
| Logical conditions | Supported | Not directly in case labels |
| Strings | Can compare using library functions | No direct string matching |
| Integer values | Supported | Supported |
| Character values | Supported | Supported |
| Fall-through | No case fall-through | Possible |
| Readability | Good for complex conditions | Good for menus and discrete choices |

### When to Use What?

Use `if-else`:

```c id="3r0f84"
if (marks >= 90)
{
    printf("A");
}
else if (marks >= 80)
{
    printf("B");
}
```

Use `switch`:

```c id="1j0b5m"
switch (choice)
{
    case 1:
        printf("Add");
        break;

    case 2:
        printf("Subtract");
        break;
}
```

**Professional Insight:** Choice syntax ke basis par nahi, problem requirements aur readability ke basis par kar.

---

# PART 08 — COMMON DECISION-MAKING BUGS

## 11. Bug 1 — Assignment Instead of Comparison

Incorrect:

```c id="2z3xxc"
if (a = 10)
{
    printf("Ten");
}
```

Correct:

```c id="1mbmzx"
if (a == 10)
{
    printf("Ten");
}
```

## 12. Bug 2 — Dangling else

Consider:

```c id="f4p7xs"
if (a > 0)
    if (b > 0)
        printf("Both positive");
    else
        printf("b is not positive");
```

`else` nearest unmatched `if` ke saath associate hota hai.

Yahan `else` inner `if` ka part hai.

### Professional Solution

Use braces:

```c id="s9w5mi"
if (a > 0)
{
    if (b > 0)
    {
        printf("Both positive");
    }
    else
    {
        printf("b is not positive");
    }
}
```

## 13. Bug 3 — Incorrect Condition Ordering

Incorrect:

```c id="w5wy8v"
if (marks >= 40)
{
    printf("Pass");
}
else if (marks >= 90)
{
    printf("Excellent");
}
```

90 marks wala student bhi first branch execute karega.

Correct:

```c id="92zd5x"
if (marks >= 90)
{
    printf("Excellent");
}
else if (marks >= 40)
{
    printf("Pass");
}
else
{
    printf("Fail");
}
```

## 14. Bug 4 — Missing break

Incorrect:

```c id="r9fljm"
switch (choice)
{
    case 1:
        printf("One");

    case 2:
        printf("Two");
}
```

Unexpected fall-through ho sakta hai.

Use `break` where independent cases are intended.

## 15. Bug 5 — Incorrect Logical Conditions

Incorrect:

```c id="o8k9mb"
if (age >= 18 || age <= 60)
```

Ye condition almost every integer ke liye true hogi.

Correct:

```c id="v2l9rn"
if (age >= 18 && age <= 60)
```

Age inclusive range 18–60 ke beech honi chahiye.

---

# PART 09 — FLOWCHARTS FOR DECISION MAKING

## 16. Flowchart Symbols

| Symbol | Purpose |
|---|---|
| Oval | Start/End |
| Parallelogram | Input/Output |
| Rectangle | Processing |
| Diamond | Decision |
| Arrow | Flow direction |

### Example: Positive or Negative

```text id="o1x8j6"
          START
            |
            v
       Input Number
            |
            v
       number >= 0?
         /      \
       YES       NO
        |         |
        v         v
    Positive   Negative
     or Zero
        |         |
        └────┬────┘
             |
             v
            END
```

### Flowchart Construction Rules

1. Flowchart should have a clear starting point.
2. Use proper symbols.
3. Decision branches should be labelled.
4. Arrows should show control flow.
5. Avoid ambiguous crossing lines.
6. Every execution path should reach a valid termination point unless the algorithm intentionally loops.

---

# PART 10 — COMPLETE ENGINEERING APPLICATION

## 17. Project: College Examination Result System

Ab team assignment! 😂🔥

Hum ek examination result program develop karenge.

### Requirements

Program should:

1. Student name accept kare.
2. Roll number accept kare.
3. Five subject marks accept kare.
4. Validate marks between 0 and 100.
5. Calculate total and average.
6. Determine pass/fail.
7. Assign grade.
8. Display result report.

### Complete C Program

```c id="7e6r2w"
#include <stdio.h>
#include <string.h>

int main(void)
{
    char name[50];

    int roll_number;
    int marks[5];

    int total = 0;
    float average;

    int i;
    int passed = 1;

    printf("================================\n");
    printf("   COLLEGE RESULT MANAGEMENT\n");
    printf("================================\n");

    printf("Enter student name: ");

    if (fgets(name, sizeof name, stdin) == NULL)
    {
        printf("Input error!\n");
        return 1;
    }

    name[strcspn(name, "\n")] = '\0';

    printf("Enter roll number: ");

    if (scanf("%d", &roll_number) != 1)
    {
        printf("Invalid roll number!\n");
        return 1;
    }

    if (roll_number <= 0)
    {
        printf("Invalid roll number!\n");
        return 1;
    }

    for (i = 0; i < 5; i++)
    {
        printf("Enter marks for subject %d: ", i + 1);

        if (scanf("%d", &marks[i]) != 1)
        {
            printf("Invalid marks input!\n");
            return 1;
        }

        if (marks[i] < 0 || marks[i] > 100)
        {
            printf("Marks must be between 0 and 100.\n");
            return 1;
        }

        total += marks[i];

        if (marks[i] < 40)
        {
            passed = 0;
        }
    }

    average = total / 5.0f;

    printf("\n================================\n");
    printf("          RESULT REPORT\n");
    printf("================================\n");

    printf("Name       : %s\n", name);
    printf("Roll Number: %d\n", roll_number);

    printf("Total Marks: %d / 500\n", total);
    printf("Average    : %.2f\n", average);

    if (!passed)
    {
        printf("Result     : FAIL\n");
        printf("Grade      : F\n");
    }
    else if (average >= 90)
    {
        printf("Result     : PASS\n");
        printf("Grade      : A\n");
    }
    else if (average >= 80)
    {
        printf("Result     : PASS\n");
        printf("Grade      : B\n");
    }
    else if (average >= 70)
    {
        printf("Result     : PASS\n");
        printf("Grade      : C\n");
    }
    else if (average >= 60)
    {
        printf("Result     : PASS\n");
        printf("Grade      : D\n");
    }
    else
    {
        printf("Result     : PASS\n");
        printf("Grade      : E\n");
    }

    printf("================================\n");

    return 0;
}
```

### Sample Interaction

```text id="s7j3zv"
================================
   COLLEGE RESULT MANAGEMENT
================================
Enter student name: Aman Singh
Enter roll number: 101
Enter marks for subject 1: 85
Enter marks for subject 2: 90
Enter marks for subject 3: 78
Enter marks for subject 4: 88
Enter marks for subject 5: 92

================================
          RESULT REPORT
================================
Name       : Aman Singh
Roll Number: 101
Total Marks: 433 / 500
Average    : 86.60
Result     : PASS
Grade      : B
================================
```

### Engineering Review

| Concept | Used In |
|---|---|
| `if` | Input validation |
| `if-else` | Pass/fail |
| `else-if` ladder | Grade assignment |
| Logical AND/OR | Range validation |
| Nested conditions | Multiple decision levels |
| `for` loop | Repeated subject input |
| `fgets()` | Full student name |
| `scanf()` | Numeric input |

### Important Note

Ye educational grading policy hai. Actual university regulations mein subject-wise passing criteria, practical marks, grace marks aur grading rules different ho sakte hain.

---

# PART 11 — TESTING AND DEBUGGING

## 18. Test Cases

| Test | Marks | Expected Result |
|---|---|---|
| TC01 | 95, 95, 95, 95, 95 | Pass, A |
| TC02 | 85, 85, 85, 85, 85 | Pass, B |
| TC03 | 75, 75, 75, 75, 75 | Pass, C |
| TC04 | 65, 65, 65, 65, 65 | Pass, D |
| TC05 | 55, 55, 55, 55, 55 | Pass, E |
| TC06 | One subject below 40 | Fail |
| TC07 | Negative marks | Reject |
| TC08 | Marks above 100 | Reject |
| TC09 | Non-numeric input | Reject |

### Compile with Warnings

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion result.c -o result
```

Warnings ko investigate karna professional development ka part hai.

---

# PART 12 — AKTU EXAM PREPARATION

## 19. Important Short Questions

1. Define decision-making statements in C.
2. What is an `if` statement?
3. What is an `if-else` statement?
4. Define nested `if`.
5. What is an `else-if` ladder?
6. Define the `switch` statement.
7. What is the use of `break`?
8. What is the purpose of `default`?
9. What is fall-through?
10. Differentiate `switch` and `if-else`.
11. What is dangling else?
12. Draw the flowchart of an `if-else` statement.

## 20. Important Long Questions

### Q1. Explain the if-else statement with syntax, flowchart and example.

Expected answer:

1. Definition.
2. Syntax.
3. Flowchart.
4. Program.
5. Output.
6. Explanation.

### Q2. Explain nested if and else-if ladder with examples.

Expected answer:

1. Definition.
2. Syntax.
3. Flowchart.
4. Program.
5. Dry run.
6. Difference.

### Q3. Explain switch statement with syntax and example.

Expected answer:

1. Definition.
2. Syntax.
3. Case labels.
4. Break.
5. Default.
6. Fall-through.
7. Program.

### Q4. Differentiate switch and if-else.

Expected answer:

1. Syntax.
2. Supported conditions.
3. Case labels.
4. Readability.
5. Applications.
6. Comparison table.

---

# PART 13 — GATE CSE PRACTICE

## 21. Output-Based Questions

### Question 1

```c id="p4w0so"
#include <stdio.h>

int main(void)
{
    int x = 10;

    if (x > 5)
        printf("A");

    printf("B");

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
AB
```

The first condition is true, so both print statements execute.

</details>

### Question 2

```c id="d7x6wi"
#include <stdio.h>

int main(void)
{
    int x = 5;

    if (x > 10)
        printf("A");
    else
        printf("B");

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
B
```

</details>

### Question 3

```c id="f9a2vn"
#include <stdio.h>

int main(void)
{
    int x = 2;

    switch (x)
    {
        case 1:
            printf("A");
            break;

        case 2:
            printf("B");

        case 3:
            printf("C");
            break;

        default:
            printf("D");
    }

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
BC
```

Case 2 matches, and execution falls through to case 3 because no `break` follows case 2.

</details>

### Question 4

```c id="w6m2qk"
#include <stdio.h>

int main(void)
{
    int x = 10;

    if (x > 5)
        if (x > 15)
            printf("A");
        else
            printf("B");

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
B
```

The `else` belongs to the nearest unmatched `if`.

</details>

### Question 5

What happens if no `case` matches and a `default` label exists?

<details>
<summary>👀 Reveal Answer</summary>

The `default` section executes, unless control reaches another point through an explicit jump or other control-flow mechanism.

</details>

---

# PART 14 — INTERVIEW AND VIVA PREPARATION

## 22. Frequently Asked Questions

**Q1. What is decision making in C?**

Selecting an execution path based on a condition.

**Q2. What is the difference between if and if-else?**

`if` provides an optional execution path. `if-else` provides two alternative paths.

**Q3. What is nested if?**

An `if` statement placed inside another conditional statement.

**Q4. What is an else-if ladder?**

A chain of conditions checked in sequence until one is true or the final `else` is reached.

**Q5. Why is break used in switch?**

To exit the switch statement and prevent unintended fall-through.

**Q6. Is break compulsory in switch?**

No. It is optional, but commonly used when independent cases are intended.

**Q7. Can switch compare strings directly?**

No. Standard C switch expressions require an appropriate integer or enumeration type.

**Q8. What is fall-through?**

Execution continuing into subsequent case sections because control has not exited the switch.

**Q9. What is dangling else?**

An `else` associates with the nearest unmatched `if`.

**Q10. Which is better: switch or if-else?**

It depends on the problem. `switch` is convenient for discrete constant choices; `if-else` handles complex Boolean and relational conditions.

---

# PART 15 — PROFESSIONAL INTERNSHIP SIMULATION

## 23. Assignment: Smart Campus Decision System

Congratulations, developer! 😂🔥

Ab teri team ko ek campus eligibility and service management module develop karna hai.

### Functional Requirements

System must:

1. Student age verify kare.
2. Student marks evaluate kare.
3. Scholarship eligibility determine kare.
4. Menu-based service selection provide kare.
5. Invalid menu choices reject kare.
6. Student status display kare.

### Suggested Menu

```text
================================
       SMART CAMPUS SYSTEM
================================

1. Check Voting Eligibility
2. Check Exam Result
3. Check Scholarship Eligibility
4. Display Student Status
5. Exit

Enter your choice:
```

### Acceptance Criteria

| Requirement | Marks |
|---|---:|
| Correct if implementation | 15 |
| Correct nested decisions | 15 |
| Correct else-if ladder | 15 |
| Correct switch implementation | 20 |
| Input validation | 15 |
| Testing | 10 |
| Code readability | 10 |
| **Total** | **100** |

### Test Scenarios

- Age below 18.
- Age equal to 18.
- Marks below passing threshold.
- Marks exactly equal to passing threshold.
- Marks above 90.
- Invalid menu choice.
- Invalid numeric input.

### Deliverables

1. `campus_system.c`
2. README.
3. Flowchart.
4. Test cases.
5. Sample execution.
6. Short design explanation.

---

# PART 16 — CHAPTER MASTERY CHECKLIST

## 24. Self-Assessment

- [ ] Decision-making concept.
- [ ] `if` statement.
- [ ] `if-else`.
- [ ] Nested `if`.
- [ ] `else-if` ladder.
- [ ] `switch`.
- [ ] `case`.
- [ ] `break`.
- [ ] `default`.
- [ ] Fall-through.
- [ ] Nested switch.
- [ ] switch vs if-else.
- [ ] Dangling else.
- [ ] Logical condition design.
- [ ] Decision flowcharts.
- [ ] Input validation.
- [ ] Testing decision branches.
- [ ] Debugging conditional logic.

---

# 🎉 CHAPTER 07 COMPLETE!

AREYYYYY BHAIIII! 😂🔥

Ab tera program sirf calculations nahi karega. Ab woh conditions evaluate karke different execution paths select kar sakta hai! 🧠💻

Tune seekha:

- `if`
- `if-else`
- Nested `if`
- `else-if` ladder
- `switch`
- `break`
- `default`
- Fall-through
- Decision flowcharts
- Real-world conditional logic

> **A programmer writes instructions. An engineer designs the decisions that make software behave correctly.** 🚀

---

# ⏭️ NEXT CHAPTER — CHAPTER 08

# Iteration: for, while, do-while

Agla chapter mein ek zabardast power unlock hone wali hai! 😂🔥

Computer ko ek kaam baar-baar karwana seekhenge:

1. `for` loop.
2. `while` loop.
3. `do-while` loop.
4. Entry-controlled vs exit-controlled loops.
5. Infinite loops.
6. Nested loops.
7. Loop dry runs.
8. Loop debugging.
9. Real-world repetitive processing.
10. Performance considerations.

**Engineering Mission:** Build an automated number-processing utility that can handle repeated operations without writing the same code again and again.
