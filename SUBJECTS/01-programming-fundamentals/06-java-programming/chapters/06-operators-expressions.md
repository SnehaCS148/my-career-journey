# 🧸 Chapter 06 — Operators, Expressions & Operator Precedence

### ☕ Java Development Internship — Day 06

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Practical Developer  
**Mission:** Learn how Java performs calculations, compares values, evaluates conditions and makes logical decisions.

---

# 🎬 1. Welcome to Your New Internship Task!

Imagine tum ek software company mein internship kar rahe ho.

Your senior developer gives you a task:

> "Build a calculator for our Student Management System. It should calculate marks, check eligibility, compare scores and determine whether a student has passed."

Tum laptop open karte ho. 💻

**Senior:** Aman, do numbers add kar sakte ho?

**You:** Yes, sir!

**Senior:** Subtract?

**You:** Yes!

**Senior:** Compare kar sakte ho?

**You:** Yes!

**Senior:** Aur check kar sakte ho ki student passed AND attendance bhi sufficient hai?

**You:** Sir, AND? Ye Maths class hai ya English grammar? 😭😂

**Senior:** Welcome to programming!

Java mein ye sab kaam **Operators** karte hain.

### 🎯 Today's Training Objectives

By the end of this chapter, you should be able to:

1. Understand operators and operands.
2. Perform arithmetic operations.
3. Use assignment operators.
4. Compare values using relational operators.
5. Combine conditions using logical operators.
6. Understand unary operators.
7. Use bitwise and shift operators.
8. Work with the ternary operator.
9. Understand operator precedence and associativity.
10. Evaluate complex expressions.
11. Debug common operator-related errors.
12. Build a practical Java calculator.

---

# 🧸 2. What Is an Operator?

Imagine tumhare paas do chocolates hain. 🍫🍫

Your friend gives you three more.

How many chocolates do you have?

```text
2 + 3 = 5
```

Here, `+` tells us to perform addition.

This symbol is called an operator.

### Definition

An operator is a symbol or construct that specifies an operation to be performed on one or more operands.

Simple language:

**Operator = Java ko batane wala instruction ki kya operation karna hai.** 😂

### Example

```java
int result = 10 + 20;
```

Here:

| Component | Meaning |
|---|---|
| `10` | Operand |
| `+` | Operator |
| `20` | Operand |
| `10 + 20` | Expression |
| `30` | Result |

### What Is an Operand?

An operand is a value or expression on which an operator performs an operation.

Example:

```java
int result = 10 * 5;
```

- `10` = First operand.
- `*` = Operator.
- `5` = Second operand.

### Main Categories of Java Operators

| Category | Purpose |
|---|---|
| Arithmetic | Mathematical calculations |
| Unary | Operates on one operand |
| Assignment | Assigns values |
| Relational | Compares values |
| Logical | Combines conditions |
| Bitwise | Performs bit-level operations |
| Shift | Shifts binary bits |
| Ternary | Selects between two expressions |
| Type comparison | Checks an object's type using `instanceof` |

---

# 🧮 3. Arithmetic Operators — Java Calculator

Imagine tumhare paas ek calculator hai.

It has buttons:

- ➕ Plus
- ➖ Minus
- ✖️ Multiply
- ➗ Divide
- % Modulus

Java provides these arithmetic operators.

### Complete Arithmetic Operator Table

| Operator | Name | Example | Result |
|---|---|---|---|
| `+` | Addition | `10 + 5` | 15 |
| `-` | Subtraction | `10 - 5` | 5 |
| `*` | Multiplication | `10 * 5` | 50 |
| `/` | Division | `10 / 5` | 2 |
| `%` | Modulus | `10 % 3` | 1 |

Let's understand each.

## 3.1 Addition (+)

Adds two values.

```java
int a = 10;
int b = 20;

int result = a + b;

System.out.println(result);
```

Output:

```text
30
```

### Real-Life Application

Calculate total marks:

```java
int maths = 80;
int science = 90;
int english = 85;

int total = maths + science + english;

System.out.println(total);
```

Output:

```text
255
```

## 3.2 Subtraction (-)

Subtracts one value from another.

```java
int totalMoney = 1000;

int spentMoney = 300;

int remaining = totalMoney - spentMoney;

System.out.println(remaining);
```

Output:

```text
700
```

### Real-Life Application

An e-commerce application can calculate the remaining wallet balance after a purchase.

## 3.3 Multiplication (*)

Multiplies two values.

```java
int price = 100;

int quantity = 5;

int total = price * quantity;

System.out.println(total);
```

Output:

```text
500
```

### Real-Life Application

Shopping cart total calculation.

## 3.4 Division (/)

Divides one number by another.

```java
int a = 20;

int b = 4;

int result = a / b;

System.out.println(result);
```

Output:

```text
5
```

### ⚠️ Important: Integer Division

Look at this:

```java
int result = 10 / 3;

System.out.println(result);
```

Output:

```text
3
```

Why not `3.3333`?

Because both operands are integers.

Java performs integer division, discarding the fractional part toward zero.

Correct when you need a decimal result:

```java
double result = 10.0 / 3;

System.out.println(result);
```

Output:

```text
3.3333333333333335
```

**Developer Rule:** If you need a decimal result, ensure that at least one operand participates in floating-point arithmetic.

## 3.5 Modulus (%)

This operator returns the remainder after division.

Imagine tumhare paas 10 chocolates hain aur tum unhe 3 friends mein equally distribute karte ho.

Each friend gets 3 chocolates.

1 chocolate remains.

```java
int result = 10 % 3;

System.out.println(result);
```

Output:

```text
1
```

### More Examples

| Expression | Result |
|---|---:|
| `10 % 2` | 0 |
| `10 % 3` | 1 |
| `15 % 4` | 3 |
| `20 % 6` | 2 |

### Real-Life Application: Even or Odd

```java
int number = 10;

if (number % 2 == 0) {

    System.out.println("Even");

} else {

    System.out.println("Odd");

}
```

Output:

```text
Even
```

Why?

An even integer is divisible by 2 with remainder 0.

### Another Application: Time Calculation

Suppose you have 135 minutes.

```java
int totalMinutes = 135;

int hours = totalMinutes / 60;

int remainingMinutes = totalMinutes % 60;

System.out.println(hours + " hours");

System.out.println(remainingMinutes + " minutes");
```

Output:

```text
2 hours
15 minutes
```

---

# ⚡ 4. Unary Operators — One Operand, One Operation

Imagine tumhare paas ek light switch hai.

You press one switch and the light changes state. 💡

Unary operators work with one operand.

Java provides several unary operators.

| Operator | Purpose |
|---|---|
| `+` | Unary plus |
| `-` | Unary minus |
| `++` | Increment |
| `--` | Decrement |
| `!` | Logical complement |
| `~` | Bitwise complement |

## 4.1 Unary Plus (+)

```java
int number = +10;

System.out.println(number);
```

Output:

```text
10
```

It indicates a positive value.

## 4.2 Unary Minus (-)

```java
int number = 10;

int result = -number;

System.out.println(result);
```

Output:

```text
-10
```

It produces the negated value.

## 4.3 Increment (++)

Imagine tumhare game mein score 10 hai.

You win one more point.

Now score becomes 11.

```java
int score = 10;

score++;

System.out.println(score);
```

Output:

```text
11
```

Increment increases the variable's value by one.

## 4.4 Decrement (--)

```java
int lives = 5;

lives--;

System.out.println(lives);
```

Output:

```text
4
```

Decrement decreases the value by one.

### Prefix vs Postfix

This is extremely important.

There are two forms:

- Prefix: `++a`
- Postfix: `a++`

### Prefix Increment

The variable is incremented before its new value is used in the surrounding expression.

```java
int a = 5;

int result = ++a;

System.out.println(a);

System.out.println(result);
```

Output:

```text
6
6
```

Dry run:

| Step | Operation | Value |
|---|---|---:|
| 1 | Initial `a` | 5 |
| 2 | `++a` | 6 |
| 3 | Assign to result | 6 |

### Postfix Increment

The old value is used in the surrounding expression before the increment takes effect.

```java
int a = 5;

int result = a++;

System.out.println(a);

System.out.println(result);
```

Output:

```text
6
5
```

Dry run:

| Step | Operation | Value |
|---|---|---:|
| 1 | Initial `a` | 5 |
| 2 | Use old value | 5 |
| 3 | Increment `a` | 6 |
| 4 | Result | 5 |

### Prefix vs Postfix

| Feature | Prefix | Postfix |
|---|---|---|
| Syntax | `++a` | `a++` |
| Expression value | Updated value | Previous value |
| Variable afterward | Incremented | Incremented |

### 🧠 Internship Tip

Avoid writing confusing expressions such as:

```java
int result = a++ + ++a;
```

Even though Java defines evaluation rules, such code is difficult to read and maintain.

Prefer separate statements:

```java
a++;

++a;

int result = a + 10;
```

Readable code is professional code.

## 4.5 Logical NOT (!)

Imagine a light is ON.

You press the switch and it becomes OFF.

Logical NOT reverses a boolean value.

```java
boolean isLoggedIn = true;

System.out.println(!isLoggedIn);
```

Output:

```text
false
```

Truth table:

| A | !A |
|---|---|
| true | false |
| false | true |

## 4.6 Bitwise Complement (~)

This operator flips every bit of an integer value.

```java
int number = 5;

System.out.println(~number);
```

Output:

```text
-6
```

Why?

In Java's signed integer representation:

```text
5  = 00000000 00000000 00000000 00000101
~5 = 11111111 11111111 11111111 11111010
```

The resulting signed integer is `-6`.

This operator is mainly useful in bit-level programming.

---

# 📥 5. Assignment Operators — Put Values Into Variables

Imagine tumhare paas ek piggy bank hai. 🐷

You put 100 rupees inside.

Then you add 50 more.

Then remove 20.

Assignment operators help update variable values.

## 5.1 Simple Assignment (=)

```java
int money = 100;
```

Stores the value 100 in `money`.

## 5.2 Addition Assignment (+=)

```java
int money = 100;

money += 50;

System.out.println(money);
```

Output:

```text
150
```

Equivalent to:

```java
money = money + 50;
```

## 5.3 Subtraction Assignment (-=)

```java
int money = 100;

money -= 30;

System.out.println(money);
```

Output:

```text
70
```

## 5.4 Multiplication Assignment (*=)

```java
int number = 5;

number *= 3;

System.out.println(number);
```

Output:

```text
15
```

## 5.5 Division Assignment (/=)

```java
int number = 20;

number /= 4;

System.out.println(number);
```

Output:

```text
5
```

## 5.6 Modulus Assignment (%=)

```java
int number = 17;

number %= 5;

System.out.println(number);
```

Output:

```text
2
```

### Complete Assignment Operator Table

| Operator | Example | Equivalent |
|---|---|---|
| `=` | `a = 10` | Assign |
| `+=` | `a += 5` | `a = a + 5` |
| `-=` | `a -= 5` | `a = a - 5` |
| `*=` | `a *= 5` | `a = a * 5` |
| `/=` | `a /= 5` | `a = a / 5` |
| `%=` | `a %= 5` | `a = a % 5` |
| `&=` | `a &= 5` | `a = a & 5` |
| `|=` | `a |= 5` | `a = a | 5` |
| `^=` | `a ^= 5` | `a = a ^ 5` |
| `<<=` | `a <<= 1` | `a = a << 1` |
| `>>=` | `a >>= 1` | `a = a >> 1` |
| `>>>=` | `a >>>= 1` | `a = a >>> 1` |

Note: Compound assignment includes an implicit conversion back to the left-hand variable's type where required. It is not always identical in behavior to manually writing the expanded expression.

---

# ⚖️ 6. Relational Operators — Compare Two Values

Imagine tum aur tumhara friend race laga rahe ho. 🏃

You want to know:

- Who is faster?
- Who is slower?
- Are both equally fast?

Java uses relational operators to compare values.

### Complete Table

| Operator | Meaning |
|---|---|
| `==` | Equal to |
| `!=` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

### Example

```java
int age = 20;

System.out.println(age > 18);

System.out.println(age < 18);

System.out.println(age == 20);
```

Output:

```text
true
false
true
```

### Understanding Each Operator

#### Equal To (==)

```java
int a = 10;

int b = 10;

System.out.println(a == b);
```

Output:

```text
true
```

#### Not Equal To (!=)

```java
int a = 10;

int b = 20;

System.out.println(a != b);
```

Output:

```text
true
```

#### Greater Than (>)

```java
System.out.println(20 > 10);
```

Output:

```text
true
```

#### Less Than (<)

```java
System.out.println(10 < 20);
```

Output:

```text
true
```

#### Greater Than or Equal To (>=)

```java
System.out.println(20 >= 20);
```

Output:

```text
true
```

#### Less Than or Equal To (<=)

```java
System.out.println(10 <= 20);
```

Output:

```text
true
```

### Real-Life Application: Exam Eligibility

```java
int marks = 75;

boolean eligible = marks >= 40;

System.out.println(eligible);
```

Output:

```text
true
```

### ⚠️ Important: == vs =

These are different!

```java
int age = 20;
```

`=` assigns a value.

```java
boolean result = age == 20;
```

`==` compares two values.

### Important Reference-Type Warning

For primitive values, `==` compares values.

For object references, `==` checks whether both references refer to the same object.

Example:

```java
String a = new String("Java");

String b = new String("Java");

System.out.println(a == b);
```

Output:

```text
false
```

Why?

They are two different String objects.

To compare String contents, use:

```java
System.out.println(a.equals(b));
```

Output:

```text
true
```

We will explore this properly in the Java Strings chapter.

---

# 🧠 7. Logical Operators — Combine Conditions

Imagine tum school admission ke liye apply kar rahe ho.

The school says:

"You must have at least 60% marks AND attendance above 75%."

Now two conditions must be checked.

Java provides logical operators to combine boolean expressions.

### Main Logical Operators

| Operator | Name | Purpose |
|---|---|---|
| `&&` | Logical AND | Both conditions must be true |
| `||` | Logical OR | At least one condition must be true |
| `!` | Logical NOT | Reverses a boolean value |

## 7.1 Logical AND (&&)

Both conditions must be true.

```java
int marks = 80;

int attendance = 90;

boolean eligible =
        marks >= 60 && attendance >= 75;

System.out.println(eligible);
```

Output:

```text
true
```

### AND Truth Table

| A | B | A && B |
|---|---|---|
| true | true | true |
| true | false | false |
| false | true | false |
| false | false | false |

Easy trick:

**AND = Dono ko YES bolna padega.** 😂

## 7.2 Logical OR (||)

At least one condition must be true.

```java
boolean hasCard = true;

boolean hasCash = false;

boolean canPay = hasCard || hasCash;

System.out.println(canPay);
```

Output:

```text
true
```

### OR Truth Table

| A | B | A \|\| B |
|---|---|---|
| true | true | true |
| true | false | true |
| false | true | true |
| false | false | false |

Easy trick:

**OR = Koi ek bhi YES bol de toh kaam ban jaayega.** 😂

## 7.3 Logical NOT (!)

Reverses a boolean result.

```java
boolean isRaining = false;

System.out.println(!isRaining);
```

Output:

```text
true
```

### NOT Truth Table

| A | !A |
|---|---|
| true | false |
| false | true |

---

# 🛑 8. Short-Circuit Operators — Java Sometimes Stops Early!

This is an important engineering concept.

Imagine tum school gate par ho.

The security guard checks:

1. Is the student registered?
2. Does the student have an entry pass?

If the student is not registered, there may be no need to check the second condition.

Java's `&&` and `||` can perform short-circuit evaluation.

### Short-Circuit AND (&&)

If the left condition is false, Java does not evaluate the right condition.

Example:

```java
int age = 16;

boolean eligible =
        age >= 18 && age < 60;

System.out.println(eligible);
```

Since:

```java
age >= 18
```

is false, Java does not need to evaluate the second condition.

### Short-Circuit OR (||)

If the left condition is true, Java does not evaluate the right condition.

Example:

```java
boolean isAdmin = true;

boolean hasPermission =
        isAdmin || checkPermission();

```

If `isAdmin` is true, `checkPermission()` is not invoked.

Assuming the method exists, this can be useful when the second operation is unnecessary.

### Practical Safety Example

```java
String name = null;

if (name != null && name.length() > 3) {

    System.out.println("Valid name");

}
```

Why is this safe?

1. Java checks `name != null`.
2. It is false.
3. Java skips `name.length() > 3`.

Without short-circuiting, calling `length()` on a null reference would throw `NullPointerException`.

### && vs &

Important distinction:

- `&&` = Short-circuit logical AND.
- `&` = Boolean AND without short-circuiting when used with boolean operands; it also performs bitwise AND with integral operands.

Similarly:

- `||` = Short-circuit logical OR.
- `|` = Non-short-circuit boolean OR or bitwise OR, depending on operand types.

---

# 🔬 9. Bitwise Operators — Work With Binary Bits

Now we enter a slightly more technical area. 🤖

Don't worry. We'll use tiny examples.

Computers represent integer values using binary digits:

```text
0 and 1
```

Imagine four switches:

- OFF = 0.
- ON = 1.

Bitwise operators work on individual bits.

### Main Bitwise Operators

| Operator | Name |
|---|---|
| `&` | Bitwise AND |
| `|` | Bitwise OR |
| `^` | Bitwise XOR |
| `~` | Bitwise Complement |

## 9.1 Bitwise AND (&)

Both bits must be 1.

```text
  5 = 0101
  3 = 0011
      ----
&     0001
```

Output:

```text
1
```

Java:

```java
int result = 5 & 3;

System.out.println(result);
```

## 9.2 Bitwise OR (|)

At least one bit must be 1.

```text
  5 = 0101
  3 = 0011
      ----
|     0111
```

Output:

```text
7
```

Java:

```java
int result = 5 | 3;

System.out.println(result);
```

## 9.3 Bitwise XOR (^)

The result is 1 when the two bits differ.

```text
  5 = 0101
  3 = 0011
      ----
^     0110
```

Output:

```text
6
```

Java:

```java
int result = 5 ^ 3;

System.out.println(result);
```

### XOR Truth Table

| A | B | A ^ B |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

## 9.4 Bitwise Complement (~)

Flips all bits.

```java
int number = 5;

System.out.println(~number);
```

Output:

```text
-6
```

### Where Are Bitwise Operators Used?

- Low-level programming.
- Bit flags.
- Binary protocols.
- Data compression.
- Cryptographic implementations.
- Systems programming.

They are not usually needed for ordinary student information calculations.

---

# ↔️ 10. Shift Operators — Move Bits Left or Right

Imagine tumhare paas a row of boxes containing 0s and 1s.

You move their contents left or right.

Java provides three shift operators.

| Operator | Name |
|---|---|
| `<<` | Left Shift |
| `>>` | Signed Right Shift |
| `>>>` | Unsigned Right Shift |

## 10.1 Left Shift (<<)

Moves bits to the left.

```java
int number = 5;

System.out.println(number << 1);
```

Binary:

```text
5 = 00000101

Left shift by 1:

  = 00001010
```

Output:

```text
10
```

For ordinary positive values where no significant bits are lost, left shifting by one has the effect of multiplying by 2.

## 10.2 Signed Right Shift (>>)

Moves bits right while filling the leftmost positions with the sign bit.

```java
int number = 8;

System.out.println(number >> 1);
```

Binary:

```text
8 = 00001000

Right shift by 1:

  = 00000100
```

Output:

```text
4
```

## 10.3 Unsigned Right Shift (>>>)

Moves bits right while filling the leftmost positions with zeros.

```java
int number = -8;

System.out.println(number >>> 1);
```

The output is a large positive integer because zeros are shifted into the leftmost positions.

### Difference Between >> and >>>

| Operator | Behavior |
|---|---|
| `>>` | Preserves the sign bit |
| `>>>` | Fills with zeros |

### Engineering Note

Shift operations are useful in low-level programming and bit manipulation.

Avoid replacing ordinary multiplication or division with shifts unless you understand the numeric range, signedness and overflow implications.

---

# 🎯 11. Ternary Operator — A Tiny Decision Machine

Imagine tumhare teacher asks:

"Did you pass?"

If marks are 40 or above:

- PASS 🎉

Otherwise:

- FAIL 😭

You could use an `if-else` statement.

But Java also provides the ternary operator.

### Definition

The ternary operator is a conditional operator that evaluates a condition and selects one of two expressions.

### Syntax

```java
condition ? expression1 : expression2;
```

### Example

```java
int marks = 75;

String result =
        marks >= 40 ? "PASS" : "FAIL";

System.out.println(result);
```

Output:

```text
PASS
```

### How It Works

```text
       marks >= 40 ?
              |
       ┌──────┴──────┐
       |             |
      TRUE         FALSE
       |             |
       ▼             ▼
     "PASS"        "FAIL"
       |             |
       └──────┬──────┘
              |
              ▼
           result
```

### Equivalent if-else

```java
int marks = 75;

String result;

if (marks >= 40) {

    result = "PASS";

} else {

    result = "FAIL";

}
```

Both approaches produce the same result.

### Real-Life Use

- Selecting a discount label.
- Displaying account status.
- Choosing a message.
- Assigning simple conditional values.

### Professional Tip

Use ternary operators for simple conditions.

Avoid deeply nested ternary expressions because they become difficult to read.

---

# 🔍 12. instanceof — Check an Object's Type

Imagine tumhare paas ek box hai.

You want to know whether it contains a Student object or an Employee object.

Java provides `instanceof`.

### Definition

The `instanceof` operator tests whether an object reference is compatible with a specified reference type.

Example:

```java
class Student {
}

public class Main {

    public static void main(String[] args) {

        Student s = new Student();

        System.out.println(s instanceof Student);

    }

}
```

Output:

```text
true
```

### Another Example

```java
Object value = "Hello Java";

System.out.println(value instanceof String);
```

Output:

```text
true
```

### Null Behavior

```java
String name = null;

System.out.println(name instanceof String);
```

Output:

```text
false
```

`instanceof` does not throw `NullPointerException` for a null reference.

### Where Is It Useful?

- Runtime type checks.
- Polymorphism.
- Safe type handling.
- Pattern matching.

We will explore its advanced use in our OOP chapters.

---

# 🧠 13. Operator Precedence — Who Gets Priority?

Now comes the mystery from the beginning! 😂

Consider:

```java
int result = 10 + 20 * 5;
```

What is the answer?

Option A:

```text
150
```

Option B:

```text
110
```

Correct answer:

**110** 🎉

Why?

Because multiplication has higher precedence than addition.

Java performs:

```text
20 * 5 = 100

10 + 100 = 110
```

### Definition

Operator precedence determines how operators are grouped in an expression when parentheses do not explicitly specify the grouping.

Imagine school assembly.

- Principal gets priority.
- Teachers get priority after the principal.
- Students follow instructions.

Similarly, operators have different precedence levels.

### Important Java Operator Precedence Table

From higher precedence to lower precedence:

| Priority | Operators | Category |
|---:|---|---|
| 1 | `expr++`, `expr--` | Postfix |
| 2 | `++`, `--`, `+`, `-`, `!`, `~`, `(type)` | Unary |
| 3 | `*`, `/`, `%` | Multiplicative |
| 4 | `+`, `-` | Additive |
| 5 | `<<`, `>>`, `>>>` | Shift |
| 6 | `<`, `>`, `<=`, `>=`, `instanceof` | Relational |
| 7 | `==`, `!=` | Equality |
| 8 | `&` | Bitwise AND |
| 9 | `^` | Bitwise XOR |
| 10 | `|` | Bitwise OR |
| 11 | `&&` | Conditional AND |
| 12 | `||` | Conditional OR |
| 13 | `?:` | Conditional |
| 14 | `=`, `+=`, `-=`, `*=`, `/=`, etc. | Assignment |

This table is a simplified reference. Parentheses, operand types and Java's detailed evaluation rules also matter.

### Example 1

```java
int result = 10 + 20 * 5;
```

Step 1:

```text
20 * 5 = 100
```

Step 2:

```text
10 + 100 = 110
```

### Example 2

```java
int result = (10 + 20) * 5;
```

Parentheses get priority.

Step 1:

```text
10 + 20 = 30
```

Step 2:

```text
30 * 5 = 150
```

### Example 3

```java
int result = 100 / 10 * 5;
```

Multiplication and division have equal precedence.

They are evaluated left to right.

Step 1:

```text
100 / 10 = 10
```

Step 2:

```text
10 * 5 = 50
```

Answer:

```text
50
```

### Example 4

```java
int result = 10 + 5 * 2 - 4;
```

Step 1:

```text
5 * 2 = 10
```

Step 2:

```text
10 + 10 - 4
```

Step 3:

```text
20 - 4 = 16
```

Answer:

```text
16
```

---

# 🔁 14. Associativity — Same Priority, Who Goes First?

Precedence tells us which operator category gets priority.

But what if two operators have the same precedence?

Then associativity determines how they are grouped.

### Example

```java
int result = 100 - 20 - 10;
```

Subtraction is left-associative.

Therefore:

```text
(100 - 20) - 10
```

Step 1:

```text
100 - 20 = 80
```

Step 2:

```text
80 - 10 = 70
```

Answer:

```text
70
```

### Another Example

```java
int result = 100 / 10 * 2;
```

Grouping:

```text
(100 / 10) * 2
```

Answer:

```text
20
```

### Assignment Associativity

Assignment operators are right-associative.

Example:

```java
int a, b, c;

a = b = c = 10;
```

Grouping:

```text
a = (b = (c = 10))
```

All three variables receive `10`.

### Precedence vs Associativity

| Precedence | Associativity |
|---|---|
| Determines priority between operator groups | Determines grouping among equal-precedence operators |
| Example: `*` before `+` | Example: `-` groups left to right |
| Higher precedence first | Depends on operator |

### 🧠 Professional Rule

When an expression is complicated, use parentheses.

Don't make other developers solve mathematical puzzles just to understand your code. 😂

---

# 🔬 15. Practical Lab — Build Java Calculator 3000

Now your senior developer gives you a real assignment.

### Project Requirement

Build a calculator that performs:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Modulus.

### Step 1 — Create Main.java

### Step 2 — Implement the Code

```java
public class Main {

    public static void main(String[] args) {

        double a = 20;

        double b = 5;

        double addition = a + b;

        double subtraction = a - b;

        double multiplication = a * b;

        double division = a / b;

        double remainder = a % b;

        System.out.println("===== JAVA CALCULATOR =====");

        System.out.println("Addition: " + addition);

        System.out.println("Subtraction: " + subtraction);

        System.out.println("Multiplication: " + multiplication);

        System.out.println("Division: " + division);

        System.out.println("Remainder: " + remainder);

    }

}
```

### Expected Output

```text
===== JAVA CALCULATOR =====

Addition: 25.0
Subtraction: 15.0
Multiplication: 100.0
Division: 4.0
Remainder: 0.0
```

### Step 3 — Add Division Safety

A calculator should not blindly divide by zero.

Update the program:

```java
public class Main {

    public static void main(String[] args) {

        double a = 20;

        double b = 0;

        if (b != 0) {

            double result = a / b;

            System.out.println("Result: " + result);

        } else {

            System.out.println("Error: Division by zero!");

        }

    }

}
```

Output:

```text
Error: Division by zero!
```

### Important Technical Note

Java floating-point division by zero behaves differently from integer division.

For example:

```java
System.out.println(10.0 / 0.0);
```

Output:

```text
Infinity
```

But:

```java
System.out.println(10 / 0);
```

Throws:

```text
ArithmeticException
```

Therefore, the division check is useful for both cases when your application considers division by zero invalid.

---

# 🧪 16. Advanced Practical Lab — Student Eligibility Checker

Your company wants a program that checks whether a student qualifies for a scholarship.

### Requirements

A student is eligible if:

- Marks are at least 85.
- Attendance is at least 90.
- Student has no disciplinary issue.

### Implementation

```java
public class Main {

    public static void main(String[] args) {

        int marks = 90;

        int attendance = 95;

        boolean hasDisciplinaryIssue = false;

        boolean eligible =
                marks >= 85
                && attendance >= 90
                && !hasDisciplinaryIssue;

        System.out.println("Scholarship Eligible: " + eligible);

    }

}
```

Output:

```text
Scholarship Eligible: true
```

### Dry Run

| Condition | Result |
|---|---|
| `marks >= 85` | true |
| `attendance >= 90` | true |
| `!hasDisciplinaryIssue` | true |
| Combined AND | true |

### Test Different Scenarios

| Marks | Attendance | Disciplinary Issue | Eligible |
|---:|---:|---|---|
| 90 | 95 | false | true |
| 80 | 95 | false | false |
| 90 | 85 | false | false |
| 90 | 95 | true | false |

### Engineering Learning

This is how operators become business logic.

A scholarship system, banking application or access-control system may contain many such conditions.

---

# 🏢 17. Industry Reality Check

## 🧪 Hypothetical Scenario: Incorrect Discount Calculation in an E-Commerce Application

Imagine your company develops an online shopping application.

A customer buys a laptop worth ₹50,000.

The application offers a 10% discount.

But the developer writes:

```java
double price = 50000;

double discount = 10;

double finalPrice = price - discount;
```

Output:

```text
49990
```

Customer expected:

```text
45000
```

Customer:

"Ye 10% discount tha ya 10 rupees?!" 😭

### 🔍 Step 1 — Reproduce the Bug

Run the program and inspect the values.

### 🔍 Step 2 — Identify the Root Cause

The developer subtracted the discount percentage directly instead of calculating 10% of the price.

This is a logical error.

### 🛠️ Step 3 — Correct Implementation

```java
public class Main {

    public static void main(String[] args) {

        double price = 50000.0;

        double discountPercentage = 10.0;

        double discount =
                price * discountPercentage / 100.0;

        double finalPrice = price - discount;

        System.out.println("Original Price: " + price);

        System.out.println("Discount: " + discount);

        System.out.println("Final Price: " + finalPrice);

    }

}
```

Output:

```text
Original Price: 50000.0
Discount: 5000.0
Final Price: 45000.0
```

### 🧪 Step 4 — Test Different Values

| Price | Discount | Final Price |
|---:|---:|---:|
| 1000 | 10% | 900 |
| 2000 | 20% | 1600 |
| 5000 | 15% | 4250 |
| 10000 | 25% | 7500 |

### Step 5 — Production Improvements

A production e-commerce system should also handle:

- Invalid discount percentages.
- Negative prices.
- Currency precision.
- Rounding policies.
- Multiple discounts.
- Tax calculations.
- Promotional eligibility.

For real financial calculations, use `BigDecimal` with an explicitly defined rounding policy.

### 💼 Career Connection

Understanding operators is essential in:

- E-commerce.
- Banking.
- Backend development.
- Android applications.
- Game development.
- Data processing.
- Access-control systems.

A single incorrect operator can produce incorrect financial results or security decisions.

---

# 🧰 18. Professional Coding Practices

### Practice 1 — Use Parentheses for Clarity

Less readable:

```java
int result = a + b * c - d / e;
```

Clearer:

```java
int result = a + (b * c) - (d / e);
```

### Practice 2 — Avoid Confusing Increment Expressions

Avoid:

```java
int result = a++ + ++a;
```

Prefer:

```java
a++;

++a;

int result = a + 10;
```

### Practice 3 — Validate Division

```java
if (divisor != 0) {

    double result = dividend / divisor;

}
```

### Practice 4 — Avoid Comparing Strings With ==

Incorrect for content comparison:

```java
if (name == "Aman") {

}
```

Correct:

```java
if ("Aman".equals(name)) {

}
```

This also avoids a null dereference if `name` is null.

### Practice 5 — Keep Conditions Readable

Less readable:

```java
boolean eligible = marks >= 85 && attendance >= 90 && !hasIssue;
```

Clearer:

```java
boolean sufficientMarks = marks >= 85;

boolean sufficientAttendance = attendance >= 90;

boolean noDisciplinaryIssue = !hasIssue;

boolean eligible =
        sufficientMarks
        && sufficientAttendance
        && noDisciplinaryIssue;
```

Meaningful names make business rules easier to understand.

---

# 🐛 19. Internship Debugging Challenges

Let's test your debugging skills.

## Bug 01 — Integer Division

Code:

```java
int result = 10 / 3;

System.out.println(result);
```

Output:

```text
3
```

Expected decimal?

Fix:

```java
double result = 10.0 / 3;
```

## Bug 02 — Assignment Instead of Comparison

Incorrect:

```java
int age = 20;

boolean result = age = 18;
```

This is a compilation error because the assignment expression has type `int`, not `boolean`.

Correct:

```java
boolean result = age == 18;
```

## Bug 03 — Division by Zero

```java
int result = 10 / 0;
```

Throws:

```text
ArithmeticException
```

Fix by validating the divisor.

## Bug 04 — Incorrect Discount Formula

Incorrect:

```java
double finalPrice = price - discountPercentage;
```

Correct:

```java
double discount =
        price * discountPercentage / 100.0;

double finalPrice = price - discount;
```

## Bug 05 — Wrong String Comparison

Incorrect:

```java
String name = new String("Aman");

System.out.println(name == "Aman");
```

Output:

```text
false
```

Correct:

```java
System.out.println(name.equals("Aman"));
```

Output:

```text
true
```

---

# 🏢 20. How Operators Are Used in Professional Projects

Imagine a banking application.

It needs to check:

- Is the user authenticated?
- Is the account active?
- Is the balance sufficient?
- Is the transaction amount valid?

Simplified example:

```java
public class BankTransaction {

    public static void main(String[] args) {

        double balance = 50000;

        double amount = 10000;

        boolean authenticated = true;

        boolean accountActive = true;

        boolean validAmount = amount > 0;

        boolean sufficientBalance = balance >= amount;

        boolean canTransfer =
                authenticated
                && accountActive
                && validAmount
                && sufficientBalance;

        System.out.println("Can Transfer: " + canTransfer);

    }

}
```

Output:

```text
Can Transfer: true
```

This is simplified business logic, not a production banking implementation.

Real banking systems also need concurrency control, transaction integrity, authorization, audit logging, precise monetary calculations and other security mechanisms.

---

# 🎓 21. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define operator and operand.
2. List arithmetic operators in Java.
3. What is the modulus operator?
4. Differentiate between `++a` and `a++`.
5. Define relational operators.
6. What are logical operators?
7. What is the ternary operator?
8. Define operator precedence.
9. What is associativity?
10. Differentiate between `&&` and `&`.

## Important 5-Mark Questions

1. Explain arithmetic operators with examples.
2. Explain unary operators.
3. Differentiate between prefix and postfix increment.
4. Explain relational and logical operators.
5. Explain bitwise operators with examples.
6. Explain shift operators.
7. Explain ternary operator with an example.
8. Explain operator precedence and associativity.

## Important 10-Mark Questions

1. Explain different types of operators in Java with suitable examples.
2. Explain arithmetic, relational and logical operators.
3. Explain bitwise and shift operators with examples.
4. Explain operator precedence and associativity with suitable expressions.
5. Write a Java program implementing arithmetic operations and explain the operators used.

### 📝 AKTU Answer Strategy

For:

**"Explain different types of operators in Java."**

Use this order:

1. Definition.
2. Classification.
3. Arithmetic operators.
4. Relational operators.
5. Logical operators.
6. Assignment operators.
7. Unary operators.
8. Bitwise and shift operators.
9. Ternary operator.
10. Suitable examples.

For a precedence question, include a precedence table and at least two solved expressions.

---

# 🧩 22. Internship Assignments

Now comes your practical evaluation.

Try to solve these independently.

## 🟢 Assignment 01 — Beginner

### Task: Basic Arithmetic Calculator

Create a program that:

1. Stores two numbers.
2. Performs addition.
3. Performs subtraction.
4. Performs multiplication.
5. Performs division.
6. Calculates remainder.
7. Displays all results.

Skills tested:

- Arithmetic operators.
- Variables.
- Output.
- Basic calculations.

## 🟡 Assignment 02 — Intermediate

### Task: Student Eligibility System

Requirements:

A student qualifies if:

- Marks are at least 60.
- Attendance is at least 75%.
- Student has completed registration.

Use:

- Relational operators.
- Logical AND.
- Boolean variables.
- Conditional expressions.

Test at least five different scenarios.

Skills tested:

- Comparisons.
- Logical conditions.
- Business-rule implementation.
- Testing.

## 🔴 Assignment 03 — Engineering Challenge

### Task: E-Commerce Discount Calculator

Requirements:

1. Store product price.
2. Store discount percentage.
3. Calculate discount amount.
4. Calculate final price.
5. Check whether the customer qualifies for free delivery.
6. Validate negative prices and invalid discount percentages.
7. Use `BigDecimal` for monetary values.
8. Define clear calculation and rounding rules.

Suggested business rules:

- Discount must be between 0% and 50%.
- Free delivery is available for orders of ₹1,000 or more.
- Invalid prices must be rejected.

Skills tested:

- Arithmetic.
- Relational operators.
- Logical operators.
- Type selection.
- Validation.
- Financial calculation.
- Software design.

---

# 🧠 23. Professional Developer Checklist

Before completing this chapter, verify:

| Skill | Completion Criteria |
|---|---|
| Arithmetic | Perform calculations independently |
| Unary | Understand increment and decrement |
| Assignment | Use compound assignments |
| Relational | Compare values correctly |
| Logical | Combine conditions |
| Short-circuit | Understand skipped evaluation |
| Bitwise | Perform basic bit operations |
| Shift | Understand left and right shifts |
| Ternary | Write simple conditional expressions |
| instanceof | Perform object type checks |
| Precedence | Evaluate expressions correctly |
| Associativity | Understand expression grouping |
| Debugging | Fix operator-related errors |
| Application | Build a calculator and eligibility checker |

---

# 🏁 24. Final Knowledge Check

Try answering without looking at the chapter.

1. What is an operator?
2. What is an operand?
3. What is the difference between `/` and `%`?
4. Why does `10 / 3` produce `3`?
5. What is the difference between prefix and postfix increment?
6. What is the difference between `=` and `==`?
7. Explain the six relational operators.
8. What is the difference between `&&` and `||`?
9. What is short-circuit evaluation?
10. What is the difference between `&` and `&&`?
11. What is bitwise XOR?
12. Differentiate between `>>` and `>>>`.
13. What is the ternary operator?
14. Explain operator precedence.
15. What is associativity?
16. Why should developers use parentheses in complex expressions?
17. How can an incorrect operator create a financial calculation bug?

---

# 🎉 Internship Day 06 — Completion

Today you learned:

- Operators and operands.
- Arithmetic operations.
- Unary operators.
- Prefix and postfix.
- Assignment operators.
- Relational operators.
- Logical operators.
- Short-circuit evaluation.
- Bitwise operators.
- Shift operators.
- Ternary operator.
- `instanceof`.
- Operator precedence.
- Associativity.
- Practical debugging.
- Calculator development.
- Business-rule implementation.

### 🏅 Your Engineering Mindset

Remember:

**A beginner memorizes operators.**

**A developer uses operators to solve problems.**

**An engineer understands how those operations behave, where they can fail and how to test them.**

That is the mindset we are building.

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 07 — Conditional Statements & Decision Making

Imagine tumhara application ek smart robot hai. 🤖

It must decide:

- If marks are above 90 → Grade A.
- Else if marks are above 75 → Grade B.
- Else → Grade C.

Next chapter, we will teach Java how to make decisions using:

- `if`
- `if-else`
- `else-if`
- Nested `if`
- `switch`
- Modern switch expressions
- `break`
- `continue`

And we will build a practical Grade Management System.

**See you in Internship Day 07, Junior Java Developer!** ☕🚀
