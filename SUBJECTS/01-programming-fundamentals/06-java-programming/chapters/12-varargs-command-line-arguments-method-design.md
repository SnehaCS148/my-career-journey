# Chapter 12 — Varargs, Command-Line Arguments & Method Design

### ☕ Java Programming Internship — Day 12

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Build flexible methods, accept variable numbers of arguments, understand command-line inputs and design reusable methods.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What Varargs are.
2. Why Varargs are needed.
3. Varargs syntax.
4. How Varargs work internally.
5. Varargs and arrays.
6. Varargs with different data types.
7. Varargs with method overloading.
8. Rules and restrictions of Varargs.
9. Command-line arguments.
10. The `main()` method and `String[] args`.
11. How to pass arguments through a terminal.
12. How to convert command-line input into numbers.
13. Method design principles.
14. Method cohesion and single responsibility.
15. Input validation and error handling.
16. Practical Java applications.
17. Industry-level method design.

---

# 🧸 2. First Understand the Problem — Why Do We Need Varargs?

Imagine you are developing a calculator.

You need a method to add numbers.

Initially:

```java
static int add(int a, int b) {

    return a + b;

}
```

You can call it like this:

```java
System.out.println(add(10, 20));
```

Output:

```text
30
```

But what if you want to add three numbers?

You create another method:

```java
static int add(int a, int b, int c) {

    return a + b + c;

}
```

What about four numbers?

```java
static int add(int a, int b, int c, int d) {

    return a + b + c + d;

}
```

Now imagine adding 50 numbers.

Do you really want 50 different methods?

No! 😂

This is where Varargs becomes useful.

---

# 🚀 3. What Are Varargs?

### Definition

Varargs stands for **Variable Arguments**.

It allows a method to accept zero or more arguments of the same declared parameter type.

Simple language:

**Ek method ko jitne arguments dene hain, de sakte ho — bina har count ke liye alag method banaye.**

### Syntax

```java
returnType methodName(dataType... variableName) {

    // method body

}
```

Notice:

```java
...
```

Three dots!

These three dots are called the **ellipsis**.

They tell Java that this parameter is a variable-length argument.

### Example

```java
public class Main {

    static int add(int... numbers) {

        int sum = 0;

        for (int number : numbers) {

            sum += number;

        }

        return sum;

    }

    public static void main(String[] args) {

        System.out.println(add(10, 20));

        System.out.println(add(10, 20, 30));

        System.out.println(add(10, 20, 30, 40, 50));

    }

}
```

### Output

```text
30
60
150
```

Amazing! 🎉

One method handles different numbers of arguments.

---

# 🔍 4. Understand Varargs Step by Step

Let's understand this method:

```java
static int add(int... numbers)
```

Break it into pieces:

| Part | Meaning |
|---|---|
| `static` | Method belongs to the class |
| `int` | Return type |
| `add` | Method name |
| `int...` | Variable number of integer arguments |
| `numbers` | Parameter name |

When you call:

```java
add(10, 20, 30);
```

Java makes the arguments available inside the method as an integer array.

Conceptually:

```java
int[] numbers = {10, 20, 30};
```

So internally, you can work with `numbers` like an array.

### Visual Explanation

```text
Method Call:

add(10, 20, 30, 40)

          |
          ▼

     Varargs Method

          |
          ▼

 int[] numbers = {
     10, 20, 30, 40
 }

          |
          ▼

    Loop Through Array

          |
          ▼

      Calculate Sum

          |
          ▼

       Return 100
```

### Important

Varargs is implemented using an array parameter.

This means:

- You can use loops.
- You can access elements using indexes.
- You can use `.length`.
- You can pass an existing compatible array.

Example:

```java
public class Main {

    static void display(int... numbers) {

        for (int i = 0; i < numbers.length; i++) {

            System.out.println(numbers[i]);

        }

    }

    public static void main(String[] args) {

        display(10, 20, 30);

    }

}
```

Output:

```text
10
20
30
```

---

# 🧠 5. Varargs Can Accept Zero Arguments!

This is one of the interesting features.

Look at this:

```java
public class Main {

    static void display(int... numbers) {

        System.out.println(numbers.length);

    }

    public static void main(String[] args) {

        display();

        display(10);

        display(10, 20);

    }

}
```

Output:

```text
0
1
2
```

Why?

Because Varargs allows zero or more arguments.

When no arguments are supplied, the method receives an empty array.

### Visual Explanation

```text
display()

numbers = { }

length = 0


display(10)

numbers = {10}

length = 1


display(10, 20)

numbers = {10, 20}

length = 2
```

### Real-World Use

This is useful when:

- Creating logging methods.
- Building flexible calculators.
- Creating utility methods.
- Accepting multiple values.
- Formatting messages.

---

# 🧩 6. Varargs vs Normal Array Parameters

You already studied arrays in Chapter 10.

Now let's connect arrays with Varargs.

### Normal Array Parameter

```java
static void display(int[] numbers) {

    for (int number : numbers) {

        System.out.println(number);

    }

}
```

Calling it:

```java
int[] values = {10, 20, 30};

display(values);
```

### Varargs Parameter

```java
static void display(int... numbers) {

    for (int number : numbers) {

        System.out.println(number);

    }

}
```

Calling it:

```java
display(10, 20, 30);
```

### Comparison

| Array Parameter | Varargs Parameter |
|---|---|
| Accepts an array argument | Accepts zero or more individual arguments |
| Uses `int[]` | Uses `int...` |
| Array is generally required at the call site | Individual arguments can be supplied |
| Works with array operations | Also works with array operations internally |

### Important Connection

These two declarations represent the same parameter type at the bytecode level:

```java
static void display(int[] numbers)
```

```java
static void display(int... numbers)
```

You cannot declare both as separate overloads in the same class because their signatures conflict.

---

# 🛠️ 7. Varargs With Different Data Types

Varargs can be used with different parameter types.

## 7.1 Integer Varargs

```java
static void printNumbers(int... numbers) {

    for (int n : numbers) {

        System.out.println(n);

    }

}
```

## 7.2 String Varargs

```java
static void printNames(String... names) {

    for (String name : names) {

        System.out.println(name);

    }

}
```

## 7.3 Double Varargs

```java
static double calculateAverage(double... marks) {

    if (marks.length == 0) {

        return 0.0;

    }

    double sum = 0;

    for (double mark : marks) {

        sum += mark;

    }

    return sum / marks.length;

}
```

Complete example:

```java
public class Main {

    static void printNames(String... names) {

        for (String name : names) {

            System.out.println(name);

        }

    }

    static double calculateAverage(double... marks) {

        if (marks.length == 0) {

            return 0.0;

        }

        double sum = 0;

        for (double mark : marks) {

            sum += mark;

        }

        return sum / marks.length;

    }

    public static void main(String[] args) {

        printNames("Aman", "Rahul", "Sneha");

        double average = calculateAverage(80, 90, 85);

        System.out.println("Average: " + average);

    }

}
```

Output:

```text
Aman
Rahul
Sneha
Average: 85.0
```

---

# ⚖️ 8. Varargs With Normal Parameters

Can a method have normal parameters and Varargs together?

Yes!

But there is an important rule.

**Varargs must be the last parameter in a method declaration.**

### Correct Example

```java
public class Main {

    static void display(String message, int... numbers) {

        System.out.println(message);

        for (int number : numbers) {

            System.out.println(number);

        }

    }

    public static void main(String[] args) {

        display("Numbers:", 10, 20, 30);

    }

}
```

Output:

```text
Numbers:
10
20
30
```

Here:

- `message` is a normal parameter.
- `numbers` is a Varargs parameter.

### Incorrect Example

```java
static void display(int... numbers, String message) {

}
```

This causes a compilation error.

Why?

Because the Varargs parameter is not the last parameter.

### Correct Version

```java
static void display(String message, int... numbers) {

}
```

### Another Example

```java
static void studentDetails(String name, int age, String... subjects) {

    System.out.println(name);

    System.out.println(age);

    for (String subject : subjects) {

        System.out.println(subject);

    }

}
```

Calling:

```java
studentDetails(
    "Aman",
    20,
    "Java",
    "Python",
    "Data Structures"
);
```

---

# ⚠️ 9. Important Rules of Varargs

Memorize these rules.

### Rule 01 — Only One Varargs Parameter

A method cannot have multiple Varargs parameters.

Incorrect:

```java
static void test(int... a, String... b) {

}
```

### Rule 02 — Varargs Must Be Last

Incorrect:

```java
static void test(int... numbers, String name) {

}
```

Correct:

```java
static void test(String name, int... numbers) {

}
```

### Rule 03 — Varargs Can Accept Zero Arguments

```java
display();
```

Valid.

### Rule 04 — Varargs Works Like an Array Inside the Method

```java
static void display(int... values) {

    System.out.println(values.length);

}
```

### Rule 05 — Varargs Is Optional at the Call Site

You can pass individual values:

```java
display(10, 20, 30);
```

Or an array:

```java
int[] values = {10, 20, 30};

display(values);
```

### Rule 06 — Avoid Ambiguous Overloading

Consider:

```java
static void show(int... values) {

    System.out.println("Varargs");

}

static void show(int value) {

    System.out.println("Single integer");

}
```

Calling:

```java
show(10);
```

Output:

```text
Single integer
```

The fixed-arity method is preferred over the Varargs method when both are applicable in this situation.

### Rule 07 — Beware of Null

Consider:

```java
static void display(String... values) {

    System.out.println(values.length);

}
```

These calls are different:

```java
display();
```

This passes an empty array.

```java
display((String[]) null);
```

This passes a null array reference.

The second call causes a NullPointerException when the method accesses `values.length`.

Also, a call like:

```java
display(null);
```

can produce a compiler warning and is treated as a null array argument in this context, rather than as a one-element array containing null.

Use explicit casts or avoid ambiguous null calls.

---

# 🔄 10. Varargs and Method Overloading

You already studied method overloading in Chapter 9.

Let's combine both concepts.

### What Is Method Overloading?

Method overloading means defining multiple methods with the same name but different parameter lists.

Example:

```java
public class Calculator {

    static int add(int a, int b) {

        return a + b;

    }

    static int add(int a, int b, int c) {

        return a + b + c;

    }

}
```

Now let's add Varargs.

```java
public class Calculator {

    static int add(int a, int b) {

        return a + b;

    }

    static int add(int... numbers) {

        int sum = 0;

        for (int n : numbers) {

            sum += n;

        }

        return sum;

    }

    public static void main(String[] args) {

        System.out.println(add(10, 20));

        System.out.println(add(10, 20, 30));

        System.out.println(add(10, 20, 30, 40));

    }

}
```

Output:

```text
30
60
100
```

### Why Does It Work?

For:

```java
add(10, 20);
```

Java selects the fixed-parameter method.

For:

```java
add(10, 20, 30);
```

The Varargs method is selected.

### Method Resolution — Beginner View

Java generally considers applicable methods in phases.

1. Fixed-arity methods without variable-arity invocation.
2. Methods applicable through loose invocation conversions.
3. Variable-arity methods.

This is why an applicable fixed-arity method is generally preferred over a Varargs method.

### Developer Tip

Avoid creating too many overloaded methods that behave almost identically.

A clear Varargs method may be easier to maintain.

---

# 🧮 11. Practical Lab 01 — Flexible Calculator

Your senior developer gives you your first Varargs assignment.

### Requirement

Create a calculator that:

1. Accepts multiple integers.
2. Calculates their sum.
3. Calculates their product.
4. Finds the maximum value.
5. Finds the minimum value.

### Complete Program

```java
public class Main {

    static int sum(int... numbers) {

        int total = 0;

        for (int number : numbers) {

            total += number;

        }

        return total;

    }

    static long product(int... numbers) {

        long result = 1;

        for (int number : numbers) {

            result *= number;

        }

        return result;

    }

    static int maximum(int... numbers) {

        if (numbers.length == 0) {

            throw new IllegalArgumentException(
                "At least one number is required"
            );

        }

        int max = numbers[0];

        for (int number : numbers) {

            if (number > max) {

                max = number;

            }

        }

        return max;

    }

    static int minimum(int... numbers) {

        if (numbers.length == 0) {

            throw new IllegalArgumentException(
                "At least one number is required"
            );

        }

        int min = numbers[0];

        for (int number : numbers) {

            if (number < min) {

                min = number;

            }

        }

        return min;

    }

    public static void main(String[] args) {

        System.out.println("Sum: " + sum(10, 20, 30));

        System.out.println("Product: " + product(2, 3, 4));

        System.out.println("Maximum: " + maximum(10, 50, 20));

        System.out.println("Minimum: " + minimum(10, 50, 20));

    }

}
```

### Output

```text
Sum: 60
Product: 24
Maximum: 50
Minimum: 10
```

### Dry Run — Sum

Input:

```java
sum(10, 20, 30);
```

Internally:

```text
numbers = {10, 20, 30}

total = 0

Iteration 1:
total = 0 + 10 = 10

Iteration 2:
total = 10 + 20 = 30

Iteration 3:
total = 30 + 30 = 60
```

Return:

```text
60
```

### Complexity Analysis

| Operation | Time Complexity |
|---|---|
| Sum | O(n) |
| Product | O(n) |
| Maximum | O(n) |
| Minimum | O(n) |

Here, `n` represents the number of supplied arguments.

Note: The product method can overflow a `long` for sufficiently large inputs. Production code should define its numeric range or use a suitable arbitrary-precision type.

---

# 💻 12. Introduction to Command-Line Arguments

Now let's move to the second half of today's internship.

Imagine you create a Java application.

Normally, you run it and then enter data through Scanner.

But sometimes you want to provide input directly when launching the program.

For example:

```bash
java Main Aman 20
```

Here:

- `Aman` is the first argument.
- `20` is the second argument.

These are called **Command-Line Arguments**.

### Definition

Command-line arguments are values supplied to a program when it is launched through a command-line interface.

Simple language:

**Program start karte waqt terminal se jo extra values dete hain, woh command-line arguments hain.**

---

# 🧠 13. Understanding String[] args

You have already seen this line many times:

```java
public static void main(String[] args)
```

But what is `String[] args`?

Let's break it down.

| Part | Meaning |
|---|---|
| `public` | Accessible to the launcher |
| `static` | Can be invoked without creating an object |
| `void` | Returns no value |
| `main` | Entry-point method name |
| `String[]` | Array of Strings |
| `args` | Parameter name |

The Java launcher supplies command-line arguments through this String array.

### Example

```java
public class Main {

    public static void main(String[] args) {

        System.out.println(args[0]);

    }

}
```

Suppose you run:

```bash
java Main Aman
```

Output:

```text
Aman
```

Why?

Because:

```text
args[0] = "Aman"
```

### Multiple Arguments

Program:

```java
public class Main {

    public static void main(String[] args) {

        System.out.println(args[0]);

        System.out.println(args[1]);

        System.out.println(args[2]);

    }

}
```

Command:

```bash
java Main Aman Singh Java
```

Output:

```text
Aman
Singh
Java
```

### Visual Representation

```text
Terminal:

java Main Aman Singh Java

             |
             ▼

      String[] args

      ┌────────────┐
      │ args[0]    │ → Aman
      ├────────────┤
      │ args[1]    │ → Singh
      ├────────────┤
      │ args[2]    │ → Java
      └────────────┘
```

Remember:

**Array indexing starts from zero.**

---

# 🧪 14. Practical Lab 02 — Student Information System

Let's create a program that accepts student details through the terminal.

### Requirement

Accept:

- Student name.
- Age.
- Course.

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        if (args.length < 3) {

            System.out.println(
                "Usage: java Main <name> <age> <course>"
            );

            return;

        }

        String name = args[0];

        String age = args[1];

        String course = args[2];

        System.out.println("Student Information");

        System.out.println("-------------------");

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

        System.out.println("Course: " + course);

    }

}
```

### Compile

```bash
javac Main.java
```

### Execute

```bash
java Main Aman 20 CSE
```

### Output

```text
Student Information
-------------------
Name: Aman
Age: 20
Course: CSE
```

### Important

The arguments are Strings.

Even though you entered:

```text
20
```

Java receives:

```java
"20"
```

Not:

```java
20
```

This is an important concept.

---

# 🔢 15. Converting Command-Line Arguments Into Numbers

Suppose you want to calculate the sum of two numbers.

You execute:

```bash
java Main 10 20
```

Java receives:

```java
args[0] = "10";

args[1] = "20";
```

But addition requires numeric values.

We need conversion.

### Integer Conversion

Use:

```java
Integer.parseInt()
```

Example:

```java
String value = "100";

int number = Integer.parseInt(value);

System.out.println(number + 50);
```

Output:

```text
150
```

### Double Conversion

Use:

```java
Double.parseDouble()
```

Example:

```java
String value = "85.5";

double marks = Double.parseDouble(value);

System.out.println(marks + 5);
```

Output:

```text
90.5
```

### Common Conversion Methods

| Method | Conversion |
|---|---|
| `Integer.parseInt()` | String → int |
| `Long.parseLong()` | String → long |
| `Double.parseDouble()` | String → double |
| `Float.parseFloat()` | String → float |
| `Boolean.parseBoolean()` | String → boolean |

### Important Error

What happens if you execute:

```bash
java Main hello
```

And your code contains:

```java
int number = Integer.parseInt(args[0]);
```

You get:

```text
NumberFormatException
```

Because `"hello"` cannot be parsed as an integer.

A professional developer validates inputs and handles expected conversion failures.

---

# 🧮 16. Practical Lab 03 — Command-Line Calculator

Now let's create a calculator using command-line arguments.

### Requirement

Accept two numbers and an operator.

Example:

```bash
java Main 10 20 +
```

Expected:

```text
Result: 30.0
```

### Complete Program

```java
public class Main {

    public static void main(String[] args) {

        if (args.length != 3) {

            System.out.println(
                "Usage: java Main <number1> <number2> <operator>"
            );

            return;

        }

        try {

            double a = Double.parseDouble(args[0]);

            double b = Double.parseDouble(args[1]);

            String operator = args[2];

            double result;

            switch (operator) {

                case "+":

                    result = a + b;

                    break;

                case "-":

                    result = a - b;

                    break;

                case "*":

                    result = a * b;

                    break;

                case "/":

                    if (b == 0) {

                        System.out.println(
                            "Error: Division by zero"
                        );

                        return;

                    }

                    result = a / b;

                    break;

                default:

                    System.out.println("Invalid operator");

                    return;

            }

            System.out.println("Result: " + result);

        } catch (NumberFormatException e) {

            System.out.println(
                "Error: Please provide valid numbers"
            );

        }

    }

}
```

### Execution Examples

Addition:

```bash
java Main 10 20 +
```

Output:

```text
Result: 30.0
```

Subtraction:

```bash
java Main 50 20 -
```

Output:

```text
Result: 30.0
```

Multiplication:

```bash
java Main 10 5 "*"
```

Output:

```text
Result: 50.0
```

Division:

```bash
java Main 100 5 /
```

Output:

```text
Result: 20.0
```

### Why Quote the Multiplication Operator?

In many shells, `*` has a special meaning called wildcard expansion.

Quoting it prevents the shell from interpreting it as a wildcard.

---

# 🖥️ 17. Running Java Programs From Different Environments

As a developer, you may use:

- Windows PowerShell.
- Windows Command Prompt.
- Linux Terminal.
- macOS Terminal.
- VS Code.
- IntelliJ IDEA.

The basic Java compilation and execution commands are the same.

### Step 01 — Create a File

Create:

```text
Main.java
```

### Step 02 — Write the Program

```java
public class Main {

    public static void main(String[] args) {

        for (String argument : args) {

            System.out.println(argument);

        }

    }

}
```

### Step 03 — Compile

```bash
javac Main.java
```

This generates:

```text
Main.class
```

### Step 04 — Execute

```bash
java Main Hello Java
```

Output:

```text
Hello
Java
```

### Step 05 — Check Arguments Count

```java
System.out.println(args.length);
```

For:

```bash
java Main Hello Java Developer
```

Output:

```text
3
```

### Important

Do not include `.class` when launching the traditional class-based application:

Correct:

```bash
java Main
```

Incorrect:

```bash
java Main.class
```

---

# 📦 18. Handling Arguments Containing Spaces

Suppose you want to pass:

```text
Aman Singh
```

If you execute:

```bash
java Main Aman Singh
```

Java receives two arguments:

```text
args[0] = "Aman"

args[1] = "Singh"
```

But what if you want one argument containing the full name?

Use quotation marks.

```bash
java Main "Aman Singh"
```

Now:

```text
args[0] = "Aman Singh"
```

This is useful for:

- Full names.
- File paths containing spaces.
- Search queries.
- Messages.
- Configuration values.

---

# 🧠 19. Command-Line Arguments vs Scanner

You already learned Scanner in earlier chapters.

Now compare both approaches.

### Scanner

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter your name: ");

        String name = sc.nextLine();

        System.out.println("Hello " + name);

        sc.close();

    }

}
```

Here the user enters input after the program starts.

### Command-Line Arguments

```java
public class Main {

    public static void main(String[] args) {

        String name = args[0];

        System.out.println("Hello " + name);

    }

}
```

Run:

```bash
java Main Aman
```

### Comparison Table

| Scanner | Command-Line Arguments |
|---|---|
| Reads input during execution | Receives arguments when launching |
| Can accept interactive input | Values are supplied at startup |
| Can repeatedly request input | Initial argument list is fixed |
| Useful for interactive programs | Useful for scripts and automated execution |
| Reads from an input source such as `System.in` | Uses `String[] args` |

### Industry Examples

Command-line arguments are commonly used for:

- Build tools.
- Developer utilities.
- Automation scripts.
- Batch processing.
- File conversion applications.
- Configuration-driven programs.

---

# 🏗️ 20. Professional Method Design

Now comes the most important engineering concept of this chapter.

You know how to write methods.

But do you know how to design good methods?

Imagine your senior gives you a task:

"Create a Student Management System."

A beginner might write everything inside `main()`.

```java
public class Main {

    public static void main(String[] args) {

        // Read student details

        // Validate student details

        // Calculate percentage

        // Calculate grade

        // Display student report

        // Save student information

    }

}
```

This may work for a tiny program.

But as the application grows, it becomes difficult to understand, test and maintain.

Professional developers divide responsibilities into smaller methods.

---

# 🧩 21. What Is Method Design?

### Definition

Method design is the process of organizing program functionality into well-defined methods with clear responsibilities, parameters, return values and behavior.

Simple language:

**Har method ko ek clear kaam do.**

Think of a school:

- Teacher teaches.
- Accountant handles fees.
- Librarian handles books.

If the librarian starts collecting school fees, confusion will happen. 😂

Similarly, a method should have a clear purpose.

---

# 🎯 22. Single Responsibility Principle — Beginner Introduction

A method should ideally perform one well-defined task.

This is closely related to the Single Responsibility Principle (SRP), which is formally associated with software design at the class/module level.

### Bad Design

```java
static void processStudent() {

    // Read student details

    // Validate details

    // Calculate marks

    // Calculate grade

    // Print report

}
```

This method has too many responsibilities.

### Better Design

```java
static boolean isValidMarks(int marks) {

    return marks >= 0 && marks <= 100;

}

static char calculateGrade(int marks) {

    if (marks >= 90) {

        return 'A';

    } else if (marks >= 75) {

        return 'B';

    } else if (marks >= 60) {

        return 'C';

    } else {

        return 'D';

    }

}

static void displayReport(String name, int marks, char grade) {

    System.out.println("Name: " + name);

    System.out.println("Marks: " + marks);

    System.out.println("Grade: " + grade);

}
```

Each method has a focused responsibility.

---

# 🔄 23. Method Design Principles

Let's understand the principles one by one.

## Principle 01 — Meaningful Method Names

Bad:

```java
static void x() {

}
```

Good:

```java
static void calculateStudentPercentage() {

}
```

A method name should communicate its purpose.

## Principle 02 — Keep Methods Focused

A method should not perform unrelated tasks.

For example:

```java
calculateTotalMarks()
```

should calculate total marks, not also save files and display menus.

## Principle 03 — Use Parameters Properly

Bad:

```java
static void calculate() {

    int a = 10;

    int b = 20;

}
```

Better:

```java
static int calculate(int a, int b) {

    return a + b;

}
```

Now the method can work with different inputs.

## Principle 04 — Return Useful Results

Bad:

```java
static void calculate(int a, int b) {

    System.out.println(a + b);

}
```

Better:

```java
static int calculate(int a, int b) {

    return a + b;

}
```

Why?

The calling method can reuse the returned value.

```java
int result = calculate(10, 20);

System.out.println(result);
```

## Principle 05 — Avoid Too Many Parameters

A method requiring too many unrelated parameters can become difficult to use.

Example:

```java
static void createStudent(
    String name,
    int age,
    String email,
    String address,
    String course,
    int semester,
    double percentage
) {

}
```

For a larger application, a dedicated Student class may be a better design.

We will study classes and objects more deeply in upcoming chapters.

## Principle 06 — Validate Inputs

Never blindly trust external input.

Example:

```java
static int divide(int a, int b) {

    if (b == 0) {

        throw new IllegalArgumentException(
            "Divisor cannot be zero"
        );

    }

    return a / b;

}
```

## Principle 07 — Avoid Unnecessary Global State

Methods should preferably receive required information through parameters rather than relying on unrelated mutable global variables.

This makes methods easier to test and reuse.

---

# 🧪 24. Practical Lab 04 — Student Result Processing System

Now combine your previous knowledge.

### Requirements

Create methods for:

1. Validating marks.
2. Calculating percentage.
3. Calculating grade.
4. Displaying the report.

### Complete Program

```java
public class Main {

    static boolean isValidMarks(int... marks) {

        if (marks.length == 0) {

            return false;

        }

        for (int mark : marks) {

            if (mark < 0 || mark > 100) {

                return false;

            }

        }

        return true;

    }

    static double calculatePercentage(int... marks) {

        if (!isValidMarks(marks)) {

            throw new IllegalArgumentException(
                "Invalid marks"
            );

        }

        int total = 0;

        for (int mark : marks) {

            total += mark;

        }

        return (double) total / marks.length;

    }

    static char calculateGrade(double percentage) {

        if (percentage >= 90) {

            return 'A';

        } else if (percentage >= 75) {

            return 'B';

        } else if (percentage >= 60) {

            return 'C';

        } else {

            return 'D';

        }

    }

    static void displayReport(
        String name,
        double percentage,
        char grade
    ) {

        System.out.println("\nStudent Result");

        System.out.println("----------------");

        System.out.println("Name: " + name);

        System.out.printf(
            "Percentage: %.2f%%%n",
            percentage
        );

        System.out.println("Grade: " + grade);

    }

    public static void main(String[] args) {

        String name = "Aman";

        int[] marks = {85, 90, 80, 95, 75};

        if (!isValidMarks(marks)) {

            System.out.println("Invalid marks");

            return;

        }

        double percentage = calculatePercentage(marks);

        char grade = calculateGrade(percentage);

        displayReport(name, percentage, grade);

    }

}
```

### Output

```text
Student Result
----------------
Name: Aman
Percentage: 85.00%
Grade: B
```

### What Did We Learn?

We combined:

- Methods.
- Parameters.
- Return values.
- Varargs.
- Arrays.
- Loops.
- Conditional statements.
- Validation.
- Method design.

### Important Engineering Detail

The example uses `int... marks` and also passes an existing `int[]`.

This works because Varargs uses an array parameter internally.

Also, the grade thresholds here are illustrative application rules, not a universal grading policy.

---

# 🏢 25. Industry Reality Check — Hypothetical Production Incident

## Scenario: A Command-Line Tool Fails During Automated Deployment

Imagine your company has a Java utility that processes student records.

A developer runs:

```bash
java StudentTool Aman 20 CSE
```

But the application crashes when someone runs:

```bash
java StudentTool Aman
```

Why?

The program expects three arguments but receives only one.

The code directly accesses:

```java
String age = args[1];

String course = args[2];
```

This causes an `ArrayIndexOutOfBoundsException`.

### Step 1 — Identify the Problem

The program assumes all required arguments are always present.

### Step 2 — Root Cause

Missing input validation.

### Step 3 — Correct the Implementation

```java
public class StudentTool {

    public static void main(String[] args) {

        if (args.length != 3) {

            System.out.println(
                "Usage: java StudentTool <name> <age> <course>"
            );

            return;

        }

        String name = args[0];

        try {

            int age = Integer.parseInt(args[1]);

            String course = args[2];

            if (age <= 0) {

                System.out.println("Invalid age");

                return;

            }

            System.out.println("Student: " + name);

            System.out.println("Age: " + age);

            System.out.println("Course: " + course);

        } catch (NumberFormatException e) {

            System.out.println("Age must be a valid integer");

        }

    }

}
```

### Step 4 — Test Different Inputs

| Command | Expected Result |
|---|---|
| `java StudentTool Aman 20 CSE` | Valid |
| `java StudentTool Aman` | Usage message |
| `java StudentTool Aman abc CSE` | Invalid age |
| `java StudentTool Aman -5 CSE` | Invalid age |
| `java StudentTool Aman 20` | Usage message |

### Step 5 — Engineering Lessons

A reliable command-line application should:

- Validate argument count.
- Validate data types.
- Validate business rules.
- Display clear usage instructions.
- Handle invalid inputs gracefully.
- Return appropriate process exit codes when required.

### Career Connection

These skills are useful when building:

- Java CLI tools.
- Build automation systems.
- Android development utilities.
- Data processing programs.
- Testing tools.
- Deployment scripts.

---

# 🧠 26. Method Design — Testing and Debugging

A method should not only work.

It should also be testable.

Consider:

```java
static int add(int a, int b) {

    return a + b;

}
```

You can test it independently.

Expected:

```text
add(10, 20) = 30
add(0, 0) = 0
add(-5, 5) = 0
```

### Basic Test Class

```java
public class Main {

    static int add(int a, int b) {

        return a + b;

    }

    public static void main(String[] args) {

        System.out.println(add(10, 20) == 30);

        System.out.println(add(0, 0) == 0);

        System.out.println(add(-5, 5) == 0);

    }

}
```

Output:

```text
true
true
true
```

These are simple manual checks.

In larger projects, developers use automated testing frameworks such as JUnit.

### What Should You Test?

For Varargs methods:

- Zero arguments.
- One argument.
- Multiple arguments.
- Negative values.
- Large values.
- Empty arrays.
- Null arrays where applicable.

For command-line programs:

- No arguments.
- Too few arguments.
- Too many arguments.
- Invalid numbers.
- Arguments containing spaces.
- Unexpected symbols.

---

# ⚡ 27. Complexity Analysis

Let's understand the time complexity of some methods.

Suppose `n` is the number of supplied arguments.

| Operation | Time Complexity |
|---|---|
| Reading one Varargs element | O(1) |
| Calculating sum | O(n) |
| Calculating average | O(n) |
| Finding maximum | O(n) |
| Finding minimum | O(n) |
| Printing all arguments | O(n) |
| Checking argument count | O(1) |

### Space Complexity

Varargs uses an array representation.

When individual arguments are passed, Java generally creates an array to hold them.

That requires O(n) space for the argument array.

If an existing compatible array is passed, that array can be passed directly.

---

# 🎓 28. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define Varargs.
2. What is the syntax of Varargs?
3. What is an ellipsis?
4. Can Varargs accept zero arguments?
5. What is the relationship between Varargs and arrays?
6. What are command-line arguments?
7. What is the purpose of `String[] args`?
8. What is `args.length`?
9. What is `Integer.parseInt()`?
10. What is method design?
11. Why should Varargs be the last parameter?
12. Can a method have multiple Varargs parameters?

## Important 5-Mark Questions

1. Explain Varargs with an example.
2. Differentiate between arrays and Varargs.
3. Explain Varargs with normal parameters.
4. Explain Varargs with method overloading.
5. Explain command-line arguments with an example.
6. Explain the purpose of `String[] args`.
7. Explain conversion of command-line arguments into integers.
8. Explain important principles of method design.
9. Explain input validation in command-line applications.

## Important 10-Mark Questions

1. Explain Varargs in Java with syntax, rules and examples.
2. Write a Java program to calculate the sum of variable numbers of arguments.
3. Explain command-line arguments with a suitable Java program.
4. Write a Java program to accept two numbers and an operator through command-line arguments and perform calculations.
5. Explain Varargs and method overloading.
6. Differentiate between normal array parameters and Varargs.
7. Explain method design principles with examples.
8. Write a Java program using Varargs to calculate average, maximum and minimum.
9. Explain how command-line arguments are passed to the main method.

### AKTU Answer-Writing Strategy

For a 10-mark Varargs question:

1. Definition.
2. Syntax.
3. Explanation of ellipsis.
4. Rules.
5. Java program.
6. Output.
7. Advantages.
8. Applications.

For command-line arguments:

1. Definition.
2. `main(String[] args)` explanation.
3. Argument indexing.
4. Compilation and execution commands.
5. Java program.
6. Output.

---

# 💼 29. Internship Assignments

Your senior developer has assigned three tasks.

Do not immediately copy solutions. Design your methods first.

## 🟢 Assignment 01 — Beginner

### Flexible Calculator

Create methods using Varargs to:

1. Calculate sum.
2. Calculate product.
3. Calculate average.
4. Find maximum.
5. Find minimum.

Requirements:

- Handle zero arguments.
- Handle negative numbers.
- Avoid invalid array access.
- Use meaningful method names.

Skills tested:

- Varargs.
- Arrays.
- Loops.
- Conditional statements.
- Return values.

## 🟡 Assignment 02 — Intermediate

### Command-Line Student Management Tool

Create a Java program that accepts:

```bash
java StudentTool Aman 20 CSE 85 90 80
```

The application should:

1. Read the student name.
2. Read the age.
3. Read the course.
4. Read multiple marks.
5. Validate the input.
6. Calculate the average.
7. Calculate the grade.
8. Display a formatted report.

Requirements:

- Use `String[] args`.
- Convert numeric values.
- Handle invalid input.
- Separate logic into methods.
- Use clear error messages.

Skills tested:

- Command-line arguments.
- Parsing.
- Varargs.
- Method design.
- Validation.

## 🔴 Assignment 03 — Engineering Challenge

### Mini Command-Line Utility

Build a command-line application with commands such as:

```bash
java Utility add 10 20 30
```

```bash
java Utility average 80 90 85
```

```bash
java Utility max 10 50 30
```

```bash
java Utility reverse "Hello Java"
```

Requirements:

- Support multiple commands.
- Validate argument count.
- Parse numbers safely.
- Use reusable methods.
- Use Varargs where appropriate.
- Handle invalid commands.
- Display usage instructions.
- Keep business logic separate from command parsing.

Skills tested:

- CLI application design.
- Method decomposition.
- Varargs.
- String processing.
- Error handling.
- Testing.
- Software architecture fundamentals.

---

# 🧠 30. Final Knowledge Check

Answer these without looking at the notes.

1. What is Varargs?
2. What does the ellipsis (`...`) represent?
3. Can Varargs accept zero arguments?
4. How does Java represent Varargs internally?
5. Can you use loops with Varargs?
6. Can you pass an existing array to a Varargs method?
7. Why must Varargs be the last parameter?
8. Can a method have two Varargs parameters?
9. How does Varargs work with method overloading?
10. Which method is generally preferred: an applicable fixed-arity overload or a Varargs overload?
11. What are command-line arguments?
12. What does `String[] args` represent?
13. Why are command-line arguments initially Strings?
14. How do you convert a String to an integer?
15. What happens if you parse `"hello"` using `Integer.parseInt()`?
16. How do you pass an argument containing spaces?
17. What is the difference between Scanner and command-line arguments?
18. What is method design?
19. Why should methods have clear responsibilities?
20. What is input validation?
21. Why should methods return useful results when appropriate?
22. What is the relationship between method design and maintainability?

---

# 🏁 31. Internship Day 12 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Varargs | Understand variable-length arguments |
| Ellipsis | Understand `...` syntax |
| Varargs Array | Understand internal array representation |
| Zero Arguments | Handle empty Varargs |
| Array Compatibility | Pass arrays to Varargs methods |
| Normal Parameters | Combine normal and Varargs parameters |
| Overloading | Understand Varargs overload resolution |
| CLI | Understand command-line execution |
| `String[] args` | Access command-line inputs |
| Argument Indexing | Read arguments using indexes |
| Parsing | Convert Strings to numeric values |
| Validation | Handle invalid input |
| Method Design | Create reusable methods |
| Testing | Test edge cases |
| Complexity | Analyze simple method operations |

---

# 🎉 Congratulations, Junior Java Developer!

You have completed another important part of Java Fundamentals.

Today you learned:

- Variable-length arguments.
- Varargs syntax.
- Ellipsis.
- Varargs and arrays.
- Varargs with different types.
- Varargs restrictions.
- Varargs and method overloading.
- Command-line arguments.
- `String[] args`.
- Terminal-based Java execution.
- Parsing and validation.
- Method design.
- Single Responsibility Principle introduction.
- Practical CLI application development.

### 🏅 Remember These Three Things

**1. Varargs**

```java
static void display(int... numbers)
```

One method, variable number of arguments.

**2. Command-Line Arguments**

```java
public static void main(String[] args)
```

Values supplied when launching the program.

**3. Good Method Design**

```java
static int calculateSum(int a, int b)
```

A method should have a clear responsibility and useful behavior.

A beginner writes methods.

A programmer reuses methods.

An engineer designs methods that are readable, testable, maintainable and reliable.

**That's the difference between learning Java syntax and learning software engineering.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 13 — Introduction to OOP, Classes & Objects

Imagine you are developing a complete Android application.

You need to represent:

- Students.
- Teachers.
- Courses.
- Devices.
- Users.
- Messages.

Will you create hundreds of unrelated variables?

No! 😂

You need a better way to represent real-world entities in software.

That's where **Object-Oriented Programming (OOP)** comes in.

In the next chapter, we will learn:

- What is OOP?
- Procedural vs Object-Oriented Programming.
- Classes.
- Objects.
- Fields and methods.
- Object creation.
- Reference variables.
- Object state and behavior.
- Constructors introduction.
- Real-world object modelling.
- Practical Student Management System.

**Get ready. We are entering the world of Object-Oriented Programming!** 🧑‍💻
