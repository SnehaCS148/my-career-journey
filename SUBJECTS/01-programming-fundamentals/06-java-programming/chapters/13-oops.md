
# Chapter 13 — Introduction to OOP, Classes & Objects

### ☕ Java Programming Internship — Day 13

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Understand Object-Oriented Programming, design classes, create objects and model real-world entities using Java.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What is Object-Oriented Programming?
2. Why do we need OOP?
3. Procedural Programming vs OOP.
4. Real-world objects and programming objects.
5. Classes.
6. Objects.
7. Fields and methods.
8. Object state and behavior.
9. Class declaration and syntax.
10. Object creation using `new`.
11. Reference variables.
12. Multiple objects.
13. Object state independence.
14. Object initialization.
15. Instance variables vs local variables.
16. Static vs instance members.
17. `this` keyword introduction.
18. Object memory model.
19. Practical class design.
20. Industry-level object modelling.

**Important:** Constructors, `this`, `static` and object lifecycle will be studied deeply in Chapter 14. Today, we will understand their basic connections with classes and objects.

---

# 🧸 2. First Understand the Real-World Concept

Imagine your college.

There are hundreds of students.

Every student has:

- Name.
- Age.
- Roll number.
- Course.
- Percentage.

Every student can also perform actions:

- Attend classes.
- Submit assignments.
- Give examinations.
- View results.

Let's consider one student:

**Student 1**

```text
Name: Aman
Age: 20
Roll Number: 101
Course: CSE

Actions:
- Attend class
- Submit assignment
- View result
```

Another student:

**Student 2**

```text
Name: Rahul
Age: 21
Roll Number: 102
Course: CSE

Actions:
- Attend class
- Submit assignment
- View result
```

Notice something?

Both students have the same types of information and abilities.

Only their individual data is different.

This is exactly where OOP becomes useful.

We can create one common blueprint called:

**Student**

And use that blueprint to create multiple students.

---

# 🏗️ 3. What Is Object-Oriented Programming (OOP)?

### Definition

Object-Oriented Programming is a programming paradigm that organizes software around objects, which combine data and behavior.

Simple language:

**OOP mein hum program ko objects ke form mein organize karte hain.**

An object generally contains:

1. Data — what it knows.
2. Behavior — what it can do.

### Example

Think about a smartphone.

📱 Smartphone data:

- Brand.
- Model.
- Price.
- Battery percentage.

📱 Smartphone behavior:

- Make a call.
- Send a message.
- Play music.
- Charge battery.

In programming:

```text
             SMARTPHONE OBJECT

        ┌────────────────────────┐
        │         DATA           │
        │                        │
        │ Brand                  │
        │ Model                  │
        │ Price                  │
        │ Battery                │
        │                        │
        ├────────────────────────┤
        │       BEHAVIOUR        │
        │                        │
        │ makeCall()             │
        │ sendMessage()          │
        │ playMusic()            │
        │ chargeBattery()        │
        │                        │
        └────────────────────────┘
```

### Technical Terminology

| Term | Meaning |
|---|---|
| Data | Information stored in an object |
| Field | Variable declared inside a class |
| Method | Function declared inside a class |
| State | Current values of an object's data |
| Behavior | Actions an object can perform |
| Class | Blueprint used to create objects |
| Object | Runtime instance of a class |

---

# 🤔 4. Why Do We Need OOP?

Let's first understand the problem with a procedural-style approach.

Suppose you want to manage three students.

### Without OOP

```java
public class Main {

    public static void main(String[] args) {

        String student1Name = "Aman";
        int student1Age = 20;

        String student2Name = "Rahul";
        int student2Age = 21;

        String student3Name = "Sneha";
        int student3Age = 19;

        System.out.println(student1Name);

        System.out.println(student2Name);

        System.out.println(student3Name);

    }

}
```

This works.

But imagine managing:

- 100 students.
- 500 students.
- 10,000 students.

Your code can become difficult to manage.

### Problems

1. Too many separate variables.
2. Repeated code.
3. Difficult maintenance.
4. Poor organization.
5. Difficult expansion.
6. Data and related operations are separated.

### OOP Solution

Create one Student class.

```java
class Student {

    String name;

    int age;

}
```

Now create multiple objects.

```java
Student student1 = new Student();

Student student2 = new Student();

Student student3 = new Student();
```

Each object has its own instance fields.

Much cleaner! 😎

### Important Clarification

OOP is not the only way to organize large applications.

Procedural, functional and other programming approaches are also useful.

OOP is especially useful when modelling entities with related state and behavior.

---

# 🏛️ 5. Four Major Principles of OOP

Before understanding classes and objects deeply, let's know the four famous OOP principles.

These are:

1. Encapsulation.
2. Inheritance.
3. Polymorphism.
4. Abstraction.

### 5.1 Encapsulation 🔒

Encapsulation means combining data and related methods within a class while controlling access to internal state.

Example:

A bank account should not allow random code to directly modify its balance.

```java
class BankAccount {

    private double balance;

    public void deposit(double amount) {

        if (amount > 0) {

            balance += amount;

        }

    }

    public double getBalance() {

        return balance;

    }

}
```

Here:

- `balance` is private.
- External code cannot directly access it.
- The `deposit()` method controls how money is added.

We will study encapsulation properly in Chapter 15.

### 5.2 Inheritance 👨‍👦

Inheritance allows one class to acquire accessible fields and methods from another class.

Example:

```text
             Animal
                |
          ┌─────┴─────┐
          |           |
         Dog         Cat
```

A Dog and Cat can inherit common behavior from Animal.

We will study inheritance in Chapter 16.

### 5.3 Polymorphism 🎭

Polymorphism means one interface or reference can represent different forms of behavior.

Example:

```java
Animal animal = new Dog();
```

Another object:

```java
Animal animal = new Cat();
```

The same method call can produce different behavior depending on the actual object.

We will study polymorphism in Chapter 17.

### 5.4 Abstraction 🎨

Abstraction means exposing essential functionality while hiding unnecessary implementation details.

Example:

When you use an ATM:

- You enter your PIN.
- Select withdrawal.
- Receive money.

You do not need to understand the internal banking network implementation.

We will study abstraction in Chapter 18.

### Quick Summary

| OOP Principle | Main Idea |
|---|---|
| Encapsulation | Protect and organize data |
| Inheritance | Reuse and extend existing classes |
| Polymorphism | Different implementations through common interfaces |
| Abstraction | Hide implementation details |

---

# 🧱 6. What Is a Class?

Now comes the most important concept of today's chapter.

### Definition

A class is a user-defined reference type that serves as a blueprint for creating objects.

Simple language:

**Class ek design ya blueprint hoti hai.**

Imagine a house architect creates a blueprint.

The blueprint describes:

- Number of rooms.
- Doors.
- Windows.
- Kitchen.
- Bathroom.

But the blueprint itself is not a physical house.

Similarly:

A class describes the structure and behavior of objects.

### Real-World Example

```text
                CLASS: CAR

        ┌─────────────────────────┐
        │          DATA           │
        │                         │
        │ brand                   │
        │ color                   │
        │ speed                   │
        │ price                   │
        │                         │
        ├─────────────────────────┤
        │        METHODS          │
        │                         │
        │ start()                 │
        │ accelerate()            │
        │ brake()                 │
        │ stop()                  │
        │                         │
        └─────────────────────────┘
```

This is the design.

Actual cars can be created using this design.

### Java Class Syntax

```java
class ClassName {

    // Fields

    // Methods

}
```

Example:

```java
class Student {

    String name;

    int age;

    void study() {

        System.out.println("Student is studying");

    }

}
```

Let's understand each part.

| Code | Meaning |
|---|---|
| `class` | Keyword used to declare a class |
| `Student` | Class name |
| `String name` | Instance field |
| `int age` | Instance field |
| `study()` | Instance method |

### Naming Convention

Java class names generally use PascalCase.

Examples:

```java
Student
BankAccount
Smartphone
EmployeeDetails
StudentManagementSystem
```

Avoid:

```java
student
bankaccount
smartphone
```

The second group is technically possible, but it does not follow standard Java naming conventions.

---

# 🧸 7. What Is an Object?

Now imagine we have a Student class.

Can the class itself attend a lecture?

No! 😂

The blueprint cannot sit in the classroom.

We need an actual student object.

### Definition

An object is a runtime instance of a class.

Simple language:

**Class blueprint hai, object us blueprint se bani actual entity hai.**

### Example

```java
class Student {

    String name;

    int age;

}
```

Creating an object:

```java
public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

    }

}
```

Here:

```java
new Student()
```

Creates a new Student object.

### Visual Representation

```text
              CLASS

             Student

        ┌────────────────┐
        │ name           │
        │ age            │
        └────────────────┘

                 |
                 | Create Object
                 ▼

             OBJECT

        ┌────────────────┐
        │ name = null    │
        │ age = 0        │
        └────────────────┘
```

Remember:

A class defines the structure.

An object is an actual instance created from that structure.

---

# 🛠️ 8. Creating Objects in Java

Let's understand object creation step by step.

### Syntax

```java
ClassName referenceVariable = new ClassName();
```

Example:

```java
Student student1 = new Student();
```

Break it down:

| Part | Meaning |
|---|---|
| `Student` | Reference variable type |
| `student1` | Reference variable name |
| `new` | Creates an object |
| `Student()` | Invokes a constructor |

Important: `Student()` invokes a constructor. We will study constructors in detail in Chapter 14.

### Step 01 — Declare a Class

```java
class Student {

    String name;

    int age;

}
```

### Step 02 — Create an Object

```java
Student student1 = new Student();
```

### Step 03 — Assign Values

```java
student1.name = "Aman";

student1.age = 20;
```

### Step 04 — Display Values

```java
System.out.println(student1.name);

System.out.println(student1.age);
```

Complete program:

```java
class Student {

    String name;

    int age;

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.name = "Aman";

        student1.age = 20;

        System.out.println(student1.name);

        System.out.println(student1.age);

    }

}
```

Output:

```text
Aman
20
```

Congratulations! 🎉

You just created your first Java object.

---

# 🔍 9. Understanding the Dot Operator

You have seen this:

```java
student1.name = "Aman";
```

And:

```java
student1.age = 20;
```

What is the dot (`.`)?

The dot operator is used to access members of an object or class, subject to Java's access rules.

Example:

```java
student1.name
```

Means access the `name` field through `student1`.

Similarly:

```java
student1.age
```

Means access the `age` field through `student1`.

For an instance method:

```java
student1.study();
```

This invokes the `study()` method on that object.

---

# 🧩 10. Fields and Methods

A class generally contains fields and methods.

Let's understand both.

## 10.1 Fields

Fields are variables declared directly inside a class, outside methods, constructors and initializer blocks.

Example:

```java
class Student {

    String name;

    int age;

    double percentage;

}
```

Here:

- `name` is a field.
- `age` is a field.
- `percentage` is a field.

These are instance fields because they are not declared using `static`.

They belong to individual objects.

## 10.2 Methods

Methods define operations that objects or classes can perform.

Example:

```java
class Student {

    String name;

    int age;

    void study() {

        System.out.println(name + " is studying");

    }

}
```

Here:

`study()` is an instance method.

### Complete Example

```java
class Student {

    String name;

    int age;

    void study() {

        System.out.println(name + " is studying");

    }

    void attendClass() {

        System.out.println(name + " is attending class");

    }

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.name = "Aman";

        student1.age = 20;

        student1.study();

        student1.attendClass();

    }

}
```

Output:

```text
Aman is studying
Aman is attending class
```

---

# 🧠 11. Object State and Behavior

These two terms are extremely important in OOP.

### State

State means the current values of an object's fields.

Example:

```java
Student student1 = new Student();

student1.name = "Aman";

student1.age = 20;
```

The current state is:

```text
name = Aman
age = 20
```

If the age changes:

```java
student1.age = 21;
```

The object's state changes.

### Behavior

Behavior means the operations an object can perform.

Example:

```java
void study() {

    System.out.println("Studying");

}
```

The `study()` method represents behavior.

### Comparison

| State | Behavior |
|---|---|
| Describes what an object knows | Describes what an object does |
| Represented through fields | Represented through methods |
| Example: name, age | Example: study(), attendClass() |

### Real-World Example

A smartphone:

State:

- Battery = 80%.
- Volume = 50%.
- Brand = Xiaomi.

Behavior:

- Call.
- Play music.
- Increase volume.
- Charge.

---

# 👥 12. Creating Multiple Objects

This is where OOP becomes powerful.

One class can create many objects.

Example:

```java
class Student {

    String name;

    int age;

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        Student student2 = new Student();

        Student student3 = new Student();

        student1.name = "Aman";

        student1.age = 20;

        student2.name = "Rahul";

        student2.age = 21;

        student3.name = "Sneha";

        student3.age = 19;

        System.out.println(student1.name);

        System.out.println(student2.name);

        System.out.println(student3.name);

    }

}
```

Output:

```text
Aman
Rahul
Sneha
```

### Visual Representation

```text
               CLASS
              Student

       ┌──────────────────┐
       │ name             │
       │ age              │
       └──────────────────┘
                 |
       ┌─────────┼──────────┐
       |         |          |
       ▼         ▼          ▼

   student1  student2   student3

   ┌───────┐  ┌───────┐  ┌───────┐
   │ Aman  │  │ Rahul │  │ Sneha │
   │  20   │  │  21   │  │  19   │
   └───────┘  └───────┘  └───────┘
```

Each object has its own instance fields.

Changing one student's age does not automatically change the others.

Example:

```java
student1.age = 25;
```

Now:

```text
student1.age = 25
student2.age = 21
student3.age = 19
```

This is called independent object state.

---

# 🔗 13. Understanding Reference Variables

This is an important concept for programming and interviews.

Look at:

```java
Student student1 = new Student();
```

Many beginners think:

"`student1` is the object."

Not exactly!

`student1` is a reference variable that holds a reference to the object.

### Understand the Difference

```java
Student student1 = new Student();
```

Conceptually:

```text
student1 ─────────► Student Object
```

The variable refers to the object.

### Another Example

```java
Student student1 = new Student();

student1.name = "Aman";

Student student2 = student1;
```

What happens now?

Does Java create a second Student object?

No!

Both references point to the same object.

```text
student1 ─────┐
              |
              ▼
        Student Object
        ┌─────────────┐
        │ name = Aman │
        └─────────────┘
              ▲
              |
student2 ─────┘
```

Now execute:

```java
student2.name = "Rahul";
```

What will happen?

Both references still point to the same object.

Therefore:

```java
System.out.println(student1.name);
```

Output:

```text
Rahul
```

Surprised? 😎

Let's see the complete program.

```java
class Student {

    String name;

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.name = "Aman";

        Student student2 = student1;

        student2.name = "Rahul";

        System.out.println(student1.name);

        System.out.println(student2.name);

    }

}
```

Output:

```text
Rahul
Rahul
```

### Important

Assignment of an object reference copies the reference value, not the object itself.

This is closely related to Java's pass-by-value behavior, which you studied in Chapter 9.

---

# 🧪 14. What Happens When We Create an Object?

Consider:

```java
Student student1 = new Student();
```

There are three important parts to understand.

### Part 1 — Reference Declaration

```java
Student student1;
```

This declares a local reference variable.

It does not create a Student object.

### Part 2 — Object Creation

```java
new Student();
```

This creates a Student instance and invokes its constructor.

### Part 3 — Reference Assignment

```java
student1 = new Student();
```

The reference to the newly created object is assigned to `student1`.

### Complete Statement

```java
Student student1 = new Student();
```

Combines declaration, object creation and reference assignment.

### Memory Concept

A simplified conceptual model:

```text
             STACK FRAME

        ┌──────────────────┐
        │ student1         │
        │ reference        │
        └────────┬─────────┘
                 |
                 ▼
             HEAP AREA

        ┌──────────────────┐
        │ Student Object   │
        │                  │
        │ name = null      │
        │ age = 0          │
        └──────────────────┘
```

Important technical note:

This is a conceptual memory diagram.

The Java Language Specification does not require every JVM to physically implement memory in exactly this layout. JVM implementations may optimize object allocation and storage.

---

# 🎁 15. Default Values of Instance Fields

Suppose you create this class:

```java
class Student {

    String name;

    int age;

    double percentage;

    boolean passed;

    char grade;

}
```

Then:

```java
Student student1 = new Student();

System.out.println(student1.name);

System.out.println(student1.age);

System.out.println(student1.percentage);

System.out.println(student1.passed);

System.out.println((int) student1.grade);
```

Output:

```text
null
0
0.0
false
0
```

Why?

Java assigns default values to instance fields when an object is initialized.

### Default Value Table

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
| Reference types | `null` |

### Very Important Exam Concept

Instance fields receive default values.

But local variables do not automatically receive default values.

Example:

```java
public class Main {

    public static void main(String[] args) {

        int age;

        System.out.println(age);

    }

}
```

This produces a compilation error because the local variable is not definitely assigned before use.

Correct:

```java
int age = 0;

System.out.println(age);
```

---

# 🧩 16. Instance Variables vs Local Variables

Let's understand another important distinction.

### Instance Variable

Declared inside a class but outside methods and constructors.

```java
class Student {

    int age;

}
```

Here `age` is an instance field.

Each object gets its own instance field.

### Local Variable

Declared inside a method, constructor or block.

```java
class Student {

    void display() {

        int age = 20;

        System.out.println(age);

    }

}
```

Here `age` is a local variable.

It belongs to that method invocation.

### Comparison Table

| Instance Variable | Local Variable |
|---|---|
| Declared at class level | Declared inside a method or block |
| Belongs to an object | Belongs to a method/block execution |
| Receives default value | Must be definitely assigned before use |
| Accessible according to access rules | Scope is limited to its block |
| Exists as part of object state | Exists during relevant execution |

---

# 🌐 17. Introduction to Static vs Instance Members

This concept is extremely important.

Imagine a college has 500 students.

Each student has:

- Name.
- Age.
- Roll number.

But the college name is common.

Should we store a separate college name for every student?

Not necessarily.

We can use a static field.

### Instance Field

An instance field belongs to each object.

Example:

```java
class Student {

    String name;

    int age;

}
```

Every Student object gets its own `name` and `age`.

### Static Field

A static field belongs to the class rather than to individual instances.

Example:

```java
class Student {

    String name;

    static String college = "ABC University";

}
```

Now every Student object can access the common college field.

### Complete Example

```java
class Student {

    String name;

    static String college = "ABC University";

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        Student student2 = new Student();

        student1.name = "Aman";

        student2.name = "Rahul";

        System.out.println(student1.name);

        System.out.println(student2.name);

        System.out.println(Student.college);

    }

}
```

Output:

```text
Aman
Rahul
ABC University
```

### Visual Representation

```text
           STUDENT CLASS

       static college
       = ABC University

                |
       ┌────────┴────────┐
       |                 |
       ▼                 ▼

   student1           student2

   name = Aman        name = Rahul

   age = ...          age = ...
```

The two objects have separate instance fields.

The static field is associated with the class.

### Important Rule

Prefer accessing static members through the class name:

```java
Student.college
```

Instead of:

```java
student1.college
```

Although Java permits accessing static members through an object reference, the class-name form communicates the intended meaning more clearly.

We will study static members deeply in Chapter 14.

---

# 🪞 18. Introduction to the this Keyword

Imagine a class:

```java
class Student {

    String name;

    void setName(String name) {

        name = name;

    }

}
```

Is this code correct?

It compiles.

But there is a problem.

The method parameter `name` has the same name as the instance field.

Inside the method, the parameter takes precedence over the field name.

Therefore:

```java
name = name;
```

Assigns the parameter to itself.

The instance field remains unchanged.

Java provides the `this` keyword.

### What Is this?

`this` refers to the current object in an instance context.

Correct example:

```java
class Student {

    String name;

    void setName(String name) {

        this.name = name;

    }

}
```

Now:

- `this.name` refers to the current object's field.
- `name` refers to the method parameter.

### Complete Example

```java
class Student {

    String name;

    void setName(String name) {

        this.name = name;

    }

    void display() {

        System.out.println(this.name);

    }

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.setName("Aman");

        student1.display();

    }

}
```

Output:

```text
Aman
```

### Important

`this` cannot be used directly in a static context because a static method does not belong to one particular object.

We will explore `this` and constructors in Chapter 14.

---

# 🧪 19. Practical Internship Lab — Student Profile System

Your senior developer gives you your first OOP task.

### Requirements

Create a Student class containing:

- Name.
- Age.
- Roll number.
- Course.
- Percentage.

Create methods:

- `displayDetails()`
- `study()`
- `checkResult()`

### Complete Program

```java
class Student {

    String name;

    int age;

    int rollNumber;

    String course;

    double percentage;

    void displayDetails() {

        System.out.println("\nStudent Details");

        System.out.println("----------------");

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

        System.out.println("Roll Number: " + rollNumber);

        System.out.println("Course: " + course);

        System.out.println("Percentage: " + percentage);

    }

    void study() {

        System.out.println(name + " is studying Java.");

    }

    void checkResult() {

        if (percentage >= 40) {

            System.out.println(name + " has passed.");

        } else {

            System.out.println(name + " has failed.");

        }

    }

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.name = "Aman";

        student1.age = 20;

        student1.rollNumber = 101;

        student1.course = "CSE";

        student1.percentage = 85.5;

        student1.displayDetails();

        student1.study();

        student1.checkResult();

    }

}
```

### Output

```text
Student Details
----------------
Name: Aman
Age: 20
Roll Number: 101
Course: CSE
Percentage: 85.5

Aman is studying Java.
Aman has passed.
```

### What Did You Learn?

You created:

- A class.
- Instance fields.
- Instance methods.
- An object.
- Object state.
- Object behavior.

This is your first small OOP application.

---

# 🧪 20. Practical Internship Lab — Multiple Student Objects

Now upgrade the application.

Create three Student objects.

### Program

```java
class Student {

    String name;

    int age;

    double percentage;

    void display() {

        System.out.println(
            name + " | " + age + " | " + percentage
        );

    }

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

        Student s2 = new Student();

        Student s3 = new Student();

        s1.name = "Aman";

        s1.age = 20;

        s1.percentage = 85.5;

        s2.name = "Rahul";

        s2.age = 21;

        s2.percentage = 78.5;

        s3.name = "Sneha";

        s3.age = 19;

        s3.percentage = 92.0;

        s1.display();

        s2.display();

        s3.display();

    }

}
```

### Output

```text
Aman | 20 | 85.5
Rahul | 21 | 78.5
Sneha | 19 | 92.0
```

### Senior Developer's Observation

"Good! You have one Student class and multiple Student objects."

You:

"Sir, matlab ek blueprint se unlimited students?" 😎

Senior:

"Technically, as many as your resources and application constraints permit." 😂

---

# 🧪 21. Practical Internship Lab — Smartphone Model

Let's build something related to Android development.

Imagine you are creating a basic smartphone inventory system.

### Requirements

Every smartphone should contain:

- Brand.
- Model.
- Price.
- Battery percentage.

Every smartphone should support:

- Displaying details.
- Charging.
- Making a call.

### Complete Program

```java
class Smartphone {

    String brand;

    String model;

    double price;

    int battery;

    void displayDetails() {

        System.out.println("\nSmartphone Details");

        System.out.println("Brand: " + brand);

        System.out.println("Model: " + model);

        System.out.println("Price: " + price);

        System.out.println("Battery: " + battery + "%");

    }

    void charge() {

        battery = 100;

        System.out.println(model + " is fully charged.");

    }

    void makeCall() {

        System.out.println("Calling from " + model);

    }

}

public class Main {

    public static void main(String[] args) {

        Smartphone phone = new Smartphone();

        phone.brand = "Xiaomi";

        phone.model = "Redmi Note";

        phone.price = 25000;

        phone.battery = 45;

        phone.displayDetails();

        phone.charge();

        phone.makeCall();

        phone.displayDetails();

    }

}
```

### Output

```text
Smartphone Details
Brand: Xiaomi
Model: Redmi Note
Price: 25000.0
Battery: 45%

Redmi Note is fully charged.
Calling from Redmi Note

Smartphone Details
Brand: Xiaomi
Model: Redmi Note
Price: 25000.0
Battery: 100%
```

### Engineering Connection

This is a simplified model.

A real Android application does not control smartphone hardware merely by creating a Java object.

Real device functionality requires Android APIs, system services, permissions and hardware-specific implementations.

But object modelling is an important foundation for designing such applications.

---

# 🔬 22. Understanding Object Identity

Two objects can contain exactly the same data but still be different objects.

Example:

```java
class Student {

    String name;

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

        Student s2 = new Student();

        s1.name = "Aman";

        s2.name = "Aman";

        System.out.println(s1 == s2);

    }

}
```

Output:

```text
false
```

Why?

Because `s1` and `s2` refer to two different objects.

Now:

```java
Student s3 = s1;

System.out.println(s1 == s3);
```

Output:

```text
true
```

Because both references point to the same object.

### Important Difference

| Concept | Meaning |
|---|---|
| Object identity | Whether two references refer to the same object |
| Object state | Current field values |
| Object reference | A value used to refer to an object |

Two different objects can have identical states.

That does not make them the same object.

---

# 🧠 23. Class vs Object — Important Comparison

This is one of the most frequently asked OOP questions.

| Class | Object |
|---|---|
| Blueprint or definition | Runtime instance |
| Defines fields and methods | Has its own instance state |
| Declared using `class` | Commonly created using `new` |
| Describes a type | Represents an individual instance |
| Example: Student | Example: Aman, Rahul, Sneha as Student instances |

### Real-World Example

```text
CLASS:

Car

Fields:
- brand
- color
- speed

Methods:
- start()
- brake()
- stop()


OBJECTS:

car1:
Brand = Toyota
Color = White

car2:
Brand = Honda
Color = Black

car3:
Brand = Hyundai
Color = Blue
```

One class.

Multiple objects.

---

# 🏢 24. Industry Reality Check — Hypothetical Production Incident

## Scenario: Student Management Application Has Incorrect Student Data

Imagine your company develops a Student Management System.

A developer stores all student information in separate variables.

```java
String student1Name = "Aman";

int student1Age = 20;

double student1Marks = 85.5;


String student2Name = "Rahul";

int student2Age = 21;

double student2Marks = 78.5;
```

The application initially works.

But the company now wants to support:

- 10,000 students.
- Multiple courses.
- Student-specific operations.
- Result generation.
- Student records.

The code becomes difficult to maintain.

### Step 1 — Identify the Problem

Student information is spread across many unrelated variables.

### Step 2 — Root Cause

The data model does not represent Student as one logical entity.

### Step 3 — Introduce a Student Class

```java
class Student {

    String name;

    int age;

    double marks;

    void display() {

        System.out.println(name);

        System.out.println(age);

        System.out.println(marks);

    }

}
```

### Step 4 — Create Student Objects

```java
Student student1 = new Student();

Student student2 = new Student();
```

Now each student has independent state.

### Step 5 — Testing

Test:

1. Create one Student.
2. Create multiple Students.
3. Modify one Student's data.
4. Confirm other objects remain unchanged.
5. Test default field values.
6. Test object references.
7. Test methods on different objects.

### Step 6 — Production-Level Improvements

A production application would also need:

- Private fields.
- Constructors.
- Input validation.
- Unique identifiers.
- Database persistence.
- Error handling.
- Business rules.
- Automated tests.

We will learn many of these concepts in upcoming chapters.

### 💼 Career Connection

OOP is foundational for:

- Android application architecture.
- Backend development.
- Enterprise Java applications.
- Banking systems.
- E-commerce platforms.
- Game development.
- Framework development.
- Large-scale software systems.

---

# ⚠️ 25. Common Beginner Mistakes

Let's debug some common mistakes.

## Mistake 01 — Forgetting to Create an Object

Incorrect:

```java
class Student {

    String name;

}

public class Main {

    public static void main(String[] args) {

        Student.name = "Aman";

    }

}
```

Problem:

`name` is an instance field, not a static field.

You cannot access it directly using the class name.

Correct:

```java
Student student1 = new Student();

student1.name = "Aman";
```

## Mistake 02 — Using an Uninitialized Reference

Incorrect:

```java
Student student1 = null;

student1.name = "Aman";
```

This causes a NullPointerException.

Correct:

```java
Student student1 = new Student();

student1.name = "Aman";
```

## Mistake 03 — Thinking Reference Assignment Creates a Copy

Incorrect assumption:

```java
Student s2 = s1;
```

"This creates a second Student object."

No!

It copies the reference value.

Both variables refer to the same object.

## Mistake 04 — Confusing Static and Instance Fields

Consider:

```java
class Student {

    String name;

    static String college;

}
```

- `name` belongs to each Student object.
- `college` belongs to the class.

## Mistake 05 — Forgetting Default Values

Remember:

```java
int age;
```

As an instance field, it receives the default value `0`.

As an uninitialized local variable, it cannot be read before definite assignment.

## Mistake 06 — Declaring Multiple Public Classes in One File

In a normal Java source file, a top-level public class must have the same name as the source file.

For example:

```text
Main.java
```

Can contain:

```java
public class Main {

}
```

You can also declare additional package-private top-level classes in the same file.

---

# 🧰 26. Professional Coding Practices

A good developer does not only write code that works.

A good developer writes code that other developers can understand.

### Rule 01 — Use Meaningful Class Names

Bad:

```java
class X {

}
```

Better:

```java
class Student {

}
```

### Rule 02 — Use PascalCase for Class Names

Correct:

```java
StudentManagementSystem
BankAccount
Smartphone
```

### Rule 03 — Use camelCase for Variables and Methods

Correct:

```java
studentName
calculatePercentage()
displayDetails()
```

### Rule 04 — Keep Classes Focused

A Student class should not randomly contain unrelated payment gateway functionality.

### Rule 05 — Avoid Exposing Internal Data Unnecessarily

Instead of making everything public, use suitable access modifiers.

We will study this properly in Chapter 15.

### Rule 06 — Avoid Unnecessary Static Members

Not every field should be static.

Ask:

"Does this value belong to every object individually, or is it genuinely shared by the class?"

### Rule 07 — Create Objects With Valid State

In production applications, objects should ideally be initialized with valid data.

Constructors and validation will help us achieve this in upcoming chapters.

---

# 🧪 27. Internship Assignments

Your senior developer has assigned three tasks.

Do not simply copy the solutions.

Understand the requirements and design the classes first.

## 🟢 Assignment 01 — Beginner

### Task: Student Profile Application

Create a Student class containing:

- Name.
- Age.
- Roll number.
- Course.
- Percentage.

Create methods:

- `displayDetails()`
- `study()`
- `checkResult()`

Requirements:

1. Create at least three Student objects.
2. Assign different values.
3. Display all details.
4. Change one student's percentage.
5. Verify that other students remain unaffected.

Skills tested:

- Classes.
- Objects.
- Fields.
- Methods.
- Object state.

## 🟡 Assignment 02 — Intermediate

### Task: Smartphone Inventory System

Create a Smartphone class.

Fields:

- Brand.
- Model.
- Price.
- Battery percentage.
- Storage capacity.

Methods:

- `displayDetails()`
- `charge()`
- `makeCall()`
- `updateBattery()`

Requirements:

1. Create at least three smartphone objects.
2. Give each object different data.
3. Modify battery percentage.
4. Display smartphone details.
5. Create a static field representing a shared manufacturer name.
6. Demonstrate the difference between static and instance fields.

Skills tested:

- Object modelling.
- Instance members.
- Static members.
- Methods.
- Object state.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Mini Banking System — Initial Object Model

Create a BankAccount class.

Fields:

- Account holder name.
- Account number.
- Balance.
- Account type.

Methods:

- `deposit()`
- `withdraw()`
- `displayBalance()`
- `displayAccountDetails()`

Requirements:

1. Create multiple bank accounts.
2. Deposit money into one account.
3. Withdraw money from another.
4. Maintain independent account balances.
5. Reject invalid amounts.
6. Prevent withdrawal beyond the available balance.
7. Demonstrate object references.
8. Write test cases for different operations.

For now, fields can be public to practise basic object interaction.

In Chapter 15, you will redesign this system using encapsulation and private fields.

Skills tested:

- Object modelling.
- State management.
- Methods.
- Validation.
- Basic software design.

---

# 🎓 28. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define Object-Oriented Programming.
2. Define a class.
3. Define an object.
4. What is the difference between class and object?
5. What is an instance variable?
6. What is an instance method?
7. What is object state?
8. What is object behavior?
9. What is a reference variable?
10. What is the `new` keyword?
11. What is the dot operator?
12. What are the four pillars of OOP?
13. What is a static variable?
14. What is the purpose of `this`?
15. What are the default values of instance variables?

## Important 5-Mark Questions

1. Explain Object-Oriented Programming with an example.
2. Explain the advantages of OOP.
3. Differentiate between procedural programming and OOP.
4. Explain class and object with a suitable Java program.
5. Explain instance variables and instance methods.
6. Explain object state and behavior.
7. Explain object creation in Java.
8. Differentiate between static and instance variables.
9. Explain reference variables with an example.
10. Explain the four major principles of OOP.

## Important 10-Mark Questions

1. Explain Object-Oriented Programming and its characteristics.
2. Explain classes and objects with a suitable Java program.
3. Differentiate between class and object with examples.
4. Explain the four pillars of OOP.
5. Write a Java program to create a Student class and display student details.
6. Explain object creation and reference variables in Java.
7. Explain instance and static members with examples.
8. Explain object state and behavior with a real-world example.
9. Explain the advantages of Object-Oriented Programming.
10. Write a Java program demonstrating multiple objects of one class.

### AKTU Answer-Writing Strategy

For a 10-mark question on classes and objects:

1. Introduction to OOP.
2. Definition of class.
3. Definition of object.
4. Syntax.
5. Diagram showing class and objects.
6. Java program.
7. Output.
8. Advantages and applications.

For the four pillars of OOP, explain each principle separately with a small example.

---

# 🧠 29. Final Knowledge Check

Answer these questions without looking at the notes.

1. What is OOP?
2. Why do we need OOP?
3. What is a class?
4. What is an object?
5. Can one class create multiple objects?
6. What is the difference between class and object?
7. What are fields?
8. What are methods?
9. What is object state?
10. What is object behavior?
11. What does the `new` keyword do?
12. What is a reference variable?
13. What happens when one object reference is assigned to another?
14. What is the dot operator?
15. What are default values of instance fields?
16. Why must local variables be initialized before use?
17. What is the difference between instance and static fields?
18. What is the `this` keyword?
19. What are the four major principles of OOP?
20. What is object identity?
21. Can two different objects contain identical data?
22. Does creating a reference variable automatically create an object?

---

# 🏁 30. Internship Day 13 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| OOP | Understand object-oriented programming |
| OOP Principles | Identify the four major principles |
| Class | Create a class |
| Object | Create class instances |
| Fields | Declare instance fields |
| Methods | Define instance methods |
| Object State | Understand object data |
| Object Behavior | Understand object operations |
| Object Creation | Use `new` |
| References | Understand reference variables |
| Multiple Objects | Create independent instances |
| Default Values | Understand field initialization |
| Static Members | Understand class-level members |
| `this` | Understand current-object reference |
| Object Identity | Differentiate identity and state |
| Debugging | Identify common OOP mistakes |
| Design | Model simple real-world entities |

---

# 🎉 Congratulations, Junior Java Developer!

Today you entered the world of Object-Oriented Programming.

You learned:

- OOP fundamentals.
- Procedural vs Object-Oriented Programming.
- Classes.
- Objects.
- Fields.
- Methods.
- State and behavior.
- Object creation.
- Reference variables.
- Multiple objects.
- Object identity.
- Default field values.
- Instance vs local variables.
- Static vs instance members.
- Introduction to `this`.
- Practical object modelling.

### 🏅 Remember These Three Things

**1. Class**

```java
class Student {

    String name;

    int age;

}
```

A blueprint.

**2. Object**

```java
Student student1 = new Student();
```

An actual instance.

**3. Object Behavior**

```java
student1.study();
```

An action performed through the object.

### 🧠 The Big Picture

A beginner thinks:

"I need variables to store data."

A programmer thinks:

"I need methods to perform operations."

An object-oriented developer thinks:

"I need to model the entities, their state and their behavior."

An engineer thinks:

"How should these objects collaborate to build a maintainable application?"

**That is the mindset we are developing.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 14 — Constructors, `this`, `static` & Object Lifecycle

Imagine you create a BankAccount object.

```java
BankAccount account = new BankAccount();
```

But what if the account must immediately have:

- Account holder name.
- Account number.
- Initial balance.

Should you create the object first and manually assign every field afterward?

There is a better way!

Java provides **Constructors**.

In Chapter 14, we will learn:

- What are constructors?
- Default constructor.
- No-argument constructor.
- Parameterized constructor.
- Constructor overloading.
- `this` keyword in depth.
- `this()` constructor chaining.
- Static variables.
- Static methods.
- Static blocks.
- Initialization order.
- Object initialization.
- Object lifecycle.
- Garbage collection fundamentals.
- Practical BankAccount system.

**Get ready! Next day, we will teach our objects how to take birth properly.** 😂📱
