# Chapter 08 — Iteration: for, while, do-while 🔁

> **Module 03 — C Programming Foundations**  
> **Part 02 — Programming Logic & Control Flow**

---

# 1. Learning Objectives 🎯

Is chapter ke end tak tu:

- Iteration aur looping ka concept deeply understand karega.
- `for`, `while` aur `do-while` loops implement kar payega.
- Entry-controlled aur exit-controlled loops mein difference samjhega.
- Loop execution ko dry run aur trace table se analyse karega.
- Infinite loops aur off-by-one errors debug kar payega.
- Input validation aur repeated processing implement kar payega.
- Real-world engineering problems mein loops ka use samajh payega.
- AKTU, GATE, interview aur practical programming questions solve kar payega.

**Engineering mindset:** Sirf loop ka syntax yaad nahi karna. Humein samajhna hai ki loop execute kaise hota hai, kab rukta hai aur galat hone par kya problems create karta hai. 🧑‍💻

---

# 2. Iteration Kya Hai? 🔁

Bhai, ek situation imagine kar.

Tujhe computer se ye output print karwana hai:

```text
Hello
Hello
Hello
Hello
Hello
```

Ab ek beginner kya karega?

```c
#include <stdio.h>

int main(void)
{
    printf("Hello\n");
    printf("Hello\n");
    printf("Hello\n");
    printf("Hello\n");
    printf("Hello\n");

    return 0;
}
```

Kaam toh ho gaya! Lekin agar 10,000 baar print karna ho toh? 💀

10,000 statements likhega? Keyboard ki jaan le lega kya? 😂

Yahin entry hoti hai **Iteration** ki.

## Definition

**Iteration is the process of repeatedly executing a block of statements as long as a specified condition remains true.**

Simple language mein:

Ek particular condition ke basis par statements ko repeatedly execute karna hi iteration kehlata hai.

C programming mein iteration perform karne ke liye three primary loops available hain:

1. `for` loop
2. `while` loop
3. `do-while` loop

## Real-life example 🏠

Soch, tu college ke examination hall mein hai.

Invigilator bolta hai:

"Jab tak saare students apni answer sheets submit nahi kar dete, tab tak checking process continue rahegi."

Yahan:

- Condition: Students ki answer sheets pending hain.
- Repeated action: Answer sheets collect karna.
- Termination: Sabhi answer sheets collect ho gayi.

Exactly isi concept ko programming mein iteration kehte hain.

---

# 3. Why Do We Need Loops? 🤔

Loops ke bina repeated operations likhna inefficient hota hai.

| Without loops | With loops |
|---|---|
| Repeated statements | Reusable execution block |
| More source code | Less source code |
| Difficult maintenance | Easier maintenance |
| More opportunities for mistakes | Centralized logic |
| Poor scalability | Better scalability |

## Industrial applications 🏭

Loops almost har software system mein milte hain.

| Industry | Loop ka application |
|---|---|
| Operating Systems | Process scheduling and event processing |
| Game Development | Game loop and frame updates |
| Networking | Processing incoming packets |
| Databases | Processing query results |
| Embedded Systems | Continuous sensor monitoring |
| Compilers | Processing tokens and source characters |
| Web Servers | Handling incoming requests |
| Robotics | Repeated sensor readings and control updates |

Example: Game engine mein game loop repeatedly:

1. Input receive karta hai.
2. Game state update karta hai.
3. Physics calculate karta hai.
4. Frame render karta hai.

Jab tak game active hai, game loop execute hota rehta hai. 🎮

---

# 4. Anatomy of a Loop 🧬

Kisi bhi loop ko understand karne ke liye uske basic components samajhna zaroori hai.

A typical loop mein ye components hote hain:

1. Initialization
2. Condition
3. Loop body
4. Update

## Visual representation

```text
       START
          |
          v
    INITIALIZATION
          |
          v
      CONDITION
          |
      +---+---+
      |       |
     TRUE    FALSE
      |       |
      v       v
   LOOP BODY  EXIT
      |
      v
     UPDATE
      |
      +---------> CONDITION
```

## Components explained

### 1. Initialization

Loop variable ko initial value dena.

```c
int i = 1;
```

### 2. Condition

Check karna ki loop execute hona chahiye ya nahi.

```c
i <= 5
```

### 3. Loop Body

Woh statements jo repeatedly execute honge.

```c
printf("%d\n", i);
```

### 4. Update

Loop variable ki value change karna.

```c
i++;
```

**Important:** Agar loop ki condition kabhi false nahi hoti, toh loop infinite ho sakta hai. 😵

---

# 5. The `while` Loop 🔄

Sabse pehle `while` loop samajhte hain.

## Definition

A `while` loop repeatedly executes a block of statements as long as its condition evaluates to true.

### Syntax

```c
while (condition)
{
    // statements
}
```

Condition:

- Non-zero value → True
- Zero value → False

## First C program using while

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    while (i <= 5)
    {
        printf("%d\n", i);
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

Wah bhai! 🎉 Sirf kuch lines mein 1 se 5 tak counting!

## Internal execution samajh

Maan le:

```c
int i = 1;
```

Ab execution:

1. `i` initialize hua.
2. Condition `i <= 5` check hui.
3. Condition true hai, loop body execute hui.
4. `i` print hua.
5. `i++` execute hua.
6. Control wapas condition par gaya.
7. Jab condition false hui, loop terminate ho gaya.

## Dry Run / Trace Table 📊

Code:

```c
int i = 1;

while (i <= 5)
{
    printf("%d ", i);
    i++;
}
```

| Iteration | i before condition | Condition | Printed | i after update |
|---|---:|---|---:|---:|
| 1 | 1 | True | 1 | 2 |
| 2 | 2 | True | 2 | 3 |
| 3 | 3 | True | 3 | 4 |
| 4 | 4 | True | 4 | 5 |
| 5 | 5 | True | 5 | 6 |
| Exit | 6 | False | — | — |

Final output:

```text
1 2 3 4 5
```

### Ab ek question! 🧠

Agar code mein:

```c
int i = 10;

while (i < 5)
{
    printf("Hello");
    i++;
}
```

Kya `Hello` print hoga?

Soch zara...

<details>
<summary>🤫 Answer reveal karne ke liye click kar!</summary>

Nahi! `Hello` ek baar bhi print nahi hoga.

Reason: `while` loop condition ko body execute karne se pehle check karta hai.

Initially:

```c
i = 10
```

Condition:

```c
10 < 5
```

False.

Isliye loop body skip ho jaati hai.

</details>

---

# 6. The `for` Loop 🚀

Ab aate hain most commonly used loop par.

Jab humein pata hota hai ki loop approximately kitni baar execute karna hai, tab `for` loop particularly convenient hota hai.

## Definition

A `for` loop is an iteration statement that combines initialization, condition checking and iteration expression in a single statement.

### Syntax

```c
for (initialization; condition; update)
{
    // statements
}
```

Iske three major expressions hote hain:

| Expression | Purpose |
|---|---|
| Initialization | Starting value set karta hai |
| Condition | Execution continue karna hai ya nahi |
| Update | Loop variable modify karta hai |

## Example: Print 1 to 5

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 5; i++)
    {
        printf("%d\n", i);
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

### Execution breakdown

```c
for (int i = 1; i <= 5; i++)
```

Isko teen parts mein divide kar:

```text
int i = 1    → Initialization
i <= 5       → Condition
i++          → Update
```

Execution order:

```text
Initialization
      |
      v
  Condition
      |
   +--+--+
   |     |
 TRUE  FALSE
   |     |
   v     v
 Body   Exit
   |
   v
 Update
   |
   +-------> Condition
```

**Important:** Initialization normally sirf ek baar execute hota hai. Condition har iteration se pehle check hoti hai. Update loop body ke baad execute hota hai.

## Dry Run

```c
for (int i = 1; i <= 4; i++)
{
    printf("%d ", i);
}
```

| Iteration | i | Condition | Output | Update |
|---|---:|---|---|---|
| 1 | 1 | True | 1 | i = 2 |
| 2 | 2 | True | 2 | i = 3 |
| 3 | 3 | True | 3 | i = 4 |
| 4 | 4 | True | 4 | i = 5 |
| Exit | 5 | False | — | — |

Output:

```text
1 2 3 4
```

## Multiple expressions in a `for` loop

C language mein comma operator ki help se multiple expressions likh sakte hain.

```c
#include <stdio.h>

int main(void)
{
    int i, j;

    for (i = 1, j = 5; i <= 5; i++, j--)
    {
        printf("%d %d\n", i, j);
    }

    return 0;
}
```

Output:

```text
1 5
2 4
3 3
4 2
5 1
```

Yahan:

- `i` increase ho raha hai.
- `j` decrease ho raha hai.

Dono variables ek hi loop mein update ho rahe hain. 😎

## Omitting expressions in `for`

C mein `for` loop ke expressions omit bhi kar sakte hain.

Example:

```c
int i = 1;

for (; i <= 5; )
{
    printf("%d ", i);
    i++;
}
```

Output:

```text
1 2 3 4 5
```

Yahan initialization aur update expressions loop ke bahar/body mein hain.

Ek empty condition ka matlab condition hamesha true hoti hai.

Example:

```c
for (;;)
{
    printf("Running...\n");
}
```

Ye infinite loop hai, jab tak koi external mechanism execution terminate na kare.

---

# 7. The `do-while` Loop 🔁

Ab teesra loop.

Iska behaviour thoda different hai.

`while` aur `for` loops pehle condition check karte hain, jabki `do-while` loop pehle body execute karta hai.

## Definition

A `do-while` loop executes its body first and checks the condition afterward.

### Syntax

```c
do
{
    // statements
}
while (condition);
```

**Dhyaan dena:** `do-while` ke end mein semicolon `;` mandatory hai.

## Example

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    do
    {
        printf("%d\n", i);
        i++;
    }
    while (i <= 5);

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

## Execution Flow

```text
       START
          |
          v
       LOOP BODY
          |
          v
        UPDATE
          |
          v
       CONDITION
          |
      +---+---+
      |       |
     TRUE    FALSE
      |       |
      v       v
  LOOP BODY  EXIT
```

## Special property: At least one execution

Ye `do-while` ki sabse important property hai.

Example:

```c
#include <stdio.h>

int main(void)
{
    int i = 10;

    do
    {
        printf("Hello World\n");
        i++;
    }
    while (i < 5);

    return 0;
}
```

Output:

```text
Hello World
```

Condition initially false thi, phir bhi `Hello World` print hua!

Kyun?

Kyunki `do-while` condition check karne se pehle body execute karta hai.

### Compare the behaviour

| Loop | Condition checked | Minimum executions |
|---|---|---:|
| `while` | Before body | 0 |
| `for` | Before body | 0 |
| `do-while` | After body | 1 |

Yaad rakh:

**`while` aur `for` = Pehle condition, phir kaam.**

**`do-while` = Pehle kaam, phir condition.** 😂

---

# 8. Difference Between for, while and do-while 📚

AKTU examination ke liye ye comparison important hai.

| Basis | for | while | do-while |
|---|---|---|---|
| Type | Entry-controlled | Entry-controlled | Exit-controlled |
| Initialization | Usually in loop header | Usually before loop | Usually before loop |
| Condition | Before execution | Before execution | After execution |
| Update | Usually in header | Usually in body | Usually in body |
| Minimum executions | 0 | 0 | 1 |
| Semicolon after condition | No | No | Yes |
| Common use | Known iteration count | Condition-based repetition | At-least-once execution |

## When should you use which loop?

### Use `for` when:

- Number of iterations is known or naturally represented by a counter.
- Counting or traversing a fixed range.
- Repeated calculations are required.

Example:

```c
for (int i = 1; i <= 100; i++)
{
    printf("%d\n", i);
}
```

### Use `while` when:

- Repetition depends on a condition.
- Number of iterations is not known beforehand.
- Input or event-based processing is required.

Example:

```c
while (balance > 0)
{
    printf("Balance is positive\n");
    balance--;
}
```

### Use `do-while` when:

- The body must execute at least once.
- Menu-driven programs are required.
- User interaction needs to happen before checking whether to repeat.

Example:

```c
do
{
    printf("1. Start\n");
    printf("2. Exit\n");
}
while (choice != 2);
```

---

# 9. Practical C Programs — Let's Build! 🛠️

Theory ho gayi, ab engineer banne ka time!

## Program 1: Print numbers from 1 to N

### Problem Statement

User se ek positive integer `N` input lo aur 1 se N tak numbers print karo.

### Logic

1. N input karo.
2. Counter `i = 1` initialize karo.
3. Jab tak `i <= N`, number print karo.
4. Counter increment karo.
5. Condition false hone par terminate karo.

### C Code

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter N: ");
    scanf("%d", &n);

    if (n < 1)
    {
        printf("Please enter a positive integer.\n");
        return 1;
    }

    for (int i = 1; i <= n; i++)
    {
        printf("%d ", i);
    }

    printf("\n");

    return 0;
}
```

### Sample Output

```text
Enter N: 5
1 2 3 4 5
```

### Complexity Analysis

- Time Complexity: `O(N)`
- Auxiliary Space Complexity: `O(1)`

Reason: Loop N times execute hota hai aur constant extra memory use hoti hai.

---

## Program 2: Sum of first N natural numbers

### Problem Statement

User se N input lo aur first N natural numbers ka sum calculate karo.

Example:

```text
N = 5

Sum = 1 + 2 + 3 + 4 + 5
Sum = 15
```

### C Code

```c
#include <stdio.h>

int main(void)
{
    int n;
    long long sum = 0;

    printf("Enter N: ");
    scanf("%d", &n);

    if (n < 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    for (int i = 1; i <= n; i++)
    {
        sum += i;
    }

    printf("Sum = %lld\n", sum);

    return 0;
}
```

### Dry Run

Suppose:

```text
N = 5
sum = 0
```

| Iteration | i | sum before | sum after |
|---|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |
| 4 | 4 | 6 | 10 |
| 5 | 5 | 10 | 15 |

Output:

```text
Sum = 15
```

### Complexity

- Time: `O(N)`
- Auxiliary Space: `O(1)`

**Engineering note:** `long long` bhi limited range rakhta hai. Large N ke liye arithmetic overflow ko consider karna zaroori hai.

---

## Program 3: Multiplication Table

### Problem Statement

User se ek number input lo aur uska multiplication table 1 se 10 tak print karo.

### C Code

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter a number: ");
    scanf("%d", &n);

    for (int i = 1; i <= 10; i++)
    {
        printf("%d x %d = %d\n", n, i, n * i);
    }

    return 0;
}
```

### Output

```text
Enter a number: 5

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

---

## Program 4: Calculate factorial using while

### Problem Statement

User se N input lo aur uska factorial calculate karo.

Mathematical definition:

```text
n! = n × (n-1) × (n-2) × ... × 1

0! = 1
```

Example:

```text
5! = 5 × 4 × 3 × 2 × 1
5! = 120
```

### C Code

```c
#include <stdio.h>

int main(void)
{
    int n;
    unsigned long long factorial = 1;

    printf("Enter a number (0-20): ");
    scanf("%d", &n);

    if (n < 0 || n > 20)
    {
        printf("Input out of supported range.\n");
        return 1;
    }

    int i = 1;

    while (i <= n)
    {
        factorial *= i;
        i++;
    }

    printf("Factorial = %llu\n", factorial);

    return 0;
}
```

### Dry Run: n = 5

| Iteration | i | factorial before | factorial after |
|---|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 2 | 1 | 2 |
| 3 | 3 | 2 | 6 |
| 4 | 4 | 6 | 24 |
| 5 | 5 | 24 | 120 |

Output:

```text
Factorial = 120
```

### Why restrict input to 20?

Standard C guarantees `unsigned long long` can represent at least values up to `18446744073709551615`.

`20!` fits in that range, but `21!` does not.

Isliye yahan 0–20 ka supported range choose kiya gaya hai.

---

## Program 5: Menu-driven Calculator using do-while

Ab ek practical application banate hain. 😎

### Problem Statement

Ek calculator banao jisme user:

1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Exit

Select kar sake.

Program tab tak menu show kare jab tak user Exit select na kare.

### C Code

```c
#include <stdio.h>

int main(void)
{
    int choice;
    double a, b;

    do
    {
        printf("\n===== CALCULATOR =====\n");
        printf("1. Addition\n");
        printf("2. Subtraction\n");
        printf("3. Multiplication\n");
        printf("4. Division\n");
        printf("5. Exit\n");

        printf("Enter your choice: ");
        scanf("%d", &choice);

        if (choice >= 1 && choice <= 4)
        {
            printf("Enter two numbers: ");
            scanf("%lf %lf", &a, &b);
        }

        switch (choice)
        {
            case 1:
                printf("Result = %.2f\n", a + b);
                break;

            case 2:
                printf("Result = %.2f\n", a - b);
                break;

            case 3:
                printf("Result = %.2f\n", a * b);
                break;

            case 4:
                if (b != 0)
                {
                    printf("Result = %.2f\n", a / b);
                }
                else
                {
                    printf("Error: Division by zero!\n");
                }
                break;

            case 5:
                printf("Calculator closed.\n");
                break;

            default:
                printf("Invalid choice!\n");
        }

    }
    while (choice != 5);

    return 0;
}
```

### Sample Interaction

```text
===== CALCULATOR =====
1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Exit

Enter your choice: 1
Enter two numbers: 10 20
Result = 30.00

===== CALCULATOR =====
1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Exit

Enter your choice: 5
Calculator closed.
```

### Why do-while?

Because menu ko minimum ek baar display karna zaroori hai.

Ye `do-while` ka natural use case hai.

**Production note:** Ye demonstration program valid numeric input assume karta hai. Production software mein `scanf` ka return value check karna, invalid input consume karna aur input range validate karna bhi zaroori hai.

---

# 10. Loop Control: Break and Continue Preview ⚡

Ab ek chhota preview.

Detailed discussion next chapter — **Chapter 09: Jump Statements** — mein karenge.

## break

`break` nearest enclosing loop ko immediately terminate kar deta hai.

Example:

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 10; i++)
    {
        if (i == 5)
        {
            break;
        }

        printf("%d ", i);
    }

    return 0;
}
```

Output:

```text
1 2 3 4
```

Jab `i == 5` hua, loop terminate ho gaya.

## continue

`continue` current iteration ke remaining statements skip karke next iteration par control transfer karta hai.

Example:

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 5; i++)
    {
        if (i == 3)
        {
            continue;
        }

        printf("%d ", i);
    }

    return 0;
}
```

Output:

```text
1 2 4 5
```

3 skip ho gaya.

**Important:** `for` loop mein `continue` ke baad update expression execute hota hai. `while` aur `do-while` mein control condition evaluation ki taraf jaata hai.

---

# 11. Infinite Loops ♾️

Ab ek dangerous-looking concept! 😂

## Definition

An infinite loop is a loop that continues executing indefinitely because its termination condition never becomes false, or because it has no effective termination mechanism.

Example:

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    while (i <= 5)
    {
        printf("%d ", i);
    }

    return 0;
}
```

Output:

```text
1 1 1 1 1 1 1 1 1 ...
```

Arre bhai! Ye 1 hi kyun print karta ja raha hai? 💀

### Bug analysis

Code mein:

```c
while (i <= 5)
```

Condition true hai.

Lekin loop body mein `i` ki value update hi nahi ho rahi.

Therefore:

```text
i = 1
i = 1
i = 1
i = 1
...
```

Condition kabhi false nahi hogi.

### Correct code

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    while (i <= 5)
    {
        printf("%d ", i);
        i++;
    }

    return 0;
}
```

Ab loop properly terminate ho jayega.

## Intentional infinite loops

Har infinite loop bug nahi hota.

Operating systems, embedded software aur event-driven systems mein continuous execution intentional ho sakta hai.

Example:

```c
while (1)
{
    // Continuously monitor a system event.
}
```

Production systems mein aise loops ko shutdown signals, event handling, blocking operations ya other termination mechanisms ke saath design kiya jaata hai.

---

# 12. Common Looping Errors 🐛

Professional programmer ki pehchaan sirf correct code likhna nahi, balki bugs identify aur prevent karna bhi hai.

## Error 1: Off-by-one error

```c
for (int i = 1; i < 5; i++)
{
    printf("%d ", i);
}
```

Output:

```text
1 2 3 4
```

Agar requirement 1 se 5 tak print karna tha, toh code incorrect hai.

Correct:

```c
for (int i = 1; i <= 5; i++)
{
    printf("%d ", i);
}
```

**Off-by-one error:** Jab loop ek iteration zyada ya kam execute hota hai.

## Error 2: Incorrect update

```c
int i = 1;

while (i <= 5)
{
    printf("%d ", i);
    i--;
}
```

Yahan `i` decrease ho raha hai.

Condition `i <= 5` continuously true rahegi for these decreasing values.

Result: Infinite loop.

## Error 3: Semicolon after loop

```c
for (int i = 1; i <= 5; i++);
{
    printf("Hello");
}
```

Output:

```text
Hello
```

Sirf ek baar!

Kyun?

Loop ke end mein semicolon ek empty statement ko loop body bana deta hai. Uske baad braces wala block independently execute hota hai.

Correct:

```c
for (int i = 1; i <= 5; i++)
{
    printf("Hello");
}
```

## Error 4: Incorrect condition

```c
int i = 1;

while (i >= 5)
{
    printf("%d", i);
    i++;
}
```

Condition initially false hai.

Isliye loop execute hi nahi hoga.

## Error 5: Accidental integer overflow

```c
int i = 1;

while (i > 0)
{
    i++;
}
```

Signed integer overflow C mein undefined behaviour hai.

Isliye aise code ko safe termination mechanism ke bina use nahi karna chahiye.

## Error 6: Modifying the loop variable unexpectedly

```c
for (int i = 1; i <= 10; i++)
{
    i += 2;
    printf("%d ", i);
}
```

Is code mein loop update aur body dono `i` ko modify kar rahe hain.

Output aur execution sequence expected counting se different hoga.

**Professional advice:** Loop control variable ko simple aur predictable rakho. Complex updates debugging difficult bana sakte hain.

---

# 13. Nested Loops — A Small Preview 🔲

Nested loop ka matlab hai ek loop ke andar doosra loop.

Example:

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 3; i++)
    {
        for (int j = 1; j <= 2; j++)
        {
            printf("i = %d, j = %d\n", i, j);
        }
    }

    return 0;
}
```

Output:

```text
i = 1, j = 1
i = 1, j = 2
i = 2, j = 1
i = 2, j = 2
i = 3, j = 1
i = 3, j = 2
```

Outer loop ki har iteration ke liye inner loop complete execute hota hai.

Agar outer loop 3 times aur inner loop 2 times execute hota hai, total inner-body executions:

```text
3 × 2 = 6
```

Nested loops ka detailed implementation, pattern programming aur number logic **Chapter 10** mein karenge.

---

# 14. Loop Invariant and Termination — Engineering Thinking 🧠

Ab thoda professional engineering level par jaate hain.

## Loop Invariant

A loop invariant is a condition or property that remains true at the beginning of every loop iteration.

Example: First N natural numbers ka sum calculate karna.

```c
int sum = 0;

for (int i = 1; i <= n; i++)
{
    sum += i;
}
```

Loop invariant:

**At the beginning of each iteration, `sum` contains the sum of all integers from 1 to `i - 1`.**

Example:

| i | sum before iteration | Meaning |
|---|---:|---|
| 1 | 0 | No numbers processed |
| 2 | 1 | 1 processed |
| 3 | 3 | 1 + 2 processed |
| 4 | 6 | 1 + 2 + 3 processed |
| 5 | 10 | 1 + 2 + 3 + 4 processed |

Ye reasoning humein prove karne mein help karti hai ki loop correct result produce kar raha hai.

## Loop Termination

Loop terminate karne ke liye generally humein:

1. Correct initial state.
2. Correct condition.
3. Progress-making update.
4. Reachable termination condition.

ensure karna hota hai.

Example:

```c
int i = 1;

while (i <= 10)
{
    printf("%d ", i);
    i++;
}
```

Har iteration mein `i` increase hota hai.

Eventually `i = 11` hoga aur condition false ho jayegi.

Therefore loop terminates.

---

# 15. Industrial Applications of Loops 🏭

Ab dekhte hain ki ye concepts real software engineering mein kaise use hote hain.

## A. Game Development 🎮

Game loop ka simplified example:

```c
while (game_running)
{
    process_input();
    update_game();
    render_frame();
}
```

Har iteration mein game ki state update hoti hai aur next frame render hota hai.

Actual game engines mein timing, frame pacing, synchronization, event processing aur rendering architecture bhi involved hote hain.

## B. Embedded Systems 🔌

A simplified sensor-monitoring loop:

```c
while (system_running)
{
    int temperature = read_temperature();

    if (temperature > 50)
    {
        activate_cooling();
    }
}
```

Yahan sensor data repeatedly read ho raha hai.

Actual embedded systems mein hardware-specific drivers, timing constraints, interrupts aur safety mechanisms bhi required ho sakte hain.

## C. Networking 🌐

Simplified packet-processing logic:

```c
while (server_running)
{
    receive_packet();
    process_packet();
}
```

Server repeatedly incoming packets process karta hai.

Real servers generally non-blocking I/O, event loops, concurrency aur resource management ka use bhi karte hain.

## D. Database Processing 🗄️

Simplified record-processing logic:

```c
while (records_available)
{
    read_record();
    validate_record();
    process_record();
}
```

Database systems large numbers of records process karte hain.

## Engineering takeaway

Loops sirf counting ke liye nahi hain.

**Loops are fundamental building blocks of repeated computation, event processing and continuous system operation.**

---

# 16. Performance and Efficiency ⚙️

Ek engineer ko ye bhi samajhna chahiye ki loop kitna work perform kar raha hai.

Example:

```c
for (int i = 0; i < n; i++)
{
    printf("%d ", i);
}
```

Agar `n = 100`, body 100 times execute hogi.

Agar `n = 100000`, body 100000 times execute hogi.

Isliye input size badhne par execution work bhi increase hota hai.

## Basic Complexity Table

| Loop structure | Approximate time complexity |
|---|---|
| One loop from 1 to N | O(N) |
| Two sequential loops of N iterations | O(N) |
| Two nested loops, each N iterations | O(N²) |
| Loop repeatedly dividing N by 2 | O(log N) |

Ye complexity examples tab apply hote hain jab loop body ka work constant ho aur stated iteration pattern follow kare.

**Important:** Sirf loop count dekhkar final complexity decide mat karna. Loop body ke andar kya operations ho rahe hain, woh bhi matter karta hai.

---

# 17. Debugging and Testing Lab 🔬

Ek professional developer code ko sirf run nahi karta. Woh systematically test karta hai.

Consider:

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter N: ");
    scanf("%d", &n);

    int sum = 0;

    for (int i = 1; i <= n; i++)
    {
        sum += i;
    }

    printf("Sum = %d\n", sum);

    return 0;
}
```

### Test cases

| Input | Expected output |
|---:|---|
| 1 | Sum = 1 |
| 2 | Sum = 3 |
| 5 | Sum = 15 |
| 10 | Sum = 55 |
| 0 | Sum = 0 |
| -5 | Sum = 0 |

Observe: Negative input ke liye code zero return kar raha hai, lekin requirement agar positive N hai toh negative input reject hona chahiye.

Isliye validation add karna hoga.

### Compiler commands

GCC use kar raha hai toh:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -g main.c -o main
```

Linux/macOS:

```bash
./main
```

Windows PowerShell:

```powershell
.\main.exe
```

Compiler warnings ko ignore mat karna. Warnings frequently potential programming errors indicate karti hain.

---

# 18. AKTU Examination Preparation 🎓

Ab exam-oriented preparation.

## A. Important Definitions

**Q1. Define iteration.**

Iteration is the process of repeatedly executing a set of statements until a specified condition becomes false.

**Q2. What is a loop?**

A loop is a control structure that allows repeated execution of a block of statements based on a condition.

**Q3. What is an entry-controlled loop?**

A loop in which the condition is checked before executing the loop body is called an entry-controlled loop.

Examples: `for`, `while`.

**Q4. What is an exit-controlled loop?**

A loop in which the condition is checked after executing the loop body is called an exit-controlled loop.

Example: `do-while`.

## B. Important AKTU-Style Questions

Ye practice questions hain, official previous-year questions hone ka claim nahi hai.

### 2 Marks

1. Define iteration.
2. What is an infinite loop?
3. Define entry-controlled loop.
4. Define exit-controlled loop.
5. State the difference between `while` and `do-while`.
6. What is the purpose of the update expression in a `for` loop?

### 5 Marks

1. Explain the syntax and working of a `for` loop with an example.
2. Explain the `while` loop with a flowchart.
3. Differentiate between entry-controlled and exit-controlled loops.
4. Explain the working of `do-while` with a suitable program.
5. Explain infinite loops and their causes.

### 10 Marks

1. Explain `for`, `while` and `do-while` loops with syntax, flowcharts and suitable examples.
2. Write a C program to calculate the factorial of a number using a loop.
3. Write a C program to calculate the sum of first N natural numbers.
4. Explain the differences between different looping statements in C with suitable examples.

## C. AKTU Answer-Writing Strategy

Agar question aaye:

**"Explain different looping statements in C."**

Toh answer ka structure:

1. Definition of iteration.
2. Types of loops.
3. Syntax of each loop.
4. Flowchart of each loop.
5. Example program.
6. Difference table.
7. Conclusion.

Flowchart aur comparison table banane se answer structured aur easy to evaluate ho jaata hai.

---

# 19. GATE CSE Practice 🧠

Ab thoda brain exercise.

## Question 1

What is the output?

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    while (i <= 4)
    {
        printf("%d ", i);
        i += 2;
    }

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

Output:

```text
1 3
```

Dry run:

| i | Condition | Output | Update |
|---|---|---|---|
| 1 | True | 1 | 3 |
| 3 | True | 3 | 5 |
| 5 | False | — | Exit |

</details>

## Question 2

What is the output?

```c
#include <stdio.h>

int main(void)
{
    int i = 5;

    do
    {
        printf("%d ", i);
        i--;
    }
    while (i > 5);

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

Output:

```text
5
```

Reason:

`do-while` executes the body before checking the condition.

First execution prints 5 and decreases i to 4.

Then:

```c
4 > 5
```

False.

Loop terminates.

</details>

## Question 3

How many times will the loop execute?

```c
for (int i = 2; i <= 20; i += 3)
{
    printf("%d ", i);
}
```

<details>
<summary>💡 Reveal Answer</summary>

Output:

```text
2 5 8 11 14 17 20
```

Total iterations = 7.

</details>

---

# 20. Interview and Viva Questions 🎤

| Question | Expected understanding |
|---|---|
| What is iteration? | Repeated execution of statements |
| Which loops are entry-controlled? | `for` and `while` |
| Which loop is exit-controlled? | `do-while` |
| Which loop executes at least once? | `do-while` |
| Can a `for` loop be infinite? | Yes |
| Can initialization be omitted in `for`? | Yes |
| What is an off-by-one error? | Incorrect iteration boundary |
| What causes an infinite loop? | Missing or ineffective termination |
| Is a semicolon required after `do-while`? | Yes |
| Can loops be nested? | Yes |

### Interview Challenge

**Question:** Can we write a `while` loop that executes exactly once?

<details>
<summary>💡 Reveal Answer</summary>

Yes.

```c
int i = 0;

while (i == 0)
{
    printf("Executed once");
    i++;
}
```

First iteration: condition true.

After increment: `i = 1`.

Next condition: false.

Therefore exactly one execution.

</details>

---

# 21. Internship Simulation — Build a Student Attendance Processor 💼

Ab tu internship-style assignment solve karega.

## Project Name

**Student Attendance Processing System**

### Problem Statement

Ek college ko aisa program chahiye jo N students ki attendance percentages input kare aur overall attendance statistics calculate kare.

### Requirements

Program should:

1. Total students input kare.
2. Har student ki attendance percentage input kare.
3. Sabhi students ki attendance ka total calculate kare.
4. Average attendance calculate kare.
5. 75% ya usse zyada attendance wale students count kare.
6. 75% se kam attendance wale students count kare.

### Example

Input:

```text
Total students: 5

Attendance:
80
60
90
70
100
```

Expected output:

```text
Total students: 5
Average attendance: 80.00%

Eligible students: 3
Below 75%: 2
```

### Engineering Requirements

- Loop ka use mandatory hai.
- Invalid attendance percentage reject karni hai.
- Attendance range 0–100 honi chahiye.
- Average calculation correct honi chahiye.
- Division by zero avoid karna hai.
- Meaningful variable names use karne hain.

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Correct loop implementation | 20 |
| Input validation | 20 |
| Correct calculations | 20 |
| Edge-case handling | 15 |
| Code readability | 10 |
| Testing | 10 |
| Documentation | 5 |
| Total | 100 |

**Deliverables:**

1. `main.c`
2. Sample input/output
3. Dry-run table
4. Test cases
5. Short README

Yahi hota hai real engineering workflow — requirements se implementation aur testing tak. 🚀

---

# 22. Ultimate Practice Problem Bank 🏋️

Ab apni practice shuru kar.

## Level 1 — Beginner 🟢

1. Print numbers from 1 to 100.
2. Print numbers from 100 to 1.
3. Print all even numbers between 1 and N.
4. Print all odd numbers between 1 and N.
5. Print multiplication table of a number.
6. Calculate sum of first N natural numbers.
7. Calculate factorial of a number.
8. Print first N multiples of 7.
9. Calculate sum of even numbers from 1 to N.
10. Print numbers divisible by both 3 and 5.

## Level 2 — Intermediate 🟡

1. Count digits in an integer.
2. Calculate sum of digits.
3. Reverse a number.
4. Check whether a number is palindrome.
5. Check whether a number is prime.
6. Generate Fibonacci series.
7. Calculate GCD using iteration.
8. Calculate LCM using GCD.
9. Check Armstrong number.
10. Calculate power of a number without using `pow()`.

## Level 3 — Advanced 🔴

1. Print all prime numbers in a given range.
2. Find all perfect numbers in a range.
3. Convert decimal to binary using repeated division.
4. Find the sum of a series.
5. Find the largest digit in a number.
6. Find the smallest digit in a number.
7. Check whether a number is a strong number.
8. Find all Armstrong numbers in a range.
9. Implement a number-guessing game.
10. Build a menu-driven mathematical utility.

**Note:** Nested loops, detailed number patterns aur advanced number logic Chapter 10 mein systematically cover honge.

---

# 23. Chapter Assessment — Your Turn! 🧪

Bhai, ab dekhte hain concept kitna samajh aaya.

Answers khud solve karne ki koshish kar. Answer key neeche hidden hai.

## Part A — Conceptual Questions

**Q1.** Iteration kya hota hai?

**Q2.** `while` aur `do-while` mein fundamental difference kya hai?

**Q3.** Entry-controlled aur exit-controlled loop kya hote hain?

**Q4.** Kya `for` loop infinite ho sakta hai?

**Q5.** Off-by-one error kya hota hai?

## Part B — Predict the Output

**Q6.**

```c
int i;

for (i = 1; i <= 5; i++)
{
    printf("%d ", i * 2);
}
```

Output?

**Q7.**

```c
int i = 10;

while (i < 5)
{
    printf("Hello");
}
```

Output?

**Q8.**

```c
int i = 1;

do
{
    printf("%d ", i);
    i++;
}
while (i <= 3);
```

Output?

**Q9.**

```c
int i = 1;

for (; i <= 5; )
{
    printf("%d ", i);
    i += 2;
}
```

Output?

## Part C — Programming Challenges

**Q10.** Write a C program to calculate the sum of digits of an integer.

**Q11.** Write a C program to reverse a number using `while`.

**Q12.** Write a C program to check whether a number is prime.

**Q13.** Write a C program to generate the Fibonacci series up to N terms.

**Q14.** Write a menu-driven program using `do-while`.

---

## Hidden Answer Key 🔐

<details>
<summary>🎯 Click to reveal conceptual answers</summary>

1. Repeated execution of statements based on a condition.
2. `while` checks before execution; `do-while` checks afterward.
3. Entry-controlled checks condition first; exit-controlled checks after body execution.
4. Yes, for example `for (;;)`.
5. Loop executes one iteration more or less than required.

</details>

<details>
<summary>🎯 Click to reveal output answers</summary>

**Q6:**

```text
2 4 6 8 10
```

**Q7:**

No output. Initial condition is false.

**Q8:**

```text
1 2 3
```

**Q9:**

```text
1 3 5
```

</details>

---

# 24. Mastery Checklist ✅

Chapter 08 complete tab consider karna jab tu:

- [ ] Iteration ka meaning explain kar sake.
- [ ] Loop ke four components identify kar sake.
- [ ] `while` loop independently implement kar sake.
- [ ] `for` loop independently implement kar sake.
- [ ] `do-while` loop independently implement kar sake.
- [ ] Entry-controlled aur exit-controlled loops differentiate kar sake.
- [ ] Loop dry run aur trace table bana sake.
- [ ] Infinite loop identify aur debug kar sake.
- [ ] Off-by-one errors prevent kar sake.
- [ ] Factorial, sum aur multiplication table programs solve kar sake.
- [ ] Loop invariant ka basic concept explain kar sake.
- [ ] Student Attendance Processing System implement kar sake.

---

# 25. What's Next? 🚀

## Chapter 09 — Jump Statements: break, continue, goto, return

Abhi tak humne seekha ki loops ko start, execute aur terminate kaise karte hain.

Next chapter mein seekhenge ki program ke normal control flow ko intentionally modify kaise karte hain.

Topics:

- `break` — Loop ya switch se exit.
- `continue` — Current iteration skip.
- `goto` — Label-based control transfer.
- `return` — Function execution terminate karna aur control return karna.
- Nested control-flow behaviour.
- Real-world debugging and code-quality considerations.

**One important lesson:** Control flow ko samajhne wala programmer code ko sirf likhta nahi, execution ko reason bhi kar sakta hai. 🧠

---

# Final Words — Senior Engineer Ki Advice ❤️

Yaar, loops C programming ka foundation hain.

Aage arrays, strings, searching, sorting, data structures aur algorithms mein loops ka use baar-baar hoga.

Agar loops ki execution samajh aa gayi, toh aage ki programming kaafi easier ho jayegi.

**Ek golden rule yaad rakh:**

> Code ko sirf dekhkar mat samajh. Uski har iteration ko paper par trace kar. Jab tak tu manually execution predict nahi kar sakta, tab tak concept fully mastered nahi hua.

**Learn → Code → Dry Run → Debug → Test → Build.** 🔥

Ab keyboard utha, compiler khol aur practice kar, mere future software engineer! 😂💻
