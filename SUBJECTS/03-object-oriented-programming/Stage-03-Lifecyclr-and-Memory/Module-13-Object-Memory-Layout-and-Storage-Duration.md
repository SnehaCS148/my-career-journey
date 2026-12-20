# Module 13 — Object Memory Layout and Storage Duration 🧠

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage III:** Lifecycle and Memory  
> **Module:** 13 of 48  
> **Technical Track:** Object Representation, Memory Organisation and Storage Duration  
> **Professional Track:** Memory Inspection, Lifecycle Analysis and Debugging  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Training Level:** L1 Guided Developer Training

---

# 1. Welcome to the Memory World! 🚀

Imagine you open your laptop and launch a program.

You open a browser, play music, run a Python script and compile a C++ program.

All these programs need somewhere to store information.

For example:

- Your browser stores information about open tabs.
- Your music player stores information about the current song.
- Your C++ program stores variables and objects.
- Your operating system manages memory used by running processes.

But where does all this information actually go? 🤔

Does your computer keep every variable inside the CPU?

Does every object have a physical box somewhere?

What happens when a variable is no longer required?

And why does C++ sometimes require us to think carefully about memory while Python allows us to create objects without manually allocating and releasing their memory?

Welcome to **computer memory and object representation**. 🧠

By the end of this module, you should understand what happens to objects at the memory level rather than treating them as magical programming-language concepts.

## 1.1 The Big Picture

A program does not simply execute instructions.

It also:

1. Stores information.
2. Reads information.
3. Modifies information.
4. Creates objects.
5. Maintains object relationships.
6. Releases storage when appropriate.

Think of a program as a restaurant. 🍽️

| Programming Concept | Restaurant Analogy |
|---|---|
| CPU | Chef performing operations |
| RAM | Kitchen workspace |
| Variable | Ingredient container |
| Object | Prepared dish or organised ingredient set |
| Memory address | Container location |
| Pointer | A note containing a container's location |
| Function call | A new task assigned to the kitchen |
| Stack frame | Workspace for one active task |
| Heap | General storage area for dynamically managed objects |
| Object lifetime | Period during which an object exists |

This analogy is simplified, but it gives us an intuitive starting point.

---

# 2. Prerequisites and Knowledge Connections 📚

Before starting, revise these concepts:

- Variables and data types.
- Functions and function calls.
- Arrays.
- Pointers and references at a basic level.
- Classes and objects.
- Constructors and destructors.
- Static and instance members.
- Basic binary representation.

You do not need to master pointers before starting this module.

We will build the required understanding step by step.

## 2.1 Connecting Previous Modules

| Previous Module | Connection to Module 13 |
|---|---|
| 07 — Classes and Objects | Objects occupy storage |
| 08 — Encapsulation | Members contribute to object representation |
| 09 — Constructors | Construction begins an object's lifetime |
| 10 — Destructors | Destruction ends an object's lifetime |
| 11 — Static and Instance Members | Different storage and ownership characteristics |
| 12 — ADTs and Invariants | Valid object states must be maintained |

Our main transition is:

**From understanding what an object is → to understanding how an object exists in memory.** 🧠

---

# 3. Real-World Problem: Where Does Aman Exist in Memory? 📱

Imagine a university management application.

It creates a student object:

```cpp
Student student("Aman", 20);
```

The program knows that the student has:

- A name.
- An age.
- Other student information.
- Methods to perform operations.

But consider these questions:

1. Where is the student's name stored?
2. Where is the age stored?
3. Where is the object located?
4. Does the object have a memory address?
5. How much storage does it occupy?
6. Does the object disappear when a function ends?
7. What happens if another object refers to it?

These are memory-model questions.

Let's answer them from the foundation.

---

# 4. Conceptual Foundations — Understanding Computer Memory 🧠

## 4.1 What Is Memory?

Computer memory is the hardware and software-managed storage used to hold information required by a computer.

The CPU needs information to perform calculations and execute instructions.

For example:

```cpp
int age = 20;
```

The program needs storage for the value `20`.

Similarly:

```cpp
int marks[5] = {80, 85, 90, 75, 95};
```

The program needs storage for five integer values.

And:

```cpp
class Student {
public:
    int age;
    double marks;
};
```

An object of this class needs storage for its non-static data members, subject to implementation-specific object-layout rules.

## 4.2 RAM — Random Access Memory

RAM is the main memory used by running programs.

It is generally:

- Fast compared with persistent storage.
- Volatile.
- Directly accessible through the computer's memory hierarchy.
- Shared among running processes under operating-system control.

**Volatile** means that ordinary RAM contents do not survive a power-off in the way data stored on an SSD does.

### Storage Comparison

| Storage | Purpose | Persistence |
|---|---|---|
| CPU Registers | Very fast temporary values | Not persistent |
| CPU Cache | Frequently accessed data | Not persistent |
| RAM | Running program data | Volatile |
| SSD | Files and long-term storage | Persistent |
| HDD | Files and long-term storage | Persistent |

### Visualisation

```text
          COMPUTER SYSTEM
                 |
        +--------+--------+
        |                 |
        v                 v
       CPU               RAM
        |                 |
   +----+----+       +----+-----+
   |         |       |          |
Registers  Cache   Program   Objects
                   Data      Variables
                             Runtime Data
```

The CPU executes instructions and accesses data through the memory hierarchy.

---

# 5. Memory Addresses — Every Location Needs an Identity 📍

Imagine a large apartment building.

Each apartment has an address.

Without an address, how would someone locate a particular apartment?

Computer memory works with a similar idea.

A memory address identifies a location in a process's address space.

For example:

```cpp
#include <iostream>

int main() {
    int age = 20;

    std::cout << age << '\n';
    std::cout << &age << '\n';

    return 0;
}
```

Possible output:

```text
20
0x7ffd1234abcd
```

The address shown is illustrative; actual addresses vary between executions and environments.

## 5.1 Understanding `&`

In this example:

```cpp
int age = 20;
```

`age` refers to an integer object.

Now:

```cpp
&age
```

The `&` operator obtains the address of the object.

Think of it like this:

```text
Variable: age
Value:    20
Address:  0x7ffd1234abcd
```

### Important Difference

| Expression | Meaning |
|---|---|
| `age` | Value of the variable |
| `&age` | Address of the variable |
| `int* ptr` | Pointer variable capable of storing an integer object's address |
| `*ptr` | Access the object through the pointer |

Example:

```cpp
#include <iostream>

int main() {
    int age = 20;

    int* ptr = &age;

    std::cout << "Value: " << age << '\n';
    std::cout << "Address: " << &age << '\n';
    std::cout << "Pointer stores: " << ptr << '\n';
    std::cout << "Value through pointer: " << *ptr << '\n';

    return 0;
}
```

Visualise it:

```text
       POINTER VARIABLE
       +-------------+
       |     ptr     |
       | 0x1000      |
       +-------------+
              |
              | stores an address
              v
       INTEGER OBJECT
       +-------------+
0x1000 |     20      |
       +-------------+
```

The addresses here are imaginary.

**Remember:** A pointer stores an address. It is not the object itself.

---

# 6. Binary Representation — How Does Memory Store Values? 🔢

Computers fundamentally operate on binary information.

Binary uses two digits:

- `0`
- `1`

Each binary digit is called a **bit**.

Eight bits form one byte.

```text
1 byte = 8 bits
```

For example:

```text
Decimal: 5

Binary:  00000101
```

A byte is a basic unit of addressable storage in modern general-purpose computing systems.

## 6.1 Understanding Data Types

Different data types have different representation requirements.

Examples:

```cpp
int age = 20;
char grade = 'A';
float percentage = 89.5f;
double salary = 50000.75;
```

A type determines important properties such as:

- Which values can be represented.
- Which operations are valid.
- How the implementation represents values.
- Alignment requirements.
- Object size and storage requirements.

### Common C++ Size Example

```cpp
#include <iostream>

int main() {
    std::cout << "char: " << sizeof(char) << '\n';
    std::cout << "int: " << sizeof(int) << '\n';
    std::cout << "float: " << sizeof(float) << '\n';
    std::cout << "double: " << sizeof(double) << '\n';

    return 0;
}
```

A common implementation may produce:

```text
char: 1
int: 4
float: 4
double: 8
```

These are common values, not universal guarantees for every type on every implementation.

### Important Rule

In C++, `sizeof(char)` is always `1`.

However, a C++ byte is defined as the size of a `char`, and a byte is not required to contain exactly eight bits on every possible implementation.

For ordinary desktop systems, one byte is eight bits.

---

# 7. What Is an Object's Memory Representation? 📦

Let's finally connect memory with OOP.

Consider:

```cpp
class Student {
public:
    int age;
    double marks;
};

int main() {
    Student s1;

    s1.age = 20;
    s1.marks = 91.5;
}
```

The object `s1` contains its non-static data members.

Conceptually:

```text
          OBJECT: s1
       +----------------+
       |                |
       | age = 20       |
       |                |
       +----------------+
       |                |
       | marks = 91.5   |
       |                |
       +----------------+
```

The actual layout may include padding and is controlled by implementation rules.

## 7.1 What About Methods?

Consider:

```cpp
class Student {
public:
    int age;

    void introduce() {
        std::cout << "Hello\n";
    }
};
```

Does every `Student` object contain a separate complete copy of the function body?

Normally, no.

For ordinary non-virtual member functions, the compiled function implementation is not duplicated inside every object.

A non-static member function operates on a particular object through its implicit object parameter, commonly accessible through `this` in C++.

### Important Distinction

| Class Component | Stored Separately in Every Ordinary Object? |
|---|---|
| Non-static data members | Yes |
| Non-static member function implementation | No |
| Static data member | No |
| Static member function implementation | No |
| Virtual-function machinery | May affect object representation |

A class's object layout depends on its data members, base classes, virtual mechanisms and implementation-specific rules.

---

# 8. Object Size and the `sizeof` Operator 🔍

How can we inspect the size of an object?

C++ provides:

```cpp
sizeof()
```

Example:

```cpp
#include <iostream>

class Student {
public:
    int age;
    double marks;
};

int main() {
    Student student;

    std::cout << sizeof(student) << '\n';
    std::cout << sizeof(Student) << '\n';

    return 0;
}
```

On a common platform, the result may be:

```text
16
16
```

Why not simply `4 + 8 = 12`?

Because the compiler may insert padding to satisfy alignment requirements.

Let's understand that properly.

---

# 9. Memory Alignment and Padding 🧩

This is one of the most important concepts in object layout.

## 9.1 What Is Alignment?

Some data types have alignment requirements.

For example, a particular platform may prefer a `double` object to begin at an address divisible by eight.

This is called an alignment requirement.

Alignment can help the processor and memory subsystem access data efficiently and correctly.

## 9.2 What Is Padding?

Padding is unused space inserted by the compiler between members or at the end of an object to satisfy layout and alignment requirements.

Consider:

```cpp
struct Example {
    char a;
    int b;
};
```

Assume:

- `char` occupies 1 byte.
- `int` occupies 4 bytes.
- `int` has alignment requirement 4.

A common layout is:

```text
Byte:       0   1   2   3   4   5   6   7

            +---+---+---+---+---+---+---+---+
Memory:     | a | P | P | P |       b       |
            +---+---+---+---+---+---+---+---+
              1     3 padding       4 bytes
```

Total size:

```text
1 byte + 3 padding bytes + 4 bytes
= 8 bytes
```

This is a typical example, not a universal layout guarantee.

## 9.3 Does Member Order Matter?

Yes, member order can affect padding.

Consider:

```cpp
struct ExampleA {
    char a;
    double b;
    char c;
};
```

And:

```cpp
struct ExampleB {
    double b;
    char a;
    char c;
};
```

On common 64-bit implementations, `ExampleA` may occupy more space than `ExampleB`.

Why?

Because the order of members can create different padding requirements.

### Engineering Lesson

Memory layout is not just about adding the sizes of individual members.

It also involves:

- Alignment.
- Padding.
- Base-class layout.
- Virtual mechanisms.
- Compiler and ABI rules.

Do not reorder production structures solely to save a few bytes without considering ABI compatibility, interfaces and actual measured performance.

---

# 10. Stack and Heap — Two Important Memory Concepts 🏗️

Now we reach one of the most famous topics in programming.

You have probably heard:

- Stack memory.
- Heap memory.

Let's understand what they mean.

## 10.1 The Stack

A call stack is commonly used to manage function-call information.

When a function is called, the runtime and calling convention arrange the information required to execute it.

This often includes:

- Return information.
- Parameters.
- Local variables.
- Saved registers.
- Other bookkeeping information.

A function's active call information is commonly organised into a **stack frame**.

Example:

```cpp
void display() {
    int age = 20;
}

int main() {
    display();
}
```

Conceptual execution:

```text
             CALL STACK

        +------------------+
        |                  |
        | main() frame     |
        |                  |
        +------------------+
                 |
                 v
        +------------------+
        |                  |
        | display() frame |
        |                  |
        | age = 20         |
        |                  |
        +------------------+
```

When `display()` returns, its stack frame is no longer active.

For an ordinary local automatic variable, its lifetime ends when execution leaves its scope.

## 10.2 The Heap

The heap is a region or allocation mechanism used for dynamic storage.

Dynamic allocation allows storage to be requested during program execution.

C++ example:

```cpp
int* ptr = new int(50);
```

Conceptually:

```text
         STACK
      +----------+
      | ptr      |
      | 0x5000   |
      +----------+
           |
           | address
           v
         HEAP
      +----------+
0x5000|    50    |
      +----------+
```

Here:

- `ptr` is an automatic local pointer variable.
- The dynamically allocated integer has dynamic storage duration.
- The pointer stores the address of the allocated integer.

When the allocation is no longer needed:

```cpp
delete ptr;
ptr = nullptr;
```

The `delete` expression releases the allocated object and its storage according to C++ rules.

Setting the pointer to `nullptr` prevents that particular pointer variable from retaining the old address.

It does not automatically update any other pointer that might have referred to the same object.

### Modern C++ Recommendation

Prefer ownership abstractions such as:

```cpp
#include <memory>

auto ptr = std::make_unique<int>(50);
```

This will become a major topic in Module 18.

## 10.3 Stack vs Heap Comparison

| Property | Stack | Heap |
|---|---|---|
| Main role | Function-call management | Dynamic storage |
| Allocation model | Commonly automatic stack-frame management | Dynamic allocation |
| Lifetime | Often associated with function scope | Determined by ownership/allocation rules |
| Typical access | Local variables and call information | Dynamically allocated objects |
| Management | Runtime/calling convention | Allocator and program ownership |
| Main risk | Stack overflow | Leaks, fragmentation and invalid access |

### Important Technical Correction

It is common to say that local variables are on the stack and dynamically allocated objects are on the heap.

This is a useful beginner model, but it is not a universal language guarantee.

Compilers may:

- Keep variables in CPU registers.
- Optimise variables away.
- Inline functions.
- Eliminate allocations.
- Place storage differently when permitted by language rules.

The C++ language specifies storage duration and object lifetime, not a universal physical stack-versus-heap layout.

---

# 11. Storage Duration — How Long Does Storage Exist? ⏳

Now we reach the central topic of this module.

**Storage duration describes the storage period associated with an object's storage.**

In C++, the major storage-duration categories are:

1. Automatic storage duration.
2. Static storage duration.
3. Thread storage duration.
4. Dynamic storage duration.

Let's study each.

## 11.1 Automatic Storage Duration

Automatic storage duration is commonly associated with local variables.

Example:

```cpp
#include <iostream>

void show() {
    int age = 20;

    std::cout << age << '\n';
}

int main() {
    show();
}
```

The variable `age` is created when execution reaches its declaration and its lifetime ends when its scope exits.

Conceptual lifecycle:

```text
       ENTER show()
            |
            v
      CREATE age
            |
            v
      USE age
            |
            v
       EXIT show()
            |
            v
      age LIFETIME ENDS
```

### Visual Analogy

Imagine entering a classroom and receiving a temporary desk.

When the class ends, you leave and the desk is no longer assigned to you.

That is the basic intuition behind automatic storage duration.

## 11.2 Static Storage Duration

Objects with static storage duration exist for the duration of the program's execution.

Examples include:

```cpp
int globalCount = 0;

void show() {
    static int calls = 0;

    calls++;
}
```

Here:

- `globalCount` has static storage duration.
- `calls` has static storage duration despite being declared inside a function.

A function-local static variable is initialised the first time control passes through its declaration, subject to the language's initialisation rules.

### Visualisation

```text
       PROGRAM START
             |
             v
      STATIC STORAGE
             |
             v
       PROGRAM RUNS
             |
             v
      FUNCTIONS EXECUTE
             |
             v
       PROGRAM ENDS
             |
             v
     STATIC OBJECTS DESTROYED
```

Static storage duration does not mean that the object is accessible everywhere.

Scope and storage duration are different concepts.

## 11.3 Thread Storage Duration

Modern programs may use multiple threads.

Sometimes each thread needs its own independent copy of a variable.

C++ provides `thread_local`.

Example:

```cpp
#include <iostream>
#include <thread>

thread_local int requestCount = 0;

void processRequest() {
    requestCount++;

    std::cout << requestCount << '\n';
}
```

Each thread has its own `requestCount`.

Conceptually:

```text
             PROGRAM
                |
       +--------+--------+
       |        |        |
       v        v        v
     THREAD A THREAD B THREAD C
       |        |        |
       v        v        v
      1        1        1
 requestCount requestCount requestCount
```

These variables have separate per-thread instances.

Thread-local objects are destroyed when their associated threads terminate, subject to the language's lifecycle rules.

## 11.4 Dynamic Storage Duration

Dynamic storage duration is associated with storage obtained through dynamic allocation.

Example:

```cpp
int* ptr = new int(100);
```

The allocated integer remains alive until its lifetime ends through the appropriate destruction/deallocation operation.

```cpp
delete ptr;
```

Unlike an ordinary local automatic variable, the dynamically allocated object's lifetime is not automatically tied to the scope of the pointer variable.

This is why ownership management is important.

---

# 12. Storage Duration vs Object Lifetime vs Scope 🔥

This distinction is extremely important.

These three terms are related, but they are not interchangeable.

## 12.1 Scope

Scope determines where a name can be used in source code.

Example:

```cpp
void display() {
    int age = 20;
}
```

The name `age` is accessible inside its scope.

## 12.2 Storage Duration

Storage duration describes how long the storage associated with an object lasts.

## 12.3 Object Lifetime

Object lifetime describes the period during which an object exists as a valid object under the language's object-lifetime rules.

### Comparison

| Concept | Main Question |
|---|---|
| Scope | Where can I refer to this name? |
| Storage duration | How long does its storage last? |
| Object lifetime | When does the object exist? |

### Important Example

```cpp
int* createNumber() {
    int* ptr = new int(50);

    return ptr;
}

int main() {
    int* number = createNumber();

    std::cout << *number << '\n';

    delete number;
}
```

Here:

- `ptr` has automatic storage duration.
- The dynamically allocated integer has dynamic storage duration.
- The pointer's local scope ends when `createNumber()` returns.
- The allocated integer remains alive because its storage was not released.

The returned pointer allows the caller to access the allocated integer.

However, raw pointers do not automatically express ownership.

That is why modern C++ uses smart pointers and other ownership abstractions.

---

# 13. Global, Local, Static and Dynamic Variables — Practical Comparison 🧩

Let's compare several declarations.

```cpp
#include <iostream>

int globalValue = 10;

void demo() {
    int localValue = 20;

    static int staticValue = 30;

    int* dynamicValue = new int(40);

    std::cout << globalValue << '\n';
    std::cout << localValue << '\n';
    std::cout << staticValue << '\n';
    std::cout << *dynamicValue << '\n';

    delete dynamicValue;
}
```

| Variable | Storage Duration | Typical Lifetime |
|---|---|---|
| `globalValue` | Static | Entire program execution |
| `localValue` | Automatic | Its enclosing scope |
| `staticValue` | Static | Entire program execution |
| `dynamicValue` | Automatic pointer variable | Its enclosing scope |
| Allocated integer | Dynamic | Until destroyed and deallocated |

Notice something important:

**The pointer and the object it points to can have completely different storage durations.**

This is a major concept for understanding memory management.

---

# 14. Object Memory Layout — Classes, Members and Inheritance 🏛️

Now let's move deeper into OOP.

## 14.1 Ordinary Class Objects

```cpp
class Student {
public:
    int id;
    double marks;
};
```

A `Student` object contains storage for its non-static data members.

Conceptually:

```text
       STUDENT OBJECT
    +------------------+
    | id               |
    +------------------+
    | marks            |
    +------------------+
```

The actual layout may include padding.

## 14.2 Static Data Members

Consider:

```cpp
class Student {
public:
    int id;

    static int totalStudents;
};

int Student::totalStudents = 0;
```

Here:

- `id` belongs to each individual object.
- `totalStudents` is one shared static data member of the class.

Conceptually:

```text
       STUDENT CLASS
              |
       +------+------+
       |             |
       v             v
   OBJECT A       OBJECT B
   +--------+     +--------+
   | id=101 |     | id=102 |
   +--------+     +--------+

          SHARED STATIC MEMBER
          +-------------------+
          | totalStudents = 2 |
          +-------------------+
```

The static member is not stored separately inside every ordinary `Student` object.

## 14.3 Inheritance

Consider:

```cpp
class Person {
public:
    int age;
};

class Student : public Person {
public:
    int rollNumber;
};
```

A `Student` object contains its base-class subobject and its own member.

Conceptually:

```text
       STUDENT OBJECT
    +------------------+
    | Person subobject |
    | age              |
    +------------------+
    | rollNumber       |
    +------------------+
```

The exact layout is implementation-dependent.

## 14.4 Virtual Functions

Consider:

```cpp
class Animal {
public:
    virtual void sound() {
        std::cout << "Animal sound\n";
    }

    int age;
};
```

A class with virtual functions may require implementation-specific runtime metadata to support dynamic dispatch.

Many C++ implementations use a hidden pointer called a **vptr** in polymorphic objects.

That pointer commonly refers to a virtual table, often called a **vtable**.

Conceptually:

```text
        POLYMORPHIC OBJECT
      +--------------------+
      | vptr               |
      +--------------------+
      | age                |
      +--------------------+
               |
               v
          VIRTUAL TABLE
      +--------------------+
      | sound() address    |
      | other virtual funcs|
      +--------------------+
```

Important:

- The C++ standard does not require a particular vptr/vtable implementation.
- These are common implementation techniques.
- Virtual functions do not necessarily mean that every object stores a complete function table.

---

# 15. Memory Layout in Different Programming Languages 🌍

Now we expand beyond C++.

Different languages have different object models and runtime systems.

Understanding these differences is a core requirement of this subject.

## 15.1 C++

C++ provides explicit storage-duration categories and supports manual and automatic resource-management techniques.

Example:

```cpp
#include <memory>

class Student {
public:
    int age = 20;
};

int main() {
    Student localStudent;

    auto dynamicStudent =
        std::make_unique<Student>();

    return 0;
}
```

Conceptually:

- `localStudent` has automatic storage duration.
- `dynamicStudent` is an automatic smart-pointer object.
- The `Student` owned by `dynamicStudent` has dynamic storage duration.
- `std::unique_ptr` manages the dynamically allocated object.

## 15.2 Java

Java applications run on the Java Virtual Machine (JVM).

Objects are commonly allocated in the managed heap.

Example:

```java
class Student {
    int age;
}

public class Main {
    public static void main(String[] args) {
        Student student = new Student();

        student.age = 20;
    }
}
```

Conceptually:

```text
          JVM EXECUTION
                |
                v
          LOCAL REFERENCE
          +-------------+
          | student     |
          +-------------+
                 |
                 v
          MANAGED HEAP
          +-------------+
          | Student     |
          | age = 20    |
          +-------------+
```

The local variable `student` holds a reference to the object.

The object can become eligible for garbage collection when it is no longer reachable, subject to JVM garbage-collection behaviour.

Do not assume that the garbage collector destroys an object immediately when a reference disappears.

## 15.3 Python

Python uses object references and automatic memory management.

Example:

```python
class Student:
    def __init__(self, age):
        self.age = age


student = Student(20)

print(student.age)
```

Conceptually:

```text
        VARIABLE
      +-----------+
      | student   |
      +-----------+
            |
            v
        PYTHON OBJECT
      +-----------+
      | Student   |
      | age = 20  |
      +-----------+
```

In CPython:

- Objects are managed dynamically.
- Reference counting is used.
- Cyclic garbage collection handles certain reference cycles.
- Object allocation and physical memory placement are implementation details.

Python language semantics do not require every implementation to use CPython's exact memory-management strategy.

## 15.4 C#

C# commonly runs on the .NET managed runtime.

Example:

```csharp
class Student
{
    public int Age;
}

class Program
{
    static void Main()
    {
        Student student = new Student();

        student.Age = 20;
    }
}
```

Objects are generally allocated in managed memory and reclaimed by the garbage collector when appropriate.

Value types and reference types have different semantics, but it is incorrect to assume that every value type always lives on the stack.

Storage depends on context and runtime implementation.

## 15.5 JavaScript and TypeScript

JavaScript uses an object-reference model with automatic memory management.

Example:

```javascript
class Student {
    constructor(age) {
        this.age = age;
    }
}

const student = new Student(20);
```

TypeScript:

```typescript
class Student {
    constructor(public age: number) {}
}

const student = new Student(20);
```

TypeScript is compiled to JavaScript.

Its static type system does not create a separate memory-management model.

## 15.6 Kotlin

Kotlin commonly runs on the JVM for Android and server applications.

Example:

```kotlin
class Student(val age: Int)

fun main() {
    val student = Student(20)
}
```

The JVM manages object memory through its runtime.

Kotlin's syntax does not imply that every local variable or object has a particular physical location.

## 15.7 Swift

Swift uses value and reference semantics.

Example:

```swift
class Student {
    var age: Int

    init(age: Int) {
        self.age = age
    }
}

let student = Student(age: 20)
```

Swift commonly manages class instances using Automatic Reference Counting (ARC).

Structs and enums have value semantics, but their physical storage location depends on context and optimisation.

## 15.8 Go

Go provides garbage-collected memory management.

Example:

```go
package main

type Student struct {
    Age int
}

func main() {
    student := Student{Age: 20}

    _ = student
}
```

Go's compiler performs escape analysis to help determine whether values can remain in local storage or need to be allocated elsewhere.

Do not assume that taking an address automatically means an object must be placed on the heap.

## 15.9 Rust

Rust uses ownership and borrowing.

Example:

```rust
struct Student {
    age: u32,
}

fn main() {
    let student = Student { age: 20 };

    println!("{}", student.age);
}
```

Rust's ownership system ensures that values are managed according to defined ownership and borrowing rules.

When an owned value reaches the end of its lifetime, its destructor logic runs as appropriate.

Rust does not require a tracing garbage collector for ordinary ownership management.

---

# 16. Language Comparison Table 🌐

| Feature | C++ | Java | Python | C# | Go | Rust | Swift |
|---|---|---|---|---|---|---|---|
| Manual memory management | Supported | Not ordinary object management | Not ordinary object management | Not ordinary object management | Not ordinary object management | Restricted through safe ownership model | Generally not for ordinary class instances |
| Garbage collection | No general tracing GC required | Yes | CPython uses reference counting and cyclic GC | Yes | Yes | No tracing GC required | ARC for class references |
| Ownership system | Programmable ownership abstractions | Reference-based | Reference-based | Reference-based for classes | Reference-based | Built-in ownership and borrowing | ARC and value/reference semantics |
| Deterministic destruction | Yes, through language lifetime rules | Not guaranteed by GC timing | Not generally guaranteed by GC timing | `IDisposable` for deterministic cleanup | Explicit cleanup patterns | Yes, through ownership and `Drop` | ARC-driven release |
| Dynamic allocation | `new`, allocators, containers | Runtime-managed | Runtime-managed | Runtime-managed | Runtime-managed | `Box`, `Vec` and other abstractions | Runtime-managed |

---

# 17. Object Address and Identity 🔎

Two objects can contain identical values without being the same object.

Example:

```cpp
#include <iostream>

struct Student {
    int age;
};

int main() {
    Student a{20};
    Student b{20};

    std::cout << &a << '\n';
    std::cout << &b << '\n';
}
```

The objects contain equal values:

```text
a.age = 20
b.age = 20
```

But they are separate objects with distinct identities.

Conceptually:

```text
        OBJECT A              OBJECT B
      +----------+          +----------+
      | age = 20 |          | age = 20 |
      +----------+          +----------+
           |                     |
       Address A             Address B
```

This distinction matters when:

- Comparing objects.
- Managing references.
- Copying objects.
- Sharing mutable state.
- Designing ownership relationships.

A value comparison and an identity comparison answer different questions.

---

# 18. Arrays and Contiguous Memory 📦

Arrays are useful for understanding memory layout.

Example:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

For an ordinary C++ array, its elements are contiguous.

Conceptually:

```text
Address       Value
+--------+    +------+
| 1000   | -> | 10   |
+--------+    +------+
| 1004   | -> | 20   |
+--------+    +------+
| 1008   | -> | 30   |
+--------+    +------+
| 1012   | -> | 40   |
+--------+    +------+
| 1016   | -> | 50   |
+--------+    +------+
```

These addresses assume a four-byte `int` and are illustrative.

The address of the first element can be obtained with:

```cpp
std::cout << numbers << '\n';
```

And the address of an element:

```cpp
std::cout << &numbers[2] << '\n';
```

## 18.1 Why Contiguous Memory Matters

Contiguous memory is important for:

- Cache locality.
- Efficient iteration.
- Data structures.
- Numerical computation.
- Performance engineering.

This becomes especially important in systems programming and game development.

---

# 19. Stack Overflow — What Happens When the Stack Runs Out? ⚠️

Consider recursive code:

```cpp
void repeat() {
    repeat();
}

int main() {
    repeat();
}
```

This function never reaches a normal stopping condition.

Each recursive call requires additional call information.

Eventually, the available call-stack resources may be exhausted.

This can cause a stack overflow or another form of program failure.

### Safer Example

```cpp
void repeat(int count) {
    if (count == 0) {
        return;
    }

    repeat(count - 1);
}
```

The base condition stops recursion.

### Engineering Lesson

Recursion requires careful consideration of:

- Base conditions.
- Maximum depth.
- Stack usage.
- Algorithmic complexity.
- Alternative iterative implementations.

---

# 20. Common Memory Mistakes and Their Consequences 🚨

Understanding memory also means learning how programs fail.

## 20.1 Dangling Pointer

A dangling pointer refers to an object whose lifetime has ended.

Incorrect example:

```cpp
int* ptr = new int(10);

delete ptr;

// ptr still contains the old address.
```

The pointer variable still exists, but the allocated integer's lifetime has ended.

Dereferencing `ptr` now causes undefined behaviour.

## 20.2 Memory Leak

A memory leak occurs when dynamically allocated memory remains allocated but the program loses the ability to release it appropriately.

Example:

```cpp
int* ptr = new int(100);

ptr = nullptr;
```

The original allocated integer is no longer reachable through `ptr`.

It has not been deleted.

## 20.3 Returning Address of a Local Variable

Incorrect:

```cpp
int* createNumber() {
    int number = 50;

    return &number;
}
```

The local object `number` has automatic storage duration.

Its lifetime ends when the function returns.

The returned pointer is therefore dangling.

## 20.4 Incorrect Array Deallocation

Incorrect:

```cpp
int* values = new int[10];

delete values;
```

Correct:

```cpp
int* values = new int[10];

delete[] values;
```

The correct deallocation form must match the allocation form.

In production C++, prefer containers such as `std::vector` when appropriate.

## 20.5 Unnecessary Heap Allocation

Not every object needs dynamic allocation.

For example:

```cpp
Student student;
```

may be preferable to:

```cpp
Student* student = new Student();
```

when ordinary local lifetime is sufficient.

Avoid introducing dynamic allocation without a reason.

---

# 21. Mathematical and Logical Foundations 🔢

Memory analysis becomes more precise when we use simple mathematical models.

## 21.1 Memory Size

For a sequence of `n` elements with element size `s`:

```text
Total element storage = n × s
```

Example:

```cpp
int numbers[10];
```

Assume:

```text
sizeof(int) = 4 bytes
```

Then:

```text
Total storage = 10 × 4
              = 40 bytes
```

This calculation describes the array's element storage, not all possible surrounding program memory.

## 21.2 Address Calculation for Array Elements

For a contiguous array, the address of element `i` can be described as:

```text
Address(A[i]) = BaseAddress + i × sizeof(T)
```

Where:

- `BaseAddress` is the address of the first element.
- `i` is the zero-based element index.
- `T` is the element type.

Example:

```text
Base address = 1000
Element size = 4 bytes
Index        = 3

Address(A[3]) = 1000 + (3 × 4)
              = 1012
```

## 21.3 Memory Usage

A simplified model:

```text
Total process memory usage
    ≠
Sum of sizeof() for visible variables
```

Why?

Because process memory can include:

- Executable code.
- Static data.
- Dynamic allocations.
- Thread stacks.
- Shared libraries.
- Runtime metadata.
- Allocator overhead.
- Memory mappings.

`sizeof()` is not a process-memory profiler.

---

# 22. Internal Working — From Declaration to Destruction ⚙️

Let's examine the complete lifecycle of an ordinary local C++ object.

```cpp
#include <iostream>

class Student {
public:
    int age;

    Student(int value) : age(value) {
        std::cout << "Constructed\n";
    }

    ~Student() {
        std::cout << "Destroyed\n";
    }
};

int main() {
    Student student(20);

    std::cout << student.age << '\n';

    return 0;
}
```

Execution:

```text
          PROGRAM START
                |
                v
          ENTER main()
                |
                v
       REACH OBJECT DECLARATION
                |
                v
       STORAGE AVAILABLE
                |
                v
       OBJECT CONSTRUCTION
                |
                v
         OBJECT LIFETIME
                |
                v
         USE OBJECT
                |
                v
          EXIT main()
                |
                v
         OBJECT DESTRUCTION
                |
                v
         STORAGE RELEASE
                |
                v
          PROGRAM END
```

This is the general conceptual lifecycle for this local object.

The exact implementation of storage allocation is not prescribed by the language.

---

# 23. Practical Coding Laboratory 🔬

Theory is nice, but now we need to get our hands dirty. 😎

Create a directory:

```text
module-13-labs/
```

Suggested files:

```text
module-13-labs/
├── 01-memory-addresses.cpp
├── 02-sizeof-explorer.cpp
├── 03-alignment-padding.cpp
├── 04-stack-lifetime.cpp
├── 05-static-storage.cpp
├── 06-dynamic-storage.cpp
├── 07-thread-local-storage.cpp
├── 08-object-layout.cpp
└── README.md
```

## Lab 01 — Memory Address Explorer

**Objective:** Understand addresses and values.

```cpp
#include <iostream>

int main() {
    int age = 20;
    double marks = 91.5;
    char grade = 'A';

    std::cout << "Age value: " << age << '\n';
    std::cout << "Age address: " << &age << '\n';

    std::cout << "Marks value: " << marks << '\n';
    std::cout << "Marks address: " << &marks << '\n';

    std::cout << "Grade value: " << grade << '\n';
    std::cout << "Grade address: "
              << static_cast<const void*>(&grade)
              << '\n';

    return 0;
}
```

**Your task:**

1. Compile and execute the program.
2. Record the addresses.
3. Run it multiple times.
4. Compare the results.
5. Explain why addresses may change.

## Lab 02 — Object Size Explorer

**Objective:** Understand how object size is determined.

```cpp
#include <iostream>

class Student {
public:
    int age;
    double marks;
    char grade;
};

int main() {
    std::cout << "int: "
              << sizeof(int) << '\n';

    std::cout << "double: "
              << sizeof(double) << '\n';

    std::cout << "char: "
              << sizeof(char) << '\n';

    std::cout << "Student: "
              << sizeof(Student) << '\n';

    return 0;
}
```

**Your task:**

1. Record the sizes.
2. Calculate the sum of member sizes.
3. Compare the sum with `sizeof(Student)`.
4. Investigate any difference.
5. Explain alignment and padding.

## Lab 03 — Alignment Experiment

```cpp
#include <iostream>

struct A {
    char x;
    int y;
    char z;
};

struct B {
    int y;
    char x;
    char z;
};

int main() {
    std::cout << "A size: " << sizeof(A) << '\n';
    std::cout << "B size: " << sizeof(B) << '\n';

    std::cout << "A alignment: "
              << alignof(A) << '\n';

    std::cout << "B alignment: "
              << alignof(B) << '\n';
}
```

**Your task:**

Explain why the two structures may have different sizes.

## Lab 04 — Automatic Storage Duration

```cpp
#include <iostream>

void test() {
    int number = 100;

    std::cout << number << '\n';
}

int main() {
    test();

    return 0;
}
```

**Your task:**

Explain when `number` is created and when its lifetime ends.

## Lab 05 — Static Storage Duration

```cpp
#include <iostream>

void counter() {
    static int count = 0;

    count++;

    std::cout << count << '\n';
}

int main() {
    counter();
    counter();
    counter();

    return 0;
}
```

Expected output:

```text
1
2
3
```

**Your task:**

Explain why `count` retains its value between function calls.

## Lab 06 — Dynamic Storage Duration

```cpp
#include <iostream>
#include <memory>

int main() {
    auto number = std::make_unique<int>(100);

    std::cout << *number << '\n';

    return 0;
}
```

**Your task:**

Explain:

- What `make_unique` does.
- What the smart pointer owns.
- Why the allocated object has dynamic storage duration.
- Why explicit `delete` is unnecessary here.

## Lab 07 — Thread-Local Storage

```cpp
#include <iostream>
#include <thread>

thread_local int counter = 0;

void task() {
    counter++;

    std::cout << counter << '\n';
}

int main() {
    std::thread t1(task);
    std::thread t2(task);

    t1.join();
    t2.join();

    return 0;
}
```

**Your task:**

Explain why each thread has an independent `counter`.

The output order is not guaranteed, but each thread's first increment produces `1`.

---

# 24. Problem-Solving and Optimisation 🧠

Memory understanding is not just about avoiding crashes.

It also helps us write efficient programs.

## 24.1 Stack vs Dynamic Allocation Decision

Ask these questions:

1. Does the object need to outlive the current scope?
2. Is its size known at compile time?
3. Does the object need shared ownership?
4. Is dynamic allocation actually required?
5. Can a standard container manage the storage?
6. Can RAII express the resource's lifetime naturally?

Example:

Instead of:

```cpp
int* numbers = new int[100];

delete[] numbers;
```

Prefer:

```cpp
#include <vector>

std::vector<int> numbers(100);
```

The vector manages its storage automatically.

## 24.2 Cache Locality

Processors commonly access memory in cache lines rather than fetching isolated bytes individually.

Programs that access nearby memory locations can often benefit from cache locality.

Example:

```cpp
#include <vector>

std::vector<int> values(1000);

for (int& value : values) {
    value++;
}
```

A vector stores its elements contiguously.

This is useful for sequential traversal.

## 24.3 Avoid Premature Optimisation

Do not rearrange data structures or introduce complicated allocation strategies without measurement.

Professional optimisation follows:

```text
IDENTIFY BOTTLENECK
        |
        v
MEASURE PERFORMANCE
        |
        v
UNDERSTAND MEMORY ACCESS
        |
        v
IMPLEMENT IMPROVEMENT
        |
        v
MEASURE AGAIN
        |
        v
VERIFY CORRECTNESS
```

---

# 25. Requirements and Design Exercise 🏗️

## Exercise ID: STAGE-III-M13-D01

**Title:** Student Memory Inspection System.

### Scenario

A university wants a diagnostic program that demonstrates how student objects are represented and managed in memory.

### Requirements

The system should:

1. Define a `Student` class.
2. Store student ID, age and marks.
3. Create multiple student objects.
4. Print object addresses.
5. Print object sizes.
6. Demonstrate automatic storage duration.
7. Demonstrate static storage duration.
8. Demonstrate dynamic storage duration.
9. Compare object layouts.
10. Document observations.

### Non-Functional Requirements

- Readable code.
- Safe memory management.
- Clear technical documentation.
- Reproducible experiments.
- No unnecessary raw dynamic allocations.

### Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
STUDENT_CLASS.md
MEMORY_LAYOUT_REPORT.md
STORAGE_DURATION_REPORT.md
EXPERIMENT_RESULTS.md
PROJECT_REVIEW.md
```

---

# 26. Professional Software Development Workflow 💼

Memory-related engineering work requires careful observation and documentation.

For every laboratory, follow this workflow:

1. Understand the problem.
2. Identify relevant object types.
3. Predict storage and lifetime behaviour.
4. Implement the experiment.
5. Compile with appropriate warnings.
6. Execute the program.
7. Record observations.
8. Investigate unexpected behaviour.
9. Write automated tests where applicable.
10. Document findings.
11. Commit changes to Git.
12. Review the implementation.

## Suggested Compiler Commands

GCC:

```bash
g++ -std=c++20 -Wall -Wextra -Wpedantic \
    01-memory-addresses.cpp -o memory_lab
```

Clang:

```bash
clang++ -std=c++20 -Wall -Wextra -Wpedantic \
    01-memory-addresses.cpp -o memory_lab
```

Run:

```bash
./memory_lab
```

For Windows PowerShell:

```powershell
.\memory_lab.exe
```

Use a consistent compiler and record its version when comparing experimental results.

---

# 27. Git and GitHub Practice 🌐

Create a feature branch:

```bash
git switch -c stage-iii/module-13-memory-layout
```

After completing a laboratory:

```bash
git add .
git commit -m "Add Module 13 memory layout laboratories"
```

Push:

```bash
git push -u origin stage-iii/module-13-memory-layout
```

### Suggested Commit Structure

```text
feat(module-13): add memory address explorer
feat(module-13): add object size experiments
feat(module-13): demonstrate alignment and padding
feat(module-13): add storage duration examples
docs(module-13): document experimental observations
test(module-13): validate lifecycle examples
```

### Professional Documentation

Every experiment should explain:

- Objective.
- Environment.
- Compiler or interpreter version.
- Source code.
- Expected behaviour.
- Actual behaviour.
- Observations.
- Technical explanation.
- Limitations.

---

# 28. Testing and Quality Assurance 🧪

A memory-related program must be tested for more than its output.

Consider:

| Test Category | What to Verify |
|---|---|
| Functional | Does the program produce expected results? |
| Lifecycle | Are objects created and destroyed correctly? |
| Memory Safety | Is there invalid memory access? |
| Resource Safety | Are allocated resources released? |
| Portability | Does the behaviour match documented language guarantees? |
| Performance | Are unnecessary allocations avoided? |

### Example: AddressSanitizer

Compile suitable C++ experiments using:

```bash
g++ -std=c++20 -g -O1 \
    -fsanitize=address \
    -fno-omit-frame-pointer \
    example.cpp -o example
```

Run:

```bash
./example
```

AddressSanitizer can detect several classes of memory errors, including certain use-after-free and out-of-bounds accesses.

It is a debugging tool, not a mathematical proof that the program is memory-safe.

---

# 29. Debugging and Code Review 🔍

When reviewing code, ask:

### Object Representation

- Are the object members understood?
- Is padding being considered where relevant?
- Is object size being measured correctly?

### Storage Duration

- Is the storage duration appropriate?
- Does an object outlive the scope where it is used?
- Are references valid?

### Memory Safety

- Can a pointer become dangling?
- Can an allocation leak?
- Is ownership clear?
- Is deallocation correct?

### Portability

- Does the implementation depend on compiler-specific behaviour?
- Are assumptions about stack and heap actually guaranteed?
- Are alignment assumptions valid on the target platform?

### Example Code Review Finding

```cpp
int* createValue() {
    int* value = new int(100);

    return value;
}
```

Possible review:

- The function transfers a raw pointer to the caller.
- Ownership is not expressed in the function's type.
- The caller must know that it is responsible for deletion.
- A smart pointer would communicate ownership more clearly.

Improved:

```cpp
#include <memory>

std::unique_ptr<int> createValue() {
    return std::make_unique<int>(100);
}
```

The return type expresses exclusive ownership.

---

# 30. Industry Applications 🌍

Understanding object memory and storage duration is useful across multiple engineering fields.

| Domain | Application |
|---|---|
| Operating Systems | Process address spaces and memory management |
| Linux Systems Programming | Allocation, pointers and resource lifetimes |
| Android Development | JVM/ART memory management |
| Android Native Development | C++, JNI and native memory |
| Game Engines | Object allocation and performance |
| Database Systems | Buffer management and resource lifecycles |
| Embedded Systems | Memory-constrained applications |
| Compiler Engineering | Object representation and runtime implementation |
| High-Performance Computing | Cache locality and memory access patterns |
| Backend Engineering | Request-scoped objects and resource lifetimes |

For Android engineering, pay special attention to the distinction between managed JVM/ART objects and native allocations in C/C++.

They belong to different memory-management systems and require different debugging approaches.

---

# 31. Advanced Engineering Concepts 🚀

The following topics extend the core understanding.

## 31.1 Virtual Memory

Modern operating systems commonly provide each process with a virtual address space.

A process works with virtual addresses that are translated by hardware and operating-system mechanisms to physical memory locations or other backing storage.

Conceptually:

```text
       PROCESS
          |
          v
    VIRTUAL ADDRESS
          |
          v
   ADDRESS TRANSLATION
          |
          v
   PHYSICAL MEMORY
```

Benefits include:

- Process isolation.
- Memory protection.
- Flexible memory mapping.
- Support for demand paging.
- Efficient sharing mechanisms.

A pointer generally represents an address in the process's virtual address space, not a direct physical RAM address.

## 31.2 Address Space Layout Randomization

ASLR is a security technique that randomises certain memory-region locations.

It makes some memory-address prediction attacks harder.

This is one reason the same program may display different addresses across executions.

## 31.3 Memory Alignment

Alignment requirements apply to many types and affect valid object placement.

C++ provides:

```cpp
alignof(Type)
```

to inspect a type's alignment requirement.

It also provides alignment-related facilities such as `alignas`.

Example:

```cpp
struct alignas(16) Data {
    int value;
};
```

This requests an alignment of at least 16 bytes for the type, subject to language and implementation constraints.

## 31.4 Placement New

C++ supports constructing objects in storage that has already been obtained.

Example:

```cpp
#include <new>
#include <iostream>

struct Student {
    int age;

    Student(int value) : age(value) {}
};

int main() {
    alignas(Student) unsigned char buffer[sizeof(Student)];

    Student* student =
        new (buffer) Student(20);

    std::cout << student->age << '\n';

    student->~Student();

    return 0;
}
```

This is an advanced technique.

The programmer is responsible for providing suitable storage, ensuring correct alignment, managing object lifetime and handling destruction appropriately.

Do not use placement new casually when ordinary objects or standard containers solve the problem.

## 31.5 Escape Analysis

Some compilers analyse whether a value's lifetime or references require storage to escape a particular scope.

Go provides a useful example of compiler escape analysis.

This can influence whether an object is allocated on the heap or can remain in local storage.

It demonstrates why source-level assumptions about stack and heap are not always reliable.

## 31.6 Object Optimisation

Compilers may optimise storage and object operations while preserving the observable behaviour required by the language.

Examples include:

- Register allocation.
- Function inlining.
- Dead-store elimination.
- Copy elision.
- Scalar replacement.
- Allocation elimination where permitted.

Therefore, the source code's apparent object layout does not always correspond directly to physical runtime storage.

---

# 32. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Fundamentals

1. What is computer memory?
2. What is RAM?
3. What is a memory address?
4. What is a byte?
5. Explain object representation.

### T2 — Object Layout

6. What does `sizeof` return?
7. What is memory alignment?
8. What is padding?
9. Why may two structures with identical members have different sizes?
10. What is the purpose of a vtable in common C++ implementations?

### T3 — Storage Duration

11. Define automatic storage duration.
12. Define static storage duration.
13. What is thread storage duration?
14. Explain dynamic storage duration.
15. Differentiate scope, storage duration and object lifetime.

### T4 — Memory Models

16. Explain stack and heap.
17. Why is the statement "every local variable is always on the stack" inaccurate?
18. Explain how Java manages ordinary objects.
19. Explain reference counting in CPython.
20. Compare Rust ownership with garbage collection.

### T5 — Practical Engineering

21. What is a dangling pointer?
22. What is a memory leak?
23. Why can returning a pointer to a local variable be unsafe?
24. Why is `std::vector` often preferable to manually allocated arrays?
25. What is AddressSanitizer?

## Professional Assessment

1. Inspect an unfamiliar class and identify its data members.
2. Explain its likely object representation.
3. Identify its storage-duration requirements.
4. Document its lifecycle.
5. Detect unsafe pointer usage.
6. Recommend appropriate ownership abstractions.
7. Write a reproducible memory experiment.
8. Review another developer's memory-management implementation.

---

# 33. Mastery and Progress Tracker 📈

| Competency | Status |
|---|---|
| Understand RAM and memory hierarchy | ⬜ |
| Understand memory addresses | ⬜ |
| Understand binary representation | ⬜ |
| Understand object representation | ⬜ |
| Understand `sizeof` | ⬜ |
| Understand alignment and padding | ⬜ |
| Understand stack and heap concepts | ⬜ |
| Understand automatic storage duration | ⬜ |
| Understand static storage duration | ⬜ |
| Understand thread storage duration | ⬜ |
| Understand dynamic storage duration | ⬜ |
| Differentiate scope and lifetime | ⬜ |
| Compare multi-language memory models | ⬜ |
| Complete practical laboratories | ⬜ |
| Complete engineering exercise | ⬜ |
| Complete technical assessment | ⬜ |
| Complete professional assessment | ⬜ |

### Mastery Levels

- **L0:** Not Started.
- **L1:** Concepts Understood.
- **L2:** Implementation Completed.
- **L3:** Standard Problems Solved.
- **L4:** Unfamiliar Problems Solved.
- **L5:** Advanced Mastery Demonstrated.

---

# 34. Module Completion Criteria 🏆

You can consider Module 13 complete when you can independently:

- Explain how computer memory supports program execution.
- Explain addresses, bytes and object representation.
- Inspect variable and object addresses.
- Use `sizeof` and `alignof`.
- Explain alignment and padding.
- Understand the conceptual difference between stack and heap.
- Explain all four major C++ storage-duration categories.
- Differentiate scope, storage duration and object lifetime.
- Explain how static data members differ from instance members.
- Compare object-memory approaches across multiple languages.
- Identify basic memory-management errors.
- Use compiler diagnostics and memory-analysis tools.
- Complete the Student Memory Inspection System.
- Explain your observations without relying on memorised definitions.

**Important:** Reading this module is the beginning of mastery, not proof of it. Practical implementation and explanation are required.

---

# 35. Final Mental Model 🧠

Let's connect everything.

A program creates and manipulates objects.

Those objects have representations.

Their storage follows particular rules.

Their lifetimes determine when they exist.

Their references allow other parts of the program to access them.

Their storage and lifetime must be managed correctly.

```text
               PROGRAM
                  |
                  v
             CREATE OBJECT
                  |
                  v
           OBTAIN STORAGE
                  |
                  v
          OBJECT REPRESENTATION
                  |
                  v
           OBJECT LIFETIME
                  |
          +-------+-------+
          |       |       |
          v       v       v
        ACCESS  MODIFY   REFERENCE
          |       |       |
          +-------+-------+
                  |
                  v
          END OBJECT LIFETIME
                  |
                  v
           RELEASE STORAGE
```

Remember these five questions whenever you inspect an object:

1. **What is the object?** — Type and representation.
2. **Where does it live?** — Storage and memory model.
3. **How long does it live?** — Object lifetime.
4. **Who can access it?** — References and ownership.
5. **What happens when it ends?** — Destruction and storage reclamation.

If you can answer these questions, you are beginning to think like a systems engineer rather than simply writing code. 🛡️

---

# 36. Next Module Preview 🚀

## Module 14 — Copying, Assignment and Object Cloning

Now that we understand where objects live, we are ready for the next interesting question:

**What happens when we copy an object?** 🤔

For example:

```cpp
Student first;

Student second = first;
```

Does the computer create a completely independent object?

Does it copy only the values?

What happens if the object contains pointers?

Why does C++ have copy constructors and copy assignment operators?

How do Java, Python, JavaScript and Rust approach copying differently?

We will investigate all of these questions in Module 14.

---

## Module 13 Status 🎓

| Property | Status |
|---|---|
| Module Architecture | Defined |
| Conceptual Foundations | Covered |
| Object Memory Layout | Covered |
| Stack and Heap | Covered |
| Storage Duration | Covered |
| Multi-Language Comparison | Covered |
| Practical Laboratories | Defined |
| Engineering Exercise | Defined |
| Professional Workflow | Defined |
| Assessments | Defined |
| Practical Mastery | Pending |

**Module 13 — Object Memory Layout and Storage Duration: Documentation Complete.** 📘

**Next:** Module 14 — Copying, Assignment and Object Cloning. 🚀
