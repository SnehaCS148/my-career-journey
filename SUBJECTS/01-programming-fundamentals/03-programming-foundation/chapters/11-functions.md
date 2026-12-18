# Chapter 11 — Functions: Declaration, Definition, Calling & Parameters 🧩

> **Module 03 — C Programming Foundations**  
> **Part 03 — Functions & Program Architecture**

---

# 1. Learning Objectives 🎯

Is chapter ke end tak tu:

- Functions ka purpose aur importance understand karega.
- Built-in/library functions aur user-defined functions differentiate karega.
- Function declaration, definition aur calling implement karega.
- Parameters aur arguments ka difference samjhega.
- Return values aur `void` functions implement karega.
- Actual aur formal parameters identify karega.
- Call by value ka internal working samjhega.
- Function-based modular programs develop karega.
- Multiple functions use karke real-world problems solve karega.
- Function-related errors debug aur test kar payega.

**Engineering objective:** Large programming problems ko small, reusable and testable functions mein decompose karna. 🚀

---

# 2. Function Kya Hota Hai? 🤔

Bhai, ek real-life example se shuru karte hain.

Imagine kar tu ek restaurant operate kar raha hai. 🍕

Restaurant mein different departments hain:

- Order management.
- Food preparation.
- Billing.
- Delivery.
- Customer support.

Kya ek hi employee saare kaam simultaneously karega? 😂

Nahi! Har task ke liye ek dedicated process ya responsible unit hoti hai.

Programming mein bhi hum bade program ko smaller functional units mein divide kar sakte hain.

In units ko **Functions** kehte hain.

## Definition

A function is a named, reusable block of code designed to perform a specific task.

Simple language:

**Function ek code block hai jise hum ek particular task perform karne ke liye define karte hain aur zaroorat padne par call karte hain.**

Example:

```c
#include <stdio.h>

void greet(void)
{
    printf("Hello Engineer!\n");
}

int main(void)
{
    greet();

    return 0;
}
```

Output:

```text
Hello Engineer!
```

Yahan:

- `greet()` ek user-defined function hai.
- Iska kaam greeting display karna hai.
- `main()` se `greet()` ko call kiya gaya.
- Function execute hone ke baad control `main()` mein wapas aa gaya.

Wah! Ek task ko independent function bana diya. 😎

---

# 3. Why Do We Need Functions? 🏗️

Ab maan le ki tu ek calculator bana raha hai.

Calculator mein:

1. Addition.
2. Subtraction.
3. Multiplication.
4. Division.

Agar sab logic `main()` mein likhega, toh program bada aur difficult to maintain ho sakta hai.

Functions use karke:

```text
             CALCULATOR
                 |
          +------+------+
          |      |      |
          v      v      v
        ADD    SUBTRACT MULTIPLY
          |      |      |
          +------+------+
                 |
                 v
              DIVIDE
```

Har operation independent function ban sakta hai.

## Advantages of Functions

| Advantage | Explanation |
|---|---|
| Reusability | Same function multiple times call kar sakte hain |
| Modularity | Program smaller parts mein divide hota hai |
| Readability | Code easier to understand hota hai |
| Maintainability | Changes specific functions mein kar sakte hain |
| Testing | Individual functions test kar sakte hain |
| Debugging | Errors locate karna easier hota hai |
| Abstraction | Implementation details hide kar sakte hain |

## Real-world applications 🏭

Functions ka use practically har software domain mein hota hai:

- Operating systems.
- Game engines.
- Database systems.
- Web servers.
- Embedded software.
- Compilers.
- Networking applications.
- Scientific computing.

**Important:** Functions code organization ka fundamental mechanism hain, lekin large software architecture mein modules, interfaces, data structures aur additional design principles bhi matter karte hain.

---

# 4. Types of Functions in C 📚

C programming mein functions ko broadly do categories mein divide karte hain.

```text
              FUNCTIONS
                  |
          +-------+-------+
          |               |
          v               v
   Library Functions  User-defined Functions
          |               |
          v               v
       printf()         add()
       scanf()          calculate()
       strlen()         display()
       sqrt()           search()
```

## A. Library Functions

Library functions C standard library ya other libraries ke through provide kiye jaate hain.

Examples:

| Function | Purpose | Header |
|---|---|---|
| `printf()` | Output display | `<stdio.h>` |
| `scanf()` | Formatted input | `<stdio.h>` |
| `strlen()` | String length | `<string.h>` |
| `sqrt()` | Square root | `<math.h>` |
| `toupper()` | Convert character to uppercase | `<ctype.h>` |
| `fopen()` | Open a file | `<stdio.h>` |

Example:

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("Square root = %.2f\n", sqrt(25.0));

    return 0;
}
```

Output:

```text
Square root = 5.00
```

## B. User-defined Functions

Programmer apni requirement ke according functions create karta hai.

Example:

```c
#include <stdio.h>

int square(int n)
{
    return n * n;
}

int main(void)
{
    int result = square(5);

    printf("Square = %d\n", result);

    return 0;
}
```

Output:

```text
Square = 25
```

Yahan `square()` user-defined function hai.

---

# 5. Anatomy of a Function 🧬

Ab function ka structure samajhte hain.

Ek typical function ke three important stages hote hain:

1. Function Declaration.
2. Function Definition.
3. Function Calling.

Ye teenon exam aur programming dono ke liye extremely important hain.

---

# 6. Function Declaration — Function Prototype 📢

## Definition

A function declaration specifies the function's name, return type and parameter types before its actual use.

Simple language:

Compiler ko pehle hi bata dete hain ki function ka naam kya hai, woh kya return karega aur kaunse arguments accept karega.

### Syntax

```c
return_type function_name(parameter_types);
```

Example:

```c
int add(int, int);
```

Isko function prototype bhi kehte hain.

Breakdown:

| Part | Meaning |
|---|---|
| `int` | Return type |
| `add` | Function name |
| `int, int` | Parameter types |
| `;` | Declaration terminator |

### Another valid declaration

```c
int add(int a, int b);
```

Yahan parameter names bhi mention kiye gaye hain.

Parameter names declaration mein optional hote hain, lekin types important hain.

## Why declaration matters?

Consider:

```c
#include <stdio.h>

int main(void)
{
    int result = add(10, 20);

    printf("%d\n", result);

    return 0;
}

int add(int a, int b)
{
    return a + b;
}
```

Modern C mein function ko use karne se pehle uski declaration visible honi chahiye.

Isliye proper declaration likho:

```c
int add(int, int);
```

---

# 7. Function Definition — Actual Implementation ⚙️

## Definition

A function definition contains the actual implementation of the function.

Yahan hum define karte hain ki function kaam kaise karega.

### Syntax

```c
return_type function_name(parameters)
{
    // Function body

    return value;
}
```

Example:

```c
int add(int a, int b)
{
    int sum = a + b;

    return sum;
}
```

Breakdown:

- `int` → Function return type.
- `add` → Function name.
- `a`, `b` → Parameters.
- `sum = a + b` → Actual operation.
- `return sum` → Result caller ko return.

### Important distinction

Declaration tells the compiler about the function interface.

Definition provides the function implementation.

---

# 8. Function Calling — Execution Start 📞

## Definition

A function call is an expression that transfers control to the specified function for execution.

Example:

```c
int result = add(10, 20);
```

Yahan:

- `add()` function invoke hua.
- `10` aur `20` arguments hain.
- Function execution perform karega.
- Returned value `result` mein store hogi.

### Complete Example

```c
#include <stdio.h>

int add(int, int);

int main(void)
{
    int result;

    result = add(10, 20);

    printf("Sum = %d\n", result);

    return 0;
}

int add(int a, int b)
{
    int sum = a + b;

    return sum;
}
```

Output:

```text
Sum = 30
```

### Internal Execution Flow

```text
             START
                |
                v
             main()
                |
                v
        add(10, 20) called
                |
                v
        Arguments transferred
                |
                v
           add() executes
                |
                v
          sum = 10 + 20
                |
                v
           return 30
                |
                v
       Control returns to main()
                |
                v
         result = 30
                |
                v
          Print result
                |
                v
               END
```

Bhai, function call ek temporary execution transfer jaisa hai. Function apna task complete karta hai aur control caller ko wapas milta hai. 🔥

---

# 9. Three Important Stages — Comparison 📊

| Basis | Declaration | Definition | Calling |
|---|---|---|---|
| Purpose | Function interface batana | Actual implementation | Function execute karna |
| Contains | Name, return type, parameter types | Function body | Function name with arguments |
| Ends with | `;` | Function body `}` | Context ke according `;` |
| Example | `int add(int,int);` | `int add(int a,int b){...}` | `add(10,20);` |

### Quick Memory Trick 🧠

- Declaration = Announcement.
- Definition = Implementation.
- Calling = Execution.

---

# 10. Parameters and Arguments 📨

Ab ye concept dhyaan se samajhna.

Interview aur AKTU dono mein frequently poocha ja sakta hai.

## Parameters

Parameters are variables listed in a function definition or declaration that receive values when the function is called.

Example:

```c
int add(int a, int b)
{
    return a + b;
}
```

Yahan:

```text
a and b = Parameters
```

## Arguments

Arguments are the values or expressions supplied in a function call.

Example:

```c
add(10, 20);
```

Yahan:

```text
10 and 20 = Arguments
```

### Difference

| Parameters | Arguments |
|---|---|
| Function definition mein declare hote hain | Function call mein provide hote hain |
| Formal parameters bhi kehte hain | Actual arguments bhi kehte hain |
| Variables hote hain | Values or expressions hote hain |
| Example: `int a` | Example: `10` |

### Visualization

```text
Function Call:

add(10, 20)
    |   |
    v   v
   10   20
    |   |
    v   v
Function Parameters:

add(int a, int b)
         |     |
         v     v
         a     b
```

Execution ke time values corresponding parameters ko initialize karti hain.

---

# 11. Four Categories of User-defined Functions 📚

Traditional C programming mein functions ko arguments aur return value ke basis par four categories mein study kiya jaata hai.

Ye AKTU examination ke liye especially important classification hai.

## Category 1 — No Arguments and No Return Value

Function:

- Koi arguments receive nahi karta.
- Koi value return nahi karta.

Example:

```c
#include <stdio.h>

void greet(void)
{
    printf("Welcome to C Programming!\n");
}

int main(void)
{
    greet();

    return 0;
}
```

Output:

```text
Welcome to C Programming!
```

Explanation:

```c
void greet(void)
```

- First `void` → No return value.
- Second `void` → No parameters.

Function independently greeting display karta hai.

## Category 2 — Arguments but No Return Value

Function:

- Arguments receive karta hai.
- Koi value return nahi karta.

Example:

```c
#include <stdio.h>

void displaySum(int a, int b)
{
    printf("Sum = %d\n", a + b);
}

int main(void)
{
    displaySum(10, 20);

    return 0;
}
```

Output:

```text
Sum = 30
```

Yahan function input receive karke directly result display karta hai.

## Category 3 — No Arguments but Returns a Value

Function:

- Koi arguments receive nahi karta.
- Ek value return karta hai.

Example:

```c
#include <stdio.h>

int getNumber(void)
{
    int n;

    printf("Enter a number: ");
    scanf("%d", &n);

    return n;
}

int main(void)
{
    int value = getNumber();

    printf("Number = %d\n", value);

    return 0;
}
```

Output:

```text
Enter a number: 25
Number = 25
```

Function internally input receive karke value return kar raha hai.

## Category 4 — Arguments and Returns a Value

Function:

- Arguments receive karta hai.
- Result return karta hai.

Example:

```c
#include <stdio.h>

int multiply(int a, int b)
{
    return a * b;
}

int main(void)
{
    int result = multiply(5, 4);

    printf("Product = %d\n", result);

    return 0;
}
```

Output:

```text
Product = 20
```

### Complete Comparison

| Category | Arguments | Return value |
|---|---|---|
| 1 | No | No |
| 2 | Yes | No |
| 3 | No | Yes |
| 4 | Yes | Yes |

**Exam tip:** Agar question aaye "Explain different categories of functions in C", toh four categories ke syntax aur examples zaroor likhna. 🎓

---

# 12. Return Type and Return Statement ↩️

Return type specify karta hai ki function kis type ka result provide karega.

Examples:

```c
int calculate(void);
float average(void);
char getGrade(void);
double calculateInterest(void);
void display(void);
```

## Integer return

```c
int square(int n)
{
    return n * n;
}
```

## Floating-point return

```c
double average(double a, double b)
{
    return (a + b) / 2.0;
}
```

## Character return

```c
char getGrade(void)
{
    return 'A';
}
```

## Void return

```c
void display(void)
{
    printf("Hello\n");
}
```

### Important Rules

1. Non-void function ko appropriate value return karni chahiye.
2. Return expression ka type declared return type ke compatible hona chahiye.
3. `void` function value return nahi karta.
4. Function ke end tak pahunchne par control caller ko return karta hai.
5. `main()` ka return type hosted C environment mein normally `int` hota hai.

### Common Mistake

Incorrect:

```c
int add(int a, int b)
{
    printf("%d", a + b);
}
```

Function `int` return type declare karta hai, lekin return statement missing hai.

Correct:

```c
int add(int a, int b)
{
    return a + b;
}
```

---

# 13. Call by Value — Very Important! 📦

Ab aata hai ek important concept.

C programming mein function arguments values ke through pass hote hain.

Isko commonly **Call by Value** kehte hain.

## Definition

In call by value, a function receives its own parameter values initialized from the caller's arguments.

Changes made to ordinary parameter variables do not directly modify the caller's original variables.

Example:

```c
#include <stdio.h>

void change(int x)
{
    x = 100;
}

int main(void)
{
    int a = 10;

    change(a);

    printf("a = %d\n", a);

    return 0;
}
```

Output:

```text
a = 10
```

Bhai, function ke andar `x = 100` kar diya tha.

Phir bhi `a` ki value 10 kyun hai? 🤔

Because `x` aur `a` different objects hain.

Function ko `a` ki value mili thi, original variable directly nahi.

## Memory Visualization

Conceptually:

```text
CALLER: main()

a
+------+
|  10  |
+------+

       |
       | value passed
       v

CALLEE: change()

x
+------+
|  10  |
+------+

x = 100

x
+------+
| 100  |
+------+
```

Function terminate hone ke baad:

```text
main()

a
+------+
|  10  |
+------+
```

Original `a` unchanged hai.

### Dry Run

| Step | Variable | Value |
|---|---|---:|
| 1 | `a` | 10 |
| 2 | Function called | `x` receives 10 |
| 3 | `x = 100` | 100 |
| 4 | Function returns | `x` ceases to exist |
| 5 | Print `a` | 10 |

**Important:** C mein pointers pass karne par bhi pointer value hi pass hoti hai. Lekin pointer ke through function caller ke object ko modify kar sakta hai. Is distinction ko Chapter 16 mein deeply cover karenge.

---

# 14. Can a Function Modify Original Variables? 🔧

Haan bhai! Pointers ki help se kar sakta hai.

Abhi pointer details next chapters mein aayengi, lekin ek preview dekh.

```c
#include <stdio.h>

void change(int *x)
{
    *x = 100;
}

int main(void)
{
    int a = 10;

    change(&a);

    printf("a = %d\n", a);

    return 0;
}
```

Output:

```text
a = 100
```

Kyun?

- `&a` variable ka address provide karta hai.
- Function pointer parameter receive karta hai.
- `*x` ke through original object modify hota hai.

**Important:** C technically call by reference mechanism provide nahi karta. Pointer address bhi value ke form mein pass hota hai. Isko commonly reference-like behaviour kaha jaata hai.

---

# 15. Function Calling Another Function 🔗

Ek function ke andar doosra function call karna completely valid hai.

Example:

```c
#include <stdio.h>

int square(int n)
{
    return n * n;
}

int sumOfSquares(int a, int b)
{
    return square(a) + square(b);
}

int main(void)
{
    int result = sumOfSquares(3, 4);

    printf("Result = %d\n", result);

    return 0;
}
```

Output:

```text
Result = 25
```

Execution:

```text
main()
  |
  v
sumOfSquares(3, 4)
  |
  +------> square(3) = 9
  |
  +------> square(4) = 16
  |
  v
9 + 16 = 25
  |
  v
return 25
  |
  v
main()
```

Yahan functions ek doosre ko compose kar rahe hain.

Ye software engineering mein modular design ka important pattern hai.

---

# 16. Function Scope and Local Variables 🔍

Function ke andar declare kiye gaye local variables generally us block ke scope mein available hote hain.

Example:

```c
#include <stdio.h>

void first(void)
{
    int x = 10;

    printf("First: %d\n", x);
}

void second(void)
{
    int x = 20;

    printf("Second: %d\n", x);
}

int main(void)
{
    first();
    second();

    return 0;
}
```

Output:

```text
First: 10
Second: 20
```

Dono functions mein `x` naam ke separate local variables hain.

Ek function ka local variable doosre function ke local scope mein automatically available nahi hota.

Detailed scope, lifetime aur storage classes Chapter 13 mein cover karenge.

---

# 17. Function Prototypes and Type Safety 🛡️

Modern C mein proper function declarations important hain.

Example:

```c
int add(int a, int b);
```

Ye compiler ko function interface batata hai.

Agar incompatible arguments pass karoge, compiler diagnostics generate kar sakta hai.

Example:

```c
int add(int, int);

int main(void)
{
    int result = add(10, 20);

    return 0;
}

int add(int a, int b)
{
    return a + b;
}
```

Compile:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic main.c -o main
```

### Important Engineering Rule

Modern C mein function declarations mein parameter types specify karo.

Purane C-style non-prototype declarations avoid karo.

Example:

```c
int add();
```

Modern C mein ye `(void)` ke equivalent nahi hai. Empty parentheses parameter information provide nahi karte.

No-parameter function ko explicitly declare karo:

```c
int getValue(void);
```

---

# 18. Standard Library Functions — More Practical Examples 📚

C standard library already useful functions provide karti hai.

## A. strlen()

Header:

```c
#include <string.h>
```

Example:

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char name[] = "Aman";

    printf("Length = %zu\n", strlen(name));

    return 0;
}
```

Output:

```text
Length = 4
```

## B. sqrt()

Header:

```c
#include <math.h>
```

Example:

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double result = sqrt(64.0);

    printf("%.2f\n", result);

    return 0;
}
```

Output:

```text
8.00
```

Some toolchains require linking the math library separately, for example:

```bash
gcc main.c -o main -lm
```

## C. abs()

Header:

```c
#include <stdlib.h>
```

Example:

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    printf("%d\n", abs(-25));

    return 0;
}
```

Output:

```text
25
```

Note: `abs()` takes and returns `int`; use the appropriate standard-library function for other integer types.

---

# 19. Modular Programming — Professional Code Architecture 🏗️

Ab ek important software engineering concept.

Imagine ek student management application hai.

Usmein:

- Student details.
- Marks calculation.
- Grade calculation.
- Result display.

Sabko separate functions mein organize kar sakte hain.

## Example: Student Result System

```c
#include <stdio.h>

double calculateAverage(int a, int b, int c);
char calculateGrade(double average);
void displayResult(double average, char grade);

int main(void)
{
    int m1, m2, m3;

    printf("Enter three marks: ");

    if (scanf("%d %d %d", &m1, &m2, &m3) != 3)
    {
        printf("Invalid input.\n");
        return 1;
    }

    if (m1 < 0 || m1 > 100 ||
        m2 < 0 || m2 > 100 ||
        m3 < 0 || m3 > 100)
    {
        printf("Marks must be between 0 and 100.\n");
        return 1;
    }

    double average = calculateAverage(m1, m2, m3);

    char grade = calculateGrade(average);

    displayResult(average, grade);

    return 0;
}

double calculateAverage(int a, int b, int c)
{
    return (a + b + c) / 3.0;
}

char calculateGrade(double average)
{
    if (average >= 90)
        return 'A';

    if (average >= 75)
        return 'B';

    if (average >= 60)
        return 'C';

    if (average >= 40)
        return 'D';

    return 'F';
}

void displayResult(double average, char grade)
{
    printf("\n===== RESULT =====\n");
    printf("Average = %.2f\n", average);
    printf("Grade = %c\n", grade);
}
```

### Sample Output

```text
Enter three marks: 90 80 70

===== RESULT =====
Average = 80.00
Grade = B
```

### Function Architecture

```text
                 main()
                   |
          +--------+--------+
          |        |        |
          v        v        v
      Input    Validation  Processing
                            |
                   +--------+--------+
                   |        |        |
                   v        v        v
               Average   Grade    Display
                   |        |        |
                   +--------+--------+
                            |
                            v
                         Output
```

### Why is this better?

Agar grading rule change hota hai, toh `calculateGrade()` modify karna hoga.

Agar display format change hota hai, toh `displayResult()` modify karna hoga.

Pure program ko rewrite karne ki zaroorat nahi.

Ye modularity ka major benefit hai.

---

# 20. Multi-file C Programming — Preview 🗂️

Professional projects mein functions ko different source files mein organize kiya jaata hai.

Example project:

```text
student_project/
│
├── main.c
├── student.c
└── student.h
```

### student.h

```c
#ifndef STUDENT_H
#define STUDENT_H

double calculateAverage(int a, int b, int c);

#endif
```

### student.c

```c
#include "student.h"

double calculateAverage(int a, int b, int c)
{
    return (a + b + c) / 3.0;
}
```

### main.c

```c
#include <stdio.h>
#include "student.h"

int main(void)
{
    double average = calculateAverage(80, 90, 70);

    printf("Average = %.2f\n", average);

    return 0;
}
```

Compile:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic main.c student.c -o student
```

Output:

```text
Average = 80.00
```

### Important Concepts

- Header file function declarations provide karti hai.
- Source file implementation provide karti hai.
- Main file functions use karti hai.
- Linker compiled program ke required parts combine karta hai.

Ye multi-file project architecture ka introductory example hai.

Header guards repeated inclusion se prevent karne mein help karte hain.

Detailed header files, preprocessor aur compilation Chapter 21 mein cover honge.

---

# 21. Function Design Principles 🧠

Ab professional engineering rules.

## 1. Single Responsibility

Ek function ideally ek well-defined responsibility perform kare.

Bad design:

```c
void processEverything(void)
{
    // Input
    // Validation
    // Calculation
    // File handling
    // Display
}
```

Better design:

```c
readInput();
validateInput();
calculateResult();
displayResult();
```

## 2. Meaningful Names

Bad:

```c
int f(int x, int y);
```

Better:

```c
int calculateSum(int firstNumber, int secondNumber);
```

## 3. Avoid Excessive Parameters

Agar function bahut saare unrelated parameters accept kar raha hai, toh design reconsider kar.

## 4. Prefer Clear Return Values

Function ka result clear hona chahiye.

## 5. Avoid Hidden Side Effects

Function ko unnecessary global state modify nahi karna chahiye.

## 6. Keep Functions Testable

Independent input aur predictable output wale functions test karna easier hota hai.

**Professional rule:** Function ka naam padhkar uska purpose approximately samajh aa jaana chahiye. 😎

---

# 22. Common Function Errors 🐛

## Error 1 — Missing Declaration

```c
int main(void)
{
    int x = add(2, 3);

    return 0;
}
```

Agar `add()` ki proper declaration visible nahi hai, modern C compiler diagnostic dega.

Correct:

```c
int add(int, int);
```

## Error 2 — Wrong Number of Arguments

Declaration:

```c
int add(int a, int b);
```

Incorrect call:

```c
add(10);
```

Two arguments required hain.

Correct:

```c
add(10, 20);
```

## Error 3 — Wrong Return Type

```c
int getNumber(void)
{
    return 3.14;
}
```

Floating value integer mein convert hogi, fractional portion truncate ho sakta hai.

Agar floating result required hai, use:

```c
double getNumber(void)
{
    return 3.14;
}
```

## Error 4 — Missing Return

```c
int calculate(int n)
{
    printf("%d", n);
}
```

Non-void function mein proper return missing hai.

## Error 5 — Wrong Function Prototype

```c
int calculate(float);
```

But implementation:

```c
int calculate(int n)
{
    return n;
}
```

Conflicting declaration and definition.

Function interface consistent rakho.

## Error 6 — Forgetting Function Call Parentheses

```c
greet;
```

Ye normal function call nahi hai.

Correct:

```c
greet();
```

## Error 7 — Confusing Parameters and Arguments

```c
int add(int a, int b)
```

Parameters.

```c
add(10, 20);
```

Arguments.

Dono ko interchange mat karna.

---

# 23. Testing and Debugging Functions 🔬

Professional development mein functions ko individually test kiya jaata hai.

Example:

```c
int square(int n)
{
    return n * n;
}
```

Test cases:

| Input | Expected output |
|---:|---:|
| 0 | 0 |
| 1 | 1 |
| 2 | 4 |
| 5 | 25 |
| -3 | 9 |

Function testing ka purpose hai verify karna ki individual unit expected behaviour provide kar rahi hai.

## Compiler Command

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -g main.c -o main
```

## GDB

```bash
gdb ./main
```

Useful commands:

```text
break main
run
next
step
print result
continue
quit
```

`step` se function ke andar execution follow kar sakte hain.

`next` current function call ko generally execute karke next source line par le jaata hai.

Debugger se function call stack aur variable values observe kar.

---

# 24. Industrial Applications of Functions 🏭

## A. Operating Systems

Operating-system code mein functions different operations organize karte hain:

- Process management.
- Memory management.
- Device handling.
- File operations.

## B. Game Engines 🎮

Game engine ke modules mein separate operations ho sakte hain:

```c
processInput();
updatePhysics();
updateAnimation();
renderFrame();
```

Ye conceptual function names hain; actual engine architecture significantly more complex ho sakti hai.

## C. Networking 🌐

```c
receivePacket();
validatePacket();
processPacket();
sendResponse();
```

Har function ek defined networking task represent karta hai.

## D. Embedded Systems 🔌

```c
readSensor();
filterReading();
checkThreshold();
activateAlarm();
```

Embedded applications mein functions code organization aur testing ko support karte hain.

## E. Database Systems 🗄️

```c
connectDatabase();
executeQuery();
validateRecord();
closeDatabase();
```

Ye examples functional decomposition demonstrate karte hain.

---

# 25. AKTU Examination Preparation 🎓

## Important Definitions

**Q1. Define function.**

A function is a named, reusable block of statements designed to perform a specific task.

**Q2. What is a function prototype?**

A function prototype declares a function's name, return type and parameter types before its use.

**Q3. Define function calling.**

Function calling is the process of invoking a function for execution.

**Q4. What are actual arguments?**

Values or expressions supplied in a function call are called actual arguments.

**Q5. What are formal parameters?**

Variables declared in a function declaration or definition to receive argument values are called formal parameters.

**Q6. What is call by value?**

Call by value passes argument values to function parameters, so modifications to ordinary parameter objects do not directly change caller variables.

## Important AKTU-Style Questions

These are practice questions, not claimed official previous-year questions.

### 2 Marks

1. Define function.
2. What is function declaration?
3. What is function definition?
4. Define function prototype.
5. Differentiate between parameters and arguments.
6. What is return type?
7. Define call by value.
8. What is a void function?

### 5 Marks

1. Explain function declaration, definition and calling with example.
2. Explain different categories of user-defined functions.
3. Differentiate between actual and formal parameters.
4. Explain call by value with a suitable program.
5. Explain the advantages of using functions.

### 10 Marks

1. Explain functions in C with syntax and suitable examples.
2. Explain the four categories of user-defined functions with programs.
3. Explain call by value with memory representation and program.
4. Develop a modular C program using multiple functions.

## AKTU Answer-Writing Strategy

Agar question aaye:

**"Explain different categories of functions in C."**

Answer structure:

1. Definition of function.
2. Classification based on arguments and return values.
3. Four categories.
4. Syntax of each.
5. Suitable programs.
6. Comparison table.
7. Conclusion.

---

# 26. GATE CSE and Interview Practice 🧠

## Question 1 — Output Prediction

```c
#include <stdio.h>

int square(int n)
{
    return n * n;
}

int main(void)
{
    int result = square(4);

    printf("%d", result);

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

```text
16
```

Function receives 4 and returns 4 × 4.

</details>

## Question 2 — Call by Value

```c
#include <stdio.h>

void modify(int x)
{
    x = 50;
}

int main(void)
{
    int a = 10;

    modify(a);

    printf("%d", a);

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

```text
10
```

Function parameter `x` is a separate object initialized from the value of `a`.

</details>

## Question 3 — Function Composition

```c
#include <stdio.h>

int doubleValue(int n)
{
    return n * 2;
}

int calculate(int n)
{
    return doubleValue(n) + 5;
}

int main(void)
{
    printf("%d", calculate(10));

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

```text
25
```

Calculation:

```text
doubleValue(10) = 20

calculate(10) = 20 + 5 = 25
```

</details>

## Question 4 — Return Behaviour

```c
#include <stdio.h>

int test(void)
{
    printf("A ");
    return 10;
    printf("B ");
}

int main(void)
{
    printf("%d", test());

    return 0;
}
```

<details>
<summary>💡 Reveal Answer</summary>

```text
A 10
```

`return 10;` ke baad function terminate ho jaata hai.

`printf("B ");` execute nahi hota.

</details>

---

# 27. Internship Simulation — Mathematical Utility Library 💼

Ab ek proper mini engineering assignment.

## Project Name

**Math Utility Library**

### Problem Statement

Ek reusable mathematical utility develop karo jisme multiple mathematical operations independent functions ke through implement hon.

### Required Functions

```c
int add(int a, int b);

int subtract(int a, int b);

int multiply(int a, int b);

double divide(int a, int b);

int square(int n);

int isEven(int n);
```

### Requirements

1. Har operation ka separate function ho.
2. Function prototypes properly declare hon.
3. Division by zero handle karo.
4. Functions ka return type appropriate ho.
5. `main()` primarily input, selection aur output coordinate kare.
6. Invalid menu choices reject hon.
7. Test cases include hon.

### Example Interaction

```text
===== MATH UTILITY =====

1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Square
6. Even/Odd
7. Exit

Enter choice: 1

Enter two numbers: 10 20

Result = 30
```

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Correct function prototypes | 15 |
| Correct function definitions | 20 |
| Correct function calls | 15 |
| Appropriate return types | 10 |
| Error handling | 15 |
| Code modularity | 10 |
| Testing | 10 |
| Documentation | 5 |
| Total | 100 |

### Deliverables

1. `main.c`
2. Function implementation.
3. Test cases.
4. Sample output.
5. README.
6. Function documentation.

**Bonus:** Project ko `main.c`, `math_utils.c` aur `math_utils.h` mein divide kar.

---

# 28. Ultimate Practice Problem Bank 🏋️

## Level 1 — Beginner 🟢

1. Write a function to print Hello World.
2. Write a function to add two integers.
3. Write a function to calculate square.
4. Write a function to check even or odd.
5. Write a function to return the maximum of two numbers.
6. Write a function to calculate factorial.
7. Write a function to calculate the sum of digits.
8. Write a function to check palindrome.
9. Write a function to calculate simple interest.
10. Write a function to convert Celsius to Fahrenheit.

## Level 2 — Intermediate 🟡

1. Create a calculator using separate functions.
2. Create a function to check prime numbers.
3. Create a function to generate Fibonacci series.
4. Create a function to calculate GCD.
5. Create a function to calculate LCM.
6. Create a function to check Armstrong numbers.
7. Create a function to reverse an integer.
8. Create a function to calculate power without `pow()`.
9. Create a function to calculate average of N values.
10. Create a student grade calculator using functions.

## Level 3 — Advanced 🔴

1. Build a mathematical utility library.
2. Create a modular student management system.
3. Build a function-based banking transaction simulator.
4. Develop a modular attendance processing system.
5. Split a project into multiple `.c` and `.h` files.
6. Implement a reusable validation library.
7. Build a modular number-analysis utility.
8. Write unit tests for individual functions.
9. Refactor a large `main()` into independent functions.
10. Design functions with clear interfaces and error handling.

---

# 29. Chapter Assessment 🧪

Ab thoda tera viva lete hain, mere future engineer! 😂

## Part A — Conceptual Questions

**Q1.** What is a function?

**Q2.** What is the difference between function declaration and definition?

**Q3.** Differentiate between actual arguments and formal parameters.

**Q4.** What is call by value?

**Q5.** What are the four categories of user-defined functions?

## Part B — Predict the Output

**Q6.**

```c
int add(int a, int b)
{
    return a + b;
}

int main(void)
{
    printf("%d", add(5, 7));
    return 0;
}
```

**Q7.**

```c
void change(int x)
{
    x = 100;
}

int main(void)
{
    int a = 20;

    change(a);

    printf("%d", a);

    return 0;
}
```

**Q8.**

```c
int calculate(int n)
{
    return n * n + 2;
}

int main(void)
{
    printf("%d", calculate(4));

    return 0;
}
```

## Part C — Coding Challenges

**Q9.** Write a function that returns the factorial of a number.

**Q10.** Write a function that checks whether a number is prime.

**Q11.** Write a function that returns the largest of three numbers.

**Q12.** Write a menu-driven calculator using separate functions.

**Q13.** Create a student result program using at least three user-defined functions.

---

# 30. Hidden Answer Key 🔐

<details>
<summary>🎯 Reveal conceptual answers</summary>

1. A named reusable block of code performing a specific task.
2. Declaration specifies interface; definition contains implementation.
3. Actual arguments are supplied in calls; formal parameters receive their values.
4. Argument values initialize function parameters; ordinary parameter modifications do not directly alter caller variables.
5. No arguments/no return, arguments/no return, no arguments/return, arguments/return.

</details>

<details>
<summary>🎯 Reveal output answers</summary>

**Q6:**

```text
12
```

**Q7:**

```text
20
```

**Q8:**

```text
18
```

</details>

---

# 31. Mastery Checklist ✅

- [ ] Explain what a function is.
- [ ] Differentiate library and user-defined functions.
- [ ] Write function declarations.
- [ ] Write function definitions.
- [ ] Call functions correctly.
- [ ] Differentiate parameters and arguments.
- [ ] Implement all four function categories.
- [ ] Understand return types and return statements.
- [ ] Explain call by value.
- [ ] Understand how pointers can modify caller-owned objects.
- [ ] Call one function from another.
- [ ] Organize code into independent functions.
- [ ] Write function prototypes in header files.
- [ ] Compile multi-file C programs.
- [ ] Test and debug individual functions.
- [ ] Complete the Math Utility Library assignment.

---

# 32. What's Next? 🚀

## Chapter 12 — Recursion and Recursive Problem Solving

Bhai, aaj humne functions ko call karna seekha.

Lekin imagine kar ki ek function apne aap ko hi call karne lage! 😵

Sunne mein thoda ajeeb lag raha hai na?

Isi technique ko **Recursion** kehte hain.

Next chapter mein seekhenge:

- Recursion kya hai?
- Base case.
- Recursive case.
- Function call stack.
- Recursive factorial.
- Fibonacci recursion.
- Sum of natural numbers.
- Recursion vs iteration.
- Stack overflow.
- Recursion debugging.
- Recursive problem decomposition.

Aur haan, recursion mein base case bhool gaya toh function khud ko call karta rahega! 😂💀

---

# Final Words — Senior Engineer Ki Advice ❤️

Bhai, functions seekhna matlab programming ke next level par jaana.

Ab tu code ko sirf statements ke collection ki tarah nahi dekhega.

Tu usse independent responsibilities, reusable interfaces aur modular components ke form mein design karna seekh raha hai.

Yaad rakh:

**A good function does one well-defined job, exposes a clear interface and behaves predictably.**

Aur ek engineering workflow:

**Understand → Decompose → Declare → Define → Call → Test → Refactor.** 🔥

Ab jaa, apna compiler khol aur Math Utility Library banana shuru kar! 😂💻
