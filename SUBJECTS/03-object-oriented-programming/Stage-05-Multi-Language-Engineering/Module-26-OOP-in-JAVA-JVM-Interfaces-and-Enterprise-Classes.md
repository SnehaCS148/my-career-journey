# ☕ Module 26 — OOP in Java: JVM, Interfaces and Enterprise Classes

> **Subject:** 03 — Object-Oriented Programming & Multi-Language Software Engineering 🌍  
> **Stage:** V — Multi-Language Engineering 🚀  
> **Module ID:** `STAGE-V-M26` 🏷️  
> **Primary Language:** Java ☕  
> **Recommended Version:** Java 21 or later, with selected Java 25 features where appropriate. ⚙️  
> **Technical Track:** Java Object Model, JVM, Bytecode, Interfaces, Generics, Collections and Runtime Behaviour. 🧠  
> **Professional Track:** Enterprise Application Development, Maven/Gradle, JUnit, API Design and Software Architecture. 🏢  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development → L3 — Team-Level Engineering Simulation. 🎯

---

# 🧭 0. Welcome to the Java Engineering Laboratory

Imagine that you have written a program on your laptop. 💻

Now imagine someone wants to execute that program on a completely different operating system. 🤔

Your laptop runs Windows, their computer runs Linux, and another developer uses macOS. 🍎

Wouldn't it be convenient if you could write your program once and execute it on different platforms without rewriting the entire application? 😎

This is one of the central ideas behind Java's famous philosophy:

**Write Once, Run Anywhere (WORA).** 🌍

Java achieves much of this portability through its compilation model and the Java Virtual Machine (JVM). ⚙️

But that's only the beginning of our journey. 🚀

In this module, we'll discover how Java:

- Represents objects.
- Executes programs.
- Loads classes.
- Manages memory.
- Implements inheritance.
- Uses interfaces.
- Handles generic types.
- Manages exceptions.
- Provides collections.
- Supports concurrency.
- Powers enterprise applications.

And yes, we'll understand the mysterious JVM without needing a PhD in rocket science. 😂

## 🎓 0.1 Our Learning Philosophy

Every major concept follows this sequence:

1. 🧩 Intuition — understand the idea through everyday examples.
2. 📖 Theory — learn the proper technical definition.
3. ⚙️ Internals — investigate what happens behind the scenes.
4. 💻 Implementation — write Java programs.
5. 🔬 Experiment — change the code and observe its behaviour.
6. 🌍 Comparison — connect Java with C++, Python, C# and other languages.
7. 🏢 Engineering — apply the concept to real application development.
8. 🧪 Assessment — prove that you understand it independently.

---

# 🎯 1. Module Introduction — What Is Java?

## 1.1 Definition

Java is a high-level, general-purpose, statically typed, class-based programming language designed to support portable, secure and robust application development. ☕

Java supports:

- Object-oriented programming.
- Procedural-style operations.
- Generic programming.
- Functional programming features.
- Concurrent programming.
- Distributed application development.

Java is particularly important in enterprise software, backend systems, Android development and large-scale application ecosystems. 🌍

## 1.2 Where Is Java Used?

| Industry | Java Applications |
|---|---|
| Enterprise Software | Business management systems |
| Banking | Transaction-processing systems |
| Backend Development | REST APIs and server applications |
| Android | Android application development |
| Cloud Computing | Distributed backend services |
| Big Data | Data-processing ecosystems |
| E-commerce | Commerce and order-management systems |
| Financial Technology | Payment and financial applications |
| Scientific Computing | Numerical and data-oriented software |
| Developer Tools | Build tools and development infrastructure |

Java is particularly valuable when applications need maintainability, mature libraries, strong tooling and long-term support. 🏢

## 1.3 Why Learn Java After C++?

Because understanding both languages teaches you that similar OOP concepts can have very different implementations. 🧠

Consider:

| Concept | C++ | Java |
|---|---|---|
| Compilation | Usually compiles to native object code | Compiles to JVM bytecode |
| Execution | Native execution environment | JVM execution environment |
| Memory management | RAII and explicit ownership tools | Automatic garbage collection for managed objects |
| Multiple class inheritance | Supported | Not supported |
| Multiple interfaces | Supported through class inheritance structures | Supported |
| Generics | Template instantiation model | Type erasure for ordinary generics |
| Destruction | Deterministic object destruction | No deterministic destructor for ordinary objects |
| Runtime | Depends on executable and platform | JVM |

Java does not remove the need to understand memory and resource management. It changes how many of those responsibilities are handled. ⚙️

---

# 🧠 2. Prerequisites and Knowledge Connections

Before studying Java, connect these concepts with what we learned in Module 25. 📚

| C++ Concept | Java Connection |
|---|---|
| Class | Java class |
| Object | Java object |
| Constructor | Java constructor |
| Destructor | No direct equivalent for ordinary object destruction |
| Pointer | Object reference |
| Virtual function | Instance method overriding and dynamic dispatch |
| Abstract class | Java abstract class |
| Abstract base class | Java abstract class or interface |
| Template | Java generics |
| `std::vector` | `ArrayList` |
| `std::map` | `TreeMap` |
| `std::unordered_map` | `HashMap` |
| RAII | `try-with-resources` and `AutoCloseable` |
| Smart pointers | No direct standard equivalent; managed references and explicit ownership patterns |
| Exception handling | `try`, `catch`, `finally`, `throw` |

Remember: these are conceptual connections, not claims that the language features behave identically. ⚠️

---

# ☕ 3. Understanding the Java Ecosystem

Java is not just a programming language. 😎

It is part of a larger software ecosystem containing a compiler, runtime, standard libraries, tools and package-management systems. 🌍

## 3.1 Three Important Components

Let's understand three terms that beginners often mix up. 😂

### A. JDK — Java Development Kit

The JDK is the development toolkit used to create Java applications. 🧰

It includes:

- Java compiler.
- Java launcher.
- Development utilities.
- Runtime components.
- Standard development libraries.

### B. JRE — Java Runtime Environment

The JRE traditionally refers to the runtime environment needed to execute Java applications. ⚙️

Modern Java distributions package runtime components differently, so the JRE is not always distributed as a separate installation.

### C. JVM — Java Virtual Machine

The JVM is the abstract machine that executes Java bytecode. 🧠

It is responsible for important runtime activities such as:

- Loading classes.
- Verifying bytecode.
- Managing execution.
- Supporting memory management.
- Garbage collection.
- Runtime optimisation.

## 3.2 Relationship Between JDK, Runtime and JVM

```text
                  JAVA ECOSYSTEM
                         |
              +----------+----------+
              |                     |
              ▼                     ▼
             JDK                RUNTIME
              |                     |
       +------+------+              |
       |             |              |
       ▼             ▼              ▼
    COMPILER       TOOLS           JVM
    javac          javadoc          |
                   jdb              |
                                    ▼
                              EXECUTES BYTECODE
```

The JVM is the execution engine; the JDK supplies the development tools and runtime components. ⚙️

### 🧠 Easy Analogy

Imagine building a car. 🚗

- JDK = Complete workshop with tools.
- Compiler = Machine that transforms the design.
- Bytecode = Standardised vehicle blueprint.
- JVM = Engine system that executes the blueprint.

The analogy is simplified, but it helps distinguish development from execution. 😄

---

# ⚙️ 4. How Java Executes a Program

This is one of the most important topics in this entire module. 🔥

Let's understand exactly what happens when you run a Java program.

## 4.1 Step 1 — Write Source Code

Create a file named:

`Main.java`

```java
public class Main {
    public static void main(String[] args) {
        System.out.println("Hello Java!");
    }
}
```

This is Java source code written by the programmer. 🧑‍💻

## 4.2 Step 2 — Compilation

Run:

```bash
javac Main.java
```

The Java compiler translates the source code into bytecode. ⚙️

A file named `Main.class` is generated.

## 4.3 Step 3 — Bytecode

Bytecode is an intermediate instruction format designed for execution by a JVM. 🧠

It is not ordinary Java source code and is not necessarily native machine code for a specific processor.

## 4.4 Step 4 — Execution

Run:

```bash
java Main
```

The Java launcher starts the JVM, which loads and executes the required classes. 🚀

## 4.5 Complete Java Execution Pipeline

```text
             JAVA SOURCE CODE
                  Main.java
                      |
                      ▼
                JAVA COMPILER
                    javac
                      |
                      ▼
                BYTECODE FILE
                   Main.class
                      |
                      ▼
                CLASS LOADING
                      |
                      ▼
                BYTECODE VERIFY
                      |
                      ▼
               JVM EXECUTION
                      |
          +-----------+-----------+
          |                       |
          ▼                       ▼
    INTERPRETATION          JIT COMPILATION
          |                       |
          +-----------+-----------+
                      |
                      ▼
              NATIVE EXECUTION
                      |
                      ▼
                   OUTPUT
```

The JVM may interpret bytecode and compile frequently executed code into native machine code using its JIT compiler. ⚡

The exact execution strategy depends on the JVM implementation and runtime conditions. 🔍

## 4.6 What Is JIT Compilation?

JIT means **Just-In-Time Compilation**. ⚡

Instead of compiling everything into native machine code before the program starts, a JVM can compile selected code during execution.

### Imagine This

You repeatedly travel along the same road. 🚗

- First journey: you learn the route.
- Second journey: you recognise the route.
- Later journeys: you find a faster way.

A JIT compiler can optimise frequently executed code based on runtime information. 🧠

### Important JIT Responsibilities

- Identify frequently executed methods.
- Optimise selected code.
- Generate native machine code.
- Apply runtime-informed optimisations.
- Potentially deoptimise code if assumptions become invalid.

## 4.7 Java vs C++ Compilation

| Property | Java | C++ |
|---|---|---|
| Source file | `.java` | `.cpp` |
| Typical compiler | `javac` | GCC, Clang, MSVC |
| Intermediate output | JVM bytecode | Object code |
| Typical output | `.class` files | `.o`, `.obj` files |
| Runtime | JVM | Native execution environment |
| JIT | Common in mainstream JVMs | Not part of the usual native C++ model |
| Platform portability | Bytecode portability with compatible JVM | Requires appropriate native build for target platform |

### 🎯 Key Learning

Java bytecode portability does not mean every Java application runs identically on every platform. ⚠️

Applications may depend on operating-system features, native libraries, environment variables and runtime versions. 🌍

---

# 🧩 5. The Java Object Model

Now let's enter the heart of object-oriented Java. ❤️

## 5.1 What Is a Class?

A class is a user-defined reference type that describes fields, constructors, methods and other class-level features. 📘

Example:

```java
class Student {
    int rollNumber;
    String name;

    void display() {
        System.out.println(rollNumber);
        System.out.println(name);
    }
}
```

Here:

- `Student` is a class.
- `rollNumber` is an instance field.
- `name` is an instance field.
- `display()` is an instance method.

## 5.2 What Is an Object?

An object is an instance of a class. 🧠

```java
Student student = new Student();
```

This creates a new `Student` object and stores a reference to it in `student`. 📦

## 5.3 Class vs Object

```text
                 CLASS
             +-------------+
             | Student     |
             |-------------|
             | rollNumber  |
             | name        |
             | display()   |
             +-------------+
                    |
                 new
                    |
          +---------+---------+
          |                   |
          ▼                   ▼
       OBJECT A            OBJECT B
      +----------+        +----------+
      | 101      |        | 102      |
      | Aman     |        | Rahul    |
      +----------+        +----------+
```

Each object has its own instance fields. 🧠

The class defines the methods and structure available to its instances. 📘

## 5.4 The `new` Keyword

In Java, `new` is commonly used to create class instances and arrays. ⚙️

Example:

```java
Student student = new Student();
```

Conceptually:

1. Memory for the new object is allocated.
2. Its instance fields receive default values.
3. Constructor initialisation runs.
4. The resulting reference is returned.
5. The reference is assigned to `student`.

The exact physical memory implementation is JVM-dependent. 🔍

## 5.5 Default Values

Java instance fields receive default values when their objects are created. 🧠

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

Example:

```java
class Student {
    int rollNumber;
    boolean active;
    String name;
}
```

When a new object is created, these fields receive their respective default values before constructor initialisation. 📘

⚠️ Local variables do not automatically receive usable default values; they must be definitely assigned before use.

---

# 🔗 6. Java References — Understanding How Objects Are Accessed

This is extremely important. 🔥

Java does not expose ordinary raw memory pointers like C++. ⚠️

Instead, variables of class types hold references to objects. 🧠

Consider:

```java
Student first = new Student();
Student second = first;
```

What happens? 🤔

Many beginners think that a second Student object is created. ❌

That is incorrect.

Both variables refer to the same object. 🎯

## 6.1 Visualisation

```text
        VARIABLE FIRST
               |
               |
               ▼
         +-----------+
         | STUDENT   |
         |-----------|
         | roll = 101|
         +-----------+
               ▲
               |
               |
        VARIABLE SECOND
```

Both references point to one object. 🔗

## 6.2 Demonstration

```java
class Student {
    int rollNumber;
}

public class Main {
    public static void main(String[] args) {

        Student first = new Student();
        first.rollNumber = 101;

        Student second = first;

        second.rollNumber = 202;

        System.out.println(first.rollNumber);
    }
}
```

Output:

```text
202
```

Why? 🤔

Because `first` and `second` refer to the same object. 🧠

## 6.3 Object Equality vs Reference Equality

Java provides two important comparisons.

### `==`

For reference variables, `==` tests whether both references refer to the same object. 🎯

### `equals()`

The `equals()` method can implement logical equality according to a class's design. 🧠

Example:

```java
String first = new String("Java");
String second = new String("Java");

System.out.println(first == second);
System.out.println(first.equals(second));
```

Output:

```text
false
true
```

The strings have equal contents, but they are distinct objects. 🔍

### Memory Trick

- `==` for references = same object? 🎯
- `equals()` = logically equal according to the implementation? 🧠

Do not assume every class implements meaningful content-based equality; the default implementation inherited from `Object` uses identity-oriented behaviour. ⚠️

---

# 🏗️ 7. Constructors and Object Initialisation

A constructor is a special member of a class used to initialise newly created objects. 🏗️

It has the same name as its class and no return type. 📘

## 7.1 Why Constructors?

Imagine creating a student record without assigning a name or identifying information. 🎓

You might accidentally create an object that does not represent a valid student. ⚠️

Constructors help initialise an object's state.

## 7.2 Default Constructor

```java
class Student {

    Student() {
        System.out.println("Student created");
    }
}
```

Usage:

```java
Student student = new Student();
```

Output:

```text
Student created
```

## 7.3 Parameterised Constructor

```java
class Student {

    int rollNumber;
    String name;

    Student(int rollNumber, String name) {
        this.rollNumber = rollNumber;
        this.name = name;
    }
}
```

Usage:

```java
Student student = new Student(101, "Aman");
```

## 7.4 Constructor Overloading

A class can have multiple constructors with different parameter lists. 🔄

```java
class Student {

    int rollNumber;
    String name;

    Student() {
        this(0, "Unknown");
    }

    Student(int rollNumber, String name) {
        this.rollNumber = rollNumber;
        this.name = name;
    }
}
```

Java selects an appropriate constructor based on the supplied arguments and overload-resolution rules. 🧠

## 7.5 The `this` Keyword

`this` refers to the current object in an instance context. 🎯

Example:

```java
class Student {

    int rollNumber;

    Student(int rollNumber) {
        this.rollNumber = rollNumber;
    }
}
```

Here:

- `this.rollNumber` refers to the instance field.
- `rollNumber` refers to the constructor parameter.

## 7.6 Constructor Chaining

One constructor can invoke another constructor in the same class using `this(...)`. 🔗

```java
class Employee {

    String name;
    int salary;

    Employee() {
        this("Unknown", 0);
    }

    Employee(String name, int salary) {
        this.name = name;
        this.salary = salary;
    }
}
```

In Java, a constructor invocation using `this(...)` or `super(...)` must obey the language's constructor-invocation placement rules. 📘

Java 25 supports flexible constructor bodies under specified restrictions, so avoid assuming that every modern Java version has exactly the same constructor-body rules. ⚙️

## 7.7 Constructor vs Method

| Constructor | Method |
|---|---|
| Same name as class | Has its own name |
| No return type | Declares a return type or `void` |
| Used during object creation | Used to perform operations |
| Invoked through construction | Invoked through a method call |
| Can be overloaded | Can be overloaded and overridden where permitted |

---

# 🔒 8. Encapsulation and Access Modifiers

Encapsulation combines data and operations within a class while controlling how its internal state is accessed. 🛡️

Let's build a bank account. 🏦

Would you allow any external code to directly change the balance to a negative value? 😭

Probably not.

## 8.1 Poor Design

```java
class BankAccount {
    public double balance;
}
```

Anyone can write:

```java
account.balance = -500000;
```

This can violate the account's business rules. ⚠️

## 8.2 Better Design

```java
class BankAccount {

    private long balanceInPaise;

    public void deposit(long amountInPaise) {
        if (amountInPaise <= 0) {
            throw new IllegalArgumentException(
                "Deposit must be positive"
            );
        }

        balanceInPaise += amountInPaise;
    }

    public long getBalanceInPaise() {
        return balanceInPaise;
    }
}
```

Now the object controls how its state changes. 🔐

For financial applications, integer minor units or suitable decimal arithmetic are preferable to ordinary binary floating-point representations for monetary values. 💰

## 8.3 Java Access Modifiers

Java has four principal access levels. 📘

| Modifier | Same Class | Same Package | Subclass in Other Package | Unrelated Other Package |
|---|---|---|---|---|
| `private` | Yes | No | No | No |
| Package-private | Yes | Yes | Not automatically | No |
| `protected` | Yes | Yes | Yes, subject to access rules | No |
| `public` | Yes | Yes | Yes | Yes, subject to other restrictions |

Package-private means no explicit access modifier is declared. 🧠

Example:

```java
class Example {

    private int first;
    int second;
    protected int third;
    public int fourth;
}
```

### Important: Java `protected`

Java's `protected` access is not identical to C++'s. ⚠️

It permits access from the same package and from subclasses subject to additional rules, including restrictions involving the qualifying reference expression across packages. 📘

## 8.4 Encapsulation vs Data Hiding

| Concept | Meaning |
|---|---|
| Encapsulation | Combining data and behaviour with controlled access |
| Data hiding | Restricting direct access to internal data |
| Abstraction | Exposing essential operations while hiding implementation details |
| Information hiding | Protecting design decisions that should not be dependencies of other components |

These concepts are connected but not interchangeable. 🧠

---

# 🧬 9. Static and Instance Members

Java classes can contain static members and instance members. ⚙️

## 9.1 Instance Variables

Every object has its own instance fields. 📦

```java
class Student {
    String name;
}
```

Two Student objects can have different names. 🎓

## 9.2 Static Variables

A static field belongs to the class rather than to each individual instance. 🏛️

```java
class Student {

    static String university = "ABC University";

    String name;
}
```

Conceptually:

```text
              STUDENT CLASS
                    |
                    ▼
            STATIC UNIVERSITY
                    |
          +---------+---------+
          |                   |
          ▼                   ▼
       OBJECT A            OBJECT B
       name=Aman           name=Rahul
```

Both objects can access the shared static field. 🔗

## 9.3 Static Methods

A static method belongs to the class. ⚙️

```java
class Calculator {

    static int add(int a, int b) {
        return a + b;
    }
}
```

Call it using:

```java
int result = Calculator.add(10, 20);
```

Static methods do not have an ordinary `this` reference. ⚠️

## 9.4 Static vs Instance

| Static Member | Instance Member |
|---|---|
| Associated with class | Associated with object |
| One class-level field per class definition and runtime context | Each object has its own instance field |
| Can be accessed through class name | Normally accessed through an object |
| No ordinary `this` | Has `this` in instance methods |

## 9.5 Static Initialisation

Static fields and static initialisation blocks participate in class initialisation. 🔥

```java
class Example {

    static int value;

    static {
        value = 100;
        System.out.println("Class initialised");
    }
}
```

Class initialisation occurs according to JVM rules, generally when the class is actively used for the first time. 📘

---

# 🌳 10. Inheritance in Java

Inheritance allows one class to derive from another. 🌳

It supports code reuse and subtype relationships when used appropriately. 🧠

## 10.1 Basic Inheritance

```java
class Person {

    String name;

    void introduce() {
        System.out.println("I am " + name);
    }
}

class Student extends Person {

    void study() {
        System.out.println("Studying...");
    }
}
```

Usage:

```java
Student student = new Student();

student.name = "Aman";
student.introduce();
student.study();
```

The `Student` class inherits accessible members from `Person`. 🎓

## 10.2 Inheritance Diagram

```text
               PERSON
                  |
                  |
                  ▼
               STUDENT
                  |
                  |
                  ▼
             GRADUATE STUDENT
```

## 10.3 Java Inheritance Types

Java supports several class-hierarchy shapes through single inheritance and interface implementation. 🌍

### Single Inheritance

```text
       A
       |
       ▼
       B
```

### Multilevel Inheritance

```text
       A
       |
       ▼
       B
       |
       ▼
       C
```

### Hierarchical Inheritance

```text
          A
        /   \
       ▼     ▼
       B     C
```

### Multiple Inheritance of Classes

Java does not allow a class to extend multiple classes. ⚠️

This means the following is invalid:

```java
class C extends A, B {
}
```

However, Java allows a class to implement multiple interfaces. 😎

We will explore this shortly.

---

# 🎭 11. Method Overloading and Overriding

These two concepts sound similar but solve different problems. 😄

## 11.1 Method Overloading

Overloading means declaring multiple methods with the same name but different parameter lists. 🔄

```java
class Calculator {

    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }

    int add(int a, int b, int c) {
        return a + b + c;
    }
}
```

The compiler resolves an appropriate overload based on the invocation and Java's method-selection rules. 🧠

## 11.2 Method Overriding

Overriding occurs when a subclass provides an implementation that overrides an inherited instance method. 🎯

```java
class Animal {

    void sound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {

    @Override
    void sound() {
        System.out.println("Bark");
    }
}
```

Usage:

```java
Animal animal = new Dog();

animal.sound();
```

Output:

```text
Bark
```

The JVM's method-dispatch rules select the implementation based on the actual object's class for an overridable instance method. ⚙️

## 11.3 Overloading vs Overriding

| Overloading | Overriding |
|---|---|
| Same method name, different parameter lists | Subclass provides replacement implementation |
| Can occur in the same class | Requires inheritance or applicable interface implementation |
| Resolved through compile-time method selection | Supports runtime dynamic dispatch |
| Return type alone cannot distinguish overloads | Overridden return types follow compatibility rules |
| Does not require inheritance | Requires an inherited method relationship |

### 🧠 Golden Rule

Overloading = Same name, different parameters. 🔄

Overriding = Subclass changes inherited behaviour. 🎭

---

# 🎯 12. Dynamic Method Dispatch

This is one of the most important concepts in Java polymorphism. 🔥

Consider:

```java
class Animal {

    void sound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {

    @Override
    void sound() {
        System.out.println("Bark");
    }
}

class Cat extends Animal {

    @Override
    void sound() {
        System.out.println("Meow");
    }
}
```

Now:

```java
Animal first = new Dog();
Animal second = new Cat();

first.sound();
second.sound();
```

Output:

```text
Bark
Meow
```

## 12.1 What Happened?

Both variables have the declared type `Animal`. 🧠

But the actual objects are different. 🔍

```text
        ANIMAL REFERENCE
                |
        +-------+-------+
        |               |
        ▼               ▼
     DOG OBJECT      CAT OBJECT
        |               |
        ▼               ▼
     sound()          sound()
        |               |
        ▼               ▼
      BARK             MEOW
```

This is runtime polymorphism. 🎭

## 12.2 Why Is It Useful?

Imagine a notification system. 📩

It supports:

- Email.
- SMS.
- Push notifications.

Instead of writing separate application logic for every notification type, we can define a common abstraction and invoke the required implementation through it. 🚀

This allows the application to remain extensible. 🧠

---

# 🧩 13. Abstract Classes

An abstract class is a class declared using the `abstract` keyword. 📘

It cannot be instantiated directly. ⚠️

It can contain:

- Instance fields.
- Constructors.
- Concrete methods.
- Abstract methods.
- Static methods.
- Other permitted class members.

## 13.1 Example

```java
abstract class Animal {

    String name;

    Animal(String name) {
        this.name = name;
    }

    abstract void sound();

    void sleep() {
        System.out.println(name + " is sleeping");
    }
}
```

A subclass provides the required implementation:

```java
class Dog extends Animal {

    Dog(String name) {
        super(name);
    }

    @Override
    void sound() {
        System.out.println("Bark");
    }
}
```

Usage:

```java
Dog dog = new Dog("Tommy");

dog.sound();
dog.sleep();
```

## 13.2 Visualisation

```text
              ABSTRACT CLASS
                  ANIMAL
                    |
         +----------+----------+
         |                     |
         ▼                     ▼
    ABSTRACT METHOD       CONCRETE METHOD
       sound()               sleep()
         |                     |
         ▼                     ▼
   SUBCLASS IMPLEMENTS     INHERITED
         |
         ▼
        DOG
```

## 13.3 Why Use Abstract Classes?

Use abstract classes when related classes share:

- Common state.
- Shared implementation.
- Common constructor logic.
- A common base type.
- Behaviour that subclasses must specialise.

An abstract class is useful when you want to define both a shared foundation and incomplete behaviour. 🧠

---

# 🔌 14. Interfaces in Java

Now we reach one of Java's most important design features. 🔥

An interface defines a contract that implementing classes agree to provide. 🤝

Imagine a charging cable. 🔌

Different devices may have completely different internal hardware, but they can support a common charging interface.

Likewise, unrelated Java classes can implement the same interface. 🌍

## 14.1 Basic Interface

```java
interface Payment {

    void processPayment(double amount);
}
```

Implementation:

```java
class UpiPayment implements Payment {

    @Override
    public void processPayment(double amount) {
        System.out.println("Processing UPI payment");
    }
}
```

Another implementation:

```java
class CardPayment implements Payment {

    @Override
    public void processPayment(double amount) {
        System.out.println("Processing card payment");
    }
}
```

## 14.2 Visualisation

```text
                PAYMENT
                INTERFACE
                    |
          +---------+---------+
          |                   |
          ▼                   ▼
      UPI PAYMENT         CARD PAYMENT
          |                   |
          ▼                   ▼
       UPI API            BANK API
```

Both implementations satisfy the same contract. 🤝

## 14.3 Using the Interface

```java
public class Main {

    public static void main(String[] args) {

        Payment payment = new UpiPayment();

        payment.processPayment(500);
    }
}
```

Output:

```text
Processing UPI payment
```

Now you can replace the implementation:

```java
Payment payment = new CardPayment();
```

The calling code can continue to depend on the `Payment` abstraction. 🎯

## 14.4 Multiple Interface Implementation

Java allows one class to implement multiple interfaces. 🚀

```java
interface Printable {
    void print();
}

interface Scannable {
    void scan();
}

class Printer implements Printable, Scannable {

    @Override
    public void print() {
        System.out.println("Printing...");
    }

    @Override
    public void scan() {
        System.out.println("Scanning...");
    }
}
```

This is Java's important alternative to multiple class inheritance. 🧠

## 14.5 Interface Fields

Fields declared in an interface are implicitly:

- `public`.
- `static`.
- `final`.

Example:

```java
interface Configuration {
    int MAX_USERS = 100;
}
```

Conceptually, this is a constant associated with the interface. 📘

Interfaces cannot contain ordinary per-instance fields like classes. ⚠️

## 14.6 Default Methods

Modern Java interfaces can contain default methods with implementations. ⚙️

```java
interface Notification {

    void send(String message);

    default void log() {
        System.out.println("Notification logged");
    }
}
```

An implementing class inherits the default method unless it overrides it. 🔄

## 14.7 Static Methods in Interfaces

Interfaces can declare static methods. 📘

```java
interface Utility {

    static void show() {
        System.out.println("Utility method");
    }
}
```

Call:

```java
Utility.show();
```

## 14.8 Private Interface Methods

Modern Java interfaces can also contain private helper methods used internally by permitted default and static methods. 🔍

These methods are not part of the public contract exposed to implementing classes.

## 14.9 Abstract Class vs Interface

| Feature | Abstract Class | Interface |
|---|---|---|
| Declaration | `abstract class` | `interface` |
| Instantiation | Not directly allowed | Not directly allowed |
| Instance fields | Yes | No ordinary instance fields |
| Constructors | Yes | No constructors |
| Abstract methods | Yes | Yes |
| Concrete methods | Yes | Yes |
| Default methods | Not the relevant class feature | Supported |
| Multiple inheritance | A class extends one class | A class can implement multiple interfaces |
| Main purpose | Shared foundation and state | Behavioural contract |

### 🎯 Design Rule

Use an abstract class when related types share a substantial common foundation. 🏗️

Use an interface when you want to describe a capability or contract that different types can implement. 🤝

---

# 🧠 15. Java's Object Class

In Java, `Object` is the root of the ordinary class hierarchy. 🌳

Every class that does not explicitly extend another class implicitly extends `Object`. 📘

It provides important methods such as:

| Method | Purpose |
|---|---|
| `toString()` | String representation |
| `equals()` | Equality comparison |
| `hashCode()` | Hash code |
| `getClass()` | Runtime class information |
| `clone()` | Protected cloning mechanism with important limitations |
| `wait()` | Thread coordination |
| `notify()` | Notify a waiting thread |
| `notifyAll()` | Notify waiting threads |

## 15.1 `toString()`

Provides a string representation of an object. 📝

```java
class Student {

    String name;

    Student(String name) {
        this.name = name;
    }

    @Override
    public String toString() {
        return "Student{name='" + name + "'}";
    }
}
```

Usage:

```java
Student student = new Student("Aman");

System.out.println(student);
```

Output:

```text
Student{name='Aman'}
```

## 15.2 `equals()` and `hashCode()`

These methods are particularly important when using hash-based collections. 🧠

If two objects are considered equal according to `equals()`, they must have equal hash codes. ⚠️

The reverse is not required: equal hash codes do not guarantee equal objects.

Example:

```java
import java.util.Objects;

class Student {

    private final int rollNumber;

    Student(int rollNumber) {
        this.rollNumber = rollNumber;
    }

    @Override
    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }

        if (!(other instanceof Student student)) {
            return false;
        }

        return rollNumber == student.rollNumber;
    }

    @Override
    public int hashCode() {
        return Objects.hash(rollNumber);
    }
}
```

The `instanceof` pattern variable syntax shown here is supported by modern Java. ⚙️

## 15.3 Why Does `hashCode()` Matter?

Imagine placing student objects into a `HashSet`. 🎓

The collection uses hash codes to help locate elements efficiently.

Incorrectly implemented equality and hashing can produce surprising collection behaviour. ⚠️

---

# 🧊 16. Immutable Objects

An immutable object cannot have its observable state changed after construction. 🔒

Example:

```java
final class Student {

    private final int rollNumber;
    private final String name;

    Student(int rollNumber, String name) {
        this.rollNumber = rollNumber;
        this.name = name;
    }

    public int getRollNumber() {
        return rollNumber;
    }

    public String getName() {
        return name;
    }
}
```

Important characteristics:

- Class is final in this example.
- Fields are private.
- Fields are final.
- No setters are provided.
- Constructor establishes the state.

## 16.1 Why Immutability?

Immutable objects are useful because they:

- Reduce accidental modification.
- Simplify reasoning about state.
- Can be easier to share between threads.
- Improve predictability.
- Support safer APIs.

## 16.2 Important Warning

`final` on a reference does not automatically make the referenced object immutable. ⚠️

Example:

```java
final List<String> names = new ArrayList<>();

names.add("Aman");
```

This is legal because the reference cannot be reassigned, but the list itself can still change. 🔍

---

# 🧬 17. Java Records

Records are a special kind of class designed to model data-oriented values with less boilerplate. 📦

Example:

```java
record Student(int rollNumber, String name) {}
```

This provides:

- A canonical constructor.
- Accessor methods.
- `equals()`.
- `hashCode()`.
- `toString()`.

Usage:

```java
Student student = new Student(101, "Aman");

System.out.println(student.name());
System.out.println(student.rollNumber());
```

## 17.1 Record Visualisation

```text
             STUDENT RECORD
                    |
        +-----------+-----------+
        |           |           |
        ▼           ▼           ▼
   rollNumber      name       METHODS
        |           |           |
        +-----------+-----------+
                    |
                    ▼
          GENERATED DATA METHODS
          equals / hashCode /
              toString
```

Records are shallowly immutable with respect to their component references: their component fields are final, but a referenced mutable object can still be mutated. ⚠️

Use records for suitable data-carrier types, not as an automatic replacement for every domain class. 🧠

---

# 🧱 18. Enums and Sealed Classes

## 18.1 Enums

An enum represents a fixed set of named constants. 🎯

Example:

```java
enum OrderStatus {
    PENDING,
    PROCESSING,
    SHIPPED,
    DELIVERED,
    CANCELLED
}
```

Usage:

```java
OrderStatus status = OrderStatus.PENDING;
```

Enums are useful when a variable should have one value from a predefined set. 📘

## 18.2 Enums with Fields and Methods

Java enums can contain fields, constructors and methods. ⚙️

```java
enum Priority {

    LOW(1),
    MEDIUM(2),
    HIGH(3);

    private final int level;

    Priority(int level) {
        this.level = level;
    }

    public int getLevel() {
        return level;
    }
}
```

## 18.3 Sealed Classes

Sealed classes restrict which classes can extend or implement a type. 🔐

Example:

```java
sealed interface PaymentResult
    permits Success, Failure {
}

record Success(String transactionId)
    implements PaymentResult {
}

record Failure(String reason)
    implements PaymentResult {
}
```

This helps model a controlled set of alternatives. 🧠

Sealed classes and interfaces are particularly useful with pattern matching and exhaustive reasoning about known variants. 🔍

---

# 🧬 19. Java Generics

Now let's understand one of the most important Java features. 🔥

Generics allow classes, interfaces and methods to operate on parameterised types while providing compile-time type checking. 🧠

## 19.1 The Problem Without Generics

Imagine creating a box that stores an object. 📦

```java
class Box {
    Object value;
}
```

You can store different object types, but retrieving values may require explicit casting. ⚠️

This can introduce runtime type errors.

## 19.2 Generic Class

```java
class Box<T> {

    private T value;

    public void set(T value) {
        this.value = value;
    }

    public T get() {
        return value;
    }
}
```

Usage:

```java
Box<String> textBox = new Box<>();

textBox.set("Hello Java");

String value = textBox.get();
```

The compiler checks that the expected type is used. 🛡️

## 19.3 Generic Type Parameter

In:

```java
class Box<T>
```

`T` is a type parameter. 🧩

Common conventions:

| Symbol | Meaning |
|---|---|
| `T` | Type |
| `E` | Element |
| `K` | Key |
| `V` | Value |
| `N` | Number |
| `R` | Result |

These are conventions, not special Java keywords. 📘

## 19.4 Generic Methods

```java
class Utility {

    public static <T> void display(T value) {
        System.out.println(value);
    }
}
```

Usage:

```java
Utility.display("Java");
Utility.display(100);
Utility.display(25.5);
```

## 19.5 Bounded Generics

Sometimes a generic type must satisfy a restriction. 🔒

Example:

```java
class NumberBox<T extends Number> {

    private T value;

    NumberBox(T value) {
        this.value = value;
    }

    double getDoubleValue() {
        return value.doubleValue();
    }
}
```

The type parameter must be `Number` or one of its permitted subtypes. 🧠

## 19.6 Generic Wildcards

Java provides wildcards for flexible generic APIs. 🔍

### Unbounded Wildcard

```java
List<?> values;
```

This represents a list with some unknown element type. 📦

### Upper-Bounded Wildcard

```java
List<? extends Number>
```

This represents a list of some specific unknown subtype of `Number`. 📘

### Lower-Bounded Wildcard

```java
List<? super Integer>
```

This represents a list whose element type is `Integer` or a supertype of `Integer`. 📗

### PECS Principle

**Producer Extends, Consumer Super.** 🧠

- Use `? extends T` when primarily reading values as `T`.
- Use `? super T` when primarily inserting values of type `T`.

This is a practical guideline, not a replacement for understanding type variance. 🎯

---

# 🧠 20. Type Erasure

One major difference between Java generics and C++ templates is how they are implemented. 🔍

Java generally implements ordinary generics through type erasure. ⚙️

This means generic type information is largely removed or translated into appropriate runtime representations during compilation, with casts and bridge methods generated where required. 📘

Consider:

```java
List<String> names = new ArrayList<>();
```

The generic type `String` provides compile-time checking, but ordinary Java generic instances do not each carry a distinct reified generic type argument at runtime. ⚠️

## 20.1 Java Generics vs C++ Templates

| Feature | Java Generics | C++ Templates |
|---|---|---|
| Main model | Type erasure for ordinary generics | Compile-time template instantiation |
| Runtime type arguments | Generally erased | Type-specific generated code is common |
| Primitive generic arguments | Use wrapper types | Primitive types can be template arguments |
| Type checking | Compile-time | Compile-time |
| Specialisation | No direct C++-style template specialisation | Supported |
| Generic runtime behaviour | Uses erased representation and generated mechanisms | Depends on instantiated type |

## 20.2 Why Can't We Normally Write `List<int>`?

Java generic type arguments must be reference types. ⚠️

Use wrapper classes:

| Primitive | Wrapper |
|---|---|
| `int` | `Integer` |
| `double` | `Double` |
| `char` | `Character` |
| `boolean` | `Boolean` |
| `long` | `Long` |
| `float` | `Float` |
| `byte` | `Byte` |
| `short` | `Short` |

Example:

```java
List<Integer> numbers = new ArrayList<>();
```

Java can automatically convert between compatible primitive and wrapper values through autoboxing and unboxing. 🔄

---

# 📦 21. Java Collections Framework

A collection is an object that groups multiple objects together. 📚

Imagine a university database containing hundreds of students. 🎓

You need efficient ways to store, retrieve, search and organise them.

The Java Collections Framework provides reusable data structures and algorithms for these tasks. 🚀

## 21.1 Main Collection Hierarchy

```text
                 COLLECTION
                     |
          +----------+----------+
          |          |          |
          ▼          ▼          ▼
         LIST       SET       QUEUE
          |          |          |
      +---+---+   +--+--+    +---+---+
      |       |   |     |    |       |
      ▼       ▼   ▼     ▼    ▼       ▼
 ArrayList Linked Hash  Tree  Array  Priority
           List  Set   Set   Deque  Queue
```

`Map` belongs to the Collections Framework but is not a subtype of `Collection`. ⚠️

```text
                MAP
                 |
        +--------+--------+
        |                 |
        ▼                 ▼
     HashMap            TreeMap
```

## 21.2 List

A `List` is an ordered collection that permits duplicates. 📋

Common implementations:

- `ArrayList`.
- `LinkedList`.

Example:

```java
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {

        List<String> students = new ArrayList<>();

        students.add("Aman");
        students.add("Rahul");
        students.add("Aman");

        System.out.println(students);
    }
}
```

Output:

```text
[Aman, Rahul, Aman]
```

## 21.3 ArrayList

`ArrayList` is a resizable-array implementation of `List`. 📦

Common properties:

- Fast indexed access.
- Allows duplicates.
- Maintains element order.
- Supports dynamic resizing.
- Insertion and removal in the middle may require shifting elements.

## 21.4 LinkedList

`LinkedList` is a doubly linked list implementation of `List` and `Deque`. 🔗

It stores elements through linked nodes rather than one contiguous array.

## 21.5 Set

A `Set` does not allow duplicate elements according to its equality rules. 🔐

Common implementations:

- `HashSet`.
- `LinkedHashSet`.
- `TreeSet`.

### Comparison

| Implementation | Main Behaviour |
|---|---|
| `HashSet` | Hash-based; no guaranteed iteration order |
| `LinkedHashSet` | Maintains insertion order |
| `TreeSet` | Maintains sorted order according to comparison |

## 21.6 Queue

A queue commonly represents first-in, first-out processing. 🚶

```java
Queue<String> tasks = new LinkedList<>();

tasks.offer("Task A");
tasks.offer("Task B");

System.out.println(tasks.poll());
```

Output:

```text
Task A
```

## 21.7 Deque

A double-ended queue supports operations at both ends. 🔄

Example implementation: `ArrayDeque`.

It can support stack-like and queue-like usage.

## 21.8 Map

A `Map` stores key-value associations. 🔑

Example:

```java
Map<Integer, String> students = new HashMap<>();

students.put(101, "Aman");
students.put(102, "Rahul");

System.out.println(students.get(101));
```

Output:

```text
Aman
```

## 21.9 Collections Comparison

| Structure | Duplicates | Order | Typical Use |
|---|---|---|---|
| `ArrayList` | Yes | Insertion order | General list |
| `LinkedList` | Yes | Insertion order | Linked sequence/deque operations |
| `HashSet` | No | No guaranteed order | Uniqueness |
| `LinkedHashSet` | No | Insertion order | Unique ordered values |
| `TreeSet` | No | Sorted | Sorted unique values |
| `HashMap` | Keys unique | No guaranteed order | Key-value lookup |
| `LinkedHashMap` | Keys unique | Defined encounter order | Ordered map |
| `TreeMap` | Keys unique | Sorted keys | Sorted lookup |
| `ArrayDeque` | Yes | Deque order | Queue and stack operations |
| `PriorityQueue` | Yes | Priority-based retrieval | Scheduling |

## 21.10 Big-O Fundamentals

Typical complexity characteristics:

| Operation | ArrayList | HashMap | TreeMap |
|---|---:|---:|---:|
| Indexed access | \(O(1)\) | Not applicable | Not applicable |
| Append | Amortised \(O(1)\) | Not applicable | Not applicable |
| Lookup by key | \(O(n)\) search | Expected \(O(1)\) | \(O(\log n)\) |
| Insert by key | Not applicable | Expected \(O(1)\) | \(O(\log n)\) |
| Remove by key | Not applicable | Expected \(O(1)\) | \(O(\log n)\) |

These are typical complexity descriptions; real performance depends on implementation, hashing quality and workload. ⚙️

---

# 🧯 22. Exception Handling in Java

An exception represents an abnormal condition that disrupts normal execution. ⚠️

Java provides structured exception handling through:

- `try`.
- `catch`.
- `finally`.
- `throw`.
- `throws`.

## 22.1 Basic Example

```java
public class Main {

    public static void main(String[] args) {

        try {
            int result = 10 / 0;
            System.out.println(result);
        }
        catch (ArithmeticException error) {
            System.out.println("Cannot divide by zero");
        }
    }
}
```

Output:

```text
Cannot divide by zero
```

## 22.2 Exception Hierarchy

```text
                THROWABLE
                    |
          +---------+---------+
          |                   |
          ▼                   ▼
        ERROR              EXCEPTION
                              |
                    +---------+---------+
                    |                   |
                    ▼                   ▼
             RUNTIME EXCEPTION     OTHER EXCEPTIONS
```

### Error

`Error` represents serious conditions that applications generally are not expected to recover from through ordinary application-level exception handling. ⚠️

### Exception

`Exception` represents conditions applications may handle.

### RuntimeException

`RuntimeException` is a major category of unchecked exceptions. 📘

## 22.3 Checked vs Unchecked Exceptions

| Checked | Unchecked |
|---|---|
| Compiler checks handling or declaration requirements | No mandatory catch-or-declare requirement |
| Usually subclasses of `Exception` excluding `RuntimeException` subclasses | Runtime exceptions and errors |
| Examples: `IOException` | Examples: `NullPointerException` |

## 22.4 `finally`

The `finally` block is commonly used for cleanup that should execute after a `try`/`catch` sequence under normal control-flow conditions. 🧹

```java
try {
    System.out.println("Processing");
}
catch (Exception error) {
    System.out.println("Error occurred");
}
finally {
    System.out.println("Cleanup");
}
```

However, abrupt JVM termination and certain other exceptional conditions can prevent normal execution of `finally`. ⚠️

## 22.5 Try-With-Resources

This is one of Java's most important resource-management features. 🔥

Java uses `AutoCloseable` for resources that can be closed automatically.

Example:

```java
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class Main {

    public static void main(String[] args) {

        try (
            BufferedReader reader =
                new BufferedReader(new FileReader("data.txt"))
        ) {

            System.out.println(reader.readLine());

        }
        catch (IOException error) {
            System.out.println(error.getMessage());
        }
    }
}
```

The resource is closed automatically when the try-with-resources statement finishes. 🧹

## 22.6 Java RAII Comparison

| C++ | Java |
|---|---|
| RAII through object lifetime and destructors | Try-with-resources for closeable resources |
| Deterministic destruction for ordinary objects | No deterministic ordinary object destructor |
| Smart pointers can own resources | Managed references and explicit resource interfaces |
| Stack unwinding destroys constructed automatic objects | `finally` and resource closing mechanisms handle cleanup |

The models are related in purpose but not equivalent in their exact guarantees. 🧠

---

# 🧠 23. Java Memory Management

Now we enter one of the most misunderstood Java topics. 🔥

Beginners often hear:

"Java has garbage collection, so you don't need to think about memory."

That statement is dangerously incomplete. ⚠️

Java manages memory automatically, but developers still need to understand object reachability, memory consumption, allocation pressure and resource management. 🧠

## 23.1 Heap Memory

The JVM heap is the runtime area from which memory for class instances and arrays is generally allocated. 📦

Example:

```java
Student student = new Student();
```

The object is normally allocated on the heap in a conventional JVM implementation. ⚙️

However, JIT optimisation can eliminate allocations or change how values are represented while preserving program semantics. 🔍

## 23.2 Stack Memory

Each thread has its own JVM stack. 🪜

A stack contains frames associated with method invocations. 📘

A frame may contain:

- Local variables.
- Operand stack.
- Runtime bookkeeping information.

Conceptual model:

```text
           JVM THREAD STACK
                  |
          +-------+-------+
          |               |
          ▼               ▼
       main()          calculate()
       frame              frame
          |                 |
          ▼                 ▼
      local refs        local values
```

Do not assume every Java local variable or every object has one fixed physical location. ⚠️

The JVM and JIT compiler may optimise storage and execution. ⚙️

## 23.3 Heap vs Stack

| Heap | Stack |
|---|---|
| Runtime area for objects and arrays | Runtime area for method frames |
| Shared across threads | Each thread has its own JVM stack |
| Managed by garbage collection | Frames are created and removed with method execution |
| Can be a major source of memory pressure | Can experience stack overflow |
| Holds many objects | Holds method execution state |

## 23.4 Garbage Collection

Garbage collection is the process of reclaiming memory occupied by objects that are no longer reachable according to the collector's rules. 🧹

Imagine a room full of toys. 🧸

Some toys are still being used. Others have been abandoned and nobody can reach them.

Garbage collection identifies objects that are no longer reachable and reclaims their memory. 🧠

## 23.5 Reachability

An object is reachable if it can be accessed through a chain of references starting from GC roots. 🔗

GC roots can include:

- References from active thread stacks.
- Static references.
- References held by the JVM.
- Other implementation-specific root categories.

Conceptual diagram:

```text
                 GC ROOT
                    |
                    ▼
                 OBJECT A
                    |
                    ▼
                 OBJECT B
                    |
                    ▼
                 OBJECT C


              UNREACHABLE OBJECT
                    |
                    ▼
                 OBJECT X
```

Object X may be eligible for collection if no reachable path leads to it. 🧹

## 23.6 Important: `null` Does Not Destroy an Object

Consider:

```java
Student student = new Student();

student = null;
```

The reference variable no longer refers to the object. 🔍

If no other reachable reference exists, the object may become eligible for garbage collection.

But collection is not necessarily immediate. ⚠️

## 23.7 Garbage Collection Is Not Guaranteed at a Particular Time

Java does not guarantee that an eligible object will be collected immediately or at a particular moment. 🕒

Calling:

```java
System.gc();
```

is only a request or suggestion to the JVM. ⚠️

It is not a guarantee that garbage collection will occur.

## 23.8 Memory Leaks in Java

Yes, Java applications can have memory leaks. 😭

A memory leak occurs when objects remain reachable even though the application no longer needs them.

Example:

```java
import java.util.ArrayList;
import java.util.List;

class Cache {
    static List<byte[]> data = new ArrayList<>();

    static void store() {
        data.add(new byte[1024 * 1024]);
    }
}
```

If objects are continually added and never removed, memory consumption can grow. 📈

The garbage collector cannot reclaim objects that remain reachable through the static list.

## 23.9 Generational Garbage Collection

Many mainstream JVM collectors use generational ideas, although the exact implementation depends on the selected collector. ⚙️

The basic observation is that many objects have short lifetimes.

A conceptual model:

```text
                 HEAP
                  |
          +-------+-------+
          |               |
          ▼               ▼
       YOUNG            OLD
      GENERATION      GENERATION
          |               |
          ▼               ▼
    Newer objects     Longer-lived
                       objects
```

Young-generation collection can reclaim many short-lived objects efficiently.

Objects that survive may be promoted or otherwise handled according to the collector's policy. 🔍

## 23.10 Common Garbage Collectors

Examples in modern HotSpot JVM distributions include:

- Serial GC.
- Parallel GC.
- G1 GC.
- ZGC.
- Shenandoah, where supported by the distribution.

The availability and behaviour of collectors depend on the JVM implementation and release. ⚠️

---

# 🏷️ 24. Class Loading and Class Initialisation

How does the JVM know what a class means when it encounters one? 🤔

It uses class-loading mechanisms. 🧠

## 24.1 Class Loading

Class loading brings class definitions into the JVM runtime. 📘

The traditional conceptual class-loader hierarchy includes:

- Bootstrap Class Loader.
- Platform Class Loader.
- Application Class Loader.

Custom class loaders can also be created for specialised applications. ⚙️

## 24.2 Class Loading Lifecycle

```text
              CLASS FILE
                  |
                  ▼
               LOADING
                  |
                  ▼
             LINKING
                  |
          +-------+-------+
          |       |       |
          ▼       ▼       ▼
      VERIFY  PREPARE  RESOLVE
                  |
                  ▼
             INITIALISATION
                  |
                  ▼
           CLASS READY FOR USE
```

### Loading

The JVM obtains the class definition.

### Verification

The JVM verifies that the class file satisfies required structural and bytecode constraints.

### Preparation

Static fields are assigned their default values and storage for class-level data is prepared.

### Resolution

Symbolic references may be resolved into direct references.

### Initialisation

Class initialisers and static field initialisation execute according to the JVM rules.

## 24.3 Why Is Class Loading Important?

It enables:

- Dynamic application loading.
- Plugin architectures.
- Framework behaviour.
- Application servers.
- Runtime class discovery.
- Isolation through different class loaders.

---

# 🏷️ 25. Packages and Java Modules

Packages organise related Java classes and interfaces. 📁

Example:

```java
package university.student;

public class Student {
}
```

Packages help:

- Organise source code.
- Prevent naming conflicts.
- Control package-level access.
- Create logical namespaces.

## 25.1 Package Structure

```text
src/
└── university/
    ├── student/
    │   ├── Student.java
    │   └── StudentService.java
    │
    ├── faculty/
    │   └── Faculty.java
    │
    └── course/
        └── Course.java
```

## 25.2 Java Modules

Java Platform Module System provides explicit module boundaries. 🔐

A module can declare which packages it exports and which modules it requires.

Example `module-info.java`:

```java
module university.core {
    exports university.student;
    exports university.course;
}
```

A consuming module can declare:

```java
module university.application {
    requires university.core;
}
```

Modules are particularly useful in large applications and platform-level software. 🏢

Packages and modules solve related but different organisational problems. 🧠

---

# 🪞 26. Reflection and Annotations

## 26.1 Reflection

Reflection allows Java programs to inspect certain class, field, method and constructor metadata at runtime. 🔍

Example:

```java
class Student {
    private String name;
}
```

Inspect the class:

```java
public class Main {

    public static void main(String[] args) {

        Class<Student> type = Student.class;

        System.out.println(type.getName());
    }
}
```

Reflection is useful in:

- Dependency injection frameworks.
- Serialization libraries.
- Object-relational mapping.
- Testing frameworks.
- Plugin systems.

But reflection can introduce complexity, access-control concerns and runtime errors. ⚠️

## 26.2 Annotations

Annotations provide metadata about program elements. 🏷️

Example:

```java
@Override
public String toString() {
    return "Student";
}
```

`@Override` informs the compiler that the method is intended to override an inherited method. 🧠

Other common annotations include:

- `@Deprecated`.
- `@SuppressWarnings`.
- `@FunctionalInterface`.

Frameworks can also define custom annotations. ⚙️

---

# 🧵 27. Threads and Concurrency

Concurrency means multiple tasks can make progress during overlapping periods. 🧵

Java provides a mature concurrency ecosystem.

## 27.1 What Is a Thread?

A thread is an independent path of execution within a process. ⚙️

A Java program typically begins with a main thread. 🚀

Additional threads can be created for concurrent work.

## 27.2 Creating a Thread

```java
class Worker extends Thread {

    @Override
    public void run() {
        System.out.println("Worker running");
    }
}

public class Main {

    public static void main(String[] args) {

        Worker worker = new Worker();

        worker.start();
    }
}
```

Important: `start()` initiates a new thread of execution; directly calling `run()` is an ordinary method invocation. ⚠️

## 27.3 Runnable

A common approach is to implement `Runnable`. 🧠

```java
class Worker implements Runnable {

    @Override
    public void run() {
        System.out.println("Task running");
    }
}
```

Usage:

```java
Thread thread = new Thread(new Worker());

thread.start();
```

## 27.4 Synchronisation

When multiple threads access shared mutable state, coordination may be necessary. 🔐

Example:

```java
class Counter {

    private int count = 0;

    public synchronized void increment() {
        count++;
    }

    public synchronized int getCount() {
        return count;
    }
}
```

The `synchronized` keyword provides monitor-based mutual exclusion and memory-visibility guarantees according to Java's concurrency rules. 🧠

## 27.5 Race Condition

A race condition occurs when program correctness depends on unpredictable timing or ordering of concurrent operations. ⚠️

Example:

Two threads attempt to increment the same counter simultaneously without appropriate synchronisation.

Both may read the same old value and overwrite each other's updates. 😭

## 27.6 ExecutorService

For many applications, managing raw threads directly is unnecessary.

Java provides executor frameworks for task submission and execution. ⚙️

Example:

```java
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class Main {

    public static void main(String[] args) {

        try (ExecutorService executor =
                 Executors.newFixedThreadPool(2)) {

            executor.submit(
                () -> System.out.println("Task 1")
            );

            executor.submit(
                () -> System.out.println("Task 2")
            );
        }
    }
}
```

This uses modern Java's `ExecutorService` resource-management support. 📘

The executor's lifecycle is managed through the try-with-resources mechanism. 🧹

## 27.7 Modern Concurrency

Modern Java also supports virtual threads, introduced as a final feature in Java 21. 🚀

Virtual threads are lightweight threads managed by the Java runtime rather than directly mapping every virtual thread to a separate operating-system thread.

They are particularly useful for many blocking, I/O-oriented workloads. ⚙️

They do not make CPU-intensive work automatically faster. ⚠️

---

# 🧰 28. Java Functional Programming Features

Java is primarily class-based, but it also supports functional-style programming. 🧠

Important features include:

- Lambda expressions.
- Functional interfaces.
- Method references.
- Stream API.
- Optional.
- Functional operations.

## 28.1 Functional Interface

A functional interface has exactly one abstract method, ignoring methods that do not count as abstract instance methods under the relevant rules. 📘

Example:

```java
@FunctionalInterface
interface Calculator {
    int calculate(int a, int b);
}
```

## 28.2 Lambda Expression

```java
Calculator add = (a, b) -> a + b;

System.out.println(add.calculate(10, 20));
```

Output:

```text
30
```

A lambda provides an implementation of a functional interface's abstract method. 🚀

## 28.3 Stream API

Streams support declarative processing of data. 🌊

Example:

```java
import java.util.List;

public class Main {

    public static void main(String[] args) {

        List<Integer> numbers =
            List.of(1, 2, 3, 4, 5, 6);

        numbers.stream()
            .filter(number -> number % 2 == 0)
            .map(number -> number * number)
            .forEach(System.out::println);
    }
}
```

Output:

```text
4
16
36
```

### Visualisation

```text
     INPUT COLLECTION
       1 2 3 4 5 6
             |
             ▼
           FILTER
         Keep evens
             |
             ▼
          2 4 6
             |
             ▼
            MAP
         Square values
             |
             ▼
          4 16 36
             |
             ▼
           OUTPUT
```

## 28.4 Stream Operations

| Operation | Purpose |
|---|---|
| `filter()` | Select elements |
| `map()` | Transform elements |
| `flatMap()` | Flatten nested stream results |
| `sorted()` | Sort elements |
| `distinct()` | Remove duplicates |
| `limit()` | Limit result count |
| `forEach()` | Perform an action |
| `collect()` | Gather results |
| `reduce()` | Combine values |

Streams are generally lazy until a terminal operation triggers processing. 🧠

---

# 🏗️ 29. Java Enterprise Application Architecture

Now let's move from classroom programming to professional software engineering. 🏢

Imagine a university wants an application that supports:

- Student registration.
- Faculty management.
- Course management.
- Fee payments.
- Notifications.
- Reports.
- Authentication.

Would you place all these operations inside one giant Java class? 😭

Absolutely not. 😂

We need modular architecture.

## 29.1 Layered Architecture

A common architecture separates an application into layers. 🧱

```text
                  CLIENT
                    |
                    ▼
             PRESENTATION LAYER
                    |
                    ▼
              APPLICATION LAYER
                    |
                    ▼
                DOMAIN LAYER
                    |
                    ▼
             INFRASTRUCTURE LAYER
                    |
          +---------+---------+
          |                   |
          ▼                   ▼
       DATABASE             EXTERNAL
                            SERVICES
```

### Presentation Layer

Handles communication with the user or external client.

Examples:

- REST controllers.
- Web interfaces.
- Request handling.

### Application Layer

Coordinates application use cases.

Examples:

- Register student.
- Enrol student.
- Process payment.

### Domain Layer

Contains business concepts and rules.

Examples:

- Student.
- Course.
- Enrolment.
- Payment policy.

### Infrastructure Layer

Provides technical implementations.

Examples:

- Database access.
- File storage.
- External APIs.
- Message delivery.

## 29.2 Why Separate Layers?

Because each component should have a clear responsibility. 🎯

Benefits include:

- Lower coupling.
- Better testability.
- Easier maintenance.
- Replaceable implementations.
- Clear dependency boundaries.
- Better team collaboration.

This is not the only valid architecture; real applications may use hexagonal, clean, modular-monolith or microservice architectures depending on requirements. 🌍

---

# 🔌 30. Dependency Injection

Dependency Injection (DI) is a technique for supplying an object with the dependencies it needs rather than having it create those dependencies internally. 🧠

Imagine a notification service that directly creates an email provider. 📩

If you later want SMS notifications, you must modify the service itself. ⚠️

Instead, depend on an interface.

## 30.1 Without Dependency Injection

```java
class NotificationService {

    private EmailSender sender = new EmailSender();

    void send(String message) {
        sender.send(message);
    }
}
```

This tightly couples the service to one implementation.

## 30.2 With Dependency Injection

```java
interface MessageSender {
    void send(String message);
}

class EmailSender implements MessageSender {

    @Override
    public void send(String message) {
        System.out.println("Email: " + message);
    }
}

class SmsSender implements MessageSender {

    @Override
    public void send(String message) {
        System.out.println("SMS: " + message);
    }
}

class NotificationService {

    private final MessageSender sender;

    NotificationService(MessageSender sender) {
        this.sender = sender;
    }

    void notifyUser(String message) {
        sender.send(message);
    }
}
```

Usage:

```java
MessageSender sender = new EmailSender();

NotificationService service =
    new NotificationService(sender);

service.notifyUser("Welcome!");
```

Now the dependency can be replaced without changing the service's core implementation. 🚀

## 30.3 Types of Dependency Injection

| Type | Description |
|---|---|
| Constructor Injection | Dependencies supplied through constructor |
| Setter Injection | Dependencies supplied through setter |
| Field Injection | Dependencies assigned directly to fields, often through framework mechanisms |

Constructor injection is often a strong default for required dependencies because it makes them explicit and supports immutable dependency references. 🔐

---

# 🌐 31. Introduction to Spring and Spring Boot

Java has a large enterprise framework ecosystem. 🏢

One of the most important examples is Spring. 🌱

Spring provides infrastructure for building modular enterprise applications.

Spring Boot simplifies application setup and configuration.

## 31.1 What Is Spring?

Spring is an application framework for Java that supports dependency injection, application composition, web development and many other facilities. ⚙️

## 31.2 What Is Spring Boot?

Spring Boot builds on Spring and provides conventions and tooling to simplify application development and deployment. 🚀

It supports:

- Auto-configuration.
- Starter dependencies.
- Embedded web servers.
- Application configuration.
- Production-oriented monitoring integrations.

## 31.3 Spring Application Flow

```text
              HTTP REQUEST
                    |
                    ▼
                 CLIENT
                    |
                    ▼
                CONTROLLER
                    |
                    ▼
                 SERVICE
                    |
                    ▼
               REPOSITORY
                    |
                    ▼
                DATABASE
                    |
                    ▼
                RESPONSE
```

We will study Spring more deeply when building actual backend applications. 🧠

---

# 🧪 32. Practical Coding Laboratory

Now the real training begins. 😎

Don't just read the code. Type it, compile it, execute it and modify it. 💻

## Lab 01 — Hello Java

**Objective:** Understand Java program structure. 🚀

Create:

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

Run:

```bash
java Main
```

Observe the generated `.class` file. 🔍

## Lab 02 — Student Object Model

**Objective:** Understand classes, objects and instance fields. 🎓

Requirements:

1. Create a `Student` class.
2. Add roll number.
3. Add name.
4. Add marks.
5. Create two objects.
6. Assign different values.
7. Display both objects.

## Lab 03 — Reference Aliasing

**Objective:** Understand how multiple references can access the same object. 🔗

Create two variables referring to one object.

Modify the object through the second reference.

Observe the value through the first reference.

## Lab 04 — Constructor Overloading

**Objective:** Understand constructors and constructor chaining. 🏗️

Create an `Employee` class with:

- Default constructor.
- Name constructor.
- Name and salary constructor.

## Lab 05 — Encapsulated Bank Account

**Objective:** Protect object invariants. 🏦

Requirements:

- Private balance.
- Deposit operation.
- Withdrawal operation.
- Balance accessor.
- Invalid-operation handling.

Use integer minor units for monetary values. 💰

## Lab 06 — Static Counter

**Objective:** Understand class-level state. 🔄

Create a class that tracks the number of objects constructed.

Record how static and instance fields behave.

## Lab 07 — Inheritance Hierarchy

**Objective:** Implement inheritance. 🌳

Create:

- Person.
- Student.
- Faculty.
- Administrator.

Give each class appropriate behaviour.

## Lab 08 — Runtime Polymorphism

**Objective:** Understand dynamic method dispatch. 🎭

Create:

- Animal.
- Dog.
- Cat.
- Cow.

Override a common method.

Store the objects through base-class references and invoke the method.

## Lab 09 — Abstract Class

**Objective:** Understand abstraction through shared foundations. 🧠

Create an abstract `PaymentMethod` class.

Implement:

- UpiPayment.
- CardPayment.
- CashPayment.

## Lab 10 — Multiple Interfaces

**Objective:** Understand Java interface implementation. 🔌

Create:

- Printable.
- Scannable.
- NetworkConnectable.

Create a device implementing multiple interfaces.

## Lab 11 — Generic Repository

**Objective:** Understand generic classes and methods. 📦

Create:

```java
class Repository<T> {
    // Implement storage and retrieval
}
```

Use it with different object types.

## Lab 12 — Collections Framework

**Objective:** Work with Java collections. 📚

Implement:

- Student list using `ArrayList`.
- Unique student IDs using `HashSet`.
- Student lookup using `HashMap`.
- Sorted student records using `TreeMap`.

## Lab 13 — Exception Handling

**Objective:** Handle failures safely. 🧯

Create a fee-payment operation that validates input and reports failures.

## Lab 14 — File Resource Management

**Objective:** Use try-with-resources. 📁

Create a file reader and writer.

Verify that resources are closed automatically.

## Lab 15 — Multithreading

**Objective:** Understand Java concurrency. 🧵

Create two worker tasks.

Execute them concurrently.

Observe the output ordering.

## Lab 16 — Stream API

**Objective:** Use declarative data processing. 🌊

Given a collection of students:

- Filter students with passing marks.
- Sort by marks.
- Transform names.
- Calculate the average.

## Lab 17 — Reflection

**Objective:** Inspect runtime class information. 🪞

Use reflection to inspect a class's fields, methods and constructors.

## Lab 18 — Multi-Package Project

**Objective:** Build a structured Java application. 🏗️

Create separate packages for:

- Student.
- Faculty.
- Course.
- Service.
- Application.

Compile and execute the project.

---

# 🧠 33. Problem-Solving Challenges

Complete these independently after the laboratories. 🎯

| ID | Problem | Main Concept |
|---|---|---|
| M26-P01 | Student Management System | Classes and objects |
| M26-P02 | Reference Identity Explorer | References and equality |
| M26-P03 | Secure Bank Account | Encapsulation |
| M26-P04 | Employee Hierarchy | Inheritance |
| M26-P05 | Notification Framework | Interfaces |
| M26-P06 | Payment Processing Engine | Polymorphism |
| M26-P07 | Generic Data Repository | Generics |
| M26-P08 | Student Ranking System | Collections |
| M26-P09 | File Processing Utility | Exception handling |
| M26-P10 | Concurrent Task Processor | Threads |
| M26-P11 | Object Metadata Inspector | Reflection |
| M26-P12 | Functional Student Analytics | Streams and lambdas |

## 🔥 Advanced Challenge — The JVM Detective

You receive a Java program that:

- Creates thousands of objects.
- Stores references in collections.
- Uses multiple threads.
- Loads classes dynamically.
- Performs repeated method calls.

Your task is to investigate:

1. Which objects remain reachable?
2. Which objects can become eligible for garbage collection?
3. How do class loaders affect class identity?
4. Which methods might benefit from JIT compilation?
5. Where could memory pressure occur?
6. Could concurrent operations produce race conditions?
7. Which collections are appropriate?
8. Which objects should be immutable?
9. How should resources be closed?
10. How would you investigate a memory leak?

**Deliverable:** `JVM_INVESTIGATION_REPORT.md` 📄

---

# 🏢 34. Industry Applications and Engineering Scenarios

Let's connect Java to real-world engineering. 🌍

## 34.1 Banking Applications

Java can be used to build transaction-processing services.

Relevant concepts:

- Object modelling.
- Interfaces.
- Transactions.
- Exception handling.
- Database access.
- Concurrency.
- Security.

## 34.2 E-Commerce Systems

A shopping application may contain:

- Customer.
- Product.
- Cart.
- Order.
- Payment.
- Shipment.
- Notification.

These domain entities interact through application services and persistence mechanisms. 🛒

## 34.3 Backend APIs

Java backend services commonly expose REST APIs.

Relevant concepts:

- Controllers.
- Service classes.
- Dependency injection.
- DTOs.
- Validation.
- Exception mapping.
- Persistence.

## 34.4 Android Development

Java has a major historical role in Android development and remains relevant in the Android ecosystem. 📱

Kotlin is now a major language for modern Android development, but understanding Java is valuable for Android APIs, libraries and existing codebases.

## 34.5 Distributed Systems

Java's networking, concurrency and enterprise ecosystem make it useful for distributed applications. 🌐

Relevant topics include:

- Service communication.
- Serialization.
- Messaging.
- Thread management.
- Resilience.
- Observability.

---

# 🔬 35. Performance and Runtime Engineering

A Java engineer should understand more than just syntax. ⚙️

## 35.1 JIT Optimisation

The JVM may optimise frequently executed code based on runtime observations.

Examples of optimisation techniques include:

- Method inlining.
- Escape analysis.
- Dead-code elimination.
- Loop optimisations.
- Devirtualisation where possible.

The exact optimisations depend on the JVM and execution profile. 🔍

## 35.2 Escape Analysis

Escape analysis helps determine whether an object or reference escapes a particular scope or thread. 🧠

This can enable optimisations such as eliminating certain allocations or replacing object allocations with scalar values where safe.

Do not assume every object is physically allocated on the heap merely because Java source code uses `new`. ⚠️

## 35.3 Profiling

Profiling helps investigate:

- CPU usage.
- Allocation rates.
- Garbage-collection behaviour.
- Thread contention.
- Memory consumption.
- Slow methods.

Useful tools include:

- Java Flight Recorder.
- Java Mission Control.
- VisualVM.
- JDK diagnostic utilities.

## 35.4 Benchmarking

Never optimise based only on intuition. 😄

Measure actual performance using suitable benchmark techniques.

For JVM microbenchmarks, JMH is a widely used tool because naive timing loops can produce misleading results due to JIT optimisation, warmup and runtime behaviour. 📊

---

# 🧰 36. Professional Java Tooling Ecosystem

A professional Java developer should become comfortable with the following tools. 🛠️

| Category | Tool |
|---|---|
| JDK | OpenJDK |
| IDE | IntelliJ IDEA |
| Alternative IDE | Eclipse |
| Editor | VS Code |
| Build | Maven |
| Build | Gradle |
| Unit Testing | JUnit |
| Mocking | Mockito |
| Code Quality | Checkstyle |
| Static Analysis | SpotBugs |
| Static Analysis | SonarQube |
| Debugging | JDB |
| Profiling | Java Flight Recorder |
| Monitoring | Java Mission Control |
| API Testing | Postman |
| Version Control | Git |
| Collaboration | GitHub |
| Backend Framework | Spring Boot |

Install tools as needed rather than installing everything immediately. 🎯

---

# 🏗️ 37. Maven — Introduction to Java Build Engineering

Maven is a build and dependency-management tool widely used in Java projects. 📦

It uses a project descriptor called `pom.xml`.

## 37.1 Example Project Structure

```text
university-app/
│
├── pom.xml
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── university/
│   │   │       └── Main.java
│   │   │
│   │   └── resources/
│   │
│   └── test/
│       └── java/
│
└── target/
```

## 37.2 Basic Maven Commands

Compile:

```bash
mvn compile
```

Run tests:

```bash
mvn test
```

Package:

```bash
mvn package
```

Clean generated files:

```bash
mvn clean
```

## 37.3 Dependency Management

Maven can download and manage external libraries declared in `pom.xml`.

Example dependency:

```xml
<dependency>
    <groupId>org.junit.jupiter</groupId>
    <artifactId>junit-jupiter</artifactId>
    <version>5.12.2</version>
    <scope>test</scope>
</dependency>
```

Choose compatible, currently maintained versions when setting up an actual project. 🔍

---

# 🧪 38. Testing and Quality Assurance

Professional Java development requires automated testing. 🛡️

## 38.1 Unit Testing with JUnit

JUnit is a popular Java testing framework. 🧪

Example:

```java
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class CalculatorTest {

    @Test
    void addsTwoNumbers() {

        Calculator calculator = new Calculator();

        assertEquals(30, calculator.add(10, 20));
    }
}
```

## 38.2 Testing Categories

| Test Type | Purpose |
|---|---|
| Unit Testing | Verify individual methods and classes |
| Integration Testing | Verify component interactions |
| API Testing | Verify service endpoints |
| Regression Testing | Protect existing behaviour |
| Performance Testing | Measure throughput and latency |
| Concurrency Testing | Investigate concurrent behaviour |
| Security Testing | Identify security weaknesses |

## 38.3 Code Quality Checklist

- [ ] Use meaningful names.
- [ ] Keep classes focused.
- [ ] Keep methods reasonably small.
- [ ] Prefer composition where appropriate.
- [ ] Use interfaces for suitable abstraction boundaries.
- [ ] Avoid unnecessary inheritance.
- [ ] Use generics correctly.
- [ ] Handle exceptions deliberately.
- [ ] Close resources.
- [ ] Avoid unnecessary shared mutable state.
- [ ] Write automated tests.
- [ ] Document public APIs.
- [ ] Avoid hardcoded secrets.
- [ ] Validate untrusted input.

---

# 🌍 39. Multi-Language Comparison — Java vs Other Languages

Now let's connect Java with our broader multi-language programme. 🌎

| Concept | C++ | Java | Python | C# | TypeScript |
|---|---|---|---|---|---|
| Class model | Class-based | Class-based | Dynamic class model | Class-based | Class and prototype runtime |
| Object references | Pointers/references | Managed references | Object references | Managed references | Object references |
| Memory management | RAII and ownership tools | Garbage collection | Automatic memory management | Garbage collection | Garbage collection |
| Multiple class inheritance | Yes | No | Yes | No | Class inheritance is single |
| Multiple interfaces | Supported | Yes | ABCs/protocols and multiple inheritance | Yes | Interfaces |
| Generics | Templates | Type erasure | Dynamic typing and typing ecosystem | Reified/runtime-aware generics in many contexts | Erased types in ordinary runtime |
| Runtime | Native | JVM | Python runtime | CLR | JavaScript runtime |

## 39.1 Java's Engineering Philosophy

Java emphasises:

- Managed execution.
- Portability.
- Strong static typing.
- A mature standard library.
- Structured application development.
- Runtime services.
- Enterprise tooling.

## 39.2 What Java Does Not Guarantee

Java does not automatically guarantee:

- Bug-free applications.
- Memory-leak-free applications.
- Thread-safe applications.
- Secure authentication.
- Fast execution for every workload.
- Identical behaviour across all runtime environments.

Those properties still depend on software design and engineering quality. 🧠

---

# 🏢 40. Internship-Style Assignment

## Assignment ID: `STAGE-V-M26-A01`

## Title: Java University Management and Enterprise Service System

### 🎯 Objective

Build a modular Java application that demonstrates object-oriented design, interfaces, generics, collections, exception handling and enterprise architecture.

## Functional Requirements

1. Register students.
2. Manage faculty records.
3. Manage departments.
4. Manage courses.
5. Enrol students in courses.
6. Process fee payments.
7. Send notifications.
8. Store and retrieve records.
9. Validate business rules.
10. Handle application errors.

## Technical Requirements

- Java 21 or later.
- Classes and objects.
- Encapsulation.
- Inheritance.
- Interfaces.
- Abstract classes.
- Polymorphism.
- Generics.
- Collections Framework.
- Exception handling.
- File or database persistence.
- Automated tests.
- Maven or Gradle.

## Suggested Architecture

```text
               UNIVERSITY APPLICATION
                         |
              +----------+----------+
              |                     |
              ▼                     ▼
         APPLICATION             DOMAIN
           LAYER                  LAYER
              |                     |
              ▼                     ▼
          SERVICES              ENTITIES
              |
      +-------+-------+
      |       |       |
      ▼       ▼       ▼
   PAYMENT  NOTIFY  ENROLMENT
   SERVICE  SERVICE SERVICE
      |       |       |
      +-------+-------+
              |
              ▼
         REPOSITORIES
              |
              ▼
           DATABASE
```

## Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
CLASS_DIAGRAM.md
PACKAGE_STRUCTURE.md
INTERFACE_SPECIFICATION.md
SERVICE_ARCHITECTURE.md
GENERIC_REPOSITORY_DESIGN.md
EXCEPTION_HANDLING_POLICY.md
DATA_PERSISTENCE_DESIGN.md
TEST_PLAN.md
BUILD_INSTRUCTIONS.md
CODE_REVIEW_REPORT.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected project artefacts to create in your repository. 📁

---

# 🚀 41. Advanced Engineering Challenge

## Challenge ID: `STAGE-V-M26-C01`

## Title: Extensible Java Enterprise Service Framework

### Scenario

A software organisation needs a Java framework that can support replaceable service implementations. 🏢

The framework must support:

- Payment providers.
- Notification providers.
- Storage providers.
- Authentication providers.
- Logging providers.
- External API integrations.

### Requirements

1. Define clear interfaces.
2. Implement interchangeable providers.
3. Use dependency injection.
4. Use immutable data-transfer objects where appropriate.
5. Use generics for reusable repository components.
6. Handle failures with meaningful exceptions.
7. Use collections appropriately.
8. Support concurrent request processing.
9. Include automated tests.
10. Document public APIs.
11. Measure application performance.
12. Produce a reproducible build.

### Advanced Investigation

Answer these questions:

- How would you add a new payment provider without changing the payment service?
- How would you test a service without accessing the real database?
- How would you prevent memory leaks caused by retained references?
- How would you handle concurrent payment requests?
- How would you make the application observable?
- How would you design versioned service contracts?
- How would you deploy the application safely?

**Expected Outcome:** A modular, testable Java service framework with professional engineering documentation. 🏆

---

# 📊 42. Technical Assessment

Complete this section after finishing the practical laboratories. 📝

## Section A — Conceptual Questions

1. What is Java?
2. Explain the JDK, JRE and JVM.
3. What is bytecode?
4. Explain the Java execution pipeline.
5. What is JIT compilation?
6. Explain Java classes and objects.
7. What are Java references?
8. Differentiate `==` and `equals()`.
9. Explain constructors.
10. What is constructor overloading?
11. Explain access modifiers.
12. Differentiate static and instance members.
13. Explain inheritance.
14. Differentiate method overloading and overriding.
15. What is dynamic method dispatch?
16. What is an abstract class?
17. What is an interface?
18. Explain default interface methods.
19. What is the Object class?
20. Explain `equals()` and `hashCode()`.
21. What are immutable objects?
22. What are records?
23. What are sealed classes?
24. What are Java generics?
25. Explain type erasure.
26. What are wildcards?
27. Explain the Collections Framework.
28. Differentiate List, Set and Map.
29. Explain checked and unchecked exceptions.
30. What is try-with-resources?
31. Explain garbage collection.
32. What are GC roots?
33. Explain class loading.
34. What is reflection?
35. What are annotations?
36. Explain threads and synchronisation.
37. What are lambda expressions?
38. Explain the Stream API.
39. What is dependency injection?
40. Explain layered architecture.

## Section B — Programming Questions

1. Implement a Student class.
2. Demonstrate reference aliasing.
3. Implement constructor overloading.
4. Create an encapsulated bank account.
5. Demonstrate static members.
6. Implement inheritance.
7. Demonstrate method overriding.
8. Create an abstract class.
9. Implement multiple interfaces.
10. Create an immutable class.
11. Implement a generic repository.
12. Use `ArrayList` and `HashMap`.
13. Implement custom exception handling.
14. Write a file-processing program.
15. Create two concurrent tasks.
16. Process data using streams.
17. Inspect class information through reflection.
18. Build a multi-package application.

## Section C — Engineering Questions

1. How would you design a replaceable payment system?
2. How would you prevent accidental object mutation?
3. How would you identify a Java memory leak?
4. How would you investigate slow garbage collection?
5. How would you prevent a race condition?
6. How would you organise an enterprise application?
7. How would you test a service independently?
8. How would you manage dependencies?
9. How would you investigate a JVM performance problem?
10. How would you prepare a Java application for production?

---

# 🧑‍💼 43. Professional Assessment

Technical knowledge must be supported by evidence of professional software development. 🏢

| Assessment | Expected Evidence |
|---|---|
| Requirement Analysis | Functional and nonfunctional requirements |
| Domain Modelling | Entities and relationships |
| Architecture | Layered or modular design |
| Implementation | Working Java application |
| Testing | Automated tests |
| Debugging | Reproduced and resolved defects |
| Build Engineering | Maven or Gradle build |
| Dependency Management | Controlled library dependencies |
| Git Workflow | Feature branches and meaningful commits |
| Code Review | Review comments and improvements |
| Documentation | Architecture and API documentation |
| Delivery | Reproducible build and project report |

## Suggested Evaluation Weights

| Component | Weight |
|---|---:|
| Java Fundamentals | 10% |
| JVM and Runtime Understanding | 15% |
| OOP Implementation | 15% |
| Interfaces and Generics | 15% |
| Collections and Exception Handling | 10% |
| Memory and Concurrency | 10% |
| Testing and Build Engineering | 10% |
| Documentation and Collaboration | 5% |
| Integrated Project | 10% |
| **Total** | **100%** |

---

# 📈 44. Mastery Tracker

Track each skill independently. 🎯

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Java Fundamentals | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| JDK/JVM Architecture | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Bytecode and JIT | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Classes and Objects | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| References and Equality | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Constructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Encapsulation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Polymorphism | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Abstract Classes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Interfaces | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Generics | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Collections | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Exception Handling | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Garbage Collection | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Class Loading | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Concurrency | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Functional Features | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Enterprise Architecture | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Testing and Build Tools | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- **L0 — Not Started:** No meaningful study completed. 🌱
- **L1 — Concepts Understood:** Can explain the concepts. 📘
- **L2 — Implementation Completed:** Can implement guided examples. 💻
- **L3 — Standard Problems Solved:** Can independently solve common problems. 🧠
- **L4 — Unfamiliar Problems Solved:** Can investigate unfamiliar requirements. 🔍
- **L5 — Advanced Mastery Demonstrated:** Can design, test, review and maintain production-oriented software. 🏆

---

# 🏁 45. Module Completion Criteria

Do not mark this module complete just because the document has been read. 😂

You must demonstrate the following.

## Technical Completion

- [ ] Explain Java's development and execution ecosystem.
- [ ] Explain JDK, runtime and JVM.
- [ ] Explain bytecode.
- [ ] Explain JIT compilation.
- [ ] Understand classes and objects.
- [ ] Understand references and object identity.
- [ ] Understand constructors.
- [ ] Implement encapsulation.
- [ ] Understand static and instance members.
- [ ] Implement inheritance.
- [ ] Explain overriding and overloading.
- [ ] Implement runtime polymorphism.
- [ ] Implement abstract classes.
- [ ] Implement multiple interfaces.
- [ ] Understand `Object`.
- [ ] Implement `equals()` and `hashCode()` correctly.
- [ ] Understand immutability and records.
- [ ] Understand sealed classes.
- [ ] Implement generics.
- [ ] Explain type erasure.
- [ ] Use collections.
- [ ] Handle exceptions.
- [ ] Use try-with-resources.
- [ ] Explain garbage collection.
- [ ] Understand class loading.
- [ ] Understand reflection and annotations.
- [ ] Implement basic concurrency.
- [ ] Use lambdas and streams.
- [ ] Understand dependency injection.
- [ ] Build a modular Java application.

## Professional Completion

- [ ] Analyse application requirements.
- [ ] Design a Java domain model.
- [ ] Organise packages.
- [ ] Configure Maven or Gradle.
- [ ] Write automated tests.
- [ ] Debug application defects.
- [ ] Use Git and GitHub.
- [ ] Conduct a code review.
- [ ] Document architecture.
- [ ] Complete the internship-style assignment.
- [ ] Demonstrate an integrated project.

---

# 📚 46. Official Documentation and Learning Resources

Use official references to verify language and runtime behaviour. 🔍

1. ☕ **Java Language Documentation:** [Oracle Java Documentation](https://docs.oracle.com/en/java/)
2. ⚙️ **Java Virtual Machine Specification:** [JVM Specification](https://docs.oracle.com/javase/specs/)
3. 📘 **Java Language Specification:** [JLS](https://docs.oracle.com/javase/specs/jls/se25/html/)
4. 🧰 **OpenJDK:** [OpenJDK](https://openjdk.org/)
5. 🏗️ **Maven:** [Apache Maven](https://maven.apache.org/)
6. ⚙️ **Gradle:** [Gradle Documentation](https://docs.gradle.org/)
7. 🧪 **JUnit:** [JUnit Documentation](https://junit.org/junit5/docs/current/user-guide/)
8. 🌱 **Spring:** [Spring Documentation](https://docs.spring.io/)
9. 🚀 **Spring Boot:** [Spring Boot Documentation](https://docs.spring.io/spring-boot/reference/)
10. 🔍 **Java API:** [Java Platform API Documentation](https://docs.oracle.com/en/java/javase/)

Prefer documentation for the Java version actually used by your project. 📘

---

# 🧠 47. Final Mental Model — How Java Works

Let's combine everything into one engineering picture. 😎

```text
                   JAVA APPLICATION
                           |
                           ▼
                     SOURCE CODE
                         .java
                           |
                           ▼
                       JAVAC
                           |
                           ▼
                       BYTECODE
                         .class
                           |
                           ▼
                          JVM
                           |
          +----------------+----------------+
          |                |                |
          ▼                ▼                ▼
      CLASS LOADER    BYTECODE VERIFY    RUNTIME
          |                                 |
          +----------------+----------------+
                           |
              +------------+------------+
              |                         |
              ▼                         ▼
          EXECUTION                MEMORY MGMT
              |                         |
        +-----+------+             +----+-----+
        |            |             |          |
        ▼            ▼             ▼          ▼
    INTERPRETER     JIT           HEAP       STACKS
        |            |             |
        +------------+             ▼
              |                GARBAGE
              ▼               COLLECTION
          APPLICATION
              |
       +------+------+------+
       |      |      |      |
       ▼      ▼      ▼      ▼
      OOP  GENERICS  APIs  THREADS
       |      |      |      |
       +------+------+------+
              |
              ▼
       ENTERPRISE SYSTEM
              |
       +------+------+------+
       |      |      |      |
       ▼      ▼      ▼      ▼
      TEST  BUILD  DEPLOY  MONITOR
              |
              ▼
       RELIABLE SOFTWARE
```

## 💎 The 12 Golden Rules of Java Engineering

1. 🧠 Understand the JVM rather than treating Java as magic.
2. 🎯 Understand the difference between objects and references.
3. 🔒 Protect object invariants through encapsulation.
4. 🌳 Use inheritance for meaningful subtype relationships.
5. 🔌 Use interfaces to establish suitable contracts.
6. 📦 Use generics to build type-safe reusable components.
7. 🧊 Prefer immutability where it simplifies correctness.
8. 🧹 Remember that garbage collection does not replace resource cleanup.
9. 🧵 Treat shared mutable state carefully in concurrent applications.
10. 🧪 Write automated tests.
11. 🏗️ Build modular applications with clear responsibilities.
12. 🚀 Measure and investigate before optimising.

---

# 🏆 48. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Java ecosystem | Documented |
| JVM and bytecode | Documented |
| JIT compilation | Documented |
| Object model | Documented |
| References and identity | Documented |
| Constructors and encapsulation | Documented |
| Inheritance and polymorphism | Documented |
| Abstract classes and interfaces | Documented |
| Object class and equality | Documented |
| Immutability and records | Documented |
| Generics and type erasure | Documented |
| Collections Framework | Documented |
| Exception handling | Documented |
| Garbage collection | Documented |
| Class loading | Documented |
| Reflection and annotations | Documented |
| Concurrency | Documented |
| Functional programming features | Documented |
| Enterprise architecture | Documented |
| Maven and build engineering | Documented |
| Practical laboratories | Defined |
| Engineering assignment | Defined |
| Advanced challenge | Defined |
| Assessments | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

**MODULE 26 — LEARNING DOCUMENTATION COMPLETE; PRACTICAL MASTERY PENDING.** 📘

---

# 🚀 49. What's Next?

## Module 27 — OOP in Python: Dynamic Objects, MRO and Protocols 🐍

Next, we enter Python's fascinating object model. 😎

We'll investigate:

- Why everything in Python behaves like an object.
- How Python classes are created.
- What `self` actually means.
- How attributes are looked up.
- How descriptors work.
- How multiple inheritance works.
- What MRO and C3 linearisation mean.
- How `super()` works.
- How ABCs and protocols differ.
- How Python manages memory.
- How decorators and metaclasses influence class behaviour.

And we'll compare Python's dynamic model with Java's statically typed, JVM-based model. 🧠

> **A strong engineer does not merely know how to use a programming language. They understand the execution model, runtime behaviour, design philosophy and engineering trade-offs behind it.** 💻🌍
