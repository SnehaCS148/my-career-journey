# Chapter 10 — Nested Loops, Pattern Programming & Number Logic 🔁⭐

> **Module 03 — C Programming Foundations**  
> **Part 02 — Programming Logic & Control Flow**

---

# 1. Learning Objectives 🎯

Is chapter ke end tak tu:

- Nested loops ka internal working understand karega.
- Outer loop aur inner loop ke relationship ko visualize kar payega.
- Nested loops ke execution trace tables bana payega.
- Star, triangle, pyramid aur number patterns implement kar payega.
- Number ke digits extract aur manipulate kar payega.
- Prime, palindrome aur Armstrong numbers check kar payega.
- Loop-based problems ki time complexity analyse kar payega.
- Real programming problems ko smaller iterations mein decompose kar payega.

**Engineering objective:** Tu unfamiliar pattern ya number-based problem ko khud analyse karke C program mein convert kar sake. 🧠

---

# 2. Nested Loops Kya Hote Hain? 🔁

Bhai, pehle ek simple situation imagine kar.

Tere college mein 3 classrooms hain. 🏫

Har classroom mein 4 students hain.

Ab tujhe har classroom ke students ki attendance process karni hai.

Kya karega?

1. Pehle classroom select karega.
2. Us classroom ke saare students process karega.
3. Phir next classroom par jayega.
4. Uske students process karega.
5. Ye process sab classrooms ke liye repeat hoga.

Programming mein exactly isi concept ko nested loops represent karte hain.

## Definition

**A nested loop is a loop placed inside another loop.**

Simple language:

Ek loop ke andar doosra loop likhna nested looping kehlata hai.

Example:

```c
for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= 4; j++)
    {
        printf("i = %d, j = %d\n", i, j);
    }
}
```

Yahan:

- Outer loop: `i`
- Inner loop: `j`

Outer loop ki har iteration ke liye inner loop apni complete execution perform karta hai.

---

# 3. Nested Loop Ka Internal Working 🧬

Ye chapter ka sabse important concept hai.

Isko properly samajh le, patterns automatically easy hone lagenge. 😎

Consider:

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

### Output

```text
i = 1, j = 1
i = 1, j = 2
i = 2, j = 1
i = 2, j = 2
i = 3, j = 1
i = 3, j = 2
```

### Execution ko visualize kar

```text
OUTER LOOP: i = 1
    |
    +---- INNER LOOP
    |       j = 1
    |       j = 2
    |
OUTER LOOP: i = 2
    |
    +---- INNER LOOP
    |       j = 1
    |       j = 2
    |
OUTER LOOP: i = 3
    |
    +---- INNER LOOP
            j = 1
            j = 2
```

Notice kar:

Jab `i = 1` hota hai, inner loop `j = 1` aur `j = 2` execute karta hai.

Uske baad hi outer loop `i = 2` par move karta hai.

**Outer loop ki ek iteration = Inner loop ki complete execution.**

### Dry Run Table

| Outer iteration | i | Inner iteration | j |
|---|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 1 | 1 | 2 | 2 |
| 2 | 2 | 1 | 1 |
| 2 | 2 | 2 | 2 |
| 3 | 3 | 1 | 1 |
| 3 | 3 | 2 | 2 |

Total inner-loop executions:

```text
3 × 2 = 6
```

### Engineering Formula

Agar:

- Outer loop `N` times execute ho.
- Inner loop har outer iteration mein `M` times execute ho.

Toh total inner-body executions:

```text
N × M
```

Agar dono N times execute hote hain:

```text
N × N = N²
```

Ye time complexity ke concept se directly connected hai. 🔥

---

# 4. Nested Loops Using while and do-while 🔄

Nested loops sirf `for` ke saath nahi hote.

Hum `while` aur `do-while` bhi nest kar sakte hain.

## A. Nested while

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    while (i <= 3)
    {
        int j = 1;

        while (j <= 2)
        {
            printf("%d %d\n", i, j);
            j++;
        }

        i++;
    }

    return 0;
}
```

Output:

```text
1 1
1 2
2 1
2 2
3 1
3 2
```

**Important:** Inner counter `j` ko outer loop ke andar initialize kiya gaya hai.

Agar `j` ko sirf ek baar initialize karte aur har outer iteration mein reset nahi karte, toh inner loop expected way mein execute nahi hota.

## B. Nested do-while

```c
#include <stdio.h>

int main(void)
{
    int i = 1;

    do
    {
        int j = 1;

        do
        {
            printf("%d %d\n", i, j);
            j++;
        }
        while (j <= 2);

        i++;
    }
    while (i <= 3);

    return 0;
}
```

Output:

```text
1 1
1 2
2 1
2 2
3 1
3 2
```

Dono loops exit-controlled hain, isliye har loop body minimum ek baar execute hoti hai.

---

# 5. Pattern Programming — The Real Game ⭐

Ab bhai, aate hain us topic par jiske naam se C programming beginners ko nightmares aate hain. 😂

**PATTERN PRINTING!**

Lekin tension mat le.

Pattern printing koi magic nahi hai.

Iska pura game hai:

1. Rows identify karna.
2. Har row mein required characters count karna.
3. Outer loop se rows control karna.
4. Inner loop se columns control karna.

Bas! 😎

## Pattern Thinking Framework

Kisi bhi pattern ko solve karne se pehle ye questions pooch:

- Total rows kitni hain?
- Har row mein kitne symbols hain?
- Har row mein spaces hain?
- Characters kis order mein print ho rahe hain?
- Next row mein kya change ho raha hai?

**Golden rule: Pattern ko rows aur columns mein break karo.**

---

# 6. Pattern 1 — Square Star Pattern ⭐

### Problem

Print this pattern:

```text
* * * *
* * * *
* * * *
* * * *
```

Observe kar:

- Total rows = 4
- Har row mein stars = 4

### Logic

Outer loop 4 rows execute karega.

Inner loop har row mein 4 stars print karega.

### C Program

```c
#include <stdio.h>

int main(void)
{
    for (int i = 1; i <= 4; i++)
    {
        for (int j = 1; j <= 4; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Output

```text
* * * *
* * * *
* * * *
* * * *
```

### Dry Run

| Row (i) | Inner loop values (j) | Stars printed |
|---|---|---:|
| 1 | 1, 2, 3, 4 | 4 |
| 2 | 1, 2, 3, 4 | 4 |
| 3 | 1, 2, 3, 4 | 4 |
| 4 | 1, 2, 3, 4 | 4 |

### Ab bata!

Agar outer loop 5 times aur inner loop 3 times execute ho, toh total stars kitne print honge?

<details>
<summary>🤫 Answer reveal</summary>

```text
5 × 3 = 15
```

Total 15 stars!

</details>

---

# 7. Pattern 2 — Right-Angled Triangle ⭐

Ab square ko triangle mein convert karte hain.

### Required Output

```text
*
* *
* * *
* * * *
* * * * *
```

Observe kar:

| Row | Stars |
|---|---:|
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 4 | 4 |
| 5 | 5 |

Ab pattern ka rule mil gaya:

**Har row mein stars ki count = row number.**

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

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

### Output

```text
*
* *
* * *
* * * *
* * * * *
```

### Logic Breakdown

Outer loop:

```c
for (int i = 1; i <= n; i++)
```

Rows control karta hai.

Inner loop:

```c
for (int j = 1; j <= i; j++)
```

Current row ke stars control karta hai.

Jab:

```text
i = 1 → 1 star
i = 2 → 2 stars
i = 3 → 3 stars
i = 4 → 4 stars
i = 5 → 5 stars
```

### Dry Run

| i | j values | Output |
|---:|---|---|
| 1 | 1 | `*` |
| 2 | 1, 2 | `* *` |
| 3 | 1, 2, 3 | `* * *` |
| 4 | 1, 2, 3, 4 | `* * * *` |
| 5 | 1, 2, 3, 4, 5 | `* * * * *` |

Total stars:

```text
1 + 2 + 3 + 4 + 5 = 15
```

General formula:

```text
Total stars = n(n + 1) / 2
```

Is pattern ka time complexity:

```text
O(n²)
```

---

# 8. Pattern 3 — Inverted Right-Angled Triangle 🔻

Ab triangle ko ulta kar dete hain.

### Required Output

```text
* * * * *
* * * *
* * *
* *
*
```

Observe:

| Row | Stars |
|---|---:|
| 1 | 5 |
| 2 | 4 |
| 3 | 3 |
| 4 | 2 |
| 5 | 1 |

Rule:

```text
Stars = n - i + 1
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= n - i + 1; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Output

```text
* * * * *
* * * *
* * *
* *
*
```

### Logic

For `n = 5`:

```text
i = 1 → 5 - 1 + 1 = 5
i = 2 → 5 - 2 + 1 = 4
i = 3 → 5 - 3 + 1 = 3
i = 4 → 5 - 4 + 1 = 2
i = 5 → 5 - 5 + 1 = 1
```

Ab pattern ki logic samajh aa rahi hai na? 😂

---

# 9. Pattern 4 — Increasing Number Triangle 🔢

Stars ki jagah numbers print karte hain.

### Required Output

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

Observe:

Har row mein counting 1 se start hoti hai aur row number tak jaati hai.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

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

### Output

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

Notice:

```c
printf("%d ", j);
```

Yahan `j` print ho raha hai, `i` nahi.

Isliye har row mein numbering 1 se restart hoti hai.

---

# 10. Pattern 5 — Repeated Row Number Pattern 🔢

### Required Output

```text
1
2 2
3 3 3
4 4 4 4
5 5 5 5 5
```

Is baar har row mein same number repeat ho raha hai.

### Logic

- Outer loop row number represent karega.
- Inner loop current row number ko repeat karega.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= i; j++)
        {
            printf("%d ", i);
        }

        printf("\n");
    }

    return 0;
}
```

### Output

```text
1
2 2
3 3 3
4 4 4 4
5 5 5 5 5
```

**Difference samajh:**

Previous pattern mein `j` print ho raha tha.

Is pattern mein `i` print ho raha hai.

Chhota sa change, output completely different! 😂

---

# 11. Pattern 6 — Right-Aligned Triangle 🔺

Ab spaces ka game shuru!

### Required Output

```text
        *
      * *
    * * *
  * * * *
* * * * *
```

Observe:

Har row mein:

- Pehle spaces.
- Uske baad stars.

For `n = 5`:

| Row | Spaces | Stars |
|---:|---:|---:|
| 1 | 4 | 1 |
| 2 | 3 | 2 |
| 3 | 2 | 3 |
| 4 | 1 | 4 |
| 5 | 0 | 5 |

### Logic

Spaces:

```text
n - i
```

Stars:

```text
i
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= n - i; j++)
        {
            printf("  ");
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

### Output

```text
        *
      * *
    * * *
  * * * *
* * * * *
```

### Important Insight

Is pattern mein ek outer loop ke andar two inner loops hain.

1. First inner loop spaces print karta hai.
2. Second inner loop stars print karta hai.

Ek row complete hone ke baad next row start hoti hai.

**Remember:** Pattern printing mein multiple inner loops use karna completely valid hai.

---

# 12. Pattern 7 — Pyramid Pattern 🔺

Ab banayenge proper pyramid!

### Required Output

```text
        *
      * * *
    * * * * *
  * * * * * * *
* * * * * * * * *
```

Observe:

| Row | Spaces | Stars |
|---:|---:|---:|
| 1 | 4 | 1 |
| 2 | 3 | 3 |
| 3 | 2 | 5 |
| 4 | 1 | 7 |
| 5 | 0 | 9 |

Formula:

```text
Spaces = n - i

Stars = 2 × i - 1
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= n - i; j++)
        {
            printf("  ");
        }

        for (int j = 1; j <= 2 * i - 1; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Output

```text
        *
      * * *
    * * * * *
  * * * * * * *
* * * * * * * * *
```

### Engineering Breakdown

For `n = 5`:

```text
Row 1:
Spaces = 5 - 1 = 4
Stars  = 2(1) - 1 = 1

Row 2:
Spaces = 5 - 2 = 3
Stars  = 2(2) - 1 = 3

Row 3:
Spaces = 5 - 3 = 2
Stars  = 2(3) - 1 = 5
```

Isi logic ko generalize karke kisi bhi positive N ka pyramid bana sakte hain.

---

# 13. Pattern 8 — Inverted Pyramid 🔻

### Required Output

```text
* * * * * * * * *
  * * * * * * *
    * * * * *
      * * *
        *
```

Formulas:

```text
Spaces = i - 1

Stars = 2 × (n - i) + 1
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j < i; j++)
        {
            printf("  ");
        }

        for (int j = 1; j <= 2 * (n - i) + 1; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Output

```text
* * * * * * * * *
  * * * * * * *
    * * * * *
      * * *
        *
```

---

# 14. Pattern 9 — Diamond Pattern 💎

Ab tak ka most attractive pattern!

### Required Output

```text
        *
      * * *
    * * * * *
  * * * * * * *
* * * * * * * * *
  * * * * * * *
    * * * * *
      * * *
        *
```

Diamond = Increasing pyramid + Decreasing pyramid.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n = 5;

    // Upper half
    for (int i = 1; i <= n; i++)
    {
        for (int j = 1; j <= n - i; j++)
        {
            printf("  ");
        }

        for (int j = 1; j <= 2 * i - 1; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    // Lower half
    for (int i = n - 1; i >= 1; i--)
    {
        for (int j = 1; j <= n - i; j++)
        {
            printf("  ");
        }

        for (int j = 1; j <= 2 * i - 1; j++)
        {
            printf("* ");
        }

        printf("\n");
    }

    return 0;
}
```

### Output

```text
        *
      * * *
    * * * * *
  * * * * * * *
* * * * * * * * *
  * * * * * * *
    * * * * *
      * * *
        *
```

### Important

Lower half mein:

```c
for (int i = n - 1; i >= 1; i--)
```

Hum `n - 1` se start karte hain.

Kyun?

Kyunki middle row already upper half mein print ho chuki hai.

Agar lower half bhi `n` se start karega, toh middle row duplicate ho jayegi.

---

# 15. Pattern Debugging Strategy 🧠

Pattern printing mein sabse common mistake hai bina logic samjhe random loops likhna.

Professional method follow kar:

### Step 1 — Output ko rows mein divide kar

Example:

```text
*
* *
* * *
* * * *
```

Rows = 4.

### Step 2 — Har row ka character count identify kar

```text
1, 2, 3, 4
```

### Step 3 — Formula derive kar

```text
Stars = i
```

### Step 4 — Outer loop identify kar

```c
for (int i = 1; i <= n; i++)
```

### Step 5 — Inner loop identify kar

```c
for (int j = 1; j <= i; j++)
```

### Step 6 — Dry run kar

Har row ke liye `i` aur `j` values trace kar.

### Step 7 — Test different values

`n = 1`, `n = 2`, `n = 5` test kar.

**Golden rule:** Pattern ko pehle solve kar, phir code likh. Ulta mat karna. 😂

---

# 16. Number Logic — Understanding Digits 🔢

Ab pattern se number logic par shift karte hain.

Number-based programming C mein bahut important hai.

Examples:

- Number reverse karna.
- Digits count karna.
- Sum of digits.
- Palindrome check.
- Armstrong check.
- Prime check.

In problems ko solve karne ke liye two operators bahut important hain:

```c
/
%
```

## Integer Division

Example:

```c
int x = 1234;

printf("%d", x / 10);
```

Output:

```text
123
```

Integer division fractional part discard kar deti hai.

## Modulus Operator

Example:

```c
int x = 1234;

printf("%d", x % 10);
```

Output:

```text
4
```

Modulus remainder provide karta hai.

### Golden Formula

Last digit:

```text
n % 10
```

Last digit remove:

```text
n / 10
```

Bhai, ye dono operations number logic ki jaan hain! ❤️

---

# 17. Program 1 — Count Digits in a Number 🔢

### Problem Statement

User se integer input lo aur usmein total digits count karo.

Example:

```text
Input: 12345
Output: 5
```

### Logic

Har iteration mein number ko 10 se divide karte jao.

```text
12345 → 1234 → 123 → 12 → 1 → 0
```

Total divisions = 5.

### C Program

```c
#include <stdio.h>

int main(void)
{
    long long n;
    int count = 0;

    printf("Enter a number: ");
    scanf("%lld", &n);

    if (n < 0)
    {
        n = -n;
    }

    if (n == 0)
    {
        count = 1;
    }
    else
    {
        while (n > 0)
        {
            count++;
            n /= 10;
        }
    }

    printf("Number of digits = %d\n", count);

    return 0;
}
```

### Output

```text
Enter a number: 12345
Number of digits = 5
```

### Important Edge Case

Zero mein bhi one digit hoti hai.

Isliye:

```c
if (n == 0)
{
    count = 1;
}
```

**Production note:** Negating the minimum representable signed `long long` is not safe because its positive counterpart may not be representable. This introductory program should therefore be extended with an explicit minimum-value check or a digit-processing method that handles negative values without directly negating them.

---

# 18. Program 2 — Sum of Digits ➕

### Problem Statement

Given an integer, calculate the sum of its digits.

Example:

```text
Input: 1234

1 + 2 + 3 + 4 = 10

Output: 10
```

### Logic

Har iteration:

1. Last digit extract karo.
2. Sum mein add karo.
3. Last digit remove karo.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    int sum = 0;

    printf("Enter a positive integer: ");
    scanf("%d", &n);

    if (n < 0)
    {
        printf("Negative input not supported.\n");
        return 1;
    }

    while (n > 0)
    {
        int digit = n % 10;

        sum += digit;

        n /= 10;
    }

    printf("Sum of digits = %d\n", sum);

    return 0;
}
```

### Output

```text
Enter a positive integer: 1234
Sum of digits = 10
```

### Dry Run

Initial:

```text
n = 1234
sum = 0
```

| Iteration | n | digit = n % 10 | sum | n = n / 10 |
|---|---:|---:|---:|---:|
| 1 | 1234 | 4 | 4 | 123 |
| 2 | 123 | 3 | 7 | 12 |
| 3 | 12 | 2 | 9 | 1 |
| 4 | 1 | 1 | 10 | 0 |

Final:

```text
Sum = 10
```

Zero ke liye bhi output 0 hi rahega.

---

# 19. Program 3 — Reverse a Number 🔄

### Problem Statement

Given an integer, reverse its digits.

Example:

```text
Input: 12345
Output: 54321
```

### Logic

Har iteration:

1. Last digit extract karo.
2. Reverse number mein append karo.
3. Original number se last digit remove karo.

Mathematical operation:

```text
reverse = reverse × 10 + digit
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    int reverse = 0;

    printf("Enter a positive integer: ");
    scanf("%d", &n);

    if (n < 0)
    {
        printf("Negative input not supported.\n");
        return 1;
    }

    while (n > 0)
    {
        int digit = n % 10;

        reverse = reverse * 10 + digit;

        n /= 10;
    }

    printf("Reversed number = %d\n", reverse);

    return 0;
}
```

### Dry Run

Input:

```text
1234
```

| Iteration | n | digit | reverse before | reverse after |
|---|---:|---:|---:|---:|
| 1 | 1234 | 4 | 0 | 4 |
| 2 | 123 | 3 | 4 | 43 |
| 3 | 12 | 2 | 43 | 432 |
| 4 | 1 | 1 | 432 | 4321 |

Output:

```text
Reversed number = 4321
```

### Important Edge Case

Input:

```text
1200
```

Numeric reverse:

```text
21
```

Why?

Leading zeroes are not preserved in an integer.

If the requirement is to preserve them, reverse a string instead.

---

# 20. Program 4 — Palindrome Number 🔁

### Definition

A palindrome number is a number that remains the same when its digits are reversed.

Examples:

```text
121 → Palindrome
1331 → Palindrome
123 → Not palindrome
```

### Logic

1. Original number save karo.
2. Number reverse karo.
3. Reversed number original se compare karo.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    int original;
    int reverse = 0;

    printf("Enter a non-negative integer: ");
    scanf("%d", &n);

    if (n < 0)
    {
        printf("Negative numbers are not supported.\n");
        return 1;
    }

    original = n;

    while (n > 0)
    {
        int digit = n % 10;

        reverse = reverse * 10 + digit;

        n /= 10;
    }

    if (original == reverse)
    {
        printf("Palindrome number\n");
    }
    else
    {
        printf("Not a palindrome number\n");
    }

    return 0;
}
```

### Output

```text
Enter a non-negative integer: 121
Palindrome number
```

Zero bhi palindrome hai, aur program usko correctly identify karta hai.

---

# 21. Program 5 — Prime Number Check 🔍

Ab aata hai extremely important programming question.

### Definition

A prime number is a natural number greater than 1 that has exactly two distinct positive divisors: 1 and itself.

Examples:

```text
2, 3, 5, 7, 11, 13, 17
```

Important:

- 1 is not prime.
- 0 is not prime.
- Negative integers are not prime.

### Basic Logic

Number `n` ke liye:

- 2 se `n - 1` tak divisors check karo.
- Agar koi divisor mil jaaye, number prime nahi hai.
- Otherwise prime hai.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    int isPrime = 1;

    printf("Enter a number: ");
    scanf("%d", &n);

    if (n <= 1)
    {
        isPrime = 0;
    }
    else
    {
        for (int i = 2; i < n; i++)
        {
            if (n % i == 0)
            {
                isPrime = 0;
                break;
            }
        }
    }

    if (isPrime)
    {
        printf("%d is prime.\n", n);
    }
    else
    {
        printf("%d is not prime.\n", n);
    }

    return 0;
}
```

### Dry Run: n = 7

| i | 7 % i | Divisible? |
|---:|---:|---|
| 2 | 1 | No |
| 3 | 1 | No |
| 4 | 3 | No |
| 5 | 2 | No |
| 6 | 1 | No |

No divisor found.

Therefore 7 is prime.

### Optimization

Bhai, ek observation:

Agar `n` composite hai, toh uska at least one divisor `√n` se chhota ya equal hota hai.

Isliye hum `i < n` ki jagah:

```c
i <= n / i
```

use kar sakte hain.

This avoids evaluating `i * i`, which could overflow for sufficiently large integer values.

### Optimized C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    int isPrime = 1;

    printf("Enter a number: ");
    scanf("%d", &n);

    if (n <= 1)
    {
        isPrime = 0;
    }
    else
    {
        for (int i = 2; i <= n / i; i++)
        {
            if (n % i == 0)
            {
                isPrime = 0;
                break;
            }
        }
    }

    if (isPrime)
    {
        printf("Prime\n");
    }
    else
    {
        printf("Not prime\n");
    }

    return 0;
}
```

Complexity:

| Version | Time complexity |
|---|---|
| Basic | O(N) |
| Optimized | O(√N) |

Ye optimization large numbers ke liye useful hai.

---

# 22. Program 6 — Armstrong Number 💪

### Definition

An Armstrong number is a non-negative integer equal to the sum of its digits, each raised to the power of the number of digits.

Example:

```text
153
```

Number of digits = 3.

Calculation:

```text
1³ + 5³ + 3³

= 1 + 125 + 27

= 153
```

Therefore, 153 is an Armstrong number.

Other examples:

```text
0, 1, 153, 370, 371, 407
```

### Logic

1. Original number save karo.
2. Number of digits calculate karo.
3. Har digit extract karo.
4. Har digit ko number of digits ki power tak calculate karo.
5. Sum calculate karo.
6. Sum aur original number compare karo.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    int original;
    int temp;
    int digits = 0;
    long long sum = 0;

    printf("Enter a non-negative integer: ");
    scanf("%d", &n);

    if (n < 0)
    {
        printf("Negative input not supported.\n");
        return 1;
    }

    original = n;
    temp = n;

    if (temp == 0)
    {
        digits = 1;
    }
    else
    {
        while (temp > 0)
        {
            digits++;
            temp /= 10;
        }
    }

    temp = n;

    while (temp > 0)
    {
        int digit = temp % 10;
        long long power = 1;

        for (int i = 1; i <= digits; i++)
        {
            power *= digit;
        }

        sum += power;

        temp /= 10;
    }

    if (sum == original)
    {
        printf("Armstrong number\n");
    }
    else
    {
        printf("Not an Armstrong number\n");
    }

    return 0;
}
```

### Dry Run: 153

Digits = 3.

| Digit | Calculation | Result |
|---:|---|---:|
| 3 | 3³ | 27 |
| 5 | 5³ | 125 |
| 1 | 1³ | 1 |

Total:

```text
27 + 125 + 1 = 153
```

Output:

```text
Armstrong number
```

**Engineering note:** The demonstration uses `long long`, which has a finite range. For unrestricted input sizes, overflow checking or a more robust numeric representation is necessary. Zero is correctly handled by the logic because its digit count is one and its digit sum is zero.

---

# 23. Program 7 — Fibonacci Series 🐇

### Definition

Fibonacci series mein har next term previous two terms ka sum hota hai.

Sequence:

```text
0, 1, 1, 2, 3, 5, 8, 13, 21, ...
```

Mathematical relation:

```text
F(n) = F(n-1) + F(n-2)
```

### Logic

Initial values:

```text
a = 0
b = 1
```

Next term:

```text
next = a + b
```

Then:

```text
a = b
b = next
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    int n;
    unsigned long long a = 0;
    unsigned long long b = 1;

    printf("Enter number of terms: ");
    scanf("%d", &n);

    if (n <= 0)
    {
        printf("Enter a positive number of terms.\n");
        return 1;
    }

    for (int i = 1; i <= n; i++)
    {
        printf("%llu ", a);

        unsigned long long next = a + b;

        a = b;
        b = next;
    }

    printf("\n");

    return 0;
}
```

### Output

```text
Enter number of terms: 8

0 1 1 2 3 5 8 13
```

### Dry Run

| Iteration | a | b | Printed |
|---|---:|---:|---:|
| 1 | 0 | 1 | 0 |
| 2 | 1 | 1 | 1 |
| 3 | 1 | 2 | 1 |
| 4 | 2 | 3 | 2 |
| 5 | 3 | 5 | 3 |
| 6 | 5 | 8 | 5 |
| 7 | 8 | 13 | 8 |
| 8 | 13 | 21 | 13 |

**Important:** `unsigned long long` eventually wraps modulo its range. The program is suitable for a limited number of terms, not an unlimited Fibonacci sequence.

---

# 24. Program 8 — GCD Using Iteration 🧮

### Definition

Greatest Common Divisor (GCD) is the greatest positive integer that divides two integers exactly.

Example:

```text
12 and 18

Divisors of 12:
1, 2, 3, 4, 6, 12

Divisors of 18:
1, 2, 3, 6, 9, 18

GCD = 6
```

### Euclidean Algorithm

A more efficient approach:

```text
GCD(a, b) = GCD(b, a % b)
```

Repeat until `b = 0`.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int a, b;

    printf("Enter two non-negative integers: ");
    scanf("%d %d", &a, &b);

    if (a < 0 || b < 0 || (a == 0 && b == 0))
    {
        printf("Invalid input.\n");
        return 1;
    }

    while (b != 0)
    {
        int remainder = a % b;

        a = b;
        b = remainder;
    }

    printf("GCD = %d\n", a);

    return 0;
}
```

### Output

```text
Enter two non-negative integers: 12 18

GCD = 6
```

Complexity:

```text
O(log(min(a, b)))
```

This is a classic example of using iteration to implement an efficient mathematical algorithm.

---

# 25. Time Complexity of Nested Loops ⚙️

Ab thoda GATE aur interview level thinking.

Nested loops ka complexity understand karna important hai.

## Case 1 — Two independent loops

```c
for (int i = 0; i < n; i++)
{
    printf("*");
}

for (int j = 0; j < n; j++)
{
    printf("#");
}
```

First loop = N iterations.

Second loop = N iterations.

Total:

```text
N + N = 2N
```

Time complexity:

```text
O(N)
```

## Case 2 — Nested loops

```c
for (int i = 0; i < n; i++)
{
    for (int j = 0; j < n; j++)
    {
        printf("*");
    }
}
```

Total:

```text
N × N = N²
```

Time complexity:

```text
O(N²)
```

## Case 3 — Triangular nested loop

```c
for (int i = 0; i < n; i++)
{
    for (int j = 0; j <= i; j++)
    {
        printf("*");
    }
}
```

Total executions:

```text
1 + 2 + 3 + ... + N
```

Formula:

```text
N(N + 1) / 2
```

Time complexity:

```text
O(N²)
```

## Case 4 — Logarithmic inner loop

```c
for (int i = 0; i < n; i++)
{
    for (int j = 1; j < n; j *= 2)
    {
        printf("*");
    }
}
```

Outer loop:

```text
O(N)
```

Inner loop:

```text
O(log N)
```

Combined:

```text
O(N log N)
```

### Complexity Summary

| Structure | Time complexity |
|---|---|
| Single loop | O(N) |
| Two sequential loops | O(N) |
| Two nested N loops | O(N²) |
| Triangular nested loop | O(N²) |
| Three nested N loops | O(N³) |
| Outer N, inner log N | O(N log N) |

**Remember:** Nested loops ka matlab automatically O(N²) nahi hota. Actual iteration counts calculate karne padte hain.

---

# 26. Common Errors and Debugging 🐛

Professional engineer banne ke liye bugs ko identify karna seekh.

## Error 1 — Inner loop counter not reset

Incorrect:

```c
int j = 1;

for (int i = 1; i <= 3; i++)
{
    while (j <= 3)
    {
        printf("*");
        j++;
    }

    printf("\n");
}
```

Output:

```text
***
```

Expected 3 rows the, lekin inner loop sirf first outer iteration mein execute hua.

Reason: `j` ko reset nahi kiya gaya.

Correct:

```c
for (int i = 1; i <= 3; i++)
{
    int j = 1;

    while (j <= 3)
    {
        printf("*");
        j++;
    }

    printf("\n");
}
```

## Error 2 — Incorrect condition

```c
for (int j = 1; j >= i; j++)
```

Agar `i` positive hai aur `j` starts at 1, toh condition frequently initially false hogi.

Pattern ke expected character count ke according comparison operator choose kar.

## Error 3 — Missing newline

```c
for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= 3; j++)
    {
        printf("* ");
    }
}
```

Output:

```text
* * * * * * * * *
```

Har row ke baad newline missing hai.

Correct:

```c
printf("\n");
```

Outer loop ke inner loop complete hone ke baad.

## Error 4 — Wrong variable printed

```c
for (int i = 1; i <= 5; i++)
{
    for (int j = 1; j <= i; j++)
    {
        printf("%d ", i);
    }

    printf("\n");
}
```

Ye repeated-row-number pattern print karega, increasing-number pattern nahi.

Requirement ke according `i` ya `j` choose kar.

## Error 5 — Integer overflow

Number reversal, factorial, Fibonacci aur Armstrong calculations mein result data type ki range exceed kar sakta hai.

Signed integer overflow in C is undefined behaviour.

Always check the supported input range and choose suitable types.

## Error 6 — Input conversion failure

`scanf` ka return value ignore karna unsafe ho sakta hai.

Example:

```c
int n;

if (scanf("%d", &n) != 1)
{
    printf("Invalid input.\n");
    return 1;
}
```

Ye basic validation hai.

Production programs mein invalid input ko properly consume aur recover bhi karna chahiye.

---

# 27. Industrial Applications 🏭

Nested loops aur number processing sirf academic exercises nahi hain.

## A. Matrix Processing

2D matrix ke har element ko process karne ke liye nested loops use hote hain.

```c
for (int i = 0; i < rows; i++)
{
    for (int j = 0; j < columns; j++)
    {
        process(matrix[i][j]);
    }
}
```

Use cases:

- Image processing.
- Scientific computing.
- Matrix operations.
- Simulation systems.

Arrays aur matrices ka detailed treatment Chapter 14 mein hoga.

## B. Game Development 🎮

Game boards mein rows aur columns process karne ke liye nested loops useful hain.

Example:

```c
for (int row = 0; row < 8; row++)
{
    for (int col = 0; col < 8; col++)
    {
        update_board_cell(row, col);
    }
}
```

Chessboard jaise grid-based systems mein rows aur columns naturally represent hote hain.

## C. Graphics and Image Processing 🖼️

An image is commonly represented as a grid of pixels.

Nested loops can process pixel coordinates.

Actual graphics systems may use optimized libraries, SIMD operations or GPU processing for performance.

## D. Data Processing 🗄️

Records ke groups aur unke fields process karne ke liye nested iteration use ho sakti hai.

## E. Embedded Systems 🔌

Multi-sensor systems mein different devices aur unke measurements process karne ke liye nested iteration useful ho sakti hai.

---

# 28. AKTU Examination Preparation 🎓

## Important Definitions

**Q1. Define nested loop.**

A nested loop is a loop contained inside another loop.

**Q2. What is a pattern program?**

A pattern program generates a structured arrangement of characters, symbols or numbers using programming statements.

**Q3. What is a prime number?**

A natural number greater than 1 having exactly two distinct positive divisors.

**Q4. What is a palindrome number?**

A number that remains unchanged when its digits are reversed.

**Q5. What is an Armstrong number?**

A non-negative integer equal to the sum of its digits raised to the power of the total number of digits.

## Important AKTU-Style Questions

These are practice questions, not claimed official previous-year questions.

### 2 Marks

1. Define nested loops.
2. What is a prime number?
3. Define palindrome number.
4. What is an Armstrong number?
5. What is the purpose of modulus operator?
6. State the relationship between outer and inner loops.

### 5 Marks

1. Explain nested loops with a suitable example.
2. Write a C program to print a right-angled triangle.
3. Write a C program to reverse a number.
4. Write a program to check palindrome number.
5. Explain prime number checking using loops.

### 10 Marks

1. Explain nested loops with flowcharts and examples.
2. Write a C program to print a pyramid pattern.
3. Write a program to check whether a number is Armstrong or not.
4. Write a C program to generate Fibonacci series.
5. Explain the working of nested loops and analyse their time complexity.

## Exam Answer Strategy

Agar question aaye:

**"Write a C program to print a pyramid pattern."**

Answer mein:

1. Problem statement.
2. Pattern output.
3. Logic and formulas.
4. Algorithm.
5. C program.
6. Dry run.
7. Explanation.

Ye structure answer ko complete aur understandable banata hai.

---

# 29. GATE CSE Practice 🧠

## Question 1 — Loop execution count

```c
for (int i = 0; i < 4; i++)
{
    for (int j = 0; j < 3; j++)
    {
        printf("*");
    }
}
```

How many times is `printf` executed?

<details>
<summary>💡 Reveal Answer</summary>

Outer loop = 4 iterations.

Inner loop = 3 iterations per outer iteration.

Total:

```text
4 × 3 = 12
```

Answer: 12.

</details>

## Question 2 — Complexity

```c
for (int i = 1; i <= n; i++)
{
    for (int j = 1; j <= i; j++)
    {
        printf("*");
    }
}
```

<details>
<summary>💡 Reveal Answer</summary>

Total iterations:

```text
1 + 2 + 3 + ... + n
```

```text
n(n + 1) / 2
```

Time complexity:

```text
O(n²)
```

</details>

## Question 3 — Output Prediction

```c
int count = 0;

for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= 2; j++)
    {
        count++;
    }
}

printf("%d", count);
```

<details>
<summary>💡 Reveal Answer</summary>

```text
6
```

Three outer iterations and two inner iterations.

</details>

## Question 4 — Number Logic

Input:

```text
n = 1234
```

What is the final value of `sum`?

```c
int sum = 0;

while (n > 0)
{
    sum += n % 10;
    n /= 10;
}
```

<details>
<summary>💡 Reveal Answer</summary>

```text
4 + 3 + 2 + 1 = 10
```

Answer: 10.

</details>

---

# 30. Internship Simulation — Grid-Based Seat Occupancy System 💼

Ab ek actual mini engineering assignment.

## Project Name

**College Classroom Seat Occupancy Simulator**

### Problem Statement

College administration ko classroom-wise seat occupancy ka simplified report chahiye.

Program classrooms aur seats per classroom ke basis par seat status process karega.

### Requirements

1. Total classrooms input lo.
2. Har classroom mein seats ki count input lo.
3. Har seat ka status input lo:
   - 1 = Occupied
   - 0 = Empty
4. Nested loops use karo.
5. Har classroom ka occupied-seat count calculate karo.
6. Total occupied aur empty seats calculate karo.
7. Overall occupancy percentage calculate karo.

### Example

Input:

```text
Classrooms: 2
Seats per classroom: 3

Classroom 1:
1 0 1

Classroom 2:
1 1 0
```

Expected output:

```text
Classroom 1:
Occupied = 2
Empty = 1

Classroom 2:
Occupied = 2
Empty = 1

Total occupied = 4
Total empty = 2

Occupancy = 66.67%
```

### Engineering Constraints

- Classroom count must be positive.
- Seats per classroom must be positive.
- Seat status must be either 0 or 1.
- Invalid values must be rejected.
- No division by zero.
- Nested loops are mandatory.

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Correct nested-loop design | 20 |
| Correct seat processing | 20 |
| Per-classroom statistics | 15 |
| Overall calculations | 15 |
| Input validation | 15 |
| Test cases | 10 |
| Documentation | 5 |
| Total | 100 |

### Deliverables

1. `main.c`
2. Sample output.
3. Algorithm.
4. Dry-run table.
5. Test cases.
6. README.

**Bonus:** Extend the project to support different seat counts in different classrooms.

---

# 31. Ultimate Practice Problem Bank 🏋️

Ab practice ka time!

## Level 1 — Beginner 🟢

1. Print a 5 × 5 square star pattern.
2. Print a right-angled triangle.
3. Print an inverted triangle.
4. Print increasing number triangle.
5. Print repeated row-number triangle.
6. Count digits in a number.
7. Calculate sum of digits.
8. Reverse a number.
9. Check palindrome number.
10. Print multiplication tables from 1 to 5.

## Level 2 — Intermediate 🟡

1. Print right-aligned triangle.
2. Print pyramid pattern.
3. Print inverted pyramid.
4. Print diamond pattern.
5. Check prime number.
6. Print all prime numbers in a range.
7. Check Armstrong number.
8. Generate Fibonacci series.
9. Calculate GCD using Euclidean algorithm.
10. Calculate LCM using GCD.

## Level 3 — Advanced 🔴

1. Generate Floyd's triangle.
2. Generate Pascal's triangle.
3. Print a hollow square pattern.
4. Print a hollow pyramid.
5. Find all Armstrong numbers in a range.
6. Find all palindrome numbers in a range.
7. Build a prime-number range analyzer.
8. Create a menu-driven number utility.
9. Build a classroom occupancy simulator.
10. Analyse nested-loop complexity for different loop conditions.

---

# 32. Chapter Assessment 🧪

Ab dekhte hain kitna concept samajh aaya! 😂

## Part A — Conceptual Questions

**Q1.** What is a nested loop?

**Q2.** If an outer loop executes 5 times and an inner loop executes 4 times for every outer iteration, how many times does the inner body execute?

**Q3.** What is the purpose of `n % 10`?

**Q4.** How can we remove the last digit of an integer?

**Q5.** Why do we check prime divisors only up to the square root of a number?

## Part B — Predict the Output

**Q6.**

```c
for (int i = 1; i <= 3; i++)
{
    for (int j = 1; j <= i; j++)
    {
        printf("*");
    }

    printf("\n");
}
```

**Q7.**

```c
int n = 123;
int sum = 0;

while (n > 0)
{
    sum += n % 10;
    n /= 10;
}

printf("%d", sum);
```

**Q8.**

```c
int n = 1234;
int reverse = 0;

while (n > 0)
{
    reverse = reverse * 10 + n % 10;
    n /= 10;
}

printf("%d", reverse);
```

## Part C — Programming Challenges

**Q9.** Write a C program to print a pyramid pattern.

**Q10.** Write a program to check whether a number is palindrome.

**Q11.** Write a program to check whether a number is Armstrong.

**Q12.** Write a program to print all prime numbers between 1 and N.

**Q13.** Write a program to generate Fibonacci series up to N terms.

**Q14.** Write a program to calculate GCD using the Euclidean algorithm.

---

# 33. Hidden Answer Key 🔐

<details>
<summary>🎯 Reveal conceptual answers</summary>

1. A loop inside another loop.
2. 5 × 4 = 20 executions.
3. Extracts the last digit of a positive integer.
4. Integer division by 10.
5. Every composite integer has at least one factor not greater than its square root.

</details>

<details>
<summary>🎯 Reveal output answers</summary>

**Q6:**

```text
*
**
***
```

**Q7:**

```text
6
```

**Q8:**

```text
4321
```

</details>

---

# 34. Mastery Checklist ✅

- [ ] Explain nested loops.
- [ ] Understand outer and inner loop execution.
- [ ] Create trace tables for nested loops.
- [ ] Calculate nested-loop execution counts.
- [ ] Print square and triangle patterns.
- [ ] Print inverted and right-aligned patterns.
- [ ] Print pyramid and diamond patterns.
- [ ] Extract digits using modulus.
- [ ] Remove digits using integer division.
- [ ] Calculate sum of digits.
- [ ] Reverse a number.
- [ ] Check palindrome numbers.
- [ ] Check prime numbers.
- [ ] Check Armstrong numbers.
- [ ] Generate Fibonacci series.
- [ ] Implement Euclidean GCD.
- [ ] Analyse nested-loop time complexity.
- [ ] Complete the Classroom Occupancy Simulator.

---

# 35. What's Next? 🚀

## Chapter 11 — Functions: Declaration, Definition, Calling & Parameters

Bhai, ab tak humne `main()` ke andar kaafi saara code likha.

Lekin imagine kar ki ek program mein:

- Calculator logic.
- Student processing.
- Attendance calculation.
- File processing.
- Data validation.

Sab kuch ek hi function mein likh diya.

Code huge, confusing aur difficult to maintain ho jayega! 💀

Next chapter mein seekhenge:

- Functions kya hote hain?
- Function declaration.
- Function definition.
- Function calling.
- Parameters and arguments.
- Return values.
- Actual vs formal parameters.
- Call by value.
- Modular programming.
- Function-based project design.

Yahin se code ko professionally organize karna shuru karenge. 😎

---

# Final Words — Senior Engineer Ki Advice ❤️

Bhai, pattern printing ko kabhi ratna mat.

Agar tujhe pattern diya jaaye aur tu uski row-wise logic derive kar sakta hai, toh tu genuinely nested loops samajh raha hai.

Number logic mein bhi same philosophy apply hoti hai:

- Understand the digits.
- Identify the repeated operation.
- Derive the termination condition.
- Write the loop.
- Dry run every iteration.
- Test edge cases.

**Learn → Derive → Code → Trace → Debug → Optimize.** 🔥

Remember:

> Programming ka asli talent complicated code likhna nahi, complicated problem ko simple logic mein todna hai.

Ab practice kar, mere future software engineer! 💻🚀
