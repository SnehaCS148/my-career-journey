# Chapter 23 — The Ultimate C Programming Problem Bank 🏆💻

> **Module 03 — C Programming Foundations**  
> **Part 06 — Comprehensive Coding Mastery**

---

# 1. Welcome to the Coding Arena! ⚔️

Bhai, ek honest sawaal!

Tu C ke loops, arrays, functions, pointers aur structures padh chuka hai. Lekin agar main bolun:

**"Ek program banao jo 10 lakh integers process kare, duplicates identify kare, memory efficiently manage kare aur invalid input handle kare."**

Toh kya tu independently bana payega? 🤔

Agar abhi confidence 100% nahi hai, toh tension nahi! 😂 Isi chapter ka purpose hai tujhe independent problem solver banana.

## Our Engineering Philosophy

Har problem ko is workflow se solve karenge:

```text
       PROBLEM STATEMENT
              |
              v
       UNDERSTAND INPUT
              |
              v
       IDENTIFY OUTPUT
              |
              v
       ANALYSE CONSTRAINTS
              |
              v
       DESIGN ALGORITHM
              |
              v
       WRITE PSEUDOCODE
              |
              v
       IMPLEMENT IN C
              |
              v
       DRY RUN + DEBUG
              |
              v
       TEST EDGE CASES
              |
              v
       ANALYSE COMPLEXITY
              |
              v
       DOCUMENT SOLUTION
```

**Remember:** Code likhna problem-solving ka ek stage hai, poora problem-solving process nahi.

---

# 2. How to Approach Any Coding Problem 🧠

Kisi bhi problem ko dekhte hi code likhna start mat kar dena. 😂

Pehle problem ko understand kar.

## Step 1 — Understand the Problem

Example:

"Find the largest number among three integers."

Questions:

- Input kya hai?
- Output kya chahiye?
- Negative values allowed hain?
- Equal values possible hain?
- Integer range kya hai?

## Step 2 — Identify Input and Output

```text
Input:
a = 10
b = 25
c = 15

Output:
Largest = 25
```

## Step 3 — Develop Logic

Compare the three numbers.

```text
If a >= b and a >= c:
    largest = a

Else if b >= a and b >= c:
    largest = b

Else:
    largest = c
```

## Step 4 — Implement

```c
#include <stdio.h>

int main(void)
{
    int a, b, c;
    int largest;

    printf("Enter three integers: ");

    if (scanf("%d %d %d", &a, &b, &c) != 3)
    {
        printf("Invalid input.\n");
        return 1;
    }

    if (a >= b && a >= c)
    {
        largest = a;
    }
    else if (b >= a && b >= c)
    {
        largest = b;
    }
    else
    {
        largest = c;
    }

    printf("Largest = %d\n", largest);

    return 0;
}
```

## Step 5 — Test

| Input | Expected Output |
|---|---:|
| 10, 25, 15 | 25 |
| 50, 20, 10 | 50 |
| 10, 20, 30 | 30 |
| 5, 5, 5 | 5 |
| -10, -5, -20 | -5 |

## Step 6 — Complexity

Three values compare ho rahe hain.

Time complexity: **O(1)**  
Auxiliary space complexity: **O(1)**

Bhai, yahi systematic approach har problem mein use karni hai! 🚀

---

# 3. Problem Bank Structure 🗺️

Hum problems ko 15 major domains mein divide karenge.

| Domain | Core Concepts | Difficulty |
|---|---|---|
| 1. Basic Arithmetic | Variables, operators, I/O | Beginner |
| 2. Number Logic | Loops, conditions, digits | Beginner–Intermediate |
| 3. Mathematical Algorithms | GCD, LCM, primes, series | Intermediate |
| 4. Pattern Programming | Nested loops | Beginner–Intermediate |
| 5. Loops and Series | Iteration, accumulation | Intermediate |
| 6. Functions | Modular programming | Intermediate |
| 7. Recursion | Call stack, base cases | Intermediate–Advanced |
| 8. Arrays | Searching, traversal, manipulation | Intermediate |
| 9. Sorting | Comparison-based algorithms | Intermediate–Advanced |
| 10. Matrices | 2D arrays | Intermediate |
| 11. Strings | Character arrays, parsing | Intermediate |
| 12. Pointers | Addresses, pointer operations | Advanced |
| 13. Dynamic Memory | Allocation, ownership | Advanced |
| 14. Structures | Records, data modelling | Intermediate–Advanced |
| 15. File Handling | Persistent storage, processing | Advanced |

Har domain mein hum beginner se advanced engineering problems tak progress karenge.

---

# PART 01 — BASIC ARITHMETIC AND CALCULATIONS 🟢

Bhai, yahan se coding ka warm-up start karte hain! 😂

## Problem 1 — Add Two Numbers

### Problem Statement

Write a C program to input two integers and calculate their sum.

### Example

```text
Input:
10 20

Output:
Sum = 30
```

### Algorithm

1. Start.
2. Declare two integer variables.
3. Read both integers.
4. Calculate their sum.
5. Display result.
6. Stop.

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int a, b;

    printf("Enter two integers: ");

    if (scanf("%d %d", &a, &b) != 2)
    {
        printf("Invalid input.\n");
        return 1;
    }

    printf("Sum = %d\n", a + b);

    return 0;
}
```

### Dry Run

| a | b | Operation | Result |
|---:|---:|---|---:|
| 10 | 20 | 10 + 20 | 30 |

### Complexity

- Time: O(1)
- Auxiliary space: O(1)

### Edge Cases

- Zero values.
- Negative values.
- Maximum and minimum integer values.
- Addition overflow.

**Engineering Note:** Signed integer overflow is undefined behaviour. Production code must validate arithmetic bounds when input ranges are unrestricted.

---

## Problem 2 — Calculate Simple Interest

### Problem Statement

Calculate simple interest using:

\[
SI = \frac{P \times R \times T}{100}
\]

Where:

- P = Principal.
- R = Annual interest rate.
- T = Time in years.

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    double principal;
    double rate;
    double time;
    double interest;

    printf("Enter principal: ");

    if (scanf("%lf", &principal) != 1 || principal < 0)
    {
        printf("Invalid principal.\n");
        return 1;
    }

    printf("Enter annual rate: ");

    if (scanf("%lf", &rate) != 1 || rate < 0)
    {
        printf("Invalid rate.\n");
        return 1;
    }

    printf("Enter time in years: ");

    if (scanf("%lf", &time) != 1 || time < 0)
    {
        printf("Invalid time.\n");
        return 1;
    }

    interest = principal * rate * time / 100.0;

    printf("Simple Interest = %.2f\n", interest);

    return 0;
}
```

### Example

```text
Principal = 10000
Rate = 5
Time = 2

Simple Interest = 1000.00
```

### Engineering Consideration

Financial software generally requires carefully defined decimal rounding and monetary representation. Floating-point arithmetic alone may not satisfy exact currency requirements.

---

## Problem 3 — Temperature Conversion

### Formula

Celsius to Fahrenheit:

\[
F = \frac{9}{5}C + 32
\]

Fahrenheit to Celsius:

\[
C = \frac{5}{9}(F-32)
\]

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    double celsius;
    double fahrenheit;

    printf("Enter temperature in Celsius: ");

    if (scanf("%lf", &celsius) != 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    fahrenheit = (9.0 / 5.0) * celsius + 32.0;

    printf("Fahrenheit = %.2f\n", fahrenheit);

    return 0;
}
```

Output:

```text
Enter temperature in Celsius: 25
Fahrenheit = 77.00
```

---

## Problem 4 — Swap Two Numbers

### Method 1: Using a Temporary Variable

```c
#include <stdio.h>

int main(void)
{
    int a = 10;
    int b = 20;

    int temp = a;

    a = b;
    b = temp;

    printf("a = %d\n", a);
    printf("b = %d\n", b);

    return 0;
}
```

Output:

```text
a = 20
b = 10
```

### Method 2: Using a Function and Pointers

```c
#include <stdio.h>

void swap(int *a, int *b)
{
    if (a == NULL || b == NULL)
    {
        return;
    }

    int temp = *a;
    *a = *b;
    *b = temp;
}

int main(void)
{
    int x = 10;
    int y = 20;

    swap(&x, &y);

    printf("%d %d\n", x, y);

    return 0;
}
```

Output:

```text
20 10
```

### Engineering Lesson

C passes arguments by value.

Pointers allow a function to modify caller-owned objects indirectly.

---

## Basic Arithmetic Practice Bank

1. Add two numbers.
2. Subtract two numbers.
3. Multiply two numbers.
4. Divide two numbers safely.
5. Calculate simple interest.
6. Calculate compound interest.
7. Convert Celsius to Fahrenheit.
8. Convert kilometres to miles.
9. Calculate area of a circle.
10. Calculate area of a triangle.
11. Calculate perimeter of a rectangle.
12. Calculate average of three numbers.
13. Swap two numbers.
14. Calculate percentage.
15. Convert seconds into hours, minutes and seconds.
16. Convert decimal hours into hours and minutes.
17. Calculate electricity bill using slabs.
18. Calculate employee gross salary.
19. Calculate discount and final price.
20. Build a basic command-line calculator.

---

# PART 02 — NUMBER LOGIC 🔢

Ab bhai, numbers ke saath dosti karni hai! 😂

Number-based problems loops, conditions, arithmetic operators aur mathematical reasoning develop karte hain.

---

## Problem 5 — Check Even or Odd

### Logic

A number is even if it is divisible by 2.

\[
n \bmod 2 = 0
\]

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter integer: ");

    if (scanf("%d", &n) != 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    if (n % 2 == 0)
    {
        printf("Even\n");
    }
    else
    {
        printf("Odd\n");
    }

    return 0;
}
```

### Test Cases

| Input | Output |
|---:|---|
| 10 | Even |
| 7 | Odd |
| 0 | Even |
| -8 | Even |
| -5 | Odd |

Complexity: O(1) time, O(1) auxiliary space.

---

## Problem 6 — Check Positive, Negative or Zero

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter integer: ");

    if (scanf("%d", &n) != 1)
    {
        return 1;
    }

    if (n > 0)
    {
        printf("Positive\n");
    }
    else if (n < 0)
    {
        printf("Negative\n");
    }
    else
    {
        printf("Zero\n");
    }

    return 0;
}
```

---

## Problem 7 — Count Digits

### Problem Statement

Count the number of decimal digits in an integer.

Example:

```text
Input: 58321
Output: 5
```

### Logic

Repeatedly divide the number by 10.

```text
58321
5832
583
58
5
0
```

Number of divisions: 5.

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    long long n;
    int count = 0;

    printf("Enter integer: ");

    if (scanf("%lld", &n) != 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    do
    {
        count++;
        n /= 10;
    }
    while (n != 0);

    printf("Digits = %d\n", count);

    return 0;
}
```

### Why do we use do-while?

For input zero, ordinary `while(n != 0)` would execute zero times.

But zero itself has one digit.

`do-while` ensures at least one iteration.

Negative values also work because the sign is not counted as a digit.

### Complexity

- Time: O(log₁₀ |n|) for nonzero n.
- Auxiliary space: O(1).

---

## Problem 8 — Sum of Digits

Example:

```text
Input: 583
Output: 16
```

Calculation:

\[
5+8+3=16
\]

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    long long n;
    int sum = 0;

    printf("Enter integer: ");

    if (scanf("%lld", &n) != 1)
    {
        return 1;
    }

    while (n != 0)
    {
        int digit = (int)(n % 10);

        if (digit < 0)
        {
            digit = -digit;
        }

        sum += digit;

        n /= 10;
    }

    printf("Sum = %d\n", sum);

    return 0;
}
```

For zero, the sum remains zero.

The extracted digit is always between -9 and 9, so negating it is safe.

---

## Problem 9 — Reverse a Number

Example:

```text
Input: 1234
Output: 4321
```

### Logic

Extract last digit:

\[
digit=n\bmod 10
\]

Append it:

\[
reverse=reverse\times10+digit
\]

Remove last digit:

\[
n=n/10
\]

### C Implementation with Overflow Checking

```c
#include <stdio.h>
#include <limits.h>

int main(void)
{
    int n;
    int reverse = 0;

    printf("Enter integer: ");

    if (scanf("%d", &n) != 1)
    {
        return 1;
    }

    int sign = n < 0 ? -1 : 1;

    int remaining = n;

    while (remaining != 0)
    {
        int digit = remaining % 10;
        remaining /= 10;

        if (reverse > INT_MAX / 10 ||
            (reverse == INT_MAX / 10 && digit > INT_MAX % 10))
        {
            printf("Reversed value is out of range.\n");
            return 1;
        }

        if (reverse < INT_MIN / 10 ||
            (reverse == INT_MIN / 10 && digit < INT_MIN % 10))
        {
            printf("Reversed value is out of range.\n");
            return 1;
        }

        reverse = reverse * 10 + digit;
    }

    printf("Reverse = %d\n", reverse);

    return 0;
}
```

### Example

```text
Input: 1234
Output: 4321
```

This implementation checks the signed integer range before performing the multiplication and addition.

---

## Problem 10 — Palindrome Number

A number is a palindrome if its digits read the same forward and backward.

Examples:

```text
121  -> Palindrome
1331 -> Palindrome
123  -> Not Palindrome
```

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n;
    int original;
    int reverse = 0;

    printf("Enter non-negative integer: ");

    if (scanf("%d", &n) != 1 || n < 0)
    {
        printf("Invalid input.\n");
        return 1;
    }

    original = n;

    int temp = n;

    while (temp != 0)
    {
        int digit = temp % 10;

        reverse = reverse * 10 + digit;

        temp /= 10;
    }

    if (original == reverse)
    {
        printf("Palindrome\n");
    }
    else
    {
        printf("Not Palindrome\n");
    }

    return 0;
}
```

**Important:** This educational implementation uses `int` and does not check overflow while constructing the reverse. For unrestricted input ranges, reuse the checked reversal approach from Problem 9.

---

## Problem 11 — Armstrong Number

An n-digit number is an Armstrong number if the sum of each digit raised to the power n equals the original number.

Example:

\[
153=1^3+5^3+3^3
\]

\[
153=1+125+27
\]

### C Implementation

```c
#include <stdio.h>

int power_int(int base, int exponent)
{
    int result = 1;

    for (int i = 0; i < exponent; i++)
    {
        result *= base;
    }

    return result;
}

int main(void)
{
    int n;
    int temp;
    int digits = 0;
    int sum = 0;

    printf("Enter non-negative integer: ");

    if (scanf("%d", &n) != 1 || n < 0)
    {
        return 1;
    }

    temp = n;

    do
    {
        digits++;
        temp /= 10;
    }
    while (temp != 0);

    temp = n;

    do
    {
        int digit = temp % 10;

        sum += power_int(digit, digits);

        temp /= 10;
    }
    while (temp != 0);

    if (sum == n)
    {
        printf("Armstrong Number\n");
    }
    else
    {
        printf("Not Armstrong Number\n");
    }

    return 0;
}
```

### Example

```text
Input: 153
Output: Armstrong Number
```

**Engineering Note:** This implementation uses `int`. Intermediate power and sum calculations can overflow for sufficiently large inputs. A production implementation should use checked arithmetic or a wider validated range.

---

## Number Logic Practice Bank

1. Check even or odd.
2. Check positive, negative or zero.
3. Count digits.
4. Sum digits.
5. Product of digits.
6. Reverse a number.
7. Check palindrome.
8. Check Armstrong number.
9. Check prime number.
10. Print all divisors.
11. Check perfect number.
12. Check strong number.
13. Check automorphic number.
14. Check Harshad number.
15. Check neon number.
16. Find largest digit.
17. Find smallest digit.
18. Count even and odd digits.
19. Find frequency of each digit.
20. Remove a specific digit from a number.

---

# PART 03 — MATHEMATICAL ALGORITHMS 🧮

Ab maths aur programming ka combination! 😂

---

## Problem 12 — Factorial

Factorial:

\[
n!=n\times(n-1)\times...\times1
\]

And:

\[
0!=1
\]

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    unsigned int n;
    unsigned long long factorial = 1;

    printf("Enter n (0 to 20): ");

    if (scanf("%u", &n) != 1 || n > 20)
    {
        printf("Invalid input.\n");
        return 1;
    }

    for (unsigned int i = 1; i <= n; i++)
    {
        factorial *= i;
    }

    printf("Factorial = %llu\n", factorial);

    return 0;
}
```

### Why 20?

On implementations where `unsigned long long` has the commonly used 64-bit range, 20! fits but 21! does not.

For strictly portable reasoning, verify the actual type range through `<limits.h>`.

### Complexity

- Time: O(n)
- Auxiliary space: O(1)

---

## Problem 13 — Fibonacci Series

Fibonacci sequence:

\[
0,1,1,2,3,5,8,13,...
\]

Each next term is the sum of the previous two terms.

### C Implementation

```c
#include <stdio.h>
#include <limits.h>

int main(void)
{
    int n;

    unsigned long long a = 0;
    unsigned long long b = 1;

    printf("Enter number of terms: ");

    if (scanf("%d", &n) != 1 || n < 0)
    {
        return 1;
    }

    if (n > 0)
    {
        printf("%llu ", a);
    }

    if (n > 1)
    {
        printf("%llu ", b);
    }

    for (int i = 2; i < n; i++)
    {
        if (ULLONG_MAX - a < b)
        {
            printf("\nNext term exceeds unsigned long long range.\n");
            return 1;
        }

        unsigned long long next = a + b;

        printf("%llu ", next);

        a = b;
        b = next;
    }

    printf("\n");

    return 0;
}
```

### Complexity

- Time: O(n)
- Auxiliary space: O(1)

---

## Problem 14 — GCD Using Euclidean Algorithm

GCD means Greatest Common Divisor.

Example:

\[
GCD(48,18)=6
\]

Euclidean identity:

\[
GCD(a,b)=GCD(b,a\bmod b)
\]

### C Implementation

```c
#include <stdio.h>

long long gcd(long long a, long long b)
{
    while (b != 0)
    {
        long long remainder = a % b;

        a = b;
        b = remainder;
    }

    return a;
}

int main(void)
{
    long long a, b;

    printf("Enter two non-negative integers: ");

    if (scanf("%lld %lld", &a, &b) != 2 ||
        a < 0 || b < 0 || (a == 0 && b == 0))
    {
        printf("Invalid input.\n");
        return 1;
    }

    printf("GCD = %lld\n", gcd(a, b));

    return 0;
}
```

### Dry Run

| a | b | a % b |
|---:|---:|---:|
| 48 | 18 | 12 |
| 18 | 12 | 6 |
| 12 | 6 | 0 |

Result:

```text
GCD = 6
```

### Complexity

O(log min(a,b)) time for positive inputs.

O(1) auxiliary space.

---

## Problem 15 — LCM

LCM means Least Common Multiple.

For positive integers:

\[
LCM(a,b)=\frac{a}{GCD(a,b)}\times b
\]

### C Implementation

```c
#include <stdio.h>
#include <limits.h>

long long gcd(long long a, long long b)
{
    while (b != 0)
    {
        long long r = a % b;
        a = b;
        b = r;
    }

    return a;
}

int main(void)
{
    long long a, b;

    printf("Enter two positive integers: ");

    if (scanf("%lld %lld", &a, &b) != 2 ||
        a <= 0 || b <= 0)
    {
        printf("Invalid input.\n");
        return 1;
    }

    long long g = gcd(a, b);

    long long reduced = a / g;

    if (reduced > LLONG_MAX / b)
    {
        printf("LCM exceeds supported range.\n");
        return 1;
    }

    long long lcm = reduced * b;

    printf("LCM = %lld\n", lcm);

    return 0;
}
```

### Important

Division before multiplication reduces overflow risk.

But the multiplication still requires an explicit range check.

---

## Problem 16 — Prime Number

A prime number has exactly two positive divisors: 1 and itself.

Examples:

```text
2, 3, 5, 7, 11, 13
```

### Optimized Logic

Check divisors only up to the square root of n.

Instead of:

```c
i * i <= n
```

Use:

```c
i <= n / i
```

This avoids overflow from multiplication.

### C Implementation

```c
#include <stdio.h>

int is_prime(int n)
{
    if (n < 2)
    {
        return 0;
    }

    if (n == 2)
    {
        return 1;
    }

    if (n % 2 == 0)
    {
        return 0;
    }

    for (int i = 3; i <= n / i; i += 2)
    {
        if (n % i == 0)
        {
            return 0;
        }
    }

    return 1;
}

int main(void)
{
    int n;

    printf("Enter number: ");

    if (scanf("%d", &n) != 1)
    {
        return 1;
    }

    if (is_prime(n))
    {
        printf("Prime\n");
    }
    else
    {
        printf("Not Prime\n");
    }

    return 0;
}
```

### Complexity

- Time: O(√n)
- Auxiliary space: O(1)

---

## Mathematical Practice Bank

1. Factorial using loop.
2. Factorial using recursion.
3. Fibonacci using iteration.
4. Fibonacci using recursion.
5. GCD using Euclidean algorithm.
6. LCM using GCD.
7. Prime checking.
8. Prime numbers in a range.
9. Prime factorization.
10. Perfect number.
11. Strong number.
12. Sum of natural numbers.
13. Arithmetic progression.
14. Geometric progression.
15. Calculate powers.
16. Integer square root.
17. Check leap year.
18. Calculate combinations.
19. Calculate permutations.
20. Implement a mathematical utility library.

---

# PART 04 — PATTERN PROGRAMMING ⭐

Bhai, pattern programming ka secret stars print karna nahi hai.

**The real skill is deriving the relationship between row, column and output.**

Let's understand.

---

## Problem 17 — Square Pattern

Output:

```text
* * * *
* * * *
* * * *
* * * *
```

### Logic

Four rows.

Each row prints four stars.

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n = 4;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= n; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Complexity

O(n²) time.

---

## Problem 18 — Right Triangle

Output:

```text
*
* *
* * *
* * * *
```

### Observation

Row number determines the number of stars.

For row `i`, print `i` stars.

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n = 4;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= i; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

---

## Problem 19 — Number Triangle

Output:

```text
1
1 2
1 2 3
1 2 3 4
```

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n = 4;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= i; j++)
        {
            printf("%d ", j);
        }

        printf("\n");
    }

    return 0;
}
```

---

## Problem 20 — Pyramid

Output:

```text
   *
  * *
 * * *
* * * *
```

### Logic

Each row contains:

- Leading spaces.
- Stars.

For row `i`:

Spaces:

\[
n-i
\]

Stars:

\[
i
\]

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n = 4;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= n - i; j++)
        {
            printf(" ");
        }

        for (int j = 1; j <= i; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Pattern Practice Bank

1. Solid square.
2. Hollow square.
3. Right triangle.
4. Inverted triangle.
5. Right-aligned triangle.
6. Number triangle.
7. Repeated-number triangle.
8. Floyd's triangle.
9. Pyramid.
10. Inverted pyramid.
11. Diamond.
12. Hollow pyramid.
13. Pascal's triangle.
14. Alphabet triangle.
15. Butterfly pattern.
16. X pattern.
17. Binary triangle.
18. Multiplication triangle.
19. Concentric number square.
20. Design a pattern using row-column formulas.

---

# PART 05 — LOOPS AND SERIES 🔁

Ab loops ko practical computational problems mein use karenge.

## Problem 21 — Sum of First N Natural Numbers

Formula:

\[
S=\frac{n(n+1)}{2}
\]

### Loop Implementation

```c
#include <stdio.h>

int main(void)
{
    int n;
    long long sum = 0;

    printf("Enter n: ");

    if (scanf("%d", &n) != 1 || n < 0)
    {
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

### Complexity

- Loop: O(n).
- Formula: O(1), provided arithmetic is performed safely.

## Problem 22 — Multiplication Table

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter number: ");

    if (scanf("%d", &n) != 1)
    {
        return 1;
    }

    for (int i = 1; i <= 10; i++)
    {
        printf("%d x %d = %d\n", n, i, n * i);
    }

    return 0;
}
```

**Note:** For unrestricted integer inputs, multiplication overflow must be considered.

## Problem 23 — Power Using Loop

Calculate:

\[
a^b
\]

For non-negative integer exponent b.

```c
#include <stdio.h>

int main(void)
{
    int base;
    unsigned int exponent;

    long long result = 1;

    printf("Enter base and exponent: ");

    if (scanf("%d %u", &base, &exponent) != 2)
    {
        return 1;
    }

    for (unsigned int i = 0; i < exponent; i++)
    {
        if (base != 0 &&
            (result > 0 && base > 0 &&
             result > LLONG_MAX / base))
        {
            printf("Overflow detected.\n");
            return 1;
        }

        result *= base;
    }

    printf("Result = %lld\n", result);

    return 0;
}
```

For a production-ready implementation, include `<limits.h>` and handle positive and negative multiplication bounds completely. This abbreviated example is a starting exercise, not a general checked-power library.

### Loop and Series Practice Bank

1. Sum of natural numbers.
2. Sum of even numbers.
3. Sum of odd numbers.
4. Multiplication table.
5. Power using loop.
6. Harmonic series.
7. Arithmetic progression.
8. Geometric progression.
9. Sum of squares.
10. Sum of cubes.
11. Print numbers in reverse.
12. Generate Fibonacci series.
13. Count prime numbers in a range.
14. Nested-loop multiplication table.
15. Calculate running averages.

---

# PART 06 — FUNCTIONS AND MODULAR PROGRAMMING 🧩

Ab code ko reusable components mein divide karenge.

## Problem 24 — Calculator Using Functions

### Requirements

Implement:

- Addition.
- Subtraction.
- Multiplication.
- Division.

### C Implementation

```c
#include <stdio.h>

double add(double a, double b)
{
    return a + b;
}

double subtract(double a, double b)
{
    return a - b;
}

double multiply(double a, double b)
{
    return a * b;
}

int divide(double a, double b, double *result)
{
    if (result == NULL || b == 0.0)
    {
        return 0;
    }

    *result = a / b;

    return 1;
}

int main(void)
{
    double a, b, result;
    char operation;

    printf("Enter expression (a operator b): ");

    if (scanf("%lf %c %lf", &a, &operation, &b) != 3)
    {
        printf("Invalid input.\n");
        return 1;
    }

    switch (operation)
    {
        case '+':
            result = add(a, b);
            break;

        case '-':
            result = subtract(a, b);
            break;

        case '*':
            result = multiply(a, b);
            break;

        case '/':
            if (!divide(a, b, &result))
            {
                printf("Division not possible.\n");
                return 1;
            }
            break;

        default:
            printf("Unsupported operator.\n");
            return 1;
    }

    printf("Result = %.2f\n", result);

    return 0;
}
```

### Example

```text
Input:
10 * 5

Output:
Result = 50.00
```

### Engineering Concepts

- Function decomposition.
- Parameter passing.
- Return values.
- Input validation.
- Error handling.
- Separation of responsibilities.

### Function Practice Bank

1. Function to add two numbers.
2. Function to find maximum.
3. Function to check prime.
4. Function to calculate factorial.
5. Function to calculate GCD.
6. Function to reverse an array.
7. Function to search an array.
8. Function to count vowels.
9. Function to swap using pointers.
10. Build a reusable mathematical library.

---

# PART 07 — RECURSION 🔄

Recursion is a technique in which a function calls itself directly or indirectly.

Every recursive solution must have:

1. Base case.
2. Recursive case.
3. Progress toward termination.

## Problem 25 — Recursive Factorial

### Definition

\[
n!=n\times(n-1)!
\]

Base case:

\[
0!=1
\]

### C Implementation

```c
#include <stdio.h>

unsigned long long factorial(unsigned int n)
{
    if (n == 0)
    {
        return 1;
    }

    return n * factorial(n - 1);
}

int main(void)
{
    unsigned int n;

    printf("Enter n (0 to 20): ");

    if (scanf("%u", &n) != 1 || n > 20)
    {
        return 1;
    }

    printf("Factorial = %llu\n", factorial(n));

    return 0;
}
```

### Recursion Dry Run

```text
factorial(4)
    |
    v
4 * factorial(3)
        |
        v
    3 * factorial(2)
            |
            v
        2 * factorial(1)
                |
                v
            1 * factorial(0)
                    |
                    v
                    1
```

Unwinding:

```text
factorial(0) = 1
factorial(1) = 1
factorial(2) = 2
factorial(3) = 6
factorial(4) = 24
```

Complexity:

- Time: O(n).
- Auxiliary call-stack space: O(n).

## Problem 26 — Recursive Sum

```c
#include <stdio.h>

long long sum_n(unsigned int n)
{
    if (n == 0)
    {
        return 0;
    }

    return n + sum_n(n - 1);
}

int main(void)
{
    unsigned int n;

    if (scanf("%u", &n) != 1)
    {
        return 1;
    }

    printf("%lld\n", sum_n(n));

    return 0;
}
```

For sufficiently large `n`, both result range and recursion depth need validation.

## Problem 27 — Recursive GCD

```c
#include <stdio.h>

long long gcd(long long a, long long b)
{
    if (b == 0)
    {
        return a;
    }

    return gcd(b, a % b);
}

int main(void)
{
    long long a, b;

    if (scanf("%lld %lld", &a, &b) != 2 ||
        a < 0 || b < 0 || (a == 0 && b == 0))
    {
        return 1;
    }

    printf("%lld\n", gcd(a, b));

    return 0;
}
```

### Recursion Practice Bank

1. Factorial.
2. Sum of first N numbers.
3. Fibonacci.
4. Power.
5. GCD.
6. Sum of digits.
7. Reverse a string.
8. Binary search.
9. Tower of Hanoi.
10. Recursive array traversal.
11. Recursive palindrome check.
12. Recursive maximum element.
13. Recursive multiplication.
14. Generate permutations.
15. Backtracking maze solver.

---

# PART 08 — ARRAYS AND SEARCHING 🔍

Ab arrays ke saath serious problem-solving karenge.

## Problem 28 — Find Maximum Element

### Input

```text
5
10 50 20 80 30
```

### Output

```text
Maximum = 80
```

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter array size: ");

    if (scanf("%d", &n) != 1 || n <= 0 || n > 1000)
    {
        return 1;
    }

    int arr[1000];

    for (int i = 0; i < n; i++)
    {
        if (scanf("%d", &arr[i]) != 1)
        {
            return 1;
        }
    }

    int maximum = arr[0];

    for (int i = 1; i < n; i++)
    {
        if (arr[i] > maximum)
        {
            maximum = arr[i];
        }
    }

    printf("Maximum = %d\n", maximum);

    return 0;
}
```

Complexity:

- Time: O(n).
- Auxiliary space: O(1), excluding the fixed input array.

## Problem 29 — Linear Search

Search for a target value in an array.

```c
#include <stdio.h>

int linear_search(const int arr[], int n, int target)
{
    for (int i = 0; i < n; i++)
    {
        if (arr[i] == target)
        {
            return i;
        }
    }

    return -1;
}

int main(void)
{
    int arr[] = {10, 20, 30, 40, 50};

    int n = (int)(sizeof arr / sizeof arr[0]);

    int target = 30;

    int index = linear_search(arr, n, target);

    if (index == -1)
    {
        printf("Not found\n");
    }
    else
    {
        printf("Found at index %d\n", index);
    }

    return 0;
}
```

Complexity:

- Best: O(1).
- Worst: O(n).
- Auxiliary space: O(1).

## Problem 30 — Binary Search

Binary search requires sorted data.

### Logic

1. Find middle element.
2. Compare with target.
3. If equal, return index.
4. If target is smaller, search left half.
5. Otherwise, search right half.

### C Implementation

```c
#include <stdio.h>

int binary_search(const int arr[], int n, int target)
{
    int low = 0;
    int high = n - 1;

    while (low <= high)
    {
        int mid = low + (high - low) / 2;

        if (arr[mid] == target)
        {
            return mid;
        }

        if (arr[mid] < target)
        {
            low = mid + 1;
        }
        else
        {
            high = mid - 1;
        }
    }

    return -1;
}

int main(void)
{
    int arr[] = {10, 20, 30, 40, 50};

    int n = (int)(sizeof arr / sizeof arr[0]);

    int target = 40;

    int index = binary_search(arr, n, target);

    printf("Index = %d\n", index);

    return 0;
}
```

Complexity:

- Time: O(log n).
- Auxiliary space: O(1).

### Important

Binary search on an unsorted array is not correct.

---

## Array Practice Bank

1. Find maximum.
2. Find minimum.
3. Calculate sum.
4. Calculate average.
5. Reverse array.
6. Linear search.
7. Binary search.
8. Count duplicates.
9. Remove duplicates.
10. Find second-largest element.
11. Rotate array left.
12. Rotate array right.
13. Merge arrays.
14. Find missing number under defined constraints.
15. Find frequency of elements.
16. Move zeros to end.
17. Find pair with target sum.
18. Check sorted array.
19. Find intersection of arrays.
20. Find union of arrays.

---

# PART 09 — SORTING ALGORITHMS 📊

Sorting means arranging data in a specified order.

## Problem 31 — Bubble Sort

### Logic

Compare adjacent elements and swap them when out of order.

### C Implementation

```c
#include <stdio.h>

void bubble_sort(int arr[], int n)
{
    for (int i = 0; i < n - 1; i++)
    {
        int swapped = 0;

        for (int j = 0; j < n - 1 - i; j++)
        {
            if (arr[j] > arr[j + 1])
            {
                int temp = arr[j];

                arr[j] = arr[j + 1];
                arr[j + 1] = temp;

                swapped = 1;
            }
        }

        if (!swapped)
        {
            break;
        }
    }
}

int main(void)
{
    int arr[] = {5, 1, 4, 2, 8};

    int n = (int)(sizeof arr / sizeof arr[0]);

    bubble_sort(arr, n);

    for (int i = 0; i < n; i++)
    {
        printf("%d ", arr[i]);
    }

    printf("\n");

    return 0;
}
```

Output:

```text
1 2 4 5 8
```

Complexity:

- Best: O(n) with early-exit optimization.
- Average: O(n²).
- Worst: O(n²).
- Auxiliary space: O(1).

## Sorting Algorithm Comparison

| Algorithm | Best | Average | Worst |
|---|---:|---:|---:|
| Bubble Sort | O(n) optimized | O(n²) | O(n²) |
| Selection Sort | O(n²) | O(n²) | O(n²) |
| Insertion Sort | O(n) | O(n²) | O(n²) |
| Merge Sort | O(n log n) | O(n log n) | O(n log n) |
| Quick Sort | O(n log n) | O(n log n) | O(n²) |
| Heap Sort | O(n log n) | O(n log n) | O(n log n) |

### Sorting Practice Bank

1. Bubble sort.
2. Selection sort.
3. Insertion sort.
4. Merge sort.
5. Quick sort.
6. Heap sort.
7. Sort in descending order.
8. Sort strings alphabetically.
9. Sort structures by marks.
10. Sort records by student ID.
11. Find kth smallest element.
12. Merge two sorted arrays.
13. Count inversions.
14. Sort nearly sorted arrays.
15. Compare sorting performance experimentally.

---

# PART 10 — MATRIX AND MULTIDIMENSIONAL ARRAYS 🧮

## Problem 32 — Matrix Addition

Two matrices can be added when their dimensions match.

For matrices A and B:

\[
C[i][j]=A[i][j]+B[i][j]
\]

### C Implementation

```c
#include <stdio.h>

int main(void)
{
    int a[2][2] = {
        {1, 2},
        {3, 4}
    };

    int b[2][2] = {
        {5, 6},
        {7, 8}
    };

    int c[2][2];

    for (int i = 0; i < 2; i++)
    {
        for (int j = 0; j < 2; j++)
        {
            c[i][j] = a[i][j] + b[i][j];
        }
    }

    for (int i = 0; i < 2; i++)
    {
        for (int j = 0; j < 2; j++)
        {
            printf("%d ", c[i][j]);
        }

        printf("\n");
    }

    return 0;
}
```

Output:

```text
6 8
10 12
```

## Problem 33 — Matrix Transpose

Transpose converts rows into columns.

\[
B[j][i]=A[i][j]
\]

```c
#include <stdio.h>

int main(void)
{
    int a[2][3] = {
        {1, 2, 3},
        {4, 5, 6}
    };

    int transpose[3][2];

    for (int i = 0; i < 2; i++)
    {
        for (int j = 0; j < 3; j++)
        {
            transpose[j][i] = a[i][j];
        }
    }

    for (int i = 0; i < 3; i++)
    {
        for (int j = 0; j < 2; j++)
        {
            printf("%d ", transpose[i][j]);
        }

        printf("\n");
    }

    return 0;
}
```

Output:

```text
1 4
2 5
3 6
```

### Matrix Practice Bank

1. Matrix addition.
2. Matrix subtraction.
3. Matrix multiplication.
4. Transpose.
5. Diagonal sum.
6. Trace of a matrix.
7. Check identity matrix.
8. Check symmetric matrix.
9. Find maximum element.
10. Find minimum element.
11. Row-wise sum.
12. Column-wise sum.
13. Rotate matrix by 90 degrees.
14. Search in sorted matrix.
15. Implement matrix multiplication with dynamic memory.

---

# PART 11 — STRING PROCESSING 🔤

Strings are null-terminated character sequences.

Let's solve practical string problems.

## Problem 34 — Find String Length Without strlen()

```c
#include <stdio.h>

int main(void)
{
    char str[100];

    printf("Enter a word: ");

    if (scanf("%99s", str) != 1)
    {
        return 1;
    }

    int length = 0;

    while (str[length] != '\0')
    {
        length++;
    }

    printf("Length = %d\n", length);

    return 0;
}
```

Output:

```text
Input: Aman
Length = 4
```

This reads a single whitespace-delimited word.

## Problem 35 — Reverse a String

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char str[100];

    printf("Enter a word: ");

    if (scanf("%99s", str) != 1)
    {
        return 1;
    }

    size_t length = strlen(str);

    for (size_t i = 0; i < length / 2; i++)
    {
        char temp = str[i];

        str[i] = str[length - 1 - i];
        str[length - 1 - i] = temp;
    }

    printf("Reversed = %s\n", str);

    return 0;
}
```

## Problem 36 — Count Vowels

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    char str[200];

    printf("Enter text: ");

    if (fgets(str, sizeof str, stdin) == NULL)
    {
        return 1;
    }

    int vowels = 0;

    for (int i = 0; str[i] != '\0'; i++)
    {
        int ch = tolower((unsigned char)str[i]);

        if (ch == 'a' || ch == 'e' ||
            ch == 'i' || ch == 'o' ||
            ch == 'u')
        {
            vowels++;
        }
    }

    printf("Vowels = %d\n", vowels);

    return 0;
}
```

### String Practice Bank

1. Find length.
2. Copy string.
3. Concatenate strings.
4. Compare strings.
5. Reverse string.
6. Check palindrome.
7. Count vowels.
8. Count consonants.
9. Count words.
10. Count characters.
11. Count spaces.
12. Find character frequency.
13. Convert lowercase to uppercase.
14. Remove spaces.
15. Find substring.
16. Replace character.
17. Remove duplicate characters.
18. Check anagram.
19. Sort characters.
20. Build a text analyzer.

**Engineering Note:** These byte-oriented examples are not Unicode-aware. UTF-8 text may contain multibyte characters, so reversing or indexing bytes is not equivalent to manipulating user-perceived characters.

---

# PART 12 — POINTER PROBLEMS 👉

Now pointer power! 😂

## Problem 37 — Access Variable Using Pointer

```c
#include <stdio.h>

int main(void)
{
    int x = 100;

    int *p = &x;

    printf("Value = %d\n", *p);

    printf("Address = %p\n", (void *)p);

    return 0;
}
```

Output:

```text
Value = 100
Address = implementation-dependent
```

## Problem 38 — Swap Using Pointers

```c
#include <stdio.h>

void swap(int *a, int *b)
{
    if (a == NULL || b == NULL)
    {
        return;
    }

    int temp = *a;
    *a = *b;
    *b = temp;
}

int main(void)
{
    int a = 5;
    int b = 10;

    swap(&a, &b);

    printf("%d %d\n", a, b);

    return 0;
}
```

Output:

```text
10 5
```

## Problem 39 — Array Traversal Using Pointer Arithmetic

```c
#include <stdio.h>

int main(void)
{
    int arr[] = {10, 20, 30, 40, 50};

    int *p = arr;

    size_t n = sizeof arr / sizeof arr[0];

    for (size_t i = 0; i < n; i++)
    {
        printf("%d ", *(p + i));
    }

    printf("\n");

    return 0;
}
```

Output:

```text
10 20 30 40 50
```

### Pointer Practice Bank

1. Access variable using pointer.
2. Swap two integers.
3. Traverse array using pointer.
4. Find maximum using pointer.
5. Find array sum using pointer.
6. Reverse array using pointers.
7. Pass pointer to function.
8. Implement pointer-to-pointer.
9. Use function pointers.
10. Implement a callback.
11. Pointer to structure.
12. Array of pointers.
13. Pointer to array.
14. Implement string functions using pointers.
15. Build a memory-inspection utility.

---

# PART 13 — DYNAMIC MEMORY MANAGEMENT 🧠

Now let's combine pointers with dynamic memory allocation.

## Problem 40 — Dynamic Array

### Requirements

- Ask user for array size.
- Allocate memory.
- Read values.
- Calculate sum.
- Release memory.

### C Implementation

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    size_t n;

    printf("Enter number of elements: ");

    if (scanf("%zu", &n) != 1 || n == 0)
    {
        printf("Invalid size.\n");
        return 1;
    }

    if (n > SIZE_MAX / sizeof(int))
    {
        printf("Requested size is too large.\n");
        return 1;
    }

    int *arr = malloc(n * sizeof *arr);

    if (arr == NULL)
    {
        printf("Memory allocation failed.\n");
        return 1;
    }

    long long sum = 0;

    for (size_t i = 0; i < n; i++)
    {
        if (scanf("%d", &arr[i]) != 1)
        {
            printf("Invalid input.\n");
            free(arr);
            return 1;
        }

        sum += arr[i];
    }

    printf("Sum = %lld\n", sum);

    free(arr);

    return 0;
}
```

This example assumes a platform where the relevant integer types are available through the included headers; include `<stdint.h>` to obtain `SIZE_MAX` where provided by the implementation.

### Dynamic Memory Practice Bank

1. Allocate an integer.
2. Allocate an array.
3. Use calloc().
4. Resize using realloc().
5. Free memory correctly.
6. Build dynamic string storage.
7. Create a dynamic matrix.
8. Implement dynamic array append.
9. Implement dynamic array deletion.
10. Build a dynamic student record list.
11. Implement a linked list.
12. Implement a stack.
13. Implement a queue.
14. Build a memory allocation tracker.
15. Design a reusable vector-like container.

---

# PART 14 — STRUCTURES AND DATA MODELLING 🏗️

Real applications generally process meaningful records rather than unrelated variables.

## Problem 41 — Student Structure

```c
#include <stdio.h>

typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;

int main(void)
{
    Student s = {
        101,
        "Aman",
        92.5f
    };

    printf("ID: %d\n", s.id);
    printf("Name: %s\n", s.name);
    printf("Marks: %.2f\n", s.marks);

    return 0;
}
```

## Problem 42 — Array of Structures

```c
#include <stdio.h>

typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;

int main(void)
{
    Student students[3] = {
        {101, "Aman", 90.0f},
        {102, "Rahul", 85.0f},
        {103, "Riya", 95.0f}
    };

    for (int i = 0; i < 3; i++)
    {
        printf("%d %s %.2f\n",
               students[i].id,
               students[i].name,
               students[i].marks);
    }

    return 0;
}
```

## Problem 43 — Find Topper

```c
#include <stdio.h>

typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;

int main(void)
{
    Student students[3] = {
        {101, "Aman", 90.0f},
        {102, "Rahul", 85.0f},
        {103, "Riya", 95.0f}
    };

    int topper = 0;

    for (int i = 1; i < 3; i++)
    {
        if (students[i].marks > students[topper].marks)
        {
            topper = i;
        }
    }

    printf("Topper: %s\n", students[topper].name);

    return 0;
}
```

Output:

```text
Topper: Riya
```

### Structure Practice Bank

1. Create a student structure.
2. Create employee records.
3. Create product records.
4. Store multiple students.
5. Search by ID.
6. Sort records by marks.
7. Pass structures to functions.
8. Use structure pointers.
9. Create nested structures.
10. Use enumerations for status.
11. Create a self-referential structure.
12. Build a linked-list node.
13. Build an inventory system.
14. Build a library management model.
15. Build a student database.

---

# PART 15 — FILE HANDLING PROBLEMS 📂

Now permanent storage!

## Problem 44 — Write Data to File

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "w");

    if (fp == NULL)
    {
        perror("fopen");
        return 1;
    }

    if (fprintf(fp, "Hello C Programming\n") < 0)
    {
        printf("Write failed.\n");
        fclose(fp);
        return 1;
    }

    if (fclose(fp) == EOF)
    {
        printf("Close failed.\n");
        return 1;
    }

    return 0;
}
```

## Problem 45 — Read Data from File

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "r");

    if (fp == NULL)
    {
        perror("fopen");
        return 1;
    }

    char buffer[100];

    while (fgets(buffer, sizeof buffer, fp) != NULL)
    {
        printf("%s", buffer);
    }

    if (ferror(fp))
    {
        printf("Read error.\n");
        fclose(fp);
        return 1;
    }

    fclose(fp);

    return 0;
}
```

## Problem 46 — Copy File

```c
#include <stdio.h>

int main(void)
{
    FILE *source = fopen("source.txt", "rb");

    if (source == NULL)
    {
        perror("Source");
        return 1;
    }

    FILE *destination = fopen("destination.txt", "wb");

    if (destination == NULL)
    {
        perror("Destination");
        fclose(source);
        return 1;
    }

    int ch;
    int failed = 0;

    while ((ch = fgetc(source)) != EOF)
    {
        if (fputc(ch, destination) == EOF)
        {
            failed = 1;
            break;
        }
    }

    if (ferror(source))
    {
        failed = 1;
    }

    if (fclose(source) == EOF)
    {
        failed = 1;
    }

    if (fclose(destination) == EOF)
    {
        failed = 1;
    }

    if (failed)
    {
        printf("File copy failed.\n");
        return 1;
    }

    printf("File copied successfully.\n");

    return 0;
}
```

### File Handling Practice Bank

1. Create a file.
2. Write text.
3. Read text.
4. Append text.
5. Copy a file.
6. Count characters.
7. Count lines.
8. Count words.
9. Search for a word.
10. Store student records.
11. Search records by ID.
12. Update records.
13. Process CSV data.
14. Read binary arrays.
15. Build a persistent record manager.

---

# 4. Integrated Engineering Challenges 🚀

Ab tak humne individual concepts ke problems solve kiye.

Real applications mein multiple concepts combine hote hain.

Yahan se actual engineering thinking develop hogi! 🔥

## Challenge 1 — Student Performance Analyzer 🎓

### Problem Statement

Build an application that processes student marks and generates academic reports.

### Requirements

- Store student ID.
- Store student name.
- Store marks in multiple subjects.
- Calculate total.
- Calculate average.
- Calculate grade.
- Identify topper.
- Search by ID.
- Save records to a file.
- Load records after restart.

### Required Concepts

- Structures.
- Arrays.
- Functions.
- Loops.
- Conditional statements.
- File handling.
- Searching.
- Sorting.

### Acceptance Criteria

| Requirement | Weight |
|---|---:|
| Student data entry | 10 |
| Total and average | 15 |
| Grade calculation | 10 |
| Topper identification | 10 |
| Search functionality | 10 |
| Sorting | 10 |
| File persistence | 15 |
| Input validation | 10 |
| Testing and documentation | 10 |
| Total | 100 |

---

## Challenge 2 — Mini Inventory Management System 📦

### Problem Statement

Develop a command-line inventory application.

### Features

1. Add products.
2. Display products.
3. Search product by ID.
4. Update quantity.
5. Calculate inventory value.
6. Remove products.
7. Store records in files.
8. Validate product information.

### Data Model

```c
typedef struct
{
    int id;
    char name[50];
    int quantity;
    double price;
} Product;
```

### Required Concepts

- Structures.
- Arrays or dynamic memory.
- Functions.
- Searching.
- File handling.
- Input validation.

---

## Challenge 3 — Text File Analyzer 📝

### Problem Statement

Create a program that analyses a text file.

### Features

- Count characters.
- Count words.
- Count lines.
- Count vowels.
- Count consonants.
- Find most frequent character.
- Search for a word.

### Engineering Considerations

- Empty files.
- Very large files.
- Long lines.
- Different line-ending conventions.
- Character encoding.
- Read errors.

---

## Challenge 4 — Dynamic Student Record Manager 🧠

### Problem Statement

Create a student record manager using dynamic memory.

### Features

- Add student.
- Delete student.
- Search student.
- Update student.
- Sort student records.
- Resize storage.
- Save records to file.
- Release all memory.

### Required Concepts

- Pointers.
- Structures.
- Dynamic allocation.
- `malloc()`.
- `realloc()`.
- `free()`.
- Searching.
- Sorting.
- File handling.

---

## Challenge 5 — Mini Command-Line Utility ⚙️

Build a utility that reads a text file and provides:

- Line count.
- Word count.
- Character count.
- Search.
- Summary report.
- Error handling.

Think of it as a simplified educational version of a system text-processing utility.

---

# 5. Complexity Analysis — Think Like an Engineer 📈

Code likhna enough nahi hai.

Humein understand karna hoga ki input size badhne par program ka performance kaise change hota hai.

## Common Time Complexities

| Complexity | Meaning | Example |
|---|---|---|
| O(1) | Constant | Array index access |
| O(log n) | Logarithmic | Binary search |
| O(n) | Linear | Linear search |
| O(n log n) | Linearithmic | Merge sort |
| O(n²) | Quadratic | Bubble sort |
| O(n³) | Cubic | Basic matrix multiplication |

### Example 1

```c
for (int i = 0; i < n; i++)
{
    printf("%d\n", i);
}
```

Time: O(n).

### Example 2

```c
for (int i = 0; i < n; i++)
{
    for (int j = 0; j < n; j++)
    {
        printf("%d %d\n", i, j);
    }
}
```

Time: O(n²).

### Example 3

```c
while (n > 1)
{
    n /= 2;
}
```

Time: O(log n).

### Engineering Question

Agar input size 1,000 se 100,000 ho jaata hai, toh O(n²) algorithm kitna expensive ho sakta hai?

Answer: Work roughly input-size ratio ke square ke according grow kar sakta hai.

Isliye algorithm selection important hai.

---

# 6. Code Quality Standards 🛡️

Professional code sirf correct output produce nahi karta.

It should also be:

- Readable.
- Maintainable.
- Testable.
- Modular.
- Efficient.
- Safe.
- Documented.

### Poor Code

```c
int a,b,c;
scanf("%d%d",&a,&b);
c=a+b;
printf("%d",c);
```

### Better Code

```c
#include <stdio.h>

int main(void)
{
    int first_number;
    int second_number;

    printf("Enter two integers: ");

    if (scanf("%d %d", &first_number, &second_number) != 2)
    {
        printf("Invalid input.\n");
        return 1;
    }

    int sum = first_number + second_number;

    printf("Sum = %d\n", sum);

    return 0;
}
```

### Code Review Checklist

- [ ] Meaningful variable names.
- [ ] Proper indentation.
- [ ] Functions have clear responsibilities.
- [ ] Input validation is present.
- [ ] Return values are checked.
- [ ] Array bounds are respected.
- [ ] Pointer validity is maintained.
- [ ] Memory is released.
- [ ] Integer overflow risks are considered.
- [ ] Compiler warnings are investigated.
- [ ] Tests cover edge cases.
- [ ] Documentation explains usage.

---

# 7. Testing Strategy for Every Problem 🧪

Har coding problem ke liye minimum test strategy maintain kar.

## Test Category 1 — Normal Cases

Typical valid inputs.

## Test Category 2 — Boundary Cases

Minimum and maximum permitted values.

## Test Category 3 — Invalid Cases

Incorrect input or values outside allowed constraints.

## Test Category 4 — Empty Cases

Empty strings, zero elements, empty files where applicable.

## Test Category 5 — Large Cases

Large input sizes to investigate performance and overflow.

## Test Category 6 — Regression Cases

Previously failing inputs after a fix.

### Example: Array Maximum

| Test | Input | Expected |
|---|---|---|
| Single element | `[5]` | 5 |
| Positive | `[1, 9, 3]` | 9 |
| Negative | `[-5, -2, -8]` | -2 |
| Equal | `[4, 4, 4]` | 4 |
| Mixed | `[-10, 0, 8]` | 8 |
| Empty array | Not permitted by function contract | Reject |

---

# 8. GATE CSE and Interview Challenge Bank 🧠

Ab thode conceptual aur algorithmic questions.

## Question 1

What is the difference between O(n) and O(n²) algorithms?

<details>
<summary>🤫 Reveal Answer</summary>

O(n) grows linearly with input size.

O(n²) grows quadratically.

For large inputs, O(n²) generally performs significantly more operations.

</details>

## Question 2

Why does binary search require sorted data?

<details>
<summary>🤫 Reveal Answer</summary>

Binary search eliminates half the search interval based on ordering.

Without sorted data, that elimination is not logically valid.

</details>

## Question 3

What is the difference between recursion and iteration?

<details>
<summary>🤫 Reveal Answer</summary>

Iteration repeats operations using loops.

Recursion solves a problem through function calls on smaller or simpler instances.

Recursive implementations generally consume call-stack resources.

</details>

## Question 4

Why should `realloc()` generally be assigned to a temporary pointer?

<details>
<summary>🤫 Reveal Answer</summary>

If `realloc()` fails for a nonzero requested size, the original allocation remains valid.

Assigning directly to the original pointer would lose the original address.

</details>

## Question 5

Why is a structure useful for student records?

<details>
<summary>🤫 Reveal Answer</summary>

It groups related data members of different types into one logical record.

</details>

## Question 6

What is the difference between stack and heap in a typical C implementation?

<details>
<summary>🤫 Reveal Answer</summary>

The stack is commonly used for function-call-related automatic storage.

The heap is commonly used for dynamically allocated storage.

These are common implementation models; the C standard specifies storage duration and allocation behaviour rather than requiring a physical stack and heap layout.

</details>

---

# 9. Professional Internship Assignment — Build a Complete C Application 💼

## Project: Campus Record Management System

### Objective

Develop a command-line application for managing campus records.

### Core Features

1. Student registration.
2. Student search.
3. Student update.
4. Student deletion.
5. Attendance recording.
6. Marks management.
7. Grade calculation.
8. File persistence.
9. Data validation.
10. Error reporting.

### Technical Requirements

- C17.
- Modular source files.
- Header guards.
- Structures.
- Dynamic memory.
- File handling.
- Searching and sorting.
- Unit tests.
- Sanitizer testing.
- README documentation.

### Suggested Project Architecture

```text
campus-record-system/
│
├── include/
│   ├── student.h
│   ├── attendance.h
│   ├── storage.h
│   └── validation.h
│
├── src/
│   ├── main.c
│   ├── student.c
│   ├── attendance.c
│   ├── storage.c
│   └── validation.c
│
├── tests/
│   ├── test_student.c
│   ├── test_storage.c
│   └── test_validation.c
│
├── docs/
│   ├── architecture.md
│   └── test_report.md
│
└── README.md
```

### Suggested Build

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -g \
-Iinclude \
src/*.c \
-o campus_system
```

### Deliverables

- Source code.
- Header files.
- Test cases.
- Test results.
- Architecture documentation.
- README.
- Known limitations.
- Build instructions.

### Evaluation Rubric

| Category | Weight |
|---|---:|
| Functional correctness | 20 |
| Algorithm design | 10 |
| Data structures | 10 |
| Memory safety | 15 |
| Error handling | 10 |
| Testing | 10 |
| Code quality | 10 |
| Documentation | 10 |
| Build reproducibility | 5 |
| Total | 100 |

---

# 10. Ultimate Problem Bank — Master Checklist 🏆

The following is the complete topic-wise practice inventory for this chapter.

## A. Arithmetic

- [ ] Addition.
- [ ] Subtraction.
- [ ] Multiplication.
- [ ] Division.
- [ ] Average.
- [ ] Percentage.
- [ ] Simple interest.
- [ ] Compound interest.
- [ ] Area and perimeter.
- [ ] Unit conversion.

## B. Number Logic

- [ ] Even or odd.
- [ ] Positive or negative.
- [ ] Digit count.
- [ ] Digit sum.
- [ ] Reverse number.
- [ ] Palindrome.
- [ ] Armstrong.
- [ ] Perfect number.
- [ ] Strong number.
- [ ] Prime number.

## C. Mathematics

- [ ] Factorial.
- [ ] Fibonacci.
- [ ] GCD.
- [ ] LCM.
- [ ] Prime factorization.
- [ ] Power.
- [ ] Square root.
- [ ] Combinations.
- [ ] Permutations.
- [ ] Mathematical series.

## D. Patterns

- [ ] Square.
- [ ] Triangle.
- [ ] Inverted triangle.
- [ ] Pyramid.
- [ ] Inverted pyramid.
- [ ] Diamond.
- [ ] Floyd's triangle.
- [ ] Pascal's triangle.
- [ ] Alphabet patterns.
- [ ] Hollow patterns.

## E. Functions and Recursion

- [ ] Calculator.
- [ ] Prime function.
- [ ] Factorial function.
- [ ] Recursive factorial.
- [ ] Recursive Fibonacci.
- [ ] Recursive GCD.
- [ ] Tower of Hanoi.
- [ ] Recursive array traversal.
- [ ] Recursive search.
- [ ] Modular utility library.

## F. Arrays and Searching

- [ ] Maximum and minimum.
- [ ] Sum and average.
- [ ] Reverse.
- [ ] Linear search.
- [ ] Binary search.
- [ ] Duplicate removal.
- [ ] Rotation.
- [ ] Frequency.
- [ ] Missing element.
- [ ] Pair sum.

## G. Sorting

- [ ] Bubble sort.
- [ ] Selection sort.
- [ ] Insertion sort.
- [ ] Merge sort.
- [ ] Quick sort.
- [ ] Heap sort.
- [ ] Kth smallest.
- [ ] Inversion count.
- [ ] Merge sorted arrays.
- [ ] Sorting structures.

## H. Matrices

- [ ] Addition.
- [ ] Subtraction.
- [ ] Multiplication.
- [ ] Transpose.
- [ ] Diagonal sum.
- [ ] Identity matrix.
- [ ] Symmetric matrix.
- [ ] Matrix rotation.
- [ ] Matrix search.
- [ ] Dynamic matrix.

## I. Strings

- [ ] Length.
- [ ] Copy.
- [ ] Concatenate.
- [ ] Compare.
- [ ] Reverse.
- [ ] Palindrome.
- [ ] Vowel count.
- [ ] Word count.
- [ ] Character frequency.
- [ ] Anagram.

## J. Pointers

- [ ] Pointer traversal.
- [ ] Pointer swap.
- [ ] Pointer arithmetic.
- [ ] Pointer to pointer.
- [ ] Function pointers.
- [ ] Callbacks.
- [ ] Pointer to structure.
- [ ] Array of pointers.
- [ ] Pointer to array.
- [ ] Pointer-based string processing.

## K. Dynamic Memory

- [ ] malloc.
- [ ] calloc.
- [ ] realloc.
- [ ] free.
- [ ] Dynamic array.
- [ ] Dynamic string.
- [ ] Dynamic matrix.
- [ ] Dynamic record list.
- [ ] Linked list.
- [ ] Dynamic storage manager.

## L. Structures

- [ ] Student records.
- [ ] Employee records.
- [ ] Product records.
- [ ] Nested structures.
- [ ] Arrays of structures.
- [ ] Structure pointers.
- [ ] Structure sorting.
- [ ] Structure searching.
- [ ] Self-referential structures.
- [ ] Record management.

## M. File Handling

- [ ] Create file.
- [ ] Read file.
- [ ] Write file.
- [ ] Append file.
- [ ] Copy file.
- [ ] Search file.
- [ ] Count words.
- [ ] Count lines.
- [ ] Binary records.
- [ ] Persistent database.

## N. Integrated Projects

- [ ] Student Performance Analyzer.
- [ ] Inventory Management System.
- [ ] Text File Analyzer.
- [ ] Dynamic Student Manager.
- [ ] Command-Line Calculator.
- [ ] Mini Record Database.
- [ ] Log Analyzer.
- [ ] Configuration Parser.
- [ ] Mini Storage Engine.
- [ ] Campus Record System.

---

# 11. Final Mastery Assessment 🎓

Ab apni overall C programming understanding test karne ka time aa gaya hai.

## Section A — Basic Programming

1. Write a calculator.
2. Check prime number.
3. Reverse a number.
4. Generate Fibonacci series.
5. Calculate factorial.

## Section B — Data Processing

6. Find maximum in an array.
7. Implement binary search.
8. Implement merge sort.
9. Perform matrix multiplication.
10. Check string palindrome.

## Section C — Memory and Architecture

11. Swap using pointers.
12. Implement dynamic array.
13. Create student structures.
14. Build a linked list.
15. Implement file-based storage.

## Section D — Engineering

16. Design an error-handling strategy.
17. Create unit tests.
18. Identify memory leaks.
19. Use GDB to debug a defect.
20. Build a complete modular C application.

---

# 12. Final Engineering Principles ❤️

Mere bhai, is chapter ka sabse important lesson yaad rakh:

**A problem solver does not memorize solutions. A problem solver learns how to derive solutions.**

Har unfamiliar problem par ye process follow kar:

1. Problem ko carefully read kar.
2. Inputs and outputs identify kar.
3. Constraints understand kar.
4. Edge cases identify kar.
5. Algorithm design kar.
6. Pseudocode likh.
7. C implementation develop kar.
8. Dry run kar.
9. Test cases execute kar.
10. Complexity analyse kar.
11. Bugs fix kar.
12. Documentation prepare kar.

### Your Engineering Motto

```text
UNDERSTAND
    |
    v
ANALYSE
    |
    v
DESIGN
    |
    v
IMPLEMENT
    |
    v
TEST
    |
    v
DEBUG
    |
    v
OPTIMIZE
    |
    v
DOCUMENT
    |
    v
DELIVER
```

---

# 13. What's Next? 🏭

## Chapter 24 — Industrial Applications of C: From Games to Operating Systems

BHAIIII! 😂🔥

Ye Module 03 ka final chapter hoga!

Ab hum C programming ko real engineering domains mein connect karenge:

- Operating systems and kernels.
- Game engines.
- Compiler development.
- Embedded systems and firmware.
- Networking and protocol implementations.
- Database engines.
- Storage systems.
- Cybersecurity.
- Browsers and graphics.
- Robotics and IoT.
- Scientific computing.

Aur hum educational projects bhi design karenge:

1. Mini arithmetic lexer and parser.
2. Console game engine.
3. Sensor monitoring simulator.
4. Packet parser simulator.
5. Record storage engine.
6. Process management simulator.

**Goal:** C syntax se aage badhkar systems engineering ki thinking develop karna.

---

> **A good programmer can write a solution. An engineer can explain why it works, prove its limits, test its failures and maintain it over time.**

Keep coding, keep questioning, and never fear debugging! 😂🔥💻
