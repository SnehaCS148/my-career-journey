# 🏗️ Chapter 17 — Constructors, Destructors & Object Lifecycle

> Understanding Object Initialisation, Construction, Destruction and Resource Management in C++ 💻

---

# 🎯 1. Welcome to the Object Lifecycle!

Hey programmer! 👋

Pichhle chapters mein humne C++ classes aur objects ko deeply explore kiya.

Humne seekha:

- Class kya hoti hai?
- Object kaise create hota hai?
- Data members aur member functions kya hote hain?
- Access specifiers kaise work karte hain?
- Encapsulation kaise implement hota hai?
- `this` pointer kya karta hai?
- Static aur non-static members mein kya difference hai?

Lekin ek important engineering problem abhi baaki hai.

Imagine:

```cpp
class Student {

public:

    int rollNumber;

    float marks;

};

int main() {

    Student s1;

}
```

Jab hum `Student s1;` likhte hain, object create hota hai.

Lekin agar humein chahiye ki object create hote hi:

- Roll number initialise ho.
- Marks initialise ho.
- Required resources prepare ho.
- Object ek valid state mein enter kare.

Toh ye kaam kaise hoga?

Aur jab object ka kaam complete ho jaaye, tab cleanup kaise hoga?

C++ mein iske liye do important mechanisms hain:

1. **Constructor** — Object initialisation ke liye.
2. **Destructor** — Object destruction ke time cleanup ke liye.

### Visual Overview

```text
             OBJECT LIFECYCLE
                    |
                    ▼
              OBJECT CREATION
                    |
                    ▼
                CONSTRUCTOR
                    |
                    ▼
              INITIALISED OBJECT
                    |
                    ▼
               OBJECT USAGE
                    |
                    ▼
             OBJECT DESTRUCTION
                    |
                    ▼
                DESTRUCTOR
                    |
                    ▼
             RESOURCE CLEANUP
```

### 🎓 Learning Outcomes

Chapter complete karne ke baad tum:

- Constructors ka purpose understand kar paoge.
- Default aur parameterised constructors implement kar paoge.
- Constructor overloading samajh paoge.
- Member initialiser lists use kar paoge.
- Copy constructors implement kar paoge.
- Copying aur assignment differentiate kar paoge.
- Destructors implement kar paoge.
- Object construction aur destruction order understand kar paoge.
- Dynamic resource management ka foundation samajh paoge.
- RAII aur exception safety ke concepts connect kar paoge.

Chalo, objects ki complete life journey start karte hain! 🔥

---

# 2. What Is a Constructor?

Sabse pehle constructor samajhte hain.

### Definition

**A constructor is a special member function of a class that is used to initialise objects of that class.**

Simple language:

Constructor ek special function hai jo object creation ke time automatically invoke hota hai aur object ko initialise karne mein help karta hai.

### Important Characteristics

- Constructor ka naam class ke naam jaisa hota hai.
- Constructor ka koi return type nahi hota.
- Constructor object creation ke time automatically invoke hota hai.
- Constructors overloaded ho sakte hain.
- Constructor ko ordinary member function ki tarah directly call nahi karte.

### Syntax

```cpp
class ClassName {

public:

    ClassName() {

        // Initialisation logic

    }

};
```

### Example

```cpp
#include <iostream>

class Student {

public:

    Student() {

        std::cout << "Student object created\n";

    }

};

int main() {

    Student s1;

    return 0;

}
```

Output:

```text
Student object created
```

Notice:

```cpp
Student s1;
```

Humne constructor explicitly call nahi kiya.

Object create hote hi constructor automatically invoke hua.

### Mind-Building Point 🧠

Constructor ka kaam sirf message print karna nahi hai.

Its primary responsibility is to establish the initial state of an object.

A good constructor should help ensure that the object starts its life in a valid state.

---

# 3. Default Constructor

Ab constructor ka simplest type samajhte hain.

### Definition

A default constructor is a constructor that can be called without providing arguments.

Example:

```cpp
#include <iostream>

class Student {

public:

    int rollNumber;

    Student() {

        rollNumber = 101;

    }

    void display() {

        std::cout << "Roll Number: "
                  << rollNumber;

    }

};

int main() {

    Student s1;

    s1.display();

    return 0;

}
```

Output:

```text
Roll Number: 101
```

### Understanding the Code

```cpp
Student() {

    rollNumber = 101;

}
```

This is the default constructor.

When we create:

```cpp
Student s1;
```

The constructor initialises `rollNumber`.

### Default Member Initialisation vs Default Constructor

C++ also allows default member initialisers:

```cpp
class Student {

public:

    int rollNumber = 101;

};
```

Here, no user-written constructor is needed to initialise the member.

### Important Technical Detail

If a class has no user-declared constructors, the compiler may implicitly declare a default constructor, provided the relevant language rules allow it.

But if you declare a parameterised constructor, the compiler does not automatically provide the usual implicit default constructor.

Example:

```cpp
class Student {

public:

    Student(int roll) {

    }

};
```

This is valid:

```cpp
Student s1(101);
```

But this is not valid:

```cpp
Student s2;
```

Because there is no default constructor available.

### How to Add One?

```cpp
class Student {

public:

    Student() = default;

    Student(int roll) {

    }

};
```

Now both forms are supported:

```cpp
Student s1;

Student s2(101);
```

### Engineering Insight

Constructors define how objects enter the system.

If a class requires some information to operate correctly, its constructors should require or establish that information.

---

# 4. Parameterised Constructor

Imagine humare paas 100 students hain.

Kya har object ke liye create karne ke baad manually values assign karni chahiye?

```cpp
Student s1;

s1.rollNumber = 101;

s1.marks = 90;
```

Ye possible hai, lekin object initially incomplete state mein exist kar sakta hai.

Parameterised constructor se hum creation ke time required values provide kar sakte hain.

### Definition

A parameterised constructor is a constructor that accepts arguments to initialise an object with specified values.

### Example

```cpp
#include <iostream>

class Student {

public:

    int rollNumber;

    float marks;

    Student(int roll, float value) {

        rollNumber = roll;

        marks = value;

    }

    void display() {

        std::cout << rollNumber << '\n';

        std::cout << marks << '\n';

    }

};

int main() {

    Student s1(101, 90.5f);

    Student s2(102, 85.0f);

    s1.display();

    s2.display();

    return 0;

}
```

Output:

```text
101
90.5
102
85
```

### What Happened?

```cpp
Student s1(101, 90.5f);
```

The values are passed to the constructor.

```cpp
Student(int roll, float value)
```

The constructor receives them and initialises the object.

### Another Initialisation Style

```cpp
Student s1{101, 90.5f};
```

Brace initialisation is also supported here.

### Practical Applications

Parameterised constructors are useful for:

- Student records.
- Employee details.
- Bank account creation.
- Device configuration.
- Database connection settings.
- Network connection objects.

**Engineering Principle:** If an object needs certain information to be valid, require that information during construction whenever appropriate.

---

# 5. Constructor Overloading

Now imagine ek class different ways se create ho sakti hai.

For example:

- Student with default values.
- Student with roll number only.
- Student with roll number and marks.

Can we define multiple constructors?

Yes!

This is called constructor overloading.

### Definition

Constructor overloading means defining multiple constructors in the same class with different parameter lists.

### Example

```cpp
#include <iostream>

class Student {

public:

    int rollNumber;

    float marks;

    Student() {

        rollNumber = 0;

        marks = 0;

    }

    Student(int roll) {

        rollNumber = roll;

        marks = 0;

    }

    Student(int roll, float value) {

        rollNumber = roll;

        marks = value;

    }

    void display() {

        std::cout << rollNumber
                  << " "
                  << marks
                  << '\n';

    }

};

int main() {

    Student s1;

    Student s2(101);

    Student s3(102, 95.5f);

    s1.display();

    s2.display();

    s3.display();

    return 0;

}
```

Output:

```text
0 0
101 0
102 95.5
```

### Constructor Selection

| Object Creation | Constructor Selected |
|---|---|
| `Student s1;` | Default constructor |
| `Student s2(101);` | One-parameter constructor |
| `Student s3(102, 95.5f);` | Two-parameter constructor |

### Important

Constructors are overloaded based on their parameter lists.

You cannot overload constructors only by changing their return type because constructors do not have return types.

### Engineering Application

Different construction paths can be useful when:

- Some information is optional.
- Different configuration levels are supported.
- Objects can be created from different sources.
- Default and custom configurations are needed.

---

# 6. Member Initialiser List

Now comes one of the most important C++ concepts in this chapter.

Yaar, dhyaan se samajhna! 😎

So far we have written constructors like this:

```cpp
class Student {

private:

    int rollNumber;

    float marks;

public:

    Student(int roll, float value) {

        rollNumber = roll;

        marks = value;

    }

};
```

This works.

But C++ provides a more direct and important initialisation mechanism.

It is called the **member initialiser list**.

### Syntax

```cpp
ClassName(parameters)
    : member1(value1),
      member2(value2) {

}
```

### Example

```cpp
#include <iostream>

class Student {

private:

    int rollNumber;

    float marks;

public:

    Student(int roll, float value)
        : rollNumber(roll),
          marks(value) {

    }

    void display() const {

        std::cout << rollNumber << '\n';

        std::cout << marks << '\n';

    }

};

int main() {

    Student s1(101, 90.5f);

    s1.display();

    return 0;

}
```

Output:

```text
101
90.5
```

### Why Is It Important?

The member initialiser list initialises members directly.

In the earlier constructor body:

```cpp
Student(int roll) {

    rollNumber = roll;

}
```

The member is initialised before the constructor body executes, and then assigned inside the body.

In the member initialiser list:

```cpp
Student(int roll)
    : rollNumber(roll) {

}
```

The member is initialised directly with the provided value.

### Very Important Rule: Declaration Order

Members are initialised in the order they are declared inside the class, not the order written in the initialiser list.

Example:

```cpp
class Example {

private:

    int first;

    int second;

public:

    Example()
        : second(20),
          first(10) {

    }

};
```

Despite the order in the initialiser list, `first` is initialised before `second`.

Because declaration order controls member initialisation order.

### When Is Member Initialiser List Necessary?

It is required for initialising:

- Reference data members.
- Const data members.
- Members whose types do not have an accessible default constructor.
- Base-class subobjects in constructors.

### Example — Const Member

```cpp
class Student {

private:

    const int rollNumber;

public:

    Student(int roll)
        : rollNumber(roll) {

    }

};
```

A const data member must be initialised, not assigned later.

### Example — Reference Member

```cpp
class Example {

private:

    int& reference;

public:

    Example(int& value)
        : reference(value) {

    }

};
```

The reference must be bound during initialisation.

### Golden Rule

**Prefer member initialiser lists for initialising data members in constructors.**

---

# 7. Constructor Execution Order

Ab ek interesting experiment karte hain.

Suppose we create three objects.

Which constructor executes first?

### Example

```cpp
#include <iostream>

class Demo {

public:

    Demo() {

        std::cout << "Constructor called\n";

    }

};

int main() {

    Demo d1;

    Demo d2;

    Demo d3;

    return 0;

}
```

Output:

```text
Constructor called
Constructor called
Constructor called
```

Each object creation invokes its constructor.

### Multiple Objects

```text
Object d1 created
       |
       ▼
Constructor 1

Object d2 created
       |
       ▼
Constructor 2

Object d3 created
       |
       ▼
Constructor 3
```

### Important Observation

A constructor is called once for each object construction.

It is not called only once per class.

---

# 8. Copy Constructor

Now let's enter an important topic.

Imagine:

```cpp
Student s1(101, 90);

Student s2 = s1;
```

What happened?

A new object `s2` was created using an existing object `s1`.

This is copy construction.

### Definition

A copy constructor is a constructor that initialises a new object from another object of the same class.

### General Syntax

```cpp
ClassName(const ClassName& other) {

    // Copy data

}
```

### Example

```cpp
#include <iostream>

class Student {

public:

    int rollNumber;

    float marks;

    Student(int roll, float value)
        : rollNumber(roll),
          marks(value) {

    }

    Student(const Student& other)
        : rollNumber(other.rollNumber),
          marks(other.marks) {

        std::cout << "Copy constructor called\n";

    }

    void display() const {

        std::cout << rollNumber
                  << " "
                  << marks
                  << '\n';

    }

};

int main() {

    Student s1(101, 90.5f);

    Student s2 = s1;

    s1.display();

    s2.display();

    return 0;
}
```

Output:

```text
Copy constructor called
101 90.5
101 90.5
```

### Understanding the Code

```cpp
Student s2 = s1;
```

This creates a new object.

The copy constructor initialises `s2` using `s1`.

### Important Copy Initialisation Forms

These forms can invoke copy construction:

```cpp
Student s2 = s1;

Student s3(s1);

Student s4{s1};
```

The exact constructor selection follows C++ overload-resolution and initialisation rules.

### Default Copy Constructor

If you do not define a copy constructor, the compiler can implicitly declare one under the relevant rules.

For many ordinary classes, this memberwise copying is perfectly suitable.

But raw owning pointers require special attention.

We will understand why shortly.

---

# 9. Copy Constructor vs Assignment Operator

Yaar, ye distinction exam aur interview dono ke liye important hai! 🎯

Consider:

```cpp
Student s1(101, 90);

Student s2 = s1;
```

Here, `s2` is being created.

This is copy construction.

Now consider:

```cpp
Student s1(101, 90);

Student s2(102, 80);

s2 = s1;
```

Here, both objects already exist.

The assignment operator is used to assign one object's state to another.

### Comparison

| Copy Constructor | Copy Assignment |
|---|---|
| Creates a new object | Assigns to an existing object |
| Initialises destination | Updates destination |
| Called during copy construction | Called during copy assignment |
| Example: `Student s2 = s1;` | Example: `s2 = s1;` |

### Visual Understanding

```text
COPY CONSTRUCTION

Existing s1
    |
    ▼
Create new s2
    |
    ▼
Copy constructor


COPY ASSIGNMENT

Existing s1      Existing s2
     |                |
     └───────┬────────┘
             |
             ▼
      Copy assignment
```

### Technical Note

For a class that does not declare its own assignment operator, the compiler may implicitly declare a copy assignment operator, subject to the language rules.

The compiler-generated copy assignment performs memberwise assignment.

---

# 10. Shallow Copy and Deep Copy

Ab ek serious programming problem samajhte hain.

Imagine a class owns dynamically allocated memory.

```cpp
class Data {

public:

    int* value;

};
```

Suppose:

```cpp
Data d1;

d1.value = new int(100);
```

Now we copy it:

```cpp
Data d2 = d1;
```

What happens with the compiler-generated copy constructor?

It copies the pointer value.

Both objects now point to the same dynamically allocated integer.

This is a shallow copy.

### Visual Representation

```text
       d1.value
           |
           |
           ▼
       ┌────────┐
       │  100   │
       └────────┘
           ▲
           |
           |
       d2.value
```

Both pointers refer to the same resource.

### Why Is This Dangerous?

Imagine both objects independently believe they own the memory.

If both destructors execute:

```cpp
delete value;
```

The same allocation may be deleted twice.

This creates undefined behaviour.

### Deep Copy

A deep copy creates a separate allocation and copies the pointed-to value.

```text
       d1.value
           |
           ▼
       ┌────────┐
       │  100   │
       └────────┘


       d2.value
           |
           ▼
       ┌────────┐
       │  100   │
       └────────┘
```

Now both objects own separate allocations.

### Example — Deep Copy

```cpp
#include <iostream>

class Data {

private:

    int* value;

public:

    Data(int number)
        : value(new int(number)) {

    }

    Data(const Data& other)
        : value(new int(*other.value)) {

        std::cout << "Deep copy performed\n";

    }

    ~Data() {

        delete value;

    }

    void display() const {

        std::cout << *value << '\n';

    }

};

int main() {

    Data d1(100);

    Data d2 = d1;

    d1.display();

    d2.display();

    return 0;

}
```

Output:

```text
Deep copy performed
100
100
```

### Why Does This Work?

```cpp
value(new int(*other.value))
```

Break it down:

1. `other.value` accesses the original pointer.
2. `*other.value` reads the pointed-to integer.
3. `new int(...)` allocates separate memory.
4. The copied value is stored in the new allocation.

### Important Engineering Lesson

If a class directly manages an owning resource through raw pointers, default memberwise copying may be incorrect.

You must define suitable copy and assignment behaviour, or use resource-managing types.

---

# 11. Rule of Three — Resource Management

Now connect copy constructor, copy assignment and destructor.

If a class manually manages a resource and needs a custom destructor, it often also needs custom copy operations.

This is known as the Rule of Three.

### The Three Special Member Functions

1. Destructor.
2. Copy constructor.
3. Copy assignment operator.

### Why?

Because resource ownership must remain correct during:

- Object destruction.
- Object copying.
- Assignment between existing objects.

### Conceptual Example

```cpp
class Resource {

private:

    int* data;

public:

    Resource(int value);

    Resource(const Resource& other);

    Resource& operator=(const Resource& other);

    ~Resource();

};
```

We will not implement custom assignment fully here because the purpose is to understand the design relationship.

### Modern C++ Recommendation

Prefer resource-managing standard library types such as:

- `std::string`
- `std::vector`
- `std::unique_ptr`

These types manage resources automatically.

For example:

```cpp
#include <memory>

class Data {

private:

    std::unique_ptr<int> value;

public:

    Data(int number)
        : value(std::make_unique<int>(number)) {

    }

};
```

`std::unique_ptr` automatically manages the lifetime of the dynamically allocated integer.

It is non-copyable by default, which prevents accidental shared ownership through copying.

It can be moved.

### Rule of Zero

Modern C++ recommends designing classes so that resource management is delegated to appropriate member types.

Then the class may not need to manually implement a destructor, copy constructor or copy assignment operator.

This is called the Rule of Zero.

**Professional habit: Prefer Rule of Zero when possible.**

---

# 12. Move Semantics Preview

Ab ek modern C++ concept ka introduction lete hain.

Imagine ek large vector hai.

Copying it may require allocating new storage and copying all its elements.

But sometimes we do not need a second independent copy.

We want to transfer ownership of the existing resources.

This is where move semantics helps.

### Copying

```text
Source Object
     |
     ▼
Copy Elements
     |
     ▼
New Allocation
     |
     ▼
Destination Object
```

### Moving

```text
Source Object
     |
     ▼
Transfer Resources
     |
     ▼
Destination Object
```

Move semantics can avoid unnecessary copying of resources.

### Example

```cpp
#include <iostream>
#include <string>
#include <utility>

int main() {

    std::string first = "Companion OS";

    std::string second = std::move(first);

    std::cout << second << '\n';

    return 0;

}
```

Output:

```text
Companion OS
```

### Important

`std::move` itself does not move data.

It converts an expression into an xvalue that can enable move operations during overload resolution.

The selected move operation performs the actual transfer.

After moving from an object, the object remains valid but its value is generally unspecified unless a particular type documents stronger guarantees.

We will study move constructors, rvalue references and smart pointers deeply in Chapter 34.

---

# 13. What Is a Destructor?

Ab object creation samajh aa gaya.

Lekin jab object ki lifetime end hoti hai, tab cleanup kaise hota hai?

C++ provides destructors.

### Definition

A destructor is a special member function that is invoked when an object is destroyed.

Its purpose commonly includes releasing resources owned by the object.

### Syntax

```cpp
class ClassName {

public:

    ~ClassName() {

        // Cleanup logic

    }

};
```

### Important Characteristics

- Destructor ka naam class ke naam jaisa hota hai, preceded by `~`.
- Destructor has no return type.
- Destructor takes no parameters.
- A class can have only one destructor.
- A destructor cannot be overloaded.
- It is invoked automatically when an object's lifetime ends under the applicable destruction rules.

### Example

```cpp
#include <iostream>

class Student {

public:

    Student() {

        std::cout << "Constructor called\n";

    }

    ~Student() {

        std::cout << "Destructor called\n";

    }

};

int main() {

    Student s1;

    std::cout << "Inside main\n";

    return 0;

}
```

Output:

```text
Constructor called
Inside main
Destructor called
```

### What Happened?

1. `s1` was created.
2. Constructor executed.
3. Program entered the main body.
4. `main()` reached its end.
5. Local object `s1` was destroyed.
6. Destructor executed.

### Important Note

Do not explicitly call a destructor on an ordinary object unless you are deliberately managing object lifetime with the required placement-new and lifetime rules.

For normal programming, allow automatic destruction or use suitable resource-management facilities.

---

# 14. Constructor and Destructor Execution Order

Ab ek interesting experiment!

What happens if we create multiple objects?

### Example

```cpp
#include <iostream>

class Demo {

public:

    Demo() {

        std::cout << "Constructor\n";

    }

    ~Demo() {

        std::cout << "Destructor\n";

    }

};

int main() {

    Demo d1;

    Demo d2;

    Demo d3;

    return 0;

}
```

Output:

```text
Constructor
Constructor
Constructor
Destructor
Destructor
Destructor
```

### Why?

For ordinary local automatic objects in the same scope:

- Construction follows declaration order.
- Destruction follows reverse construction order.

### Visualisation

```text
CONSTRUCTION

d1
 |
 ▼
d2
 |
 ▼
d3


DESTRUCTION

d3
 |
 ▼
d2
 |
 ▼
d1
```

### Important

Reverse destruction order is useful because later-created objects may depend on earlier-created objects.

Destroying dependents first helps preserve valid cleanup relationships.

---

# 15. Object Lifetime and Storage Duration

Now ek systems-level concept samajhte hain.

Object lifetime and storage duration are related, but they are not the same concept.

### Object Lifetime

Object lifetime describes the period during which an object exists as an object according to the C++ language rules.

### Storage Duration

Storage duration describes the storage associated with an object.

Important storage-duration categories include:

1. Automatic.
2. Static.
3. Thread.
4. Dynamic.

Let's understand the basics.

## 15.1 Automatic Storage Duration

Example:

```cpp
void function() {

    Student s1;

}
```

A local object such as `s1` normally has automatic storage duration.

Its lifetime ends when execution leaves the scope, subject to the language's lifetime rules.

## 15.2 Static Storage Duration

Example:

```cpp
Student globalStudent;

int main() {

}
```

A namespace-scope object normally has static storage duration.

Its lifetime generally extends through program execution, with initialisation and destruction rules applying.

## 15.3 Dynamic Storage Duration

Example:

```cpp
Student* ptr = new Student;
```

The dynamically allocated object has dynamic storage duration.

Its lifetime is ended by appropriate deallocation, such as:

```cpp
delete ptr;
```

For ordinary ownership, smart pointers are usually safer.

### Comparison

| Storage Duration | Example | Typical Lifetime |
|---|---|---|
| Automatic | Local object | Scope-based |
| Static | Global object | Program execution |
| Thread | Thread-local object | Associated thread lifetime |
| Dynamic | `new` allocation | Until lifetime ends through appropriate management |

### Engineering Connection

Understanding object lifetime is critical in:

- Memory management.
- Embedded systems.
- Operating systems.
- Resource ownership.
- Multithreaded programming.
- Native Android components.

---

# 16. RAII — Resource Acquisition Is Initialisation

Now comes one of the most important C++ engineering principles.

Imagine your program opens a file.

```cpp
FILE* file = fopen("data.txt", "r");
```

After using the file, it must be closed.

```cpp
fclose(file);
```

What happens if an error causes the function to return before `fclose()` executes?

The resource may remain open.

Similarly, manually managed memory can leak.

C++ offers a powerful design approach called RAII.

### Definition

**RAII (Resource Acquisition Is Initialisation) is a C++ programming idiom in which resource ownership is tied to object lifetime.**

Simple language:

Resource acquire karo object construction ke through, aur resource release karao object destruction ke through.

### Visualisation

```text
       OBJECT CONSTRUCTION
               |
               ▼
        RESOURCE ACQUIRED
               |
               ▼
          OBJECT USAGE
               |
               ▼
       OBJECT DESTRUCTION
               |
               ▼
        RESOURCE RELEASED
```

### Example — File Handling Concept

Modern C++ file streams use RAII.

```cpp
#include <fstream>
#include <iostream>

int main() {

    std::ofstream file("data.txt");

    if (!file) {

        std::cout << "Unable to open file\n";

        return 1;

    }

    file << "Hello C++\n";

    return 0;

}
```

When `file` goes out of scope, its destructor closes the file automatically.

We do not need to manually call a close operation on every return path for ordinary stream cleanup.

### RAII Applications

- File handling.
- Dynamic memory.
- Mutex locking.
- Network resources.
- Database connections.
- Operating-system handles.
- Temporary resource management.

### Why Is RAII So Important?

Because resource cleanup becomes tied to predictable object lifetime.

This reduces forgotten cleanup paths.

It also works naturally with C++ exception handling.

---

# 17. Resource Management with Smart Pointers

Remember Chapter 13?

We studied:

- `std::unique_ptr`
- `std::shared_ptr`
- `std::weak_ptr`

Let's connect them with object lifecycle.

### Raw Pointer Approach

```cpp
int* ptr = new int(100);

// Use resource

delete ptr;
```

Problem:

If cleanup is forgotten, a memory leak may occur.

### Smart Pointer Approach

```cpp
#include <iostream>
#include <memory>

int main() {

    std::unique_ptr<int> ptr =
        std::make_unique<int>(100);

    std::cout << *ptr << '\n';

    return 0;

}
```

When `ptr` is destroyed, it releases the owned allocation.

### Why Is This Better?

- Ownership is explicit.
- Cleanup is automatic.
- Exception paths are safer.
- Manual `delete` is avoided.
- Resource lifetime is easier to reason about.

### Engineering Recommendation

Prefer:

- `std::vector` for dynamic arrays.
- `std::string` for strings.
- `std::unique_ptr` for exclusive dynamic ownership.
- `std::shared_ptr` when shared ownership is genuinely needed.
- Stack objects and RAII wrappers for resources with automatic scope-based lifetime.

Avoid raw owning pointers unless there is a strong technical reason.

---

# 18. Complete Practical Project — Resource Manager

Now let's implement a small resource-management simulation.

Imagine a component that manages a dynamically allocated integer buffer.

It should:

1. Allocate memory during construction.
2. Initialise the memory.
3. Provide access to the stored value.
4. Release memory during destruction.
5. Support copying safely.

### Implementation

```cpp
#include <iostream>

class ResourceManager {

private:

    int* data;

public:

    ResourceManager(int value)
        : data(new int(value)) {

        std::cout << "Resource acquired\n";

    }

    ResourceManager(const ResourceManager& other)
        : data(new int(*other.data)) {

        std::cout << "Resource copied\n";

    }

    ~ResourceManager() {

        delete data;

        std::cout << "Resource released\n";

    }

    void display() const {

        std::cout << "Value: "
                  << *data << '\n';

    }

    void update(int value) {

        *data = value;

    }

};

int main() {

    ResourceManager r1(100);

    r1.display();

    ResourceManager r2 = r1;

    r2.update(200);

    std::cout << "\nOriginal:\n";

    r1.display();

    std::cout << "\nCopied Object:\n";

    r2.display();

    return 0;

}
```

### Expected Output

```text
Resource acquired
Value: 100

Resource copied

Original:
Value: 100

Copied Object:
Value: 200

Resource released
Resource released
```

### What Did We Demonstrate?

- Parameterised constructor.
- Member initialiser list.
- Copy constructor.
- Deep copy.
- Destructor.
- Independent resource ownership.

### Important Limitation

This class defines a destructor and copy constructor but does not define copy assignment.

That means its compiler-generated copy assignment operator would perform memberwise assignment and could cause incorrect ownership behaviour.

This is why resource-managing raw-pointer classes need careful Rule of Three handling.

In modern C++, we would generally prefer Rule of Zero with `std::unique_ptr` or another suitable resource-owning member.

This example exists to teach manual resource ownership, not to recommend raw-pointer ownership for ordinary applications.

---

# 19. Industry Reality Check — Native Component Memory Leak

Let's simulate a hypothetical systems-engineering problem. 🏢

### Scenario

Imagine an Android application contains a native C++ component.

The component allocates a buffer to process image data.

A simplified implementation looks like:

```cpp
void processImage() {

    int* buffer = new int[1000];

    // Process image data

    return;

}
```

Problem:

The function exits without releasing the allocated array.

The allocation remains unreleased.

Repeated calls can accumulate memory leaks.

### Root-Cause Analysis

The problem is manual resource management without guaranteed cleanup.

The code does not establish a reliable ownership mechanism.

### Solution 1 — Manual Cleanup

```cpp
void processImage() {

    int* buffer = new int[1000];

    // Process image data

    delete[] buffer;

}
```

This works only if every execution path reaches the cleanup statement.

### Solution 2 — RAII with Vector

```cpp
#include <vector>

void processImage() {

    std::vector<int> buffer(1000);

    // Process image data

}
```

When the function exits, the vector is destroyed and releases its allocated storage.

### Solution 3 — Smart Pointer

```cpp
#include <memory>

void processImage() {

    auto buffer =
        std::make_unique<int[]>(1000);

    // Process image data

}
```

The unique pointer manages the array allocation.

### Testing Strategy

Engineers should investigate:

1. Repeated function execution.
2. Memory usage over time.
3. Early-return paths.
4. Exception paths.
5. Ownership transfer.
6. Object destruction.
7. Sanitizer reports.

Useful tools include:

- AddressSanitizer.
- LeakSanitizer where supported.
- Valgrind on supported environments.
- Debuggers and memory profilers.

### Trade-Offs

RAII greatly improves resource safety, but it does not eliminate every resource-management problem.

For example:

- Shared ownership can create reference cycles.
- Incorrect ownership design can still leak resources.
- External resources may fail to initialise.
- Concurrency can introduce separate lifecycle issues.

### Career Connection

These concepts are essential for:

- C++ systems programming.
- Android NDK development.
- Linux native components.
- Game engines.
- Embedded software.
- High-performance applications.

**Engineering Lesson:** Resource ownership should be explicit, and cleanup should be reliable even when execution exits unexpectedly.

---

# 20. Constructor and Destructor Order with Class Members

Let's explore another important rule.

Imagine one class contains objects of other classes.

Example:

```cpp
#include <iostream>

class Engine {

public:

    Engine() {

        std::cout << "Engine constructed\n";

    }

    ~Engine() {

        std::cout << "Engine destroyed\n";

    }

};

class Car {

private:

    Engine engine;

public:

    Car() {

        std::cout << "Car constructed\n";

    }

    ~Car() {

        std::cout << "Car destroyed\n";

    }

};

int main() {

    Car car;

    return 0;

}
```

Output:

```text
Engine constructed
Car constructed
Car destroyed
Engine destroyed
```

### Why?

When an object contains member objects:

1. Base-class subobjects are initialised first.
2. Non-static data members are initialised in declaration order.
3. The constructor body executes.

During destruction:

1. Destructor body executes.
2. Members are destroyed in reverse declaration order.
3. Base-class subobjects are destroyed afterward in reverse base-construction order.

### Visualisation

```text
CONSTRUCTION

Engine
   |
   ▼
Car


DESTRUCTION

Car
   |
   ▼
Engine
```

This ordering is important when one component depends on another.

---

# 21. Practical Problem-Solving Framework

Ab ek reusable method build karte hain.

Whenever you design a resource-managing class, ask these questions.

### Step 1 — What Does the Object Represent?

Example:

A file manager.

### Step 2 — What Resources Does It Own?

- File handle.
- Buffer.
- Configuration data.

### Step 3 — What Is the Valid Initial State?

- File must be opened successfully.
- Buffer must be allocated.
- Configuration must be valid.

### Step 4 — How Will Resources Be Released?

- Destructor.
- RAII wrapper.
- Smart pointer.
- Standard library resource manager.

### Step 5 — Can the Object Be Copied?

This is a critical question.

If the object owns a resource, decide whether copying should:

- Create an independent copy.
- Be prohibited.
- Share ownership.

### Step 6 — Can the Object Be Moved?

Can ownership be transferred efficiently?

### Step 7 — What Happens on Failure?

Think about:

- Allocation failure.
- File opening failure.
- Constructor exceptions.
- Partial initialisation.

### Step 8 — Test the Lifecycle

Test construction, use, copying, assignment and destruction.

**This is how you move from writing classes to designing reliable C++ components.** 🧠

---

# 22. Common Beginner Mistakes

Let's avoid these traps. 😂

### Mistake 1 — Giving a Constructor a Return Type

Incorrect:

```cpp
void Student() {

}
```

This is an ordinary member function, not a constructor.

Correct:

```cpp
Student() {

}
```

### Mistake 2 — Assuming a Parameterised Constructor Automatically Provides a Default Constructor

It does not.

Declare a default constructor explicitly if required.

### Mistake 3 — Forgetting Member Initialisation Order

Members are initialised in declaration order, not initialiser-list order.

### Mistake 4 — Confusing Copy Construction and Assignment

```cpp
Student s2 = s1;
```

Creates a new object.

```cpp
s2 = s1;
```

Assigns to an existing object.

### Mistake 5 — Shallow Copy of Owned Resources

Copying raw owning pointers may cause shared ownership bugs, double deletion or dangling pointers.

### Mistake 6 — Forgetting Destruction

Manually managed resources must be released correctly.

Prefer RAII.

### Mistake 7 — Writing Unnecessary Destructors

A class that only contains `std::string` and `std::vector` usually does not need a custom destructor.

Use the Rule of Zero where possible.

### Mistake 8 — Thinking `std::move` Automatically Moves Everything

`std::move` is a cast-like utility that enables move overload selection.

The actual move behaviour depends on the selected operation.

---

# 23. Practical Laboratory — Build Object Lifecycle Skills

Time to practise! 🔥

## Level 1 — Beginner 🟢

**Lab 01 — Default Constructor**

Create a Student class with a default constructor.

**Lab 02 — Parameterised Constructor**

Initialise roll number and marks during object creation.

**Lab 03 — Constructor Overloading**

Create multiple constructors with different parameter lists.

**Lab 04 — Constructor Message**

Print a message when each object is created.

**Lab 05 — Destructor Message**

Print a message when each object is destroyed.

## Level 2 — Intermediate 🟡

**Lab 06 — Member Initialiser List**

Initialise data members using the member initialiser list.

**Lab 07 — Const Member Initialisation**

Create a class with a const data member.

**Lab 08 — Reference Member**

Create a class containing a reference member.

**Lab 09 — Copy Constructor**

Implement a copy constructor for a Student class.

**Lab 10 — Copy vs Assignment**

Demonstrate the difference between copy construction and copy assignment.

## Level 3 — Resource Management 🔴

**Lab 11 — Deep Copy**

Implement a class that owns dynamically allocated memory.

**Lab 12 — Destructor Cleanup**

Release an allocated resource through the destructor.

**Lab 13 — Rule of Three**

Implement destructor, copy constructor and copy assignment safely.

**Lab 14 — Smart Pointer**

Replace raw owning pointers with `std::unique_ptr`.

**Lab 15 — RAII File Manager**

Use `std::ofstream` or `std::ifstream` to manage a file through object lifetime.

**Lab 16 — Object Lifetime Tracing**

Create nested scopes and predict constructor/destructor order.

---

# 24. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define constructor.
2. Define default constructor.
3. Define parameterised constructor.
4. What is constructor overloading?
5. What is a member initialiser list?
6. Define copy constructor.
7. What is a destructor?
8. Can a destructor be overloaded?
9. What is shallow copying?
10. What is deep copying?
11. What is the Rule of Three?
12. Define RAII.
13. What is object lifetime?
14. Explain automatic storage duration.
15. Explain dynamic storage duration.

## Important Long Questions

1. Explain constructors and their types with examples.
2. Explain constructor overloading.
3. Explain member initialiser lists.
4. Explain copy constructors with a suitable program.
5. Differentiate between copy constructor and assignment operator.
6. Explain shallow copy and deep copy.
7. Explain destructors and their characteristics.
8. Explain constructor and destructor execution order.
9. Explain object lifetime and storage duration.
10. Explain RAII and its advantages.
11. Explain the Rule of Three and Rule of Zero.

## Important Programming Questions

- Write a program demonstrating a default constructor.
- Implement a parameterised constructor.
- Demonstrate constructor overloading.
- Implement a copy constructor.
- Demonstrate deep copying.
- Write a program demonstrating destructor execution.
- Demonstrate construction and destruction order.
- Implement dynamic memory management using a class.
- Demonstrate RAII using file streams.

### AKTU Answer-Writing Strategy

For a 7-mark constructor question:

1. Definition.
2. Characteristics.
3. Syntax.
4. Types.
5. Program.
6. Output.
7. Applications.

For copy constructor:

1. Definition.
2. Syntax.
3. Working.
4. Program.
5. Difference from assignment operator.

For destructor:

1. Definition.
2. Syntax.
3. Characteristics.
4. Example.
5. Execution order.

---

# 25. GATE-Oriented Conceptual Questions 🧠

**Q1. What is a constructor?**

A special member function used to initialise objects.

**Q2. Does a constructor have a return type?**

No.

**Q3. Can constructors be overloaded?**

Yes.

**Q4. Can a destructor be overloaded?**

No. A class has one destructor.

**Q5. What is a copy constructor?**

A constructor that initialises an object from another object of the same class.

**Q6. What is the difference between copy construction and copy assignment?**

Copy construction creates a new object; copy assignment modifies an existing object.

**Q7. In which order are non-static data members initialised?**

Declaration order.

**Q8. In which order are members destroyed?**

Reverse declaration order.

**Q9. What is a deep copy?**

A copy that creates independent copies of owned resources rather than merely copying their addresses.

**Q10. What is RAII?**

Resource ownership tied to object lifetime.

**Q11. What is the Rule of Three?**

If a class needs custom management of one of destructor, copy constructor or copy assignment due to resource ownership, it commonly needs all three.

**Q12. What is the Rule of Zero?**

Prefer member types that manage resources automatically, avoiding custom special-member management.

**Q13. What does `std::move` do?**

It converts an expression into an xvalue, enabling move-aware overload selection.

**Q14. Does `std::move` itself transfer resources?**

No.

---

# 26. Interview Questions 💼

**Q1. Why are constructors used?**

To initialise objects and establish their initial state.

**Q2. What is the difference between default and parameterised constructors?**

A default constructor can be called without arguments; a parameterised constructor accepts arguments.

**Q3. What is a member initialiser list?**

A mechanism for directly initialising base and member subobjects before the constructor body executes.

**Q4. Why is a member initialiser list important for const members?**

Const data members must be initialised rather than assigned after construction.

**Q5. What is the copy constructor signature commonly used in C++?**

`ClassName(const ClassName& other)`.

**Q6. What happens if we copy a raw owning pointer using the default copy constructor?**

The pointer value is copied, potentially causing multiple objects to refer to the same allocation.

**Q7. Why is deep copying required in some classes?**

To create independent ownership of resources.

**Q8. Why should destructors be virtual in certain base classes?**

When deleting a derived object through a base pointer, a virtual base destructor ensures the appropriate derived destruction sequence.

We will study this with inheritance.

**Q9. What is RAII?**

Resource acquisition and release are tied to object construction and destruction.

**Q10. Why prefer smart pointers?**

They provide explicit ownership and automatic resource management.

**Q11. What is the Rule of Zero?**

Prefer resource-managing members so that a class does not need custom copy, assignment or destruction logic.

**Q12. What is the difference between object lifetime and storage duration?**

Object lifetime concerns when the object exists; storage duration concerns the storage associated with it.

---

# 🏆 27. Chapter Completion Checklist

Before moving to Chapter 18, verify that you can:

- [ ] Explain object lifecycle.
- [ ] Define constructors.
- [ ] Implement default constructors.
- [ ] Implement parameterised constructors.
- [ ] Perform constructor overloading.
- [ ] Use member initialiser lists.
- [ ] Explain member initialisation order.
- [ ] Implement copy constructors.
- [ ] Differentiate copying and assignment.
- [ ] Understand shallow copy.
- [ ] Understand deep copy.
- [ ] Explain the Rule of Three.
- [ ] Explain move semantics at a basic level.
- [ ] Define destructors.
- [ ] Understand destructor execution.
- [ ] Trace construction and destruction order.
- [ ] Differentiate storage duration and object lifetime.
- [ ] Explain RAII.
- [ ] Use smart pointers for resource ownership.
- [ ] Explain the Rule of Zero.
- [ ] Build a resource-managing class.

---

# ❤️ 28. Final Takeaway — Objects Have a Lifecycle!

Yaar, today was a big step! 😭💙

Ab tum samajhte ho ki C++ object sirf ek variable nahi hai.

Uska ek complete lifecycle hota hai:

```text
          OBJECT CREATION
                 |
                 ▼
             CONSTRUCTOR
                 |
                 ▼
          VALID INITIAL STATE
                 |
                 ▼
             OBJECT USAGE
                 |
                 ▼
          RESOURCE OWNERSHIP
                 |
                 ▼
          OBJECT DESTRUCTION
                 |
                 ▼
              DESTRUCTOR
                 |
                 ▼
          RESOURCE CLEANUP
```

### Remember These Core Concepts

1. Constructor establishes initial object state.
2. Member initialiser lists directly initialise members.
3. Copy constructors initialise new objects from existing objects.
4. Destructors participate in object cleanup.
5. RAII ties resource ownership to object lifetime.
6. Rule of Three matters for manually managed resources.
7. Rule of Zero is the preferred modern design direction when possible.

### Golden Engineering Principle

> A reliable C++ object should acquire its required resources safely, maintain a valid state throughout its lifetime and release its owned resources automatically when its lifetime ends.

This principle is extremely important in systems programming.

Whether you're developing a Linux utility, an Android native component, an embedded controller or a game engine, object lifetime and resource ownership matter.

Aur haan, agar copy constructor aur deep copy thode difficult lage, toh unhe dobara small programs mein implement karna. Ye concepts practice se clear hote hain.

**Don't memorise the lifecycle. Trace it, code it, test it and understand why it happens.** ❤️🔥

---

# 🚀 NEXT CHAPTER

# Chapter 18 — Static Members, Friend Functions & Friend Classes

Next chapter mein hum explore karenge:

- Static data members in depth.
- Static member functions.
- Class-level shared state.
- Friend functions.
- Friend classes.
- Access privileges.
- Encapsulation trade-offs.
- Practical Counter System.
- Real-world engineering simulation.

**Next milestone: Understanding Shared Class State and Controlled Friendship in C++!** 😎💻
