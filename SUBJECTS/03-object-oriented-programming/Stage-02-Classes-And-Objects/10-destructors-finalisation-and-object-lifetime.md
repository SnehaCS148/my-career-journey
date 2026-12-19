# Module 10 — Destructors, Finalisation and Object Lifetime

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage II:** Classes and Objects  
> **Module:** 10 of 48  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Focus:** Destructors, Finalisation, Object Lifetime, Resource Cleanup and Lifecycle Management  
> **Professional Focus:** Reliable Resource Management and Lifecycle-Safe Software Engineering

---

# 1. Module Introduction 🎯

## 1.1 Welcome to Module 10!

Imagine you open an application on your laptop. 💻

The application creates several objects:

- A user object.
- A database connection.
- A file handler.
- A network connection.
- A temporary data buffer.

Everything works perfectly.

Now you close the application.

What happens to those objects?

What happens to the memory they occupied?

What happens to the files they opened?

What happens to their network connections?

Who releases the resources?

If resources are not managed correctly, software can experience:

- Memory leaks.
- File descriptor leaks.
- Unreleased locks.
- Resource exhaustion.
- Unexpected application behaviour.
- Performance degradation.

This is why understanding object lifetime and cleanup is essential.

## 1.2 The Life Cycle of an Object

Think about a human life. 👶

```text
              BIRTH
                |
                v
             CHILDHOOD
                |
                v
             ADULTHOOD
                |
                v
              OLD AGE
                |
                v
               END
```

Objects also have a lifecycle.

```text
             OBJECT LIFECYCLE
                    |
                    v
               CREATION
                    |
                    v
             INITIALISATION
                    |
                    v
              ACTIVE LIFE
                    |
                    v
             CLEANUP PHASE
                    |
                    v
              DESTRUCTION
```

This is a conceptual model.

Different programming languages distinguish object destruction, memory reclamation and resource cleanup differently.

## 1.3 Learning Objectives

By the end of this module, you should be able to:

1. Define object lifetime.
2. Understand object construction and destruction.
3. Understand destructors in C++.
4. Understand constructor and destructor execution order.
5. Understand automatic and dynamic object lifetimes.
6. Understand stack and heap memory at a conceptual level.
7. Understand resource management.
8. Understand RAII.
9. Understand deterministic cleanup.
10. Understand garbage collection.
11. Understand finalisation and its limitations.
12. Understand reference counting.
13. Understand cyclic references.
14. Understand object reachability.
15. Understand Python's `__del__()`.
16. Understand Java garbage collection.
17. Understand C# finalizers and `IDisposable`.
18. Understand JavaScript garbage collection.
19. Understand Rust ownership and `Drop`.
20. Understand Go garbage collection and finalizers.
21. Identify memory and resource leaks.
22. Design lifecycle-safe components.
23. Implement and test resource cleanup.
24. Compare memory management across programming languages.

---

# 2. Prerequisites and Knowledge Connections 🧩

Before starting, revise Modules 07, 08 and 09.

| Previous Concept | Connection to Module 10 |
|---|---|
| Class | Defines the object type |
| Object | Has a lifecycle |
| Attributes | Occupy storage and maintain state |
| Methods | Operate during the object's lifetime |
| Encapsulation | Controls object state |
| Constructors | Establish initial state |
| Initialisation | Prepares an object for use |
| Object Creation | Begins the object's lifetime |

### Quick Revision

In Module 09, we studied:

```cpp
Student s1("Aman", 20);
```

This creates and initialises an object.

Now imagine the object has finished its work.

How does C++ perform object destruction?

We will answer that question step by step.

---

# 3. Real-World Problem and Industry Context 🌍

## 3.1 The Application That Never Cleans Up

Imagine a server handling thousands of requests.

Each request creates:

- Temporary objects.
- File handles.
- Database connections.
- Network resources.
- Memory buffers.

Suppose the server continuously creates resources but never releases them.

What happens?

```text
                 SERVER
                   |
           +-------+-------+
           |       |       |
           v       v       v
         Request Request Request
           1       2       3
           |       |       |
           v       v       v
         Memory  Memory  Memory
         Handle  Handle  Handle
           |       |       |
           +-------+-------+
                   |
                   v
          RESOURCES NOT RELEASED
                   |
                   v
             RESOURCE GROWTH
                   |
                   v
          PERFORMANCE DEGRADATION
                   |
                   v
              SERVER FAILURE
```

This is one reason lifecycle management matters.

## 3.2 Memory Is Not the Only Resource

A common beginner mistake is thinking:

> Object destruction only means deleting memory.

Not quite.

Objects may own or manage resources such as:

| Resource | Required Cleanup |
|---|---|
| Dynamic memory | Release memory ownership |
| File | Close the file |
| Network socket | Close or release connection |
| Database connection | Return or close connection |
| Mutex | Release lock when appropriate |
| Temporary file | Remove when appropriate |
| Operating-system handle | Release handle |
| GPU resource | Release according to the API's rules |

Memory management and resource management are related, but they are not identical.

## 3.3 Industry Applications

| Industry | Lifecycle Management Example |
|---|---|
| Operating Systems | Kernel resources and handles |
| Android | Activity and component lifecycles |
| Banking | Database and transaction resources |
| Web Servers | Connections and request resources |
| Game Development | Textures, buffers and game entities |
| AI Systems | GPU memory and model resources |
| Networking | Socket and connection management |
| Database Systems | Transactions and connection pools |

---

# 4. What Is Object Lifetime? 🧠

## 4.1 Definition

Object lifetime is the period during which an object exists as a valid object according to the programming language's rules.

Different languages define object lifetime differently.

For example:

- C++ has detailed object lifetime rules.
- Java manages ordinary object memory through garbage collection.
- Python manages objects through its memory-management system.
- Rust uses ownership and deterministic destruction.
- Go uses garbage collection for ordinary heap objects.

## 4.2 A Simple Example

```cpp
int main() {
    Student s1("Aman", 20);

    // Object is alive here.

    return 0;
}
```

In this example, `s1` is an automatic local object.

Its lifetime ends when execution leaves the scope containing its declaration, subject to the language's object lifetime rules.

## 4.3 Lifetime Visualisation

```text
TIME ---------------------------------------------------->

       Object Creation                 Object Destruction
              |                               |
              v                               v
        +-----------------------------------------+
        |                                         |
        |              OBJECT ALIVE               |
        |                                         |
        +-----------------------------------------+
```

The period between creation and destruction represents the object's lifetime.

## 4.4 Object Lifetime vs Memory Allocation

These concepts are not interchangeable.

- Memory allocation obtains storage.
- Object construction establishes an object in that storage.
- Object lifetime describes the period in which the object exists.
- Object destruction ends the object's lifetime where the language defines such an operation.
- Storage deallocation releases the underlying storage.

In C++, these stages can be distinct.

This distinction becomes especially important in placement construction and manual memory management.

---

# 5. What Is a Destructor? ♻️

## 5.1 Definition

A destructor is a special C++ member function invoked when an object's lifetime ends through normal destruction.

Its main purpose is to perform necessary cleanup associated with the object.

Example:

```cpp
class Student {
public:
    Student() {
        cout << "Object created\n";
    }

    ~Student() {
        cout << "Object destroyed\n";
    }
};
```

Usage:

```cpp
int main() {
    Student s1;
}
```

Conceptual output:

```text
Object created
Object destroyed
```

## 5.2 Destructor Syntax

In C++:

```cpp
~ClassName()
```

Example:

```cpp
~Student() {
    // Cleanup operations
}
```

The destructor:

- Has the class name preceded by `~`.
- Has no return type.
- Takes no parameters.
- Cannot be overloaded.
- Is called during object destruction.
- May be declared virtual.
- Cannot be static.

## 5.3 Constructor vs Destructor

| Constructor | Destructor |
|---|---|
| Initialises an object | Performs object cleanup |
| Same name as class | Class name preceded by `~` |
| Can accept parameters | Takes no parameters |
| Can be overloaded | Cannot be overloaded |
| Runs during construction | Runs during destruction |
| Establishes initial state | Handles cleanup responsibilities |

### Visualisation

```text
                 OBJECT
                   |
          +--------+--------+
          |                 |
          v                 v
      CONSTRUCTOR        DESTRUCTOR
          |                 |
          v                 v
      INITIALISE          CLEANUP
          |                 |
          v                 v
       OBJECT READY     OBJECT ENDING
```

---

# 6. Understanding C++ Object Destruction 💻

## 6.1 Automatic Objects

Consider:

```cpp
#include <iostream>
using namespace std;

class Demo {
public:
    Demo() {
        cout << "Constructor called\n";
    }

    ~Demo() {
        cout << "Destructor called\n";
    }
};

int main() {
    Demo obj;

    cout << "Inside main\n";

    return 0;
}
```

Output:

```text
Constructor called
Inside main
Destructor called
```

Why?

Because `obj` has automatic storage duration.

Its destructor is invoked when its lifetime ends as execution leaves the scope.

## 6.2 Multiple Objects

Consider:

```cpp
int main() {
    Demo a;
    Demo b;
    Demo c;
}
```

Output:

```text
Constructor called
Constructor called
Constructor called
Destructor called
Destructor called
Destructor called
```

The construction order is:

```text
a → b → c
```

The destruction order is:

```text
c → b → a
```

For ordinary automatic objects in the same scope, destruction happens in reverse order of completed construction.

### Memory Trick 🧠

**Last In, First Out (LIFO).**

Think about a stack of plates. 🍽️

The last plate placed on top is the first plate removed.

C++ local object destruction commonly follows the same reverse-order principle.

---

# 7. Destructor Execution Order in Inheritance

Inheritance introduces another important lifecycle rule.

Consider:

```cpp
#include <iostream>
using namespace std;

class Base {
public:
    Base() {
        cout << "Base constructor\n";
    }

    ~Base() {
        cout << "Base destructor\n";
    }
};

class Derived : public Base {
public:
    Derived() {
        cout << "Derived constructor\n";
    }

    ~Derived() {
        cout << "Derived destructor\n";
    }
};

int main() {
    Derived obj;
}
```

Output:

```text
Base constructor
Derived constructor
Derived destructor
Base destructor
```

## 7.1 Why This Order?

During construction:

1. Base-class subobject is constructed.
2. Derived-class members are initialised.
3. Derived constructor body executes.

During destruction:

1. Derived destructor body executes.
2. Derived members are destroyed.
3. Base-class subobject is destroyed.

### Visualisation

```text
              CONSTRUCTION
                    |
                    v
              BASE CONSTRUCTOR
                    |
                    v
             DERIVED CONSTRUCTOR
                    |
                    v
                OBJECT READY
                    |
                    v
              DERIVED DESTRUCTOR
                    |
                    v
               BASE DESTRUCTOR
                    |
                    v
                OBJECT ENDED
```

This reverse order ensures that the derived portion can clean up while its base portion still exists.

---

# 8. Virtual Destructors in C++ ⚠️

This is an important C++ engineering topic.

## 8.1 The Problem

Consider:

```cpp
class Base {
public:
    ~Base() {
        cout << "Base destroyed\n";
    }
};

class Derived : public Base {
public:
    ~Derived() {
        cout << "Derived destroyed\n";
    }
};
```

Now:

```cpp
Base* ptr = new Derived();

delete ptr;
```

If the static type of the pointer is `Base*`, but it points to a `Derived` object, deleting it through the base pointer without a virtual base destructor causes undefined behaviour.

This is a serious problem.

## 8.2 The Solution

Declare the base destructor virtual.

```cpp
class Base {
public:
    virtual ~Base() {
        cout << "Base destroyed\n";
    }
};

class Derived : public Base {
public:
    ~Derived() override {
        cout << "Derived destroyed\n";
    }
};
```

Now:

```cpp
Base* ptr = new Derived();

delete ptr;
```

The derived object is destroyed correctly through the virtual destructor mechanism.

Conceptual output:

```text
Derived destroyed
Base destroyed
```

## 8.3 Engineering Rule

If a class is intended to be used as a polymorphic base class and objects may be deleted through base pointers, its destructor should normally be virtual.

Alternatively, a class can be designed so that deletion through a base pointer is prohibited.

Do not automatically make every destructor virtual. Virtual functions have design and implementation implications.

---

# 9. Stack and Heap Memory: Understanding Where Objects Live 🧱

We need to understand two common memory-allocation concepts.

## 9.1 Stack Memory

The stack is commonly used for function-call information and automatic storage.

Example:

```cpp
int main() {
    int age = 20;
    Student s1;
}
```

The local variables in this example have automatic storage duration.

It is common to describe such objects as stack allocated, although the C++ language specifies storage duration rather than requiring a physical stack implementation.

## 9.2 Heap Memory

Dynamic storage is commonly allocated from an area called the heap or free store.

Example:

```cpp
Student* ptr = new Student();
```

The object is dynamically allocated.

It does not automatically get destroyed merely because the pointer variable goes out of scope.

Manual ownership management or an appropriate smart pointer is required.

## 9.3 Visualisation

```text
               PROCESS MEMORY
                      |
          +-----------+-----------+
          |                       |
          v                       v
       STACK                  HEAP / FREE STORE
          |                       |
     Local Objects           Dynamic Objects
          |                       |
     Scope-Based             Ownership-Based
      Lifetime                Lifetime
```

This is a simplified conceptual diagram.

Actual memory layout is implementation-dependent.

## 9.4 Automatic vs Dynamic Objects

| Automatic Object | Dynamically Allocated Object |
|---|---|
| Lifetime associated with automatic storage rules | Lifetime controlled by dynamic object management |
| Commonly created as local variables | Commonly created with `new` in C++ |
| Normally destroyed when scope exits | Must be destroyed through the appropriate ownership mechanism |
| No manual `delete` required | Raw `new` generally requires matching `delete` |

---

# 10. Dynamic Object Destruction in C++

## 10.1 Using `new` and `delete`

Example:

```cpp
#include <iostream>
using namespace std;

class Demo {
public:
    Demo() {
        cout << "Created\n";
    }

    ~Demo() {
        cout << "Destroyed\n";
    }
};

int main() {
    Demo* ptr = new Demo();

    delete ptr;

    return 0;
}
```

Output:

```text
Created
Destroyed
```

Here:

1. `new` allocates storage and constructs the object.
2. `delete` invokes the destructor and deallocates the storage.

## 10.2 What Happens If We Forget `delete`?

```cpp
int main() {
    Demo* ptr = new Demo();

    return 0;
}
```

The pointer variable goes out of scope.

However, the dynamically allocated object has not been destroyed.

Its allocation is leaked.

This is a memory leak.

## 10.3 Important Distinction

A pointer is not the dynamically allocated object.

```text
          POINTER VARIABLE
                 |
                 |
                 v
          DYNAMIC OBJECT
```

Destroying or losing the pointer does not automatically destroy the object.

---

# 11. Memory Leaks 🧯

## 11.1 What Is a Memory Leak?

A memory leak occurs when dynamically allocated memory is no longer properly managed or released while the program continues running.

Example:

```cpp
void createObject() {
    int* ptr = new int(100);
}
```

When the function returns:

- `ptr` disappears.
- The dynamically allocated integer remains.
- The program has lost the pointer needed to release the allocation.

This is a memory leak.

## 11.2 Visualisation

```text
             MEMORY ALLOCATION
                    |
                    v
              DYNAMIC MEMORY
                    |
                    v
              POINTER LOST
                    |
                    v
          NO ACCESSIBLE OWNER
                    |
                    v
               MEMORY LEAK
```

## 11.3 Why Are Memory Leaks Dangerous?

- Memory usage can increase over time.
- Long-running services may run out of memory.
- Applications may become unstable.
- Resource availability decreases.
- Performance may degrade.

A short-running program may terminate before a small leak becomes noticeable.

That does not make the design correct.

---

# 12. RAII — Resource Acquisition Is Initialisation 🔐

This is one of the most important concepts in modern C++.

## 12.1 What Is RAII?

RAII stands for:

**Resource Acquisition Is Initialisation.**

It is a C++ programming idiom that ties resource ownership to object lifetime.

The idea is:

- Acquire a resource during object construction.
- Release the resource automatically when the owning object is destroyed.

## 12.2 Everyday Analogy

Imagine borrowing a library book. 📚

You receive the book when you register the borrowing operation.

You are responsible for returning it.

A resource-owning object can behave similarly:

```text
              OBJECT CREATED
                    |
                    v
             RESOURCE ACQUIRED
                    |
                    v
               RESOURCE USED
                    |
                    v
              OBJECT DESTROYED
                    |
                    v
             RESOURCE RELEASED
```

## 12.3 File Example

A C++ file stream:

```cpp
#include <fstream>
using namespace std;

int main() {
    {
        ofstream file("example.txt");

        file << "Hello World";
    }

    return 0;
}
```

When `file` goes out of scope, its destructor performs the stream's cleanup.

The stream object manages the associated file resource.

## 12.4 Why RAII Is Powerful

It provides:

- Automatic cleanup.
- Scope-based resource management.
- Better exception safety.
- Reduced manual cleanup.
- More predictable resource ownership.

## 12.5 RAII and Exceptions

Imagine an exception occurs while a function is running.

With manual cleanup, a developer might accidentally skip a cleanup statement.

With RAII, fully constructed local resource-owning objects are destroyed during stack unwinding.

This helps ensure cleanup even when an exception interrupts normal execution.

---

# 13. Smart Pointers and Automatic Ownership in C++ 🧠

Modern C++ provides smart pointers to manage dynamically allocated objects.

## 13.1 `unique_ptr`

A `unique_ptr` represents exclusive ownership.

Example:

```cpp
#include <iostream>
#include <memory>
using namespace std;

class Demo {
public:
    Demo() {
        cout << "Created\n";
    }

    ~Demo() {
        cout << "Destroyed\n";
    }
};

int main() {
    auto ptr = make_unique<Demo>();

    return 0;
}
```

The object is destroyed automatically when `ptr` leaves its scope.

## 13.2 `shared_ptr`

A `shared_ptr` supports shared ownership through reference counting.

Example:

```cpp
#include <memory>
using namespace std;

int main() {
    auto first = make_shared<int>(100);

    {
        auto second = first;
    }

    return 0;
}
```

The managed object remains alive while at least one owning `shared_ptr` remains.

When the last owning `shared_ptr` is destroyed, the managed object is destroyed.

## 13.3 `weak_ptr`

A `weak_ptr` observes an object managed by `shared_ptr` without increasing its strong ownership count.

It is useful for breaking ownership cycles.

### Comparison

| Smart Pointer | Ownership Model |
|---|---|
| `unique_ptr` | Exclusive ownership |
| `shared_ptr` | Shared ownership |
| `weak_ptr` | Non-owning observation of shared ownership |

These mechanisms will be explored more deeply in Module 18.

---

# 14. Garbage Collection — Automatic Memory Reclamation 🗑️

Now let's move beyond C++.

Some languages use garbage collection to automatically reclaim memory associated with objects that are no longer needed.

## 14.1 What Is Garbage Collection?

Garbage collection is an automatic memory-management process that identifies memory associated with objects that are no longer considered live or reachable according to the runtime's rules and reclaims it.

Imagine your room.

You have:

- Useful books.
- Old papers.
- Broken items.
- Things you no longer need.

Garbage collection is conceptually like identifying unused objects and reclaiming their storage.

## 14.2 Visualisation

```text
              MEMORY
                |
        +-------+-------+
        |       |       |
        v       v       v
      Object  Object  Object
        A       B       C
        |       |       |
        v       v       v
      Used    Unused   Used
                |
                v
         GARBAGE COLLECTOR
                |
                v
        RECLAIM UNREACHABLE
              MEMORY
```

This is a simplified reachability model.

Actual garbage collectors use different algorithms and may include additional mechanisms.

## 14.3 Languages Using Garbage Collection

Examples include:

- Java.
- C#.
- Python implementations such as CPython.
- JavaScript runtimes.
- Go.

However, garbage collection does not mean that every resource is automatically cleaned up at the exact moment an object becomes unreachable.

Memory reclamation and resource cleanup are different concerns.

---

# 15. Reference Counting

## 15.1 What Is Reference Counting?

Reference counting is a memory-management technique that tracks how many references or ownership references point to an object.

When the count reaches zero, the object may be reclaimed immediately under that system's rules.

## 15.2 Example

Imagine three variables referencing one object.

```text
            OBJECT
               ^
          +----+----+
          |    |    |
          A    B    C
```

Reference count:

```text
3
```

Now remove reference `C`.

```text
            OBJECT
               ^
          +----+----+
          |         |
          A         B
```

Reference count:

```text
2
```

Remove `A`.

```text
            OBJECT
               ^
               |
               B
```

Reference count:

```text
1
```

Remove `B`.

```text
            OBJECT
               |
               v
        REFERENCE COUNT = 0
               |
               v
          RECLAIM OBJECT
```

## 15.3 Python and Reference Counting

CPython primarily uses reference counting and supplements it with cyclic garbage collection.

This is an implementation detail of CPython, not a universal guarantee of every Python implementation.

## 15.4 Reference Counting Limitation: Cycles

Consider:

```text
       OBJECT A --------> OBJECT B
          ^                  |
          |                  |
          +------------------+
```

Object A references B.

Object B references A.

Even if nothing outside the pair can reach either object, their reference counts may remain above zero.

A pure reference-counting system would not reclaim this cycle.

CPython's cyclic garbage collector helps detect and reclaim certain unreachable reference cycles.

---

# 16. Java Garbage Collection ☕

Java uses garbage collection for ordinary object memory management.

Example:

```java
class Student {
    String name;

    Student(String name) {
        this.name = name;
    }
}

public class Main {
    public static void main(String[] args) {
        Student s1 = new Student("Aman");

        s1 = null;
    }
}
```

The object may become eligible for garbage collection after no live references can reach it.

Important:

Setting `s1` to `null` does not immediately destroy the object.

It only removes that reference.

## 16.1 Reachability

Garbage collectors commonly reason about which objects are reachable from a set of roots.

Roots may include:

- Active thread stacks.
- Static references.
- Runtime-managed references.
- Other implementation-specific roots.

Conceptual model:

```text
              GC ROOTS
                  |
                  v
              OBJECT A
                  |
                  v
              OBJECT B

              OBJECT C
                  |
             UNREACHABLE
```

Objects that cannot be reached from the relevant roots may become eligible for reclamation.

## 16.2 Does Java Have Destructors?

Java does not provide C++-style deterministic destructors for ordinary objects.

Java historically had finalization through `finalize()`, but it is deprecated and should not be used for resource management.

For resources such as files, Java provides explicit cleanup mechanisms such as:

- `AutoCloseable`.
- `Closeable`.
- Try-with-resources.

Example:

```java
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class Main {
    public static void main(String[] args) throws IOException {
        try (BufferedReader reader =
                 new BufferedReader(new FileReader("example.txt"))) {

            System.out.println(reader.readLine());
        }
    }
}
```

The resource is closed when execution leaves the try-with-resources statement.

This is deterministic resource cleanup.

---

# 17. Python Object Lifetime 🐍

Python provides automatic memory management.

Important mechanisms include:

- Reference counting in CPython.
- Cyclic garbage collection in CPython.
- Object finalisation hooks through `__del__()`.

## 17.1 The `__del__()` Method

Python classes may define:

```python
class Student:
    def __init__(self, name):
        self.name = name

    def __del__(self):
        print("Finalizer called")
```

However, `__del__()` is not equivalent to a deterministic C++ destructor.

Its execution timing is not generally guaranteed.

It may also complicate object finalisation, particularly with reference cycles and interpreter shutdown.

Do not rely on it to close critical resources.

## 17.2 Better Python Resource Management

Use context managers.

Example:

```python
with open("example.txt", "w") as file:
    file.write("Hello World")
```

When the `with` block exits, the file is closed.

The cleanup occurs even when an exception interrupts the block, subject to the context manager's implementation.

## 17.3 Context Manager Implementation

```python
class Resource:
    def __enter__(self):
        print("Resource acquired")
        return self

    def __exit__(self, exc_type, exc_value, traceback):
        print("Resource released")
        return False


with Resource():
    print("Using resource")
```

Output:

```text
Resource acquired
Using resource
Resource released
```

`__exit__()` participates in the context manager protocol.

It is not the same as `__del__()`.

---

# 18. C# Finalizers and IDisposable

C# uses garbage collection for managed memory.

However, some resources need explicit cleanup.

## 18.1 Finalizers

C# supports finalizer syntax:

```csharp
class Resource {
    ~Resource() {
        Console.WriteLine("Finalizer executed");
    }
}
```

A finalizer is executed by the garbage collector's finalisation mechanism, not deterministically when the object goes out of scope.

It should not be treated as an ordinary C++ destructor.

## 18.2 IDisposable

C# provides `IDisposable` for deterministic cleanup.

Example:

```csharp
using System;

class Resource : IDisposable {
    public void Dispose() {
        Console.WriteLine("Resource released");
    }
}
```

Usage:

```csharp
using (Resource resource = new Resource()) {
    Console.WriteLine("Using resource");
}
```

The `using` statement ensures that `Dispose()` is called when control leaves the block.

Modern C# also supports the concise `using var` form.

## 18.3 Why Both Mechanisms Exist

- Garbage collection manages managed memory.
- `Dispose()` handles resources that should be released explicitly.
- Finalizers can provide a fallback for certain unmanaged-resource scenarios.

A well-designed type generally uses deterministic disposal and, when appropriate, a safe finalisation strategy for unmanaged resources.

---

# 19. JavaScript Object Lifetime

JavaScript uses automatic memory management through its runtime.

Example:

```javascript
let student = {
    name: "Aman",
    age: 20
};

student = null;
```

The object may become eligible for garbage collection if no other reachable references exist.

## 19.1 Important Concept

JavaScript does not provide ordinary class destructors that run deterministically when an object becomes unreachable.

Garbage collection timing is controlled by the runtime.

## 19.2 FinalizationRegistry

JavaScript provides `FinalizationRegistry` for registering callbacks associated with garbage-collected objects.

However:

- Callback execution is not guaranteed at a specific time.
- Callbacks may never execute before process termination.
- It must not be used as a reliable resource-cleanup mechanism.

For deterministic cleanup, use explicit APIs and language-supported resource-management facilities where available.

---

# 20. Go Object Lifetime

Go uses garbage collection for ordinary memory management.

Example:

```go
package main

import "fmt"

type Student struct {
    Name string
}

func main() {
    student := &Student{Name: "Aman"}

    fmt.Println(student.Name)
}
```

The Go runtime manages memory reclamation.

Go does not have conventional class destructors.

## 20.1 Explicit Resource Cleanup

For files:

```go
package main

import (
    "os"
)

func main() {
    file, err := os.Open("example.txt")
    if err != nil {
        panic(err)
    }

    defer file.Close()
}
```

The `defer` statement schedules `Close()` to execute when the surrounding function returns.

This is deterministic cleanup for the file resource.

## 20.2 Go Finalizers

Go has runtime finalizer facilities, but they are not a reliable substitute for explicit resource cleanup.

Use `Close()` and appropriate ownership conventions for important resources.

---

# 21. Rust Ownership and the Drop Trait 🦀

Rust takes a different approach.

It uses ownership and borrowing to manage memory safety.

## 21.1 Ownership

Every Rust value has an owner.

When the owner goes out of scope, the value is dropped unless ownership has been moved elsewhere.

Example:

```rust
fn main() {
    let name = String::from("Aman");

    println!("{}", name);
}
```

When `name` goes out of scope, its owned string storage is released through Rust's drop mechanism.

## 21.2 The Drop Trait

Rust provides the `Drop` trait for custom cleanup behaviour.

Example:

```rust
struct Student {
    name: String,
}

impl Drop for Student {
    fn drop(&mut self) {
        println!("Student object dropped");
    }
}

fn main() {
    let student = Student {
        name: String::from("Aman"),
    };
}
```

When `student` goes out of scope, its `drop()` method runs.

After the custom drop method finishes, its fields are dropped according to Rust's rules.

## 21.3 Important Difference

Rust's `Drop` mechanism is deterministic for values whose destruction is reached through normal ownership and scope rules.

It is not garbage collection.

The compiler's ownership and borrowing system helps prevent many memory-management errors before the program runs.

---

# 22. Language Comparison: Destruction and Finalisation 🌐

| Language | Ordinary Memory Management | Cleanup Mechanism |
|---|---|---|
| C++ | Programmer/RAII-based ownership | Deterministic destructors |
| Java | Garbage collection | `AutoCloseable`, try-with-resources |
| Python | Implementation-dependent automatic memory management | Context managers; `__del__()` is not deterministic |
| C# | Garbage collection | `IDisposable`, `using`, finalizers as fallback |
| JavaScript | Garbage collection | Explicit resource APIs; no deterministic ordinary destructor |
| TypeScript | JavaScript runtime | JavaScript resource-management mechanisms |
| Kotlin/JVM | JVM garbage collection | Explicit `Closeable`/`AutoCloseable` cleanup |
| Swift | ARC for class instances | `deinit` for class cleanup |
| Go | Garbage collection | Explicit `Close()` and `defer` |
| Rust | Ownership-based deterministic destruction | `Drop` trait |

---

# 23. Swift and ARC 🍎

Swift uses Automatic Reference Counting (ARC) for class instances.

ARC tracks strong references.

When an object's strong reference count reaches zero, the object is deallocated.

Swift provides `deinit` for class cleanup.

Example:

```swift
class Student {
    let name: String

    init(name: String) {
        self.name = name
        print("Student created")
    }

    deinit {
        print("Student deallocated")
    }
}
```

Usage:

```swift
var student: Student? = Student(name: "Aman")

student = nil
```

When no strong references remain, ARC can deallocate the object.

## 23.1 ARC and Reference Cycles

Consider two class instances that hold strong references to one another.

They may remain alive even when no external reference reaches them.

Swift provides:

- `weak`.
- `unowned`.

These can help break reference cycles when used with correct lifetime assumptions.

---

# 24. Object Lifetime vs Application Lifecycle

This distinction is especially important for Android development.

An Android Activity has a framework-defined lifecycle.

For example:

```text
          onCreate()
              |
              v
          onStart()
              |
              v
          onResume()
              |
              v
          RUNNING
              |
              v
          onPause()
              |
              v
          onStop()
              |
              v
         onDestroy()
```

This is an illustrative Activity lifecycle path, not a guaranteed single sequence for every situation.

An Activity's lifecycle is not the same thing as the lifetime of every object referenced by it.

For example:

- An Activity may be destroyed while a separately managed object remains alive.
- A ViewModel can survive certain configuration changes.
- A process can be terminated without every component receiving a final callback.

### Important Android Engineering Principle

Do not assume that `onDestroy()` is always called before a process disappears.

Use lifecycle-aware APIs and explicit resource ownership.

For systems such as Android, lifecycle management includes both object lifetime and framework-managed component lifecycle.

---

# 25. Resource Management vs Memory Management

These are closely connected but different.

## 25.1 Memory Management

Concerns:

- Allocating memory.
- Tracking memory ownership.
- Reclaiming unused memory.
- Preventing invalid memory access.

## 25.2 Resource Management

Concerns:

- Acquiring resources.
- Tracking ownership.
- Releasing resources.
- Handling errors.
- Avoiding resource leaks.

### Comparison

| Memory Management | Resource Management |
|---|---|
| Memory allocation and reclamation | Acquisition and release of resources |
| Heap and object storage | Files, sockets, locks, handles and memory |
| Garbage collection may help | Often needs explicit cleanup |
| Can involve ownership | Requires clear ownership and lifecycle rules |

An object can be garbage-collected while a resource associated with it remains unreleased unless the resource-management design handles that case.

---

# 26. Advanced Concept: Deterministic vs Non-Deterministic Cleanup

## 26.1 Deterministic Cleanup

Cleanup occurs at a defined point according to program execution and language rules.

Examples:

- C++ local object destructor at scope exit.
- Rust value dropped when ownership ends.
- Python context manager's `__exit__()`.
- Java try-with-resources closing a resource.
- Go `defer` executing when the function returns.

## 26.2 Non-Deterministic Cleanup

Cleanup timing is controlled by a runtime mechanism and may happen later.

Examples:

- Java garbage collection.
- C# finalization.
- JavaScript garbage collection.
- Python finalisation timing in general.

### Visualisation

```text
        DETERMINISTIC CLEANUP
                 |
                 v
          KNOWN PROGRAM POINT
                 |
                 v
             CLEANUP NOW


       NON-DETERMINISTIC CLEANUP
                 |
                 v
          RUNTIME DECISION
                 |
                 v
          CLEANUP AT UNKNOWN
              FUTURE TIME
```

## 26.3 Why This Matters

If a resource must be released immediately after use, waiting for garbage collection is usually inappropriate.

Examples:

- Database transactions.
- File handles.
- Mutex locks.
- Network connections.
- GPU resources.

Use the appropriate deterministic cleanup mechanism.

---

# 27. Practical Coding Laboratory 🧪

## Lab 01 — C++ Destructor Experiment

Create a class called `Demo`.

Requirements:

- Print a message from the constructor.
- Print a message from the destructor.
- Create three local objects.
- Observe construction and destruction order.

Expected observation:

```text
Created A
Created B
Created C

Destroyed C
Destroyed B
Destroyed A
```

## Lab 02 — Dynamic Memory Management

Create an object using `new`.

Then destroy it using `delete`.

Observe when the destructor executes.

Afterwards, repeat the experiment using `unique_ptr`.

Compare both implementations.

## Lab 03 — RAII File Management

Create a C++ program that opens a file using `std::ofstream`.

Write information into it.

Allow the stream to leave scope.

Verify that cleanup happens automatically through the stream object's lifecycle.

## Lab 04 — Python Context Manager

Implement a resource class with:

- `__enter__()`.
- `__exit__()`.

Observe the execution order.

Test normal completion and an exception inside the `with` block.

## Lab 05 — Java Resource Management

Use `AutoCloseable`.

Implement `close()`.

Use the object through try-with-resources.

Verify that cleanup occurs when the block exits.

## Lab 06 — Rust Drop

Create a struct.

Implement `Drop`.

Create multiple values in a scope.

Observe the order in which they are dropped.

---

# 28. Problem-Solving and Optimisation 🧠

## Problem 01 — Lost Dynamic Memory

Consider:

```cpp
int main() {
    int* ptr = new int(100);

    ptr = nullptr;
}
```

What happened?

**Answer:**

The pointer no longer points to the allocated integer.

The allocation has not been released.

This creates a memory leak.

## Problem 02 — Destructor Order

Consider:

```cpp
class Demo {
public:
    Demo() {
        cout << "Created\n";
    }

    ~Demo() {
        cout << "Destroyed\n";
    }
};

int main() {
    Demo a;
    Demo b;
}
```

What is the output order?

**Answer:**

```text
Created
Created
Destroyed
Destroyed
```

The second object is destroyed before the first.

## Problem 03 — Missing Virtual Destructor

Why is this dangerous?

```cpp
Base* ptr = new Derived();
delete ptr;
```

If `Base` does not have an appropriate virtual destructor, deleting the derived object through the base pointer causes undefined behaviour.

## Problem 04 — Garbage Collection Confusion

Does this:

```java
student = null;
```

immediately destroy the object?

No.

It only removes one reference.

The object may become eligible for garbage collection if no other live references can reach it.

## Problem 05 — Resource Leak

Suppose a program opens a file but never closes it.

What can happen?

The program may retain the file resource longer than intended, eventually exhausting available file handles or preventing other operations.

Use a suitable deterministic cleanup mechanism.

---

# 29. Requirements and Design Exercise 🏗️

## Project: Resource-Safe File Manager

### Scenario

A software company needs a file-management component.

The component should:

- Open files.
- Read information.
- Write information.
- Close resources safely.
- Handle errors.
- Prevent accidental resource leaks.

### Functional Requirements

1. Open a file.
2. Write data.
3. Read data.
4. Close the file.
5. Handle invalid paths.
6. Handle failed operations.

### Non-functional Requirements

- Clear resource ownership.
- Reliable cleanup.
- Exception safety.
- Maintainable design.
- Appropriate language-specific lifecycle management.

### Design Visualisation

```text
              FILE MANAGER
                   |
                   v
              OPEN FILE
                   |
                   v
             RESOURCE ACQUIRED
                   |
                   v
               USE FILE
                   |
                   v
            OPERATION COMPLETE
                   |
                   v
             RELEASE RESOURCE
                   |
                   v
              SAFE EXIT
```

### Design Questions

1. Who owns the file resource?
2. What happens if opening fails?
3. What happens if writing throws an exception?
4. How is the file closed?
5. Is cleanup deterministic?
6. Does the design depend on garbage collection?

Document your answers.

---

# 30. Professional Engineering Workflow 💼

## 30.1 Internship-Style Task

**Task ID:** `STAGE-II-M10-A01`

**Task Title:** Develop a Resource-Safe File Management Component.

### Task Description

Develop a file-management component that safely acquires and releases resources.

### Requirements

- Implement a clear resource-owning abstraction.
- Establish resource ownership.
- Implement safe cleanup.
- Handle error conditions.
- Avoid memory and resource leaks.
- Write tests.
- Document lifecycle behaviour.

### Expected Project Structure

```text
resource-safe-file-manager/
│
├── README.md
│
├── src/
│   └── file-manager-implementation
│
├── tests/
│   └── lifecycle-tests
│
└── docs/
    ├── RESOURCE_OWNERSHIP.md
    ├── LIFECYCLE_DESIGN.md
    └── ERROR_HANDLING.md
```

### Professional Workflow

```text
            REQUIREMENT
                 |
                 v
          IDENTIFY RESOURCES
                 |
                 v
          DEFINE OWNERSHIP
                 |
                 v
          DESIGN LIFECYCLE
                 |
                 v
           IMPLEMENT CLEANUP
                 |
                 v
            HANDLE ERRORS
                 |
                 v
              TEST
                 |
                 v
            CODE REVIEW
                 |
                 v
             DELIVERY
```

## 30.2 Git Practice

```bash
git switch -c feature/resource-lifecycle

git add .

git commit -m "feat: implement resource lifecycle management"

git push -u origin feature/resource-lifecycle
```

Suggested pull request details:

- Which resources are managed?
- Who owns each resource?
- How is cleanup triggered?
- What happens during exceptions?
- Which tests verify cleanup?

---

# 31. Testing and Quality Assurance 🧪

Lifecycle correctness should be tested.

## 31.1 Test Cases

| Test | Expected Behaviour |
|---|---|
| Normal object creation | Constructor executes |
| Normal scope exit | Destructor executes |
| Multiple local objects | Reverse destruction order |
| Dynamic object deletion | Destructor executes before storage release |
| Smart pointer scope exit | Managed object is released when ownership ends |
| Invalid file path | Error is handled |
| Exception during resource use | Cleanup still occurs |
| Python context manager exit | `__exit__()` executes |
| Java try-with-resources | `close()` executes |
| Rust scope exit | Owned value is dropped |

## 31.2 Important Testing Principle

Do not test only whether cleanup functions print a message.

Verify the actual resource behaviour.

For example:

- Does the file become available for another operation?
- Is the connection closed?
- Is the lock released?
- Does memory usage remain stable during repeated operations?

## 31.3 Quality Checklist

- [ ] Resource ownership is clear.
- [ ] Cleanup responsibility is defined.
- [ ] Resources are released reliably.
- [ ] Exceptions do not skip necessary cleanup.
- [ ] Smart pointers are used appropriately in C++.
- [ ] Garbage collection is not confused with deterministic cleanup.
- [ ] Finalisers are not used as the primary cleanup mechanism.
- [ ] Tests cover error paths.
- [ ] Lifecycle behaviour is documented.

---

# 32. Debugging and Code Review 🔧

Consider:

```cpp
class FileManager {
private:
    FILE* file;

public:
    FileManager(const char* path) {
        file = fopen(path, "r");
    }
};
```

Potential problems:

1. The constructor does not check whether `fopen()` succeeded.
2. There is no destructor.
3. The file may never be closed.
4. Copying the object could create ownership problems if a copy operation is not designed carefully.

A better C++ approach is usually to use an RAII file abstraction such as `std::ifstream`.

Example:

```cpp
#include <fstream>
#include <stdexcept>
#include <string>

class FileManager {
private:
    std::ifstream file;

public:
    explicit FileManager(const std::string& path)
        : file(path) {

        if (!file.is_open()) {
            throw std::runtime_error("Unable to open file");
        }
    }
};
```

The `std::ifstream` member manages its resource through its own lifetime.

The `FileManager` does not need to manually call `close()` in its destructor for ordinary RAII cleanup.

### Code Review Questions

1. Who owns the resource?
2. Is cleanup deterministic?
3. Can an exception bypass cleanup?
4. Can the object be copied safely?
5. Does the language already provide a resource-management abstraction?
6. Is finalisation being incorrectly used for critical cleanup?
7. Are error paths tested?

---

# 33. Industry Applications 🌐

## 33.1 Operating Systems

Operating systems manage:

- Processes.
- Threads.
- File descriptors.
- Kernel objects.
- Memory mappings.
- Device resources.

Incorrect resource lifetime management can cause serious system failures.

## 33.2 Android Engineering

Android developers must manage:

- Activity lifecycles.
- Service lifecycles.
- Database resources.
- Camera resources.
- Location subscriptions.
- Network calls.

Use lifecycle-aware APIs and explicit cleanup rather than assuming garbage collection solves every resource problem.

## 33.3 Game Development

Games frequently manage:

- Textures.
- Audio resources.
- GPU buffers.
- Scene objects.
- Entity components.

Poor resource management can cause performance problems or crashes.

## 33.4 AI Engineering

AI applications may allocate:

- CPU memory.
- GPU memory.
- Model weights.
- Dataset buffers.
- Runtime sessions.

The correct cleanup mechanism depends on the framework and resource ownership model.

## 33.5 Networking

Networking applications must manage:

- Socket connections.
- Connection pools.
- Timeouts.
- Buffers.
- TLS-related resources.

A connection should be released when its owner has finished using it.

---

# 34. Internship-Style Assignment 🎓

## Assignment ID: STAGE-II-M10-A01

### Title: Multi-Language Resource Lifecycle Manager

### Objective

Develop a component that manages a resource from acquisition to release.

### Minimum Requirements

1. Acquire a resource.
2. Track its ownership.
3. Use the resource.
4. Release the resource.
5. Handle error conditions.
6. Demonstrate cleanup behaviour.
7. Write tests.
8. Document lifecycle decisions.

### Required Implementations

**Implementation A — C++**

Demonstrate:

- Constructor.
- Destructor.
- RAII.
- `unique_ptr`.
- Exception-safe cleanup.

**Implementation B — Python**

Demonstrate:

- Context manager.
- `__enter__()`.
- `__exit__()`.
- Resource cleanup.

**Implementation C — Choose One**

- Java: `AutoCloseable`.
- C#: `IDisposable`.
- Rust: `Drop`.
- Go: `Close()` and `defer`.

### Documentation

Create:

```text
LIFECYCLE_COMPARISON.md
```

Include:

- Object lifetime model.
- Resource ownership.
- Cleanup mechanism.
- Error handling.
- Deterministic vs non-deterministic cleanup.
- Language-specific differences.

### Assessment

| Category | Marks |
|---|---:|
| Lifecycle Understanding | 15 |
| Resource Ownership | 20 |
| Cleanup Implementation | 20 |
| Error Handling | 15 |
| Multi-Language Comparison | 10 |
| Testing | 10 |
| Documentation | 10 |
| **Total** | **100** |

---

# 35. Engineering Challenge 🚀

## Challenge: Resource-Safe Companion Application

Design a small application that manages:

- File resources.
- Network connections.
- Temporary data.
- Background operations.

### Requirements

- Define resource ownership.
- Establish lifecycle rules.
- Implement deterministic cleanup where necessary.
- Avoid unnecessary manual memory management.
- Handle failures.
- Test cleanup paths.
- Document resource ownership.

### Advanced Challenge

Design a resource manager that tracks:

```text
RESOURCE
   |
   +-- Resource ID
   |
   +-- Resource Type
   |
   +-- Owner
   |
   +-- Acquisition State
   |
   +-- Release State
```

The manager should detect resources that remain open longer than expected.

This is a useful introduction to resource observability and leak detection.

---

# 36. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Understanding

1. Define object lifetime.
2. Define destructor.
3. Explain automatic object destruction.
4. Explain dynamic object destruction.
5. What is a memory leak?
6. What is RAII?
7. What is garbage collection?
8. What is reference counting?
9. Explain cyclic references.
10. What is deterministic cleanup?

### T2 — Programming

1. Implement a C++ destructor.
2. Demonstrate reverse destruction order.
3. Implement a virtual destructor.
4. Manage dynamic memory using `unique_ptr`.
5. Implement a Python context manager.
6. Implement Java `AutoCloseable`.
7. Implement Rust `Drop`.

### T3 — Language Comparison

1. Compare C++ destructors and Java garbage collection.
2. Explain Python `__del__()`.
3. Explain C# `IDisposable`.
4. Explain Swift ARC and `deinit`.
5. Explain Go `defer`.
6. Explain Rust ownership and destruction.

### T4 — Engineering Reasoning

1. Why does losing a pointer not destroy the pointed-to object?
2. Why is RAII useful during exception handling?
3. Why should critical resource cleanup not depend on garbage collection?
4. Why does a polymorphic C++ base class often need a virtual destructor?
5. Why can reference cycles cause problems?

## Professional Assessment

### P1 — Requirement Analysis

Identify the resources used by an application.

### P2 — Ownership Design

Define which component owns each resource.

### P3 — Implementation

Implement reliable cleanup.

### P4 — Testing

Verify normal and exceptional cleanup paths.

### P5 — Documentation

Document lifecycle and ownership decisions.

---

# 37. Mastery and Progress Tracker 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Object Lifetime | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| C++ Destructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Destruction Order | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Virtual Destructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Stack and Heap Concepts | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Memory Leaks | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| RAII | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Smart Pointers | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Garbage Collection | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Reference Counting | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Resource Management | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-Language Cleanup | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional Delivery | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 38. Completion Criteria and Next Steps 🏁

Before moving to Module 11, verify the following.

## Technical Completion

- [ ] Understand object lifetime.
- [ ] Understand constructors and destructors.
- [ ] Implement C++ destructors.
- [ ] Understand reverse destruction order.
- [ ] Understand destruction in inheritance.
- [ ] Understand virtual destructors.
- [ ] Differentiate automatic and dynamic storage duration.
- [ ] Understand memory leaks.
- [ ] Understand RAII.
- [ ] Use C++ smart pointers.
- [ ] Understand garbage collection.
- [ ] Understand reference counting.
- [ ] Understand cyclic references.
- [ ] Understand Python context managers.
- [ ] Understand Java try-with-resources.
- [ ] Understand C# `IDisposable`.
- [ ] Understand Swift ARC.
- [ ] Understand Go `defer`.
- [ ] Understand Rust `Drop`.
- [ ] Implement resource-safe cleanup.
- [ ] Test normal and exceptional cleanup.

## Professional Completion

- [ ] Identify resource ownership.
- [ ] Define lifecycle requirements.
- [ ] Design cleanup mechanisms.
- [ ] Handle errors safely.
- [ ] Document resource ownership.
- [ ] Perform lifecycle code reviews.
- [ ] Use Git and GitHub.
- [ ] Complete the resource manager assignment.
- [ ] Explain the language-specific differences.

---

# 39. Final Mental Model 🧠

Let's compress everything into one visual.

```text
                  OBJECT CREATED
                        |
                        v
                  CONSTRUCTOR
                        |
                        v
                  INITIALISATION
                        |
                        v
                   OBJECT ALIVE
                        |
             +----------+----------+
             |                     |
             v                     v
        USE OBJECT             OWN RESOURCE
             |                     |
             |                     |
             +----------+----------+
                        |
                        v
                  OBJECT LIFETIME
                        |
                        v
                 LIFETIME ENDS
                        |
             +----------+----------+
             |                     |
             v                     v
         DESTRUCTOR          CLEANUP MECHANISM
             |                     |
             +----------+----------+
                        |
                        v
                RESOURCE RELEASED
                        |
                        v
                 SAFE TERMINATION
```

Remember these important principles:

1. Every object has a lifecycle governed by its programming language.
2. Object lifetime and storage lifetime are related but distinct.
3. C++ destructors perform deterministic object cleanup.
4. RAII connects resource ownership to object lifetime.
5. Garbage collection manages memory reclamation, not necessarily immediate resource cleanup.
6. Reference counting can have difficulty with cycles.
7. Python context managers, Java try-with-resources and C# `IDisposable` support deterministic resource cleanup.
8. Rust uses ownership and `Drop` for deterministic destruction.
9. Resource ownership must be designed explicitly.
10. A program should release resources reliably, including when errors occur.

**The engineering principle:** Creating an object correctly is only half the job; managing everything it owns throughout its lifetime is equally important. ♻️

---

# 40. Module 10 Final Status

| Component | Status |
|---|---|
| Module Introduction | Documented |
| Object Lifetime | Documented |
| C++ Destructors | Documented |
| Destruction Order | Documented |
| Virtual Destructors | Documented |
| Automatic and Dynamic Objects | Documented |
| Memory Leaks | Documented |
| RAII | Documented |
| Smart Pointers | Introduced |
| Garbage Collection | Documented |
| Reference Counting | Documented |
| Cyclic References | Documented |
| Python Finalisation and Context Managers | Documented |
| Java Resource Management | Documented |
| C# Resource Management | Documented |
| JavaScript Object Lifetime | Documented |
| Go Resource Cleanup | Documented |
| Rust Drop | Documented |
| Swift ARC | Documented |
| Android Component Lifecycle | Introduced |
| Practical Laboratories | Defined |
| Professional Workflow | Defined |
| Testing and QA | Defined |
| Internship Assignment | Defined |
| Engineering Challenge | Defined |
| Assessment Framework | Defined |
| Mastery Tracker | Defined |

**Next Module: Module 11 — Static Members, Class Members and Instance Members.**

Next, we'll explore the difference between information belonging to one object and information shared across an entire class, including static variables, static methods, class-level state and language-specific implementations. 🧩
