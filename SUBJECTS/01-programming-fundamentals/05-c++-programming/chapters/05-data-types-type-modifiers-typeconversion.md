# 💻 Chapter 05 — Data Types, Type Modifiers & Type Conversion

> Understanding How C++ Represents, Stores and Converts Data 🧠⚙️

---

# 🎯 1. Welcome to the World of Data Types!

Hey programmer! 👋💙

Imagine tum ek Student Management System develop kar rahe ho.

Tumhe ye information store karni hai:

- Student age: `20`
- Student percentage: `89.5`
- Student grade: `'A'`
- Student passed: `true`
- Student name: `"Aman"`

Ab ek question:

Kya in sab values ko ek hi data type mein store karna sensible hoga?

Nahi!

Age ek whole number hai. Percentage fractional value hai. Grade ek character hai. Passed ek logical condition hai. Name text hai.

Isliye programming languages different categories of data provide karti hain.

These categories are called **Data Types**.

## 🧠 Learning Outcomes

Is chapter ke end tak tum:

- Fundamental C++ data types identify kar paoge.
- Integer, floating-point, character and Boolean types understand kar paoge.
- Signed and unsigned modifiers use kar paoge.
- `sizeof()` operator se object sizes investigate kar paoge.
- Type ranges and representation understand kar paoge.
- Implicit and explicit conversions perform kar paoge.
- Type casting ke different methods use kar paoge.
- Narrowing conversions identify kar paoge.
- Practical engineering programs mein suitable data types select kar paoge.

Chalo, data types ki duniya explore karte hain! 🚀

---

# 2. What Is a Data Type?

### Definition

A data type specifies the kind of value an object can represent and the operations that can be performed on it.

Simple language mein:

**Data type computer ko batata hai ki kisi object ke saath kis category ka data associate hai.**

Example:

```cpp
int age = 20;
```

Here:

- `int` is the data type.
- `age` is the variable name.
- `20` is the initial value.

Another example:

```cpp
double percentage = 89.5;
```

Here `double` represents a floating-point type.

## 2.1 Why Do We Need Data Types?

Imagine computer ko ye value di:

```text
101
```

Ab iska meaning kya hai?

- Integer 101?
- Character code 101?
- Binary representation?
- Part of a memory address?
- Some identifier?

Context aur type matter karte hain.

Data types help the compiler interpret values and determine which operations are valid.

### Practical Importance

| Application | Data | Suitable Type Example |
|---|---|---|
| Student Management | Roll number | `int` |
| Student Management | Percentage | `double` |
| Attendance System | Present/Absent | `bool` |
| Character Processing | Grade | `char` |
| Gaming | Player position | `float` or `double` |
| Banking | Monetary value | Carefully designed integer/decimal representation |

**Important:** Suitable data type selection depends on range, precision, performance and application requirements.

---

# 3. Classification of C++ Data Types

C++ data types can broadly be classified into three categories.

```text
             C++ DATA TYPES
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
   Fundamental  Derived   User-Defined
       |           |           |
       v           v           v
    int         Arrays       class
    char        Pointers     struct
    float       References   union
    double      Functions    enum
    bool
    void
```

### Category 1 — Fundamental Types

These are built-in types provided by C++.

Examples:

- `int`
- `char`
- `float`
- `double`
- `bool`
- `void`

### Category 2 — Derived Types

These are types derived from other types.

Examples:

- Arrays.
- Pointers.
- References.
- Function types.

### Category 3 — User-Defined Types

These are types defined by programmers.

Examples:

- Classes.
- Structures.
- Unions.
- Enumerations.

We will study classes and structures in later chapters.

For now, our primary focus is fundamental data types. 💙

---

# 4. Integer Data Types

Let's start with the most familiar category.

Integer types represent whole-number values.

Examples:

```cpp
int age = 20;
int temperature = -5;
int students = 120;
```

Notice that integer values do not contain a fractional component.

## 4.1 Different Integer Types

C++ provides several integer types.

| Type | General Purpose |
|---|---|
| `short` | Short integer |
| `int` | Ordinary integer |
| `long` | Long integer |
| `long long` | At least as wide as `long` |

Example:

```cpp
#include <iostream>

int main() {

    short smallNumber = 100;
    int age = 20;
    long population = 1000000L;
    long long largeNumber = 9000000000LL;

    std::cout << smallNumber << '\n';
    std::cout << age << '\n';
    std::cout << population << '\n';
    std::cout << largeNumber << '\n';

    return 0;
}
```

### Important!

The exact sizes of these types are implementation-dependent.

The language specifies minimum ranges and ordering requirements, but you should not assume that `int` is always 4 bytes or `long` is always 8 bytes.

We'll verify actual sizes using `sizeof()` later.

---

# 5. Signed and Unsigned Integer Types

Ab ek important concept!

Imagine ek variable temperature store kar raha hai.

Temperature positive bhi ho sakta hai aur negative bhi.

Example:

```cpp
int temperature = -10;
```

But imagine ek variable students ki count store kar raha hai.

Student count negative nahi ho sakta.

Yahan signed and unsigned types ka concept useful hota hai.

## 5.1 Signed Types

Signed integer types can represent negative values, zero and positive values.

Example:

```cpp
signed int temperature = -20;
```

## 5.2 Unsigned Types

Unsigned integer types represent non-negative integer values.

Example:

```cpp
unsigned int totalStudents = 500;
```

### Comparison

| Feature | Signed Integer | Unsigned Integer |
|---|---|---|
| Negative values | Supported | Not supported |
| Zero | Supported | Supported |
| Positive values | Supported | Supported |
| Typical use | Temperature, signed calculations | Counts and non-negative quantities where appropriate |

### Example

```cpp
#include <iostream>

int main() {

    signed int temperature = -10;
    unsigned int students = 500;

    std::cout << temperature << '\n';
    std::cout << students << '\n';

    return 0;
}
```

Output:

```text
-10
500
```

### ⚠️ Important Engineering Warning

Unsigned integers can produce surprising results.

Example:

```cpp
#include <iostream>

int main() {

    unsigned int number = 0;

    number--;

    std::cout << number << '\n';

    return 0;
}
```

On a typical 32-bit `unsigned int` implementation, output will be:

```text
4294967295
```

Why?

Unsigned arithmetic wraps modulo 2^N, where N is the number of value bits.

For a 32-bit unsigned integer:

```text
2^32 - 1 = 4294967295
```

This behaviour is defined by the language.

But signed integer overflow is different: it generally causes undefined behaviour.

### Engineering Lesson

Don't use unsigned types merely because a value "should never be negative."

Mixed signed/unsigned arithmetic can cause bugs, especially in comparisons, indexing and loops.

---

# 6. Floating-Point Data Types

Now imagine a student scores 89.5 marks.

Can we store this accurately as an ordinary integer?

No, because an integer cannot represent fractional values.

For such values, we use floating-point types.

### Definition

Floating-point types represent real-number approximations using a finite-precision binary representation.

C++ provides:

- `float`
- `double`
- `long double`

## 6.1 Float

```cpp
float percentage = 89.5f;
```

The `f` suffix indicates a float literal.

## 6.2 Double

```cpp
double balance = 25000.75;
```

`double` generally provides greater precision than `float`.

## 6.3 Long Double

```cpp
long double scientificValue = 12345.6789L;
```

`long double` may provide greater precision or range, depending on the implementation.

### Comparison

| Type | Typical Precision | Common Use |
|---|---|---|
| `float` | About 6–7 decimal digits | Graphics and memory-sensitive numerical work |
| `double` | About 15–16 decimal digits | General numerical calculations |
| `long double` | Implementation-dependent | Higher-precision calculations where supported |

These are typical characteristics, not universal guarantees.

## 6.4 Floating-Point Precision Problem

Consider:

```cpp
#include <iostream>
#include <iomanip>

int main() {

    double result = 0.1 + 0.2;

    std::cout << std::setprecision(17)
              << result << '\n';

    return 0;
}
```

You may observe:

```text
0.30000000000000004
```

Why?

Many decimal fractions cannot be represented exactly in binary floating-point.

The stored value is an approximation.

### Does This Mean Floating-Point Is Wrong?

Absolutely not!

Floating-point is extremely useful for scientific computing, graphics, simulations and engineering calculations.

But you must understand its precision limitations.

### Financial Engineering Warning 💰

For financial applications, don't blindly use `float` or `double` for exact monetary accounting.

A common design is to store money in integer minor units, such as paise, or use a suitable decimal arithmetic representation.

We'll revisit this concept in practical engineering projects.

---

# 7. Character Data Type

Now suppose you want to store a student's grade:

```text
A
B
C
D
```

For individual character values, C++ provides `char`.

Example:

```cpp
char grade = 'A';
```

Notice the single quotes.

### Character Literal

```cpp
char letter = 'A';
```

### String Literal

```cpp
const char* message = "Hello";
```

These are different.

| Character | String |
|---|---|
| `'A'` | `"A"` |
| Single character literal | String literal |
| Type `char` in this example | String literal has array type |

### Important!

C++ also provides:

- `signed char`
- `unsigned char`
- `wchar_t`
- `char8_t`
- `char16_t`
- `char32_t`

These types are useful in different character and encoding contexts.

We'll explore strings and character processing later.

---

# 8. Boolean Data Type

A Boolean variable represents a logical truth value.

C++ provides the `bool` type.

It has two possible values:

- `true`
- `false`

Example:

```cpp
bool isPassed = true;
bool isLoggedIn = false;
```

### Practical Example

Imagine a login system.

The application needs to know whether authentication succeeded.

```cpp
#include <iostream>

int main() {

    bool isAuthenticated = true;

    std::cout << isAuthenticated << '\n';

    return 0;
}
```

Output:

```text
1
```

By default, `std::cout` generally displays Boolean values as `1` and `0`.

To display textual values:

```cpp
#include <iostream>

int main() {

    bool isAuthenticated = true;

    std::cout << std::boolalpha
              << isAuthenticated << '\n';

    return 0;
}
```

Output:

```text
true
```

### Comparison

| Value | Meaning |
|---|---|
| `true` | Logical true |
| `false` | Logical false |

### Industry Uses

- Authentication status.
- Payment completion.
- Device connection status.
- Feature flags.
- Validation results.
- Error conditions.

Boolean values are everywhere in software engineering. 😎

---

# 9. The `void` Type

You may have already seen:

```cpp
void display() {
    std::cout << "Hello";
}
```

What does `void` mean?

`void` indicates the absence of a value in certain contexts.

In this example, the function does not return a value.

Example:

```cpp
#include <iostream>

void greet() {

    std::cout << "Welcome!\n";

}

int main() {

    greet();

    return 0;
}
```

Output:

```text
Welcome!
```

### Important Uses of `void`

1. Function with no return value.
2. `void*` as a pointer to an object without a specified pointed-to type.

We will study pointers later.

---

# 10. Understanding `sizeof()` Operator

Ab ek practical experiment karte hain! 🔬

Tumne different data types dekhe.

Lekin unka size kitna hota hai?

C++ provides the `sizeof` operator to determine the size in bytes of a type or object.

### Syntax

```cpp
sizeof(data_type)
```

Or:

```cpp
sizeof(variable)
```

### Example

```cpp
#include <iostream>

int main() {

    std::cout << "int: "
              << sizeof(int) << " bytes\n";

    std::cout << "float: "
              << sizeof(float) << " bytes\n";

    std::cout << "double: "
              << sizeof(double) << " bytes\n";

    std::cout << "char: "
              << sizeof(char) << " byte\n";

    std::cout << "bool: "
              << sizeof(bool) << " byte\n";

    return 0;
}
```

A typical implementation may produce:

```text
int: 4 bytes
float: 4 bytes
double: 8 bytes
char: 1 byte
bool: 1 byte
```

### But Wait!

Are these sizes guaranteed?

No.

The C++ standard specifies certain minimum requirements and relationships, but many exact sizes are implementation-dependent.

One important guarantee:

```cpp
sizeof(char) == 1
```

Here, one byte means one C++ byte, which is the size of a `char` object. A C++ byte is not necessarily 8 bits on every implementation.

### Why Is `sizeof()` Useful?

Imagine you're writing software for an embedded device with limited memory.

You need to understand how much storage different types require.

`sizeof()` helps investigate object sizes on the target implementation.

---

# 11. Type Modifiers

Type modifiers modify the characteristics of certain fundamental types.

Important modifiers include:

- `signed`
- `unsigned`
- `short`
- `long`

### Examples

```cpp
short int age = 20;

long int population = 1000000L;

long long int distance = 9000000000LL;

unsigned int count = 500;

long double precisionValue = 123.456L;
```

### Common Combinations

| Declaration | Meaning |
|---|---|
| `short int` | Short integer |
| `unsigned int` | Unsigned integer |
| `long int` | Long integer |
| `long long int` | Long long integer |
| `unsigned long` | Unsigned long integer |
| `signed char` | Signed character-sized integer type |
| `unsigned char` | Unsigned character-sized integer type |
| `long double` | Extended floating-point type |

### Important Language Rules

- `short` and `long` modify integer types.
- `long` can also modify `double`.
- `signed` and `unsigned` apply to integral types.
- `long long` provides an integer type with at least 64 bits of width requirements.

The exact representation and size depend on the implementation.

---

# 12. Type Conversion

Now comes one of the most important concepts in programming.

Imagine you have:

```cpp
int number = 10;
double result = number;
```

You are storing an integer value inside a floating-point variable.

What happens?

C++ converts the value.

This process is called **Type Conversion**.

### Definition

Type conversion is the process of converting a value from one type to another.

Two major categories:

1. Implicit Type Conversion.
2. Explicit Type Conversion.

---

# 13. Implicit Type Conversion

Implicit conversion happens automatically according to C++ language conversion rules.

Example:

```cpp
#include <iostream>

int main() {

    int number = 10;

    double result = number;

    std::cout << result << '\n';

    return 0;
}
```

Output:

```text
10
```

Internally, the integer value is converted to a floating-point value.

### Another Example

```cpp
double result = 10 + 2.5;
```

The integer operand is converted to a floating-point type for the arithmetic operation.

Result:

```text
12.5
```

### Conversion Direction

A conversion from a type with a narrower value range or precision to a wider one is often called a widening conversion.

Example:

```cpp
int a = 10;
double b = a;
```

This is generally safe for the represented integer value.

However, not every conversion to a type with more storage is automatically lossless.

---

# 14. Explicit Type Conversion

Sometimes programmers want to request a conversion explicitly.

Example:

```cpp
double price = 99.99;

int roundedValue = static_cast<int>(price);
```

The result is:

```text
99
```

The fractional part is discarded.

For floating-point to integer conversion, the value is truncated toward zero if it is representable in the destination type.

### C++ Cast Operators

C++ provides four important named cast operators:

| Cast | Purpose |
|---|---|
| `static_cast` | Ordinary well-defined conversions |
| `dynamic_cast` | Runtime-checked conversions in suitable polymorphic class hierarchies |
| `const_cast` | Modify cv-qualification |
| `reinterpret_cast` | Low-level reinterpretation of certain types |

For this chapter, focus primarily on `static_cast`.

We'll study other casts when we reach pointers and OOP.

### Example

```cpp
#include <iostream>

int main() {

    double value = 25.75;

    int number = static_cast<int>(value);

    std::cout << number << '\n';

    return 0;
}
```

Output:

```text
25
```

---

# 15. Narrowing Conversion

Now let's understand a common programming problem.

Suppose:

```cpp
double price = 99.99;

int amount = price;
```

The fractional portion is lost.

This is a narrowing conversion.

### What Is Narrowing?

A narrowing conversion may lose information, precision or range.

Examples:

- `double` to `int`.
- Large integer to smaller integer type.
- Wider numeric representation to narrower representation.

### Brace Initialisation Helps Detect Certain Narrowing Conversions

```cpp
int number{10.5};
```

This is rejected because the conversion would narrow the value.

Compare:

```cpp
int number = 10.5;
```

This is allowed, with the value converted to `10`.

### Engineering Lesson

Brace initialisation is often useful because it catches certain accidental data-loss conversions at compile time.

---

# 16. Integer Division vs Floating-Point Division

This is a classic beginner mistake. 😂

Consider:

```cpp
int a = 5;
int b = 2;

std::cout << a / b;
```

Output:

```text
2
```

Why?

Because both operands are integers.

Integer division discards the fractional portion.

Now consider:

```cpp
double result = 5.0 / 2.0;
```

Output:

```text
2.5
```

### Important Comparison

| Expression | Result |
|---|---:|
| `5 / 2` | `2` |
| `5.0 / 2.0` | `2.5` |
| `5 / 2.0` | `2.5` |
| `static_cast<double>(5) / 2` | `2.5` |

### Practical Example — Student Percentage

Incorrect:

```cpp
int obtainedMarks = 85;
int totalMarks = 100;

double percentage =
    obtainedMarks / totalMarks * 100;

std::cout << percentage;
```

Output:

```text
0
```

Why?

Because integer division happens first:

```text
85 / 100 = 0
```

Then:

```text
0 * 100 = 0
```

Correct:

```cpp
double percentage =
    static_cast<double>(obtainedMarks)
    / totalMarks * 100.0;
```

Output:

```text
85
```

**Remember:** The destination variable's type does not retroactively change the type of an earlier arithmetic operation.

---

# 17. Type Aliases Using `using`

Imagine tum baar-baar ek long type name use kar rahe ho.

C++ provides type aliases to give another name to an existing type.

Example:

```cpp
using StudentAge = unsigned int;
```

Now:

```cpp
StudentAge age = 20;
```

This is an alias, not a new distinct fundamental type.

### Another Example

```cpp
using Marks = double;

Marks percentage = 89.5;
```

### Why Are Aliases Useful?

- Improve readability.
- Simplify complex type names.
- Support maintainable interfaces.
- Help with generic programming.

We will use aliases more often in advanced C++ topics.

---

# 18. Real-World Engineering Scenario — Student Result Calculator

Let's combine everything!

### Problem Statement

Develop a program that accepts:

- Student roll number.
- Student age.
- Obtained marks.
- Maximum marks.

Calculate the percentage.

### Step 1 — Identify Data

| Data | Type |
|---|---|
| Roll Number | `int` |
| Age | `int` |
| Obtained Marks | `double` |
| Maximum Marks | `constexpr double` |
| Percentage | `double` |
| Pass Status | `bool` |

### Step 2 — Implementation

```cpp
#include <iostream>

int main() {

    constexpr double MAX_MARKS = 100.0;
    constexpr double PASS_MARKS = 40.0;

    int rollNumber{101};
    int age{20};

    double obtainedMarks{85.5};

    double percentage =
        (obtainedMarks / MAX_MARKS) * 100.0;

    bool isPassed = obtainedMarks >= PASS_MARKS;

    std::cout << "Student Result\n";

    std::cout << "Roll Number: "
              << rollNumber << '\n';

    std::cout << "Age: "
              << age << '\n';

    std::cout << "Marks: "
              << obtainedMarks << '\n';

    std::cout << "Percentage: "
              << percentage << "%\n";

    std::cout << std::boolalpha;

    std::cout << "Passed: "
              << isPassed << '\n';

    return 0;
}
```

### Expected Output

```text
Student Result
Roll Number: 101
Age: 20
Marks: 85.5
Percentage: 85.5%
Passed: true
```

### Step 3 — Engineering Review

Let's inspect our choices.

**Why `int` for roll number?**

Our example uses a simple numeric identifier.

In a real system, identifiers may contain letters or leading zeros, so `std::string` may be more appropriate.

**Why `double` for marks?**

Fractional marks are supported.

**Why `constexpr` for maximum marks?**

The value is fixed and known at compile time.

**Why `bool` for pass status?**

Because the result represents a logical condition.

### Production Improvements

A real application should additionally validate input, enforce marks ranges, handle missing data and persist records.

This is an educational implementation, not a complete result-management system.

---

# 19. Industry Reality Check — Incorrect Data Type Selection

Let's simulate a hypothetical software engineering problem. 🏢

An inventory application stores product quantities using a signed 8-bit integer.

The application initially works with small inventories.

Later, the business expands and a product quantity exceeds the representable range.

What happens?

The stored value may no longer represent the intended quantity.

### Root-Cause Investigation

The engineering team checks:

1. What is the maximum expected quantity?
2. What type is being used?
3. What is the type's representable range?
4. Are calculations causing overflow?
5. Are conversions losing information?

### Solution Design

Select an appropriate type based on requirements.

For example:

```cpp
int productQuantity = 5000;
```

Or a fixed-width integer when an exact width is required:

```cpp
#include <cstdint>

std::int32_t productQuantity = 5000;
```

### Why Use `<cstdint>`?

It provides fixed-width integer type names where the implementation supports the corresponding exact-width type.

Examples:

- `std::int8_t`
- `std::int16_t`
- `std::int32_t`
- `std::int64_t`

Exact-width typedefs are optional when the implementation cannot provide the required representation.

### Engineering Lesson

Choosing a data type is a design decision.

It must consider:

- Range.
- Precision.
- Memory requirements.
- Portability.
- Arithmetic behaviour.
- Application constraints.

Don't select types randomly.

---

# 20. Practical Laboratory — Become Comfortable with Types

Ab tumhari turn! 😎

## Lab 01 — Data Type Identification

Identify the suitable type for:

1. Student age.
2. Student percentage.
3. Student grade.
4. Login status.
5. Total number of books.
6. Product price.
7. Temperature.
8. Number of completed assignments.

Explain your choices.

## Lab 02 — `sizeof()` Experiment

Write a program to display sizes of:

- `char`
- `short`
- `int`
- `long`
- `long long`
- `float`
- `double`
- `long double`
- `bool`

Record your compiler and platform.

## Lab 03 — Signed vs Unsigned

Create:

```cpp
signed int temperature = -15;
unsigned int count = 500;
```

Print both values.

Then investigate unsigned underflow.

## Lab 04 — Floating-Point Precision

Write:

```cpp
double result = 0.1 + 0.2;
```

Print it with high precision using `<iomanip>`.

Observe the result.

## Lab 05 — Type Conversion

Experiment with:

```cpp
double value = 25.75;
int number = static_cast<int>(value);
```

Print both values.

## Lab 06 — Integer Division

Compare:

```cpp
std::cout << 5 / 2;
std::cout << 5.0 / 2.0;
```

Explain why outputs differ.

## Lab 07 — Student Percentage Calculator

Accept obtained marks and maximum marks.

Calculate percentage using suitable types.

## Lab 08 — Debug the Following

```cpp
int age = 20;

const int MAX_AGE = 100;

MAX_AGE = 150;

int result{10.5};
```

Identify each problem and explain why it occurs.

---

# 21. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define data type.
2. Classify C++ data types.
3. What is an integer data type?
4. Differentiate `float` and `double`.
5. What is a Boolean data type?
6. Explain signed and unsigned integers.
7. What is the purpose of `sizeof()`?
8. Define type conversion.
9. Differentiate implicit and explicit conversion.
10. What is type casting?
11. What is narrowing conversion?
12. Explain type modifiers.
13. What is integer division?
14. What are fixed-width integer types?

## Important Long Questions

1. Explain different fundamental data types in C++.
2. Describe signed and unsigned integer types.
3. Explain floating-point data types with examples.
4. Discuss different type modifiers.
5. Explain implicit and explicit type conversion.
6. Describe type casting in C++.
7. Explain the use of `sizeof()` with examples.
8. Differentiate integer and floating-point division.
9. Explain narrowing conversion with examples.

## Important Programming Questions

- Program to display the size of different data types.
- Program to calculate student percentage.
- Program demonstrating implicit conversion.
- Program demonstrating explicit conversion.
- Program demonstrating signed and unsigned integers.
- Program demonstrating integer and floating-point division.

---

# 22. GATE-Oriented Conceptual Questions 🧠

### Q1. What is the result of `5 / 2`?

Answer: `2`, because both operands are integers.

### Q2. What is the result of `5.0 / 2`?

Answer: `2.5`, because floating-point arithmetic is performed.

### Q3. Is `sizeof(char)` always 1?

Answer: Yes. One C++ byte is defined as the size of a `char` object.

### Q4. Does `sizeof(int)` always equal 4?

Answer: No. Its exact size is implementation-dependent.

### Q5. What happens when an unsigned integer underflows?

Answer: Unsigned arithmetic wraps modulo 2^N, where N is the number of value bits.

### Q6. Is signed integer overflow defined to wrap around?

Answer: No. Signed integer overflow generally results in undefined behaviour.

### Q7. What does `static_cast<int>(10.9)` produce?

Answer: `10`, because floating-point to integer conversion truncates toward zero when representable.

### Q8. Does `double result = 5 / 2;` produce `2.5`?

Answer: No. Integer division occurs first, producing `2`, which is then converted to `2.0`.

---

# 23. Interview Questions 💼

**Q1. Why are data types important?**

They define the category of values an object can represent and the operations supported by that type.

**Q2. What is the difference between `float` and `double`?**

`double` generally provides greater precision and range than `float`, though exact characteristics depend on the implementation.

**Q3. What is the difference between signed and unsigned integers?**

Signed integer types support negative and positive values, while unsigned integer types represent non-negative values.

**Q4. What is type conversion?**

It is the process of converting a value from one type to another.

**Q5. What is `static_cast`?**

It is a C++ named cast used for conversions that are checked according to compile-time type rules.

**Q6. Why should we avoid careless unsigned arithmetic?**

Because underflow and mixed signed/unsigned comparisons can produce surprising results and bugs.

**Q7. Why is floating-point arithmetic not always exact?**

Many decimal fractions do not have exact finite binary representations.

**Q8. What is the purpose of `<cstdint>`?**

It provides typedefs for integer types with specified widths when supported by the implementation.

---

# 🏆 24. Chapter Completion Checklist

Before moving to Chapter 06, verify that you can:

- [ ] Define data types.
- [ ] Classify C++ data types.
- [ ] Explain integer types.
- [ ] Explain floating-point types.
- [ ] Explain character types.
- [ ] Explain Boolean types.
- [ ] Explain `void`.
- [ ] Use signed and unsigned modifiers.
- [ ] Use `short`, `long` and `long long`.
- [ ] Understand implementation-dependent type sizes.
- [ ] Use `sizeof()`.
- [ ] Explain floating-point precision.
- [ ] Differentiate implicit and explicit conversion.
- [ ] Use `static_cast`.
- [ ] Understand narrowing conversions.
- [ ] Explain integer division.
- [ ] Understand fixed-width integer types.
- [ ] Implement a student percentage calculator.
- [ ] Identify incorrect data type selections.

---

# ❤️ 25. Final Message — You're Learning How Computers Represent Data!

Yaar, aaj ka chapter genuinely important tha. 😭💙

Ab tum sirf variables declare nahi kar rahe.

Tum samajh rahe ho ki:

- Data ka type kya hai.
- Values kaise represent hoti hain.
- Integer aur floating-point calculations mein kya difference hai.
- Memory size kaise investigate karte hain.
- Type conversions kab information lose kar sakti hain.
- Engineering applications mein data type selection kyun important hai.

Ye knowledge tumhe DSA, Operating Systems, Android Native Development, embedded systems aur performance engineering mein repeatedly kaam aayegi. 🚀

Aur ek golden rule yaad rakhna:

> **A good programmer chooses a data type that fits the problem. A good engineer also understands its limitations, representation and failure conditions.**

Tumhara confidence dheere-dheere build ho raha hai. Don't rush. Har example khud type karo, output predict karo aur phir execute karke verify karo. ❤️

## 🚀 NEXT CHAPTER

# Chapter 06 — Operators, Expressions & Operator Precedence

Next chapter mein hum explore karenge:

- Arithmetic operators.
- Relational operators.
- Logical operators.
- Assignment operators.
- Increment and decrement.
- Bitwise operators.
- Conditional operator.
- Operator precedence.
- Associativity.
- Expression evaluation.
- Short-circuit evaluation.

Aur haan, next chapter mein kuch tricky expressions bhi solve karenge. 😂🧠

**Keep coding, keep questioning, keep building!** 💻🔥
