# 💻 Chapter 06 — Operators, Expressions & Operator Precedence

> From Basic Calculations to Engineering Logic — Learning How C++ Evaluates Expressions ⚡🧠

---

# 🎯 1. Welcome to the World of Operators!

Hey programmer! 👋

Ek chhota sa scenario imagine karo.

Tum ek shopping application develop kar rahe ho.

Customer ne purchase kiya:

- Laptop: ₹45,000
- Mouse: ₹800
- Keyboard: ₹1,200
- Discount: ₹2,000

Application ko calculate karna hai:

1. Total price kya hai?
2. Discount ke baad final amount kya hoga?
3. Kya customer ₹50,000 ke budget ke andar hai?
4. Kya payment successful hui?
5. Kya customer ko additional discount milna chahiye?

Ye sab programming operations hain.

C++ mein in operations ko perform karne ke liye **operators** use hote hain.

## 🧠 Learning Outcomes

Is chapter ke end tak tum:

- Operators aur operands identify kar paoge.
- Arithmetic calculations perform kar paoge.
- Relational comparisons samajh paoge.
- Logical conditions construct kar paoge.
- Assignment and compound assignment use kar paoge.
- Increment and decrement ka behaviour predict kar paoge.
- Bitwise operations perform kar paoge.
- Conditional operator use kar paoge.
- Operator precedence aur associativity understand kar paoge.
- Short-circuit evaluation explain kar paoge.
- Complex expressions ko step-by-step evaluate kar paoge.

Chalo, coding ka actual logic build karte hain! 🚀

---

# 2. What Is an Operator?

### Definition

An operator is a symbol or keyword that specifies an operation to be performed on one or more operands.

Simple language:

**Operator batata hai ki values ke saath kya operation perform karna hai.**

Example:

```cpp
int result = 10 + 20;
```

Yahan:

- `10` is an operand.
- `20` is an operand.
- `+` is an operator.
- `result` stores the calculated value.

Output:

```text
30
```

## 2.1 What Is an Operand?

An operand is the value or expression on which an operator operates.

Example:

```cpp
int result = 15 * 4;
```

Here:

| Component | Meaning |
|---|---|
| `15` | Operand |
| `*` | Operator |
| `4` | Operand |
| `15 * 4` | Expression |

## 2.2 What Is an Expression?

An expression is a combination of operands, operators and sometimes function calls that produces a value or has another defined computational effect.

Examples:

```cpp
10 + 20
a * b
age >= 18
isLoggedIn && isVerified
```

Expressions programming ka fundamental building block hain.

---

# 3. Classification of C++ Operators

C++ provides several categories of operators.

```text
                  C++ OPERATORS
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
   Arithmetic       Relational        Logical
       |                |                |
       v                v                v
   Assignment       Bitwise         Conditional
       |
       v
   Increment / Decrement

Additional categories:
- sizeof
- Comma
- Address-of
- Dereference
- Member access
- Scope resolution
- Type-related operators
```

Is chapter mein hum major categories systematically cover karenge.

---

# 4. Arithmetic Operators

Sabse pehle basic calculations.

Arithmetic operators mathematical operations perform karte hain.

### Arithmetic Operator Table

| Operator | Operation | Example | Result |
|---|---|---|---|
| `+` | Addition | `10 + 5` | `15` |
| `-` | Subtraction | `10 - 5` | `5` |
| `*` | Multiplication | `10 * 5` | `50` |
| `/` | Division | `10 / 5` | `2` |
| `%` | Modulus | `10 % 3` | `1` |

Let's understand each one.

## 4.1 Addition (`+`)

Two values ko add karta hai.

```cpp
int a = 10;
int b = 20;

int result = a + b;
```

Result:

```text
30
```

Practical use:

- Total marks.
- Shopping cart total.
- Combined inventory.
- Distance calculations.

## 4.2 Subtraction (`-`)

Ek value se doosri value subtract karta hai.

```cpp
int balance = 5000;
int withdrawal = 1200;

int remaining = balance - withdrawal;
```

Result:

```text
3800
```

## 4.3 Multiplication (`*`)

Values multiply karta hai.

```cpp
int quantity = 5;
int price = 200;

int total = quantity * price;
```

Result:

```text
1000
```

## 4.4 Division (`/`)

Division operator quotient calculate karta hai.

```cpp
int result = 20 / 4;
```

Result:

```text
5
```

### Important: Integer Division

```cpp
int result = 7 / 2;
```

Result:

```text
3
```

Because both operands are integers.

But:

```cpp
double result = 7.0 / 2.0;
```

Result:

```text
3.5
```

Remember our previous chapter?

Integer division happens before assignment. Destination variable ka type earlier calculation ko floating-point calculation mein convert nahi karta.

## 4.5 Modulus (`%`)

Modulus operator integer division ka remainder calculate karta hai.

Example:

```cpp
int result = 17 % 5;
```

Calculation:

```text
17 / 5 = 3 remainder 2
```

Result:

```text
2
```

### Practical Problem — Even or Odd

Yeh bahut common programming problem hai.

How can we determine whether a number is even or odd?

A number is even if it is divisible by 2.

```cpp
#include <iostream>

int main() {

    int number = 24;

    if (number % 2 == 0) {
        std::cout << "Even Number";
    }
    else {
        std::cout << "Odd Number";
    }

    return 0;
}
```

Output:

```text
Even Number
```

### Why Does This Work?

Even numbers leave remainder `0` when divided by 2.

Odd numbers leave remainder `1` when divided by 2.

### Industry Applications

- Pagination.
- Circular indexing.
- Scheduling.
- Alternating operations.
- Divisibility checks.
- Hashing algorithms.

**Important:** C++ `%` operator works with integral operands, not floating-point operands.

---

# 5. Relational Operators

Ab calculations se aage badhte hain.

Imagine a login system.

Application ko check karna hai:

- Is the password correct?
- Is the user's age at least 18?
- Is the account balance sufficient?
- Is the requested quantity available?

These are comparison operations.

Relational operators compare two values and produce a Boolean result.

### Relational Operator Table

| Operator | Meaning | Example |
|---|---|---|
| `==` | Equal to | `a == b` |
| `!=` | Not equal to | `a != b` |
| `>` | Greater than | `a > b` |
| `<` | Less than | `a < b` |
| `>=` | Greater than or equal to | `a >= b` |
| `<=` | Less than or equal to | `a <= b` |

### Example

```cpp
#include <iostream>

int main() {

    int age = 20;

    std::cout << std::boolalpha;

    std::cout << (age >= 18) << '\n';
    std::cout << (age < 18) << '\n';
    std::cout << (age == 20) << '\n';
    std::cout << (age != 20) << '\n';

    return 0;
}
```

Output:

```text
true
false
true
false
```

### Very Important: `=` vs `==`

Yahan beginners frequently mistake karte hain. 😂

```cpp
int a = 10;
```

Here `=` is the assignment operator.

It assigns a value.

But:

```cpp
a == 10
```

Here `==` is the equality comparison operator.

It checks whether two values are equal.

| Operator | Purpose |
|---|---|
| `=` | Assignment |
| `==` | Equality comparison |

Wrong understanding se logical bugs create ho sakte hain.

---

# 6. Logical Operators

Now we are entering real programming logic! 🧠

Imagine a banking application.

A withdrawal should be allowed only when:

1. The account is active.
2. The balance is sufficient.

Both conditions must be true.

We need to combine multiple conditions.

Logical operators solve this problem.

### Logical Operator Table

| Operator | Name | Meaning |
|---|---|---|
| `&&` | Logical AND | Both conditions must be true |
| `||` | Logical OR | At least one condition must be true |
| `!` | Logical NOT | Reverses truth value |

## 6.1 Logical AND (`&&`)

AND returns true only when both operands evaluate to true.

| A | B | A && B |
|---|---|---|
| true | true | true |
| true | false | false |
| false | true | false |
| false | false | false |

Example:

```cpp
int age = 20;
bool hasLicense = true;

bool canDrive = age >= 18 && hasLicense;
```

Result:

```text
true
```

Both conditions are satisfied.

## 6.2 Logical OR (`||`)

OR returns true when at least one operand evaluates to true.

| A | B | A \|\| B |
|---|---|---|
| true | true | true |
| true | false | true |
| false | true | true |
| false | false | false |

Example:

```cpp
bool isAdmin = false;
bool isModerator = true;

bool canManage = isAdmin || isModerator;
```

Result:

```text
true
```

At least one condition is true.

## 6.3 Logical NOT (`!`)

NOT reverses the logical value.

| A | !A |
|---|---|
| true | false |
| false | true |

Example:

```cpp
bool isBlocked = false;

bool canLogin = !isBlocked;
```

Result:

```text
true
```

---

# 7. Combining Logical Operators — Real Programming Logic

Let's implement a practical condition.

### Problem

A user can access a premium feature if:

- The subscription is active.
- The account is verified.

Implementation:

```cpp
#include <iostream>

int main() {

    bool subscriptionActive = true;
    bool accountVerified = true;

    bool canAccessPremium =
        subscriptionActive && accountVerified;

    std::cout << std::boolalpha
              << canAccessPremium;

    return 0;
}
```

Output:

```text
true
```

### Another Scenario

A student can receive a scholarship if:

- Percentage is at least 90.
- OR the student has a qualifying sports achievement.

```cpp
double percentage = 85.0;
bool sportsAchievement = true;

bool eligible =
    percentage >= 90.0 || sportsAchievement;
```

Result:

```text
true
```

### Mindset Development

Notice something.

Programming is not only about writing operators.

It is about translating real-world requirements into logical expressions.

Real requirement:

"Allow access only when the account is active and verified."

Programming expression:

```cpp
accountActive && accountVerified
```

This translation skill is extremely important for DSA, backend engineering, security systems and application development.

---

# 8. Short-Circuit Evaluation

Now comes a concept that separates basic syntax knowledge from deeper C++ understanding.

C++ logical AND and logical OR use short-circuit evaluation.

### What Is Short-Circuit Evaluation?

It means the second operand may not be evaluated if the first operand already determines the result.

## 8.1 Short-Circuit AND

For `A && B`:

If A is false, the complete result must be false.

Therefore, B does not need to be evaluated.

Example:

```cpp
bool result = false && (10 / 0 > 1);
```

The second operand is not evaluated because the first operand is false.

## 8.2 Short-Circuit OR

For `A || B`:

If A is true, the complete result must be true.

Therefore, B does not need to be evaluated.

Example:

```cpp
bool result = true || (10 / 0 > 1);
```

Again, the second operand is not evaluated.

### Practical Safety Example

Consider:

```cpp
int denominator = 0;

if (denominator != 0 &&
    100 / denominator > 5) {

    std::cout << "Condition satisfied";

}
```

Why is this safe?

1. First condition checks whether denominator is non-zero.
2. If it is zero, the first condition is false.
3. Logical AND skips the second operand.
4. Division by zero is avoided.

### Engineering Lesson

Short-circuit evaluation can help protect code from invalid operations.

However, it is important to design conditions carefully rather than relying on accidental evaluation behaviour.

---

# 9. Assignment Operators

Assignment operators assign values to variables.

Basic assignment:

```cpp
int number = 10;
```

Here `=` assigns 10 to `number`.

C++ also provides compound assignment operators.

### Assignment Operator Table

| Operator | Example | Equivalent Concept |
|---|---|---|
| `=` | `a = 5` | Assign 5 |
| `+=` | `a += 5` | `a = a + 5` |
| `-=` | `a -= 5` | `a = a - 5` |
| `*=` | `a *= 5` | `a = a * 5` |
| `/=` | `a /= 5` | `a = a / 5` |
| `%=` | `a %= 5` | `a = a % 5` |

### Example

```cpp
#include <iostream>

int main() {

    int balance = 5000;

    balance += 1000;

    balance -= 500;

    balance *= 2;

    std::cout << balance;

    return 0;
}
```

Calculation:

```text
Initial balance = 5000

balance += 1000
balance = 6000

balance -= 500
balance = 5500

balance *= 2
balance = 11000
```

Output:

```text
11000
```

### Practical Applications

- Updating account balances.
- Incrementing counters.
- Adjusting inventory.
- Updating game scores.
- Maintaining loop counters.

---

# 10. Increment and Decrement Operators

These operators increase or decrease a variable by one.

### Increment (`++`)

```cpp
int count = 5;

count++;
```

New value:

```text
6
```

Equivalent concept:

```cpp
count = count + 1;
```

### Decrement (`--`)

```cpp
int count = 5;

count--;
```

New value:

```text
4
```

Equivalent concept:

```cpp
count = count - 1;
```

## 10.1 Pre-Increment

```cpp
int a = 5;

int b = ++a;
```

Result:

```text
a = 6
b = 6
```

First, `a` is incremented.

Then the resulting value is used in the expression.

## 10.2 Post-Increment

```cpp
int a = 5;

int b = a++;
```

Result:

```text
a = 6
b = 5
```

The original value is used in the expression.

Then `a` is incremented.

### Comparison

| Feature | Pre-Increment | Post-Increment |
|---|---|---|
| Syntax | `++a` | `a++` |
| Expression value | New value | Old value |
| Variable after operation | Incremented | Incremented |

### Visual Understanding

```text
PRE-INCREMENT

a = 5

++a

a becomes 6

Expression value = 6
```

```text
POST-INCREMENT

a = 5

a++

Expression value = 5

a becomes 6
```

### Important Programming Advice

Avoid writing unnecessarily complicated expressions involving multiple modifications of the same variable.

For example:

```cpp
int result = a++ + ++a;
```

Do not try to predict such expressions using simple left-to-right assumptions.

In C++, evaluation order and sequencing rules matter. Some combinations of modifications and accesses can cause undefined behaviour.

Write clear, separate statements instead.

---

# 11. Bitwise Operators

Now we are moving closer to systems programming. 😎⚙️

So far, most operations worked with numerical values and logical conditions.

Bitwise operators work on the individual bits of integral operands.

Remember binary numbers?

Example:

```text
Decimal 5 = Binary 0101
Decimal 3 = Binary 0011
```

Bitwise operators manipulate these binary representations.

### Bitwise Operator Table

| Operator | Name | Meaning |
|---|---|---|
| `&` | Bitwise AND | AND operation on corresponding bits |
| `|` | Bitwise OR | OR operation on corresponding bits |
| `^` | Bitwise XOR | Exclusive OR on corresponding bits |
| `~` | Bitwise NOT | Inverts bits |
| `<<` | Left Shift | Shifts bits left |
| `>>` | Right Shift | Shifts bits right |

## 11.1 Bitwise AND (`&`)

Truth table:

| A | B | A & B |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

Example:

```text
  0101  (5)
& 0011  (3)
------
  0001  (1)
```

C++:

```cpp
int result = 5 & 3;
```

Result:

```text
1
```

## 11.2 Bitwise OR (`|`)

OR produces 1 when at least one corresponding bit is 1.

```text
  0101  (5)
| 0011  (3)
------
  0111  (7)
```

C++:

```cpp
int result = 5 | 3;
```

Result:

```text
7
```

## 11.3 Bitwise XOR (`^`)

XOR produces 1 when the corresponding bits differ.

```text
  0101  (5)
^ 0011  (3)
------
  0110  (6)
```

C++:

```cpp
int result = 5 ^ 3;
```

Result:

```text
6
```

## 11.4 Bitwise NOT (`~`)

NOT inverts the bits after integral promotions.

Example:

```cpp
int result = ~5;
```

On a typical implementation using a 32-bit two's-complement `int`, the result is:

```text
-6
```

The exact result depends on the integer type and representation rules of the implementation.

## 11.5 Left Shift (`<<`)

Left shift moves bits towards the higher-order positions.

Example:

```cpp
int result = 5 << 1;
```

Binary:

```text
00000101
```

After shifting left by one:

```text
00001010
```

Result:

```text
10
```

For suitable non-negative values and valid shift counts, left shifting by one can correspond to multiplication by two.

But don't blindly assume every shift is equivalent to multiplication. Signed values, overflow and shift-count rules matter.

## 11.6 Right Shift (`>>`)

Right shift moves bits towards lower-order positions.

Example:

```cpp
int result = 8 >> 1;
```

Binary:

```text
00001000
```

After shifting right by one:

```text
00000100
```

Result:

```text
4
```

### Practical Applications of Bitwise Operators

- Hardware register manipulation.
- Permission flags.
- Device drivers.
- Embedded systems.
- Low-level protocols.
- Efficient bit masks.
- Operating system development.

For your future Android/Linux systems journey, bitwise operations are worth understanding deeply.

---

# 12. Logical Operators vs Bitwise Operators

This is an important examination and interview topic.

| Logical Operators | Bitwise Operators |
|---|---|
| `&&`, `||`, `!` | `&`, `|`, `^`, `~` |
| Work with logical truth values | Work on individual bits |
| `&&` and `||` short-circuit | Bitwise operators do not use logical short-circuit evaluation |
| Commonly used in conditions | Commonly used in low-level operations |

Example:

```cpp
bool result = true && false;
```

Result:

```text
false
```

But:

```cpp
int result = 5 & 3;
```

Result:

```text
1
```

**Never confuse `&&` with `&`, or `||` with `|`.**

They perform different operations.

---

# 13. Conditional Operator (`?:`)

Imagine you need to determine whether a student passed or failed.

You could use `if-else`, which we will study in the next chapter.

But C++ also provides a conditional operator.

### Syntax

```cpp
condition ? expression1 : expression2;
```

If the condition is true, expression1 is selected.

Otherwise, expression2 is selected.

### Example

```cpp
int marks = 75;

std::string result =
    marks >= 40 ? "Pass" : "Fail";
```

Result:

```text
Pass
```

### Equivalent If-Else Logic

```cpp
std::string result;

if (marks >= 40) {
    result = "Pass";
}
else {
    result = "Fail";
}
```

### Practical Example

```cpp
#include <iostream>
#include <string>

int main() {

    int age = 20;

    std::string category =
        age >= 18 ? "Adult" : "Minor";

    std::cout << category;

    return 0;
}
```

Output:

```text
Adult
```

### When Should You Use It?

Use the conditional operator for short, simple value selection.

Avoid deeply nested conditional expressions when they reduce readability.

Readable code is better than clever-looking code.

---

# 14. `sizeof` Operator

We already introduced `sizeof()` in Chapter 05.

Let's connect it with operators.

`sizeof` is an operator that determines the size in bytes of a type or object.

Example:

```cpp
#include <iostream>

int main() {

    int number = 10;

    std::cout << sizeof(number) << '\n';
    std::cout << sizeof(double) << '\n';

    return 0;
}
```

Remember:

- `sizeof` is an operator, not a function.
- It returns a value of type `std::size_t`.
- The exact size of many types depends on the implementation.

---

# 15. Comma Operator

The comma operator evaluates its left operand, discards its result, and then evaluates its right operand.

Example:

```cpp
int result = (10, 20);
```

Result:

```text
20
```

Why?

1. `10` is evaluated.
2. Its value is discarded.
3. `20` is evaluated.
4. The complete comma expression produces `20`.

### Important

Comma can also appear as punctuation in function arguments and declarations.

Those uses are not necessarily the comma operator.

Example:

```cpp
int a = 10, b = 20;
```

Here the comma separates declarators.

It is not being used as a comma operator.

---

# 16. Operator Precedence

Now comes a very important concept.

Imagine this expression:

```cpp
int result = 10 + 5 * 2;
```

What is the answer?

Option A: `30`

Option B: `20`

Correct answer: `20`.

Why?

Because multiplication has higher precedence than addition.

### Definition

Operator precedence determines how operators are grouped in an expression when parentheses do not explicitly specify the grouping.

In simple language:

**Precedence decides which operation binds more tightly.**

### Example

```cpp
10 + 5 * 2
```

Grouping:

```text
10 + (5 * 2)

10 + 10

20
```

### Common C++ Operator Precedence

The following table is arranged from higher precedence to lower precedence.

| Priority | Operators | Category |
|---|---|---|
| 1 | `::` | Scope resolution |
| 2 | `()`, `[]`, `.`, `->`, postfix `++`, postfix `--` | Postfix |
| 3 | Prefix `++`, prefix `--`, `!`, `~`, unary `+`, unary `-`, `*`, `&`, `sizeof`, casts | Unary |
| 4 | `.*`, `->*` | Pointer-to-member |
| 5 | `*`, `/`, `%` | Multiplicative |
| 6 | `+`, `-` | Additive |
| 7 | `<<`, `>>` | Shift |
| 8 | `<`, `<=`, `>`, `>=` | Relational |
| 9 | `==`, `!=` | Equality |
| 10 | `&` | Bitwise AND |
| 11 | `^` | Bitwise XOR |
| 12 | `|` | Bitwise OR |
| 13 | `&&` | Logical AND |
| 14 | `||` | Logical OR |
| 15 | `?:` | Conditional |
| 16 | Assignment operators | Assignment |
| 17 | `,` | Comma |

This is a selected practical reference table, not every C++ operator and punctuation form.

### Example 1

```cpp
int result = 20 - 4 * 3;
```

Step 1:

```text
4 * 3 = 12
```

Step 2:

```text
20 - 12 = 8
```

Result:

```text
8
```

### Example 2

```cpp
int result = 100 / 5 + 10;
```

Step 1:

```text
100 / 5 = 20
```

Step 2:

```text
20 + 10 = 30
```

Result:

```text
30
```

### Example 3

```cpp
int result = 10 + 20 * 3 - 5;
```

Step 1:

```text
20 * 3 = 60
```

Step 2:

```text
10 + 60 - 5
```

Step 3:

```text
70 - 5 = 65
```

Result:

```text
65
```

---

# 17. Associativity

Precedence tells us how operators are grouped relative to other operators.

But what happens when operators have the same precedence?

This is where associativity matters.

### Definition

Associativity determines how operators of the same precedence are grouped when parentheses are absent.

Two common directions:

- Left-to-right.
- Right-to-left.

## 17.1 Left-to-Right Associativity

Example:

```cpp
int result = 20 - 5 - 3;
```

Subtraction has left-to-right associativity.

Grouping:

```text
(20 - 5) - 3

15 - 3

12
```

Result:

```text
12
```

## 17.2 Right-to-Left Associativity

Assignment operators associate from right to left.

Example:

```cpp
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
| Determines grouping between operators of different precedence | Determines grouping between operators of the same precedence |
| Example: `+` and `*` | Example: multiple `-` operators |
| Multiplication binds more tightly than addition | Subtraction groups left-to-right |

### Golden Rule

When an expression looks confusing, use parentheses.

```cpp
int result = (20 - 5) - 3;
```

Readable code saves debugging time.

---

# 18. Evaluation Order — A Very Important Distinction

Yaar, ek technical distinction samajhna zaroori hai. 🧠

**Operator precedence and associativity do not generally tell you the order in which operands are evaluated.**

They determine grouping.

For example:

```cpp
int result = functionA() + functionB();
```

The `+` operator groups the operands as an addition expression.

But you should not assume that `functionA()` must execute before `functionB()`.

For many operators, operand evaluation order is not specified as a simple left-to-right rule.

Some operators, such as built-in `&&`, `||`, comma and the conditional operator, have specific sequencing rules.

### Practical Advice

Avoid expressions where correctness depends on an assumed evaluation order.

Prefer:

```cpp
int a = functionA();
int b = functionB();

int result = a + b;
```

This is much easier to understand and debug.

---

# 19. Complete Practical Project — Shopping Bill Calculator

Ab ek real mini-project banate hain! 🛒

### Problem Statement

Create a shopping bill calculator that:

1. Stores product prices.
2. Calculates total quantity cost.
3. Applies a discount.
4. Checks whether the customer qualifies for free delivery.
5. Calculates the final amount.

### Implementation

```cpp
#include <iostream>
#include <iomanip>

int main() {

    double laptopPrice = 45000.0;
    double mousePrice = 800.0;
    double keyboardPrice = 1200.0;

    int laptopQuantity = 1;
    int mouseQuantity = 2;
    int keyboardQuantity = 1;

    double subtotal =
        laptopPrice * laptopQuantity +
        mousePrice * mouseQuantity +
        keyboardPrice * keyboardQuantity;

    double discount = 2000.0;

    double finalAmount = subtotal - discount;

    bool freeDelivery = finalAmount >= 40000.0;

    std::cout << std::fixed
              << std::setprecision(2);

    std::cout << "SHOPPING BILL\n";

    std::cout << "Subtotal: Rs. "
              << subtotal << '\n';

    std::cout << "Discount: Rs. "
              << discount << '\n';

    std::cout << "Final Amount: Rs. "
              << finalAmount << '\n';

    std::cout << std::boolalpha;

    std::cout << "Free Delivery: "
              << freeDelivery << '\n';

    return 0;
}
```

### Expected Output

```text
SHOPPING BILL
Subtotal: Rs. 47800.00
Discount: Rs. 2000.00
Final Amount: Rs. 45800.00
Free Delivery: true
```

### Let's Analyse the Engineering Logic

**Arithmetic operators:**

Used for multiplication, addition and subtraction.

**Relational operator:**

```cpp
finalAmount >= 40000.0
```

Checks free-delivery eligibility.

**Assignment operator:**

Stores calculated values.

**Operator precedence:**

Multiplication is performed before addition in the subtotal expression.

### Production-Level Considerations

This is a learning project.

A real shopping system should also consider:

- Tax calculation.
- Discount validation.
- Currency precision.
- Invalid quantities.
- Payment status.
- Refunds.
- Overflow and range limits.

Notice how one small calculator can introduce several real software engineering concerns!

---

# 20. Industry Reality Check — A Logical Condition Bug

Let's simulate a hypothetical authentication problem. 🔐

### Context

A software application allows access to an administrator panel.

The requirement is:

> Allow access only if the user is authenticated and has administrator privileges.

A developer accidentally writes:

```cpp
if (isAuthenticated || isAdmin) {
    allowAccess();
}
```

### What Is Wrong?

The requirement says both conditions must be true.

But the code uses logical OR.

This means a user may pass the condition by satisfying only one of the two conditions.

### Root Cause

The logical operator does not match the business requirement.

Requirement:

```text
Authenticated AND Administrator
```

Incorrect implementation:

```cpp
isAuthenticated || isAdmin
```

Correct implementation:

```cpp
if (isAuthenticated && isAdmin) {
    allowAccess();
}
```

### Testing

| Authenticated | Admin | Expected Access |
|---|---|---|
| false | false | Denied |
| false | true | Denied |
| true | false | Denied |
| true | true | Allowed |

### Engineering Solution

1. Translate the requirement into a Boolean condition.
2. Review the operator.
3. Create a truth table.
4. Test every logical combination.
5. Add automated tests for access-control behaviour.

### Trade-Off

Logical conditions are concise, but complex expressions can become difficult to review.

For security-sensitive code, readability and testing matter more than writing the shortest possible condition.

**Industry Lesson:** A single incorrect operator can change application behaviour significantly.

---

# 21. Practical Laboratory — Build Your Operator Skills

Ab tumhara turn, engineer! 😎

Don't just read these programs. Predict the output first, then execute them.

## Lab 01 — Arithmetic Calculator

Create a program that accepts two numbers and performs:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Modulus.

## Lab 02 — Even or Odd

Accept a number and determine whether it is even or odd using `%`.

## Lab 03 — Comparison Engine

Accept two numbers and display:

- Whether they are equal.
- Whether the first is greater.
- Whether the second is greater.

## Lab 04 — Login Validation

Create two Boolean variables:

```cpp
bool isAuthenticated = true;
bool isVerified = false;
```

Allow access only when both conditions are true.

## Lab 05 — Increment and Decrement

Demonstrate:

```cpp
int a = 10;

std::cout << ++a << '\n';
std::cout << a++ << '\n';
std::cout << a << '\n';
```

Predict the output before running it.

## Lab 06 — Bitwise Calculator

Perform:

```cpp
5 & 3
5 | 3
5 ^ 3
5 << 1
8 >> 1
```

Convert the operands into binary and explain the results.

## Lab 07 — Conditional Operator

Accept a student's marks and display:

- Pass if marks are at least 40.
- Fail otherwise.

Use `?:`.

## Lab 08 — Expression Evaluation

Calculate manually:

```cpp
int a = 10 + 5 * 2;
int b = 20 - 4 * 3;
int c = 100 / 5 + 10;
int d = 10 + 20 * 3 - 5;
```

## Lab 09 — Shopping Bill Calculator

Implement the mini-project from Section 19.

## Lab 10 — Debugging Challenge

Find the logical and calculation mistakes:

```cpp
int age = 20;

bool isAdult = age = 18;

int result = 10 + 5 * 2;

bool canLogin = false || true;

int remainder = 10 / 3;
```

For each line:

1. Identify the issue.
2. Explain the actual behaviour.
3. Write the corrected version if required.

---

# 22. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define operator and operand.
2. What is an expression?
3. List arithmetic operators in C++.
4. Explain relational operators.
5. Explain logical operators.
6. What is short-circuit evaluation?
7. Differentiate `=` and `==`.
8. Explain increment and decrement operators.
9. Differentiate pre-increment and post-increment.
10. What are bitwise operators?
11. Explain the conditional operator.
12. Define operator precedence.
13. Define associativity.
14. Differentiate logical and bitwise operators.
15. Explain the `sizeof` operator.

## Important Long Questions

1. Explain different categories of C++ operators with examples.
2. Explain arithmetic, relational and logical operators.
3. Describe pre-increment and post-increment with suitable examples.
4. Explain bitwise operators with binary representations.
5. Explain conditional operator with a suitable program.
6. Describe operator precedence and associativity.
7. Explain short-circuit evaluation with examples.
8. Differentiate logical and bitwise operators.

## Important Programming Questions

- Program to perform arithmetic operations.
- Program to check even or odd.
- Program to find the maximum of two numbers.
- Program to demonstrate pre-increment and post-increment.
- Program to calculate a student's percentage.
- Program to demonstrate bitwise operators.
- Program to implement a simple calculator.
- Program using the conditional operator.

---

# 23. GATE-Oriented Conceptual Questions 🧠

### Q1. What is the output?

```cpp
int result = 10 + 5 * 2;
```

**Answer:** `20`.

Multiplication has higher precedence than addition.

### Q2. What is the output?

```cpp
int result = 17 % 5;
```

**Answer:** `2`.

Modulus returns the remainder.

### Q3. What is the output?

```cpp
int a = 5;
int b = a++;
```

**Answer:**

```text
a = 6
b = 5
```

### Q4. What is the output?

```cpp
int a = 5;
int b = ++a;
```

**Answer:**

```text
a = 6
b = 6
```

### Q5. What is the result?

```cpp
bool result = false && true;
```

**Answer:** `false`.

### Q6. What is the result?

```cpp
bool result = true || false;
```

**Answer:** `true`.

### Q7. What is the result?

```cpp
int result = 5 & 3;
```

Binary:

```text
0101
0011
----
0001
```

**Answer:** `1`.

### Q8. What is the result?

```cpp
int result = 5 ^ 3;
```

**Answer:** `6`.

### Q9. What is the output?

```cpp
int result = 20 - 5 - 3;
```

**Answer:** `12`.

Subtraction groups left-to-right.

### Q10. Does operator precedence determine operand evaluation order?

**Answer:** No. Precedence determines grouping, while evaluation order is governed by separate language rules.

---

# 24. Interview Questions 💼

**Q1. What is the difference between an operator and an operand?**

An operator specifies an operation, while operands are the values or expressions on which the operation acts.

**Q2. What is the difference between `&&` and `&`?**

`&&` performs logical AND with short-circuit evaluation. `&` performs bitwise AND for integral operands.

**Q3. What is the difference between `++a` and `a++`?**

Pre-increment produces the incremented value; post-increment produces the previous value before the increment.

**Q4. What is short-circuit evaluation?**

It is the behaviour where the second operand of logical AND or OR may be skipped because the first operand already determines the result.

**Q5. What is operator precedence?**

It determines how operators are grouped when an expression contains operators of different precedence.

**Q6. What is associativity?**

It determines grouping direction for operators of the same precedence.

**Q7. Does C++ evaluate every expression from left to right?**

No. Evaluation order depends on the operator and the language sequencing rules.

**Q8. Why are parentheses useful?**

They make grouping explicit and improve readability.

**Q9. Where are bitwise operators used?**

In embedded systems, device drivers, hardware registers, permission flags and low-level software.

**Q10. Why should complex expressions be avoided?**

They can make evaluation, debugging and maintenance difficult.

---

# 🏆 25. Chapter Completion Checklist

Before moving to Chapter 07, confirm that you can:

- [ ] Define operators and operands.
- [ ] Explain expressions.
- [ ] Use arithmetic operators.
- [ ] Use modulus for divisibility checks.
- [ ] Use relational operators.
- [ ] Differentiate `=` and `==`.
- [ ] Use logical AND, OR and NOT.
- [ ] Create combined Boolean conditions.
- [ ] Explain short-circuit evaluation.
- [ ] Use assignment operators.
- [ ] Explain pre-increment and post-increment.
- [ ] Perform bitwise AND, OR and XOR.
- [ ] Understand bit shifting.
- [ ] Differentiate logical and bitwise operations.
- [ ] Use the conditional operator.
- [ ] Understand `sizeof`.
- [ ] Explain operator precedence.
- [ ] Explain associativity.
- [ ] Distinguish grouping from evaluation order.
- [ ] Build a shopping bill calculator.
- [ ] Debug incorrect logical expressions.

---

# ❤️ 26. Final Takeaway — Think Like a Programmer!

Yaar, pause for a second. 😭💙

Look at what you've learned.

You started this course by writing a simple variable:

```cpp
int age = 20;
```

Now you can write expressions that represent actual business and engineering requirements:

```cpp
bool canWithdraw =
    accountActive && balance >= withdrawalAmount;
```

You can calculate:

```cpp
double finalAmount =
    price * quantity - discount;
```

You can manipulate bits:

```cpp
int result = 5 & 3;
```

And you can reason about complex expressions using precedence and associativity.

That's progress! 🚀

### One Engineering Principle to Remember

> **Programming is the art of translating real-world requirements into precise computational operations.**

Don't worry if you need to run an expression five times before understanding it. That's normal.

Professional developers also use debuggers, tests, documentation and experiments. The goal is not to memorise everything; the goal is to develop the ability to investigate and understand.

Keep experimenting. Keep making mistakes. Keep debugging. ❤️

---

# 🚀 NEXT CHAPTER

# Chapter 07 — Conditional Statements & Decision Making

Next, we'll move from individual expressions to complete decision-making logic.

Topics:

- `if` statement.
- `if-else`.
- Nested `if`.
- `else-if` ladder.
- Multiple conditions.
- `switch` statement.
- Nested `switch`.
- `break` and `default`.
- Conditional logic design.
- Input validation.
- Real-world decision-making systems.

And we'll build practical programs like:

- Student grading system.
- ATM transaction validation.
- Login authentication flow.
- Electricity bill calculator.
- Menu-driven calculator.

**Ab hum sirf calculations nahi karenge — hum programs ko decisions lena bhi sikhaayenge!** 😂💻🔥
