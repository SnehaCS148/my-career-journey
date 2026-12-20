# 🟣 Module 28 — OOP in C#: .NET Object Model and Interfaces

> **Stage V — Multi-Language Engineering** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 🧠

---

# 🎯 1. Module Introduction

Welcome to C#! 🟣

We've already explored three very different approaches to object-oriented programming:

- **C++:** Explicit object lifetime, RAII, value semantics, and low-level control. ⚙️
- **Java:** JVM, class-based OOP, interfaces, garbage collection, and enterprise development. ☕
- **Python:** Dynamic objects, duck typing, MRO, and structural protocols. 🐍

Now we're entering the world of **C# and the .NET platform**. 🚀

C# combines strong static typing, modern object-oriented design, managed memory, powerful abstractions, and a mature development ecosystem. 🧩

It is widely used in:

- Enterprise applications. 🏢
- Web APIs and backend systems. 🌐
- Desktop applications. 🖥️
- Game development with Unity. 🎮
- Cloud services. ☁️
- Cross-platform applications. 📱
- Distributed systems. 🔗
- Developer tooling and automation. 🛠️

### 🧠 What makes C# interesting?

Imagine building an application where:

- Students register for courses. 🎓
- Teachers manage academic records. 👨‍🏫
- Notifications are delivered through different providers. 🔔
- A database stores information. 🗄️
- Different payment providers can be integrated. 💳
- New features can be introduced without rewriting the entire application. 🚀

C# gives us a rich set of tools to design such systems. 🧩

### 🎓 Learning objectives

By the end of this module, you should be able to:

1. Explain C# and the .NET ecosystem. 🧠
2. Understand the CLR and managed execution. ⚙️
3. Understand C# classes, objects, and references. 🏗️
4. Implement constructors, properties, and access modifiers. 🔐
5. Understand inheritance, overriding, and polymorphism. 🧬
6. Design abstract classes and interfaces. 🤝
7. Understand delegates, events, and lambda expressions. 📣
8. Use generics and generic constraints. 🧩
9. Understand collections and LINQ. 📊
10. Understand garbage collection and resource disposal. ♻️
11. Use exceptions and asynchronous programming. ⚡
12. Build modular, testable, maintainable C# applications. 🚀

### 🏆 The central engineering goal

**Learn to design C# software that is strongly typed, extensible, testable, secure, and maintainable.**

---

# 🧭 2. Prerequisites and Connections

Before entering C#, you should understand basic programming concepts. 📚

| Concept | Required understanding |
|---|---|
| Variables | Storing and referencing data |
| Data types | Integer, floating-point, string, Boolean |
| Conditions | `if`, `else`, `switch` |
| Loops | `for`, `while`, `foreach` |
| Functions | Parameters and return values |
| Arrays | Collections of elements |
| Classes | Object-oriented programming |
| Methods | Behaviour associated with objects |
| Exceptions | Handling exceptional situations |

### 🔗 Connections with previous modules

| Previous module | Connection with C# |
|---|---|
| Module 07 | Classes and objects |
| Module 08 | Encapsulation and access control |
| Module 09 | Constructors and initialisation |
| Module 10 | Object lifetime |
| Module 11 | Static and instance members |
| Module 12 | ADTs and invariants |
| Module 14 | Copying and assignment |
| Module 15 | Shallow and deep copying |
| Module 16 | RAII and garbage collection |
| Module 17 | References and ownership |
| Module 18 | Memory safety |
| Module 19 | Inheritance |
| Module 20 | Interfaces and multiple inheritance |
| Module 21 | Composition and relationships |
| Module 22 | Polymorphism |
| Module 23 | Dynamic dispatch |
| Module 24 | Abstraction and interface-based design |
| Module 26 | Java and JVM |
| Module 27 | Python's dynamic object model |

---

# 🟣 3. What Is C#?

C# (pronounced **C-sharp**) is a modern, general-purpose, statically typed programming language developed by Microsoft. 🟣

It is designed for building a wide range of applications using the .NET platform. 🚀

C# supports:

- Object-oriented programming. 🏗️
- Functional programming features. 🧠
- Generic programming. 🧩
- Asynchronous programming. ⚡
- Event-driven programming. 📣
- Declarative query operations through LINQ. 🔎

### 🧩 Example

```csharp
using System;

class Program
{
    static void Main()
    {
        Console.WriteLine("Hello, C#!");
    }
}
```

Output:

```text
Hello, C#!
```

Let's understand the code. 🔍

| Code | Meaning |
|---|---|
| `using System;` | Makes names from the `System` namespace available |
| `class Program` | Declares a class |
| `static void Main()` | Declares a traditional program entry-point method |
| `Console.WriteLine()` | Writes text to standard output |
| `{ }` | Defines a code block |
| `;` | Terminates a statement |

Modern C# also supports top-level statements, so the traditional `Program` class is not always necessary. 🧠

---

# ⚙️ 4. Understanding the .NET Ecosystem

Before learning advanced C#, we must understand something important. 🧠

**C# is a programming language; .NET is a development platform and runtime ecosystem.**

They are related, but they are not the same thing. ⚠️

### 🏗️ Imagine a restaurant

Think of a restaurant:

- C# is the language used by the chef to describe the recipe. 👨‍🍳
- .NET is the kitchen environment, tools, equipment, and supporting facilities. 🍳
- CLR is the execution environment that manages the cooking process. ⚙️
- Libraries are the ready-made ingredients and utilities. 🧰

You write the program in C#, and .NET provides the environment and facilities needed to build and execute it. 🚀

## 4.1 Major .NET components

| Component | Responsibility |
|---|---|
| C# | Programming language |
| .NET SDK | Development tools and build facilities |
| .NET Runtime | Environment for executing managed applications |
| CLR | Common Language Runtime |
| BCL | Base Class Library |
| JIT Compiler | Converts IL into native machine code at runtime |
| NuGet | Package management ecosystem |

### Visualisation

```text
             YOUR APPLICATION
                    │
                    ▼
             C# SOURCE CODE
                Program.cs
                    │
                    ▼
             C# COMPILER
                  Roslyn
                    │
                    ▼
          COMMON INTERMEDIATE
               LANGUAGE
                 (IL)
                    │
                    ▼
             .NET ASSEMBLY
               Program.dll
                    │
                    ▼
             COMMON LANGUAGE
                 RUNTIME
                  (CLR)
                    │
          ┌─────────┼──────────┐
          ▼         ▼          ▼
         JIT       GC       Exceptions
          │         │          │
          └─────────┼──────────┘
                    ▼
             NATIVE EXECUTION
                    │
                    ▼
             OPERATING SYSTEM
```

## 4.2 What is the CLR?

CLR stands for **Common Language Runtime**. ⚙️

It is the managed execution environment for .NET applications. 🧠

Its responsibilities include:

- Executing managed code. 🚀
- Memory management. ♻️
- Garbage collection. 🧹
- Exception handling. 🧯
- Type safety services. 🔐
- Runtime support for threading. 🧵
- Interoperation with native components. 🔗

The CLR is a major reason why .NET applications can benefit from managed execution. 🧩

## 4.3 What is Intermediate Language?

C# source code is normally compiled into an intermediate representation called **CIL**, also commonly called IL. 🧠

Example:

```csharp
int a = 10;
int b = 20;

int result = a + b;
```

The C# compiler translates the source into IL instructions stored in a .NET assembly. ⚙️

The runtime then uses a JIT compiler or other execution mechanisms to execute the code. 🚀

### Important distinction

| Language | Intermediate execution model |
|---|---|
| C# | CIL / IL and CLR |
| Java | JVM bytecode and JVM |
| Python with CPython | Python bytecode and CPython virtual machine |
| C++ | Usually compiled ahead of time to native code |

The exact execution model depends on the implementation, runtime, build settings, and deployment configuration. ⚠️

## 4.4 What is the JIT compiler?

JIT means **Just-In-Time compilation**. ⚡

Instead of compiling every method into machine code before the program starts, the runtime can compile methods as they are needed. 🧠

Conceptually:

```text
          IL METHOD
              │
              ▼
         JIT COMPILER
              │
              ▼
       NATIVE MACHINE CODE
              │
              ▼
           EXECUTION
```

The JIT compiler can also use runtime information to optimise frequently executed code. 📈

## 4.5 What is AOT compilation?

AOT means **Ahead-of-Time compilation**. ⚙️

It allows code to be compiled into native code before execution in supported deployment scenarios. 🚀

| JIT | AOT |
|---|---|
| Compilation happens during execution | Compilation happens before execution |
| Can use runtime profiling information | Can reduce runtime compilation needs |
| Common in traditional managed execution | Used in selected deployment models |
| Requires runtime compilation support | Can support more self-contained deployment models |

AOT is not automatically faster in every situation. ⚠️

The appropriate approach depends on startup requirements, platform constraints, performance, deployment, and runtime features. 🧠

---

# 🧰 5. Setting Up the C# Development Environment

We will use the modern .NET SDK. 🚀

### Step 1 — Install .NET SDK

Download the SDK from the official source:

https://dotnet.microsoft.com/download

The SDK includes the tools required to create, build, and run .NET projects. 🧰

### Step 2 — Verify installation

Open PowerShell or your terminal:

```powershell
dotnet --version
```

Inspect installed SDKs:

```powershell
dotnet --list-sdks
```

Inspect installed runtimes:

```powershell
dotnet --list-runtimes
```

### Step 3 — Create a console project

```powershell
dotnet new console -n CSharpLearning
```

Move into the project:

```powershell
cd CSharpLearning
```

Run:

```powershell
dotnet run
```

Build:

```powershell
dotnet build
```

### Step 4 — Understand the project structure

```text
CSharpLearning/
│
├── CSharpLearning.csproj
├── Program.cs
│
├── bin/
└── obj/
```

| File or folder | Purpose |
|---|---|
| `.csproj` | Project configuration |
| `Program.cs` | Application source code |
| `bin/` | Build outputs |
| `obj/` | Intermediate build files |

Do not normally commit generated `bin/` and `obj/` directories into Git. ⚠️

### Step 5 — Recommended IDEs

| Tool | Use |
|---|---|
| Visual Studio | Full-featured .NET IDE |
| Visual Studio Code | Lightweight editor with C# tooling |
| JetBrains Rider | Cross-platform .NET IDE |
| .NET CLI | Command-line development |

---

# 🧠 6. C# Type System

C# is statically typed. 🧠

This means that the compiler checks type correctness during compilation, although runtime checks and exceptions are still possible. ⚙️

Consider:

```csharp
int age = 20;

string name = "Aman";
```

The compiler knows the declared types. 🔍

This helps detect many incompatible operations before execution. 🛡️

## 6.1 Value types and reference types

C# distinguishes between value types and reference types. 🧩

This distinction is fundamental to understanding the C# object model. 🔥

### Value types

Common examples:

- `int`
- `float`
- `double`
- `bool`
- `char`
- `decimal`
- `struct`
- `enum`

### Reference types

Common examples:

- `class`
- `string`
- `object`
- `interface`
- `delegate`
- Arrays

### Visualisation

```text
              C# TYPE SYSTEM
                    │
           ┌────────┴────────┐
           ▼                 ▼
       VALUE TYPES      REFERENCE TYPES
           │                 │
           ▼                 ▼
      Value copied      Reference copied
      on assignment     on assignment
           │                 │
           ▼                 ▼
      Independent       Shared object may
      value state       be observed
```

This is a conceptual model; the actual physical storage location depends on context and runtime implementation. ⚠️

## 6.2 Value-type example

```csharp
int a = 10;
int b = a;

b = 50;

Console.WriteLine(a);
Console.WriteLine(b);
```

Output:

```text
10
50
```

The assignment copies the value. 🧠

## 6.3 Reference-type example

```csharp
class Student
{
    public string Name = "";
}

Student student1 = new Student();

student1.Name = "Aman";

Student student2 = student1;

student2.Name = "Rahul";

Console.WriteLine(student1.Name);
Console.WriteLine(student2.Name);
```

Output:

```text
Rahul
Rahul
```

Why? 🤔

Because both variables refer to the same object. 🔗

### Visualisation

```text
student1 ──────┐
               │
               ▼
        ┌──────────────┐
        │ Student      │
        │ Name: Rahul  │
        └──────────────┘
               ▲
               │
student2 ──────┘
```

## 6.4 Important correction: Value type does not mean stack

A common misconception is:

> Every value type is stored on the stack and every reference type is stored on the heap.

This is not a reliable rule. ⚠️

A value type can be stored:

- As a local variable. 📦
- Inside a reference-type object. 🧩
- Inside an array. 📋
- In a register or another runtime-managed location. ⚙️

A reference-type object is generally allocated on the managed heap, but JIT optimisations and runtime implementation details can change its physical representation. 🧠

Remember:

**Value type and reference type describe type semantics, not a guaranteed memory location.**

## 6.5 Boxing and unboxing

Boxing converts a value type into an object or compatible interface reference. 📦

Example:

```csharp
int number = 100;

object boxed = number;
```

Unboxing extracts a value of the appropriate value type from a boxed object. 🔍

```csharp
int result = (int)boxed;

Console.WriteLine(result);
```

Visualisation:

```text
        int value: 100
              │
              ▼
           BOXING
              │
              ▼
       Object reference
              │
              ▼
          UNBOXING
              │
              ▼
        int value: 100
```

Boxing can introduce allocations and copying, so unnecessary boxing may affect performance. ⚠️

---

# 🏗️ 7. Classes and Objects in C#

A class is a definition describing the data and behaviour associated with its instances. 🏗️

An object is an instance of a class. 🧩

Example:

```csharp
class Student
{
    public string Name;
    public int RollNumber;

    public void Introduce()
    {
        Console.WriteLine($"I am {Name}");
    }
}
```

Create an object:

```csharp
Student student = new Student();

student.Name = "Aman";
student.RollNumber = 101;

student.Introduce();
```

### Visualisation

```text
               STUDENT CLASS
           ┌───────────────────┐
           │ Name              │
           │ RollNumber        │
           │                   │
           │ Introduce()       │
           └─────────┬─────────┘
                     │
          ┌──────────┼──────────┐
          ▼          ▼          ▼
       Object 1   Object 2   Object 3
        Aman       Rahul      Priya
         101        102        103
```

Each instance maintains its own instance state. 🔗

## 7.1 Creating objects with `new`

```csharp
Student student = new Student();
```

Here:

- `Student` is the type. 🏗️
- `student` is a variable. 📝
- `new` creates an instance using the relevant construction process. ⚙️
- `Student()` invokes a constructor. 🔧

For a reference type, the variable normally holds a managed reference to the object. 🔗

---

# 🔐 8. Encapsulation and Access Modifiers

Encapsulation means keeping related state and behaviour together while controlling how internal state is accessed or modified. 🔐

Imagine a bank account. 🏦

We should not allow arbitrary invalid balance changes. ⚠️

A weak implementation:

```csharp
class BankAccount
{
    public decimal Balance;
}
```

Anyone with access to the object can change its balance directly. ❌

A better design controls the operation. 🧠

```csharp
class BankAccount
{
    private decimal balance;

    public void Deposit(decimal amount)
    {
        if (amount <= 0)
        {
            throw new ArgumentException(
                "Deposit must be positive"
            );
        }

        balance += amount;
    }

    public decimal GetBalance()
    {
        return balance;
    }
}
```

The field is private, and the public method validates changes. 🔒

## 8.1 C# access modifiers

| Modifier | Accessibility |
|---|---|
| `public` | Accessible wherever the containing type is accessible |
| `private` | Accessible within the containing type |
| `protected` | Accessible within the containing type and derived types |
| `internal` | Accessible within the same assembly |
| `protected internal` | Same assembly OR derived type access |
| `private protected` | Same assembly AND derived-type access |
| `file` | Restricts a top-level type to its source file |

The exact accessibility of a member is also limited by the accessibility of its containing type. ⚠️

### Visualisation

```text
              ACCESS CONTROL
                    │
          ┌─────────┼─────────┐
          ▼         ▼         ▼
        public   protected  private
          │         │         │
          ▼         ▼         ▼
       Broad     Derived   Containing
       access     access      type
```

`internal` and the combined modifiers provide additional assembly-level control. 🧩

## 8.2 Properties

C# properties provide controlled access to data through a natural attribute-like syntax. 🔐

Example:

```csharp
class Student
{
    private int age;

    public int Age
    {
        get
        {
            return age;
        }

        set
        {
            if (value < 0)
            {
                throw new ArgumentException(
                    "Age cannot be negative"
                );
            }

            age = value;
        }
    }
}
```

Usage:

```csharp
Student student = new Student();

student.Age = 20;

Console.WriteLine(student.Age);
```

### Understanding `value`

Inside a property setter, `value` represents the incoming assigned value. 🧠

For:

```csharp
student.Age = 20;
```

The setter receives `20` through the implicit `value` parameter. 🔍

## 8.3 Auto-implemented properties

C# also supports shorter property declarations. ⚡

```csharp
class Student
{
    public string Name { get; set; } = "";

    public int Age { get; private set; }
}
```

The compiler provides the backing storage for an auto-implemented property. 🧩

## 8.4 Init-only properties

An `init` accessor allows assignment during object initialisation rather than ordinary later reassignment. 🔒

```csharp
class Student
{
    public string Name { get; init; } = "";
}
```

Usage:

```csharp
Student student = new Student
{
    Name = "Aman"
};
```

Ordinary reassignment after initialisation is not permitted. ⚠️

## 8.5 Required members

Modern C# supports `required` members. 🧩

```csharp
class Student
{
    public required string Name { get; init; }
}
```

The compiler requires callers to initialise required members when creating the object, subject to the language's required-member rules. 🧠

This helps prevent accidentally incomplete object initialisation. 🔐

---

# 🏗️ 9. Constructors and Object Initialisation

A constructor initialises a new object. 🏗️

Example:

```csharp
class Student
{
    public string Name;
    public int Age;

    public Student(string name, int age)
    {
        Name = name;
        Age = age;
    }
}
```

Usage:

```csharp
Student student = new Student("Aman", 20);
```

## 9.1 Constructor types

| Constructor form | Purpose |
|---|---|
| Parameterless | Creates an instance without caller-supplied arguments |
| Parameterised | Accepts initial values |
| Overloaded | Provides multiple constructor signatures |
| Static constructor | Initialises static state |
| Private constructor | Restricts ordinary external construction |

## 9.2 Constructor overloading

```csharp
class Student
{
    public string Name;
    public int Age;

    public Student()
    {
        Name = "Unknown";
        Age = 0;
    }

    public Student(string name)
    {
        Name = name;
        Age = 0;
    }

    public Student(string name, int age)
    {
        Name = name;
        Age = age;
    }
}
```

C# selects an applicable constructor based on the supplied arguments and overload-resolution rules. 🧠

## 9.3 Constructor chaining

Use `this()` to call another constructor in the same class. 🔗

```csharp
class Student
{
    public string Name;
    public int Age;

    public Student()
        : this("Unknown", 0)
    {
    }

    public Student(string name, int age)
    {
        Name = name;
        Age = age;
    }
}
```

Use `base()` to invoke a base-class constructor. 🧬

```csharp
class User
{
    public string Name;

    public User(string name)
    {
        Name = name;
    }
}

class Student : User
{
    public int RollNumber;

    public Student(string name, int rollNumber)
        : base(name)
    {
        RollNumber = rollNumber;
    }
}
```

## 9.4 Object initialisers

```csharp
Student student = new Student
{
    Name = "Aman",
    Age = 20
};
```

Object initialisers make object setup more readable. 🧩

They do not replace constructors when construction requires mandatory validation or complex initialisation. ⚠️

---

# 🧬 10. Inheritance in C#

Inheritance allows a class to specialise or extend another class. 🧬

C# supports single class inheritance. ⚠️

A class can inherit from one direct base class, but it can implement multiple interfaces. 🤝

Example:

```csharp
class User
{
    public string Name { get; set; } = "";

    public void Introduce()
    {
        Console.WriteLine($"Hello, I am {Name}");
    }
}

class Student : User
{
    public int RollNumber { get; set; }
}
```

Usage:

```csharp
Student student = new Student
{
    Name = "Aman",
    RollNumber = 101
};

student.Introduce();
```

## 10.1 Inheritance hierarchy

```text
             User
              │
       ┌──────┴──────┐
       ▼             ▼
    Student        Faculty
       │             │
       ▼             ▼
  RollNumber      Department
```

## 10.2 Why single class inheritance?

It provides a clear class hierarchy and avoids some of the ambiguity associated with multiple class inheritance. 🧠

For combining multiple capabilities, C# uses interfaces and composition. 🤝

## 10.3 `virtual`, `override`, and `sealed`

C# uses these keywords to control method overriding. ⚙️

Base class:

```csharp
class User
{
    public virtual void Introduce()
    {
        Console.WriteLine("I am a user.");
    }
}
```

Derived class:

```csharp
class Student : User
{
    public override void Introduce()
    {
        Console.WriteLine("I am a student.");
    }
}
```

Usage:

```csharp
User user = new Student();

user.Introduce();
```

Output:

```text
I am a student.
```

The runtime selects the overridden implementation according to the actual object type. 🧠

A method can also be sealed against further overriding:

```csharp
class Student : User
{
    public sealed override void Introduce()
    {
        Console.WriteLine("Student introduction");
    }
}
```

`sealed` can also be applied to a class to prevent inheritance from it. 🔒

## 10.4 Method hiding with `new`

Consider:

```csharp
class User
{
    public void Show()
    {
        Console.WriteLine("User");
    }
}

class Student : User
{
    public new void Show()
    {
        Console.WriteLine("Student");
    }
}
```

The `new` modifier hides an inherited member rather than overriding a virtual method. ⚠️

This means the selected method depends on the compile-time type of the reference in ordinary non-virtual member lookup. 🔍

Compare:

```csharp
User user = new Student();

user.Show();
```

Output:

```text
User
```

This is different from runtime polymorphism through `virtual` and `override`. 🧠

---

# 🎭 11. Polymorphism in C#

Polymorphism means one interface or base abstraction can represent multiple concrete behaviours. 🎭

Imagine one university application supporting different notification providers. 🔔

Each provider sends notifications differently, but the application can interact with them through a shared contract. 🤝

## 11.1 Runtime polymorphism

```csharp
class Notification
{
    public virtual void Send()
    {
        Console.WriteLine("Sending notification");
    }
}

class EmailNotification : Notification
{
    public override void Send()
    {
        Console.WriteLine("Sending email");
    }
}

class SmsNotification : Notification
{
    public override void Send()
    {
        Console.WriteLine("Sending SMS");
    }
}
```

Usage:

```csharp
Notification notification = new EmailNotification();
notification.Send();

notification = new SmsNotification();
notification.Send();
```

Output:

```text
Sending email
Sending SMS
```

## 11.2 Compile-time polymorphism

C# also supports method overloading. ⚙️

```csharp
class Calculator
{
    public int Add(int a, int b)
    {
        return a + b;
    }

    public double Add(double a, double b)
    {
        return a + b;
    }
}
```

The compiler selects the applicable overload using compile-time overload resolution. 🧠

## 11.3 Comparison

| Compile-time | Runtime |
|---|---|
| Overload resolution | Virtual dispatch |
| Selected during compilation | Implementation selected at runtime |
| Based on available signatures and argument types | Based on actual runtime object and virtual dispatch |
| Example: overloaded `Add()` | Example: overridden `Send()` |

---

# 🤝 12. Interfaces in C#

Interfaces define contracts that implementing types must satisfy. 🤝

Think of an interface as a capability agreement. 🧠

For example, different notification providers can all support a `Send()` operation. 🔔

## 12.1 Declaring an interface

```csharp
interface INotification
{
    void Send(string message);
}
```

C# naming conventions commonly prefix interfaces with `I`. 🧩

## 12.2 Implementing an interface

```csharp
class EmailNotification : INotification
{
    public void Send(string message)
    {
        Console.WriteLine($"Email: {message}");
    }
}
```

Another implementation:

```csharp
class SmsNotification : INotification
{
    public void Send(string message)
    {
        Console.WriteLine($"SMS: {message}");
    }
}
```

## 12.3 Using interface polymorphism

```csharp
class NotificationService
{
    public void Notify(
        INotification notification,
        string message)
    {
        notification.Send(message);
    }
}
```

Usage:

```csharp
NotificationService service = new NotificationService();

service.Notify(
    new EmailNotification(),
    "Welcome!"
);

service.Notify(
    new SmsNotification(),
    "Your OTP is 123456"
);
```

The service depends on the interface rather than a specific provider. 🚀

### Visualisation

```text
          INotification
                │
       ┌────────┼────────┐
       ▼        ▼        ▼
     Email     SMS      Push
       │        │        │
       ▼        ▼        ▼
    Provider Provider Provider
       A        B        C
                │
                ▼
       NotificationService
```

## 12.4 Multiple interface implementation

C# does not allow a class to inherit multiple classes, but it allows implementation of multiple interfaces. 🤝

```csharp
interface IPrintable
{
    void Print();
}

interface ISavable
{
    void Save();
}

class Report : IPrintable, ISavable
{
    public void Print()
    {
        Console.WriteLine("Printing report");
    }

    public void Save()
    {
        Console.WriteLine("Saving report");
    }
}
```

## 12.5 Default interface implementations

Modern C# interfaces can provide default implementations for certain members. ⚙️

```csharp
interface ILogger
{
    void Log(string message);

    void LogInfo(string message)
    {
        Log($"INFO: {message}");
    }
}
```

An implementing class must still provide the required abstract member. 🧠

Default interface methods can help evolve contracts, but they should be designed carefully to avoid confusing API behaviour. ⚠️

## 12.6 Explicit interface implementation

A class can explicitly implement an interface member. 🔐

```csharp
interface IPrinter
{
    void Print();
}

class Document : IPrinter
{
    void IPrinter.Print()
    {
        Console.WriteLine("Printing document");
    }
}
```

The member is accessed through an interface reference:

```csharp
IPrinter printer = new Document();

printer.Print();
```

This is useful when implementing multiple interfaces that have conflicting member names or when an implementation should not appear as an ordinary public class member. 🧩

---

# 📐 13. Abstract Classes vs Interfaces

Both abstract classes and interfaces support abstraction, but they serve different design purposes. 🧠

| Feature | Abstract Class | Interface |
|---|---|---|
| Inheritance | One direct base class | Multiple interfaces |
| Instance fields | Supported | No ordinary instance fields |
| Constructors | Supported | No instance constructors |
| Abstract members | Supported | Supported |
| Concrete members | Supported | Supported through permitted default implementations |
| Shared state | Supported | Not ordinary per-instance state |
| Main purpose | Shared foundation | Capability contract |

### When to use an abstract class

Use an abstract class when related subclasses need shared state, construction logic, or common implementation. 🏗️

### When to use an interface

Use an interface when different types should support a common capability without sharing a class hierarchy. 🤝

### Example

```csharp
abstract class Employee
{
    public string Name { get; set; } = "";

    public abstract decimal CalculateSalary();
}

interface IReportable
{
    void GenerateReport();
}
```

A class can use both:

```csharp
class Manager : Employee, IReportable
{
    public override decimal CalculateSalary()
    {
        return 80000;
    }

    public void GenerateReport()
    {
        Console.WriteLine("Manager report generated");
    }
}
```

---

# 🏗️ 14. Structs, Records, and Classes

C# offers different ways to model data. 🧩

Choosing the right type is an important engineering decision. 🧠

## 14.1 Class

A class is a reference type. 🏗️

```csharp
class Student
{
    public string Name { get; set; } = "";
}
```

Classes are suitable for objects with identity, mutable state, inheritance, or complex behaviour. 🔗

## 14.2 Struct

A struct is a value type. 📦

```csharp
struct Point
{
    public int X { get; set; }
    public int Y { get; set; }
}
```

Structs are useful for values that represent a single logical value or small data structures with appropriate value semantics. 📐

A struct is not automatically faster than a class. ⚠️

Large structs can be expensive to copy, and boxing may introduce allocations. 🧠

## 14.3 Record class

A record class is a reference type designed to support value-based equality and data-oriented modelling. 🧩

```csharp
public record Student(
    string Name,
    int Age
);
```

Two record instances with equivalent values can compare equal. ⚖️

## 14.4 Record struct

A record struct is a value type with record-style generated functionality. 📦

```csharp
public record struct Coordinate(
    double X,
    double Y
);
```

## 14.5 Comparison

| Feature | Class | Struct | Record Class | Record Struct |
|---|---|---|---|---|
| Type category | Reference | Value | Reference | Value |
| Value-based equality generated by default | No | Field-based value equality | Yes | Yes |
| Inheritance | Class inheritance | No class inheritance | Record inheritance rules | No class inheritance |
| Common use | Domain entities | Small values | Data-oriented reference models | Data-oriented value models |

### Important record detail

Records provide convenient generated equality and copying-related features, but they are not automatically deeply immutable. ⚠️

For example, a record containing a mutable list can still reference mutable data. 🧠

---

# ⚙️ 15. Static Members and Constants

Static members belong to the type rather than an individual instance. 🏛️

Example:

```csharp
class University
{
    public static string Name = "Example University";

    public static void Display()
    {
        Console.WriteLine(Name);
    }
}
```

Usage:

```csharp
University.Display();
```

## 15.1 Static constructor

A static constructor initialises static state. ⚙️

```csharp
class Configuration
{
    public static string EnvironmentName;

    static Configuration()
    {
        EnvironmentName = "Production";
    }
}
```

A static constructor:

- Has no access modifier. 🔐
- Has no parameters. 📝
- Is executed automatically by the runtime before the type is first used under its initialisation rules. ⚙️
- Cannot be called directly. 🚫

## 15.2 `const` and `readonly`

```csharp
class Settings
{
    public const int MaximumUsers = 100;

    public readonly string ApplicationName;

    public Settings(string name)
    {
        ApplicationName = name;
    }
}
```

| `const` | `readonly` |
|---|---|
| Compile-time constant | Assigned during declaration or constructor |
| Implicitly static | Can be instance or static |
| Must be a supported constant expression | Can use runtime values |
| Embedded in consuming code in common cross-assembly scenarios | Field value remains associated with the type or instance |

For public constants in libraries, changing a constant can require consumers to recompile because constant values can be embedded in compiled code. ⚠️

---

# 🧩 16. Generics in C#

Generics allow types and methods to work with multiple data types while preserving compile-time type information. 🧠

Without generics, developers might rely on `object` and casting. ⚠️

Example without generics:

```csharp
object value = 100;

int number = (int)value;
```

This requires casting. 🔍

## 16.1 Generic class

```csharp
class Storage<T>
{
    private T item;

    public Storage(T value)
    {
        item = value;
    }

    public T GetItem()
    {
        return item;
    }
}
```

Usage:

```csharp
Storage<int> numberStorage = new Storage<int>(100);

Storage<string> textStorage = new Storage<string>("Hello");

Console.WriteLine(numberStorage.GetItem());
Console.WriteLine(textStorage.GetItem());
```

`T` is a type parameter. 🧩

## 16.2 Generic methods

```csharp
class Utility
{
    public static void Display<T>(T value)
    {
        Console.WriteLine(value);
    }
}
```

Usage:

```csharp
Utility.Display<int>(100);
Utility.Display<string>("Python");
```

The compiler can often infer the type argument:

```csharp
Utility.Display(100);
```

## 16.3 Generic constraints

Constraints restrict which types can be used as type arguments. 🔐

```csharp
class Repository<T> where T : class
{
}
```

Other useful constraints include:

| Constraint | Meaning |
|---|---|
| `where T : class` | Reference type |
| `where T : struct` | Non-nullable value type |
| `where T : notnull` | Non-nullable type argument |
| `where T : new()` | Public parameterless constructor |
| `where T : SomeBase` | Derives from a base type |
| `where T : ISomeInterface` | Implements an interface |

## 16.4 Generic collections

```csharp
List<string> students = new List<string>();

students.Add("Aman");
students.Add("Rahul");
```

Generics help reduce accidental type mismatches and often avoid boxing when using value types in generic collections. ⚡

### C# vs Java vs C++

| Feature | C# | Java | C++ |
|---|---|---|---|
| Generic mechanism | .NET generics | Generic types with erasure-based implementation | Templates |
| Value-type generic arguments | Supported | Primitive type arguments not supported | Supported |
| Runtime generic information | Generally preserved in .NET metadata/runtime | Type erasure for ordinary generics | Template instantiations |
| Specialisation | Different mechanisms and constraints | No C++-style template specialisation | Template specialisation |

---

# 📦 17. Collections in C#

Collections allow applications to manage groups of objects and values. 📚

The .NET ecosystem provides many collection types. 🧰

| Collection | Purpose |
|---|---|
| `List<T>` | Dynamic array |
| `Dictionary<TKey,TValue>` | Key-value lookup |
| `HashSet<T>` | Unique elements |
| `Queue<T>` | FIFO processing |
| `Stack<T>` | LIFO processing |
| `LinkedList<T>` | Doubly linked list |
| `SortedDictionary<TKey,TValue>` | Sorted key-value collection |
| `ConcurrentDictionary<TKey,TValue>` | Concurrent key-value operations |

## 17.1 List

```csharp
List<string> students = new List<string>
{
    "Aman",
    "Rahul",
    "Priya"
};

students.Add("Riya");

foreach (string student in students)
{
    Console.WriteLine(student);
}
```

## 17.2 Dictionary

```csharp
Dictionary<int, string> students = new Dictionary<int, string>();

students.Add(101, "Aman");
students.Add(102, "Rahul");

Console.WriteLine(students[101]);
```

A dictionary stores key-value pairs and normally uses hashing for efficient lookup. 🔍

## 17.3 HashSet

```csharp
HashSet<int> numbers = new HashSet<int>();

numbers.Add(10);
numbers.Add(20);
numbers.Add(10);

Console.WriteLine(numbers.Count);
```

Output:

```text
2
```

Duplicate values are not added as separate elements. 🧩

## 17.4 Choosing the correct collection

| Requirement | Suitable structure |
|---|---|
| Ordered indexed access | `List<T>` |
| Key-based lookup | `Dictionary<TKey,TValue>` |
| Unique membership | `HashSet<T>` |
| First-in-first-out | `Queue<T>` |
| Last-in-first-out | `Stack<T>` |
| Sorted keys | `SortedDictionary<TKey,TValue>` |

The best choice depends on required operations, ordering, concurrency, and memory behaviour. 🧠

---

# 🔎 18. LINQ — Language Integrated Query

LINQ is one of the most powerful features of the .NET ecosystem. 🔥

LINQ stands for **Language Integrated Query**. 🔎

It allows developers to query and transform data through a consistent programming model. 🧠

Consider a list of marks:

```csharp
List<int> marks = new List<int>
{
    45, 78, 90, 32, 88, 95
};
```

Suppose we want marks greater than 75. 🤔

Without LINQ, we might write a loop. 🔄

With LINQ:

```csharp
var result = marks
    .Where(mark => mark > 75)
    .ToList();

foreach (var mark in result)
{
    Console.WriteLine(mark);
}
```

Output:

```text
78
90
88
95
```

## 18.1 Important LINQ operations

| Operation | Purpose |
|---|---|
| `Where()` | Filter |
| `Select()` | Transform |
| `OrderBy()` | Sort ascending |
| `OrderByDescending()` | Sort descending |
| `GroupBy()` | Group |
| `First()` | Get first matching element |
| `FirstOrDefault()` | Get first or default |
| `Any()` | Check whether any element matches |
| `All()` | Check whether all elements match |
| `Count()` | Count elements |
| `Sum()` | Calculate sum |
| `Average()` | Calculate average |
| `Distinct()` | Remove duplicate values |

## 18.2 Method syntax

```csharp
var toppers = marks
    .Where(x => x >= 80)
    .OrderByDescending(x => x)
    .ToList();
```

## 18.3 Query syntax

```csharp
var toppers =
    from mark in marks
    where mark >= 80
    orderby mark descending
    select mark;
```

Both forms express LINQ queries. 🧩

## 18.4 Deferred execution

Some LINQ operations use deferred execution. ⏳

Consider:

```csharp
var query = marks.Where(x => x > 75);
```

The query is generally not fully evaluated immediately. 🔍

It is evaluated when enumerated, unless an operation forces materialisation or execution. ⚙️

Examples of common execution-forcing operations include:

- `ToList()`. 📋
- `ToArray()`. 📦
- `Count()`. 🔢
- `First()`. 🎯

### Important engineering note

LINQ to Objects and LINQ providers such as Entity Framework Core do not always execute operations in the same way. ⚠️

A database-backed query may be translated into SQL rather than executed entirely in application memory. 🗄️

---

# 📣 19. Delegates in C#

A delegate is a type-safe reference to a method or compatible callable target. 📣

Imagine a notification system that needs to execute a method when a particular operation occurs. 🔔

Delegates allow methods to be passed around as values. 🧠

## 19.1 Declaring a delegate

```csharp
delegate void MessageHandler(string message);
```

This declares a delegate type that represents compatible methods. ⚙️

Example:

```csharp
class Program
{
    static void DisplayMessage(string message)
    {
        Console.WriteLine(message);
    }

    static void Main()
    {
        MessageHandler handler = DisplayMessage;

        handler("Hello from C#!");
    }
}
```

## 19.2 Multicast delegates

A delegate can reference multiple compatible methods. 🔗

```csharp
delegate void Notify();

class Program
{
    static void Email()
    {
        Console.WriteLine("Email sent");
    }

    static void Sms()
    {
        Console.WriteLine("SMS sent");
    }

    static void Main()
    {
        Notify notify = Email;

        notify += Sms;

        notify();
    }
}
```

Output:

```text
Email sent
SMS sent
```

## 19.3 Built-in delegate types

.NET provides useful generic delegate types. 🧰

| Delegate | Purpose |
|---|---|
| `Action` | Represents a method returning `void` |
| `Func` | Represents a method returning a value |
| `Predicate<T>` | Represents a Boolean-returning condition |

Example:

```csharp
Action<string> greet =
    message => Console.WriteLine(message);

Func<int, int, int> add =
    (a, b) => a + b;

Predicate<int> isEven =
    number => number % 2 == 0;
```

Usage:

```csharp
greet("Hello!");

Console.WriteLine(add(10, 20));

Console.WriteLine(isEven(10));
```

### Delegates vs interfaces

| Delegate | Interface |
|---|---|
| Represents callable behaviour | Defines a broader contract |
| Often useful for callbacks | Useful for component abstractions |
| Can refer to methods | Can define multiple members |
| Common in events and functional APIs | Common in service and architecture design |

---

# 🔔 20. Events in C#

Events provide a publish-subscribe mechanism for communicating that something has happened. 📣

Imagine a university application where a student enrols in a course. 🎓

Different components may need to respond:

- Notification service sends a message. 🔔
- Audit service records the event. 📝
- Analytics service updates statistics. 📊

The enrolment component should not need to know the internal implementation of every subscriber. 🧠

## 20.1 Basic event

```csharp
using System;

class Student
{
    public event Action<string>? Enrolled;

    public void Enrol(string course)
    {
        Console.WriteLine($"Enrolled in {course}");

        Enrolled?.Invoke(course);
    }
}
```

Subscriber:

```csharp
class NotificationService
{
    public void SendNotification(string course)
    {
        Console.WriteLine(
            $"Notification: Enrolled in {course}"
        );
    }
}
```

Usage:

```csharp
Student student = new Student();

NotificationService service = new NotificationService();

student.Enrolled += service.SendNotification;

student.Enrol("Data Structures");
```

Output:

```text
Enrolled in Data Structures
Notification: Enrolled in Data Structures
```

## 20.2 Event lifecycle

```text
          EVENT PUBLISHER
                 │
                 ▼
          Event Occurs
                 │
                 ▼
          Event Invocation
                 │
        ┌────────┼────────┐
        ▼        ▼        ▼
     Handler A Handler B Handler C
        │        │        │
        ▼        ▼        ▼
     Action   Action   Action
```

## 20.3 EventHandler pattern

For richer event data, .NET commonly uses `EventHandler<TEventArgs>`. 🧩

```csharp
using System;

public class CourseEventArgs : EventArgs
{
    public string CourseName { get; }

    public CourseEventArgs(string courseName)
    {
        CourseName = courseName;
    }
}

public class Student
{
    public event EventHandler<CourseEventArgs>? Enrolled;

    public void Enrol(string course)
    {
        Enrolled?.Invoke(
            this,
            new CourseEventArgs(course)
        );
    }
}
```

### Important event engineering considerations

- Unsubscribe from long-lived publishers when necessary. 🔌
- Avoid accidentally retaining objects through event subscriptions. ⚠️
- Keep event handlers reasonably short. ⚡
- Understand synchronous event invocation. 🧠
- Use appropriate asynchronous messaging for distributed systems. 🌐

---

# 🔐 21. Nullable Reference Types

C# applications must handle the possibility that a value may be absent. ⚠️

A common error is dereferencing `null`. 🧯

Example:

```csharp
string? name = null;
```

The `?` indicates that the reference is allowed to be null under nullable reference type annotations. 🧠

Compare:

```csharp
string name = "Aman";

string? nickname = null;
```

## 21.1 Null checking

```csharp
if (nickname is not null)
{
    Console.WriteLine(nickname.Length);
}
```

## 21.2 Null-conditional operator

```csharp
int? length = nickname?.Length;
```

If `nickname` is null, the expression evaluates to null rather than dereferencing it. 🔍

## 21.3 Null-coalescing operator

```csharp
string displayName = nickname ?? "Guest";
```

If `nickname` is null, the fallback value is used. 🧩

## 21.4 Null-coalescing assignment

```csharp
nickname ??= "Guest";
```

The assignment occurs only if the left-hand value is null. ⚙️

### Important distinction

Nullable reference types primarily provide compiler analysis and annotations. ⚠️

They do not automatically create a completely separate runtime reference type or eliminate every possible null value. 🧠

---

# 🧯 22. Exception Handling in C#

Exceptions represent exceptional conditions that prevent normal execution from continuing as intended. 🧯

C# uses:

- `try`
- `catch`
- `finally`
- `throw`

Example:

```csharp
try
{
    int number = int.Parse("ABC");
}
catch (FormatException exception)
{
    Console.WriteLine(exception.Message);
}
finally
{
    Console.WriteLine("Operation completed");
}
```

## 22.1 Custom exceptions

```csharp
class InsufficientBalanceException : Exception
{
    public InsufficientBalanceException(string message)
        : base(message)
    {
    }
}
```

Usage:

```csharp
class BankAccount
{
    private decimal balance = 1000;

    public void Withdraw(decimal amount)
    {
        if (amount > balance)
        {
            throw new InsufficientBalanceException(
                "Insufficient balance"
            );
        }

        balance -= amount;
    }
}
```

## 22.2 Exception handling rules

- Catch exceptions you can handle meaningfully. 🎯
- Avoid empty `catch` blocks. 🚫
- Do not use exceptions as a substitute for ordinary branching. ⚠️
- Preserve diagnostic information. 📝
- Avoid leaking confidential details in user-facing messages. 🔐
- Use `finally` or resource-management mechanisms when cleanup is necessary. ♻️

---

# ♻️ 23. Memory Management and Garbage Collection

C# uses managed memory for ordinary managed objects. ♻️

The .NET garbage collector reclaims memory occupied by managed objects that are no longer reachable. 🧹

### Conceptual visualisation

```text
            APPLICATION
                 │
                 ▼
            MANAGED HEAP
                 │
       ┌─────────┼─────────┐
       ▼         ▼         ▼
    Object A  Object B  Object C
       ▲         ▲
       │         │
   Reference  Reference

       Object C becomes unreachable
                 │
                 ▼
           GARBAGE COLLECTOR
                 │
                 ▼
       Reclaims eligible memory
```

## 23.1 Generations

The .NET garbage collector commonly organises managed objects into generations. 🧠

| Generation | Meaning |
|---|---|
| Generation 0 | Newer, short-lived objects |
| Generation 1 | Intermediate generation |
| Generation 2 | Longer-lived objects |
| Large Object Heap | Large managed allocations are handled separately |

The generational strategy is based on the observation that many objects become unreachable shortly after creation. 📉

## 23.2 Garbage collection process

Conceptually, the GC:

1. Identifies roots. 🔍
2. Determines which managed objects are reachable. 🔗
3. Identifies eligible unreachable objects. 🧹
4. Reclaims their managed memory. ♻️
5. May compact memory depending on collection mode and heap segment. ⚙️

## 23.3 GC roots

GC roots are references the runtime treats as starting points for reachability analysis. 🧠

Examples can include:

- Active stack references. 📦
- Static references. 🏛️
- CPU registers and runtime-managed references. ⚙️
- GC handles. 🔗

If an object is reachable from a GC root, it is generally considered alive. 🧩

## 23.4 Memory leaks in C#

Garbage collection does not prevent every memory leak. ⚠️

Consider:

```csharp
static List<byte[]> cache = new List<byte[]>();

void AddData()
{
    cache.Add(new byte[1024 * 1024]);
}
```

If the collection grows without limit, its objects remain reachable. 📈

The GC cannot reclaim those objects while the application retains references to them. 🔗

Common causes include:

- Unbounded caches. 🗃️
- Static references retaining large object graphs. 🏛️
- Event subscriptions that are never removed. 🔔
- Long-lived collections. 📦
- Unreleased native resources. ⚠️

## 23.5 Memory management compared

| Language | Common memory model |
|---|---|
| C++ | Manual/RAII-based resource and lifetime management |
| Java | Managed heap and garbage collection |
| Python | Reference counting in CPython plus cyclic GC |
| C# | CLR managed heap and garbage collection |
| Rust | Ownership and borrowing, with explicit shared ownership types |

---

# 🔒 24. IDisposable and Resource Management

Garbage collection manages memory, but external resources often need deterministic cleanup. ⚠️

Examples:

- File handles. 📄
- Database connections. 🗄️
- Network sockets. 🌐
- Native operating-system handles. 🔌
- Other unmanaged resources. ⚙️

C# provides `IDisposable`. 🔐

## 24.1 The IDisposable interface

```csharp
public interface IDisposable
{
    void Dispose();
}
```

A class implements `Dispose()` to release resources deterministically. ♻️

Example:

```csharp
class ResourceManager : IDisposable
{
    public void Dispose()
    {
        Console.WriteLine("Resource released");
    }
}
```

Usage:

```csharp
using (ResourceManager resource = new ResourceManager())
{
    Console.WriteLine("Using resource");
}
```

After the scope exits, `Dispose()` is called. 🔒

## 24.2 Using declaration

Modern C# supports:

```csharp
using ResourceManager resource = new ResourceManager();

Console.WriteLine("Working");
```

The compiler arranges disposal at the end of the enclosing scope. 🧠

## 24.3 Async disposal

For resources requiring asynchronous cleanup, C# provides `IAsyncDisposable`. ⚡

```csharp
await using (var resource = new AsyncResource())
{
    await resource.ProcessAsync();
}
```

The type must implement the asynchronous disposal protocol. 🔐

## 24.4 Dispose vs finalizer

| Dispose | Finalizer |
|---|---|
| Explicit cleanup pattern | Runtime finalisation mechanism |
| Predictable call through correct ownership | Timing is nondeterministic |
| Commonly used with `using` | Used in specialised resource-management scenarios |
| Preferred for deterministic disposal | Not a substitute for `Dispose()` |

A finalizer is not the same thing as a C++ destructor. ⚠️

### Golden rule

Use `IDisposable` and `IAsyncDisposable` to manage resource lifetimes deliberately instead of relying on garbage collection timing. 🏆

---

# ⚡ 25. Asynchronous Programming with async and await

Modern applications frequently wait for external operations. 🌐

Examples:

- HTTP requests. 🌍
- Database queries. 🗄️
- File operations. 📄
- Network communication. 🔗

If a thread waits unnecessarily for these operations, application responsiveness may suffer. ⚠️

C# provides asynchronous programming using `async` and `await`. ⚡

## 25.1 Basic asynchronous method

```csharp
using System.Threading.Tasks;

class DataService
{
    public async Task<string> GetDataAsync()
    {
        await Task.Delay(1000);

        return "Data received";
    }
}
```

Usage:

```csharp
DataService service = new DataService();

string result = await service.GetDataAsync();

Console.WriteLine(result);
```

## 25.2 Understanding Task

A `Task` represents an asynchronous operation. ⏳

| Type | Meaning |
|---|---|
| `Task` | Asynchronous operation without a result |
| `Task<T>` | Asynchronous operation producing a result |
| `ValueTask` | Alternative awaitable for selected performance-sensitive scenarios |
| `ValueTask<T>` | Result-producing alternative with specialised usage constraints |

## 25.3 Asynchronous execution flow

```text
          CALL ASYNC METHOD
                 │
                 ▼
           START OPERATION
                 │
                 ▼
          REACH AWAIT POINT
                 │
          ┌──────┴──────┐
          ▼             ▼
    Already Complete  Incomplete
          │             │
          ▼             ▼
      Continue       Suspend Method
                         │
                         ▼
                 Other Work Can Run
                         │
                         ▼
                 Operation Completes
                         │
                         ▼
                 Resume Continuation
                         │
                         ▼
                   Return Result
```

## 25.4 Multiple asynchronous operations

```csharp
Task<string> first = service.GetDataAsync();
Task<string> second = service.GetDataAsync();

string[] results = await Task.WhenAll(first, second);
```

This allows independent asynchronous operations to be awaited together. 🔄

### Important distinction

`async` and `await` do not automatically create a new thread. ⚠️

They enable asynchronous control flow and are especially useful for I/O-bound work. 🌐

CPU-bound parallelism is a different concern and may require different execution strategies. 🧠

---

# 📣 26. Lambda Expressions

A lambda expression represents an anonymous function. 🧠

Example:

```csharp
Func<int, int> square = number => number * number;

Console.WriteLine(square(5));
```

Output:

```text
25
```

### Basic syntax

```csharp
(parameters) => expression
```

Or:

```csharp
(parameters) =>
{
    // statements
}
```

## 26.1 Lambda with collections

```csharp
List<int> numbers = new List<int>
{
    1, 2, 3, 4, 5
};

List<int> even = numbers
    .Where(number => number % 2 == 0)
    .ToList();
```

Lambda expressions are heavily used in LINQ, event handlers, callbacks, and asynchronous workflows. ⚡

---

# 🧩 27. Delegates, Events and Interfaces — When to Use What?

These concepts may initially look similar because they all help organise behaviour. 🤔

But they solve different design problems. 🧠

| Requirement | Appropriate mechanism |
|---|---|
| Define a component contract | Interface |
| Represent a method or callback | Delegate |
| Notify subscribers about something happening | Event |
| Share base state and implementation | Abstract class |
| Supply dependencies | Dependency injection |
| Query collections | LINQ |

### Practical example

Imagine a payment application. 💳

- `IPaymentProvider` defines the payment capability. 🤝
- A delegate can represent a callback when payment processing finishes. 📣
- An event can announce that a transaction has completed. 🔔
- An abstract base class may share provider configuration or common behaviour. 🏗️

Use the mechanism that represents the actual relationship rather than combining everything into one abstraction. 🏆

---

# 🏢 28. C# and Enterprise Application Architecture

C# is widely used to build enterprise software. 🏢

A common approach is layered architecture. 🧱

```text
              CLIENT APPLICATION
                      │
                      ▼
               PRESENTATION
                      │
                      ▼
              APPLICATION LAYER
                      │
                      ▼
                DOMAIN LAYER
                      │
                      ▼
             INFRASTRUCTURE LAYER
                      │
          ┌───────────┼───────────┐
          ▼           ▼           ▼
       DATABASE    EXTERNAL     FILES
                    APIs
```

## 28.1 Presentation layer

Handles interaction with users or external clients. 🖥️

Examples:

- ASP.NET Core controllers. 🌐
- Desktop UI. 🪟
- Mobile interfaces. 📱

## 28.2 Application layer

Coordinates use cases and application workflows. ⚙️

Examples:

- Register student. 🎓
- Enrol student in course. 📝
- Process payment. 💳

## 28.3 Domain layer

Contains important business rules and domain concepts. 🧠

Examples:

- Student. 🎓
- Course. 📚
- Enrolment. 📝
- Academic policy. 📐

## 28.4 Infrastructure layer

Handles technical integrations. 🔌

Examples:

- Database access. 🗄️
- Email provider. 📩
- External API. 🌐
- File storage. 📦

### Why separation matters

If database code, user interface code, and business rules are tightly mixed, changing one part can break many others. ⚠️

Separation reduces unnecessary coupling and improves testability. 🧩

---

# 🤝 29. Dependency Injection and Dependency Inversion

Dependency Injection (DI) is a technique for providing an object's dependencies from outside. 🤝

Dependency Inversion Principle (DIP) is a design principle that encourages high-level policy and low-level implementation details to depend on abstractions. 🧠

They are related, but they are not the same. ⚠️

## 29.1 Without dependency injection

```csharp
class EmailService
{
    public void Send(string message)
    {
        Console.WriteLine($"Email: {message}");
    }
}

class UserService
{
    private EmailService email = new EmailService();

    public void Register()
    {
        email.Send("Welcome!");
    }
}
```

`UserService` directly constructs a concrete implementation. 🔗

## 29.2 With dependency injection

```csharp
interface INotificationService
{
    void Send(string message);
}

class EmailService : INotificationService
{
    public void Send(string message)
    {
        Console.WriteLine($"Email: {message}");
    }
}

class UserService
{
    private readonly INotificationService notification;

    public UserService(
        INotificationService notification)
    {
        this.notification = notification;
    }

    public void Register()
    {
        notification.Send("Welcome!");
    }
}
```

Usage:

```csharp
INotificationService notification = new EmailService();

UserService service = new UserService(notification);

service.Register();
```

The dependency is supplied through the constructor. 🧩

## 29.3 Built-in .NET dependency injection

.NET provides dependency injection abstractions and a standard service container through `Microsoft.Extensions.DependencyInjection`. 🧰

Example:

```csharp
using Microsoft.Extensions.DependencyInjection;

var services = new ServiceCollection();

services.AddTransient<
    INotificationService,
    EmailService
>();

services.AddTransient<UserService>();

using ServiceProvider provider = services.BuildServiceProvider();

UserService userService =
    provider.GetRequiredService<UserService>();

userService.Register();
```

The required package and framework references depend on the project type and SDK. ⚙️

## 29.4 Service lifetimes

| Lifetime | Meaning |
|---|---|
| Transient | A new instance is created for each resolution |
| Scoped | One instance is shared within a scope |
| Singleton | One instance is shared by the service provider |

### Important engineering warning

A singleton should not casually capture a scoped dependency because that can create an incorrect lifetime relationship. ⚠️

Choose service lifetimes according to state, concurrency, and ownership requirements. 🧠

---

# 🌐 30. ASP.NET Core — C# in Backend Development

ASP.NET Core is a cross-platform framework for building web applications and services with .NET. 🌐

It is commonly used for:

- REST APIs. 🔌
- Web applications. 🖥️
- Real-time services. ⚡
- Backend platforms. 🏢
- Microservices. 🧩

A simple minimal API example:

```csharp
var builder = WebApplication.CreateBuilder(args);

var app = builder.Build();

app.MapGet("/", () => "Hello from ASP.NET Core!");

app.MapGet("/students", () =>
{
    return new[]
    {
        "Aman",
        "Rahul",
        "Priya"
    };
});

app.Run();
```

The framework handles HTTP hosting, routing, middleware, and other web application concerns. 🧠

## 30.1 Request pipeline

```text
            HTTP REQUEST
                 │
                 ▼
              SERVER
                 │
                 ▼
             MIDDLEWARE
                 │
                 ▼
               ROUTING
                 │
                 ▼
              ENDPOINT
                 │
                 ▼
             APPLICATION
                 │
                 ▼
             HTTP RESPONSE
```

Middleware components can perform tasks such as authentication, logging, exception handling, and request processing. 🔐

---

# 🗄️ 31. Entity Framework Core

Entity Framework Core (EF Core) is an object-relational mapper (ORM) for .NET. 🗄️

An ORM helps applications work with relational database data through object-oriented programming abstractions. 🧩

Example entity:

```csharp
public class Student
{
    public int Id { get; set; }

    public string Name { get; set; } = "";
}
```

Example context:

```csharp
using Microsoft.EntityFrameworkCore;

public class UniversityContext : DbContext
{
    public UniversityContext(
        DbContextOptions<UniversityContext> options)
        : base(options)
    {
    }

    public DbSet<Student> Students => Set<Student>();
}
```

The `DbContext` coordinates database interactions and tracks entity changes. 🔗

### Typical EF Core workflow

```text
       C# ENTITY
           │
           ▼
       DbContext
           │
           ▼
       EF CORE
           │
           ▼
      SQL PROVIDER
           │
           ▼
        DATABASE
```

### Important concepts

- Entities. 🧩
- DbContext. 🗄️
- DbSet. 📦
- Migrations. 🔄
- Change tracking. 🔍
- Relationships. 🔗
- LINQ queries. 🧠

EF Core is not a replacement for understanding SQL, indexes, transactions, or database design. ⚠️

---

# 🧪 32. Testing C# Applications

Testing is essential for professional development. 🧪

C# applications commonly use:

- xUnit. 🧪
- NUnit. 🔬
- MSTest. 📋
- Moq or other mocking frameworks. 🤝

## 32.1 Example with xUnit

Create a test project:

```powershell
dotnet new xunit -n University.Tests
```

Example production class:

```csharp
public class Calculator
{
    public int Add(int a, int b)
    {
        return a + b;
    }
}
```

Test:

```csharp
using Xunit;

public class CalculatorTests
{
    [Fact]
    public void Add_ReturnsCorrectResult()
    {
        Calculator calculator = new Calculator();

        int result = calculator.Add(10, 20);

        Assert.Equal(30, result);
    }
}
```

Run tests:

```powershell
dotnet test
```

## 32.2 Testing categories

| Type | Purpose |
|---|---|
| Unit | Test individual components |
| Integration | Test component interactions |
| Functional | Validate user-facing requirements |
| Regression | Detect previously fixed defects |
| Performance | Measure execution and resource behaviour |
| Security | Identify vulnerabilities |

### Testing principle

Test behaviour and business requirements rather than merely checking that code compiles. 🏆

---

# 🔐 33. Secure C# Engineering

Security must be integrated into development rather than added at the end. 🛡️

Important areas include:

### Input validation

Validate external input before using it in business operations. 🔍

### Authentication

Verify the identity of users or services. 🔐

### Authorisation

Check whether an authenticated identity is permitted to perform an operation. 🛂

### Secrets management

Avoid placing passwords, API keys, and database credentials directly in source code. 🔒

### Database security

Use parameterised queries or safe ORM query mechanisms. 🗄️

### Dependency security

Track package versions and investigate known vulnerabilities. 📦

### Error handling

Avoid exposing stack traces or sensitive internal details to ordinary users. ⚠️

### Concurrency safety

Protect shared mutable state and use appropriate synchronisation mechanisms. 🧵

---

# ⚡ 34. Performance and Optimisation

Professional C# development includes performance investigation. 📊

Do not optimise blindly. ⚠️

First measure the behaviour, identify bottlenecks, and then make changes. 🔍

## 34.1 Common performance considerations

- Avoid unnecessary allocations. 📦
- Select appropriate collection types. 🧩
- Avoid accidental boxing. ⚙️
- Use asynchronous I/O appropriately. 🌐
- Avoid unnecessary database round trips. 🗄️
- Use efficient LINQ operations. 🔎
- Profile CPU and memory. 📊
- Understand garbage collection pressure. ♻️

## 34.2 ValueTask

`ValueTask<T>` can be useful in specialised APIs where operations frequently complete synchronously and allocation reduction has been measured to matter. ⚙️

It has usage constraints and should not replace `Task<T>` everywhere. ⚠️

## 34.3 Benchmarking

BenchmarkDotNet is a popular .NET benchmarking library. 📊

Official reference:

https://benchmarkdotnet.org/

It helps measure performance under controlled conditions. 🔬

---

# 🧰 35. Professional C# Tooling Ecosystem

A professional C# engineer should understand the wider .NET development environment. 🧰

| Tool | Purpose |
|---|---|
| .NET SDK | Build and development |
| Visual Studio | IDE |
| Rider | IDE |
| VS Code | Editor |
| Roslyn | C# compiler platform |
| NuGet | Package management |
| MSBuild | Build system |
| dotnet CLI | Command-line development |
| xUnit | Testing |
| NUnit | Testing |
| MSTest | Testing |
| EF Core | Object-relational mapping |
| ASP.NET Core | Web development |
| BenchmarkDotNet | Benchmarking |
| Git | Version control |
| GitHub Actions | CI/CD |

## 35.1 Important CLI commands

Create console application:

```powershell
dotnet new console -n MyApp
```

Run:

```powershell
dotnet run
```

Build:

```powershell
dotnet build
```

Test:

```powershell
dotnet test
```

Publish:

```powershell
dotnet publish -c Release
```

List SDKs:

```powershell
dotnet --list-sdks
```

Restore dependencies:

```powershell
dotnet restore
```

---

# 🧠 36. C# Compared with C++, Java, and Python

The purpose of this programme is not to memorise syntax. 🧠

It is to understand the programming models behind different languages. 🌐

| Feature | C++ | Java | Python | C# |
|---|---|---|---|---|
| Typing | Static | Static | Dynamic | Static |
| Runtime | Usually native execution | JVM | Python runtime | CLR |
| Memory management | RAII/manual ownership patterns | GC | GC and reference counting in CPython | GC |
| Multiple class inheritance | Yes | No | Yes | No |
| Interfaces | Abstract classes/concepts | Yes | ABC/Protocol | Yes |
| Generics | Templates | Generics | Typing generics | Generics |
| Properties | Not built in like C# | Getter/setter methods | `property` | Native properties |
| Delegates | Function pointers/callables | Functional interfaces | Functions | Delegates |
| Events | Library patterns | Listener patterns | Event libraries/patterns | Native event mechanism |
| Async model | Libraries and language features | Threads/futures | `asyncio` | `async` / `await` |

### Key differences to remember

**C++:** More direct control over object lifetime, value semantics, and memory management. ⚙️

**Java:** Managed execution through the JVM and a strong enterprise ecosystem. ☕

**Python:** Dynamic object model and flexible runtime behaviour. 🐍

**C#:** Static typing, managed execution through .NET, properties, delegates, events, and integrated enterprise tooling. 🟣

---

# 🧪 37. Practical Coding Laboratory

These laboratories are designed to progress from beginner implementation to professional engineering. 🧑‍💻

## Lab 01 — First C# Application

**Objective:** Understand the .NET development environment. 🎯

Tasks:

1. Install the .NET SDK. 🧰
2. Create a console project. 🏗️
3. Print a welcome message. 💬
4. Build and run the application. ⚙️
5. Inspect the project file. 🔍

## Lab 02 — C# Data Types

**Objective:** Understand the type system. 🧠

Tasks:

1. Declare primitive variables. 🔢
2. Experiment with value types. 📦
3. Experiment with reference types. 🔗
4. Demonstrate boxing and unboxing. 🧩
5. Explain the difference between type semantics and physical storage. 📝

## Lab 03 — Classes and Objects

**Objective:** Build your first domain class. 🏗️

Tasks:

1. Create `Student`. 🎓
2. Add fields and methods. ⚙️
3. Create multiple instances. 🧩
4. Inspect independent object state. 🔍

## Lab 04 — Encapsulation

**Objective:** Protect object state. 🔐

Tasks:

1. Create `BankAccount`. 🏦
2. Use private fields. 🔒
3. Add validated properties. 🧩
4. Reject invalid transactions. 🚫
5. Test all valid and invalid scenarios. 🧪

## Lab 05 — Constructors

**Objective:** Understand object initialisation. 🏗️

Tasks:

1. Create parameterless constructors. ⚙️
2. Create parameterised constructors. 🧩
3. Implement constructor overloading. 🔄
4. Use constructor chaining. 🔗
5. Explore object initialisers. 📝

## Lab 06 — Inheritance

**Objective:** Implement a class hierarchy. 🧬

Tasks:

1. Create `User`. 👤
2. Create `Student`. 🎓
3. Create `Faculty`. 👨‍🏫
4. Reuse base behaviour. 🤝
5. Explain the IS-A relationship. 🧠

## Lab 07 — Polymorphism

**Objective:** Implement runtime dispatch. 🎭

Tasks:

1. Create a virtual base method. ⚙️
2. Override it in subclasses. 🧩
3. Store objects using a base reference. 🔗
4. Execute different implementations. 🚀

## Lab 08 — Interfaces

**Objective:** Design capability contracts. 🤝

Tasks:

1. Create `INotification`. 🔔
2. Implement email notifications. 📩
3. Implement SMS notifications. 📱
4. Add a notification service. 🧩
5. Demonstrate interface polymorphism. 🔍

## Lab 09 — Abstract Classes

**Objective:** Share common behaviour. 📐

Tasks:

1. Create an abstract `PaymentProvider`. 💳
2. Add common state. 📦
3. Add an abstract payment operation. ⚙️
4. Implement concrete providers. 🧩
5. Compare the design with an interface. 🧠

## Lab 10 — Structs and Records

**Objective:** Compare value-oriented and reference-oriented data models. 📦

Tasks:

1. Create a class. 🏗️
2. Create a struct. 📐
3. Create a record class. 🧩
4. Create a record struct. 🔧
5. Compare equality and assignment behaviour. ⚖️

## Lab 11 — Generics

**Objective:** Build reusable type-safe components. 🧠

Tasks:

1. Create a generic storage class. 📦
2. Create a generic method. ⚙️
3. Add generic constraints. 🔐
4. Use `List<T>`. 📋
5. Explain boxing avoidance in generic value-type collections. 🔍

## Lab 12 — Collections and LINQ

**Objective:** Process application data. 📊

Tasks:

1. Create a student list. 🎓
2. Filter students using `Where()`. 🔎
3. Sort using `OrderBy()`. 📈
4. Group using `GroupBy()`. 🧩
5. Investigate deferred execution. ⏳

## Lab 13 — Delegates and Events

**Objective:** Build event-driven components. 📣

Tasks:

1. Declare a delegate. ⚙️
2. Pass a method as a delegate. 🔗
3. Create an event. 🔔
4. Subscribe a handler. 🤝
5. Unsubscribe when necessary. 🔌

## Lab 14 — Exception Handling

**Objective:** Build reliable error handling. 🧯

Tasks:

1. Use `try` and `catch`. ⚙️
2. Use `finally`. 🔒
3. Create a custom exception. 🧩
4. Validate application input. 🔍
5. Document expected error behaviour. 📝

## Lab 15 — Memory and Resource Management

**Objective:** Understand managed memory and disposal. ♻️

Tasks:

1. Create managed objects. 📦
2. Investigate reference reachability. 🔗
3. Implement `IDisposable`. 🔐
4. Use a `using` statement. ⚙️
5. Compare disposal and garbage collection. 🧠

## Lab 16 — Asynchronous Programming

**Objective:** Understand async workflows. ⚡

Tasks:

1. Create an asynchronous method. 🔄
2. Use `Task`. ⏳
3. Use `Task<T>`. 📦
4. Use `Task.WhenAll()`. 🤝
5. Explain I/O-bound vs CPU-bound operations. 🧠

## Lab 17 — Dependency Injection

**Objective:** Reduce concrete dependencies. 🤝

Tasks:

1. Create a service interface. 📐
2. Implement two providers. 🧩
3. Inject dependencies through constructors. 🔗
4. Test with a fake implementation. 🧪
5. Explore built-in .NET DI. ⚙️

## Lab 18 — ASP.NET Core API

**Objective:** Build a backend service. 🌐

Tasks:

1. Create a minimal API project. 🏗️
2. Add GET endpoints. 🔎
3. Add POST endpoints. 📤
4. Validate incoming data. 🔐
5. Test endpoints using an API client. 🧪

## Lab 19 — Automated Testing

**Objective:** Establish quality assurance. 🧪

Tasks:

1. Create a test project. 📂
2. Write unit tests. 🔍
3. Test invalid input. 🚫
4. Test service dependencies. 🤝
5. Run tests through the CLI. ⚙️

## Lab 20 — Enterprise Architecture

**Objective:** Build a maintainable application structure. 🏢

Tasks:

1. Create domain classes. 🧩
2. Add application services. ⚙️
3. Define repository abstractions. 🗄️
4. Integrate persistence. 🔗
5. Document architecture decisions. 📚

---

# 🏢 38. Professional Engineering Assignment

## Assignment ID: `STAGE-V-M28-A01`

### Project — C# University Management and Enterprise Service System

**Difficulty:** Intermediate → Advanced. 🚀

**Training level:** L2 — Independent Feature Development. 🧑‍💻

### Objective

Build a modular university management application using C# and modern .NET engineering practices. 🎓

### Functional requirements

The application must support:

1. Student registration. 🎓
2. Faculty registration. 👨‍🏫
3. Course management. 📚
4. Department management. 🏛️
5. Student-course enrolment. 📝
6. Notification providers. 🔔
7. Payment provider abstraction. 💳
8. Validation and business rules. 🔐
9. Error handling. 🧯
10. Automated tests. 🧪

### Technical requirements

Use:

- Modern C#. 🟣
- .NET SDK. ⚙️
- Classes and objects. 🏗️
- Encapsulation and properties. 🔐
- Inheritance where justified. 🧬
- Interfaces and abstract classes. 🤝
- Generics. 🧩
- Collections and LINQ. 📊
- Delegates and events. 📣
- Asynchronous operations where appropriate. ⚡
- Dependency injection. 🔗
- Automated testing. 🧪

### Suggested architecture

```text
          UNIVERSITY APPLICATION
                    │
                    ▼
              PRESENTATION
                    │
                    ▼
              APPLICATION
                    │
                    ▼
                 DOMAIN
                    │
                    ▼
             INFRASTRUCTURE
                    │
          ┌─────────┼──────────┐
          ▼         ▼          ▼
       DATABASE  NOTIFICATION  EXTERNAL API
```

### Expected repository structure

```text
university-management-csharp/
│
├── README.md
├── University.sln
│
├── src/
│   ├── University.Domain/
│   │   ├── Student.cs
│   │   ├── Faculty.cs
│   │   ├── Course.cs
│   │   └── Department.cs
│   │
│   ├── University.Application/
│   │   ├── Services/
│   │   └── Interfaces/
│   │
│   ├── University.Infrastructure/
│   │   ├── Persistence/
│   │   └── Notifications/
│   │
│   └── University.Api/
│       └── Program.cs
│
├── tests/
│   └── University.Tests/
│
└── docs/
    ├── REQUIREMENTS.md
    ├── ARCHITECTURE.md
    ├── CLASS_DIAGRAM.md
    ├── API_DESIGN.md
    ├── TEST_PLAN.md
    └── DESIGN_DECISIONS.md
```

This is the expected target structure; create the files as the project develops. 🛠️

### Expected deliverables

| Deliverable | Description |
|---|---|
| `README.md` | Project overview and setup |
| `REQUIREMENTS.md` | Functional and nonfunctional requirements |
| `ARCHITECTURE.md` | Application architecture |
| `CLASS_DIAGRAM.md` | Domain relationships |
| `API_DESIGN.md` | Public interfaces and endpoints |
| `TEST_PLAN.md` | Testing strategy |
| `DESIGN_DECISIONS.md` | Technical decisions |
| Source code | Working C# application |
| Automated tests | Repeatable verification |

### Acceptance criteria

- [ ] Application builds successfully. 🟢
- [ ] Domain invariants are enforced. 🔐
- [ ] Interfaces are used for appropriate contracts. 🤝
- [ ] Components have clear responsibilities. 🧩
- [ ] Dependencies are injected appropriately. 🔗
- [ ] Errors are handled deliberately. 🧯
- [ ] Tests cover critical behaviour. 🧪
- [ ] Asynchronous operations are used appropriately. ⚡
- [ ] Documentation is complete. 📚
- [ ] Git history demonstrates incremental work. 🔗

---

# 🚀 39. Advanced Engineering Challenge

## Challenge ID: `STAGE-V-M28-C01`

### Project — Extensible .NET Companion Service Framework

The objective is to create an extensible service framework inspired by modular AI operating systems and enterprise backend platforms. 🤖

The framework should support interchangeable:

- AI model providers. 🤖
- Memory providers. 🧠
- Storage providers. 🗄️
- Notification providers. 🔔
- Authentication providers. 🔐
- Voice providers. 🎙️
- Search providers. 🔎

### Required architecture

```text
            COMPANION APPLICATION
                     │
                     ▼
               SERVICE REGISTRY
                     │
           ┌─────────┼─────────┐
           ▼         ▼         ▼
        AI Service Memory    Storage
           │         │         │
           ▼         ▼         ▼
        Provider A Provider A Provider A
        Provider B Provider B Provider B
```

### Technical requirements

1. Define contracts using interfaces. 🤝
2. Register providers using dependency injection. 🔗
3. Use asynchronous APIs where appropriate. ⚡
4. Implement service lifetimes deliberately. ⏳
5. Add provider validation. 🔍
6. Implement structured logging. 📝
7. Add automated contract tests. 🧪
8. Document extension procedures. 📚

### Engineering objective

A developer should be able to introduce a new provider without modifying unrelated application services. 🚀

This challenge connects C# OOP with modular architecture, plugin systems, enterprise dependency injection, and extensible backend engineering. 🧠

---

# 📊 40. Technical Assessment

## Level 1 — Fundamentals

1. What is C#? 🟣
2. What is .NET? 🧰
3. What is CLR? ⚙️
4. What is intermediate language? 🧠
5. What is JIT compilation? ⚡
6. What is a class? 🏗️
7. What is an object? 🧩
8. Differentiate value and reference types. 📦

## Level 2 — Intermediate

9. Explain boxing and unboxing. 🔄
10. Explain encapsulation. 🔐
11. What are properties? 🧩
12. Explain constructors and constructor chaining. 🏗️
13. Explain inheritance. 🧬
14. Differentiate `virtual`, `override`, and `new`. 🔍
15. What is runtime polymorphism? 🎭
16. What is an interface? 🤝
17. Differentiate an abstract class and interface. 📐

## Level 3 — Advanced

18. Explain structs and records. 📦
19. Explain generic classes and constraints. 🧩
20. What are delegates? 📣
21. What are events? 🔔
22. Explain LINQ. 🔎
23. What is deferred execution? ⏳
24. Explain nullable reference types. 🔐
25. Explain garbage collection and generations. ♻️
26. Differentiate `Dispose()` and finalisation. 🧯
27. Explain `async` and `await`. ⚡

## Level 4 — Engineering

28. Design a provider framework using interfaces. 🏗️
29. Explain constructor-based dependency injection. 🤝
30. Design a service using asynchronous operations. ⚡
31. Explain how to test interchangeable implementations. 🧪
32. Explain how to diagnose memory growth. 📊
33. Design a layered .NET backend. 🧱
34. Explain how to secure application dependencies. 🛡️
35. Explain how to deliver a tested application through CI/CD. 🚀

---

# 🧪 41. Professional Assessment

Professional C# engineering requires more than writing syntactically correct code. 🧠

| Assessment | Expected evidence |
|---|---|
| Requirements analysis | Clear functional and nonfunctional requirements |
| Architecture | Domain and application design |
| Implementation | Maintainable C# code |
| Type safety | Appropriate types and nullable annotations |
| Testing | Automated test coverage |
| Debugging | Reproducible defect investigation |
| Version control | Meaningful Git history |
| Documentation | Setup and API documentation |
| Code review | Ability to explain and improve code |
| Delivery | Working, verifiable application |

### Simulated internship workflow

```text
         RECEIVE REQUIREMENT
                  │
                  ▼
          ANALYSE THE TASK
                  │
                  ▼
           DESIGN THE API
                  │
                  ▼
           CREATE GIT BRANCH
                  │
                  ▼
          IMPLEMENT FEATURE
                  │
                  ▼
             WRITE TESTS
                  │
                  ▼
         RUN QUALITY CHECKS
                  │
                  ▼
          CREATE PULL REQUEST
                  │
                  ▼
           REVIEW FEEDBACK
                  │
                  ▼
          MERGE AND DOCUMENT
```

Suggested Git commands:

```bash
git switch -c feature/csharp-university-system

git add .

git commit -m "feat: implement student domain model"

git push -u origin feature/csharp-university-system
```

A pull request should include the problem, implementation, testing evidence, design decisions, and known limitations. 📝

---

# 🏆 42. Mastery and Progress Tracker

| Level | Meaning | Evidence |
|---|---|---|
| L0 | Not Started | No implementation |
| L1 | Concepts Understood | Can explain concepts |
| L2 | Implementation Completed | Can implement examples |
| L3 | Standard Problems Solved | Can solve normal exercises |
| L4 | Unfamiliar Problems Solved | Can solve unfamiliar scenarios |
| L5 | Advanced Mastery Demonstrated | Can design and defend engineering solutions |

### Technical mastery

- [ ] C# and .NET ecosystem. 🟣
- [ ] CLR, IL, and JIT. ⚙️
- [ ] Value and reference types. 📦
- [ ] Classes and objects. 🏗️
- [ ] Encapsulation and properties. 🔐
- [ ] Constructors. 🧩
- [ ] Inheritance and polymorphism. 🧬
- [ ] Abstract classes and interfaces. 🤝
- [ ] Structs and records. 📐
- [ ] Generics and collections. 🧰
- [ ] LINQ. 🔎
- [ ] Delegates and events. 📣
- [ ] Nullable reference types. 🔒
- [ ] Garbage collection and disposal. ♻️
- [ ] Asynchronous programming. ⚡
- [ ] ASP.NET Core and EF Core fundamentals. 🌐
- [ ] Dependency injection. 🔗
- [ ] Automated testing. 🧪

### Professional mastery

- [ ] Requirements analysis. 📝
- [ ] Architecture design. 🧱
- [ ] Git and GitHub. 🔗
- [ ] Testing and quality checks. 🧪
- [ ] Debugging and profiling. 🔍
- [ ] Secure development. 🛡️
- [ ] Documentation. 📚
- [ ] Code review. 👀
- [ ] Project delivery. 🚀

---

# 🎓 43. Completion Criteria

Module 28 is complete when you can demonstrate the following. 🏆

### Conceptual completion

You can explain C#, .NET, CLR, IL, JIT, value/reference semantics, inheritance, interfaces, delegates, events, generics, LINQ, garbage collection, and asynchronous execution. 🧠

### Implementation completion

You can independently create C# classes, properties, interfaces, generic components, event-driven features, and asynchronous services. 🛠️

### Engineering completion

You can build a modular .NET application with dependency injection, automated tests, appropriate resource management, and clear documentation. 🧪

### Professional completion

You can analyse a requirement, design a solution, implement it, test it, create a pull request, respond to review feedback, and deliver a working feature. 🚀

Your mastery must be supported by implementation evidence, not merely reading this document. 📚

---

# 📚 44. Official Learning References

Use official documentation as the primary source for technical details. 🔍

1. **C# Documentation:** https://learn.microsoft.com/dotnet/csharp/
2. **C# Language Reference:** https://learn.microsoft.com/dotnet/csharp/language-reference/
3. **.NET Documentation:** https://learn.microsoft.com/dotnet/
4. **.NET Architecture Guides:** https://learn.microsoft.com/dotnet/architecture/
5. **CLR Overview:** https://learn.microsoft.com/dotnet/standard/clr
6. **Garbage Collection:** https://learn.microsoft.com/dotnet/standard/garbage-collection/
7. **C# Interfaces:** https://learn.microsoft.com/dotnet/csharp/fundamentals/types/interfaces
8. **C# Generics:** https://learn.microsoft.com/dotnet/csharp/fundamentals/types/generics
9. **LINQ:** https://learn.microsoft.com/dotnet/csharp/linq/
10. **Delegates:** https://learn.microsoft.com/dotnet/csharp/programming-guide/delegates/
11. **Events:** https://learn.microsoft.com/dotnet/csharp/programming-guide/events/
12. **Asynchronous Programming:** https://learn.microsoft.com/dotnet/csharp/asynchronous-programming/
13. **Dependency Injection:** https://learn.microsoft.com/dotnet/core/extensions/dependency-injection
14. **ASP.NET Core:** https://learn.microsoft.com/aspnet/core/
15. **Entity Framework Core:** https://learn.microsoft.com/ef/core/
16. **xUnit:** https://xunit.net/

---

# 🧠 45. The Final Mental Model

Let's connect the entire module into one engineering picture. 🧩

```text
                    C#
                     │
                     ▼
                .NET PLATFORM
                     │
           ┌─────────┼──────────┐
           ▼         ▼          ▼
          CLR       BCL        SDK
           │         │          │
           ▼         ▼          ▼
          JIT     Libraries    Build
           │         │          │
           └─────────┼──────────┘
                     │
                     ▼
                C# OBJECT MODEL
                     │
          ┌──────────┼──────────┐
          ▼          ▼          ▼
        Classes    Structs    Records
          │          │          │
          ▼          ▼          ▼
       Objects     Values     Data Models
          │
          ▼
       ABSTRACTION
          │
     ┌────┼─────┐
     ▼    ▼     ▼
 Interfaces ABC Delegates
     │          │
     ▼          ▼
 Polymorphism Events
     │          │
     └────┬─────┘
          ▼
      APPLICATION
       ARCHITECTURE
          │
     ┌────┼───────┐
     ▼    ▼       ▼
    DI   LINQ    Async
     │    │       │
     └────┼───────┘
          ▼
      ENTERPRISE
      ENGINEERING
          │
     ┌────┼──────┐
     ▼    ▼      ▼
  Testing Memory Security
     │    │      │
     └────┼──────┘
          ▼
       DELIVERY
```

### 🏆 Ten golden rules

1. C# is a language; .NET is its development and execution ecosystem. 🟣
2. CLR manages execution services for managed .NET code. ⚙️
3. Value types and reference types describe semantics, not guaranteed physical storage locations. 🧠
4. Encapsulation protects invariants and controls access to state. 🔐
5. Use inheritance for genuine specialisation and substitutability. 🧬
6. Use interfaces for capabilities and flexible contracts. 🤝
7. Delegates represent callable behaviour, while events support publisher-subscriber communication. 📣
8. Generics improve type safety and reusable design. 🧩
9. Garbage collection does not replace deterministic disposal of external resources. ♻️
10. Professional .NET applications require testing, security, documentation, and maintainable architecture. 🚀

---

# 📍 46. Module Status

| Component | Status |
|---|---|
| Conceptual documentation | Complete |
| .NET ecosystem and CLR | Covered |
| C# type system | Covered |
| Classes and objects | Covered |
| Encapsulation and properties | Covered |
| Constructors and inheritance | Covered |
| Polymorphism and interfaces | Covered |
| Structs and records | Covered |
| Generics and collections | Covered |
| LINQ | Covered |
| Delegates and events | Covered |
| Nullable reference types | Covered |
| Garbage collection and disposal | Covered |
| Asynchronous programming | Covered |
| Dependency injection | Covered |
| ASP.NET Core and EF Core introduction | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

---

# 🧭 47. Next Module Preview

## Module 29 — OOP in JavaScript and TypeScript: Prototypes and Structural Typing

Next, we'll explore a fascinating change in the object model. 🌐

JavaScript began with prototype-based inheritance rather than traditional class-based inheritance. 🧬

TypeScript adds a static type system on top of JavaScript, including structural typing, interfaces, generics, and powerful type-level features. 🧠

We'll explore:

- JavaScript's prototype chain. 🔗
- `this` binding and execution context. 🎯
- Constructor functions and `new`. 🏗️
- ES6 classes and inheritance. 🧬
- Closures and encapsulation. 🔐
- JavaScript modules. 📦
- TypeScript's structural type system. 🧩
- Interfaces and type aliases. 🤝
- Generics and utility types. ⚙️
- Advanced TypeScript application architecture. 🚀

**The goal is to understand not just how JavaScript and TypeScript look different from C# or Java, but why their object models behave differently.** 🧠
