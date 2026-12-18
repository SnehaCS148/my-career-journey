# Chapter 09 — Jump Statements: break, continue, goto, return ⚡

> **Module 03 — C Programming Foundations**  
> **Part 02 — Programming Logic & Control Flow**

---

# 1. Learning Objectives 🎯

Is chapter ke end tak tu:

- Jump statements ka purpose understand karega.
- `break` statement se loops aur switch terminate kar payega.
- `continue` statement se current iteration skip kar payega.
- `goto` statement aur labels ka working samjhega.
- `return` statement se functions se values return kar payega.
- Nested loops mein jump statements ka behaviour analyse karega.
- Jump statements ke practical applications aur limitations samjhega.
- Control-flow bugs identify aur debug kar payega.

**Engineering goal:** Program ka execution flow predict karna aur control transfer ko intentionally design karna. 🧠

---

# 2. Jump Statements Kya Hote Hain? ⚡

Bhai, imagine kar ki tu ek game khel raha hai. 🎮

Game mein normal sequence chal raha hai:

```text
Start
  |
  v
Level 1
  |
  v
Level 2
  |
  v
Level 3
  |
  v
Finish
```

Lekin suddenly:

- Game over ho gaya.
- Current level skip karna hai.
- Kisi special checkpoint par jump karna hai.
- Current function se result lekar bahar aana hai.

Kya har situation mein normal sequence follow karna zaroori hai?

Bilkul nahi! 😂

Programming mein kuch statements execution ke normal sequential flow ko modify karte hain.

Inhe **Jump Statements** kehte hain.

## Definition

Jump statements are control-flow statements that transfer program execution from one point to another.

C language mein four primary jump statements hain:

| Statement | Purpose |
|---|---|
| `break` | Nearest enclosing loop or switch se exit |
| `continue` | Current loop iteration skip |
| `goto` | Same function ke labelled statement par transfer |
| `return` | Current function terminate karke caller ko control return |

In chaaron ka behaviour alag hai. Inhe mix mat kar dena, warna debugging mein dimaag ka dahi ho jayega! 😂

---

# 3. The `break` Statement 🛑

## 3.1 Definition

The `break` statement immediately terminates the nearest enclosing loop or switch statement and transfers control to the statement following it.

Simple language:

**Jab `break` execute hota hai, toh nearest loop ya switch se bahar nikal jaate hain.**

## 3.2 Syntax

```c
break;
```

Bas! Itna simple.

## 3.3 Example: Break in a for loop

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

### Output

```text
1 2 3 4
```

Arre bhai, 5 kyun print nahi hua? 🤔

Kyunki jab `i == 5` hua, `break` execute ho gaya.

Loop immediately terminate ho gaya.

## 3.4 Internal Execution

```text
       START
         |
         v
    i = 1 to 10
         |
         v
      i == 5?
       /   \
     NO     YES
     |       |
     v       v
   PRINT   BREAK
     |       |
     v       v
   UPDATE   EXIT
     |
     +-------> CONDITION
```

## 3.5 Dry Run

| Iteration | i | Condition `i == 5` | Action |
|---|---:|---|---|
| 1 | 1 | False | Print 1 |
| 2 | 2 | False | Print 2 |
| 3 | 3 | False | Print 3 |
| 4 | 4 | False | Print 4 |
| 5 | 5 | True | Execute break |

Final output:

```text
1 2 3 4
```

Notice: `break` execute hone ke baad loop ka update expression bhi execute nahi hota.

---

## 3.6 Practical Application: Search for an Element 🔍

Imagine kar, tujhe 1000 student records mein ek particular roll number find karna hai.

Jaise hi required record mil jaaye, search stop kar sakte hain.

Simplified example:

```c
#include <stdio.h>

int main(void)
{
    int roll_numbers[] = {101, 102, 103, 104, 105};
    int target = 103;
    int found = 0;

    for (int i = 0; i < 5; i++)
    {
        if (roll_numbers[i] == target)
        {
            found = 1;
            break;
        }
    }

    if (found)
    {
        printf("Student found!\n");
    }
    else
    {
        printf("Student not found!\n");
    }

    return 0;
}
```

### Output

```text
Student found!
```

### Engineering Explanation

- Array mein records sequentially check ho rahe hain.
- Target milte hi search terminate ho jaati hai.
- Unnecessary comparisons avoid ho jaate hain.

Ye linear search ka simple example hai. Arrays aur searching ko aage detail mein cover karenge.

---

# 4. `break` in switch Statement 🔀

Ab ek important point!

`break` sirf loops mein use nahi hota. `switch` statements mein bhi use hota hai.

Example:

```c
#include <stdio.h>

int main(void)
{
    int choice = 2;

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

        default:
            printf("Invalid choice\n");
    }

    return 0;
}
```

Output:

```text
Two
```

`break` switch statement se bahar transfer karta hai.

### What happens without break?

```c
#include <stdio.h>

int main(void)
{
    int choice = 2;

    switch (choice)
    {
        case 1:
            printf("One\n");

        case 2:
            printf("Two\n");

        case 3:
            printf("Three\n");

        default:
            printf("Invalid choice\n");
    }

    return 0;
}
```

Output:

```text
Two
Three
Invalid choice
```

Is behaviour ko **fall-through** kehte hain.

Jab matching case milta hai, execution us case se start hota hai aur subsequent cases mein continue karta hai, jab tak `break` ya switch ka end na aa jaaye.

**Professional tip:** Intentional fall-through ko clearly document karo. Accidental fall-through bugs create kar sakta hai.

---

# 5. The `continue` Statement ⏭️

Ab aate hain doosre jump statement par.

`break` poora loop terminate kar deta tha.

Lekin `continue` sirf current iteration skip karta hai.

## 5.1 Definition

The `continue` statement skips the remaining statements in the current iteration of a loop and proceeds to the next iteration.

Simple language:

**Current round cancel, next round start!** 😂

## 5.2 Syntax

```c
continue;
```

## 5.3 Example: Skip number 3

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

### Output

```text
1 2 4 5
```

3 skip ho gaya.

Lekin loop terminate nahi hua.

## 5.4 Internal Execution

```text
        START
          |
          v
       CONDITION
          |
          v
       LOOP BODY
          |
          v
       i == 3?
        /   \
      YES    NO
       |      |
       v      v
   CONTINUE  PRINT
       |      |
       |      v
       |    UPDATE
       |      |
       +------+
          |
          v
       CONDITION
```

---

# 6. break vs continue — The Most Important Difference ⚔️

Exam aur interviews dono ke liye important.

| Basis | break | continue |
|---|---|---|
| Purpose | Loop terminate | Current iteration skip |
| Loop execution | Stops | Continues |
| Remaining iterations | Not executed | Executed normally |
| Used in loops | Yes | Yes |
| Used in switch | Yes | No, not as a switch-control statement |
| Control transfer | After nearest loop/switch | Next iteration |

## Visual Comparison

Suppose:

```c
for (int i = 1; i <= 5; i++)
{
    if (i == 3)
    {
        // break or continue
    }

    printf("%d ", i);
}
```

### Case A: Using break

```c
if (i == 3)
{
    break;
}
```

Output:

```text
1 2
```

### Case B: Using continue

```c
if (i == 3)
{
    continue;
}
```

Output:

```text
1 2 4 5
```

Yaad rakh:

- `break` = Game over.
- `continue` = Current round skip.

---

# 7. Important Difference: continue in Different Loops ⚠️

Ye ek common programming trap hai.

`continue` ka exact control-transfer behaviour loop type par depend karta hai.

## 7.1 In for loop

```c
for (int i = 1; i <= 5; i++)
{
    if (i == 3)
    {
        continue;
    }

    printf("%d ", i);
}
```

`continue` ke baad `for` loop ka iteration expression execute hota hai.

Execution:

```text
Body → continue → Update → Condition
```

## 7.2 In while loop

```c
int i = 0;

while (i < 5)
{
    i++;

    if (i == 3)
    {
        continue;
    }

    printf("%d ", i);
}
```

Output:

```text
1 2 4 5
```

`continue` ke baad condition check hoti hai.

Execution:

```text
Body → continue → Condition
```

Notice that `i++` was placed before `continue`.

Agar increment ko `continue` ke baad likhte, toh `i == 3` par loop stuck ho sakta tha.

## 7.3 In do-while loop

```c
int i = 0;

do
{
    i++;

    if (i == 3)
    {
        continue;
    }

    printf("%d ", i);
}
while (i < 5);
```

Output:

```text
1 2 4 5
```

`continue` ke baad `do-while` ki condition evaluate hoti hai.

### Quick Reference

| Loop | After continue |
|---|---|
| for | Iteration expression, then condition |
| while | Condition |
| do-while | Condition |

---

# 8. The `goto` Statement 🚨

Ab aaya woh statement jiska naam sunke experienced programmers thoda serious ho jaate hain. 😂

`goto` powerful hai, lekin careless use code ko confusing bana sakta hai.

## 8.1 Definition

The `goto` statement transfers program control unconditionally to a labelled statement within the same function.

Simple language:

Program ko same function ke andar kisi labelled location par jump karwa sakte hain.

## 8.2 Syntax

```c
goto label;

/* Some statements */

label:
    statement;
```

Yahan:

- `goto` keyword hai.
- `label` ek identifier hai.
- Label ke baad colon `:` mandatory hai.

## 8.3 Example

```c
#include <stdio.h>

int main(void)
{
    printf("Start\n");

    goto destination;

    printf("This will be skipped\n");

destination:
    printf("Reached destination\n");

    return 0;
}
```

### Output

```text
Start
Reached destination
```

Kyun?

`goto destination;` execute hote hi control labelled statement par transfer ho gaya.

Beech ka `printf` execute nahi hua.

## 8.4 Flowchart

```text
       START
         |
         v
    PRINT Start
         |
         v
  goto destination
         |
         |
         v
     destination:
         |
         v
 PRINT Reached destination
         |
         v
        END
```

---

# 9. goto with Loops 🔄

`goto` loops ke saath bhi use ho sakta hai.

Example:

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

repeat:

    printf("%d ", i);

    i++;

    if (i <= 5)
    {
        goto repeat;
    }

    return 0;
}
```

Output:

```text
1 2 3 4 5
```

Yahan `goto` labelled location par repeatedly control transfer kar raha hai.

Lekin bhai, ek sawaal!

Jab `for` aur `while` loops already available hain, toh isi kaam ke liye `goto` kyun use karein? 🤔

Exactly! Generally nahi karna chahiye.

Structured loops code ko readable, maintainable aur predictable banate hain.

---

# 10. Why goto Is Usually Avoided? 🧨

Excessive `goto` use se code ka control flow difficult to understand ho sakta hai.

Example:

```c
start:
    // Operation A

    goto middle;

middle:
    // Operation B

    goto finish;

finish:
    // Operation C
```

Agar labels aur jumps bahut saare ho jaayein, toh code ka execution trace karna difficult ho jaata hai.

Is problem ko historically **spaghetti code** kaha jaata hai.

## Problems caused by excessive goto

1. Readability decrease hoti hai.
2. Control flow difficult ho jaata hai.
3. Debugging complicated ho sakti hai.
4. Maintenance difficult ho jaati hai.
5. Logic errors introduce ho sakte hain.

## Is goto always bad?

Nahi!

C programming mein kuch specialized situations mein `goto` useful ho sakta hai.

Example:

- Multiple resource allocations ke baad centralized cleanup.
- Complex error-handling paths.
- Carefully structured low-level systems code.

### Resource Cleanup Example

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    FILE *file = fopen("data.txt", "r");

    if (file == NULL)
    {
        goto cleanup;
    }

    printf("File opened successfully.\n");

    fclose(file);

cleanup:
    printf("Cleanup section reached.\n");

    return 0;
}
```

Ye demonstration hai, jisme cleanup label ek common exit point show karta hai.

Actual resource-management code mein ensure karna zaroori hai ki har acquired resource exactly once release ho aur invalid resources access na hon.

**Engineering rule:** `goto` ko default control-flow mechanism mat banao. Structured alternatives ko preference do.

---

# 11. The `return` Statement ↩️

Ab chaaron mein se sabse frequently used statement.

`return` function execution terminate karta hai aur control calling function ko wapas transfer karta hai.

## 11.1 Definition

The `return` statement terminates the execution of the current function and optionally returns a value to its caller.

## 11.2 Syntax

For a function returning a value:

```c
return expression;
```

For a void function:

```c
return;
```

## 11.3 Example: Returning an integer

```c
#include <stdio.h>

int add(int a, int b)
{
    return a + b;
}

int main(void)
{
    int result = add(10, 20);

    printf("Sum = %d\n", result);

    return 0;
}
```

### Output

```text
Sum = 30
```

## Internal Execution

```text
          main()
             |
             v
       add(10, 20)
             |
             v
        a + b = 30
             |
             v
       return 30
             |
             v
          main()
             |
             v
      result = 30
             |
             v
       Print result
```

Yahan `add()` function ne 30 return kiya aur `main()` ne result receive kar liya.

---

# 12. return in void Functions

A `void` function koi value return nahi karta.

Example:

```c
#include <stdio.h>

void greet(void)
{
    printf("Hello Engineer!\n");
    return;
}

int main(void)
{
    greet();

    printf("Back in main.\n");

    return 0;
}
```

Output:

```text
Hello Engineer!
Back in main.
```

`return;` void function ko terminate karta hai.

Void function ke end tak pahunchne par bhi function automatically return karta hai. Isliye final `return;` optional hai.

---

# 13. Early Return — Professional Coding Technique 🚀

Kabhi-kabhi function ke start mein hi invalid input detect karke return kar dena better hota hai.

Example:

```c
#include <stdio.h>

int divide(int a, int b)
{
    if (b == 0)
    {
        printf("Error: Division by zero.\n");
        return -1;
    }

    return a / b;
}

int main(void)
{
    int result = divide(10, 2);

    printf("Result = %d\n", result);

    return 0;
}
```

Output:

```text
Result = 5
```

### Why early return?

- Invalid cases quickly handle ho jaate hain.
- Main logic less nested hota hai.
- Code readability improve ho sakti hai.

**Important:** Is example mein `-1` error indicator hai. Real applications mein agar `-1` valid result bhi ho sakta hai, toh better error-reporting design use karna chahiye.

For example, output parameter plus status return, or a dedicated error-handling convention.

---

# 14. return vs break vs continue vs goto ⚔️

Ye chapter ka most important comparison hai.

| Basis | break | continue | goto | return |
|---|---|---|---|---|
| Purpose | Exit loop/switch | Skip current iteration | Jump to label | Exit function |
| Target | Nearest loop/switch | Next loop iteration | Label in same function | Calling function |
| Used in loops | Yes | Yes | Can be used | Yes, if inside a function |
| Used in switch | Yes | Not for switch itself | Can be used | Yes |
| Returns value | No | No | No | Can |
| Terminates function | No | No | No | Yes |

### One-line memory trick 🧠

- `break` → Bahar niklo.
- `continue` → Agla round.
- `goto` → Label par jump.
- `return` → Function se wapas.

---

# 15. Nested Loops and Jump Statements 🔁

Ab thoda advanced behaviour samajhte hain.

Consider:

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 3; i++)
    {
        for (int j = 1; j <= 3; j++)
        {
            if (j == 2)
            {
                break;
            }

            printf("%d %d\n", i, j);
        }
    }

    return 0;
}
```

### Output

```text
1 1
2 1
3 1
```

Surprise! 😲

Outer loop terminate kyun nahi hua?

Kyunki `break` nearest enclosing loop ko terminate karta hai.

Yahan nearest loop inner loop hai.

Therefore:

- Inner loop terminate hua.
- Outer loop continue raha.

## What if continue is used?

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 2; i++)
    {
        for (int j = 1; j <= 3; j++)
        {
            if (j == 2)
            {
                continue;
            }

            printf("%d %d\n", i, j);
        }
    }

    return 0;
}
```

Output:

```text
1 1
1 3
2 1
2 3
```

Sirf inner loop ki current iteration skip hui.

**Important:** Normal `break` aur `continue` ek se zyada nested loops ko directly control nahi karte.

---

# 16. Industrial Applications 🏭

Ab real engineering examples dekhte hain.

## A. Search Systems 🔍

`break` ka use tab hota hai jab required item mil jaaye aur further search unnecessary ho.

```c
for (int i = 0; i < count; i++)
{
    if (records[i].id == target)
    {
        found = 1;
        break;
    }
}
```

## B. Data Validation 🛡️

`continue` invalid records ko skip karne mein useful ho sakta hai.

```c
for (int i = 0; i < count; i++)
{
    if (!is_valid(records[i]))
    {
        continue;
    }

    process(records[i]);
}
```

## C. Resource Cleanup 🧹

`goto` carefully designed error-handling paths mein common cleanup section tak pahunchne ke liye use ho sakta hai.

## D. Function Design 🧩

`return` functions ko result provide karne aur execution terminate karne mein help karta hai.

```c
int calculate_square(int n)
{
    return n * n;
}
```

## E. Operating Systems and Embedded Software

Low-level systems mein control-flow statements error paths, state processing aur resource management ke liye important hote hain.

Lekin actual system software mein synchronization, error propagation, hardware state aur resource ownership jaise additional concerns bhi hote hain.

---

# 17. Common Programming Mistakes 🐛

## Mistake 1: Assuming break terminates all nested loops

Incorrect assumption:

```c
for (...)
{
    for (...)
    {
        break;
    }
}
```

`break` sirf inner loop terminate karega.

## Mistake 2: continue before updating a while-loop counter

Problematic:

```c
int i = 1;

while (i <= 5)
{
    if (i == 3)
    {
        continue;
    }

    printf("%d ", i);
    i++;
}
```

Jab `i == 3` hoga, `continue` execute hoga.

`i++` skip ho jaayega.

Result: Infinite loop.

Correct:

```c
int i = 1;

while (i <= 5)
{
    if (i == 3)
    {
        i++;
        continue;
    }

    printf("%d ", i);
    i++;
}
```

Output:

```text
1 2 4 5
```

## Mistake 3: Using return with incompatible function type

Incorrect:

```c
int calculate(void)
{
    return;
}
```

Function `int` return type declare karta hai, lekin value return nahi kar raha.

Correct:

```c
int calculate(void)
{
    return 0;
}
```

## Mistake 4: Returning a value from void function

Incorrect:

```c
void display(void)
{
    return 10;
}
```

Correct:

```c
void display(void)
{
    printf("Hello\n");
    return;
}
```

## Mistake 5: Using goto without understanding labels

```c
goto end;

printf("Hello");

end:
printf("Done");
```

Yahan `Hello` skip hoga.

Control flow ko carefully trace karna zaroori hai.

---

# 18. Debugging and Compiler Practice 🔬

Professional programming mein warnings aur diagnostics important hote hain.

Compile:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -g main.c -o main
```

Debug using GDB:

```bash
gdb ./main
```

Useful GDB commands:

```text
break main
run
next
step
print i
continue
quit
```

### What to observe

- `break` execute hone par control kahan jaata hai?
- `continue` ke baad loop ka next operation kya hota hai?
- `return` ke baad caller mein kaunsi statement execute hoti hai?
- `goto` kis label par transfer karta hai?

**Debugging exercise:** Kisi bhi example ko debugger mein execute karke control transfer observe kar.

---

# 19. AKTU Examination Preparation 🎓

## Important Definitions

**Q1. Define break statement.**

The break statement terminates the nearest enclosing loop or switch statement.

**Q2. Define continue statement.**

The continue statement skips the remaining statements of the current loop iteration and proceeds to the next iteration.

**Q3. Define goto statement.**

The goto statement transfers control to a labelled statement within the same function.

**Q4. Define return statement.**

The return statement terminates the execution of a function and optionally returns a value to its caller.

## Important AKTU-Style Questions

These are practice questions, not claimed official previous-year questions.

### 2 Marks

1. What is a jump statement?
2. Define break statement.
3. What is the purpose of continue?
4. What is a label in C?
5. What is the purpose of return?
6. What is the difference between break and continue?

### 5 Marks

1. Explain break and continue with suitable examples.
2. Explain goto statement with syntax and example.
3. Explain return statement with an example.
4. Differentiate between break, continue and goto.

### 10 Marks

1. Explain all jump statements in C with syntax, flowcharts and suitable programs.
2. Explain break and continue statements with examples and differences.
3. Explain goto and return statements with suitable C programs.

## Answer-Writing Strategy

Agar question aaye:

**"Explain jump statements in C."**

Answer ka structure:

1. Definition of jump statements.
2. List of four jump statements.
3. Syntax of each statement.
4. Working and flowchart.
5. Example programs.
6. Difference table.
7. Conclusion.

---

# 20. GATE CSE and Interview Practice 🧠

## Question 1 — Predict the output

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 5; i++)
    {
        if (i == 3)
        {
            break;
        }

        printf("%d ", i);
    }

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

```text
1 2
```

When `i` becomes 3, `break` terminates the loop.

</details>

## Question 2 — Predict the output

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

<details>
<summary>💡 Reveal Answer</summary>

```text
1 2 4 5
```

Iteration where `i == 3` is skipped.

</details>

## Question 3 — Nested loops

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 2; i++)
    {
        for (int j = 1; j <= 3; j++)
        {
            if (j == 2)
            {
                break;
            }

            printf("*");
        }
    }

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

Output:

```text
**
```

Each outer iteration executes the inner loop once before `break`.

</details>

## Question 4 — Return behaviour

```c
#include <stdio.h>

int test(void)
{
    printf("A\n");
    return 10;
    printf("B\n");
}

int main(void)
{
    int x = test();
    printf("%d\n", x);

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

Output:

```text
A
10
```

`return 10;` terminates the function immediately.

`printf("B\n");` is not executed.

</details>

---

# 21. Internship Simulation — Log Processing Utility 💼

Ab ek professional-style assignment.

## Project Name

**System Log Filtering Utility**

### Problem Statement

Ek simplified log-processing program banao jo multiple log entries process kare.

Har entry mein severity level ho:

- 1 = INFO
- 2 = WARNING
- 3 = ERROR
- 4 = IGNORE
- 0 = EXIT

### Requirements

1. User se severity input lo.
2. `0` enter hone par processing stop karo.
3. `4` enter hone par current entry skip karo.
4. `1`, `2`, `3` ke liye respective message print karo.
5. Invalid severity reject karo.
6. `do-while`, `continue`, `break` aur `switch` ka use karo.

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Correct loop design | 20 |
| Correct break behaviour | 15 |
| Correct continue behaviour | 15 |
| Switch implementation | 15 |
| Input validation | 15 |
| Readability | 10 |
| Test cases and documentation | 10 |
| Total | 100 |

### Test Scenario

Input:

```text
1
4
2
3
0
```

Expected processing:

```text
INFO log processed.
Ignored entry.
WARNING log processed.
ERROR log processed.
System stopped.
```

### Deliverables

- `main.c`
- Test cases
- Execution trace
- README
- Short explanation of each jump statement used

**Engineering rule:** Requirement ko satisfy karne ke saath code readable aur testable bhi hona chahiye.

---

# 22. Ultimate Practice Problem Bank 🏋️

## Level 1 — Beginner 🟢

1. Print numbers from 1 to 10, but stop at 6 using `break`.
2. Print numbers from 1 to 10, skipping 5 using `continue`.
3. Write a program using `goto` to jump to a label.
4. Write a function that returns the square of a number.
5. Write a function that returns the maximum of two numbers.

## Level 2 — Intermediate 🟡

1. Search an element in an array using `break`.
2. Print odd numbers from 1 to 50 using `continue`.
3. Build a menu-driven calculator using `break`.
4. Implement a function that returns factorial.
5. Use `goto` for a common error-cleanup path.
6. Implement input validation using a loop and `continue`.
7. Use nested loops and `break` to stop inner-loop execution.
8. Create a function that returns whether a number is prime.

## Level 3 — Advanced 🔴

1. Build a log filtering utility.
2. Implement a menu-driven student record processor.
3. Design a search system that terminates early.
4. Create a structured resource-cleanup demonstration using `goto`.
5. Build a multi-function mathematical utility using `return`.
6. Analyse nested-loop control flow and predict execution.
7. Refactor an unnecessarily complex `goto` program into structured control flow.

---

# 23. Chapter Assessment 🧪

Ab dekhte hain bhai, kitna concept absorb hua! 😂

## Part A — Conceptual

**Q1.** What is the difference between break and continue?

**Q2.** Can break be used inside a switch statement?

**Q3.** Does continue terminate the entire loop?

**Q4.** Where can goto transfer control?

**Q5.** What happens after a return statement executes?

## Part B — Output Prediction

**Q6.**

```c
int i;

for (i = 1; i <= 5; i++)
{
    if (i == 4)
    {
        break;
    }

    printf("%d ", i);
}
```

**Q7.**

```c
int i;

for (i = 1; i <= 5; i++)
{
    if (i == 2 || i == 4)
    {
        continue;
    }

    printf("%d ", i);
}
```

**Q8.**

```c
int calculate(void)
{
    return 25;
}

int main(void)
{
    printf("%d", calculate());
    return 0;
}
```

## Part C — Coding

**Q9.** Write a C program to print numbers from 1 to 20, skipping multiples of 3.

**Q10.** Write a program to search a number in an array using `break`.

**Q11.** Write a function that returns the factorial of a number.

**Q12.** Write a menu-driven program using `do-while` and `break`.

---

# 24. Hidden Answer Key 🔐

<details>
<summary>🎯 Reveal conceptual answers</summary>

1. `break` terminates the nearest enclosing loop or switch; `continue` skips the current loop iteration.
2. Yes.
3. No. It skips the current iteration.
4. To a labelled statement within the same function.
5. The current function terminates and control returns to its caller.

</details>

<details>
<summary>🎯 Reveal output answers</summary>

**Q6:**

```text
1 2 3
```

**Q7:**

```text
1 3 5
```

**Q8:**

```text
25
```

</details>

---

# 25. Mastery Checklist ✅

- [ ] Explain jump statements.
- [ ] Implement `break` in loops.
- [ ] Implement `break` in switch.
- [ ] Implement `continue` in loops.
- [ ] Explain continue behaviour in for, while and do-while.
- [ ] Understand labels and `goto`.
- [ ] Explain why excessive goto is discouraged.
- [ ] Implement functions using `return`.
- [ ] Understand return values and void functions.
- [ ] Analyse nested-loop jump behaviour.
- [ ] Debug control-flow errors.
- [ ] Complete the Log Processing Utility assignment.

---

# 26. Next Chapter Preview 🚀

## Chapter 10 — Nested Loops, Pattern Programming & Number Logic

Bhai, abhi tak humne individual loops aur control transfer seekha.

Next chapter mein asli coding ka maza aayega! 😂🔥

Topics:

- Nested loops in depth.
- Execution of outer and inner loops.
- Pattern printing.
- Star patterns.
- Number patterns.
- Pyramid and triangle patterns.
- Digit manipulation.
- Prime numbers.
- Palindrome numbers.
- Armstrong numbers.
- Advanced loop-based problem solving.
- Complexity analysis of nested loops.

Yahin se programming logic strong hone lagegi.

---

# Final Engineering Advice ❤️

Ek important baat yaad rakh:

Jump statements powerful tools hain, lekin har jagah use karna professional programming nahi hai.

- `break` use kar jab loop ya switch se exit karna ho.
- `continue` use kar jab current iteration skip karni ho.
- `goto` use kar sirf carefully justified situations mein.
- `return` use kar jab function complete ho jaaye ya result dena ho.

**Good programmer code likhta hai. Great engineer execution flow samajhta hai.** 🧠🔥

Ab tu bhi wahi engineer banne ki direction mein hai, mere bhai! 💻
