# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# ⚡ CHAPTER 06 — Type Conversion, Coercion & Operators

> 🎯 **Internship Day 06:** Understanding how JavaScript transforms values, evaluates expressions and performs operations.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand type conversion and type coercion.
- Differentiate explicit and implicit conversion.
- Convert values using `Number()`, `String()` and `Boolean()`.
- Understand `parseInt()` and `parseFloat()`.
- Perform arithmetic operations.
- Use assignment operators.
- Understand comparison operators.
- Differentiate `==` and `===`.
- Use logical operators.
- Understand truthy and falsy values.
- Understand operator precedence and associativity.
- Debug unexpected JavaScript results.
- Apply these concepts to real application problems.

💡 **Engineering objective:** Never guess what JavaScript will do with a value. Learn to predict its behaviour.

---

# 🧠 2. What Is Type Conversion?

Remember Chapter 05?

We learned that JavaScript supports different data types:

```javascript
let age = 20;          // Number
let name = "Aman";     // String
let isStudent = true;  // Boolean
```

Now imagine you receive a value from an HTML form.

```javascript
let age = "20";
```

Notice something important:

`"20"` is a string, not a number.

What if you want to perform mathematical calculations?

You need to convert the string into a number.

This process is called **Type Conversion**.

### 📖 Definition

Type conversion is the process of changing a value from one data type to another.

Example:

```javascript
let age = "20";

let numericAge = Number(age);

console.log(numericAge);
```

Output:

```text
20
```

Now `numericAge` contains a Number value.

---

# 🔄 3. Two Types of Type Conversion

JavaScript supports two major forms of conversion.

1. Explicit Type Conversion
2. Implicit Type Conversion

## 3.1 Explicit Type Conversion

Explicit conversion happens when the programmer deliberately converts a value.

Example:

```javascript
let age = "20";

let convertedAge = Number(age);

console.log(convertedAge);
console.log(typeof convertedAge);
```

Output:

```text
20
number
```

We explicitly requested the conversion using `Number()`.

Other conversion functions include:

```javascript
String(value);
Number(value);
Boolean(value);
```

## 3.2 Implicit Type Conversion

Implicit conversion happens when JavaScript automatically converts values during an operation.

It is also called **Type Coercion**.

Example:

```javascript
let result = "10" + 5;

console.log(result);
```

Output:

```text
105
```

Why?

Because JavaScript converts `5` into `"5"` and performs string concatenation.

Conceptually:

```javascript
"10" + "5"
```

Result:

```text
"105"
```

### Comparison

| Explicit Conversion | Implicit Conversion |
|---|---|
| Programmer requests conversion | JavaScript performs conversion |
| Uses functions or operators | Happens during evaluation |
| Easier to control | Can sometimes produce surprising results |
| Example: `Number("20")` | Example: `"20" * 2` |

💡 Professional recommendation: Prefer explicit conversion when processing important application data.

---

# 🔢 4. Number() — Convert Values into Numbers

The `Number()` function attempts to convert a value into a Number.

Syntax:

```javascript
Number(value);
```

### Example 1: String to Number

```javascript
let value = "100";

let result = Number(value);

console.log(result);
console.log(typeof result);
```

Output:

```text
100
number
```

### Example 2: Decimal String

```javascript
let price = "99.50";

console.log(Number(price));
```

Output:

```text
99.5
```

### Example 3: Boolean to Number

```javascript
console.log(Number(true));
console.log(Number(false));
```

Output:

```text
1
0
```

### Example 4: Empty String

```javascript
console.log(Number(""));
```

Output:

```text
0
```

### Example 5: Null

```javascript
console.log(Number(null));
```

Output:

```text
0
```

### Example 6: Undefined

```javascript
console.log(Number(undefined));
```

Output:

```text
NaN
```

### Example 7: Invalid Numeric String

```javascript
console.log(Number("Aman"));
```

Output:

```text
NaN
```

`NaN` means **Not-a-Number**.

It is a special Number value indicating that a numeric operation or conversion did not produce a valid number.

### Summary

| Input | Number() Result |
|---|---:|
| `"100"` | `100` |
| `"99.5"` | `99.5` |
| `true` | `1` |
| `false` | `0` |
| `""` | `0` |
| `null` | `0` |
| `undefined` | `NaN` |
| `"Aman"` | `NaN` |

---

# 🔤 5. String() — Convert Values into Strings

The `String()` function converts a value into its string representation.

Syntax:

```javascript
String(value);
```

### Example 1: Number to String

```javascript
let age = 20;

let result = String(age);

console.log(result);
console.log(typeof result);
```

Output:

```text
20
string
```

### Example 2: Boolean to String

```javascript
console.log(String(true));
console.log(String(false));
```

Output:

```text
true
false
```

### Example 3: Null to String

```javascript
console.log(String(null));
```

Output:

```text
null
```

This is the string `"null"`, not the primitive value `null`.

### Example 4: Undefined to String

```javascript
console.log(String(undefined));
```

Output:

```text
undefined
```

Again, this is a string.

### Example 5: Array to String

```javascript
let marks = [80, 90, 95];

console.log(String(marks));
```

Output:

```text
80,90,95
```

Arrays have their own string-conversion behaviour.

---

# 🔘 6. Boolean() — Convert Values into Booleans

The `Boolean()` function converts a value into either:

- `true`
- `false`

Example:

```javascript
console.log(Boolean(1));
console.log(Boolean(0));
```

Output:

```text
true
false
```

But how does JavaScript decide?

It uses the concept of **Truthy and Falsy Values**.

We'll study that in detail later in this chapter.

For now, understand:

```javascript
Boolean("Hello"); // true

Boolean("");      // false

Boolean(100);     // true

Boolean(0);       // false
```

---

# 🔍 7. parseInt() and parseFloat()

JavaScript provides two additional parsing functions.

## 7.1 parseInt()

`parseInt()` extracts an integer from the beginning of a string.

Example:

```javascript
let value = "100px";

console.log(parseInt(value));
```

Output:

```text
100
```

It reads the integer portion and stops when it encounters an invalid character for the number.

Another example:

```javascript
console.log(parseInt("45.89"));
```

Output:

```text
45
```

### Radix Parameter

`parseInt()` can accept a radix.

```javascript
console.log(parseInt("1010", 2));
```

Output:

```text
10
```

Why?

Because `1010` is interpreted as a binary number.

Its decimal equivalent is 10.

## 7.2 parseFloat()

`parseFloat()` extracts a floating-point number.

Example:

```javascript
console.log(parseFloat("45.89"));
```

Output:

```text
45.89
```

Another example:

```javascript
console.log(parseFloat("99.50px"));
```

Output:

```text
99.5
```

### Number vs parseInt vs parseFloat

```javascript
console.log(Number("100px"));

console.log(parseInt("100px"));

console.log(parseFloat("100.50px"));
```

Output:

```text
NaN
100
100.5
```

### Comparison

| Function | Behaviour |
|---|---|
| `Number()` | Converts the entire input according to numeric conversion rules |
| `parseInt()` | Parses an integer from the beginning |
| `parseFloat()` | Parses a decimal-capable number from the beginning |

⚠️ Important:

These functions do not replace proper input validation.

For example:

```javascript
parseInt("85marks");
```

Returns:

```text
85
```

That may not be desirable when validating examination marks.

---

# ➕ 8. Arithmetic Operators

Arithmetic operators perform mathematical calculations.

JavaScript provides the following operators.

| Operator | Name | Example | Result |
|---|---|---|---|
| `+` | Addition | `10 + 5` | `15` |
| `-` | Subtraction | `10 - 5` | `5` |
| `*` | Multiplication | `10 * 5` | `50` |
| `/` | Division | `10 / 5` | `2` |
| `%` | Remainder | `10 % 3` | `1` |
| `**` | Exponentiation | `2 ** 3` | `8` |

## 8.1 Addition

```javascript
let a = 10;
let b = 20;

console.log(a + b);
```

Output:

```text
30
```

## 8.2 Subtraction

```javascript
console.log(20 - 10);
```

Output:

```text
10
```

## 8.3 Multiplication

```javascript
console.log(10 * 5);
```

Output:

```text
50
```

## 8.4 Division

```javascript
console.log(20 / 5);
```

Output:

```text
4
```

JavaScript's ordinary Number division can produce decimal values.

```javascript
console.log(10 / 3);
```

Output:

```text
3.3333333333333335
```

## 8.5 Modulus / Remainder

The `%` operator returns the remainder after division.

```javascript
console.log(10 % 3);
```

Output:

```text
1
```

Dry run:

```text
10 ÷ 3

3 × 3 = 9

10 - 9 = 1

Remainder = 1
```

### Practical Use: Even and Odd

```javascript
let number = 10;

console.log(number % 2);
```

Output:

```text
0
```

If a number divided by 2 has remainder 0, it is even.

Example:

```javascript
let number = 7;

if (number % 2 === 0) {
    console.log("Even");
} else {
    console.log("Odd");
}
```

Output:

```text
Odd
```

## 8.6 Exponentiation

```javascript
console.log(2 ** 3);
```

Output:

```text
8
```

Because:

```text
2 × 2 × 2 = 8
```

---

# 🔁 9. Increment and Decrement Operators

These operators increase or decrease a numeric value by one.

## 9.1 Increment (++)

```javascript
let count = 5;

count++;

console.log(count);
```

Output:

```text
6
```

This is equivalent to:

```javascript
count = count + 1;
```

## 9.2 Decrement (--)

```javascript
let count = 5;

count--;

console.log(count);
```

Output:

```text
4
```

## 9.3 Prefix and Postfix

This is an important interview topic.

### Postfix Increment

```javascript
let a = 5;

let result = a++;

console.log(result);
console.log(a);
```

Output:

```text
5
6
```

Why?

1. The old value of `a` is used in the expression.
2. Then `a` is incremented.

### Prefix Increment

```javascript
let a = 5;

let result = ++a;

console.log(result);
console.log(a);
```

Output:

```text
6
6
```

Why?

1. `a` is incremented first.
2. The updated value is used in the expression.

### Comparison

| Postfix | Prefix |
|---|---|
| `a++` | `++a` |
| Uses old value in the expression | Uses updated value |
| Increments afterward | Increments before producing the expression value |

---

# 📝 10. Assignment Operators

Assignment operators assign values to variables.

## 10.1 Basic Assignment

```javascript
let age = 20;
```

The `=` operator assigns the value.

## 10.2 Addition Assignment

```javascript
let number = 10;

number += 5;

console.log(number);
```

Output:

```text
15
```

Equivalent to:

```javascript
number = number + 5;
```

## 10.3 Other Assignment Operators

| Operator | Example | Equivalent |
|---|---|---|
| `+=` | `x += 5` | `x = x + 5` |
| `-=` | `x -= 5` | `x = x - 5` |
| `*=` | `x *= 5` | `x = x * 5` |
| `/=` | `x /= 5` | `x = x / 5` |
| `%=` | `x %= 5` | `x = x % 5` |
| `**=` | `x **= 2` | `x = x ** 2` |

Example:

```javascript
let score = 100;

score += 20;

score -= 10;

score *= 2;

console.log(score);
```

Dry run:

| Step | Operation | Value |
|---|---|---:|
| 1 | Initial value | 100 |
| 2 | `score += 20` | 120 |
| 3 | `score -= 10` | 110 |
| 4 | `score *= 2` | 220 |

Output:

```text
220
```

---

# ⚖️ 11. Comparison Operators

Comparison operators compare two values.

They generally produce a Boolean result.

| Operator | Meaning | Example |
|---|---|---|
| `==` | Loose equality | `5 == "5"` |
| `===` | Strict equality | `5 === "5"` |
| `!=` | Loose inequality | `5 != "6"` |
| `!==` | Strict inequality | `5 !== "5"` |
| `>` | Greater than | `10 > 5` |
| `<` | Less than | `5 < 10` |
| `>=` | Greater than or equal | `10 >= 10` |
| `<=` | Less than or equal | `5 <= 10` |

Example:

```javascript
console.log(10 > 5);

console.log(10 < 5);

console.log(10 === 10);
```

Output:

```text
true
false
true
```

---

# 🔥 12. == vs === — Loose and Strict Equality

This is one of the most important JavaScript concepts.

## 12.1 Loose Equality (==)

The `==` operator compares values after applying the language's equality-conversion rules.

Example:

```javascript
console.log(5 == "5");
```

Output:

```text
true
```

Why?

Because JavaScript converts values according to the abstract equality algorithm.

In this case, the string `"5"` is converted to a number for comparison.

Conceptually:

```javascript
5 == 5
```

Result:

```text
true
```

## 12.2 Strict Equality (===)

The `===` operator compares values without performing type coercion.

Example:

```javascript
console.log(5 === "5");
```

Output:

```text
false
```

Why?

Because:

- First value is a Number.
- Second value is a String.

Their types differ.

## 12.3 Comparison Table

| Expression | Result | Reason |
|---|---|---|
| `5 == "5"` | `true` | Coercion occurs |
| `5 === "5"` | `false` | Different types |
| `10 === 10` | `true` | Same type and value |
| `true == 1` | `true` | Boolean conversion rules |
| `true === 1` | `false` | Different types |
| `null == undefined` | `true` | Special equality rule |
| `null === undefined` | `false` | Different types |

### Professional Recommendation

Prefer:

```javascript
===
!==
```

over:

```javascript
==
!=
```

Strict equality makes comparisons more predictable.

⚠️ Important:

Strict equality does not perform deep object comparison.

```javascript
console.log({} === {});
```

Output:

```text
false
```

The two objects are different objects.

---

# 🧠 13. Logical Operators

Logical operators combine or invert Boolean-like conditions.

JavaScript provides three major logical operators:

1. AND `&&`
2. OR `||`
3. NOT `!`

## 13.1 Logical AND (&&)

AND returns a truthy value only when both operands are truthy.

Example:

```javascript
let age = 20;

let hasID = true;

console.log(age >= 18 && hasID);
```

Output:

```text
true
```

Both conditions are true.

### Truth Table

| A | B | A && B |
|---|---|---|
| true | true | true |
| true | false | false |
| false | true | false |
| false | false | false |

## 13.2 Logical OR (||)

OR returns a truthy value if at least one operand is truthy.

Example:

```javascript
let hasEmail = false;

let hasPhone = true;

console.log(hasEmail || hasPhone);
```

Output:

```text
true
```

### Truth Table

| A | B | A \|\| B |
|---|---|---|
| true | true | true |
| true | false | true |
| false | true | true |
| false | false | false |

## 13.3 Logical NOT (!)

NOT reverses truthiness.

Example:

```javascript
let isLoggedIn = true;

console.log(!isLoggedIn);
```

Output:

```text
false
```

### Truth Table

| A | !A |
|---|---|
| true | false |
| false | true |

---

# ⚡ 14. Short-Circuit Evaluation

JavaScript's logical operators do not always return Boolean values.

They return one of their operands.

This is an important distinction.

## 14.1 AND Short-Circuit

```javascript
console.log(0 && "Hello");
```

Output:

```text
0
```

Why?

`0` is falsy.

JavaScript does not need to evaluate the second operand to determine the result.

The expression returns the first falsy operand.

## 14.2 OR Short-Circuit

```javascript
console.log("Aman" || "Guest");
```

Output:

```text
Aman
```

Why?

`"Aman"` is truthy.

JavaScript returns the first truthy operand.

### More Examples

```javascript
console.log("" || "Default");
```

Output:

```text
Default
```

```javascript
console.log("Hello" && "World");
```

Output:

```text
World
```

### Practical Example

```javascript
let username = "";

let displayName = username || "Guest";

console.log(displayName);
```

Output:

```text
Guest
```

The default value is used because the empty string is falsy.

⚠️ Remember: `||` treats valid values such as `0` and `""` as falsy. When you only want a fallback for `null` or `undefined`, consider the nullish coalescing operator `??`.

---

# 🧊 15. Truthy and Falsy Values

JavaScript converts values into Boolean contexts.

Some values behave as false.

They are called **Falsy Values**.

Most other values are truthy.

## 15.1 Falsy Values

The complete set of JavaScript falsy values is:

| Value | Meaning |
|---|---|
| `false` | Boolean false |
| `0` | Positive zero |
| `-0` | Negative zero |
| `0n` | BigInt zero |
| `""` | Empty string |
| `null` | Null value |
| `undefined` | Undefined value |
| `NaN` | Not-a-Number |

Example:

```javascript
console.log(Boolean(0));

console.log(Boolean(""));

console.log(Boolean(null));

console.log(Boolean(undefined));
```

Output:

```text
false
false
false
false
```

## 15.2 Truthy Values

Examples:

```javascript
console.log(Boolean(10));

console.log(Boolean("Hello"));

console.log(Boolean([]));

console.log(Boolean({}));

console.log(Boolean("0"));
```

Output:

```text
true
true
true
true
true
```

### Important JavaScript Surprise

Empty arrays and empty objects are truthy.

```javascript
if ([]) {
    console.log("Array is truthy");
}

if ({}) {
    console.log("Object is truthy");
}
```

Output:

```text
Array is truthy
Object is truthy
```

### Why Is This Important?

Imagine a login system.

```javascript
let username = "";

if (username) {
    console.log("Username available");
} else {
    console.log("Username missing");
}
```

Output:

```text
Username missing
```

This can be useful for basic validation, although production validation needs more careful rules.

---

# 🧮 16. Operator Precedence

When an expression contains multiple operators, JavaScript needs rules to determine the evaluation order.

These rules are called **Operator Precedence**.

Example:

```javascript
let result = 10 + 5 * 2;

console.log(result);
```

Output:

```text
20
```

Why?

Multiplication has higher precedence than addition.

Execution:

```text
10 + (5 × 2)

10 + 10

20
```

## 16.1 Common Operator Precedence

| Operator | Category | Relative Precedence |
|---|---|---|
| `()` | Grouping | Highest in ordinary expressions |
| `++`, `--` | Increment/decrement | High |
| `**` | Exponentiation | High |
| `*`, `/`, `%` | Multiplication | Above addition |
| `+`, `-` | Addition | Below multiplication |
| `<`, `>`, `<=`, `>=` | Relational | Lower |
| `===`, `!==` | Equality | Lower |
| `&&` | Logical AND | Above OR |
| `||` | Logical OR | Lower |
| `??` | Nullish coalescing | Similar precedence level to OR |
| `?:` | Conditional | Lower |
| `=`, `+=` | Assignment | Very low |

This is a simplified list, not the complete JavaScript precedence table.

### Example

```javascript
let result = 10 + 5 * 2 - 4;

console.log(result);
```

Dry run:

```text
10 + 10 - 4

20 - 4

16
```

Output:

```text
16
```

## 16.2 Parentheses

Parentheses allow you to control grouping.

```javascript
let result = (10 + 5) * 2;

console.log(result);
```

Output:

```text
30
```

Without parentheses:

```javascript
10 + 5 * 2
```

Output:

```text
20
```

💡 Professional tip: Use parentheses when they make complex expressions easier to understand, even if operator precedence already determines the result.

---

# 🔁 17. Associativity

Precedence determines which operator binds more tightly.

Associativity determines grouping when operators have the same precedence.

### Example: Left-to-Right Associativity

```javascript
let result = 20 - 5 - 3;

console.log(result);
```

Output:

```text
12
```

Grouping:

```text
(20 - 5) - 3

15 - 3

12
```

### Example: Right-to-Left Associativity

Assignment operators associate from right to left.

```javascript
let a, b, c;

a = b = c = 10;

console.log(a, b, c);
```

Output:

```text
10 10 10
```

Conceptually:

```javascript
a = (b = (c = 10));
```

---

# 🧩 18. Nullish Coalescing Operator (??)

The nullish coalescing operator returns the right-hand value only when the left-hand value is `null` or `undefined`.

Example:

```javascript
let username = null;

let displayName = username ?? "Guest";

console.log(displayName);
```

Output:

```text
Guest
```

### Difference Between || and ??

Consider:

```javascript
let age = 0;

console.log(age || 18);

console.log(age ?? 18);
```

Output:

```text
18
0
```

Why?

- `||` uses the right side when the left side is falsy.
- `??` uses the right side only when the left side is `null` or `undefined`.

### Comparison

| Value | `value || 18` | `value ?? 18` |
|---|---|---|
| `0` | `18` | `0` |
| `""` | `18` | `""` |
| `false` | `18` | `false` |
| `null` | `18` | `18` |
| `undefined` | `18` | `18` |
| `20` | `20` | `20` |

This is especially useful when zero, false or an empty string are valid values.

⚠️ JavaScript does not allow unparenthesized mixing of `??` with `&&` or `||`.

For example, this is invalid:

```javascript
let result = a || b ?? c;
```

Use explicit grouping:

```javascript
let result = (a || b) ?? c;
```

---

# 🧪 19. Practical Lab — Student Result Calculator

Now let's apply the concepts to a realistic application.

## Project: Student Marks Calculator

### Requirements

- Store student name.
- Accept marks as strings.
- Convert marks into numbers.
- Calculate total.
- Calculate average.
- Determine whether the student passed.

### Implementation

```javascript
"use strict";

const studentName = "Aman";

const physics = Number("85");

const mathematics = Number("90");

const programming = Number("95");

const total = physics + mathematics + programming;

const average = total / 3;

const isPassed = average >= 40;

console.log("===== STUDENT RESULT =====");

console.log("Name:", studentName);

console.log("Total Marks:", total);

console.log("Average:", average);

console.log("Passed:", isPassed);

console.log("==========================");
```

### Expected Output

```text
===== STUDENT RESULT =====
Name: Aman
Total Marks: 270
Average: 90
Passed: true
==========================
```

### Concepts Used

| Concept | Application |
|---|---|
| `const` | Fixed student information |
| `Number()` | Convert string marks |
| `+` | Calculate total |
| `/` | Calculate average |
| `>=` | Compare passing criteria |
| Boolean | Store pass/fail result |
| `console.log()` | Display information |

## Lab 2: Input Validation

Now let's handle invalid data.

```javascript
"use strict";

function validateMarks(input) {
    if (input.trim() === "") {
        return "Marks cannot be empty";
    }

    const marks = Number(input);

    if (!Number.isFinite(marks)) {
        return "Invalid marks";
    }

    if (marks < 0 || marks > 100) {
        return "Marks must be between 0 and 100";
    }

    return "Valid marks";
}

console.log(validateMarks("85"));

console.log(validateMarks("abc"));

console.log(validateMarks(""));

console.log(validateMarks("120"));
```

Output:

```text
Valid marks
Invalid marks
Marks cannot be empty
Marks must be between 0 and 100
```

💡 Engineering lesson: Conversion and validation are two different responsibilities.

A value being convertible does not automatically mean it is valid for your application.

---

# 🏢 20. Hypothetical Industry Reality Check

## Scenario: Incorrect Product Prices in an E-Commerce Application

Imagine a development team is building an online shopping application.

The application receives product prices from an API.

A developer writes:

```javascript
const price = "500";

const quantity = 2;

const total = price + quantity;

console.log(total);
```

Output:

```text
5002
```

### 🚨 Production Problem

The customer expects to pay:

```text
1000
```

But the application calculates:

```text
5002
```

### 🔍 Root Cause

The price is a string.

The `+` operator performs string concatenation when one operand is a string and the other is converted to a string.

### 🛠️ Correct Implementation

```javascript
const price = Number("500");

const quantity = 2;

const total = price * quantity;

console.log(total);
```

Output:

```text
1000
```

### 🧪 Testing Strategy

Test multiple cases:

| Price | Quantity | Expected Total |
|---|---:|---:|
| `"500"` | 2 | 1000 |
| `"100"` | 5 | 500 |
| `"0"` | 3 | 0 |
| `"abc"` | 2 | Reject invalid price |
| `""` | 2 | Reject empty price |

### Engineering Improvements

A production implementation should:

1. Validate incoming API data.
2. Reject invalid numeric values.
3. Check price and quantity boundaries.
4. Avoid floating-point precision mistakes in financial calculations.
5. Use a suitable decimal or integer-minor-unit strategy for currency.
6. Add automated tests.

### Career Connection

Understanding type coercion is valuable when working with:

- Payment systems.
- REST APIs.
- E-commerce applications.
- Database records.
- Form validation.
- Financial calculations.

⚠️ This is a hypothetical engineering scenario, not a report of an actual production incident.

---

# 🐛 21. Common JavaScript Mistakes

## Mistake 1: Using == Everywhere

❌

```javascript
if (age == "20") {
    console.log("Matched");
}
```

✅ Prefer:

```javascript
if (age === 20) {
    console.log("Matched");
}
```

Make sure the value has the expected type.

## Mistake 2: Confusing + with Numeric Addition

```javascript
console.log("10" + 5);
```

Output:

```text
105
```

Use explicit conversion when numeric addition is intended.

```javascript
console.log(Number("10") + 5);
```

Output:

```text
15
```

## Mistake 3: Assuming Empty Arrays Are Falsy

```javascript
if ([]) {
    console.log("Executed");
}
```

Output:

```text
Executed
```

Empty arrays are truthy.

## Mistake 4: Using || When Zero Is Valid

❌

```javascript
let score = 0;

let finalScore = score || 100;
```

Result:

```text
100
```

✅

```javascript
let finalScore = score ?? 100;
```

Result:

```text
0
```

## Mistake 5: Ignoring NaN

```javascript
let marks = Number("hello");

console.log(marks);
```

Output:

```text
NaN
```

Use:

```javascript
Number.isNaN(marks);
```

to check whether a value is `NaN`.

For validating numeric input, `Number.isFinite()` is often useful.

---

# 🎓 22. AKTU Examination Preparation

## 2-Mark Questions

1. Define type conversion.
2. What is type coercion?
3. What is the purpose of `Number()`?
4. Define the modulus operator.
5. Differentiate between `==` and `===`.
6. What are truthy and falsy values?
7. What is operator precedence?
8. What is the nullish coalescing operator?

## 5-Mark Questions

1. Explain explicit and implicit type conversion with examples.
2. Explain `Number()`, `String()` and `Boolean()`.
3. Explain arithmetic and assignment operators.
4. Differentiate between loose and strict equality.
5. Explain logical operators with truth tables.
6. Explain prefix and postfix increment operators.
7. Explain truthy and falsy values.
8. Explain operator precedence and associativity.

## 10-Mark Questions

1. Explain different types of operators in JavaScript with suitable examples.
2. Explain type conversion and type coercion in JavaScript.
3. Explain comparison and logical operators with suitable examples.
4. Explain operator precedence and associativity with examples.
5. Explain truthy and falsy values and demonstrate their use in conditional expressions.

### 📝 Exam Answer Strategy

For operator questions:

- Define the operator.
- Explain its purpose.
- Write syntax.
- Provide an example.
- Show the output.
- Include a comparison or truth table when appropriate.

For `==` vs `===`, always provide an example demonstrating type coercion.

---

# 💼 23. Interview Preparation

### Q1. What is type coercion?

Type coercion is the automatic conversion of a value from one type to another during JavaScript expression evaluation.

### Q2. What is the difference between Number() and parseInt()?

`Number()` attempts to convert the entire value into a number, whereas `parseInt()` parses an integer from the beginning of a string.

### Q3. What is the difference between == and ===?

`==` performs loose equality comparison with possible type conversion. `===` performs strict equality comparison without type coercion.

### Q4. What are falsy values?

Falsy values are values that convert to false in Boolean contexts.

They include:

`false`, `0`, `-0`, `0n`, `""`, `null`, `undefined` and `NaN`.

### Q5. What is short-circuit evaluation?

Short-circuit evaluation means JavaScript stops evaluating a logical expression once its result can be determined.

### Q6. What is the difference between || and ???

`||` uses the right operand when the left operand is falsy.

`??` uses the right operand only when the left operand is `null` or `undefined`.

### Q7. What is the difference between prefix and postfix increment?

Prefix increments before producing the expression value. Postfix produces the old value and then increments.

### Q8. What does NaN mean?

NaN means Not-a-Number. It is a special value of the JavaScript Number type.

---

# 🧠 24. Knowledge Check — Your Turn!

Now let's test your understanding.

Do not execute the code immediately. First predict the output. 😎

## Challenge 1 — Type Coercion

```javascript
console.log("10" + 5);

console.log("10" - 5);

console.log("10" * 5);

console.log("10" / 5);
```

Predict all four outputs.

Explain why addition behaves differently.

## Challenge 2 — Equality

```javascript
console.log(0 == false);

console.log(0 === false);

console.log(null == undefined);

console.log(null === undefined);
```

Explain each result.

## Challenge 3 — Truthy and Falsy

Which of these values are truthy?

```javascript
Boolean("");

Boolean("0");

Boolean(0);

Boolean([]);

Boolean({});

Boolean("false");

Boolean(null);
```

## Challenge 4 — Prefix and Postfix

```javascript
let a = 5;

let b = a++;

let c = ++a;

console.log(a);

console.log(b);

console.log(c);
```

Predict all three values.

## Challenge 5 — Operator Precedence

```javascript
let result = 10 + 5 * 2 ** 2;

console.log(result);
```

Explain the evaluation order.

## Challenge 6 — Nullish Coalescing

```javascript
let score = 0;

console.log(score || 50);

console.log(score ?? 50);
```

Why are the outputs different?

## Challenge 7 — Engineering Challenge

Build a simple shopping cart calculator.

Requirements:

- Store product name.
- Store price as a string.
- Convert price into a number.
- Store quantity.
- Calculate total price.
- Validate invalid price values.
- Display the final bill.

Example:

```text
===== SHOPPING BILL =====
Product: Keyboard
Price: 500
Quantity: 2
Total: 1000
=========================
```

Do not hardcode the final total. Calculate it using JavaScript operators.

---

# 🏆 25. Difficulty Levels

| Level | Challenge | Skills Tested |
|---|---|---|
| 🟢 Beginner | Convert strings into numbers | Type conversion |
| 🟡 Intermediate | Predict complex coercion expressions | JavaScript evaluation |
| 🔴 Engineering Challenge | Build a validated shopping cart | Input validation and arithmetic |

---

# ✅ 26. Chapter Completion Checklist

- [ ] I understand type conversion.
- [ ] I understand type coercion.
- [ ] I can use `Number()`.
- [ ] I can use `String()`.
- [ ] I can use `Boolean()`.
- [ ] I understand `parseInt()` and `parseFloat()`.
- [ ] I can use arithmetic operators.
- [ ] I understand prefix and postfix.
- [ ] I can use assignment operators.
- [ ] I understand comparison operators.
- [ ] I can differentiate `==` and `===`.
- [ ] I understand logical operators.
- [ ] I understand short-circuit evaluation.
- [ ] I know JavaScript's falsy values.
- [ ] I understand operator precedence.
- [ ] I understand associativity.
- [ ] I can use `??`.
- [ ] I completed the practical exercises.
- [ ] I attempted the knowledge check.

---

# 🚀 27. What's Next?

## CHAPTER 07 — Conditional Statements & Decision Making

Now that we understand values and operators, we'll learn how programs make decisions.

Topics:

- `if` statement.
- `if-else`.
- `else-if` ladder.
- Nested conditions.
- `switch` statement.
- Ternary operator.
- Conditional logic.
- Truthy/falsy conditions.
- Input validation.
- Real-world decision-making systems.

🔥 **Internship Day 07:** Building application logic that makes decisions based on data.

---

> 💡 **Final Engineering Advice**
>
> JavaScript is powerful because it is flexible. But flexibility without understanding can create unexpected behaviour.
>
> Never blindly trust type coercion. Understand the input, validate the data and make your operations explicit.
>
> That's the difference between code that merely runs and code that behaves correctly. 🚀
