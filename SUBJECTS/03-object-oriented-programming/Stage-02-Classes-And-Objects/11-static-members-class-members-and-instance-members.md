# Module 11 — Static Members, Class Members and Instance Members

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage II:** Classes and Objects  
> **Module:** 11 of 48  
> **Technical Focus:** Instance Members, Static Members, Class Variables, Class Methods and Shared State  
> **Professional Focus:** State Ownership, Shared Data Design, API Design and Maintainable Class Architecture  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development

---

# 1. Module Introduction 🎯

## 1.1 Welcome to Module 11!

Imagine a university has 1,000 students. 🎓

Every student has:

- A name.
- A roll number.
- An age.
- A department.

Now consider some information about the university itself:

- University name.
- University code.
- Total number of registered students.
- Current academic session.

Here is the interesting question:

**Should every student object store a separate copy of the university name?**

Probably not!

The university name belongs to the university, not individually to every student.

This gives us two different categories of information:

1. Information belonging to individual objects.
2. Information shared at the class level.

That is the central idea of this module.

## 1.2 The Big Picture

Consider this class:

```cpp
class Student {
public:
    string name;
    int rollNumber;

    static int totalStudents;
};
```

Here:

- `name` belongs to an individual student.
- `rollNumber` belongs to an individual student.
- `totalStudents` is shared class-level information.

Visualise it:

```text
                    STUDENT CLASS
                         |
             +-----------+-----------+
             |                       |
             v                       v
       INSTANCE MEMBERS        STATIC MEMBER
             |                       |
       +-----+-----+                 |
       |           |                 |
       v           v                 v
      name     rollNumber      totalStudents
       |           |                 |
       v           v                 v
    Student A   Student A       SHARED VALUE
    Student B   Student B
    Student C   Student C
```

Instance members belong to individual instances.

Static members belong to the class itself in languages with class-level static members.

## 1.3 Learning Objectives

By the end of this module, you should be able to:

1. Understand instance members.
2. Understand static members.
3. Understand class variables and class attributes.
4. Understand instance variables.
5. Understand static methods.
6. Understand class methods.
7. Differentiate static and non-static members.
8. Understand shared state.
9. Understand object-specific state.
10. Understand static data initialisation.
11. Understand static methods and object references.
12. Understand static members across programming languages.
13. Understand static utility classes.
14. Understand constants and immutable class-level data.
15. Understand singleton-related concepts.
16. Identify shared-state design problems.
17. Design class-level APIs.
18. Implement static and instance members in multiple languages.
19. Test class-level and object-level behaviour.
20. Apply these concepts in professional software projects.

---

# 2. Prerequisites and Knowledge Connections 🧩

This module builds on previous modules.

| Previous Module | Connection |
|---|---|
| Module 07 — Classes and Objects | Understand the class and object distinction |
| Module 08 — Encapsulation | Control access to members |
| Module 09 — Constructors | Initialise objects |
| Module 10 — Object Lifetime | Understand object lifetime and destruction |

### Quick Revision

A class is a blueprint.

An object is an instance created from that blueprint.

Example:

```cpp
class Student {
public:
    string name;
};

Student s1;
Student s2;
```

Here:

- `Student` is the class.
- `s1` is an object.
- `s2` is another object.
- Each object has its own `name` member.

Now we are going to understand how some members can be shared instead of belonging separately to each object.

---

# 3. Real-World Problem and Industry Context 🌍

## 3.1 The University Management Problem

Suppose we create three students.

```text
                 UNIVERSITY
                     |
             Student Management
                     |
          +----------+----------+
          |          |          |
          v          v          v
       STUDENT A  STUDENT B  STUDENT C
```

Each student has:

| Information | Student A | Student B | Student C |
|---|---|---|---|
| Name | Aman | Rahul | Priya |
| Roll Number | 101 | 102 | 103 |
| Age | 20 | 21 | 19 |
| University | ABC University | ABC University | ABC University |

Notice something.

The university name is identical for all three students.

If each object independently stores the same university name, we are conceptually duplicating shared information.

A class-level member can represent shared class information.

However, remember that duplication is not automatically a performance problem: the actual storage representation is language-dependent.

The important design question is ownership.

**Does this information belong to one student or to the student class as a whole?**

## 3.2 Industry Examples

| Application | Instance-Level Information | Shared/Class-Level Information |
|---|---|---|
| Banking | Account balance | Bank-wide configuration |
| University | Student name | University code |
| E-commerce | Product price | Tax configuration |
| Gaming | Player health | Shared game configuration |
| Networking | Connection state | Protocol defaults |
| Logging | Logger instance state | Shared logging configuration |
| Software Framework | Object-specific settings | Framework-wide constants |

A class-level member is useful when the information or operation genuinely belongs at class scope.

---

# 4. Understanding Instance Members 🧠

## 4.1 What Is an Instance Member?

An instance member is a member associated with an individual object.

Each object has its own instance data.

Example:

```cpp
class Student {
public:
    string name;
    int age;
};
```

Create two objects:

```cpp
Student s1;
Student s2;

s1.name = "Aman";
s1.age = 20;

s2.name = "Rahul";
s2.age = 21;
```

Now:

```text
              STUDENT CLASS
                    |
              +-----+-----+
              |           |
              v           v
           OBJECT S1    OBJECT S2
              |           |
           +--+--+     +--+--+
           |     |     |     |
           v     v     v     v
          Aman  20   Rahul   21
```

Each object maintains its own state.

Changing `s1.name` does not automatically change `s2.name`.

## 4.2 Instance Variables

Instance variables store object-specific information.

Example:

```cpp
class Student {
public:
    string name;
    int rollNumber;
    double marks;
};
```

Each object has its own values for these members.

## 4.3 Instance Methods

An instance method operates on a particular object.

Example:

```cpp
class Student {
public:
    string name;

    void introduce() {
        cout << "My name is " << name << endl;
    }
};
```

Usage:

```cpp
Student s1;
s1.name = "Aman";

Student s2;
s2.name = "Rahul";

s1.introduce();
s2.introduce();
```

Output:

```text
My name is Aman
My name is Rahul
```

The same method operates on different object states.

## 4.4 The Hidden Idea: `this`

In languages such as C++, Java and C#, an instance method has access to the current object.

In C++:

```cpp
class Student {
public:
    string name;

    void display() {
        cout << this->name;
    }
};
```

`this` points to the current object in a non-static C++ member function.

Conceptually:

```text
          s1.display()
                |
                v
          CURRENT OBJECT
                |
                v
          this → s1
```

When `s2.display()` executes, the current object is `s2`.

Python uses an explicit first parameter conventionally named `self`.

JavaScript instance methods use `this`, with behaviour determined by how the method is called.

Rust methods can receive `&self`, `&mut self` or `self`.

Go methods can use value or pointer receivers.

These mechanisms are related conceptually but are not identical language features.

---

# 5. Understanding Static Members 🏛️

## 5.1 What Is a Static Member?

A static member is associated with a class rather than with an individual instance in languages that support class-level static members.

Consider:

```cpp
class Student {
public:
    static int totalStudents;
};
```

Here, `totalStudents` is a static data member.

It represents information shared at the class level.

## 5.2 Visualisation: The Shared Notice Board

Imagine a university notice board.

Every student can look at it.

But the notice board is not a separate personal notice board owned by each student.

```text
                STUDENT CLASS
                      |
                      v
              SHARED NOTICE BOARD
                      |
                      v
              totalStudents = 500
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       STUDENT A   STUDENT B   STUDENT C
```

The static member belongs to the class-level structure.

Every student object can access it according to the language's access rules.

## 5.3 Instance vs Static

| Instance Member | Static Member |
|---|---|
| Associated with an individual object | Associated with the class |
| Each object has its own instance state | One class-level member in the usual static-member model |
| Accessed through an object | Commonly accessed through the class |
| Instance methods operate on a current object | Static methods do not receive an ordinary instance receiver |
| Can directly access instance members | Cannot directly access instance members without an object/reference |

---

# 6. Static Data Members in C++ 💻

Let's understand this carefully.

## 6.1 Declaration

```cpp
class Student {
public:
    static int totalStudents;
};
```

This declares a static data member.

For a traditional out-of-class definition:

```cpp
int Student::totalStudents = 0;
```

The `Student::` notation is the scope resolution operator.

It identifies the member as belonging to the `Student` class.

## 6.2 Complete Example

```cpp
#include <iostream>
using namespace std;

class Student {
public:
    string name;

    static int totalStudents;

    Student(string n) {
        name = n;
        totalStudents++;
    }

    void display() {
        cout << name << endl;
    }
};

int Student::totalStudents = 0;

int main() {
    Student s1("Aman");
    Student s2("Rahul");
    Student s3("Priya");

    cout << "Total students: "
         << Student::totalStudents << endl;

    return 0;
}
```

Output:

```text
Total students: 3
```

## 6.3 How Does It Work?

Initially:

```text
totalStudents = 0
```

Create `s1`:

```text
totalStudents = 1
```

Create `s2`:

```text
totalStudents = 2
```

Create `s3`:

```text
totalStudents = 3
```

Visualisation:

```text
          Student CLASS
                |
                v
       totalStudents = 3
                |
       +--------+--------+
       |        |        |
       v        v        v
      s1       s2       s3
      |        |        |
     Aman    Rahul    Priya
```

The static counter is shared by all three objects.

## 6.4 Important: Modern C++ `inline static`

Since C++17, we can define certain static data members directly inside the class using `inline static`.

Example:

```cpp
class Student {
public:
    inline static int totalStudents = 0;
};
```

This avoids requiring a separate out-of-class definition for that member.

---

# 7. Static Methods in C++ ⚙️

## 7.1 What Is a Static Method?

A static member function belongs to the class rather than a particular object.

Example:

```cpp
class Calculator {
public:
    static int add(int a, int b) {
        return a + b;
    }
};
```

Call it:

```cpp
int result = Calculator::add(10, 20);
```

Output:

```text
30
```

Notice that we did not create a `Calculator` object.

## 7.2 Why?

The operation does not require the state of an individual calculator object.

It only needs two input numbers.

## 7.3 Static Method Visualisation

```text
              CALCULATOR CLASS
                     |
                     v
               STATIC METHOD
                     |
                     v
               add(10, 20)
                     |
                     v
                    30
```

## 7.4 Static Method Rules in C++

A static member function:

- Belongs to the class.
- Does not have an ordinary `this` pointer.
- Cannot directly access non-static members.
- Can directly access static members.
- Can be called through the class name.
- Can also be called through an object, although class-qualified access is generally clearer.

Example:

```cpp
class Demo {
public:
    int value = 10;

    static int count;

    static void show() {
        cout << count;

        // cout << value; // Invalid
    }
};

int Demo::count = 5;
```

Why is accessing `value` directly invalid?

Because `value` belongs to an individual object.

A static method does not automatically know which object you mean.

### Correct Way to Access Instance State

Pass an object reference.

```cpp
class Demo {
public:
    int value = 10;

    static void show(Demo& obj) {
        cout << obj.value;
    }
};
```

Usage:

```cpp
Demo d;
Demo::show(d);
```

---

# 8. Static vs Non-Static Memory and Behaviour 🧱

A conceptual comparison:

```text
                  CLASS
                    |
           +--------+--------+
           |                 |
           v                 v
      INSTANCE STATE     CLASS STATE
           |                 |
           v                 v
      Object-specific    Shared static
           |                 |
       +---+---+             |
       |       |             |
       v       v             v
      s1      s2        totalStudents
```

For C++, non-static data members are subobjects of individual class objects.

Static data members exist separately from individual object instances.

Do not assume every language uses exactly the same physical memory layout.

The language defines the semantics; implementation details may differ.

---

# 9. Static Members and Constructors

Static members are not normally initialised separately by every object constructor.

Consider:

```cpp
#include <iostream>
using namespace std;

class Student {
public:
    inline static int count = 0;

    Student() {
        count++;
    }
};

int main() {
    Student a;
    Student b;

    cout << Student::count;
}
```

Output:

```text
2
```

Why?

- Static member `count` begins with its class-level initialisation.
- Each constructor increments the same member.
- Both objects update the shared counter.

## 9.1 What About Destructors?

We can also decrement the counter when an object is destroyed.

```cpp
#include <iostream>
using namespace std;

class Student {
public:
    inline static int activeStudents = 0;

    Student() {
        activeStudents++;
    }

    ~Student() {
        activeStudents--;
    }
};
```

Usage:

```cpp
int main() {
    Student a;

    {
        Student b;
        cout << Student::activeStudents << endl;
    }

    cout << Student::activeStudents << endl;
}
```

Output:

```text
2
1
```

This is a simplified demonstration of tracking active object instances.

In real systems, such counters need careful consideration of copying, moving, exceptions, concurrency and what exactly counts as an active instance.

---

# 10. Static Members and Copying Objects

Consider:

```cpp
class Student {
public:
    string name;

    inline static int total = 0;

    Student(string n) : name(n) {
        total++;
    }
};
```

Now:

```cpp
Student s1("Aman");
Student s2 = s1;
```

What happens to `total`?

With the implicitly generated copy constructor, copying `s1` into `s2` does not execute the user-defined constructor shown above.

Therefore, `total` is not automatically incremented by that constructor body.

If the counter is meant to represent live instances, copy and move construction and destruction must all be designed consistently.

This is an important engineering lesson:

**A static counter is only correct if its update rules match the lifecycle and copy semantics of the class.**

---

# 11. Class Variables and Instance Variables in Python 🐍

Python uses a different model and terminology.

## 11.1 Instance Attributes

```python
class Student:
    def __init__(self, name):
        self.name = name
```

Here, `name` is stored on each instance.

Example:

```python
s1 = Student("Aman")
s2 = Student("Rahul")
```

Conceptually:

```text
        s1.name = "Aman"
        s2.name = "Rahul"
```

## 11.2 Class Attributes

A class attribute is defined on the class.

```python
class Student:
    university = "ABC University"

    def __init__(self, name):
        self.name = name
```

Now:

```python
s1 = Student("Aman")
s2 = Student("Rahul")

print(Student.university)
print(s1.university)
print(s2.university)
```

All three lookups can resolve to the same class attribute.

## 11.3 Visualisation

```text
                Student CLASS
                     |
                     v
         university = ABC University
                     |
              +------+------+
              |             |
              v             v
             s1            s2
              |             |
              v             v
          name=Aman     name=Rahul
```

## 11.4 Important Python Behaviour

Python instance attribute lookup can find attributes through the class when they are not shadowed by an instance attribute.

Example:

```python
class Student:
    university = "ABC University"

s1 = Student()

s1.university = "XYZ University"
```

Now:

```python
print(s1.university)
print(Student.university)
```

Output:

```text
XYZ University
ABC University
```

Why?

The assignment created an instance attribute named `university` on `s1`.

It did not change the class attribute.

This is called attribute shadowing.

## 11.5 Mutable Class Attribute Warning ⚠️

Consider:

```python
class Student:
    subjects = []
```

Now:

```python
s1 = Student()
s2 = Student()

s1.subjects.append("Mathematics")

print(s2.subjects)
```

Output:

```text
['Mathematics']
```

Why?

Both instances resolve `subjects` to the same mutable class-level list.

This can create surprising shared-state behaviour.

If each student needs an independent list, initialise it on the instance:

```python
class Student:
    def __init__(self):
        self.subjects = []
```

Now each student gets a separate list.

---

# 12. Static Methods and Class Methods in Python

Python provides two important method decorators.

1. `@staticmethod`
2. `@classmethod`

They are related but different.

## 12.1 Static Method

A static method does not automatically receive an instance or class as its first argument.

Example:

```python
class Calculator:

    @staticmethod
    def add(a, b):
        return a + b
```

Usage:

```python
print(Calculator.add(10, 20))
```

Output:

```text
30
```

It does not need object-specific state or automatic class access.

## 12.2 Class Method

A class method receives the class as its first argument.

Conventionally, this parameter is named `cls`.

Example:

```python
class Student:

    university = "ABC University"

    @classmethod
    def show_university(cls):
        print(cls.university)
```

Usage:

```python
Student.show_university()
```

Output:

```text
ABC University
```

## 12.3 Visualisation

```text
                 PYTHON CLASS
                       |
          +------------+------------+
          |                         |
          v                         v
     STATIC METHOD             CLASS METHOD
          |                         |
          v                         v
       No automatic                 cls
       first argument               |
                                    v
                               CLASS OBJECT
```

## 12.4 Comparison

| Feature | Instance Method | Static Method | Class Method |
|---|---|---|---|
| Decorator | None | `@staticmethod` | `@classmethod` |
| First parameter | `self` | None automatically | `cls` |
| Receives instance automatically | Yes | No | No |
| Receives class automatically | Through `type(self)` if needed | No | Yes |
| Typical use | Instance behaviour | Independent utility operation | Class-level behaviour |

## 12.5 Class Method as Alternative Constructor

This is a common Python pattern.

```python
class Student:

    def __init__(self, name, age):
        self.name = name
        self.age = age

    @classmethod
    def from_string(cls, data):
        name, age = data.split(",")
        return cls(name, int(age))
```

Usage:

```python
s1 = Student.from_string("Aman,20")

print(s1.name)
print(s1.age)
```

Output:

```text
Aman
20
```

Why use `cls` instead of directly writing `Student`?

Because `cls` supports subclass-aware construction.

A subclass can inherit the factory method and receive an instance of the subclass when the method is called on that subclass.

---

# 13. Java Static Members ☕

Java has explicit static fields and static methods.

## 13.1 Static Variable

```java
class Student {
    String name;

    static int totalStudents = 0;

    Student(String name) {
        this.name = name;
        totalStudents++;
    }
}
```

Usage:

```java
public class Main {
    public static void main(String[] args) {

        Student s1 = new Student("Aman");
        Student s2 = new Student("Rahul");

        System.out.println(Student.totalStudents);
    }
}
```

Output:

```text
2
```

## 13.2 Static Method

```java
class Calculator {

    static int add(int a, int b) {
        return a + b;
    }
}
```

Usage:

```java
int result = Calculator.add(10, 20);
```

## 13.3 Java Static Method Restrictions

A static method:

- Does not receive an instance `this`.
- Cannot directly access non-static instance fields.
- Can directly access static fields.
- Can be called through the class name.

## 13.4 Java Static Initialisation Block

Java also supports static initialisation blocks.

```java
class University {

    static String name;

    static {
        name = "ABC University";
        System.out.println("Static initialisation");
    }
}
```

The static initialisation block executes as part of class initialisation.

The JVM's class initialisation process is more nuanced than simply saying it always runs at program startup: class initialisation occurs when the class is actively used under the Java language rules.

---

# 14. C# Static Members

C# supports static fields, methods, properties and classes.

Example:

```csharp
class Student {
    public string Name;

    public static int TotalStudents = 0;

    public Student(string name) {
        Name = name;
        TotalStudents++;
    }
}
```

Usage:

```csharp
Student s1 = new Student("Aman");
Student s2 = new Student("Rahul");

Console.WriteLine(Student.TotalStudents);
```

Output:

```text
2
```

## 14.1 Static Class

C# supports static classes.

```csharp
static class Calculator {

    public static int Add(int a, int b) {
        return a + b;
    }
}
```

Usage:

```csharp
int result = Calculator.Add(10, 20);
```

A C# static class:

- Cannot be instantiated.
- Can contain only static members.
- Is useful for groups of stateless utility operations.

---

# 15. JavaScript and TypeScript Static Members 🌐

JavaScript supports static class fields and methods.

## 15.1 JavaScript Example

```javascript
class Student {
    static totalStudents = 0;

    constructor(name) {
        this.name = name;
        Student.totalStudents++;
    }

    static showTotal() {
        console.log(Student.totalStudents);
    }
}
```

Usage:

```javascript
const s1 = new Student("Aman");
const s2 = new Student("Rahul");

Student.showTotal();
```

Output:

```text
2
```

## 15.2 Instance vs Static

- `this.name` is associated with an instance.
- `Student.totalStudents` is class-level static state.

## 15.3 Static Methods and `this`

In JavaScript, a static method's `this` is determined by the call receiver.

When called as:

```javascript
Student.showTotal();
```

`this` inside the static method refers to `Student`.

Static methods do not receive an individual instance automatically.

## 15.4 TypeScript Example

```typescript
class Student {
    static totalStudents = 0;

    constructor(public name: string) {
        Student.totalStudents++;
    }

    static getTotal(): number {
        return Student.totalStudents;
    }
}
```

TypeScript adds static type checking to JavaScript's class model.

The static field is still part of the JavaScript runtime class.

---

# 16. Kotlin Static-Like Class-Level Members

Kotlin does not use Java-style `static` member declarations.

Instead, it provides mechanisms such as:

- Companion objects.
- Top-level declarations.
- Object declarations.

## 16.1 Companion Object

```kotlin
class Student(val name: String) {

    companion object {
        var totalStudents = 0
    }

    init {
        totalStudents++
    }
}
```

Usage:

```kotlin
val s1 = Student("Aman")
val s2 = Student("Rahul")

println(Student.totalStudents)
```

Output:

```text
2
```

## 16.2 Important Difference

A companion object is an object associated with the class.

It is not simply identical to Java's static field model, even though it can serve similar design purposes.

---

# 17. Swift Type Properties and Type Methods 🍎

Swift supports type-level properties and methods.

They are declared using `static` or, in appropriate class contexts, `class`.

## 17.1 Type Property

```swift
class Student {
    static var totalStudents = 0

    let name: String

    init(name: String) {
        self.name = name
        Student.totalStudents += 1
    }
}
```

## 17.2 Type Method

```swift
class Calculator {
    static func add(_ a: Int, _ b: Int) -> Int {
        return a + b
    }
}
```

Usage:

```swift
let result = Calculator.add(10, 20)
```

## 17.3 `static` vs `class`

In Swift:

- `static` defines a type member that cannot be overridden in the same way as a class-dispatched type method.
- `class` can be used for overridable type methods and computed type properties in class contexts.

This distinction is important when designing inheritance-aware APIs.

---

# 18. Go: Package-Level State and Methods

Go does not have conventional class-based static members.

Go uses:

- Structs.
- Methods.
- Package-level declarations.
- Package-level variables.
- Functions.

Example:

```go
package main

import "fmt"

type Student struct {
    Name string
}

var totalStudents int

func NewStudent(name string) *Student {
    totalStudents++

    return &Student{
        Name: name,
    }
}

func main() {
    s1 := NewStudent("Aman")
    s2 := NewStudent("Rahul")

    fmt.Println(s1.Name)
    fmt.Println(s2.Name)
    fmt.Println(totalStudents)
}
```

Here:

- `Name` is object-specific data.
- `totalStudents` is package-level state.
- `NewStudent` is a package-level constructor-style function.

Do not describe Go's package-level variable as exactly the same language feature as a C++ static data member.

They can serve similar purposes but have different ownership and organisation semantics.

---

# 19. Rust: Associated Functions and Associated Constants 🦀

Rust does not have conventional static class members.

Instead, it provides associated functions and associated constants.

## 19.1 Associated Function

```rust
struct Calculator;

impl Calculator {
    fn add(a: i32, b: i32) -> i32 {
        a + b
    }
}

fn main() {
    let result = Calculator::add(10, 20);

    println!("{}", result);
}
```

Notice:

- There is no `self` parameter.
- The function is associated with the type.
- It can be called through `Calculator::add()`.

## 19.2 Associated Constant

```rust
struct Student;

impl Student {
    const UNIVERSITY: &'static str = "ABC University";
}
```

Usage:

```rust
println!("{}", Student::UNIVERSITY);
```

## 19.3 Important Difference

Rust associated functions are not automatically equivalent to C++ static member functions.

Rust's ownership and type model differs from traditional class-based OOP.

---

# 20. Comprehensive Multi-Language Comparison 🌍

| Language | Instance-Level Data | Class/Type-Level Mechanism | Class-Level Method Mechanism |
|---|---|---|---|
| C++ | Non-static data members | Static data members | Static member functions |
| Java | Instance fields | Static fields | Static methods |
| Python | Instance attributes | Class attributes | `@classmethod`, `@staticmethod` |
| C# | Instance fields/properties | Static fields/properties | Static methods |
| JavaScript | Instance properties | Static fields | Static methods |
| TypeScript | Instance properties | Static fields | Static methods |
| Kotlin | Instance properties | Companion object | Companion functions |
| Swift | Instance properties | Type properties | Type methods |
| Go | Struct fields | Package-level declarations | Package-level functions |
| Rust | Struct fields | Associated constants and other type-level declarations | Associated functions |

**Engineering lesson:** Similar programming problems can have different idiomatic implementations across languages.

---

# 21. Constants and Static Members 🔒

A constant represents a value that cannot be changed through the relevant language mechanism after its initialisation or declaration.

Class-level constants are useful for shared fixed information.

## 21.1 C++

```cpp
class University {
public:
    static constexpr int MAX_STUDENTS = 5000;
};
```

## 21.2 Java

```java
class University {
    static final int MAX_STUDENTS = 5000;
}
```

## 21.3 Python

Python does not enforce constants through a dedicated `const` keyword.

A naming convention can be used:

```python
class University:
    MAX_STUDENTS = 5000
```

The uppercase name communicates that it should be treated as a constant, but the language does not prevent reassignment.

## 21.4 C#

```csharp
class University {
    public const int MaxStudents = 5000;
}
```

C# also provides `static readonly` for values assigned during initialisation and not subsequently reassigned.

## 21.5 Important Difference

`const`, `constexpr`, `final` and `readonly` do not have identical semantics across languages.

Understand each language's rules instead of assuming the keywords are interchangeable.

---

# 22. Shared State: Powerful but Dangerous ⚠️

Static members can be useful.

But shared mutable state introduces engineering risks.

Imagine:

```cpp
class Bank {
public:
    inline static double totalBalance = 0;
};
```

Now multiple account objects modify this shared value.

Potential problems include:

- Incorrect updates.
- Race conditions.
- Difficult testing.
- Hidden dependencies.
- Tight coupling.
- Unexpected changes from unrelated objects.

## 22.1 The Race Condition Problem

Imagine two threads update the same shared counter.

```text
                SHARED COUNTER
                      |
              count = 10
                      |
              +-------+-------+
              |               |
              v               v
            THREAD A        THREAD B
              |               |
              v               v
           Read 10          Read 10
              |               |
              v               v
           Add 1            Add 1
              |               |
              +-------+-------+
                      |
                      v
             BOTH WRITE 11
                      |
                      v
             EXPECTED 12
             ACTUAL   11
```

This is a simplified illustration of a lost-update race.

In concurrent C++ programs, unsynchronised conflicting accesses to ordinary non-atomic shared variables can cause a data race and undefined behaviour.

## 22.2 Possible Solutions

Depending on the problem:

- Use atomic variables.
- Use mutexes.
- Protect shared state behind an abstraction.
- Avoid unnecessary shared mutable state.
- Use immutable configuration.
- Use message passing or other concurrency models.

Example in C++:

```cpp
#include <atomic>

class Counter {
public:
    inline static std::atomic<int> count = 0;
};
```

Atomic operations provide specific concurrency guarantees.

They do not automatically make every multi-step operation logically correct.

---

# 23. Static Utility Classes

A utility class groups related operations that do not require an individual object.

Example:

```cpp
class MathUtils {
public:
    static int square(int n) {
        return n * n;
    }

    static int cube(int n) {
        return n * n * n;
    }
};
```

Usage:

```cpp
cout << MathUtils::square(5);
```

Output:

```text
25
```

Other possible utility classes:

- StringUtils.
- DateUtils.
- FileUtils.
- ValidationUtils.
- ConversionUtils.

However, do not create utility classes automatically.

A free function or module-level function may be more idiomatic in some languages.

---

# 24. Static Members vs Singleton Pattern

These concepts are related but different.

## 24.1 Static Members

Static members provide class-level data or operations.

They do not automatically mean the class can have only one object.

## 24.2 Singleton Pattern

A singleton is a design pattern intended to provide one controlled instance of a particular service or type within a defined scope.

Conceptual model:

```text
              APPLICATION
                   |
                   v
              SINGLETON
                   |
          +--------+--------+
          |        |        |
          v        v        v
        Module A Module B Module C
```

The modules access the same controlled instance.

## 24.3 Important Difference

| Static Member | Singleton |
|---|---|
| Class-level member | Object-creation and access pattern |
| May store shared data | Provides a shared instance |
| Does not inherently create one object | Intends to control instance count |
| Can be used without an object | Requires an object |
| Language feature in several languages | Design pattern |

Singletons introduce trade-offs such as global state, testing difficulty and lifecycle complexity.

Do not use them just because a class has shared information.

Design patterns will be studied later in Stage VII.

---

# 25. Object-Level vs Class-Level Ownership

Before adding a static member, ask:

1. Does this information belong to one object?
2. Is the information shared by all objects?
3. Should it change during program execution?
4. Who is allowed to modify it?
5. Does it need thread safety?
6. Should it instead belong to a separate service or configuration object?

### Decision Visualisation

```text
             NEW CLASS MEMBER
                    |
                    v
          WHO OWNS THIS DATA?
                    |
             +------+------+
             |             |
             v             v
        ONE OBJECT     WHOLE CLASS
             |             |
             v             v
        INSTANCE        CLASS-LEVEL
          MEMBER           MEMBER
```

If the information belongs to an entire application rather than one class, a class-level static member may not be the correct design.

Ownership should follow the domain and architecture.

---

# 26. Practical Coding Laboratory 🧪

## Lab 01 — Student Instance Members

Create a `Student` class.

Required members:

- Name.
- Roll number.
- Age.

Create three objects.

Give each object different values.

Print all object information.

**Goal:** Demonstrate independent instance state.

## Lab 02 — Static Student Counter

Add:

```cpp
static int totalStudents;
```

Increment it in the constructor.

Create five objects.

Print the shared counter.

**Goal:** Understand shared class-level data.

## Lab 03 — Static Calculator

Create a `Calculator` class with:

- `add()`.
- `subtract()`.
- `multiply()`.
- `divide()`.

Make the operations static.

**Goal:** Understand operations that do not require instance state.

## Lab 04 — Python Class Attribute

Create:

```python
class Student:
    university = "ABC University"
```

Create two instances.

Modify the class attribute.

Then shadow it on one instance.

Observe the difference.

**Goal:** Understand Python attribute lookup.

## Lab 05 — Python Class Method

Implement:

```python
@classmethod
def from_string(cls, data):
    ...
```

Use it to construct a student from a comma-separated string.

**Goal:** Understand class-aware construction.

## Lab 06 — Shared Counter and Concurrency

Create a multithreaded counter.

Compare:

- Ordinary shared integer.
- Atomic counter.
- Mutex-protected counter.

**Goal:** Understand shared-state correctness.

---

# 27. Problem-Solving and Optimisation 🧠

## Problem 01 — Instance or Static?

Consider:

```cpp
class Student {
public:
    string name;
    static int totalStudents;
};
```

Which member is instance-level?

**Answer:**

`name` is an instance member.

`totalStudents` is a static member.

## Problem 02 — Static Method Error

Consider:

```cpp
class Demo {
public:
    int value = 10;

    static void show() {
        cout << value;
    }
};
```

Why is this invalid?

**Answer:**

`value` is a non-static member.

The static function has no current object from which to obtain `value`.

## Problem 03 — Shared State

Two objects modify the same static variable.

Does each object have a separate copy?

**Answer:**

No.

They refer to the same class-level static member.

## Problem 04 — Python Attribute Shadowing

```python
class Student:
    university = "ABC"

s1 = Student()
s2 = Student()

s1.university = "XYZ"
```

What is:

```python
print(s2.university)
```

**Answer:**

```text
ABC
```

The assignment created an instance attribute on `s1`, leaving the class attribute unchanged.

## Problem 05 — Static vs Singleton

Does a class with only static methods automatically implement the singleton pattern?

**Answer:**

No.

Static methods do not require a singleton object.

A singleton pattern controls access to an instance.

---

# 28. Requirements and Design Exercise 🏗️

## Project: University Student Registry

### Scenario

A university wants a student management component.

Every student has:

- Name.
- Roll number.
- Age.
- Department.

The university also needs:

- University name.
- University code.
- Student registration count.
- Maximum permitted student count.

### Functional Requirements

1. Register students.
2. Store individual student information.
3. Track the registration count.
4. Display university information.
5. Validate registration limits.
6. Support student lookup.

### Design Classification

| Data | Proposed Ownership |
|---|---|
| Student name | Instance |
| Roll number | Instance |
| Age | Instance |
| Department | Instance |
| University name | Class-level or separate University entity, depending on domain design |
| University code | Class-level or separate University entity |
| Registration count | Shared class-level counter or dedicated registry state |
| Maximum permitted count | Class-level constant/configuration or registry configuration |

### Important Design Question

Should a university's total registration count belong to `Student`?

Not necessarily.

If registration is managed by a university-wide registry service, that service may be the better owner of the count.

A static counter is useful for learning the concept, but professional design must consider domain ownership.

### Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
CLASS_DESIGN.md
MEMBER_OWNERSHIP.md
CLASS_DIAGRAM.md
DESIGN_DECISIONS.md
TEST_PLAN.md
PROJECT_REVIEW.md
```

---

# 29. Professional Engineering Workflow 💼

## Internship-Style Assignment

**Task ID:** `STAGE-II-M11-A01`

**Title:** Design a Multi-Language Class-Level Configuration Component.

### Task Description

Develop a component that stores individual user information while exposing shared configuration.

### Required Features

- Individual user state.
- Shared application information.
- Class-level constants.
- Static or equivalent utility operations.
- Controlled access.
- Correct handling of shared mutable state.

### Required Implementations

**Implementation A — C++**

Demonstrate:

- Instance variables.
- Static data members.
- Static methods.
- `static constexpr`.
- Encapsulation.

**Implementation B — Python**

Demonstrate:

- Instance attributes.
- Class attributes.
- `@staticmethod`.
- `@classmethod`.
- Attribute shadowing.

**Implementation C — Choose One**

- Java.
- C#.
- TypeScript.
- Kotlin.
- Swift.

### Expected Documentation

```text
CLASS_LEVEL_DESIGN.md
INSTANCE_STATE_DESIGN.md
SHARED_STATE_ANALYSIS.md
LANGUAGE_COMPARISON.md
TEST_REPORT.md
```

## Professional Workflow

```text
          REQUIREMENT
               |
               v
        IDENTIFY THE DATA
               |
               v
        DETERMINE OWNERSHIP
               |
          +----+----+
          |         |
          v         v
       INSTANCE   CLASS-LEVEL
          |         |
          +----+----+
               |
               v
          DESIGN API
               |
               v
         IMPLEMENTATION
               |
               v
          TESTING
               |
               v
          CODE REVIEW
               |
               v
           DELIVERY
```

## Git Practice

```bash
git switch -c feature/class-level-members

git add .

git commit -m "feat: implement class-level and instance members"

git push -u origin feature/class-level-members
```

Suggested pull request discussion:

- Which members are instance-level?
- Which members are class-level?
- Why was each member assigned that ownership?
- Is shared state mutable?
- Are concurrency risks relevant?
- Which tests verify correct behaviour?

---

# 30. Testing and Quality Assurance 🧪

## 30.1 Test Cases

| Test | Expected Result |
|---|---|
| Create two objects | Independent instance state |
| Modify first object | Second object's state remains unchanged |
| Update static counter | Shared value changes |
| Call static method through class | Method executes |
| Access instance field from static C++ method directly | Compilation error |
| Python class attribute lookup | Resolves class attribute when not shadowed |
| Python instance shadowing | Instance value takes precedence |
| Python class method | Receives class through `cls` |
| Static constant access | Value available according to language rules |
| Concurrent shared updates | Correctness depends on synchronisation strategy |

## 30.2 Quality Checklist

- [ ] Instance state is genuinely object-specific.
- [ ] Class-level state has a clear owner.
- [ ] Static methods do not depend on hidden instance state.
- [ ] Constants are used appropriately.
- [ ] Shared mutable state is controlled.
- [ ] Concurrency risks are considered.
- [ ] Access control is correct.
- [ ] Language-specific semantics are understood.
- [ ] Tests cover object and class behaviour.
- [ ] Documentation explains member ownership.

---

# 31. Debugging and Code Review 🔧

Consider:

```cpp
class Student {
public:
    static int count;

    Student() {
        count++;
    }

    ~Student() {
        count--;
    }
};

int Student::count = 0;
```

This looks reasonable.

But what happens if an object is copied?

The default copy constructor does not increment `count`.

Now the count may no longer represent the number of live objects.

### Code Review Questions

1. What does the counter represent?
2. Does copying an object update it?
3. Does moving an object update it?
4. Does destruction decrement it?
5. Are exceptions handled correctly?
6. Can multiple threads update it?
7. Should the counter exist in this class at all?

### Engineering Lesson

A static member may look simple, but its correctness depends on the lifecycle and ownership rules of the surrounding system.

---

# 32. Industry Applications 🌐

## 32.1 Banking Systems

A banking application may use instance-level state for account-specific information.

For example:

```text
ACCOUNT A
  |
  +-- Account Number
  +-- Balance

ACCOUNT B
  |
  +-- Account Number
  +-- Balance
```

Shared bank configuration should have an explicit owner.

A static field should not automatically be used for all bank-wide information.

## 32.2 Logging Systems

A logging utility may provide class-level operations.

However, a real logging framework may use logger instances, configuration objects, asynchronous queues and shared sinks.

## 32.3 Game Development

Player objects may maintain independent health and position.

Game configuration may be shared across many entities.

## 32.4 Android Engineering

Android applications commonly use:

- Companion objects in Kotlin.
- Static fields and methods in Java.
- Instance-level Activity and ViewModel state.

Shared mutable state should be carefully designed around lifecycle and concurrency.

## 32.5 Web Applications

Static methods can provide utility operations.

Shared application configuration is often better represented through dependency injection or dedicated configuration services rather than uncontrolled global mutable fields.

---

# 33. Advanced Engineering Concepts 🔬

## 33.1 Static Initialisation Order in C++

C++ programs can have multiple static and global objects.

Their initialisation order across different translation units can be problematic when one object depends on another.

This is commonly known as the static initialisation order fiasco.

It can be avoided through appropriate design techniques, including function-local static objects when suitable.

Example:

```cpp
class Configuration {
public:
    static Configuration& instance() {
        static Configuration config;
        return config;
    }
};
```

This illustrates a function-local static object.

Its initialisation occurs the first time control passes through its declaration.

In modern C++, initialisation of function-local statics is thread-safe.

However, this example also resembles a singleton and should not be adopted automatically.

## 33.2 Static Lifetime

In C++, static storage duration generally means the storage lasts for the duration of the program.

Static data members have static storage duration.

Their initialisation and destruction are governed by the language's static initialisation and termination rules.

This differs from an ordinary local object with automatic storage duration.

## 33.3 Thread-Local Storage

Sometimes we need one value per thread rather than one value shared by every thread.

C++ supports:

```cpp
thread_local int requestCount = 0;
```

Each thread has its own instance of this variable.

Visualisation:

```text
               APPLICATION
                    |
          +---------+---------+
          |                   |
          v                   v
       THREAD A            THREAD B
          |                   |
          v                   v
     requestCount = 5    requestCount = 8
```

This is different from ordinary shared static state.

## 33.4 Static vs Thread-Local vs Instance

| Concept | Ownership |
|---|---|
| Instance member | Individual object |
| Static member | Class-level |
| Thread-local variable | Individual thread |

These are three different ownership models.

---

# 34. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Understanding

1. Define instance member.
2. Define static member.
3. Differentiate instance variables and class variables.
4. Explain static methods.
5. What is shared state?
6. What is attribute shadowing in Python?
7. What is a Python class method?
8. What is the difference between static and singleton?
9. What is thread-local storage?
10. Explain static initialisation.

### T2 — Programming

1. Create a C++ class with instance members.
2. Implement a static counter.
3. Implement static utility functions.
4. Create a Java static field and method.
5. Implement Python class attributes.
6. Implement Python `@classmethod`.
7. Implement a TypeScript static method.
8. Demonstrate Kotlin companion objects.

### T3 — Language Comparison

1. Compare C++ static members and Go package-level declarations.
2. Compare Python class methods and static methods.
3. Compare Java static methods and Kotlin companion functions.
4. Explain Swift type properties.
5. Explain Rust associated functions.

### T4 — Engineering Reasoning

1. When should a member be static?
2. Why can mutable shared state be dangerous?
3. Why might a static counter be incorrect after object copying?
4. Why should class-level state have a clear owner?
5. How can race conditions affect shared counters?

## Professional Assessment

| Assessment | Objective |
|---|---|
| P1 — Requirements | Identify state ownership |
| P2 — Design | Classify instance and shared information |
| P3 — Implementation | Develop the class-level component |
| P4 — Quality | Test state correctness |
| P5 — Delivery | Document and review the implementation |

---

# 35. Mastery and Progress Tracker 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Instance Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Instance Methods | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Static Data Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Static Methods | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| C++ Static Initialisation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Python Class Attributes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Python Class Methods | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Java Static Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| C# Static Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| JavaScript/TypeScript Static Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Kotlin Companion Objects | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Swift Type Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Go Package-Level State | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Rust Associated Functions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Shared-State Design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Concurrency Awareness | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional Delivery | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 36. Completion Criteria and Next Steps 🏁

## Technical Completion

- [ ] Understand class and object ownership.
- [ ] Understand instance members.
- [ ] Understand static members.
- [ ] Implement C++ static data members.
- [ ] Implement C++ static methods.
- [ ] Understand static initialisation.
- [ ] Understand Python class attributes.
- [ ] Understand attribute shadowing.
- [ ] Implement Python static methods.
- [ ] Implement Python class methods.
- [ ] Understand Java static members.
- [ ] Understand C# static classes.
- [ ] Understand JavaScript and TypeScript static members.
- [ ] Understand Kotlin companion objects.
- [ ] Understand Swift type properties and methods.
- [ ] Understand Go package-level declarations.
- [ ] Understand Rust associated functions.
- [ ] Understand shared mutable state.
- [ ] Understand thread-local storage.
- [ ] Understand concurrency implications.

## Professional Completion

- [ ] Identify the correct owner of each member.
- [ ] Justify instance versus class-level state.
- [ ] Design controlled shared state.
- [ ] Document member ownership.
- [ ] Implement and test a class-level component.
- [ ] Review shared-state risks.
- [ ] Compare language-specific implementations.
- [ ] Complete the internship-style assignment.

---

# 37. Final Mental Model 🧠

Let's compress the entire module into one picture.

```text
                  CLASS
                    |
          +---------+---------+
          |                   |
          v                   v
    INSTANCE MEMBERS      STATIC MEMBERS
          |                   |
          v                   v
    OBJECT-SPECIFIC        CLASS-LEVEL
         STATE               STATE
          |                   |
     +----+----+              |
     |         |              |
     v         v              v
    s1        s2          SHARED DATA
     |         |              |
     v         v              v
    Aman     Rahul        totalStudents
     |         |              |
     +---------+--------------+
               |
               v
          CLASS BEHAVIOUR
```

Remember these principles:

1. Instance members belong to individual objects.
2. Static members belong to the class-level structure.
3. Instance methods operate on a particular object.
4. Static methods do not automatically receive an individual object.
5. Python class methods receive the class through `cls`.
6. Python class attributes can be shadowed by instance attributes.
7. Different languages provide different mechanisms for class-level behaviour.
8. Shared mutable state introduces concurrency and maintenance risks.
9. Static members are not the same thing as singleton objects.
10. Correct ownership is more important than simply choosing a keyword.

**The engineering principle:** Put information where it logically belongs: individual state on individual objects, and genuinely shared state at the appropriate shared ownership level. 🧩

---

# 38. Module 11 Final Status

| Component | Status |
|---|---|
| Instance Members | Documented |
| Instance Variables | Documented |
| Instance Methods | Documented |
| Static Members | Documented |
| Static Methods | Documented |
| C++ Static Data Members | Documented |
| C++ Static Initialisation | Documented |
| Static and Instance Memory Concepts | Documented |
| Python Class Attributes | Documented |
| Python Static Methods | Documented |
| Python Class Methods | Documented |
| Java Static Members | Documented |
| C# Static Members | Documented |
| JavaScript/TypeScript Static Members | Documented |
| Kotlin Companion Objects | Documented |
| Swift Type Members | Documented |
| Go Package-Level Declarations | Documented |
| Rust Associated Functions | Documented |
| Constants | Documented |
| Shared State | Documented |
| Singleton Distinction | Introduced |
| Thread-Local Storage | Introduced |
| Concurrency Risks | Introduced |
| Practical Coding Laboratories | Defined |
| Professional Workflow | Defined |
| Testing and QA | Defined |
| Internship Assignment | Defined |
| Engineering Assessment | Defined |
| Mastery Tracker | Defined |

---

# 39. What's Next? 🚀

## Module 12 — Abstract Data Types, Invariants and Information Hiding

In the next module, we'll explore an important transition:

**How do we design a class so that users understand what it does without needing to know how it internally works?**

We'll study:

- Abstract Data Types (ADTs).
- Data abstraction.
- Representation independence.
- Class invariants.
- Object invariants.
- Information hiding.
- Public interfaces.
- Internal implementation details.
- Contract-based design.
- Encapsulation at a deeper engineering level.

We'll connect these concepts to professional API design and real software architecture.

**Stage II Progress: Module 11 of 12.** 🎉
