<div align="center">

# 🐍 CHAPTER 05
# OPERATORS AND EXPRESSIONS ⚙️

### ➕ Make Python Calculate, Compare, Evaluate and Think! 🧠

![Python](https://img.shields.io/badge/Python-Programming-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Module](https://img.shields.io/badge/MODULE-04-9b7ede?style=for-the-badge)
![Chapter](https://img.shields.io/badge/CHAPTER-05-83b9a5?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-Beginner-2563eb?style=for-the-badge)

**Welcome back, Future Engineer!** 💜

*We have data. We have variables. Now let's make Python do something meaningful with them!* 🚀

</div>

---

# 👋 01. WELCOME TO THE OPERATORS' WORLD!

OYYYY! 😂🐍

Ek chhota sa scenario imagine karo.

Tum ek e-commerce company mein Python developer ho. 🏢

Manager tumhe ek task deta hai:

> "Calculate the final amount of a customer's shopping cart. Apply a discount if the customer qualifies. Also check whether the payment amount is sufficient."

Tumhare paas data available hai:

```python
product_price = 500
quantity = 3
discount = 10
payment = 1500
```

Ab kya karoge?

- Price ko quantity se multiply karoge. ✖️
- Discount calculate karoge. ➖
- Payment aur final amount compare karoge. ⚖️
- Conditions ke basis par decisions loge. 🧠

Lekin Python ko ye operations perform karne ke liye special symbols aur keywords chahiye.

Meet:

# ⚙️ OPERATORS!

Operators are symbols or keywords that perform operations on values and variables.

Example:

```python
a = 10
b = 20

result = a + b

print(result)
```

Output:

```text
30
```

Yahan:

- `a` aur `b` → Operands.
- `+` → Operator.
- `a + b` → Expression.
- `30` → Result.

### 💡 THE BIG IDEA

**Operators tell Python what operation to perform. Expressions combine values, names and operators to produce results.**

Aaj hum Python ke important operator categories explore karenge. 🔥

---

# 🎯 02. WHAT WILL YOU LEARN?

Chapter complete karne ke baad tum:

- ➕ Arithmetic operators use kar paoge.
- ⚖️ Comparison operators understand kar paoge.
- 📝 Assignment operators use kar paoge.
- 🔐 Logical operators ke through conditions combine kar paoge.
- 💻 Bitwise operators understand kar paoge.
- 🔍 Membership operators use kar paoge.
- 🧩 Identity operators distinguish kar paoge.
- 🧠 Operator precedence and associativity explain kar paoge.
- ⚙️ Complex expressions evaluate kar paoge.
- 🏗️ Real-world calculations and validation programs build kar paoge.

### 🏆 Our Engineering Mission

Hum Python expressions ko correctly construct, evaluate aur debug karna seekhenge.

**A good programmer knows which operator to use. A good engineer also understands why the expression produces a particular result.** 💜

---

# 🧠 PART 01 — UNDERSTANDING OPERATORS AND EXPRESSIONS

## ⚙️ 1.1 What Is an Operator?

An operator is a symbol or keyword that specifies an operation to be performed on one or more operands.

Example:

```python
a = 10
b = 5

result = a + b
```

Here:

| Component | Meaning |
|---|---|
| `a` | First operand |
| `+` | Addition operator |
| `b` | Second operand |
| `a + b` | Expression |
| `result` | Name receiving the result |

### Common Operators

| Operator | Meaning |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `==` | Equality comparison |
| `>` | Greater-than comparison |
| `and` | Logical AND |
| `or` | Logical OR |
| `in` | Membership test |
| `is` | Identity comparison |

---

## 🧩 1.2 What Is an Expression?

An expression is a combination of values, variables, operators and function calls that Python evaluates to produce a result.

Example:

```python
10 + 20
```

Result:

```text
30
```

Another example:

```python
price = 100
quantity = 5

total = price * quantity
```

Here:

```python
price * quantity
```

is an expression.

Its evaluated result is `500`.

### 🎨 Visualisation

```mermaid
flowchart TD
    A["🧩 Expression: price * quantity"]
    A --> B["price = 100"]
    A --> C["* Operator"]
    A --> D["quantity = 5"]

    B --> E["⚙️ Evaluation"]
    C --> E
    D --> E

    E --> F["📤 Result = 500"]
```

### 💡 Remember

Operators perform operations.

Expressions combine operands and operators.

Expressions are evaluated according to Python's rules of precedence and associativity.

---

# ➕ PART 02 — ARITHMETIC OPERATORS

Chalo pehle basic calculations se shuru karte hain! 😂

Arithmetic operators numerical calculations perform karte hain.

Python provides these important arithmetic operators:

| Operator | Name | Operation |
|---|---|---|
| `+` | Addition | Adds values |
| `-` | Subtraction | Subtracts values |
| `*` | Multiplication | Multiplies values |
| `/` | Division | Performs true division |
| `//` | Floor Division | Performs floor division |
| `%` | Modulus | Returns remainder |
| `**` | Exponentiation | Calculates power |

Let's understand them one by one.

---

## ➕ 2.1 Addition Operator (+)

Addition operator two numeric values add karta hai.

Example:

```python
a = 10
b = 20

result = a + b

print(result)
```

Output:

```text
30
```

### Another Example

```python
price = 500
delivery_charge = 50

total = price + delivery_charge

print(total)
```

Output:

```text
550
```

### ⚠️ Interesting Behaviour: String Concatenation

Python mein `+` strings ko concatenate bhi karta hai.

```python
first_name = "Aman"
last_name = "Singh"

full_name = first_name + " " + last_name

print(full_name)
```

Output:

```text
Aman Singh
```

### 🏢 Industry Application

Addition operator useful hai:

- Shopping cart totals 🛒
- Financial calculations 💰
- Inventory counts 📦
- Score calculations 🎮
- Data aggregation 📊

---

## ➖ 2.2 Subtraction Operator (-)

Subtraction operator ek numeric value ko doosri value se subtract karta hai.

Example:

```python
a = 50
b = 20

result = a - b

print(result)
```

Output:

```text
30
```

### Practical Example

```python
account_balance = 5000
withdrawal = 1200

remaining_balance = account_balance - withdrawal

print(remaining_balance)
```

Output:

```text
3800
```

### Unary Minus

Minus operator kisi number ka sign reverse bhi kar sakta hai.

```python
number = 10

print(-number)
```

Output:

```text
-10
```

---

## ✖️ 2.3 Multiplication Operator (*)

Multiplication operator two numeric values multiply karta hai.

Example:

```python
a = 10
b = 5

result = a * b

print(result)
```

Output:

```text
50
```

### Practical Example

```python
product_price = 500
quantity = 3

total = product_price * quantity

print(total)
```

Output:

```text
1500
```

### 🔥 String Repetition

Python mein `*` string repetition bhi support karta hai.

```python
message = "Hello! "

print(message * 3)
```

Output:

```text
Hello! Hello! Hello!
```

### 🏢 Industry Application

- Total product price.
- Area and volume calculations.
- Financial projections.
- Scientific computing.
- Data scaling.

---

## ➗ 2.4 Division Operator (/)

Division operator numerator ko denominator se divide karta hai.

Example:

```python
a = 10
b = 2

result = a / b

print(result)
```

Output:

```text
5.0
```

Notice something?

Result `5.0` hai, `5` nahi.

Python ka `/` operator true division perform karta hai.

Even when both operands are integers, division commonly produces a float.

### Another Example

```python
print(7 / 2)
```

Output:

```text
3.5
```

### ⚠️ Division by Zero

```python
result = 10 / 0
```

Raises:

```text
ZeroDivisionError
```

Reason?

Division by zero is undefined in ordinary arithmetic.

### 🏢 Industry Application

- Average calculation.
- Unit conversion.
- Percentage calculations.
- Scientific computations.
- Rate calculations.

---

## 🔢 2.5 Floor Division (//)

Floor division operator division ka floor result return karta hai.

Example:

```python
print(10 // 3)
```

Output:

```text
3
```

Because:

\[
10 / 3 = 3.333...
\]

Floor operation gives:

\[
\lfloor 3.333... \rfloor = 3
\]

### Important Negative Number Example

```python
print(-10 // 3)
```

Output:

```text
-4
```

BROOO! 😂

Tum expect kar rahe the `-3`, but Python ne `-4` diya.

Reason?

Floor division result ko negative infinity ki direction mein floor karta hai.

\[
-10/3 = -3.333...
\]

Floor:

\[
\lfloor -3.333... \rfloor = -4
\]

### Floor Division vs Integer Conversion

Compare:

```python
print(-10 // 3)
print(int(-10 / 3))
```

Output:

```text
-4
-3
```

Why?

- `//` floors the result.
- `int()` truncates the fractional part toward zero.

**Exam Tip:** Floor division and truncation are not always the same.

---

## `%` 2.6 Modulus Operator

Modulus operator division ka remainder return karta hai.

Example:

```python
print(10 % 3)
```

Output:

```text
1
```

Because:

\[
10 = 3 \times 3 + 1
\]

### Even or Odd Number

```python
number = 15

if number % 2 == 0:
    print("Even")
else:
    print("Odd")
```

Output:

```text
Odd
```

### Practical Applications

- Even/odd checking.
- Cyclic indexing.
- Time calculations.
- Periodic scheduling.
- Divisibility tests.

### Negative Values

Python modulus follows the sign of the divisor.

```python
print(-10 % 3)
print(10 % -3)
```

Output:

```text
2
-2
```

For integer operands, Python maintains the relationship:

\[
a = (a // b) \times b + (a \% b)
\]

when the divisor is non-zero.

---

## 🔥 2.7 Exponentiation Operator (**)

Exponentiation operator power calculate karta hai.

Example:

```python
print(2 ** 3)
```

Output:

```text
8
```

Because:

\[
2^3 = 2 \times 2 \times 2 = 8
\]

### Another Example

```python
print(5 ** 2)
print(10 ** 3)
print(4 ** 0)
```

Output:

```text
25
1000
1
```

### Practical Application

- Compound growth calculations.
- Mathematical modelling.
- Scientific simulations.
- Distance formulas.
- Exponential algorithms.

---

## 🧪 2.8 Arithmetic Operators — Complete Practical Program

```python
a = 20
b = 6

print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)
print("Floor Division:", a // b)
print("Modulus:", a % b)
print("Exponentiation:", a ** b)
```

Output:

```text
Addition: 26
Subtraction: 14
Multiplication: 120
Division: 3.3333333333333335
Floor Division: 3
Modulus: 2
Exponentiation: 64000000
```

### 🧠 Quick Revision

| Operator | Example | Result |
|---|---|---:|
| `+` | `10 + 5` | 15 |
| `-` | `10 - 5` | 5 |
| `*` | `10 * 5` | 50 |
| `/` | `10 / 5` | 2.0 |
| `//` | `10 // 3` | 3 |
| `%` | `10 % 3` | 1 |
| `**` | `2 ** 3` | 8 |

---

# ⚖️ PART 03 — COMPARISON OPERATORS

Ab ek interesting question!

Suppose tumhare paas two values hain:

```python
age = 20
```

Tumhe check karna hai ki age 18 se greater hai ya nahi.

Kaise karoge?

Comparison operators use karke! ⚖️

Comparison operators two values compare karte hain and produce a Boolean result.

Python ke main comparison operators:

| Operator | Meaning |
|---|---|
| `==` | Equal to |
| `!=` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

---

## 🟰 3.1 Equal To (==)

Checks whether two values are equal.

```python
a = 10
b = 10

print(a == b)
```

Output:

```text
True
```

### ⚠️ Important: `=` vs `==`

Ye beginner mistake bahut common hai. 😂

| Operator | Meaning |
|---|---|
| `=` | Assignment |
| `==` | Equality comparison |

Example:

```python
age = 20
```

Assigns value `20`.

```python
print(age == 20)
```

Checks whether age equals 20.

---

## ❌ 3.2 Not Equal To (!=)

Checks whether two values are different.

```python
a = 10
b = 20

print(a != b)
```

Output:

```text
True
```

---

## 🔼 3.3 Greater Than (>)

```python
a = 20
b = 10

print(a > b)
```

Output:

```text
True
```

---

## 🔽 3.4 Less Than (<)

```python
a = 10
b = 20

print(a < b)
```

Output:

```text
True
```

---

## 🔼 3.5 Greater Than or Equal To (>=)

```python
age = 18

print(age >= 18)
```

Output:

```text
True
```

---

## 🔽 3.6 Less Than or Equal To (<=)

```python
marks = 35

print(marks <= 40)
```

Output:

```text
True
```

---

## 🏢 3.7 Real-World Example: Student Eligibility

```python
attendance = 82

print(attendance >= 75)
```

Output:

```text
True
```

### Another Example

```python
marks = 32

print(marks >= 40)
```

Output:

```text
False
```

Comparison operators are heavily used in:

- Eligibility checks.
- Authentication conditions.
- Validation systems.
- Sorting logic.
- Search filters.
- Monitoring thresholds.

### 💡 Important

Comparison expressions usually produce Boolean values, but some Python comparisons can return other objects in specialised cases.

For ordinary numeric and string comparisons, expect `True` or `False`.

---

# 📝 PART 04 — ASSIGNMENT OPERATORS

Assignment operators variables ko values assign karne aur existing values update karne ke liye use hote hain.

## 📝 4.1 Basic Assignment (=)

```python
age = 20
```

Name `age` is bound to the integer object `20`.

---

## ➕ 4.2 Addition Assignment (+=)

```python
number = 10

number += 5

print(number)
```

Output:

```text
15
```

Equivalent simple operation:

```python
number = number + 5
```

---

## ➖ 4.3 Subtraction Assignment (-=)

```python
number = 20

number -= 5

print(number)
```

Output:

```text
15
```

---

## ✖️ 4.4 Multiplication Assignment (*=)

```python
number = 5

number *= 3

print(number)
```

Output:

```text
15
```

---

## ➗ 4.5 Division Assignment (/=)

```python
number = 20

number /= 4

print(number)
```

Output:

```text
5.0
```

---

## 🔢 4.6 Floor Division Assignment (//=)

```python
number = 17

number //= 5

print(number)
```

Output:

```text
3
```

---

## `%` 4.7 Modulus Assignment (%=)

```python
number = 17

number %= 5

print(number)
```

Output:

```text
2
```

---

## 🔥 4.8 Exponentiation Assignment (**=)

```python
number = 2

number **= 4

print(number)
```

Output:

```text
16
```

---

## 💻 4.9 Bitwise Assignment Operators

Python also provides augmented assignment forms for bitwise operations:

| Operator | Meaning |
|---|---|
| `&=` | Bitwise AND assignment |
| `|=` | Bitwise OR assignment |
| `^=` | Bitwise XOR assignment |
| `<<=` | Left shift assignment |
| `>>=` | Right shift assignment |

Example:

```python
number = 10

number &= 6

print(number)
```

Output:

```text
2
```

### 🎯 Complete Assignment Operator Table

| Operator | Example | Equivalent Simple Form |
|---|---|---|
| `=` | `x = 5` | Assignment |
| `+=` | `x += 2` | `x = x + 2` |
| `-=` | `x -= 2` | `x = x - 2` |
| `*=` | `x *= 2` | `x = x * 2` |
| `/=` | `x /= 2` | `x = x / 2` |
| `//=` | `x //= 2` | `x = x // 2` |
| `%=` | `x %= 2` | `x = x % 2` |
| `**=` | `x **= 2` | `x = x ** 2` |

### 🏢 Industry Application

Assignment operators are useful for:

- Counters.
- Running totals.
- Inventory updates.
- Scores.
- Iterative calculations.
- State updates.

---

# 🔐 PART 05 — LOGICAL OPERATORS

Ab thoda dimaag lagate hain! 😂🧠

Imagine login system hai.

User ko login karne ke liye:

- Correct username.
- Correct password.

Dono conditions true honi chahiye.

Iske liye logical operators use hote hain.

Python provides three main logical operators:

- `and`
- `or`
- `not`

---

## 🔗 5.1 Logical AND

`and` returns a truthy result only when both operands are truthy.

For Boolean operands, both must be `True`.

Example:

```python
username_correct = True
password_correct = True

print(username_correct and password_correct)
```

Output:

```text
True
```

### Truth Table

| A | B | A and B |
|---|---|---|
| True | True | True |
| True | False | False |
| False | True | False |
| False | False | False |

### Practical Example

```python
age = 20
has_id = True

if age >= 18 and has_id:
    print("Entry allowed")
else:
    print("Entry denied")
```

Output:

```text
Entry allowed
```

---

## 🔀 5.2 Logical OR

`or` returns a truthy result when at least one operand is truthy.

Example:

```python
has_email = False
has_phone = True

print(has_email or has_phone)
```

Output:

```text
True
```

### Truth Table

| A | B | A or B |
|---|---|---|
| True | True | True |
| True | False | True |
| False | True | True |
| False | False | False |

### Practical Example

```python
is_admin = False
is_moderator = True

if is_admin or is_moderator:
    print("Access granted")
else:
    print("Access denied")
```

Output:

```text
Access granted
```

---

## 🚫 5.3 Logical NOT

`not` reverses the truth value of an operand.

Example:

```python
is_logged_in = False

print(not is_logged_in)
```

Output:

```text
True
```

### Truth Table

| A | not A |
|---|---|
| True | False |
| False | True |

### Practical Example

```python
is_blocked = False

if not is_blocked:
    print("Account is active")
```

Output:

```text
Account is active
```

---

## ⚡ 5.4 Short-Circuit Evaluation

Ab ek important Python behaviour!

Python logical operators short-circuit evaluation perform karte hain.

### AND Short-Circuiting

Agar first operand falsy hai, Python second operand evaluate nahi karta.

Example:

```python
def check():
    print("Function executed")
    return True


result = False and check()

print(result)
```

Output:

```text
False
```

Notice:

```text
Function executed
```

print nahi hua.

Because first operand `False` tha.

### OR Short-Circuiting

Agar first operand truthy hai, Python second operand evaluate nahi karta.

```python
def check():
    print("Function executed")
    return True


result = True or check()

print(result)
```

Output:

```text
True
```

Again, function execute nahi hua.

### 🏢 Why Is This Useful?

Short-circuiting helps avoid unnecessary operations.

Example:

```python
user = None

if user is not None and user.is_active:
    print("Active user")
```

Agar `user` is `None`, second condition evaluate nahi hogi.

Isse `None` par `.is_active` access karne ka error avoid hota hai.

### ⚠️ Important Python Behaviour

Python ke `and` aur `or` operators always Boolean object return nahi karte.

They return one of their operands.

Example:

```python
print(0 or 10)
print("Python" and "Programming")
```

Output:

```text
10
Programming
```

For ordinary Boolean operands, truth-table behaviour directly apply hota hai.

---

# 💻 PART 06 — BITWISE OPERATORS

Ab aa gaya thoda systems-programming flavour! 😎💻

Agar tum future mein C, operating systems, embedded systems, Android internals ya Linux kernel explore karna chahte ho, bitwise operators samajhna useful hai.

## 🧠 6.1 What Are Bitwise Operators?

Bitwise operators integer values ke binary representations par bit-level operations perform karte hain.

Example:

```python
a = 10
b = 6
```

Binary representation:

```text
10 = 1010
 6 = 0110
```

Let's explore.

---

## 🔗 6.2 Bitwise AND (&)

A bit becomes `1` only when both corresponding bits are `1`.

```python
a = 10
b = 6

print(a & b)
```

Binary:

```text
  1010
& 0110
------
  0010
```

Output:

```text
2
```

### Truth Table

| A | B | A & B |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

---

## 🔀 6.3 Bitwise OR (|)

A bit becomes `1` when at least one corresponding bit is `1`.

```python
a = 10
b = 6

print(a | b)
```

Binary:

```text
  1010
| 0110
------
  1110
```

Output:

```text
14
```

### Truth Table

| A | B | A \| B |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

---

## ⚡ 6.4 Bitwise XOR (^)

XOR means exclusive OR.

A bit becomes `1` when corresponding bits are different.

```python
a = 10
b = 6

print(a ^ b)
```

Binary:

```text
  1010
^ 0110
------
  1100
```

Output:

```text
12
```

### Truth Table

| A | B | A ^ B |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

---

## 🔄 6.5 Bitwise NOT (~)

Bitwise NOT flips the bits of an integer.

```python
number = 5

print(~number)
```

Output:

```text
-6
```

Why?

Python integers use an unbounded signed integer model.

For integer `x`:

\[
\sim x = -x - 1
\]

Therefore:

\[
\sim 5 = -5 - 1 = -6
\]

---

## ⬅️ 6.6 Left Shift (<<)

Left shift moves the binary representation towards higher bit positions.

```python
number = 5

print(number << 1)
```

Binary:

```text
5       = 0101
5 << 1  = 1010
```

Output:

```text
10
```

For positive integers, left shift by `n` positions is equivalent to multiplication by:

\[
2^n
\]

---

## ➡️ 6.7 Right Shift (>>)

Right shift moves the binary representation towards lower bit positions.

```python
number = 20

print(number >> 2)
```

Binary:

```text
20       = 10100
20 >> 2  = 00101
```

Output:

```text
5
```

For non-negative integers, right shift by `n` positions corresponds to floor division by:

\[
2^n
\]

### 🎯 Complete Bitwise Operator Table

| Operator | Name |
|---|---|
| `&` | Bitwise AND |
| `|` | Bitwise OR |
| `^` | Bitwise XOR |
| `~` | Bitwise NOT |
| `<<` | Left Shift |
| `>>` | Right Shift |

### 🏢 Industry Applications

Bitwise operations are useful in:

- Permission flags.
- Protocol fields.
- Hardware registers.
- Embedded systems.
- Binary data processing.
- Low-level systems programming.

### 💜 Career Connection

Agar tum Linux kernel, embedded development aur Android native systems explore karoge, bit manipulation ka knowledge frequently useful hoga.

Python mein concept samajh lo. Later C/C++ mein low-level implementation deeply explore karenge.

---

# 🔍 PART 07 — MEMBERSHIP OPERATORS

Imagine tumhare paas students ki list hai.

```python
students = ["Aman", "Rahul", "Sneha"]
```

Tumhe check karna hai ki Aman list mein present hai ya nahi.

Kya har element manually compare karoge?

Nahi yaar! 😂

Use membership operators.

Python provides:

- `in`
- `not in`

---

## 🔍 7.1 Membership Operator — in

Checks whether a value is present in a container or sequence.

Example:

```python
students = ["Aman", "Rahul", "Sneha"]

print("Aman" in students)
```

Output:

```text
True
```

### Another Example

```python
message = "Hello Python"

print("Python" in message)
```

Output:

```text
True
```

### Dictionary Behaviour

For dictionaries, membership checks keys by default.

```python
student = {
    "name": "Aman",
    "age": 20
}

print("name" in student)
print("Aman" in student)
```

Output:

```text
True
False
```

Because `"name"` is a key, while `"Aman"` is a value.

---

## 🚫 7.2 Membership Operator — not in

Checks whether an element is absent.

```python
students = ["Aman", "Rahul", "Sneha"]

print("Priya" not in students)
```

Output:

```text
True
```

### 🏢 Industry Applications

- Search validation.
- Allowed-role checking.
- Duplicate detection.
- Configuration validation.
- Data filtering.

Example:

```python
allowed_roles = ["admin", "editor", "viewer"]

user_role = "editor"

if user_role in allowed_roles:
    print("Role accepted")
else:
    print("Role rejected")
```

Output:

```text
Role accepted
```

---

# 🧩 PART 08 — IDENTITY OPERATORS

Ab membership aur identity ka difference samajhte hain.

Dono similar lag sakte hain, lekin kaam different hai.

Python identity operators:

- `is`
- `is not`

## 🧠 8.1 What Is Identity?

Identity checks whether two references refer to the same object.

Example:

```python
a = [10, 20]
b = a

print(a is b)
```

Output:

```text
True
```

Both names refer to the same list object.

### 🎨 Visualisation

```mermaid
flowchart TD
    A["Name: a"]
    B["Name: b"]

    A --> C["📦 List Object"]
    B --> C

    C --> D["Same Object Identity"]
```

---

## 🔍 8.2 Identity vs Equality

Now pay attention!

```python
a = [10, 20]
b = [10, 20]

print(a == b)
print(a is b)
```

Output:

```text
True
False
```

Why?

`==` compares values for equality.

`is` checks object identity.

Both lists have the same contents, but they are separate objects.

### Comparison Table

| `==` | `is` |
|---|---|
| Checks equality | Checks identity |
| Compares values according to equality rules | Checks whether references identify the same object |
| Example: `a == b` | Example: `a is b` |

### ⚠️ Important Rule

Use:

```python
if result is None:
    print("No result")
```

Don't use:

```python
if result == None:
    print("No result")
```

Python style generally recommends identity comparison for `None`.

### 🧠 Another Example

```python
a = [1, 2, 3]
b = a

print(a == b)
print(a is b)
```

Output:

```text
True
True
```

Same object, same contents.

---

# 🧠 PART 09 — OPERATOR PRECEDENCE

Ab maan lo tumhare paas ye expression hai:

```python
result = 10 + 5 * 2
```

What will be the result?

25?

30?

😂

Yahin operator precedence enter hoti hai!

## 📚 9.1 What Is Operator Precedence?

Operator precedence defines the order in which operators are grouped and evaluated within an expression.

Example:

```python
result = 10 + 5 * 2

print(result)
```

Output:

```text
20
```

Why?

Multiplication has higher precedence than addition.

So:

\[
10 + (5 \times 2)
\]

\[
10 + 10 = 20
\]

---

## 📊 9.2 Common Python Operator Precedence

The following table is ordered approximately from higher precedence to lower precedence.

| Priority | Operators / Expressions |
|---|---|
| 1 | Parentheses and grouping: `(...)`, `[...]`, `{...}` |
| 2 | Attribute access, indexing and function calls |
| 3 | Exponentiation: `**` |
| 4 | Unary operators: `+x`, `-x`, `~x` |
| 5 | Multiplication, matrix multiplication, division, floor division, modulus |
| 6 | Addition and subtraction |
| 7 | Shifts: `<<`, `>>` |
| 8 | Bitwise AND: `&` |
| 9 | Bitwise XOR: `^` |
| 10 | Bitwise OR: `|` |
| 11 | Comparisons, membership and identity tests |
| 12 | Logical NOT: `not` |
| 13 | Logical AND: `and` |
| 14 | Logical OR: `or` |
| 15 | Conditional expression |
| 16 | `lambda` |
| 17 | Assignment expression: `:=` |

**Note:** The complete Python precedence table includes additional constructs. This table focuses on operators commonly encountered in beginner programming.

---

## 🧪 9.3 Precedence Examples

### Example 1

```python
print(10 + 5 * 2)
```

Output:

```text
20
```

### Example 2

```python
print((10 + 5) * 2)
```

Output:

```text
30
```

Parentheses change grouping.

### Example 3

```python
print(2 ** 3 * 2)
```

Output:

```text
16
```

Exponentiation occurs before multiplication.

### Example 4

```python
print(10 > 5 and 5 > 2)
```

Output:

```text
True
```

Comparisons are evaluated before logical AND.

### 💡 Engineering Recommendation

Complex expressions mein parentheses use karo.

Even when precedence rules make parentheses unnecessary, explicit grouping improves readability.

Example:

```python
if (age >= 18) and (has_id is True):
    print("Access granted")
```

Readable code is easier to review and maintain.

---

# 🔄 PART 10 — ASSOCIATIVITY

Precedence tells us which operator binds more tightly.

But what happens when operators have the same precedence?

That's where associativity matters.

## 🧠 10.1 What Is Associativity?

Associativity determines how operators of the same precedence are grouped in an expression.

### Left-to-Right Associativity

Most arithmetic operators associate left to right.

Example:

```python
result = 20 - 5 - 3

print(result)
```

Output:

```text
12
```

Grouping:

\[
(20 - 5) - 3
\]

\[
15 - 3 = 12
\]

### Right-to-Left Associativity

Exponentiation associates right to left.

Example:

```python
result = 2 ** 3 ** 2

print(result)
```

Output:

```text
512
```

Grouping:

\[
2^{(3^2)}
\]

\[
2^9 = 512
\]

Not:

\[
(2^3)^2 = 64
\]

### 🎯 Comparison

| Operator | Associativity |
|---|---|
| `+` | Left to right |
| `-` | Left to right |
| `*` | Left to right |
| `/` | Left to right |
| `//` | Left to right |
| `%` | Left to right |
| `**` | Right to left |

**Important:** Python's unary operators and exponentiation have a special interaction. For example, `-2**2` evaluates as `-(2**2)`, producing `-4`.

---

# 🧩 PART 11 — CHAINED COMPARISONS

Python provides a useful feature called chained comparisons.

Example:

```python
age = 20

print(18 <= age <= 60)
```

Output:

```text
True
```

This is equivalent in logical meaning to:

```python
18 <= age and age <= 60
```

### Practical Example

```python
marks = 75

if 40 <= marks <= 100:
    print("Valid passing marks")
```

Output:

```text
Valid passing marks
```

### Why Is This Useful?

- Range validation.
- Threshold checking.
- Cleaner conditions.
- Readable business rules.

---

# 🏢 PART 12 — INDUSTRY REALITY CHECK

## 🔥 Engineering Simulation: THE WRONG BILLING CALCULATION

Imagine tum ek e-commerce backend team mein kaam kar rahe ho.

Requirement:

> Calculate product total, apply a 10% discount when the purchase amount is at least ₹1,000, and verify whether the customer has paid enough.

Customer data:

```python
price = 500
quantity = 3
payment = 1400
```

A developer writes:

```python
price = 500
quantity = 3
discount = 10
payment = 1400

total = price + quantity

final_amount = total - discount

if payment >= final_amount:
    print("Payment successful")
```

Program execute ho raha hai.

But calculation wrong hai! 💀

> ⚠️ This is a hypothetical engineering simulation, not a documented incident from a specific company.

## 🔍 STEP 1 — Understand the Requirement

Expected calculation:

\[
Product\ Total = Price \times Quantity
\]

\[
Product\ Total = 500 \times 3 = 1500
\]

Discount:

\[
Discount = 1500 \times \frac{10}{100}
\]

\[
Discount = 150
\]

Final amount:

\[
1500 - 150 = 1350
\]

Payment:

\[
1400 \geq 1350
\]

Therefore, payment should succeed.

## 🧠 STEP 2 — Identify the Root Cause

Incorrect expression:

```python
total = price + quantity
```

Correct expression:

```python
total = price * quantity
```

Second issue:

```python
final_amount = total - discount
```

This subtracts `10` instead of calculating a 10% discount.

## 🏗️ STEP 3 — Correct the Implementation

```python
price = 500
quantity = 3
discount_percent = 10
payment = 1400

product_total = price * quantity

discount_amount = (
    product_total * discount_percent / 100
)

final_amount = product_total - discount_amount

if payment >= final_amount:
    print("Payment successful")
else:
    print("Insufficient payment")

print("Final amount:", final_amount)
```

Output:

```text
Payment successful
Final amount: 1350.0
```

## 🧪 STEP 4 — Test Different Cases

| Product Total | Discount | Payment | Expected |
|---:|---:|---:|---|
| 1500 | 10% | 1400 | Success |
| 1500 | 10% | 1300 | Insufficient |
| 1000 | 0% | 1000 | Success |
| 500 | 10% | 450 | Insufficient |

## ⚖️ STEP 5 — Engineering Review

| Review Area | Result |
|---|---|
| Multiplication used correctly | ✅ |
| Discount calculated correctly | ✅ |
| Comparison condition correct | ✅ |
| Insufficient payment handled | ✅ |
| Output verified | ✅ |

## 🏆 ENGINEERING LESSON

Program execute hona correctness ka proof nahi hai.

A program can have valid syntax and still produce incorrect business results.

Operators, expressions and business requirements must align.

**Never trust a calculation just because Python didn't raise an error. Verify the logic.** 💜

---

# 🧪 PART 13 — PRACTICAL LABORATORY

Theory ho gayi, mere dost! 😂

Ab tumhari turn.

## 🧪 LAB 01 — ARITHMETIC CALCULATOR

Create a calculator that accepts two numbers and performs:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Floor division.
- Modulus.
- Exponentiation.

Handle division by zero.

## 🧪 LAB 02 — EVEN OR ODD

Accept an integer from the user.

Use modulus operator to determine whether it is even or odd.

## 🧪 LAB 03 — STUDENT ELIGIBILITY

Requirements:

- Marks must be at least 40.
- Attendance must be at least 75%.

Use comparison and logical operators.

## 🧪 LAB 04 — LOGIN VALIDATION

Create variables:

```python
username_correct = True
password_correct = False
account_active = True
```

Use logical operators to determine whether login should succeed.

## 🧪 LAB 05 — BITWISE EXPLORER

Take two integers.

Display:

- AND
- OR
- XOR
- NOT
- Left shift
- Right shift

Also display their binary representations using:

```python
bin(number)
```

## 🧪 LAB 06 — MEMBERSHIP SEARCH

Create a list of allowed users.

Check whether a given username exists using `in`.

## 🧪 LAB 07 — IDENTITY VS EQUALITY

Create two separate lists with identical values.

Compare them using:

```python
==
```

and:

```python
is
```

Explain the results.

## 🧪 LAB 08 — OPERATOR PRECEDENCE CHALLENGE

Predict the output before executing:

```python
print(10 + 5 * 2)
print((10 + 5) * 2)
print(2 ** 3 ** 2)
print(20 - 5 - 3)
print(10 > 5 and 5 < 2)
```

Then verify your answers.

## 🧪 LAB 09 — SHOPPING CART ENGINE

Build a complete mini shopping cart calculator.

Requirements:

- Product price.
- Quantity.
- Discount percentage.
- Tax percentage.
- Final bill.
- Payment verification.

Use arithmetic, assignment, comparison and logical operators.

---

# 🎓 PART 14 — AKTU EXAMINATION PREPARATION

Exam mode activated! 📚💜

## 📝 Important Short-Answer Questions

### Q1. Define an operator.

An operator is a symbol or keyword that performs an operation on one or more operands.

### Q2. What is an expression?

An expression is a combination of values, variables, operators and function calls that Python evaluates to produce a result.

### Q3. What is the difference between `/` and `//`?

`/` performs true division, whereas `//` performs floor division.

### Q4. What is the modulus operator?

The modulus operator `%` returns the remainder of a division operation.

### Q5. What are logical operators?

Logical operators `and`, `or` and `not` combine or reverse truth values.

### Q6. What are comparison operators?

Comparison operators compare values and commonly produce Boolean results.

### Q7. Differentiate between `==` and `is`.

`==` checks equality, whereas `is` checks whether two references identify the same object.

### Q8. What is operator precedence?

Operator precedence defines how operators are grouped within an expression.

### Q9. What is associativity?

Associativity determines how operators of the same precedence are grouped.

---

## 📖 Important Long-Answer Questions

1. Explain arithmetic operators in Python with examples.
2. Explain comparison operators with suitable examples.
3. Explain assignment operators in Python.
4. Explain logical operators with truth tables.
5. Explain bitwise operators with binary examples.
6. Explain membership and identity operators.
7. Differentiate between equality and identity operators.
8. Explain operator precedence and associativity.
9. Write a Python program demonstrating different arithmetic operators.
10. Write a program to check eligibility using comparison and logical operators.

### 🎯 AKTU Answer-Writing Strategy

For an operator question:

1. Define the operator category.
2. Write the operator symbols.
3. Explain each operator.
4. Provide code examples.
5. Show expected output.
6. Include a table or truth table where appropriate.

For bitwise operators, binary representation show karna especially useful hai.

---

# 🧠 PART 15 — GATE & TECHNICAL INTERVIEW PREPARATION

Ab thoda deeper understanding check karte hain. 😎

### Q1. What is the result of `10 / 2` in Python?

`5.0`, because `/` performs true division.

### Q2. What is the result of `-10 // 3`?

`-4`, because floor division rounds towards negative infinity.

### Q3. What is the result of `2 ** 3 ** 2`?

`512`, because exponentiation associates from right to left.

### Q4. Does `and` always return a Boolean?

No. It returns one of its operands according to short-circuit evaluation.

### Q5. What is short-circuit evaluation?

It is an evaluation strategy in which Python stops evaluating a logical expression when the remaining operands cannot affect the result.

### Q6. What is the difference between `in` and `is`?

`in` checks membership; `is` checks object identity.

### Q7. Why should `is None` be preferred?

Because `None` is a singleton object and identity comparison expresses the intended check directly.

### Q8. What is the difference between `==` and `=`?

`==` performs equality comparison, while `=` performs assignment.

### Q9. What does `~5` evaluate to?

`-6`, following Python's integer bitwise complement behaviour.

### Q10. Why are parentheses useful in complex expressions?

They make grouping explicit, improve readability and help avoid mistakes when evaluating operator precedence.

---

# 🧠 PART 16 — CHAPTER ASSESSMENT

Time to test yourself, coding ke champion! 😂🔥

## 📝 SECTION A — MULTIPLE CHOICE QUESTIONS

**1. Which operator performs floor division?**

A. `/`

B. `//`

C. `%`

D. `**`

**2. What is the result of `10 % 3`?**

A. 3

B. 0

C. 1

D. 10

**3. Which operator checks equality?**

A. `=`

B. `==`

C. `!=`

D. `is`

**4. Which operator checks object identity?**

A. `==`

B. `in`

C. `is`

D. `>=`

**5. Which operator performs logical AND?**

A. `&`

B. `and`

C. `&&`

D. `|`

**6. What is the output of `2 ** 3 ** 2`?**

A. 64

B. 128

C. 256

D. 512

**7. What is the output of `-10 // 3`?**

A. -3

B. -4

C. 3

D. 4

**8. Which operator checks membership?**

A. `is`

B. `in`

C. `==`

D. `not`

**9. Which bitwise operator performs XOR?**

A. `&`

B. `|`

C. `^`

D. `~`

**10. Which logical operator reverses a truth value?**

A. `and`

B. `or`

C. `not`

D. `in`

---

## 🧠 SECTION B — CONCEPTUAL QUESTIONS

1. Explain the difference between operators and operands.
2. Differentiate between `/` and `//`.
3. Explain short-circuit evaluation.
4. Differentiate between `==` and `is`.
5. Explain membership operators with examples.
6. Explain bitwise AND, OR and XOR.
7. Explain precedence and associativity.
8. Why is `is None` preferred over `== None`?

## 💻 SECTION C — CODING CHALLENGES

### Challenge 01 — Basic Calculator

Build a calculator supporting all arithmetic operators.

### Challenge 02 — Eligibility Checker

Check whether a student qualifies based on marks and attendance.

### Challenge 03 — Access Control System

Use logical operators to determine access based on roles and account status.

### Challenge 04 — Bitwise Permission Flags

Represent permissions using bit flags.

Example:

```python
READ = 1
WRITE = 2
EXECUTE = 4
```

Combine permissions using bitwise OR and check individual permissions using bitwise AND.

### Challenge 05 — Shopping Cart Calculator

Build a billing engine using arithmetic and comparison operators.

### Challenge 06 — Expression Evaluator

Create multiple complex expressions.

Predict their outputs using precedence and associativity rules.

---

# ✅ PART 17 — CHAPTER MASTERY CHECKLIST

| Skill | Completion |
|---|---|
| ➕ Arithmetic operators | ☐ |
| ⚖️ Comparison operators | ☐ |
| 📝 Assignment operators | ☐ |
| 🔐 Logical operators | ☐ |
| ⚡ Short-circuit evaluation | ☐ |
| 💻 Bitwise operators | ☐ |
| 🔍 Membership operators | ☐ |
| 🧩 Identity operators | ☐ |
| 🧠 Operator precedence | ☐ |
| 🔄 Associativity | ☐ |
| 🏗️ Chained comparisons | ☐ |
| 🧪 Practical calculator | ☐ |
| 🛒 Shopping cart engine | ☐ |
| 🧠 Expression evaluation | ☐ |

### 🏆 Completion Standard

Chapter complete tab mark karna jab tum independently:

- All major operator categories use kar sako.
- Complex expressions evaluate kar sako.
- Logical conditions design kar sako.
- Bitwise operations explain kar sako.
- Identity and equality distinguish kar sako.
- A working billing calculator build kar sako.

---

# 🔗 PART 18 — OFFICIAL LEARNING RESOURCES

| Resource | Link |
|---|---|
| 🐍 Python Expressions | https://docs.python.org/3/reference/expressions.html |
| ⚙️ Python Operator Precedence | https://docs.python.org/3/reference/expressions.html#operator-precedence |
| ➕ Numeric Operations | https://docs.python.org/3/library/stdtypes.html#numeric-types-int-float-complex |
| 🔐 Boolean Operations | https://docs.python.org/3/reference/expressions.html#boolean-operations |
| 💻 Bitwise Operations | https://docs.python.org/3/reference/expressions.html#binary-bitwise-operations |
| 🔍 Comparisons | https://docs.python.org/3/reference/expressions.html#comparisons |

---

# 💜 FINAL THOUGHTS — NOW YOUR PYTHON CAN PERFORM OPERATIONS!

OYYYY! 😂🔥

Chapter ke beginning mein humne ek simple problem dekhi thi:

Product price, quantity, discount aur payment.

Ab tumhare paas woh tools hain jinse tum real calculations aur conditions implement kar sakte ho.

Aaj humne seekha:

- ➕ Arithmetic operators.
- ⚖️ Comparison operators.
- 📝 Assignment operators.
- 🔐 Logical operators.
- ⚡ Short-circuit evaluation.
- 💻 Bitwise operators.
- 🔍 Membership operators.
- 🧩 Identity operators.
- 🧠 Operator precedence.
- 🔄 Associativity.
- 🏗️ Chained comparisons.

Aur ek important engineering lesson:

**A correct program is not just a collection of valid operators. It is a collection of expressions that correctly represent the intended logic.**

Jab bhi code likho, apne aap se poochho:

- Kya correct operator use hua?
- Kya expression ka result expected hai?
- Kya precedence correct hai?
- Kya edge cases handle hue?
- Kya business requirement satisfy ho rahi hai?

Ye habits tumhe stronger engineer banayengi. 💜

---

# 🚀 YOUR NEXT MISSION

Chapter 06 se pehle:

1. 🧪 Arithmetic calculator build karo.
2. ⚖️ Student eligibility checker banao.
3. 🔐 Login validation program likho.
4. 💻 Bitwise operator experiment complete karo.
5. 🔍 Membership and identity experiment karo.
6. 🛒 Shopping cart billing engine implement karo.
7. 🧠 Precedence questions independently solve karo.

Aur haan...

Calculator ka output wrong aaye toh Python ko blame mat karna. 😂

Pehle apni expression check karna!

**Think logically. Write carefully. Test everything.** 🔥

---

<div align="center">

# 🐍 NEXT CHAPTER — CHAPTER 06

# CONDITIONAL STATEMENTS 🔀

### Teach Python How to Make Decisions! 🧠

Next chapter mein hum explore karenge:

- `if` Statement
- `if-else`
- `if-elif-else`
- Nested Conditions
- Conditional Expressions
- Real-World Decision Logic
- Practical Decision-Making Systems

**Ab Python calculate kar sakta hai. Next, usse decisions lena sikhaayenge!** 🚀

💜 KEEP LEARNING. KEEP BUILDING. KEEP DEBUGGING. 💜

**WE ARE BUILDING ENGINEERS, NOT JUST CODE WRITERS!** 🔥

</div>
