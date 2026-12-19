# 🧸 Chapter 05 — Variables, Data Types, Literals & Type Conversion

### ☕ Java Development Internship — Day 05

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Practical Developer  
**Mission:** Learn how Java stores information, understand data types, work with literals, perform type conversions and handle common data-related errors.

---

# 🎬 1. Welcome Back, Junior Developer!

Imagine tum ek software company mein kaam kar rahe ho.

Your senior developer gives you a task:

> "Create a Student Management System that stores student information."

Tum laptop open karte ho. 💻

Senior asks:

**Senior:** Student ka naam kya hai?

**You:** Aman.

**Senior:** Age?

**You:** 20.

**Senior:** Percentage?

**You:** 85.5.

**Senior:** Fees?

**You:** 75,000 rupees.

**Senior:** Attendance?

**You:** Present! 😂

Ab problem ye hai:

Java ko kaise pata chalega ki Aman ek name hai, 20 ek age hai, 85.5 ek decimal number hai aur attendance true/false ho sakti hai?

Isi ke liye Java mein **Variables and Data Types** hote hain.

### 🎯 Today's Training Objectives

By the end of this chapter, you should be able to:

1. Understand variables and their purpose.
2. Declare and initialize variables.
3. Understand Java's primitive data types.
4. Understand reference types.
5. Work with literals.
6. Understand type conversion.
7. Perform type casting.
8. Understand overflow and precision issues.
9. Debug common data-type errors.
10. Build a practical Student Information System.

---

# 📦 2. What Is a Variable?

Imagine tumhare paas ek cupboard hai. 🗄️

Usmein different boxes rakhe hain:

- 📦 Box 1: Student Name.
- 📦 Box 2: Student Age.
- 📦 Box 3: Student Marks.
- 📦 Box 4: Student Fees.

Har box ke andar information rakhi jaati hai.

Java mein variable bhi ek named storage location ko represent karta hai.

### Definition

A variable is a named program entity associated with a value of a particular data type.

Simple language:

**Variable = Information rakhne ka named box.** 😂

### Example

```java
int age = 20;
```

Is line mein:

| Part | Meaning |
|---|---|
| `int` | Data type |
| `age` | Variable name |
| `20` | Value |
| `=` | Assignment operator |
| `;` | Statement terminator |

Conceptually:

```text
       VARIABLE
     ┌────────────┐
     │    age     │
     ├────────────┤
     │     20     │
     └────────────┘
```

### Another Example

```java
String name = "Aman";
```

Conceptually:

```text
       VARIABLE
     ┌────────────┐
     │    name    │
     ├────────────┤
     │   "Aman"   │
     └────────────┘
```

### Why Do We Need Variables?

Imagine tumhe 100 students ka data store karna hai.

Without variables, program ko information manage karna difficult hoga.

Variables allow us to:

- Store information.
- Update values.
- Perform calculations.
- Pass information to methods.
- Process user input.
- Build dynamic applications.

### 🏢 Industry Example

An online shopping application may store:

```java
String productName = "Laptop";

double price = 55000.0;

int quantity = 2;

boolean available = true;
```

Now the application can calculate the total price, check availability and display product details.

---

# ✍️ 3. Variable Declaration and Initialization

Java mein variable use karne se pehle uska type aur name declare karna hota hai.

Let's understand three important operations.

## 3.1 Declaration

Declaration means specifying a variable's type and name.

```java
int age;
```

Here:

- `int` = Type.
- `age` = Variable name.

Abhi local variable ko value assign nahi ki gayi hai.

## 3.2 Initialization

Initialization means giving a variable its initial value.

```java
int age = 20;
```

Here, `age` is initialized with `20`.

## 3.3 Assignment

Assignment means storing a value in an already declared variable.

```java
int age;

age = 20;

age = 21;
```

Now the latest assigned value is `21`.

### Complete Example

```java
public class Main {

    public static void main(String[] args) {

        int age;          // Declaration

        age = 20;         // Initialization

        age = 21;         // Reassignment

        System.out.println(age);

    }

}
```

Output:

```text
21
```

### 🧠 Dry Run

| Step | Operation | Value of age |
|---|---|---|
| 1 | Declare `age` | Not yet assigned |
| 2 | `age = 20` | 20 |
| 3 | `age = 21` | 21 |
| 4 | Print | 21 |

### Important Rule

Local variables must be definitely assigned before being read.

Incorrect:

```java
public class Main {

    public static void main(String[] args) {

        int age;

        System.out.println(age);

    }

}
```

This produces a compilation error.

Correct:

```java
int age = 20;

System.out.println(age);
```

Instance and static fields behave differently: they receive default values when initialized by the JVM.

---

# 🧠 4. What Are Data Types?

Imagine tumhare paas different types ke boxes hain.

One box is for numbers.

Another is for text.

Another is for true/false information.

Can you put a whole elephant inside a pencil box? 🐘😂

No!

Similarly, Java uses data types to determine what kind of values a variable can represent.

### Definition

A data type defines the kind of values a variable can hold and the operations that can be performed on those values.

Java has two broad categories of types:

1. Primitive Data Types.
2. Reference Types.

```text
             JAVA TYPES
                 |
        ┌────────┴────────┐
        |                 |
        ▼                 ▼
    Primitive          Reference
      Types              Types
        |                 |
        ▼                 ▼
   int, char,          String,
   boolean,            Arrays,
   double, etc.        Objects
```

Let's understand both.

---

# 🔢 5. Primitive Data Types

Java provides eight primitive data types.

These are built-in types that represent simple values.

### Complete List

| Data Type | Size | Typical Range / Values | Example |
|---|---:|---|---|
| `byte` | 8 bits | -128 to 127 | `byte age = 20;` |
| `short` | 16 bits | -32,768 to 32,767 | `short year = 2026;` |
| `int` | 32 bits | -2³¹ to 2³¹−1 | `int marks = 90;` |
| `long` | 64 bits | -2⁶³ to 2⁶³−1 | `long population = 8000000000L;` |
| `float` | 32 bits | Approx. 6–7 decimal digits of precision | `float price = 25.5f;` |
| `double` | 64 bits | Approx. 15–16 decimal digits of precision | `double salary = 45000.75;` |
| `char` | 16 bits | `'\u0000'` to `'\uffff'` | `char grade = 'A';` |
| `boolean` | JVM-dependent representation | `true` or `false` | `boolean passed = true;` |

⚠️ Important:

- The integer and floating-point primitive widths are defined by Java.
- `boolean` has only two values, but the Java language does not specify a fixed storage size for it.
- A `char` represents a UTF-16 code unit, not necessarily one complete Unicode character.

Now let's understand each one.

## 5.1 byte — Small Integer Box

Imagine ek chhota box hai.

Ismein small whole numbers store hote hain.

```java
byte age = 20;
```

Range:

```text
-128 to 127
```

Example:

```java
public class Main {

    public static void main(String[] args) {

        byte age = 20;

        System.out.println(age);

    }

}
```

Output:

```text
20
```

### When Is byte Useful?

- Compact binary data.
- File processing.
- Network protocols.
- Memory-sensitive data structures.

Note: `byte` is signed in Java.

## 5.2 short — Medium Integer Box

`short` stores signed 16-bit integer values.

Range:

```text
-32768 to 32767
```

Example:

```java
short year = 2026;

System.out.println(year);
```

Output:

```text
2026
```

It is less commonly used than `int` in ordinary application code.

## 5.3 int — The Everyday Number Box

This is one of the most commonly used integer types in Java.

Example:

```java
int age = 20;

int marks = 95;

int students = 500;
```

Range:

```text
-2,147,483,648
to
2,147,483,647
```

### Why Is int So Common?

Java integer literals without an `L` suffix are generally of type `int`, provided they fit the `int` range.

Many ordinary calculations also naturally use `int`.

## 5.4 long — Very Large Integer Box

Imagine tumhe population ya large transaction identifiers ke liye large integer values represent karni hain.

Use `long` when the value may exceed the `int` range.

Example:

```java
long population = 8000000000L;
```

Notice:

```java
L
```

The `L` suffix indicates a long literal.

Prefer uppercase `L` because lowercase `l` can look like the digit `1`.

### Example

```java
public class Main {

    public static void main(String[] args) {

        long distance = 9876543210L;

        System.out.println(distance);

    }

}
```

Output:

```text
9876543210
```

## 5.5 float — Decimal Number Box

Suppose product price is:

```text
25.5
```

You need a decimal data type.

`float` represents a 32-bit IEEE 754 floating-point value.

Example:

```java
float price = 25.5f;
```

Notice the `f` suffix.

Why?

Because a decimal floating-point literal such as `25.5` is normally a `double` literal.

The suffix `f` makes it a `float` literal.

Example:

```java
float temperature = 36.5f;

System.out.println(temperature);
```

Output:

```text
36.5
```

## 5.6 double — More Precision for Decimal Values

`double` represents a 64-bit IEEE 754 floating-point value.

Example:

```java
double salary = 45000.75;

double percentage = 89.65;
```

Example:

```java
public class Main {

    public static void main(String[] args) {

        double percentage = 89.65;

        System.out.println(percentage);

    }

}
```

Output:

```text
89.65
```

### float vs double

| Feature | float | double |
|---|---|---|
| Width | 32 bits | 64 bits |
| Precision | Approx. 6–7 decimal digits | Approx. 15–16 decimal digits |
| Literal suffix | `f` | Optional `d` |
| Typical use | Lower-precision floating-point | General floating-point calculations |

### ⚠️ Industry Reality

Floating-point types cannot represent every decimal fraction exactly.

Example:

```java
public class Main {

    public static void main(String[] args) {

        double result = 0.1 + 0.2;

        System.out.println(result);

    }

}
```

You may see:

```text
0.30000000000000004
```

Why?

Because many decimal fractions do not have exact binary floating-point representations.

For financial calculations requiring decimal accuracy, Java provides:

```java
BigDecimal
```

Example:

```java
import java.math.BigDecimal;

public class Main {

    public static void main(String[] args) {

        BigDecimal a = new BigDecimal("0.1");

        BigDecimal b = new BigDecimal("0.2");

        BigDecimal result = a.add(b);

        System.out.println(result);

    }

}
```

Output:

```text
0.3
```

Notice that we used strings to construct the decimal values, avoiding the initial approximation introduced by a `double`.

## 5.7 char — Single UTF-16 Code Unit Box

Imagine tumhe ek letter store karna hai.

Example:

```java
char grade = 'A';
```

Important:

- Single quotes are used for character literals.
- `char` is 16 bits.
- Java `char` represents a UTF-16 code unit.

Example:

```java
public class Main {

    public static void main(String[] args) {

        char grade = 'A';

        System.out.println(grade);

    }

}
```

Output:

```text
A
```

### char vs String

```java
char letter = 'A';

String name = "Aman";
```

| char | String |
|---|---|
| Primitive type | Reference type |
| Single UTF-16 code unit | Sequence of characters |
| Uses single quotes | Uses double quotes |
| 16 bits | Variable-size object representation |

Important: Some Unicode characters require two UTF-16 code units. Therefore, one `char` does not always represent one complete human-readable character.

## 5.8 boolean — Yes/No Box

Imagine your application asks:

"Has the student passed?"

Possible answers:

- Yes.
- No.

Java uses:

```java
boolean passed = true;
```

or:

```java
boolean passed = false;
```

Example:

```java
public class Main {

    public static void main(String[] args) {

        boolean isLoggedIn = true;

        System.out.println(isLoggedIn);

    }

}
```

Output:

```text
true
```

### Important

Java does not treat `0` and `1` as interchangeable boolean values.

Incorrect:

```java
boolean passed = 1;
```

Correct:

```java
boolean passed = true;
```

---

# 🧩 6. Reference Types — Boxes That Refer to Objects

Ab primitive types samajh gaye.

Now imagine tumhare paas ek address book hai. 📒

It contains addresses of different houses.

The address is not the house itself.

Similarly, a reference variable can hold a reference to an object.

### Definition

A reference type is a Java type whose values refer to objects or arrays.

Common examples:

- Classes.
- Interfaces.
- Arrays.
- Strings.
- Enumerations.

### Example: String

```java
String name = "Aman";
```

`String` is not a primitive type.

It is a reference type.

### Example: Array

```java
int[] marks = {90, 85, 95};
```

The variable `marks` refers to an array object.

### Example: Custom Object

```java
class Student {

    String name;

}

public class Main {

    public static void main(String[] args) {

        Student s = new Student();

        s.name = "Aman";

        System.out.println(s.name);

    }

}
```

Conceptually:

```text
      REFERENCE VARIABLE
             |
             ▼
       ┌──────────┐
       │    s     │
       └──────────┘
             |
             ▼
           HEAP
       ┌──────────────┐
       │ Student      │
       │              │
       │ name = Aman  │
       └──────────────┘
```

This is a conceptual model.

The exact physical memory representation is implementation-dependent.

### Primitive vs Reference Types

| Feature | Primitive | Reference |
|---|---|---|
| Examples | `int`, `char`, `boolean` | `String`, arrays, classes |
| Represents | Primitive value | Reference to object/array |
| Can be `null` | No | Yes, where applicable |
| Methods | No instance methods | Objects can provide methods |
| Default field value | Depends on primitive type | `null` |

---

# 🧾 7. Default Values in Java

Imagine tumne cupboard banaya but abhi usmein kuch nahi rakha.

Java fields receive default values when their containing class or object is initialized.

### Primitive Default Values

| Data Type | Default Value |
|---|---|
| `byte` | `0` |
| `short` | `0` |
| `int` | `0` |
| `long` | `0L` |
| `float` | `0.0f` |
| `double` | `0.0d` |
| `char` | `'\u0000'` |
| `boolean` | `false` |

Reference fields receive:

```java
null
```

### Example

```java
public class Main {

    int age;

    double salary;

    boolean passed;

    String name;

    public static void main(String[] args) {

        Main obj = new Main();

        System.out.println(obj.age);

        System.out.println(obj.salary);

        System.out.println(obj.passed);

        System.out.println(obj.name);

    }

}
```

Output:

```text
0
0.0
false
null
```

### Important Interview Point

Local variables do not receive automatic default values.

Example:

```java
public class Main {

    public static void main(String[] args) {

        int age;

        // System.out.println(age);

    }

}
```

The variable must be assigned before use.

---

# 📝 8. What Are Literals?

Imagine tum ek variable box mein actual information rakh rahe ho.

For example:

```java
int age = 20;
```

Here:

- `age` = Variable.
- `20` = Literal.

### Definition

A literal is a source-code representation of a fixed value.

Java provides different kinds of literals.

## 8.1 Integer Literals

```java
int age = 20;
```

The value `20` is an integer literal.

Java supports multiple integer literal formats.

### Decimal

```java
int number = 100;
```

### Binary

```java
int binary = 0b1010;
```

Output:

```text
10
```

### Octal

```java
int octal = 012;
```

Output:

```text
10
```

### Hexadecimal

```java
int hexadecimal = 0xA;
```

Output:

```text
10
```

## 8.2 Floating-Point Literals

```java
double price = 99.99;

float temperature = 36.5f;
```

Suffixes:

- `f` or `F` = float.
- `d` or `D` = double.

## 8.3 Character Literals

```java
char grade = 'A';

char symbol = '#';

char newline = '\n';
```

## 8.4 String Literals

```java
String name = "Aman";

String message = "Welcome to Java!";
```

String literals use double quotes.

## 8.5 Boolean Literals

```java
boolean passed = true;

boolean failed = false;
```

## 8.6 Null Literal

```java
String name = null;
```

`null` represents the absence of an object reference.

It is not a primitive value.

### Quick Revision

| Literal Type | Example |
|---|---|
| Integer | `100` |
| Long | `100L` |
| Float | `10.5f` |
| Double | `10.5` |
| Character | `'A'` |
| String | `"Aman"` |
| Boolean | `true` |
| Null | `null` |
| Binary | `0b1010` |
| Octal | `012` |
| Hexadecimal | `0xA` |

---

# 🔤 9. Variables Naming Rules

Imagine tum apne friends ko nicknames dete ho.

But har naam allowed nahi hota.

Java identifiers also follow naming rules.

### Valid Identifiers

```java
int age;

String studentName;

double totalMarks;

int _count;
```

### Invalid Identifiers

```java
int 2age;

String student-name;

double class;

int first name;
```

Why?

- Identifier cannot begin with a digit.
- Hyphen is not allowed as part of an ordinary identifier.
- Java keywords cannot be used as identifiers.
- Spaces are not allowed.

### Java Naming Conventions

| Element | Convention | Example |
|---|---|---|
| Variable | camelCase | `studentName` |
| Method | camelCase | `calculateTotal()` |
| Class | PascalCase | `StudentDetails` |
| Constant | UPPER_SNAKE_CASE | `MAX_MARKS` |
| Package | Lowercase | `com.example.student` |

### Professional Code Example

Avoid:

```java
int x = 20;

double y = 89.5;
```

Prefer:

```java
int studentAge = 20;

double percentage = 89.5;
```

Meaningful names make code easier to understand and maintain.

---

# 🔄 10. What Is Type Conversion?

Imagine tumhare paas ek small bottle hai.

You want to transfer its water into a bigger bottle.

Easy!

But if you want to transfer a large amount of water into a tiny bottle, some water may overflow.

Java type conversion works with a similar idea.

### Definition

Type conversion is the process of converting a value from one data type to another.

Java supports two important conversion categories:

1. Widening Conversion.
2. Narrowing Conversion.

---

# 🟢 11. Widening Conversion — Small to Larger Type

Imagine tumhare paas ek small box hai.

Now you transfer its value into a type that can represent a wider range of values.

This is called widening primitive conversion.

### Definition

Widening conversion converts a value from a primitive type to another primitive type that can represent a wider range of values according to Java's conversion rules.

Example:

```java
int number = 100;

long result = number;
```

No explicit cast is required.

### Common Widening Paths

```text
byte
  |
  ▼
short
  |
  ▼
int
  |
  ▼
long
  |
  ▼
float
  |
  ▼
double
```

Additional paths:

```text
char → int → long → float → double

short → int → long → float → double
```

Important: This diagram is a simplified view of common widening paths. The full rules are defined by Java's primitive widening conversion rules.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int age = 20;

        double result = age;

        System.out.println(result);

    }

}
```

Output:

```text
20.0
```

### Another Example

```java
byte a = 10;

int b = a;
```

The conversion is automatic.

### Important Precision Warning

Widening does not always mean every value remains exactly representable.

For example:

```java
long number = 16777217L;

float result = number;

System.out.println(result);
```

The output may be:

```text
1.6777216E7
```

Why?

Because `float` cannot exactly represent every large integer.

So remember:

**Widening means a permitted conversion, not necessarily perfect precision preservation.**

---

# 🔴 12. Narrowing Conversion — Larger to Smaller Type

Now imagine tumhare paas ek big box hai.

You want to fit its contents into a smaller box.

Sometimes information may be lost.

This is called narrowing conversion.

### Definition

Narrowing conversion converts a value from one primitive type to another type that may have a smaller range or less precision.

Example:

```java
double price = 99.99;

int result = (int) price;
```

Output:

```text
99
```

The decimal part is discarded.

### Syntax

```java
targetType variable = (targetType) value;
```

### Example

```java
public class Main {

    public static void main(String[] args) {

        double number = 45.89;

        int result = (int) number;

        System.out.println(result);

    }

}
```

Output:

```text
45
```

### Another Example

```java
int number = 130;

byte result = (byte) number;

System.out.println(result);
```

Output:

```text
-126
```

Why?

A byte can represent values from -128 to 127.

The conversion keeps the low-order 8 bits, producing a value of `-126` under Java's narrowing conversion rules.

### Widening vs Narrowing

| Feature | Widening | Narrowing |
|---|---|---|
| Direction | Usually narrower to wider type | Wider to narrower type |
| Explicit cast | Usually not required | Required |
| Information loss | Possible in some cases | More likely |
| Example | `int` → `long` | `double` → `int` |

---

# 🧮 13. Type Promotion in Expressions

Java sometimes promotes smaller integer types while evaluating arithmetic expressions.

Imagine tum two small numbers ko add kar rahe ho.

Java performs the operation using a larger integer type.

### Example

```java
byte a = 10;

byte b = 20;

// byte result = a + b;
```

This produces a compilation error.

Why?

Because binary numeric promotion converts these `byte` operands to `int`.

Therefore, the expression result is `int`.

Correct:

```java
byte a = 10;

byte b = 20;

int result = a + b;
```

### What About short and char?

They are also promoted to `int` in many arithmetic operations.

Example:

```java
char a = 'A';

char b = 1;

int result = a + b;

System.out.println(result);
```

Output:

```text
66
```

Because the Unicode value of `'A'` is 65.

### Engineering Lesson

Do not assume the result of arithmetic has the same type as the operands.

Understand Java's numeric promotion rules.

---

# ⚠️ 14. Overflow — When a Number Becomes Too Big

Imagine ek small box mein bahut saare toys bharne ki koshish kar rahe ho.

Box ki capacity khatam ho jaati hai. 😂

Java integer types also have fixed ranges.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int number = 2147483647;

        number++;

        System.out.println(number);

    }

}
```

Output:

```text
-2147483648
```

Why?

The maximum value of `int` is:

```text
2147483647
```

When it increases by one, the result wraps around according to 32-bit signed integer arithmetic.

### How to Avoid Accidental Overflow

Use a larger suitable type:

```java
long number = 2147483647L;

number++;

System.out.println(number);
```

Output:

```text
2147483648
```

But remember, even `long` has a maximum value.

For arbitrary-precision integer arithmetic, Java provides:

```java
BigInteger
```

Example:

```java
import java.math.BigInteger;

public class Main {

    public static void main(String[] args) {

        BigInteger number =
                new BigInteger("999999999999999999999999999");

        BigInteger result = number.add(BigInteger.ONE);

        System.out.println(result);

    }

}
```

Output:

```text
1000000000000000000000000000
```

---

# 🧪 15. Practical Lab — Build a Student Marks Calculator

Now your senior developer gives you a real task.

### Requirement

Build a program that stores:

- Student name.
- Roll number.
- Marks in three subjects.
- Total marks.
- Percentage.
- Pass/fail status.

### Step 1 — Create Main.java

### Step 2 — Write the Code

```java
public class Main {

    public static void main(String[] args) {

        String studentName = "Aman";

        int rollNumber = 101;

        int subject1 = 85;

        int subject2 = 90;

        int subject3 = 80;

        int totalMarks = subject1 + subject2 + subject3;

        double percentage = totalMarks / 3.0;

        boolean passed = percentage >= 40;

        System.out.println("===== STUDENT REPORT =====");

        System.out.println("Name: " + studentName);

        System.out.println("Roll Number: " + rollNumber);

        System.out.println("Total Marks: " + totalMarks);

        System.out.println("Percentage: " + percentage);

        System.out.println("Passed: " + passed);

    }

}
```

### Expected Output

```text
===== STUDENT REPORT =====
Name: Aman
Roll Number: 101
Total Marks: 255
Percentage: 85.0
Passed: true
```

### Step 3 — Understand Every Variable

| Variable | Data Type | Why? |
|---|---|---|
| `studentName` | String | Stores text |
| `rollNumber` | int | Stores whole number |
| `subject1` | int | Stores marks |
| `totalMarks` | int | Stores sum |
| `percentage` | double | Stores decimal result |
| `passed` | boolean | Stores true/false |

### Step 4 — Investigate an Important Bug

Suppose you write:

```java
double percentage = totalMarks / 3;
```

You may expect a decimal result.

But both operands are integers.

Therefore, integer division happens first.

For example:

```java
int result = 10 / 3;

System.out.println(result);
```

Output:

```text
3
```

Correct approach:

```java
double result = 10 / 3.0;
```

Output:

```text
3.3333333333333335
```

Another option:

```java
double result = (double) 10 / 3;
```

### Developer Lesson

The type of the operands influences the arithmetic operation.

Do not rely on the destination variable's type to change how an expression is evaluated.

---

# 🏢 16. Industry Reality Check

## 🧪 Hypothetical Scenario: Incorrect Salary Calculation in a Payroll Application

Imagine your company develops a payroll application.

A developer writes:

```java
int salary = 25000;

int bonus = 10;

int totalSalary = salary + bonus;
```

But the requirement says:

> Bonus is 10% of the basic salary.

The program produces:

```text
25010
```

Expected:

```text
27500
```

### 🔍 Step 1 — Identify the Problem

The developer stored the bonus percentage as an integer value of `10`.

But they added it directly to salary.

The business rule requires calculating 10% of the salary.

### 🔍 Step 2 — Root Cause

The calculation logic is incorrect.

This is a logical error, not a compilation error.

### 🛠️ Step 3 — Correct Implementation

```java
public class Main {

    public static void main(String[] args) {

        double basicSalary = 25000.0;

        double bonusPercentage = 10.0;

        double bonus =
                basicSalary * bonusPercentage / 100.0;

        double totalSalary = basicSalary + bonus;

        System.out.println("Basic Salary: " + basicSalary);

        System.out.println("Bonus: " + bonus);

        System.out.println("Total Salary: " + totalSalary);

    }

}
```

Output:

```text
Basic Salary: 25000.0
Bonus: 2500.0
Total Salary: 27500.0
```

### 🧪 Step 4 — Test

| Basic Salary | Bonus % | Expected Bonus |
|---:|---:|---:|
| 25000 | 10 | 2500 |
| 30000 | 10 | 3000 |
| 40000 | 15 | 6000 |
| 50000 | 20 | 10000 |

### 🔒 Step 5 — Production Considerations

For a real payroll application, engineers must also consider:

- Decimal precision.
- Currency representation.
- Tax rules.
- Rounding policy.
- Validation.
- Auditability.
- Database storage.

For financial calculations, `BigDecimal` is often preferable to `float` or `double`.

### 💼 Career Connection

Understanding data types is important in:

- Backend development.
- Banking applications.
- E-commerce.
- Android development.
- Database programming.
- Systems programming.
- Financial software.

A wrong data type can create incorrect calculations, unexpected behavior and difficult production bugs.

---

# 🧰 17. Professional Coding Practices

A professional developer does not choose data types randomly.

Consider these practices.

### Practice 1 — Use Meaningful Variable Names

Avoid:

```java
int x = 20;

double y = 80.5;
```

Prefer:

```java
int studentAge = 20;

double examinationPercentage = 80.5;
```

### Practice 2 — Choose Suitable Data Types

For ordinary whole-number values:

```java
int age = 20;
```

For large integer values:

```java
long population = 8000000000L;
```

For ordinary floating-point calculations:

```java
double temperature = 36.5;
```

For decimal financial calculations:

```java
BigDecimal amount = new BigDecimal("99.99");
```

### Practice 3 — Avoid Unnecessary Type Casting

Avoid:

```java
int age = (int) 20.0;
```

Prefer:

```java
int age = 20;
```

### Practice 4 — Use Constants for Fixed Values

Imagine a system where maximum marks are always 100.

You can define:

```java
final int MAX_MARKS = 100;
```

`final` prevents reassignment after initialization.

For a class-level constant:

```java
static final int MAX_MARKS = 100;
```

### Practice 5 — Validate User Input

Do not blindly trust input.

For example:

```java
if (age < 0) {

    System.out.println("Invalid age!");

}
```

Validation rules should reflect the actual application's requirements.

---

# 🧪 18. Internship Debugging Challenges

Let's investigate some common mistakes.

## 🐛 Bug 01 — Incorrect Literal Type

Incorrect:

```java
float price = 99.99;
```

Why?

`99.99` is a double literal.

Correct:

```java
float price = 99.99f;
```

Or use:

```java
double price = 99.99;
```

## 🐛 Bug 02 — Integer Division

Incorrect for a decimal average:

```java
double average = 10 / 3;
```

Output:

```text
3.0
```

Correct:

```java
double average = 10 / 3.0;
```

## 🐛 Bug 03 — Incorrect Character Literal

Incorrect:

```java
char grade = "A";
```

Correct:

```java
char grade = 'A';
```

## 🐛 Bug 04 — Integer Overflow

```java
int number = 2147483647;

number++;
```

The value wraps to the minimum `int` value.

Use a suitable larger type when necessary.

## 🐛 Bug 05 — Null Reference

```java
String name = null;

System.out.println(name.length());
```

This throws:

```text
NullPointerException
```

Because `name` does not refer to a String object.

A simple defensive check:

```java
if (name != null) {

    System.out.println(name.length());

}
```

## 🐛 Bug 06 — Incorrect Boolean Assignment

Incorrect:

```java
boolean isPassed = 1;
```

Correct:

```java
boolean isPassed = true;
```

---

# 🏢 19. How Developers Work With Data in Real Projects

Imagine a Student Management System.

It may have these classes:

```text
student-management/
│
├── Student.java
├── StudentService.java
├── MarksCalculator.java
├── ReportGenerator.java
└── Main.java
```

### Student.java

Stores student information.

```java
public class Student {

    String name;

    int rollNumber;

    double percentage;

    boolean active;

}
```

### MarksCalculator.java

Performs calculations.

```java
public class MarksCalculator {

    double calculatePercentage(int obtained, int total) {

        if (total <= 0) {

            throw new IllegalArgumentException(
                    "Total marks must be positive."
            );

        }

        return (double) obtained / total * 100;

    }

}
```

### Why Separate Responsibilities?

Because one class should not necessarily handle every operation.

Separating responsibilities helps:

- Testing.
- Maintenance.
- Code reuse.
- Debugging.
- Collaboration.

We will develop these ideas further in the OOP chapters.

---

# 🎓 20. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define variable.
2. What is a data type?
3. List all eight primitive data types.
4. Define literal.
5. What is type casting?
6. What is widening conversion?
7. What is narrowing conversion?
8. What is overflow?
9. Differentiate between `float` and `double`.
10. What is the default value of a boolean field?

## Important 5-Mark Questions

1. Explain primitive data types in Java.
2. Differentiate between primitive and reference types.
3. Explain variables and their declaration.
4. Explain different types of literals.
5. Explain widening and narrowing conversion with examples.
6. Explain type promotion in arithmetic expressions.
7. Explain default values of Java data types.

## Important 10-Mark Questions

1. Explain all primitive data types in Java with examples.
2. Explain type conversion and type casting with suitable programs.
3. Explain variables, literals and data types.
4. Explain widening and narrowing conversions in detail.
5. Write a Java program to calculate student percentage using appropriate data types.

### 📝 Exam Answer Strategy

For:

**"Explain primitive data types in Java."**

Use this structure:

1. Definition.
2. Classification.
3. Table of eight primitive types.
4. Size and range.
5. Example of each type.
6. Difference between integer and floating-point types.
7. Conclusion.

---

# 🧩 21. Internship Assignments

These assignments test whether you can apply the chapter independently.

## 🟢 Assignment 01 — Beginner

### Task: Personal Information Manager

Create a program that stores:

- Name.
- Age.
- Height.
- Course.
- Passed status.

Requirements:

1. Choose suitable data types.
2. Initialize all variables.
3. Display all information.
4. Use meaningful variable names.

Skills tested:

- Variables.
- Data types.
- Literals.
- Output statements.

## 🟡 Assignment 02 — Intermediate

### Task: Student Marks Calculator

Store marks for five subjects.

Calculate:

- Total.
- Average.
- Percentage.
- Pass/fail status.

Requirements:

1. Use suitable integer and floating-point types.
2. Avoid accidental integer division.
3. Use boolean for pass/fail.
4. Validate marks.
5. Display a formatted report.

Skills tested:

- Arithmetic.
- Type promotion.
- Variables.
- Conditional logic.
- Validation.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Mini Shopping Cart Calculator

Store:

- Product name.
- Product price.
- Quantity.
- Discount percentage.
- Final amount.

Requirements:

1. Use suitable data types.
2. Calculate subtotal.
3. Calculate discount.
4. Calculate final amount.
5. Handle invalid quantities.
6. Use `BigDecimal` for monetary calculations.
7. Explain why floating-point arithmetic may be unsuitable for exact financial calculations.

Skills tested:

- Type selection.
- Numeric calculations.
- Precision.
- Validation.
- Basic application design.

---

# 🧠 22. Professional Developer Checklist

Before completing this chapter, verify:

| Skill | Completion Criteria |
|---|---|
| Variables | Declare and initialize independently |
| Data types | Choose suitable primitive types |
| Reference types | Understand object references |
| Literals | Identify different literal types |
| Naming | Follow Java naming conventions |
| Widening | Perform automatic conversions |
| Narrowing | Use explicit casting |
| Type promotion | Understand arithmetic expression types |
| Overflow | Recognize range limitations |
| Precision | Understand floating-point limitations |
| Debugging | Fix common type-related errors |
| Practical development | Build a Student Marks Calculator |

---

# 🏁 23. Final Knowledge Check

Try explaining these without looking at the chapter:

1. What is a variable?
2. Why does Java use data types?
3. What are the eight primitive data types?
4. What is the difference between `int` and `long`?
5. Why does a float literal need an `f` suffix?
6. What is the difference between `char` and `String`?
7. What are reference types?
8. What is a literal?
9. What is widening conversion?
10. What is narrowing conversion?
11. Why can `10 / 3` produce `3.0` when assigned to a double?
12. What is integer overflow?
13. Why can `0.1 + 0.2` produce an unexpected decimal representation?
14. Why is `BigDecimal` useful in financial applications?
15. Why should developers validate data?

---

# 🎉 Internship Day 05 — Completion

Today you learned:

- What variables are.
- How Java stores information.
- All eight primitive data types.
- Reference types.
- Default values.
- Literals.
- Naming conventions.
- Widening and narrowing conversions.
- Type promotion.
- Overflow and precision.
- Debugging data-related problems.
- Practical application development.

### 🏅 Your Engineering Mindset

Remember these three rules:

**Rule 1:** Choose the correct data type for the information.

**Rule 2:** Never assume a conversion preserves every bit of information.

**Rule 3:** Always consider invalid inputs, overflow and precision when designing real applications.

You are not just learning how to declare variables.

You are learning how to represent real-world information correctly inside software.

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 06 — Operators, Expressions & Operator Precedence

Next time, imagine your Java program is a calculator. 🧮

It will learn to:

- Add numbers. ➕
- Subtract values. ➖
- Multiply. ✖️
- Divide. ➗
- Compare values. ⚖️
- Make logical decisions. 🧠
- Combine conditions. 🔗

And we will investigate a very funny problem:

```java
int result = 10 + 20 * 5;
```

Why does Java give `110` instead of `150`? 😂

That is where operator precedence enters the story.

**See you in Internship Day 06, Junior Java Developer!** ☕👨‍💻
