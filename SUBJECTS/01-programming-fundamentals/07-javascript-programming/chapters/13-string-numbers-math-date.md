# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🔤 CHAPTER 13 — Strings, Numbers, Math & Date

> 🎯 **Internship Day 13:** Learning to process text, perform numerical calculations and handle dates and timestamps in JavaScript applications.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand strings and how JavaScript represents text.
- Create strings using different approaches.
- Understand string indexing and length.
- Use common string methods.
- Extract and search text.
- Replace text inside strings.
- Understand template literals.
- Understand string immutability.
- Convert values into numbers and strings.
- Understand JavaScript's Number type.
- Handle floating-point precision.
- Use the Math object.
- Generate random numbers.
- Create and manipulate dates.
- Format dates and timestamps.
- Understand common date and number-handling errors.
- Build practical data-processing applications.

💡 **Engineering objective:** Learn to handle text, numerical data and time correctly—the three things almost every software application processes.

---

# 🔤 PART 1 — STRINGS

# 🧠 2. What Is a String?

Imagine you're developing a student registration application.

You need to store:

- Student name.
- Email address.
- College name.
- Branch.
- Address.

These values represent text.

JavaScript uses strings to represent textual data.

### 📖 Definition

A string is a sequence of characters used to represent textual information.

In simple words:

🧠 A string is text enclosed in quotation marks.

### Example

```javascript
const name = "Aman";

const college = "ABC University";

const branch = "Computer Science";
```

### Displaying Strings

```javascript
console.log(name);

console.log(college);

console.log(branch);
```

Output:

```text
Aman
ABC University
Computer Science
```

---

# 🏗️ 3. Creating Strings

JavaScript provides three common ways to create string literals.

## 3.1 Single Quotes

```javascript
const name = 'Aman';

console.log(name);
```

## 3.2 Double Quotes

```javascript
const name = "Aman";

console.log(name);
```

## 3.3 Backticks — Template Literals

```javascript
const name = `Aman`;

console.log(name);
```

All three create strings.

### Comparison

| Syntax | Example |
|---|---|
| Single quotes | `'Hello'` |
| Double quotes | `"Hello"` |
| Backticks | `` `Hello` `` |

### Important

Single quotes and double quotes are interchangeable for ordinary string literals.

Backticks provide additional capabilities, including:

- String interpolation.
- Multiline strings.
- Embedded expressions.

We'll study these in Section 9.

---

# 🔢 4. String Indexing

Like arrays, strings use zero-based indexing.

Consider:

```javascript
const language = "JAVASCRIPT";
```

Visual representation:

```text
Character:  J  A  V  A  S  C  R  I  P  T
Index:      0  1  2  3  4  5  6  7  8  9
```

### Accessing Characters

```javascript
console.log(language[0]);

console.log(language[4]);

console.log(language[9]);
```

Output:

```text
J
S
T
```

### Using charAt()

```javascript
console.log(language.charAt(0));

console.log(language.charAt(4));
```

Output:

```text
J
S
```

### Difference Between [] and charAt()

```javascript
const text = "HELLO";

console.log(text[10]);

console.log(text.charAt(10));
```

Output:

```text
undefined

""
```

An out-of-range bracket access returns `undefined`, while `charAt()` returns an empty string.

💡 Remember: String indexing starts at zero.

---

# 📏 5. String Length

JavaScript provides the `length` property.

Example:

```javascript
const message = "Hello World";

console.log(message.length);
```

Output:

```text
11
```

### Syntax

```javascript
stringName.length
```

### Important Detail

Spaces are also counted.

```javascript
const name = "Aman Singh";

console.log(name.length);
```

Output:

```text
10
```

The space between `Aman` and `Singh` counts as one UTF-16 code unit.

⚠️ Advanced detail: JavaScript string length counts UTF-16 code units, not necessarily user-perceived characters.

For example:

```javascript
console.log("😀".length);
```

Output:

```text
2
```

The emoji occupies two UTF-16 code units.

We'll revisit Unicode considerations when working with real-world text processing.

---

# 🔗 6. String Concatenation

Concatenation means joining strings together.

### Using the + Operator

```javascript
const firstName = "Aman";

const lastName = "Singh";

const fullName = firstName + " " + lastName;

console.log(fullName);
```

Output:

```text
Aman Singh
```

### Multiple Strings

```javascript
const first = "JavaScript";

const second = "is";

const third = "powerful";

console.log(first + " " + second + " " + third);
```

Output:

```text
JavaScript is powerful
```

### Using +=

```javascript
let message = "Hello";

message += " Aman";

console.log(message);
```

Output:

```text
Hello Aman
```

### Important

The `+` operator can perform both addition and string concatenation.

```javascript
console.log(10 + 20);

console.log("10" + 20);
```

Output:

```text
30

1020
```

Why?

- `10 + 20` performs numerical addition.
- `"10" + 20` performs string concatenation.

This is related to type coercion, which we studied in Chapter 06.

---

# 🛠️ 7. Important String Methods

JavaScript provides many built-in string methods.

Let's understand the most useful ones.

## 7.1 toUpperCase()

Converts a string to uppercase.

```javascript
const name = "aman";

console.log(name.toUpperCase());
```

Output:

```text
AMAN
```

## 7.2 toLowerCase()

Converts a string to lowercase.

```javascript
const language = "JAVASCRIPT";

console.log(language.toLowerCase());
```

Output:

```text
javascript
```

## 7.3 trim()

Removes whitespace from the beginning and end of a string.

```javascript
const email = "   aman@example.com   ";

console.log(email.trim());
```

Output:

```text
aman@example.com
```

### Important

`trim()` does not remove whitespace from the middle.

```javascript
const text = "Hello World";

console.log(text.trim());
```

Output:

```text
Hello World
```

## 7.4 trimStart()

Removes whitespace from the beginning.

```javascript
const text = "   Hello";

console.log(text.trimStart());
```

Output:

```text
Hello
```

## 7.5 trimEnd()

Removes whitespace from the end.

```javascript
const text = "Hello   ";

console.log(text.trimEnd());
```

Output:

```text
Hello
```

## 7.6 includes()

Checks whether a string contains a particular substring.

```javascript
const message = "JavaScript Programming";

console.log(message.includes("JavaScript"));

console.log(message.includes("Python"));
```

Output:

```text
true
false
```

## 7.7 startsWith()

Checks whether a string begins with a particular substring.

```javascript
const website = "https://example.com";

console.log(website.startsWith("https"));
```

Output:

```text
true
```

## 7.8 endsWith()

Checks whether a string ends with a particular substring.

```javascript
const filename = "notes.pdf";

console.log(filename.endsWith(".pdf"));
```

Output:

```text
true
```

### Summary

| Method | Purpose |
|---|---|
| `toUpperCase()` | Convert to uppercase |
| `toLowerCase()` | Convert to lowercase |
| `trim()` | Remove surrounding whitespace |
| `trimStart()` | Remove leading whitespace |
| `trimEnd()` | Remove trailing whitespace |
| `includes()` | Check substring existence |
| `startsWith()` | Check beginning |
| `endsWith()` | Check ending |

---

# ✂️ 8. Extracting Parts of a String

Sometimes we need only a portion of a string.

JavaScript provides several methods.

## 8.1 slice()

Extracts a portion of a string.

Syntax:

```javascript
string.slice(start, end);
```

Remember:

- Start index is included.
- End index is excluded.

Example:

```javascript
const language = "JavaScript";

console.log(language.slice(0, 4));

console.log(language.slice(4, 10));
```

Output:

```text
Java
Script
```

### Negative Index

```javascript
const text = "JavaScript";

console.log(text.slice(-6));
```

Output:

```text
Script
```

Negative indexes count from the end.

## 8.2 substring()

Extracts a portion of a string.

```javascript
const text = "JavaScript";

console.log(text.substring(0, 4));
```

Output:

```text
Java
```

Important differences:

- Negative arguments are treated as zero.
- If start is greater than end, the arguments are swapped.

## 8.3 Difference Between slice() and substring()

| Feature | slice() | substring() |
|---|---|---|
| Negative indexes | Supported | Treated as zero |
| Start greater than end | Usually returns empty result | Swaps positions |
| Extracts substring | Yes | Yes |

## 8.4 split()

Splits a string into an array.

Example:

```javascript
const sentence = "JavaScript is powerful";

const words = sentence.split(" ");

console.log(words);
```

Output:

```text
["JavaScript", "is", "powerful"]
```

### Splitting by Comma

```javascript
const data = "Aman,Rahul,Sneha";

const names = data.split(",");

console.log(names);
```

Output:

```text
["Aman", "Rahul", "Sneha"]
```

### Splitting into Individual UTF-16 Code Units

```javascript
const text = "HELLO";

console.log(text.split(""));
```

Output:

```text
["H", "E", "L", "L", "O"]
```

For complex Unicode text, `split("")` may separate surrogate pairs incorrectly. Use appropriate Unicode-aware techniques when processing user-perceived characters.

---

# 🔄 9. Replacing String Content

JavaScript provides methods to replace parts of a string.

## 9.1 replace()

Replaces the first matching occurrence when using a string search value.

```javascript
const message = "I like Java. Java is useful.";

const result = message.replace("Java", "JavaScript");

console.log(result);
```

Output:

```text
I like JavaScript. Java is useful.
```

Only the first occurrence is replaced.

## 9.2 replaceAll()

Replaces all matching occurrences.

```javascript
const message = "Java is useful. Java is powerful.";

const result = message.replaceAll("Java", "JavaScript");

console.log(result);
```

Output:

```text
JavaScript is useful. JavaScript is powerful.
```

## 9.3 replace() with Regular Expressions

A global regular expression can replace multiple matches.

```javascript
const message = "Java is useful. Java is powerful.";

const result = message.replace(/Java/g, "JavaScript");

console.log(result);
```

Output:

```text
JavaScript is useful. JavaScript is powerful.
```

Regular expressions are useful for advanced text searching and validation.

We'll explore them further in later practical work.

---

# 🧵 10. Template Literals

Template literals are one of the most useful modern JavaScript features.

They use backticks.

Example:

```javascript
const name = "Aman";

const message = `Hello ${name}`;

console.log(message);
```

Output:

```text
Hello Aman
```

### Syntax

```javascript
`Text ${expression}`
```

Expressions inside `${}` are evaluated.

### Example: Calculations

```javascript
const a = 10;

const b = 20;

console.log(`Sum = ${a + b}`);
```

Output:

```text
Sum = 30
```

### Example: Student Information

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

const message = `
Student Name: ${student.name}
Age: ${student.age}
Branch: ${student.branch}
`;

console.log(message);
```

Output:

```text
Student Name: Aman
Age: 20
Branch: CSE
```

### Multiline Strings

Without template literals:

```javascript
const message = "Hello\nWelcome to JavaScript\nLet's learn programming";
```

With template literals:

```javascript
const message = `
Hello
Welcome to JavaScript
Let's learn programming
`;
```

Both represent multiline text.

### Why Are Template Literals Useful?

- Dynamic messages.
- HTML generation.
- Logging.
- API request construction.
- Error messages.
- Readable string formatting.

💡 In professional applications, template literals are frequently used for dynamic text generation.

---

# 🔒 11. String Immutability

Strings in JavaScript are immutable.

### 📖 Definition

Immutability means that the original string cannot be changed after it has been created.

Example:

```javascript
let message = "Hello";

message[0] = "Y";

console.log(message);
```

Output:

```text
Hello
```

The original string remains unchanged.

### But What About Reassignment?

```javascript
let message = "Hello";

message = "Welcome";

console.log(message);
```

Output:

```text
Welcome
```

This does not modify the original string.

It assigns a new string value to the variable.

### Using String Methods

```javascript
const name = "aman";

const result = name.toUpperCase();

console.log(name);

console.log(result);
```

Output:

```text
aman
AMAN
```

The original string remains unchanged.

💡 Remember:

- Strings are immutable.
- String methods return new strings.
- Reassigning a variable is different from modifying a string.

---

# 🧪 12. Practical Lab — Username Formatter

Let's build a simple username formatter.

### Requirements

- Remove unnecessary surrounding whitespace.
- Convert the username to lowercase.
- Reject empty usernames.
- Return the formatted username.

### Implementation

```javascript
function formatUsername(username) {

    if (typeof username !== "string") {

        return "Username must be a string.";

    }

    const formatted = username.trim().toLowerCase();

    if (formatted.length === 0) {

        return "Username cannot be empty.";

    }

    return formatted;

}

console.log(formatUsername("  AMAN  "));

console.log(formatUsername("Rahul"));

console.log(formatUsername("     "));
```

Output:

```text
aman
rahul
Username cannot be empty.
```

### Engineering Concepts

- Input validation.
- String methods.
- Type checking.
- Reusable functions.

---

# 🔢 PART 2 — NUMBERS AND MATH

# 🧠 13. Understanding Numbers in JavaScript

JavaScript provides a single primary numeric type called `Number`.

It represents:

- Integers.
- Floating-point values.
- Negative numbers.
- Decimal values.
- Special numeric values.

Example:

```javascript
const age = 20;

const price = 25000.50;

const temperature = -5;

const percentage = 85.75;
```

### Checking the Type

```javascript
console.log(typeof age);

console.log(typeof price);
```

Output:

```text
number
number
```

### Important

Unlike some other programming languages, JavaScript does not have separate ordinary numeric types such as `int`, `float` and `double`.

Its standard `Number` type uses IEEE 754 double-precision floating-point representation.

---

# 🔍 14. Integer and Floating-Point Numbers

### Integer-Like Values

```javascript
const a = 10;

const b = 200;

const c = -50;
```

### Floating-Point Values

```javascript
const price = 99.99;

const percentage = 85.75;

const temperature = 36.5;
```

Both are JavaScript numbers.

```javascript
console.log(typeof 10);

console.log(typeof 10.5);
```

Output:

```text
number
number
```

---

# ⚠️ 15. Floating-Point Precision

This is one of the most important numerical concepts in JavaScript.

Consider:

```javascript
console.log(0.1 + 0.2);
```

Expected mathematical result:

```text
0.3
```

Actual JavaScript output:

```text
0.30000000000000004
```

Why?

JavaScript's `Number` type uses binary floating-point representation.

Some decimal fractions cannot be represented exactly in binary floating-point.

### Understanding the Problem

Computers represent numbers using binary digits.

Some decimal values require repeating binary fractions.

Therefore, tiny rounding errors can occur.

### Practical Solution: toFixed()

```javascript
const result = 0.1 + 0.2;

console.log(result.toFixed(2));
```

Output:

```text
0.30
```

Important:

`toFixed()` returns a string.

```javascript
console.log(typeof result.toFixed(2));
```

Output:

```text
string
```

### Converting Back to Number

```javascript
const formatted = Number(result.toFixed(2));

console.log(formatted);

console.log(typeof formatted);
```

Output:

```text
0.3
number
```

### Better Comparison Strategy

Avoid relying on exact equality for arbitrary floating-point calculations.

Example:

```javascript
const a = 0.1 + 0.2;

const b = 0.3;

console.log(Math.abs(a - b) < 0.000001);
```

Output:

```text
true
```

This checks whether the difference is sufficiently small.

### Financial Application Warning

For financial calculations, blindly using floating-point numbers can create rounding problems.

Common approaches include:

- Representing currency in integer minor units, such as paise.
- Using a suitable decimal arithmetic library.
- Applying an explicitly defined rounding policy.

Example:

```javascript
const priceInPaise = 1050;

const quantity = 3;

const totalInPaise = priceInPaise * quantity;

console.log(totalInPaise);
```

Output:

```text
3150
```

This represents ₹31.50.

---

# 🔄 16. Number Conversion

Sometimes data arrives as strings.

Example:

```javascript
const age = "20";

console.log(typeof age);
```

Output:

```text
string
```

We may need to convert it into a number.

JavaScript provides several methods.

## 16.1 Number()

Converts a value into a number where possible.

```javascript
console.log(Number("100"));

console.log(Number("10.5"));

console.log(Number("Hello"));
```

Output:

```text
100
10.5
NaN
```

## 16.2 parseInt()

Parses an integer from the beginning of a string.

```javascript
console.log(parseInt("100"));

console.log(parseInt("100.75"));

console.log(parseInt("25px"));
```

Output:

```text
100
100
25
```

## 16.3 parseFloat()

Parses a floating-point number from the beginning of a string.

```javascript
console.log(parseFloat("100.75"));

console.log(parseFloat("25.5px"));
```

Output:

```text
100.75
25.5
```

### Comparison

| Method | Purpose |
|---|---|
| `Number()` | Converts the complete value |
| `parseInt()` | Parses an integer prefix |
| `parseFloat()` | Parses a floating-point prefix |

### Important Difference

```javascript
console.log(Number("25px"));

console.log(parseInt("25px"));
```

Output:

```text
NaN
25
```

`Number()` requires the entire string to represent a valid numeric value.

`parseInt()` can parse an integer prefix.

---

# 🧪 17. Validating Numbers

JavaScript provides useful methods for checking numerical values.

## Number.isNaN()

Checks whether a value is the numeric `NaN` value.

```javascript
console.log(Number.isNaN(NaN));

console.log(Number.isNaN("Hello"));
```

Output:

```text
true
false
```

## Number.isFinite()

Checks whether a value is a finite number.

```javascript
console.log(Number.isFinite(100));

console.log(Number.isFinite(Infinity));

console.log(Number.isFinite("100"));
```

Output:

```text
true
false
false
```

## Number.isInteger()

Checks whether a value is an integer.

```javascript
console.log(Number.isInteger(10));

console.log(Number.isInteger(10.5));
```

Output:

```text
true
false
```

### Practical Validation

```javascript
function validateMarks(marks) {

    if (!Number.isFinite(marks)) {

        return "Marks must be numeric.";

    }

    if (!Number.isInteger(marks)) {

        return "Marks must be a whole number.";

    }

    if (marks < 0 || marks > 100) {

        return "Marks must be between 0 and 100.";

    }

    return "Valid marks.";

}

console.log(validateMarks(85));

console.log(validateMarks(85.5));

console.log(validateMarks(120));
```

Output:

```text
Valid marks.
Marks must be a whole number.
Marks must be between 0 and 100.
```

---

# 🧮 18. The Math Object

JavaScript provides a built-in object called `Math`.

It contains mathematical constants and functions.

Examples:

- Absolute value.
- Rounding.
- Maximum.
- Minimum.
- Square root.
- Powers.
- Random numbers.
- Trigonometric calculations.

### Important

`Math` is a built-in object, not a constructor.

You generally do not create it using `new Math()`.

---

# 🔢 19. Important Math Methods

## 19.1 Math.round()

Rounds a number to the nearest integer.

```javascript
console.log(Math.round(4.4));

console.log(Math.round(4.7));
```

Output:

```text
4
5
```

## 19.2 Math.floor()

Rounds downward toward negative infinity.

```javascript
console.log(Math.floor(4.9));

console.log(Math.floor(4.1));
```

Output:

```text
4
4
```

## 19.3 Math.ceil()

Rounds upward toward positive infinity.

```javascript
console.log(Math.ceil(4.1));

console.log(Math.ceil(4.9));
```

Output:

```text
5
5
```

## 19.4 Math.trunc()

Removes the fractional part, moving toward zero.

```javascript
console.log(Math.trunc(4.9));

console.log(Math.trunc(-4.9));
```

Output:

```text
4
-4
```

### Comparison

| Method | Behaviour | Example |
|---|---|---|
| `Math.round()` | Nearest integer | `4.7 → 5` |
| `Math.floor()` | Toward negative infinity | `4.9 → 4` |
| `Math.ceil()` | Toward positive infinity | `4.1 → 5` |
| `Math.trunc()` | Toward zero | `4.9 → 4` |

## 19.5 Math.max()

Returns the largest value.

```javascript
console.log(Math.max(10, 50, 30, 90));
```

Output:

```text
90
```

## 19.6 Math.min()

Returns the smallest value.

```javascript
console.log(Math.min(10, 50, 30, 90));
```

Output:

```text
10
```

## 19.7 Math.abs()

Returns absolute value.

```javascript
console.log(Math.abs(-50));
```

Output:

```text
50
```

## 19.8 Math.sqrt()

Returns square root.

```javascript
console.log(Math.sqrt(25));

console.log(Math.sqrt(81));
```

Output:

```text
5
9
```

## 19.9 Math.pow()

Calculates a number raised to a power.

```javascript
console.log(Math.pow(2, 3));
```

Output:

```text
8
```

Modern JavaScript also provides the exponentiation operator:

```javascript
console.log(2 ** 3);
```

Output:

```text
8
```

## 19.10 Math.random()

Generates a pseudo-random number between 0 inclusive and 1 exclusive.

```javascript
console.log(Math.random());
```

Possible output:

```text
0.734821
```

The result changes between calls.

---

# 🎲 20. Generating Random Numbers

Let's generate random integers.

### Random Integer from 0 to 9

```javascript
const randomNumber = Math.floor(Math.random() * 10);

console.log(randomNumber);
```

Possible output:

```text
7
```

### Random Integer from 1 to 10

```javascript
const randomNumber = Math.floor(Math.random() * 10) + 1;

console.log(randomNumber);
```

Possible output:

```text
4
```

### General Formula

For a random integer between `min` and `max`, inclusive:

```javascript
Math.floor(Math.random() * (max - min + 1)) + min;
```

Example:

```javascript
const min = 10;

const max = 50;

const randomNumber = Math.floor(
    Math.random() * (max - min + 1)
) + min;

console.log(randomNumber);
```

Possible output:

```text
37
```

### Practical Example — Dice Simulator

```javascript
function rollDice() {

    return Math.floor(Math.random() * 6) + 1;

}

console.log(rollDice());
```

Possible output:

```text
5
```

⚠️ `Math.random()` is not suitable for security-sensitive random values such as authentication tokens or cryptographic keys.

For security-sensitive randomness, use the Web Crypto API.

---

# 📐 21. Important Math Constants

JavaScript provides mathematical constants.

```javascript
console.log(Math.PI);

console.log(Math.E);
```

Output approximately:

```text
3.141592653589793

2.718281828459045
```

### Calculating Circle Area

Formula:

```text
Area = π × radius²
```

Implementation:

```javascript
function calculateCircleArea(radius) {

    return Math.PI * radius ** 2;

}

console.log(calculateCircleArea(5));
```

Output:

```text
78.53981633974483
```

---

# 📅 PART 3 — DATE AND TIME

# 🧠 22. Understanding Date and Time

Almost every modern application needs to handle dates.

Examples:

- Student registration date.
- Account creation timestamp.
- Login time.
- Product delivery date.
- Examination schedule.
- Message timestamp.
- Application activity history.

JavaScript provides the built-in `Date` object.

### 📖 Definition

The JavaScript `Date` object represents a specific point in time, measured internally as milliseconds relative to the Unix epoch.

### What Is Unix Epoch?

The Unix epoch is:

```text
1 January 1970, 00:00:00 UTC
```

JavaScript Date timestamps represent milliseconds from this reference point.

---

# 📅 23. Creating Date Objects

## 23.1 Current Date and Time

```javascript
const now = new Date();

console.log(now);
```

The output depends on the current system time and timezone.

## 23.2 Using a Date String

```javascript
const date = new Date("2026-12-19");

console.log(date);
```

Date-only ISO strings are interpreted as UTC.

The displayed local date may differ depending on the timezone.

## 23.3 Using Year, Month and Day

```javascript
const date = new Date(2026, 11, 19);

console.log(date);
```

Important:

JavaScript months are zero-indexed in the multi-argument constructor.

| Month | Index |
|---|---:|
| January | 0 |
| February | 1 |
| March | 2 |
| April | 3 |
| May | 4 |
| June | 5 |
| July | 6 |
| August | 7 |
| September | 8 |
| October | 9 |
| November | 10 |
| December | 11 |

Therefore:

```javascript
new Date(2026, 11, 19);
```

represents 19 December 2026 in local time.

## 23.4 Using a Timestamp

```javascript
const date = new Date(0);

console.log(date);
```

This represents the Unix epoch.

## 23.5 Using Date.now()

Returns the current timestamp in milliseconds.

```javascript
const timestamp = Date.now();

console.log(timestamp);
```

Possible output:

```text
1797670000000
```

The exact value depends on when the program runs.

---

# 🧩 24. Important Date Methods

JavaScript provides methods to extract date and time components.

Consider:

```javascript
const date = new Date(2026, 11, 19, 10, 30, 45);
```

This represents a local date and time.

## 24.1 getFullYear()

```javascript
console.log(date.getFullYear());
```

Output:

```text
2026
```

## 24.2 getMonth()

```javascript
console.log(date.getMonth());
```

Output:

```text
11
```

Remember: Months start from zero.

## 24.3 getDate()

Returns the day of the month.

```javascript
console.log(date.getDate());
```

Output:

```text
19
```

## 24.4 getDay()

Returns the day of the week.

```javascript
console.log(date.getDay());
```

For 19 December 2026:

```text
6
```

Mapping:

| Value | Day |
|---:|---|
| 0 | Sunday |
| 1 | Monday |
| 2 | Tuesday |
| 3 | Wednesday |
| 4 | Thursday |
| 5 | Friday |
| 6 | Saturday |

## 24.5 getHours()

```javascript
console.log(date.getHours());
```

Output:

```text
10
```

## 24.6 getMinutes()

```javascript
console.log(date.getMinutes());
```

Output:

```text
30
```

## 24.7 getSeconds()

```javascript
console.log(date.getSeconds());
```

Output:

```text
45
```

### Summary

| Method | Returns |
|---|---|
| `getFullYear()` | Year |
| `getMonth()` | Month index |
| `getDate()` | Day of month |
| `getDay()` | Day of week |
| `getHours()` | Hour |
| `getMinutes()` | Minutes |
| `getSeconds()` | Seconds |
| `getMilliseconds()` | Milliseconds |

---

# 🌍 25. Local Time vs UTC

This is an important concept for real-world applications.

A timestamp represents a point in time.

But the same timestamp can be displayed differently in different timezones.

### Local Time

```javascript
const date = new Date();

console.log(date.getHours());

console.log(date.getDate());
```

These methods use the system's local timezone.

### UTC

```javascript
console.log(date.getUTCHours());

console.log(date.getUTCDate());
```

These methods use Coordinated Universal Time.

### Example

India uses:

```text
UTC +05:30
```

So, local Indian time is 5 hours and 30 minutes ahead of UTC.

For example:

```text
UTC:       10:00
India:     15:30
```

### Important Engineering Rule

When building applications that serve users in multiple countries:

- Store timestamps consistently, commonly as UTC-based timestamps.
- Convert them to the user's intended timezone for display.
- Avoid assuming every user's timezone is the same.
- Be careful around daylight-saving transitions.

---

# 📝 26. Formatting Dates

The default output of a Date object may not be suitable for a user interface.

We can use `Intl.DateTimeFormat`.

Example:

```javascript
const date = new Date("2026-12-19T10:30:00Z");

const formatter = new Intl.DateTimeFormat("en-IN", {

    day: "2-digit",

    month: "long",

    year: "numeric"

});

console.log(formatter.format(date));
```

The output represents the date formatted for the `en-IN` locale.

### Formatting Date and Time

```javascript
const date = new Date();

const formatter = new Intl.DateTimeFormat("en-IN", {

    dateStyle: "full",

    timeStyle: "medium",

    timeZone: "Asia/Kolkata"

});

console.log(formatter.format(date));
```

This formats the date and time using Indian locale conventions and the Asia/Kolkata timezone.

### Why Intl.DateTimeFormat?

Different regions display dates differently.

For example:

```text
India:      19/12/2026
USA:        12/19/2026
ISO:        2026-12-19
```

Locale-aware formatting makes applications more user-friendly.

---

# 🔄 27. Modifying Date Objects

Date objects are mutable.

JavaScript provides setter methods.

## setFullYear()

```javascript
const date = new Date();

date.setFullYear(2030);

console.log(date);
```

## setMonth()

```javascript
const date = new Date();

date.setMonth(5);

console.log(date);
```

Remember:

Month index `5` means June.

## setDate()

```javascript
const date = new Date();

date.setDate(25);

console.log(date);
```

### Important

Date setters can automatically roll over into adjacent months or years.

Example:

```javascript
const date = new Date(2026, 0, 31);

date.setMonth(1);

console.log(date);
```

This does not necessarily mean 31 February because February does not have 31 days.

JavaScript normalizes overflowing date components into the following month.

This behaviour is important when performing calendar calculations.

---

# ⏱️ 28. Measuring Time Differences

Because JavaScript Date objects can produce timestamps, we can calculate elapsed time.

Example:

```javascript
const start = Date.now();

// Simulated application work

const end = Date.now();

const elapsed = end - start;

console.log("Elapsed milliseconds:", elapsed);
```

### Calculating Difference Between Two Dates

```javascript
const startDate = new Date("2026-12-01T00:00:00Z");

const endDate = new Date("2026-12-19T00:00:00Z");

const difference = endDate - startDate;

const days = difference / (1000 * 60 * 60 * 24);

console.log(days);
```

Output:

```text
18
```

### Understanding the Conversion

```text
1 second      = 1000 milliseconds

1 minute      = 60 seconds

1 hour        = 60 minutes

1 day         = 24 hours
```

Therefore:

```javascript
1000 * 60 * 60 * 24
```

equals the number of milliseconds in 24 hours.

⚠️ Important: Dividing by 86,400,000 calculates elapsed 24-hour periods. It is not always equivalent to counting calendar days across daylight-saving transitions.

---

# 🧪 29. Practical Lab — Age Calculator

Let's create an age calculator.

### Requirements

- Accept date of birth.
- Calculate current age.
- Handle whether the birthday has occurred this year.

### Implementation

```javascript
function calculateAge(dateOfBirth) {

    if (!(dateOfBirth instanceof Date)) {

        return "Invalid date object.";

    }

    if (Number.isNaN(dateOfBirth.getTime())) {

        return "Invalid date.";

    }

    const today = new Date();

    let age = today.getFullYear() - dateOfBirth.getFullYear();

    const birthdayNotReached =
        today.getMonth() < dateOfBirth.getMonth() ||
        (
            today.getMonth() === dateOfBirth.getMonth() &&
            today.getDate() < dateOfBirth.getDate()
        );

    if (birthdayNotReached) {

        age--;

    }

    return age;

}

const dob = new Date(2006, 5, 15);

console.log(calculateAge(dob));
```

Output depends on the date when the program runs.

### Engineering Concepts

- Date creation.
- Date comparison.
- Conditional logic.
- Input validation.
- Function reuse.

Production systems should also validate that the date of birth is not in the future and define how date-only values are interpreted.

---

# 🧪 30. Practical Lab — Student Registration Formatter

Let's combine strings, objects and dates.

### Requirements

Generate a readable student registration message.

```javascript
const student = {

    name: "Aman Singh",

    branch: "CSE",

    semester: 3,

    registrationDate: new Date("2026-12-19T10:30:00Z")

};

function generateRegistrationMessage(student) {

    const dateFormatter = new Intl.DateTimeFormat("en-IN", {

        day: "2-digit",

        month: "long",

        year: "numeric",

        timeZone: "Asia/Kolkata"

    });

    return `
Student Registration Successful!

Name: ${student.name}
Branch: ${student.branch}
Semester: ${student.semester}
Registration Date: ${dateFormatter.format(student.registrationDate)}
`;

}

console.log(generateRegistrationMessage(student));
```

Expected date:

```text
19 December 2026
```

The message combines:

- Object properties.
- Template literals.
- Date formatting.
- Function return values.

---

# 🧪 31. Practical Lab — Price Calculator

Let's create a small shopping price calculator.

### Requirements

- Accept product price.
- Accept quantity.
- Calculate total.
- Apply discount.
- Format the result.

### Implementation

```javascript
function calculateFinalPrice(price, quantity, discountPercent = 0) {

    if (!Number.isFinite(price) || price < 0) {

        return "Invalid price.";

    }

    if (!Number.isInteger(quantity) || quantity <= 0) {

        return "Invalid quantity.";

    }

    if (
        !Number.isFinite(discountPercent) ||
        discountPercent < 0 ||
        discountPercent > 100
    ) {

        return "Invalid discount.";

    }

    const subtotal = price * quantity;

    const discount = subtotal * discountPercent / 100;

    const finalPrice = subtotal - discount;

    return finalPrice.toFixed(2);

}

console.log(calculateFinalPrice(1000, 2, 10));

console.log(calculateFinalPrice(500, 3));

console.log(calculateFinalPrice(-100, 2));
```

Output:

```text
1800.00
1500.00
Invalid price.
```

### Engineering Note

The function returns a formatted string because `toFixed()` returns a string.

For financial systems, define a consistent rounding strategy and consider integer minor units or decimal arithmetic.

---

# 🐛 32. Common Errors and Debugging

## Mistake 1: Forgetting Strings Are Immutable

```javascript
let name = "aman";

name.toUpperCase();

console.log(name);
```

Output:

```text
aman
```

Correct:

```javascript
name = name.toUpperCase();

console.log(name);
```

## Mistake 2: Incorrect Number Conversion

```javascript
console.log(Number("100px"));
```

Output:

```text
NaN
```

The complete string is not a valid numeric representation.

## Mistake 3: Floating-Point Equality

```javascript
console.log(0.1 + 0.2 === 0.3);
```

Output:

```text
false
```

Use an appropriate tolerance when comparing floating-point results.

## Mistake 4: Confusing floor and trunc

```javascript
console.log(Math.floor(-4.5));

console.log(Math.trunc(-4.5));
```

Output:

```text
-5
-4
```

`floor()` moves toward negative infinity.

`trunc()` moves toward zero.

## Mistake 5: Month Index Confusion

Incorrect assumption:

```javascript
new Date(2026, 12, 1);
```

You may expect December 1.

But month index `12` represents January of the next year after normalization.

Correct:

```javascript
new Date(2026, 11, 1);
```

## Mistake 6: Invalid Date

```javascript
const date = new Date("invalid");

console.log(date);
```

This creates an invalid Date object.

Check it using:

```javascript
console.log(Number.isNaN(date.getTime()));
```

Output:

```text
true
```

## Mistake 7: Ignoring Timezones

```javascript
const date = new Date("2026-12-19");
```

This date-only ISO string is interpreted as UTC.

Displaying it in a timezone behind UTC may show the previous local calendar date.

Always understand whether the source value represents:

- A date only.
- A local date and time.
- A UTC timestamp.
- A timestamp with an explicit offset.

---

# 🏢 33. Hypothetical Industry Reality Check

## Scenario: Payment and Order Processing System

Imagine a development team is building an e-commerce application.

The application must:

- Calculate product prices.
- Apply discounts.
- Display formatted currency.
- Record order timestamps.
- Display order dates in the user's timezone.

### 🚨 Production Problem

Different parts of the application calculate prices and format timestamps independently.

This leads to:

- Inconsistent rounding.
- Incorrect currency displays.
- Confusing timestamps.
- Timezone-related date errors.

### 🔍 Root Cause

The application has no consistent rules for numerical precision and date handling.

### 🛠️ Better Implementation

```javascript
function calculatePriceInPaise(priceInPaise, quantity) {

    if (
        !Number.isSafeInteger(priceInPaise) ||
        priceInPaise < 0
    ) {

        throw new Error("Invalid price.");

    }

    if (
        !Number.isSafeInteger(quantity) ||
        quantity <= 0
    ) {

        throw new Error("Invalid quantity.");

    }

    return priceInPaise * quantity;

}

function formatINR(priceInPaise) {

    if (!Number.isSafeInteger(priceInPaise)) {

        throw new Error("Invalid monetary amount.");

    }

    return new Intl.NumberFormat("en-IN", {

        style: "currency",

        currency: "INR"

    }).format(priceInPaise / 100);

}

function formatOrderDate(timestamp) {

    const date = new Date(timestamp);

    if (Number.isNaN(date.getTime())) {

        throw new Error("Invalid timestamp.");

    }

    return new Intl.DateTimeFormat("en-IN", {

        dateStyle: "medium",

        timeStyle: "short",

        timeZone: "Asia/Kolkata"

    }).format(date);

}

const total = calculatePriceInPaise(105000, 2);

console.log(formatINR(total));

console.log(formatOrderDate(Date.now()));
```

### Testing

| Test | Expected Behaviour |
|---|---|
| ₹1,050 × 2 | ₹2,100 |
| Negative price | Reject |
| Zero quantity | Reject |
| Valid timestamp | Format correctly |
| Invalid timestamp | Reject |

### Engineering Improvements

A production implementation should:

1. Define a consistent monetary representation.
2. Validate all numerical inputs.
3. Define rounding rules.
4. Store timestamps consistently.
5. Format dates according to the user's timezone.
6. Test timezone boundaries.
7. Avoid using local display strings as database timestamps.

### Career Connection

These concepts matter in:

- Payment systems.
- E-commerce.
- Financial applications.
- User registration systems.
- Logging and monitoring.
- API development.
- Android application interfaces.

**This is a hypothetical engineering scenario.**

---

# 📈 34. Performance and Complexity

| Operation | Typical Complexity |
|---|---|
| String length access | O(1) |
| String indexing | O(1) by UTF-16 code unit |
| String concatenation | Depends on implementation and string size |
| String search | Generally O(n) for simple searches |
| Number conversion | Depends on input length |
| Math operations | Usually constant-time for ordinary numeric inputs |
| Date component access | Typically O(1) |

These are broad practical descriptions, not strict implementation guarantees.

### Important Engineering Detail

Strings are immutable.

Repeated concatenation in large loops may create unnecessary intermediate string values.

For large-scale text generation, consider approaches that reduce repeated copying and benchmark actual workloads.

---

# 🎓 35. AKTU Examination Preparation

## 2-Mark Questions

1. Define a string in JavaScript.
2. What is string immutability?
3. What is the purpose of `length`?
4. What is string concatenation?
5. Define template literals.
6. What is the Number data type?
7. What is NaN?
8. What is the Math object?
9. What does Math.random() return?
10. What is the JavaScript Date object?
11. What is the Unix epoch?
12. Why are JavaScript month indexes zero-based?

## 5-Mark Questions

1. Explain different ways of creating strings.
2. Explain important string methods with examples.
3. Explain string extraction using slice() and substring().
4. Explain template literals with examples.
5. Explain string immutability.
6. Explain Number(), parseInt() and parseFloat().
7. Explain important Math methods.
8. Explain random number generation.
9. Explain Date object creation.
10. Explain local time and UTC.

## 10-Mark Questions

1. Explain JavaScript strings and their important methods with suitable examples.
2. Explain template literals, string concatenation and string immutability.
3. Explain number conversion and numerical validation in JavaScript.
4. Explain the Math object and its important methods.
5. Explain JavaScript Date object creation, extraction and formatting.
6. Explain floating-point precision and its implications in numerical calculations.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark question:

1. Write the definition.
2. Explain the relevant concept.
3. Write syntax.
4. Explain important methods.
5. Provide suitable JavaScript programs.
6. Show output.
7. Mention practical applications.

---

# 💼 36. Interview Preparation

### Q1. What is a string?

A string is an immutable sequence of UTF-16 code units representing textual data.

### Q2. Are strings mutable?

No. JavaScript strings are immutable.

### Q3. What is the difference between slice() and substring()?

Both extract a portion of a string. `slice()` supports negative indexes, while `substring()` treats negative indexes as zero and swaps arguments when necessary.

### Q4. What are template literals?

Template literals are string literals written using backticks. They support interpolation and multiline text.

### Q5. What is the difference between Number() and parseInt()?

`Number()` attempts to convert the entire value into a number. `parseInt()` parses an integer prefix.

### Q6. What is NaN?

NaN means Not-a-Number. It is a special numeric value representing an invalid numerical result.

### Q7. Why does 0.1 + 0.2 not equal exactly 0.3?

Because JavaScript uses binary floating-point representation, and some decimal fractions cannot be represented exactly.

### Q8. What is Math.random()?

It returns a pseudo-random floating-point number greater than or equal to zero and less than one.

### Q9. What is the difference between Math.floor() and Math.trunc()?

`Math.floor()` rounds toward negative infinity. `Math.trunc()` removes the fractional part toward zero.

### Q10. What is the Unix epoch?

The reference instant 1 January 1970, 00:00:00 UTC.

### Q11. What does Date.now() return?

The current timestamp in milliseconds since the Unix epoch.

### Q12. What is the difference between getDate() and getDay()?

`getDate()` returns the day of the month. `getDay()` returns the day of the week.

### Q13. Why is getMonth() zero-based?

JavaScript's Date API defines month indexes from zero to eleven.

### Q14. What is Intl.DateTimeFormat?

It is a built-in internationalization API used to format dates and times according to locale and timezone settings.

---

# 🧠 37. Knowledge Check — Your Turn!

Don't execute the code immediately.

Predict the output and explain your reasoning.

## Challenge 1 — String Indexing

```javascript
const text = "JAVASCRIPT";

console.log(text[0]);

console.log(text[4]);

console.log(text.length);
```

What are the three outputs?

## Challenge 2 — String Immutability

```javascript
let name = "aman";

name.toUpperCase();

console.log(name);
```

Why is the output not uppercase?

## Challenge 3 — String Methods

```javascript
const message = "  Hello JavaScript  ";

console.log(message.trim().toUpperCase());

console.log(message.includes("JavaScript"));
```

Predict both outputs.

## Challenge 4 — Template Literals

```javascript
const a = 10;

const b = 20;

console.log(`Result: ${a + b}`);
```

What does `${a + b}` do?

## Challenge 5 — Number Conversion

```javascript
console.log(Number("50"));

console.log(parseInt("50.75"));

console.log(parseFloat("50.75"));

console.log(Number("50px"));
```

Predict all outputs.

## Challenge 6 — Floating-Point Precision

```javascript
const result = 0.1 + 0.2;

console.log(result === 0.3);

console.log(result.toFixed(2));
```

Why are the outputs different?

## Challenge 7 — Math Methods

```javascript
console.log(Math.floor(-4.5));

console.log(Math.ceil(-4.5));

console.log(Math.trunc(-4.5));

console.log(Math.round(4.7));
```

Predict all outputs.

## Challenge 8 — Date

```javascript
const date = new Date(2026, 11, 19);

console.log(date.getFullYear());

console.log(date.getMonth());

console.log(date.getDate());
```

Explain why the month output is `11`.

---

# 🔴 38. Engineering Challenge — Build a Student Report Generator

Build an application that generates a formatted student report.

### Dataset

```javascript
const student = {

    name: "Aman Singh",

    branch: "CSE",

    marks: [85, 90, 95],

    registrationDate: new Date("2026-12-19T10:30:00Z")

};
```

### Requirements

Create the following functions.

**1. `formatName(name)`**

- Remove surrounding whitespace.
- Convert the name into a consistent display format.

**2. `calculateTotal(marks)`**

- Calculate the total marks.
- Handle empty arrays.

**3. `calculateAverage(marks)`**

- Calculate the average.
- Handle invalid input.

**4. `generateGrade(average)`**

Use:

| Average | Grade |
|---|---|
| 90–100 | A+ |
| 80–89 | A |
| 70–79 | B |
| 60–69 | C |
| 40–59 | D |
| Below 40 | F |

**5. `formatRegistrationDate(date)`**

- Validate the date.
- Format it using `Intl.DateTimeFormat`.
- Use the `Asia/Kolkata` timezone.

**6. `generateReport(student)`**

Display:

- Student name.
- Branch.
- Total marks.
- Average.
- Grade.
- Registration date.

### Additional Requirements

- Use functions.
- Use objects.
- Use arrays.
- Use strings.
- Use Math where appropriate.
- Validate inputs.
- Avoid modifying the original student object unnecessarily.

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Format a name | String processing |
| 🟡 Intermediate | Calculate average and grade | Numerical processing |
| 🔴 Advanced | Format registration date | Date handling |
| 🏢 Engineering | Complete report generator | Modular programming |

---

# ✅ 39. Chapter Completion Checklist

- [ ] I understand strings.
- [ ] I can create strings.
- [ ] I understand string indexing.
- [ ] I understand string length.
- [ ] I can concatenate strings.
- [ ] I understand common string methods.
- [ ] I can extract substrings.
- [ ] I can search and replace text.
- [ ] I understand template literals.
- [ ] I understand string immutability.
- [ ] I understand the Number data type.
- [ ] I can convert values into numbers.
- [ ] I understand NaN and Infinity.
- [ ] I understand floating-point precision.
- [ ] I can use Math methods.
- [ ] I can generate random numbers.
- [ ] I can create Date objects.
- [ ] I understand timestamps.
- [ ] I understand local time and UTC.
- [ ] I can format dates.
- [ ] I can calculate time differences.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 40. What's Next?

## CHAPTER 14 — Destructuring, Spread & Rest Operators

We've learned how to work with arrays, objects and functions.

Now we'll learn modern JavaScript syntax that makes working with these structures much easier.

### Upcoming Topics

- Array destructuring.
- Object destructuring.
- Default values in destructuring.
- Nested destructuring.
- Renaming variables.
- Spread operator.
- Copying arrays.
- Merging arrays.
- Copying objects.
- Merging objects.
- Rest parameters.
- Rest properties.
- Practical data transformation.

🔥 **Internship Day 14:** Writing cleaner, more expressive JavaScript using modern language features.

---

> 💡 **Final Engineering Advice**
>
> Strings represent textual information.
>
> Numbers represent quantitative information.
>
> Math provides numerical operations.
>
> Date handles points in time and calendar-related values.
>
> A good developer understands not only how to use these features, but also their edge cases—especially precision, validation, Unicode and timezones.
>
> These details separate code that merely works from code that behaves reliably. 🚀
