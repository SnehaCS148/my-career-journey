# 🧸 Chapter 04 — Structure of a Java Program, Compilation & Execution

### ☕ Java Development Internship — Day 04

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Absolute Beginner → Practical Developer  
**Mission:** Understand, build, execute, debug and explain a Java program independently.

---

# 🎬 1. Welcome to Your First Day as a Java Intern!

Imagine karo tum ek software company mein internship join karte ho. 🏢

Tumhare senior developer tumhe ek task dete hain:

> "Create a Java application that displays student information."

Tum excited hokar laptop open karte ho. 💻

Senior developer tumse poochte hain:

**Senior:** Java program kya hota hai?

**You:** Sir, code likhte hain aur run karte hain. 😂

**Senior:** Achha! Lekin code likhte kahan hain? Program start kahan se hota hai? Compiler kya karta hai? Agar application crash ho gayi toh debug kaise karoge?

**You:** Sir... woh... 😭

**Senior:** Don't worry. Aaj se sab seekhenge.

### 🎯 Today's Internship Objectives

By the end of this chapter, you should be able to:

1. Understand the anatomy of a Java program.
2. Read and explain Java source code.
3. Understand classes, methods, constructors and variables.
4. Understand the traditional `main()` method.
5. Compile and execute Java programs.
6. Understand how IDEs execute programs.
7. Identify compilation, runtime and logical errors.
8. Build a small Java application.
9. Test your application like a developer.
10. Explain your implementation to another engineer.

---

# 🧸 2. First Understand: What Is a Program?

Imagine tum apne younger brother ko instructions dete ho:

1. Go to the kitchen.
2. Take a glass.
3. Fill it with water.
4. Bring it to me.

These are instructions arranged in a particular order.

A computer program is also a collection of instructions that tells a computer what operations to perform.

### Definition

A computer program is a set of instructions written in a programming language to perform a specific task.

### Example

```java
public class Main {

    public static void main(String[] args) {

        System.out.println("Hello Java!");

    }

}
```

This program tells Java to display:

```text
Hello Java!
```

### 🧠 Engineering Perspective

A program is not simply a collection of lines.

A good program should have:

- Clear structure.
- Correct logic.
- Readable code.
- Appropriate naming.
- Predictable behavior.
- Error handling.
- Testable components.

These qualities become increasingly important as projects grow.

---

# 🧱 3. Anatomy of a Java Program

Imagine building a LEGO house. 🧱

You have:

- Walls.
- Doors.
- Windows.
- Roof.
- Rooms.

Each component has a particular purpose.

A Java program also contains different components.

Consider:

```java
public class Main {

    public static void main(String[] args) {

        System.out.println("Welcome to Java!");

    }

}
```

Let's identify its components.

| Component | Example | Purpose |
|---|---|---|
| Class | `Main` | Defines a class |
| Main method | `main()` | Traditional application entry point |
| Statement | `System.out.println()` | Performs an operation |
| String literal | `"Welcome to Java!"` | Represents text |
| Braces | `{ }` | Define code blocks |
| Semicolon | `;` | Terminates this statement |

### General Structure

```java
// Comments

package mypackage;

import java.util.Scanner;

public class Main {

    // Fields

    // Constructors

    // Methods

    public static void main(String[] args) {

        // Program statements

    }

}
```

This is a general structural illustration.

Not every Java program requires every component.

For example, a simple program does not necessarily need a package declaration, constructor or import statement.

---

# 💬 4. Comments — Write Notes for Other Developers

Imagine tum apni notebook mein likhte ho:

"Chapter 4: Important mathematics formulas."

This note helps you understand the content later.

Java comments serve a similar purpose.

### Definition

Comments are explanatory text in source code that is ignored as executable Java instructions.

Java supports three common comment forms.

### 4.1 Single-Line Comment

```java
// This program displays a greeting

System.out.println("Hello!");
```

Starts with:

```java
//
```

### 4.2 Multi-Line Comment

```java
/*
This program displays
a welcome message.
*/
```

Starts with `/*` and ends with `*/`.

### 4.3 Documentation Comment

```java
/**
 * Displays a greeting message.
 */
public static void greet() {

    System.out.println("Hello!");

}
```

Documentation comments can be processed by `javadoc` to generate API documentation.

### 🏢 Internship Practice

Suppose your senior developer reviews this code:

```java
int a = 10;
int b = 20;
int c = a + b;
```

It works, but the variable names are not very descriptive.

Improve it:

```java
int firstNumber = 10;
int secondNumber = 20;

int total = firstNumber + secondNumber;
```

Now the code communicates its purpose more clearly.

**Professional lesson:** Good variable names are often more useful than excessive comments.

---

# 📦 5. Package Declaration — Organizing Your Project

Imagine ek school hai.

Usmein different departments hain:

- Science.
- Mathematics.
- Computer Science.
- English.

Agar sab books ek hi cupboard mein randomly rakh doge, toh search karna difficult hoga.

Packages help organize Java types.

### Definition

A package is a namespace that groups related classes and interfaces.

Example:

```java
package school.students;
```

This declares that the class belongs to the `school.students` package.

### Example Project Structure

```text
StudentManagement/
│
└── src/
    │
    └── school/
        │
        └── students/
            │
            └── Student.java
```

`Student.java`:

```java
package school.students;

public class Student {

    String name;

}
```

### Why Packages Matter

1. Organize large projects.
2. Avoid naming conflicts.
3. Improve maintainability.
4. Support package-based access control.

### Important Rules

- Package declaration must appear before imports and type declarations.
- A source file can contain at most one package declaration.
- A class without an explicit package declaration belongs to the unnamed package.

---

# 📚 6. Import Statements — Use Existing Java Tools

Imagine tum ghar mein screwdriver dhoondh rahe ho.

Tumhe pata hai screwdriver toolbox mein rakha hai.

Java also provides reusable classes through packages.

An import statement allows you to use a type by its simple name.

### Example

```java
import java.util.Scanner;
```

Now you can write:

```java
Scanner input = new Scanner(System.in);
```

Instead of:

```java
java.util.Scanner input =
    new java.util.Scanner(System.in);
```

### Complete Example

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner input = new Scanner(System.in);

        System.out.print("Enter your name: ");

        String name = input.nextLine();

        System.out.println("Welcome, " + name);

        input.close();

    }

}
```

### Wildcard Import

```java
import java.util.*;
```

This allows ordinary type imports from `java.util`.

It does not import subpackages automatically.

### Engineering Note

Import statements do not download libraries.

They only help the compiler resolve type names from available classes and modules.

If an external library is missing from the project's dependencies, writing an import statement alone will not install it.

---

# 🏫 7. Classes — The Blueprint of Your Application

Imagine tum ek house build karna chahte ho.

Architect first blueprint banata hai.

Blueprint tells builders:

- How many rooms?
- Where are the doors?
- Where are the windows?

But blueprint itself is not the actual house.

Similarly, a Java class defines the structure and behavior of objects.

### Definition

A class is a user-defined reference type that describes the fields, methods, constructors and other members associated with its instances and class-level behavior.

### Example

```java
public class Student {

    String name;

    int age;

    void study() {

        System.out.println(name + " is studying.");

    }

}
```

Here:

- `Student` = Class.
- `name` = Instance field.
- `age` = Instance field.
- `study()` = Instance method.

### Creating an Object

```java
Student student = new Student();
```

Now we have created a Student object.

We can assign values:

```java
student.name = "Aman";

student.age = 20;
```

And call its method:

```java
student.study();
```

Output:

```text
Aman is studying.
```

### Class vs Object

| Class | Object |
|---|---|
| Blueprint | Instance created from a class |
| Defines structure | Holds instance state |
| Example: `Student` | Example: `student` |
| Declares methods | Can invoke instance methods |

### 🏢 Internship Task

Your senior developer asks:

"Create a class for an employee."

Think about what information an employee has.

Possible fields:

```java
String name;

int employeeId;

double salary;
```

Possible behavior:

```java
void displayDetails() {
    // Display employee information
}
```

This is how developers translate real-world entities into software models.

---

# 🚪 8. Main Method — The Traditional Entry Point

Every beginner Java developer encounters this:

```java
public static void main(String[] args)
```

Let's understand every part.

Imagine a school building.

Students enter through the main gate.

In a traditional Java application, the launcher begins execution through the main method.

### 8.1 public

`public` is an access modifier.

It makes the method accessible to the launcher from outside the class.

### 8.2 static

`static` means the method belongs to the class rather than requiring an instance.

The traditional launcher can invoke the method without first creating a `Main` object.

### 8.3 void

`void` means the method does not return a value.

### 8.4 main

This is the traditional application entry-point method name.

### 8.5 String[] args

This is an array of strings used for command-line arguments.

Example:

```java
public class Main {

    public static void main(String[] args) {

        System.out.println(args[0]);

    }

}
```

Compile:

```bash
javac Main.java
```

Execute:

```bash
java Main Aman
```

Output:

```text
Aman
```

`args[0]` contains `"Aman"`.

If you execute without providing an argument, accessing `args[0]` will cause an `ArrayIndexOutOfBoundsException`.

### Important Technical Note

The traditional main method is the primary form we will use throughout this course.

Modern Java also supports additional main-method launch forms under its simplified source-file and instance-main features.

---

# 🖨️ 9. System.out.println() — Display Output

Imagine tumhare paas ek microphone hai.

Tum microphone mein bolte ho aur announcement speaker se sunai deti hai.

Java mein:

```java
System.out.println("Hello!");
```

Let's break it down.

### System

`System` is a class in `java.lang`.

### out

`out` is a static field that refers to the standard output stream.

### println()

`println()` is a method of `PrintStream`.

It prints a value and terminates the current line.

### Three Common Output Methods

```java
System.out.print("Hello");

System.out.println(" Java");

System.out.printf("Age: %d%n", 20);
```

Output:

```text
Hello Java
Age: 20
```

| Method | Purpose |
|---|---|
| `print()` | Prints without automatically ending the line |
| `println()` | Prints and terminates the line |
| `printf()` | Prints formatted output |

### Common Format Specifiers

| Specifier | Data |
|---|---|
| `%d` | Integer |
| `%f` | Floating-point |
| `%s` | String |
| `%c` | Character |
| `%b` | Boolean |
| `%n` | Platform-independent line separator |

---

# 🧰 10. Constructors — Initializing Objects

Imagine tum ek new employee ko company mein hire karte ho.

At the beginning, you need to assign:

- Name.
- Employee ID.
- Department.

Java constructors help initialize objects when they are created.

### Definition

A constructor is a special class member invoked during object creation to initialize the newly created object.

### Example

```java
class Student {

    String name;

    int age;

    Student(String studentName, int studentAge) {

        name = studentName;

        age = studentAge;

    }

}
```

Creating an object:

```java
Student s = new Student("Aman", 20);
```

Now the object's fields contain:

```text
name = Aman
age = 20
```

### Constructor Rules

1. Constructor name must match the class name.
2. Constructor has no return type.
3. Constructors can be overloaded.
4. Constructors are not inherited.
5. Constructors cannot be `static`, `final` or `abstract`.
6. If no constructor is declared, the compiler provides a default no-argument constructor.

### Default Constructor vs No-Argument Constructor

These terms are related but not identical.

- A default constructor is implicitly provided by the compiler when no constructor is declared.
- A programmer can explicitly write a no-argument constructor.

Example:

```java
class Student {

    Student() {

        System.out.println("Student object created!");

    }

}
```

This is an explicitly declared no-argument constructor, not an implicit default constructor.

### Constructor vs Method

| Constructor | Method |
|---|---|
| Same name as class | Any valid method name |
| No return type | Has return type or `void` |
| Initializes objects | Performs operations |
| Invoked during object creation | Invoked through method calls |
| Not inherited | Can be inherited subject to access rules |

---

# 🛠️ 11. Methods — Divide Your Work Into Small Tasks

Imagine a restaurant.

Different people perform different tasks:

- Chef prepares food.
- Cashier handles payments.
- Waiter serves customers.

Software developers also divide application logic into smaller methods.

### Definition

A method is a named block of code that performs an operation and may accept parameters and return a result.

### Method Syntax

```java
accessModifier returnType methodName(parameters) {

    // Method body

}
```

Example:

```java
public int add(int a, int b) {

    return a + b;

}
```

Components:

| Component | Meaning |
|---|---|
| `public` | Access modifier |
| `int` | Return type |
| `add` | Method name |
| `int a, int b` | Parameters |
| `return` | Returns the result |

### Method Without Return Value

```java
void greet() {

    System.out.println("Welcome!");

}
```

### Method With Return Value

```java
int square(int number) {

    return number * number;

}
```

### Calling a Method

```java
public class Main {

    static int square(int number) {

        return number * number;

    }

    public static void main(String[] args) {

        int result = square(5);

        System.out.println(result);

    }

}
```

Output:

```text
25
```

### Engineering Practice: Single Responsibility

A method should ideally perform one clearly defined task.

Bad design:

```java
void processEverything() {

    // Read input
    // Calculate salary
    // Save employee
    // Print report
    // Send notification

}
```

Better design:

```java
void readEmployeeInput() {

}

double calculateSalary() {

    return 0.0;

}

void saveEmployee() {

}

void printReport() {

}

void sendNotification() {

}
```

These are illustrative method outlines.

**Professional lesson:** Small, focused methods are easier to understand, test and maintain.

---

# 🧠 12. Three Types of Variables

Java has different variable categories depending on where they are declared.

## 12.1 Instance Variables

Declared inside a class but outside methods, constructors and initializer blocks.

```java
class Student {

    String name;

    int age;

}
```

Each object has its own instance state.

## 12.2 Static Variables

Declared using `static`.

```java
class Student {

    static String schoolName = "ABC School";

}
```

The static field belongs to the class rather than to individual instances.

## 12.3 Local Variables

Declared inside methods, constructors or blocks.

```java
class Student {

    void study() {

        int hours = 2;

        System.out.println(hours);

    }

}
```

### Comparison

| Variable | Declared Where? | Associated With |
|---|---|---|
| Instance | Class body | Individual object |
| Static | Class body with `static` | Class |
| Local | Method or block | Local scope |

### Important Rule

Local variables must be definitely assigned before they are read.

Instance and static fields receive default values.

---

# 🔄 13. Compilation — How Java Understands Your Code

Imagine tumne ek recipe likhi.

But your cooking machine understands only its own instructions.

You need to convert your recipe into a form the machine can process.

Java compiler performs a similar task.

### Definition

Compilation is the process of translating Java source code into JVM class-file bytecode.

Compiler:

```bash
javac
```

### Step-by-Step

Suppose we have:

`Main.java`

```java
public class Main {

    public static void main(String[] args) {

        System.out.println("Hello Java!");

    }

}
```

Compile:

```bash
javac Main.java
```

Generated file:

```text
Main.class
```

### What Does the Compiler Check?

- Syntax rules.
- Type compatibility.
- Variable declarations.
- Method calls.
- Access restrictions.
- Definite assignment.
- Other language constraints.

Example:

```java
int number = "Hello";
```

This produces a compilation error because a `String` cannot be assigned directly to an `int`.

### Important

Compilation does not guarantee that your program will behave correctly.

It only establishes that the source passes the relevant compilation checks.

---

# ⚙️ 14. Execution — How Your Program Runs

After compilation, we have bytecode.

To launch the application:

```bash
java Main
```

The Java launcher starts the JVM and initiates application execution.

### Complete Execution Pipeline

```text
      Main.java
          |
          ▼
      Java Compiler
         javac
          |
          ▼
      Main.class
       Bytecode
          |
          ▼
       Launcher
          |
          ▼
          JVM
          |
          ▼
      Class Loading
          |
          ▼
      Verification
          |
          ▼
      Initialization
          |
          ▼
      Execution Engine
          |
          ▼
        Output
```

### Compilation vs Execution

| Compilation | Execution |
|---|---|
| Source to bytecode | Runs the application |
| `javac` | `java` |
| Generates class files | Produces program behavior |
| Compile-time checks | Runtime operations |

---

# 🔬 15. Your First Developer Lab

Now stop reading for a moment.

You are no longer just a student reading Java theory.

You are a developer implementing a small application. 👨‍💻

## Project: Student Introduction System

### Requirement

Your senior developer gives you this task:

> Build a Java application that stores a student's name and age and displays their information.

### Step 1 — Create Project Folder

Windows:

```powershell
mkdir StudentIntroduction
cd StudentIntroduction
```

Linux:

```bash
mkdir StudentIntroduction
cd StudentIntroduction
```

### Step 2 — Create Source File

Create:

```text
Main.java
```

### Step 3 — Write the Code

```java
public class Main {

    String name;

    int age;

    Main(String studentName, int studentAge) {

        name = studentName;

        age = studentAge;

    }

    void introduce() {

        System.out.println("Student Name: " + name);

        System.out.println("Student Age: " + age);

    }

    public static void main(String[] args) {

        Main student = new Main("Aman", 20);

        student.introduce();

    }

}
```

### Step 4 — Compile

```bash
javac Main.java
```

### Step 5 — Execute

```bash
java Main
```

Expected output:

```text
Student Name: Aman
Student Age: 20
```

### Step 6 — Inspect Generated Files

Windows:

```powershell
dir
```

Linux:

```bash
ls
```

You should find:

```text
Main.java
Main.class
```

### Step 7 — Inspect Bytecode

```bash
javap -c Main
```

Observe how your Java source code has been translated into JVM instructions.

### 🧠 What You Just Practised

- Class declaration.
- Instance fields.
- Constructor.
- Method.
- Object creation.
- Main method.
- Compilation.
- Execution.
- Bytecode inspection.

This is a complete beginner-level development workflow.

---

# 🧪 16. Testing Your Java Program

Professional developers do not simply write code and assume it works.

They test it.

Imagine your application displays student details.

What happens if:

- Name is empty?
- Age is zero?
- Age is negative?
- Student is created with different information?

We should investigate these cases.

### Basic Test Table

| Test Case | Input | Expected Result |
|---|---|---|
| TC-01 | Aman, 20 | Correct student information |
| TC-02 | Rahul, 19 | Correct student information |
| TC-03 | Sneha, 21 | Correct student information |

### Negative Test Cases

| Test Case | Input | Expected Behavior |
|---|---|---|
| TC-04 | Empty name | Reject or handle empty name |
| TC-05 | Age = -5 | Reject invalid age |
| TC-06 | Age = 0 | Apply the application's age rules |

### Improve Your Program

```java
public class Main {

    String name;

    int age;

    Main(String name, int age) {

        this.name = name;

        this.age = age;

    }

    boolean isValid() {

        return name != null
                && !name.isBlank()
                && age > 0;

    }

    void display() {

        if (!isValid()) {

            System.out.println("Invalid student information!");

            return;

        }

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

    }

    public static void main(String[] args) {

        Main student = new Main("Aman", 20);

        student.display();

    }

}
```

Output:

```text
Name: Aman
Age: 20
```

### What Improved?

We added:

- Input validation.
- A separate validation method.
- Early return for invalid information.
- `this` to distinguish fields from constructor parameters.

We will study `this` in detail in a later chapter.

### Important Technical Note

`String.isBlank()` was introduced in Java 11.

This example works with Java 25.

---

# 🐛 17. Debugging — Become a Code Detective

Imagine tumhare program mein an error aa gaya.

A beginner might randomly change code until it works.

A professional developer investigates the cause.

### Three Important Error Categories

## 17.1 Syntax / Compilation Errors

These occur when source code violates Java language rules.

Example:

```java
System.out.println("Hello")
```

Missing semicolon.

Correct:

```java
System.out.println("Hello");
```

## 17.2 Runtime Errors

These occur while the program is executing.

Example:

```java
public class Main {

    public static void main(String[] args) {

        int result = 10 / 0;

        System.out.println(result);

    }

}
```

This compiles, but integer division by zero throws `ArithmeticException`.

## 17.3 Logical Errors

The program executes, but produces an incorrect result.

Example:

```java
int length = 10;

int width = 5;

int area = length + width;
```

The program runs.

But rectangle area should be:

```java
int area = length * width;
```

### Comparison

| Error | Example | When Detected |
|---|---|---|
| Compilation | Missing semicolon | Compilation |
| Runtime | Division by zero | Execution |
| Logical | Wrong formula | Testing or observation |

### 🕵️ Debugging Workflow

When something goes wrong:

1. Reproduce the error.
2. Read the complete error message.
3. Identify the failing line.
4. Inspect variable values.
5. Understand the root cause.
6. Make the smallest appropriate correction.
7. Run the program again.
8. Test related cases.

**Developer rule:** Fix the root cause, not just the visible symptom.

---

# 🏢 18. Industry Reality Check

## 🧪 Hypothetical Scenario: Student Management Application Crashes

Imagine your company is developing a Student Management System.

The application receives student records from users.

One day, a user submits an invalid student record.

The application crashes.

Your senior developer assigns you the investigation.

### Step 1 — Reproduce the Problem

Suppose this code exists:

```java
public class Main {

    public static void main(String[] args) {

        int[] marks = {80, 90, 85};

        System.out.println(marks[5]);

    }

}
```

It compiles successfully.

But during execution:

```text
ArrayIndexOutOfBoundsException
```

### Step 2 — Identify the Root Cause

The array contains three elements.

Valid indexes:

```text
0
1
2
```

The program attempts to access index `5`.

### Step 3 — Correct the Implementation

```java
public class Main {

    public static void main(String[] args) {

        int[] marks = {80, 90, 85};

        int index = 5;

        if (index >= 0 && index < marks.length) {

            System.out.println(marks[index]);

        } else {

            System.out.println("Invalid marks index!");

        }

    }

}
```

### Step 4 — Test

| Index | Expected |
|---|---|
| 0 | 80 |
| 1 | 90 |
| 2 | 85 |
| 5 | Invalid index |
| -1 | Invalid index |

### Step 5 — Engineering Review

Your senior developer asks:

"Why did this happen?"

A good explanation:

> The application accessed an array position outside its valid range. The root cause was missing index validation. I added a bounds check and verified both valid and invalid inputs.

Congratulations! 🎉

You have just practised a basic software engineering debugging workflow.

### Career Connection

These skills matter in:

- Backend development.
- Android application development.
- Software testing.
- API development.
- Production debugging.
- Open-source contributions.

---

# 🏢 19. How Professional Java Projects Are Organized

A small Java program may contain only one file.

A professional application may contain hundreds or thousands of files.

Consider this simplified project:

```text
student-management/
│
├── src/
│   │
│   ├── main/
│   │   │
│   │   └── java/
│   │       │
│   │       └── com/example/student/
│   │           │
│   │           ├── Main.java
│   │           ├── Student.java
│   │           ├── StudentService.java
│   │           └── StudentRepository.java
│   │
│   └── test/
│       │
│       └── java/
│
├── pom.xml
│
├── README.md
│
└── .gitignore
```

This is a simplified Maven-style project structure.

Let's understand the files.

| File | Responsibility |
|---|---|
| `Main.java` | Application entry point |
| `Student.java` | Student data model |
| `StudentService.java` | Application/business logic |
| `StudentRepository.java` | Data access responsibility |
| `pom.xml` | Maven build configuration |
| `README.md` | Project documentation |
| `.gitignore` | Files Git should ignore |

### Why Divide Code?

Imagine putting the entire company inside one room.

The manager, accountant, developer and security guard all doing everything together.

Chaos! 😂

Software projects use separation of responsibilities to make code easier to maintain.

We will explore proper object-oriented design in later chapters.

---

# 🎓 20. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define a Java class.
2. What is the main method?
3. Define constructor.
4. What are comments?
5. What is a package?
6. What is an import statement?
7. Define method.
8. What is bytecode?
9. What is the purpose of `System.out.println()`?
10. Differentiate between `print()` and `println()`.

## Important 5-Mark Questions

1. Explain the structure of a Java program with an example.
2. Explain different types of comments.
3. Explain the main method and its components.
4. Explain constructors with an example.
5. Differentiate between instance, static and local variables.
6. Explain the compilation and execution process.
7. Explain packages and import statements.

## Important 10-Mark Questions

1. Explain the structure of a Java program with a suitable example.
2. Describe the complete compilation and execution process.
3. Explain the main method and its components.
4. Explain classes, objects, constructors and methods.
5. Write a Java program and explain each component.

### 📝 How to Write a 10-Mark Answer

For:

**"Explain the structure of a Java program with an example."**

Follow this order:

1. Definition.
2. General structure.
3. Comments.
4. Package declaration.
5. Import statements.
6. Class declaration.
7. Fields and methods.
8. Main method.
9. Complete program.
10. Output and explanation.

---

# 🧩 21. Internship Assignments

Ab tumhe actual tasks diye ja rahe hain.

Don't just read them.

Implement them yourself.

## 🟢 Assignment 01 — Beginner

### Task: Personal Introduction Application

Create a program that displays:

```text
================================
       STUDENT PROFILE
================================

Name: Aman
Course: B.Tech CSE
Year: Second Year
Goal: Software Engineer

================================
```

Requirements:

- Create a class.
- Use the main method.
- Use variables.
- Display output using `println()`.

**Skills Tested:**

- Basic syntax.
- Variables.
- Class structure.
- Output statements.

## 🟡 Assignment 02 — Intermediate

### Task: Student Information Manager

Create a `Student` class.

Fields:

```java
String name;

int age;

String course;
```

Requirements:

1. Create a parameterized constructor.
2. Create a method named `displayDetails()`.
3. Create at least three student objects.
4. Display their information.

**Skills Tested:**

- Object creation.
- Constructors.
- Instance variables.
- Methods.
- Code organization.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Employee Salary Calculator

Create an `Employee` class.

Fields:

```java
String name;

double basicSalary;
```

Requirements:

1. Create a constructor.
2. Create a method to calculate HRA.
3. Create a method to calculate DA.
4. Create a method to calculate gross salary.
5. Display employee details.
6. Validate invalid salary values.

For this exercise, use these hypothetical rules:

- HRA = 20% of basic salary.
- DA = 10% of basic salary.
- Gross salary = Basic salary + HRA + DA.

Example:

```text
Employee: Aman

Basic Salary: 20000
HRA: 4000
DA: 2000

Gross Salary: 26000
```

**Skills Tested:**

- Class design.
- Constructors.
- Methods.
- Arithmetic.
- Validation.
- Basic application development.

---

# 🧠 22. Professional Developer Checklist

Before marking this chapter complete, verify that you can:

| Skill | Completion Criteria |
|---|---|
| Read Java code | Explain each major component |
| Write a class | Create a class independently |
| Write a method | Accept parameters and return values |
| Create objects | Use constructors |
| Use comments | Document code appropriately |
| Compile | Use `javac` |
| Execute | Use `java` |
| Inspect bytecode | Use `javap -c` |
| Debug | Identify common errors |
| Test | Test valid and invalid inputs |
| Explain | Describe your implementation clearly |

---

# 🏁 23. Final Knowledge Check

Try answering without reading the chapter again.

1. What is a Java program?
2. Why do we organize code into classes?
3. What is the purpose of the traditional main method?
4. Why is `static` used in the traditional main method?
5. What is the difference between constructor and method?
6. What happens during compilation?
7. What happens during execution?
8. Why can a program compile successfully but crash?
9. What is the difference between runtime and logical errors?
10. Why do professional developers divide applications into smaller classes and methods?

---

# 🎉 Internship Day 04 — Completion

Today you learned how to:

- Understand Java program structure.
- Write classes and methods.
- Create and initialize objects.
- Use the main method.
- Compile and execute Java code.
- Inspect bytecode.
- Debug common errors.
- Test application behavior.
- Build a small student application.
- Explain your code like a developer.

### 🏅 Your New Engineering Mindset

Remember:

**A programmer asks:** "How do I write this code?"

**An engineer asks:**

- What problem am I solving?
- Why is this design appropriate?
- What happens with invalid input?
- How will I test it?
- How will another developer understand it?
- What happens when the application grows?

That is the difference between simply learning syntax and learning software engineering.

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 05 — Variables, Data Types, Literals & Type Conversion

### Upcoming Mission: Understanding How Java Stores Information

Imagine your application stores:

- Student names. 👤
- Student ages. 🎂
- Examination marks. 📝
- Fees. 💰
- Attendance status. ✅

Should all this information be stored in the same type of variable?

No!

Next chapter, we will understand how Java stores different kinds of information, chooses appropriate data types, and converts values safely.

**See you in the next training session, Junior Developer!** ☕👨‍💻
