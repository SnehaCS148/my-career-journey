# 🚀 MODULE 03 — C PROGRAMMING FOUNDATIONS

# CHAPTER 06 — OPERATORS, EXPRESSIONS & OPERATOR PRECEDENCE

> 🎯 **Engineering Mission:** Understand how C performs computations, evaluates expressions, compares values, manipulates bits and determines the order of operations.

---

# 🧭 0. WELCOME TO THE ENGINEERING FLOOR!

Oye developer! 😂

Imagine kar ki hum ek calculator application develop kar rahe hain.

User enter karta hai:

```text
Enter first number: 20
Enter second number: 10
Select operation: +
```

Application calculate karti hai:

```text
Result = 30
```

Ab sawal hai: computer ko kaise pata chala ki `20` aur `10` ko add karna hai?

Kis symbol ne operation specify kiya?

Answer: **Operator!** 😎

## 🎯 Learning Outcomes

Chapter complete hone ke baad tu:

- Operators aur operands identify kar sakega.
- Arithmetic operators implement kar sakega.
- Relational aur logical expressions evaluate kar sakega.
- Assignment aur compound assignment operators use kar sakega.
- Increment aur decrement operators understand kar sakega.
- Bitwise operations perform kar sakega.
- Conditional operator use kar sakega.
- Operator precedence aur associativity apply kar sakega.
- Short-circuit evaluation understand kar sakega.
- Expressions ka dry run kar sakega.
- Common expression-related bugs debug kar sakega.
- Ek functional calculator application build kar sakega.

---

# PART 01 — OPERATORS AND EXPRESSIONS

## 1. What is an Operator?

**An operator is a symbol or token that specifies an operation to be performed on one or more operands.**

Example:

```c
int result = 10 + 20;
```

Yahan:

- `10` = Operand
- `20` = Operand
- `+` = Operator

```text
        10       20
         \       /
          \     /
            +
            |
            v
           30
```

Simple hai na? 😂

### What is an Operand?

Operand woh value ya expression hota hai jis par operator operate karta hai.

Example:

```c
a * b
```

- `a` = Operand
- `b` = Operand
- `*` = Operator

### What is an Expression?

**An expression is a combination of operands and operators that specifies a computation or produces a value, or designates an object or function in certain contexts.**

Example:

```c
a + b * c
```

Ye ek expression hai.

### Expression Breakdown

```c
int a = 10;
int b = 20;
int c = 5;

int result = a + b * c;
```

Mathematically:

```text
10 + 20 × 5
```

Result:

```text
110
```

Kyunki multiplication ki precedence addition se higher hai.

Aur isi concept ko hum aaj detail mein samjhenge! 🔥

---

# PART 02 — CLASSIFICATION OF OPERATORS

## 2. Types of Operators in C

C operators ko different categories mein classify kiya ja sakta hai.

```text
                  C OPERATORS
                       |
       ┌───────────────┼────────────────┐
       |               |                |
   Arithmetic      Relational        Logical
       |               |                |
       └───────────────┼────────────────┘
                       |
              ┌────────┴────────┐
              |                 |
          Assignment         Bitwise
              |                 |
              └────────┬────────┘
                       |
              ┌────────┴────────┐
              |                 |
         Increment/         Conditional
         Decrement            Operator
```

Other important operators include:

- `sizeof`
- Comma operator
- Address and indirection operators.
- Member access operators.
- Array subscript operator.
- Function call operator.
- Type cast operator.

Hum relevant operators ko is chapter mein cover karenge. Kuch operators ka deeper application pointers, arrays aur functions wale chapters mein aayega.

---

# PART 03 — ARITHMETIC OPERATORS

## 3. Arithmetic Operators

Arithmetic operators mathematical calculations perform karte hain.

| Operator | Name | Operation |
|---|---|---|
| `+` | Addition | Addition |
| `-` | Subtraction | Subtraction |
| `*` | Multiplication | Multiplication |
| `/` | Division | Division |
| `%` | Modulus | Remainder |

### 3.1 Addition (+)

```c
int a = 10;
int b = 20;

int result = a + b;
```

Output:

```text
30
```

### 3.2 Subtraction (-)

```c
int a = 20;
int b = 10;

int result = a - b;
```

Output:

```text
10
```

### 3.3 Multiplication (*)

```c
int a = 5;
int b = 4;

int result = a * b;
```

Output:

```text
20
```

### 3.4 Division (/)

```c
int a = 20;
int b = 5;

int result = a / b;
```

Output:

```text
4
```

Lekin ruk bhai! Yahan ek important twist hai. 😂

#### Integer Division

```c
int a = 10;
int b = 3;

printf("%d", a / b);
```

Output:

```text
3
```

Fractional part discard ho jaata hai.

#### Floating-Point Division

```c
float a = 10.0f;
float b = 3.0f;

printf("%.2f", a / b);
```

Output:

```text
3.33
```

### 3.5 Modulus (%)

Modulus operator division ka remainder return karta hai.

```c
int a = 10;
int b = 3;

int result = a % b;
```

Output:

```text
1
```

Because:

```text
10 = 3 × 3 + 1
```

Therefore:

```text
10 % 3 = 1
```

### Modulus Applications

- Even/odd checking.
- Digit extraction.
- Cyclic indexing.
- Time conversion.
- Periodic scheduling.

### Example: Even or Odd

```c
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

```text
Enter a number: 15
```

Output:

```text
Odd number
```

### 🧠 Engineering Challenge

Agar:

```c
int a = 17;
int b = 5;
```

Toh bata:

- `a / b`?
- `a % b`?

<details>
<summary>👀 Answer Reveal — Pehle khud try karna! 😂</summary>

```text
a / b = 3
a % b = 2
```

Because:

```text
17 = 5 × 3 + 2
```

</details>

### ⚠️ Important Arithmetic Rules

1. Integer division truncates the fractional part toward zero.
2. Division by zero is undefined behaviour.
3. Signed integer overflow is undefined behaviour.
4. Unsigned integer arithmetic wraps modulo one more than the maximum value.
5. `%` requires integer operands.
6. If the quotient is not representable, integer division can also have undefined behaviour.

For example:

```c
int result = 10 / 0;
```

This is not a valid runtime operation. Do not execute it.

---

# PART 04 — RELATIONAL OPERATORS

## 4. What are Relational Operators?

Relational operators two values ke beech relationship compare karte hain.

Example:

```c
10 > 5
```

Result:

```text
True
```

C mein relational aur equality expressions ka result type `int` hota hai:

- `1` = True
- `0` = False

### Relational Operator Table

| Operator | Meaning | Example |
|---|---|---|
| `<` | Less than | `a < b` |
| `>` | Greater than | `a > b` |
| `<=` | Less than or equal | `a <= b` |
| `>=` | Greater than or equal | `a >= b` |
| `==` | Equal to | `a == b` |
| `!=` | Not equal to | `a != b` |

### Example

```c
#include <stdio.h>

int main(void)
{
    int a = 10;
    int b = 20;

    printf("%d\n", a < b);
    printf("%d\n", a > b);
    printf("%d\n", a == b);
    printf("%d\n", a != b);

    return 0;
}
```

Output:

```text
1
0
0
1
```

### Dry Run

| Expression | Evaluation | Result |
|---|---|---:|
| `10 < 20` | True | 1 |
| `10 > 20` | False | 0 |
| `10 == 20` | False | 0 |
| `10 != 20` | True | 1 |

---

## 5. Difference Between = and ==

BHAIIII! Ye mistake mat karna! 😂💀

Dono symbols similar dikhte hain, lekin meaning different hai.

### Assignment Operator

```c
int a = 10;
```

`=` value assign karta hai.

### Equality Operator

```c
a == 10
```

`==` comparison perform karta hai.

### Comparison Table

| `=` | `==` |
|---|---|
| Assignment | Equality comparison |
| Value assign karta hai | Values compare karta hai |
| Assignment expression ka result assigned value hota hai | Comparison ka result 0 ya 1 hota hai |

### Common Bug

Incorrect:

```c
if (a = 10)
{
    printf("Matched");
}
```

Yahan `a` ko 10 assign kiya ja raha hai.

Condition nonzero hone ki wajah se true evaluate hogi.

Correct:

```c
if (a == 10)
{
    printf("Matched");
}
```

**Professional Rule:** Comparisons mein `==` aur assignments mein `=` ka distinction carefully maintain kar.

---

# PART 05 — LOGICAL OPERATORS

## 6. What are Logical Operators?

Logical operators multiple conditions combine ya invert karte hain.

C mein three logical operators hain:

| Operator | Name | Meaning |
|---|---|---|
| `&&` | Logical AND | Both conditions true |
| `||` | Logical OR | At least one condition true |
| `!` | Logical NOT | Reverses truth value |

### 6.1 Logical AND (&&)

AND tab true hota hai jab dono operands nonzero hon.

| A | B | A && B |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

Example:

```c
int age = 20;
int has_id = 1;

printf("%d", age >= 18 && has_id == 1);
```

Output:

```text
1
```

Dono conditions true hain.

### 6.2 Logical OR (||)

OR tab true hota hai jab at least one operand nonzero ho.

| A | B | A \|\| B |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

Example:

```c
int is_admin = 0;
int is_owner = 1;

printf("%d", is_admin || is_owner);
```

Output:

```text
1
```

### 6.3 Logical NOT (!)

NOT truth value reverse karta hai.

| A | !A |
|---:|---:|
| 0 | 1 |
| 1 | 0 |

Example:

```c
int is_logged_in = 0;

printf("%d", !is_logged_in);
```

Output:

```text
1
```

### Real-World Example: Login Access

```c
#include <stdio.h>

int main(void)
{
    int username_valid = 1;
    int password_valid = 1;
    int account_blocked = 0;

    if (username_valid &&
        password_valid &&
        !account_blocked)
    {
        printf("Access Granted\n");
    }
    else
    {
        printf("Access Denied\n");
    }

    return 0;
}
```

Output:

```text
Access Granted
```

### 🫵 Your Turn!

Agar:

```c
int a = 5;
int b = 0;
```

Evaluate kar:

```c
a > 0 && b > 0
a > 0 || b > 0
!(a == 5)
```

<details>
<summary>👀 Reveal Answers</summary>

```text
a > 0 && b > 0  = 0
a > 0 || b > 0  = 1
!(a == 5)       = 0
```

</details>

---

# PART 06 — SHORT-CIRCUIT EVALUATION

## 7. What is Short-Circuit Evaluation?

Ab ek interesting engineering feature! 🔥

Logical AND aur OR operators mein C short-circuit evaluation perform karta hai.

Matlab agar first operand se final result determine ho gaya, toh second operand evaluate nahi hota.

### AND (&&)

```c
0 && expression
```

First operand false hai.

Final result false hi hoga.

Isliye second operand evaluate nahi hota.

### OR (||)

```c
1 || expression
```

First operand true hai.

Final result true hi hoga.

Isliye second operand evaluate nahi hota.

### Visual Diagram

```text
              LOGICAL AND
                  |
           Evaluate First
                  |
          ┌───────┴───────┐
          |               |
        False            True
          |               |
          v               v
       Result 0       Evaluate Second
                          |
                          v
                      Final Result
```

### Example 1

```c
#include <stdio.h>

int main(void)
{
    int a = 0;
    int b = 5;

    int result = a && ++b;

    printf("Result: %d\n", result);
    printf("b: %d\n", b);

    return 0;
}
```

Output:

```text
Result: 0
b: 5
```

Why?

`a` is zero, so the right operand is not evaluated.

Therefore `++b` never executes.

### Example 2

```c
#include <stdio.h>

int main(void)
{
    int a = 1;
    int b = 5;

    int result = a || ++b;

    printf("Result: %d\n", result);
    printf("b: %d\n", b);

    return 0;
}
```

Output:

```text
Result: 1
b: 5
```

Again, second operand is skipped.

### Real-World Application: Safe Division Check

```c
if (divisor != 0 && numerator / divisor > 2)
{
    printf("Condition satisfied\n");
}
```

Agar `divisor == 0`, toh division wala expression evaluate hi nahi hoga.

This is a practical and important use of short-circuit evaluation.

---

# PART 07 — ASSIGNMENT OPERATORS

## 8. Assignment Operator (=)

Assignment operator object ko value assign karta hai.

```c
int a;

a = 10;
```

### Compound Assignment Operators

C multiple shorthand assignment operators provide karta hai.

| Operator | Equivalent Form |
|---|---|
| `+=` | `a = a + b` |
| `-=` | `a = a - b` |
| `*=` | `a = a * b` |
| `/=` | `a = a / b` |
| `%=` | `a = a % b` |
| `&=` | `a = a & b` |
| `|=` | `a = a | b` |
| `^=` | `a = a ^ b` |
| `<<=` | `a = a << b` |
| `>>=` | `a = a >> b` |

### Example

```c
int a = 10;

a += 5;

printf("%d", a);
```

Output:

```text
15
```

### More Examples

```c
int x = 20;

x -= 5;  // 15
x *= 2;  // 30
x /= 3;  // 10
x %= 4;  // 2
```

Final value:

```text
2
```

### Important Technical Difference

Compound assignment generally evaluates its left operand only once.

For example:

```c
a += b;
```

Conceptually resembles:

```c
a = a + b;
```

But the two forms are not universally interchangeable in every expression context because compound assignment has its own conversion and evaluation rules.

---

# PART 08 — INCREMENT AND DECREMENT OPERATORS

## 9. Increment Operator (++)

Increment operator operand ki value one se increase karta hai.

```c
int a = 10;

a++;
```

Now:

```text
a = 11
```

Equivalent basic idea:

```c
a = a + 1;
```

## 10. Decrement Operator (--)

Decrement operator value one se decrease karta hai.

```c
int a = 10;

a--;
```

Now:

```text
a = 9
```

### Prefix and Postfix

Yahan se confusion start hota hai! 😂

Increment/decrement operators ke two forms hote hain:

1. Prefix: `++a`, `--a`
2. Postfix: `a++`, `a--`

### Prefix Increment

```c
int a = 10;
int b = ++a;
```

Execution:

1. `a` becomes 11.
2. Updated value is used.
3. `b` becomes 11.

Final:

```text
a = 11
b = 11
```

### Postfix Increment

```c
int a = 10;
int b = a++;
```

Execution:

1. Old value of `a` is used.
2. `b` receives 10.
3. `a` becomes 11.

Final:

```text
a = 11
b = 10
```

### Comparison

| Expression | Final a | Result assigned to b |
|---|---:|---:|
| `b = ++a` | 11 | 11 |
| `b = a++` | 11 | 10 |

### Dry Run 1

```c
int x = 5;

int y = ++x;

printf("%d %d", x, y);
```

Output:

```text
6 6
```

### Dry Run 2

```c
int x = 5;

int y = x++;

printf("%d %d", x, y);
```

Output:

```text
6 5
```

### ⚠️ Professional Warning

Avoid writing complicated expressions that modify the same variable multiple times without sequencing.

Dangerous example:

```c
int i = 5;

int result = i++ + ++i;
```

This expression has undefined behaviour in C because the modifications of `i` are not properly sequenced relative to one another.

Write clear statements instead:

```c
int i = 5;

int first = i;
i++;

i++;

int result = first + i;
```

Readable code > clever-looking code! 😂

---

# PART 09 — BITWISE OPERATORS

## 11. What are Bitwise Operators?

Bitwise operators integer operands ki individual bits par operations perform karte hain.

Ye logical operators se different hain.

### Operators

| Operator | Name |
|---|---|
| `&` | Bitwise AND |
| `|` | Bitwise OR |
| `^` | Bitwise XOR |
| `~` | Bitwise NOT |
| `<<` | Left Shift |
| `>>` | Right Shift |

### Important Difference

Logical AND:

```c
a && b
```

Bitwise AND:

```c
a & b
```

Dono different operations hain.

---

## 12. Binary Number Representation

Example:

```text
Decimal 5 = Binary 0101
Decimal 3 = Binary 0011
```

Visual:

```text
      0 1 0 1
      0 0 1 1
      -------
```

Ab bitwise operators samajhte hain.

## 13. Bitwise AND (&)

AND truth table:

| A | B | A & B |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

Example:

```text
  0101
& 0011
------
  0001
```

Result:

```text
1
```

C Program:

```c
#include <stdio.h>

int main(void)
{
    int a = 5;
    int b = 3;

    printf("%d\n", a & b);

    return 0;
}
```

Output:

```text
1
```

## 14. Bitwise OR (|)

OR truth table:

| A | B | A \| B |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

Example:

```text
  0101
| 0011
------
  0111
```

Result:

```text
7
```

## 15. Bitwise XOR (^)

XOR means Exclusive OR.

Result 1 hota hai jab bits different hon.

| A | B | A ^ B |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

Example:

```text
  0101
^ 0011
------
  0110
```

Result:

```text
6
```

## 16. Bitwise NOT (~)

NOT operator har bit invert karta hai.

```c
int a = 5;

printf("%d", ~a);
```

Common modern two's-complement implementation par output:

```text
-6
```

Why?

Conceptually:

```text
~x = -x - 1
```

Ye familiar mathematical result common signed integer implementations mein apply hota hai; exact representation rules ko C standard ke context mein samajhna chahiye.

## 17. Left Shift (<<)

Left shift bits ko left direction mein move karta hai.

Example:

```c
int a = 5;

printf("%d", a << 1);
```

Binary illustration:

```text
00000101
    |
    | Shift left by 1
    v
00001010
```

Result:

```text
10
```

## 18. Right Shift (>>)

Right shift bits ko right direction mein move karta hai.

```c
int a = 8;

printf("%d", a >> 1);
```

Binary illustration:

```text
00001000
    |
    | Shift right by 1
    v
00000100
```

Result:

```text
4
```

### Important Shift Rules

- Shift count negative nahi hona chahiye.
- Shift count promoted left operand ke width se less hona chahiye.
- Unsigned integer shifting is generally easier to reason about.
- Signed negative values ka right shift implementation-defined hai.
- Signed left shift has additional restrictions and can cause undefined behaviour.

Production code mein bitwise operations carefully implement kar.

---

## 19. Bitwise Operators vs Logical Operators

| Logical | Bitwise |
|---|---|
| `&&` | `&` |
| `||` | `|` |
| `!` | `~` is bitwise complement |
| Conditions evaluate karta hai | Individual bits manipulate karta hai |
| Result `0` or `1` | Integer bit pattern result |

Example:

```c
int a = 5;
int b = 3;

printf("%d\n", a && b);
printf("%d\n", a & b);
```

Output:

```text
1
1
```

Is example mein result same aaya, lekin operation different hai!

---

## 20. Real-World Bitwise Applications

Bitwise operations ka use hota hai:

- Embedded systems.
- Hardware registers.
- Device drivers.
- Network protocols.
- File formats.
- Permission flags.
- Compact status fields.

### Example: Check a Bit

```c
#include <stdio.h>

int main(void)
{
    unsigned int flags = 5;

    if (flags & 1u)
    {
        printf("Bit 0 is set\n");
    }

    return 0;
}
```

Output:

```text
Bit 0 is set
```

### Example: Set a Bit

```c
flags |= (1u << 2);
```

Bit 2 set ho jaata hai.

### Example: Clear a Bit

```c
flags &= ~(1u << 2);
```

Bit 2 clear ho jaata hai.

### Example: Toggle a Bit

```c
flags ^= (1u << 2);
```

Bit 2 reverse ho jaata hai.

**Engineering Note:** Real hardware register programming mein volatile access, register width, hardware documentation aur concurrency requirements bhi matter karte hain. Sirf bitwise operator jaan lena sufficient nahi.

---

# PART 10 — CONDITIONAL OPERATOR

## 21. Conditional Operator (?:)

Conditional operator C ka ternary operator hai.

Ternary ka matlab: operator three operands use karta hai.

Syntax:

```c
condition ? expression1 : expression2;
```

Condition true:

```text
expression1
```

Condition false:

```text
expression2
```

### Example

```c
int age = 20;

int result = (age >= 18) ? 1 : 0;
```

Result:

```text
1
```

### Equivalent if-else

```c
int result;

if (age >= 18)
{
    result = 1;
}
else
{
    result = 0;
}
```

### Code Example

```c
#include <stdio.h>

int main(void)
{
    int a = 10;
    int b = 20;

    int maximum = (a > b) ? a : b;

    printf("Maximum = %d\n", maximum);

    return 0;
}
```

Output:

```text
Maximum = 20
```

### Real-World Application

```c
float discount = (total >= 5000) ? 10.0f : 0.0f;
```

Agar total 5000 ya usse greater hai, discount 10% hoga.

Otherwise zero.

### ⚠️ Important

Nested ternary expressions code readability reduce kar sakti hain.

Professional code mein complex conditions ke liye `if-else` often better hota hai.

---

# PART 11 — sizeof AND COMMA OPERATORS

## 22. sizeof Operator

`sizeof` object ya type ka size bytes mein return karta hai.

Example:

```c
#include <stdio.h>

int main(void)
{
    int number = 10;

    printf("%zu\n", sizeof(number));
    printf("%zu\n", sizeof(int));

    return 0;
}
```

Output platform-dependent hoga.

Remember:

```c
sizeof(int)
sizeof(float)
sizeof(double)
```

`sizeof` result ka type `size_t` hota hai.

### Application

```c
int numbers[10];

size_t total_size = sizeof numbers;
size_t element_size = sizeof numbers[0];

size_t count = total_size / element_size;
```

Ye array element count calculate karne ka common technique hai jab `numbers` actual array object ho, pointer nahi.

Array aur pointer distinction Chapter 14 aur 16 mein deeply cover karenge.

---

## 23. Comma Operator

Comma operator expressions ko left-to-right sequence karta hai aur rightmost expression ka value produce karta hai.

Example:

```c
int a;

int result = (a = 5, a + 10);
```

Execution:

1. `a = 5`.
2. `a + 10`.
3. Result = 15.

Output:

```text
15
```

### Important

Comma operator aur comma separator same concept nahi hain.

Example:

```c
int a = 10, b = 20;
```

Yahan comma declarator separator hai.

Lekin:

```c
int result = (a = 10, a + 5);
```

Yahan comma operator use hua hai.

---

# PART 12 — OPERATOR PRECEDENCE

## 24. What is Operator Precedence?

Bhai, ab chapter ka sabse famous topic! 😂🔥

Operator precedence determine karti hai ki expression mein different operators ko grouping ke liye kaunsi priority milegi.

Example:

```c
int result = 10 + 5 * 2;
```

Kya result 30 hoga?

Ya 20?

Answer:

```text
20
```

Because multiplication has higher precedence than addition.

Expression grouping:

```text
10 + (5 * 2)

10 + 10

20
```

### Why Is Precedence Important?

Without precedence rules, compiler ko expressions ki grouping determine karne ka consistent rule nahi milega.

### Common Precedence Table

Higher precedence groups appear first.

| Priority | Operators | Description | Associativity |
|---:|---|---|---|
| 1 | `()`, `[]`, `.`, `->`, postfix `++`, postfix `--` | Postfix | Left to right |
| 2 | Prefix `++`, prefix `--`, `!`, `~`, unary `+`, unary `-`, `*`, `&`, `sizeof`, cast | Unary | Right to left |
| 3 | `*`, `/`, `%` | Multiplicative | Left to right |
| 4 | `+`, `-` | Additive | Left to right |
| 5 | `<<`, `>>` | Shift | Left to right |
| 6 | `<`, `<=`, `>`, `>=` | Relational | Left to right |
| 7 | `==`, `!=` | Equality | Left to right |
| 8 | `&` | Bitwise AND | Left to right |
| 9 | `^` | Bitwise XOR | Left to right |
| 10 | `\|` | Bitwise OR | Left to right |
| 11 | `&&` | Logical AND | Left to right |
| 12 | `\|\|` | Logical OR | Left to right |
| 13 | `?:` | Conditional | Right to left |
| 14 | `=`, `+=`, `-=`, `*=`, `/=`, `%=` and other assignments | Assignment | Right to left |
| 15 | `,` | Comma operator | Left to right |

**Important:** Table grouping batati hai, actual operand evaluation order nahi. Associativity bhi sequencing guarantee nahi karti.

Ye distinction bahut important hai.

---

## 25. Precedence Examples

### Example 1

```c
int result = 10 + 5 * 2;
```

Step 1:

```text
5 * 2 = 10
```

Step 2:

```text
10 + 10 = 20
```

Answer:

```text
20
```

### Example 2

```c
int result = 20 / 5 + 3;
```

Step 1:

```text
20 / 5 = 4
```

Step 2:

```text
4 + 3 = 7
```

Answer:

```text
7
```

### Example 3

```c
int result = 10 - 4 * 2 + 6;
```

Step 1:

```text
4 * 2 = 8
```

Step 2:

```text
10 - 8 + 6
```

Step 3:

```text
2 + 6 = 8
```

Answer:

```text
8
```

### Example 4 — Parentheses

```c
int result = (10 + 5) * 2;
```

Parentheses highest grouping priority provide karti hain.

```text
15 * 2 = 30
```

Answer:

```text
30
```

### Golden Rule

Complex expressions mein unnecessary cleverness mat dikha.

Use parentheses to make intended grouping obvious.

---

# PART 13 — OPERATOR ASSOCIATIVITY

## 26. What is Associativity?

Jab same precedence wale operators ek expression mein appear hote hain, associativity determine karti hai ki expression kaise group hoga.

### Left-to-Right Associativity

Example:

```c
int result = 20 / 5 * 2;
```

Grouping:

```text
(20 / 5) * 2
```

Calculation:

```text
4 * 2 = 8
```

Answer:

```text
8
```

### Right-to-Left Associativity

Assignment operators right-to-left associate karte hain.

```c
int a, b, c;

a = b = c = 10;
```

Grouping:

```text
a = (b = (c = 10))
```

Final values:

```text
a = 10
b = 10
c = 10
```

### Precedence vs Associativity

| Precedence | Associativity |
|---|---|
| Different precedence groups ki priority | Same precedence operators ki grouping |
| Higher precedence operators bind more tightly | Left/right grouping decide karti hai |

### ⚠️ Critical Engineering Distinction

Associativity does not necessarily specify the order in which operands are evaluated.

For example:

```c
int a = 5;

int result = a++ + a;
```

Is expression mein `a` modification aur read properly sequenced nahi hain.

It has undefined behaviour.

Left-to-right associativity does not make it safe.

---

# PART 14 — EXPRESSION EVALUATION

## 27. Step-by-Step Expression Evaluation

Let's solve:

```c
int result = 10 + 20 / 5 * 2;
```

### Step 1 — Identify Operators

- `+`
- `/`
- `*`

### Step 2 — Apply Precedence

Division and multiplication have higher precedence than addition.

### Step 3 — Apply Associativity

Division and multiplication are left-associative.

```text
10 + ((20 / 5) * 2)
```

### Step 4 — Calculate

```text
20 / 5 = 4
4 * 2 = 8
10 + 8 = 18
```

Final result:

```text
18
```

### Dry Run Table

| Step | Expression | Result |
|---|---|---:|
| 1 | `20 / 5` | 4 |
| 2 | `4 * 2` | 8 |
| 3 | `10 + 8` | 18 |

---

# PART 15 — OPERATOR PRECEDENCE TRAPS

## 28. Trap 1 — Relational and Equality Operators

```c
int result = 5 > 3 == 1;
```

Precedence:

Relational operators have higher precedence than equality operators.

Grouping:

```text
(5 > 3) == 1
```

Evaluation:

```text
1 == 1
```

Result:

```text
1
```

## 29. Trap 2 — Logical AND and OR

```c
int result = 1 || 0 && 0;
```

`&&` has higher precedence than `||`.

Grouping:

```text
1 || (0 && 0)
```

Result:

```text
1
```

## 30. Trap 3 — Assignment and Arithmetic

```c
int a = 5;
int b = 10;

a += b * 2;
```

Multiplication first:

```text
a += 20
```

Final:

```text
a = 25
```

## 31. Trap 4 — Bitwise and Logical Operators

```c
int result = 5 & 3 == 1;
```

Equality has higher precedence than bitwise AND.

Grouping:

```text
5 & (3 == 1)
```

Evaluation:

```text
5 & 0
```

Result:

```text
0
```

Agar intention bitwise result compare karna tha, parentheses use kar:

```c
(5 & 3) == 1
```

Result:

```text
1
```

### Professional Lesson

Bitwise expressions mein explicit parentheses readability aur correctness dono improve karte hain.

---

# PART 16 — REAL-WORLD APPLICATIONS

## 32. Application 1 — Banking Interest Calculator

```c
#include <stdio.h>

int main(void)
{
    double principal;
    double rate;
    double time;
    double interest;

    printf("Enter principal: ");

    if (scanf("%lf", &principal) != 1)
    {
        printf("Invalid principal!\n");
        return 1;
    }

    printf("Enter annual rate: ");

    if (scanf("%lf", &rate) != 1)
    {
        printf("Invalid rate!\n");
        return 1;
    }

    printf("Enter time in years: ");

    if (scanf("%lf", &time) != 1)
    {
        printf("Invalid time!\n");
        return 1;
    }

    if (principal < 0 || rate < 0 || time < 0)
    {
        printf("Values cannot be negative.\n");
        return 1;
    }

    interest = (principal * rate * time) / 100.0;

    printf("Simple Interest: %.2f\n", interest);

    return 0;
}
```

Formula:

```text
SI = (P × R × T) / 100
```

Operators used:

- `*`
- `/`
- `+`
- `<`
- `||`

## 33. Application 2 — Access Permission Flags

```c
#include <stdio.h>

int main(void)
{
    unsigned int permissions = 0;

    const unsigned int READ = 1u << 0;
    const unsigned int WRITE = 1u << 1;
    const unsigned int EXECUTE = 1u << 2;

    permissions |= READ;
    permissions |= WRITE;

    if (permissions & READ)
    {
        printf("Read allowed\n");
    }

    if (permissions & WRITE)
    {
        printf("Write allowed\n");
    }

    if (permissions & EXECUTE)
    {
        printf("Execute allowed\n");
    }

    return 0;
}
```

Output:

```text
Read allowed
Write allowed
```

Ye flags-based permission system ka educational example hai.

Real operating systems ke permission models considerably more complex ho sakte hain.

---

# PART 17 — COMPLETE ENGINEERING PROJECT

## 34. Project: Command-Line Calculator Engine

Ab team assignment! 😂🔥

Hum ek calculator develop karenge jo basic arithmetic operations perform kare.

### Requirements

Program must:

1. Two numbers accept kare.
2. Operator accept kare.
3. Addition perform kare.
4. Subtraction perform kare.
5. Multiplication perform kare.
6. Division perform kare.
7. Division by zero reject kare.
8. Invalid operator reject kare.
9. Result formatted display kare.

### Complete Code

```c
#include <stdio.h>

int main(void)
{
    double num1;
    double num2;
    double result;
    char operator;

    printf("==============================\n");
    printf("       C CALCULATOR\n");
    printf("==============================\n");

    printf("Enter first number: ");

    if (scanf("%lf", &num1) != 1)
    {
        printf("Invalid first number!\n");
        return 1;
    }

    printf("Enter operator (+, -, *, /): ");

    if (scanf(" %c", &operator) != 1)
    {
        printf("Invalid operator input!\n");
        return 1;
    }

    printf("Enter second number: ");

    if (scanf("%lf", &num2) != 1)
    {
        printf("Invalid second number!\n");
        return 1;
    }

    switch (operator)
    {
        case '+':
            result = num1 + num2;
            break;

        case '-':
            result = num1 - num2;
            break;

        case '*':
            result = num1 * num2;
            break;

        case '/':
            if (num2 == 0.0)
            {
                printf("Error: Division by zero!\n");
                return 1;
            }

            result = num1 / num2;
            break;

        default:
            printf("Invalid operator!\n");
            return 1;
    }

    printf("\nResult: %.4f\n", result);

    return 0;
}
```

### Sample Interaction

```text
==============================
       C CALCULATOR
==============================
Enter first number: 20
Enter operator (+, -, *, /): *
Enter second number: 5

Result: 100.0000
```

### Engineering Review

| Feature | Concept |
|---|---|
| Number calculations | Arithmetic operators |
| Input validation | Relational operators |
| Multiple conditions | Logical operators |
| Operator selection | Character comparison |
| Division protection | Conditional logic |
| Result formatting | `printf()` |

### Important Limitation

Floating-point equality checks can be sensitive to representation. Here the denominator is checked against zero because the user directly enters it; more complex numerical applications may require carefully designed tolerance policies.

---

# PART 18 — AKTU EXAM PREPARATION

## 35. Important Short Questions

1. Define operators and operands.
2. What is an expression?
3. List arithmetic operators in C.
4. What is the difference between `/` and `%`?
5. Define relational operators.
6. Define logical operators.
7. What is the difference between `=` and `==`?
8. What is short-circuit evaluation?
9. Explain compound assignment operators.
10. Differentiate prefix and postfix increment.
11. What are bitwise operators?
12. What is the conditional operator?
13. Define operator precedence.
14. Define associativity.
15. What is the `sizeof` operator?

## 36. Important Long Questions

### Q1. Explain different types of operators in C with examples.

Expected answer structure:

1. Definition.
2. Arithmetic operators.
3. Relational operators.
4. Logical operators.
5. Assignment operators.
6. Increment/decrement.
7. Bitwise operators.
8. Conditional operator.
9. Examples.

### Q2. Explain operator precedence and associativity in C.

Expected answer structure:

1. Definition of precedence.
2. Definition of associativity.
3. Precedence table.
4. Left-to-right examples.
5. Right-to-left examples.
6. Expression evaluation.

### Q3. Differentiate logical and bitwise operators.

Expected answer structure:

1. Definition.
2. Operator symbols.
3. Truth tables.
4. Binary examples.
5. Difference table.
6. Applications.

### Q4. Explain prefix and postfix increment operators.

Expected answer structure:

1. Increment operator definition.
2. Prefix operation.
3. Postfix operation.
4. Dry run.
5. Difference table.
6. Example.

---

# PART 19 — GATE CSE PRACTICE

## 37. Output-Based Questions

### Question 1

```c
#include <stdio.h>

int main(void)
{
    int a = 10;

    printf("%d", a++);

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

Output:

```text
10
```

After the expression, `a` becomes 11.

</details>

### Question 2

```c
#include <stdio.h>

int main(void)
{
    int a = 10;

    printf("%d", ++a);

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

Output:

```text
11
```

</details>

### Question 3

```c
#include <stdio.h>

int main(void)
{
    int result = 10 + 2 * 5;

    printf("%d", result);

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
20
```

Multiplication has higher precedence.

</details>

### Question 4

```c
#include <stdio.h>

int main(void)
{
    int result = 10 > 5 && 5 > 2;

    printf("%d", result);

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
1
```

Both relational conditions are true.

</details>

### Question 5

```c
#include <stdio.h>

int main(void)
{
    int a = 5;
    int result = a << 1;

    printf("%d", result);

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
10
```

For this positive value, left shift by one produces 10.

</details>

### Question 6

```c
#include <stdio.h>

int main(void)
{
    int a = 0;
    int result = a && 10 / a;

    printf("%d", result);

    return 0;
}
```

<details>
<summary>👀 Reveal Answer</summary>

```text
0
```

Short-circuit evaluation means `10 / a` is not evaluated.

</details>

---

# PART 20 — INTERVIEW AND VIVA PREPARATION

## 38. Frequently Asked Questions

**Q1. What is the difference between an operator and an operand?**

An operator specifies an operation; an operand is the value or expression on which it operates.

**Q2. What is the difference between logical AND and bitwise AND?**

Logical AND combines truth values and produces 0 or 1. Bitwise AND operates on individual bits of integer operands.

**Q3. What is short-circuit evaluation?**

The second operand of `&&` or `||` is not evaluated when the first operand already determines the result.

**Q4. What is operator precedence?**

It determines how operators of different precedence levels are grouped in an expression.

**Q5. What is associativity?**

It determines grouping when operators of the same precedence occur together.

**Q6. Does left-to-right associativity guarantee left-to-right evaluation?**

No. Associativity determines grouping, not general operand evaluation order.

**Q7. What is the difference between `++a` and `a++`?**

Prefix increment modifies the object before producing its value. Postfix increment produces the old value before the modification takes effect.

**Q8. What is the modulus operator?**

It produces the remainder of integer division.

**Q9. What is the conditional operator?**

The `?:` operator selects one of two expressions based on a condition.

**Q10. Why are parentheses important?**

They make intended expression grouping explicit and improve readability.

---

# PART 21 — PROFESSIONAL INTERNSHIP SIMULATION

## 39. Assignment: Smart Utility Calculator

Congratulations, developer! 😂🔥

Teri team ko ek command-line utility calculator implement karna hai.

### Functional Requirements

Program should support:

1. Addition.
2. Subtraction.
3. Multiplication.
4. Division.
5. Remainder for integer operands.
6. Even/odd checking.
7. Maximum of two values.
8. Bitwise AND and OR.
9. Exit option.

### Non-Functional Requirements

- Meaningful variable names.
- Input validation.
- Division-by-zero handling.
- Correct operator selection.
- Proper output formatting.
- No undefined behaviour.
- Compiler warnings addressed.

### Acceptance Tests

| Test | Input | Expected |
|---|---|---|
| TC01 | `10 + 5` | 15 |
| TC02 | `10 - 5` | 5 |
| TC03 | `10 * 5` | 50 |
| TC04 | `10 / 2` | 5 |
| TC05 | `10 / 0` | Error |
| TC06 | `10 % 3` | 1 |
| TC07 | `8` even/odd | Even |
| TC08 | `5` and `10` maximum | 10 |

### Deliverables

1. `calculator.c`
2. README.
3. Sample input/output.
4. Test cases.
5. Explanation of operator usage.
6. Compiler warning report.

### Evaluation Rubric

| Category | Marks |
|---|---:|
| Functional correctness | 25 |
| Operator implementation | 20 |
| Input validation | 15 |
| Expression correctness | 15 |
| Testing | 10 |
| Readability | 10 |
| Documentation | 5 |
| **Total** | **100** |

---

# PART 22 — CHAPTER MASTERY CHECKLIST

## 40. Self-Assessment

- [ ] Operators and operands.
- [ ] Expressions.
- [ ] Arithmetic operators.
- [ ] Integer division.
- [ ] Modulus.
- [ ] Relational operators.
- [ ] Assignment operators.
- [ ] Equality vs assignment.
- [ ] Logical operators.
- [ ] Truth tables.
- [ ] Short-circuit evaluation.
- [ ] Prefix increment/decrement.
- [ ] Postfix increment/decrement.
- [ ] Compound assignment.
- [ ] Bitwise AND.
- [ ] Bitwise OR.
- [ ] Bitwise XOR.
- [ ] Bitwise NOT.
- [ ] Left and right shift.
- [ ] Conditional operator.
- [ ] `sizeof`.
- [ ] Comma operator.
- [ ] Operator precedence.
- [ ] Operator associativity.
- [ ] Expression evaluation.
- [ ] Undefined behaviour in expressions.

---

# 🎉 CHAPTER 06 COMPLETE!

AREYYYYY BHAIIII! 😂🔥

Aaj tune C ke operators ka complete foundation build kiya.

Ab tu samajhta hai:

- Computer mathematical operations kaise perform karta hai.
- Conditions evaluate kaise hoti hain.
- Logical expressions kaise combine hote hain.
- Bitwise operations kaise work karte hain.
- Prefix aur postfix mein kya difference hai.
- Operator precedence expression ko kaise group karti hai.
- Associativity aur evaluation order different kyun hain.
- Short-circuit evaluation bugs se kaise protect kar sakti hai.

## 🧠 GOLDEN ENGINEERING PRINCIPLE

> Never write an expression merely because the compiler accepts it. Write it so that another engineer can understand exactly what it means.

Readable code, predictable behaviour aur correct logic — yehi professional programming ki foundation hai! 🚀

---

# ⏭️ NEXT CHAPTER — CHAPTER 07

# Decision Making: if, else, nested if, switch

Agla chapter mein hum C programs ko decision lena sikhaenge! 🤖🔥

Topics:

1. Decision-making concepts.
2. `if` statement.
3. `if-else`.
4. Nested `if`.
5. `else-if` ladder.
6. `switch` statement.
7. Nested decision structures.
8. Conditional logic design.
9. Common decision-making bugs.
10. Menu-driven applications.
11. Real-world decision systems.

**Engineering Mission:** Build a Student Result Management System with grading, eligibility checking and menu-driven operations.
