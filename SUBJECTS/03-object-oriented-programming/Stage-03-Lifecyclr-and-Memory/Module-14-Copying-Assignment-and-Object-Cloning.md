# Module 14 — Copying, Assignment and Object Cloning 📋

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage III:** Lifecycle and Memory  
> **Module:** 14 of 48  
> **Technical Track:** Object Copying, Assignment Semantics and Cloning  
> **Professional Track:** Copy Correctness, Object Integrity and Code Review  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Training Level:** L1 Guided Developer Training → L2 Independent Feature Development

---

# 1. Welcome to the World of Copying! 🚀

Imagine you have a university management application.

You create a student:

```cpp
Student student1("Aman", 20);
```

Now the university wants to create another student record using the existing student's information.

You write:

```cpp
Student student2 = student1;
```

Simple, right? 😎

But wait!

What actually happened?

- Did the computer create a completely new object?
- Did it copy every value?
- Did it copy the memory address?
- Are both objects independent?
- If we modify `student2`, will `student1` also change?
- What happens if the original object contains pointers?
- Is copying the same as assignment?

These questions are the foundation of this module.

## 1.1 The Central Problem

Consider two student records:

```text
        ORIGINAL STUDENT
        +---------------+
        | Name: Aman    |
        | Age: 20       |
        | Marks: 90     |
        +---------------+
```

We want another student record with the same initial information.

There are different ways to achieve this.

### Possibility A — Independent Copy

```text
       STUDENT 1              STUDENT 2
     +------------+         +------------+
     | Aman       |         | Aman       |
     | Age: 20    |         | Age: 20    |
     | Marks: 90  |         | Marks: 90  |
     +------------+         +------------+

       Independent             Independent
          Object                  Object
```

Changing one object does not automatically change the other.

### Possibility B — Shared Internal Resource

```text
       STUDENT 1              STUDENT 2
     +------------+         +------------+
     | Name Ref   |         | Name Ref   |
     +------------+         +------------+
            |                     |
            +----------+----------+
                       |
                       v
                SHARED RESOURCE
                +-------------+
                | Aman        |
                +-------------+
```

Now both objects refer to the same resource.

Changing that shared resource can affect what both objects observe.

### Possibility C — Same Object, Two References

```text
        REFERENCE 1        REFERENCE 2
             |                  |
             +--------+---------+
                      |
                      v
                SAME OBJECT
                +-----------+
                | Aman      |
                | Age: 20   |
                +-----------+
```

There is only one object.

Two references provide access to it.

**These three situations are not equivalent.** 🧠

Understanding their differences is the central goal of Module 14.

---

# 2. Learning Objectives 🎯

By the end of this module, you should be able to:

1. Explain object copying in simple terms.
2. Differentiate object copying from reference assignment.
3. Understand initialization versus assignment.
4. Understand copy construction in C++.
5. Understand copy assignment in C++.
6. Understand compiler-generated copy operations.
7. Understand user-defined copy operations.
8. Differentiate copy construction and copy assignment.
9. Understand object cloning.
10. Compare copying behaviour across programming languages.
11. Understand Python's `copy` and `deepcopy`.
12. Understand Java's reference assignment and cloning.
13. Understand JavaScript object copying.
14. Understand Rust's `Copy` and `Clone` traits.
15. Identify situations where copying is expensive or unsafe.
16. Write tests that verify copy correctness.
17. Review object-copying implementations professionally.

---

# 3. Prerequisites and Knowledge Connections 📚

Before continuing, remember these concepts from previous modules:

| Previous Module | Connection |
|---|---|
| Module 07 | Classes and objects |
| Module 08 | Encapsulation |
| Module 09 | Constructors and object creation |
| Module 10 | Destructors and object lifetime |
| Module 11 | Static and instance members |
| Module 12 | ADTs and object invariants |
| Module 13 | Memory layout and storage duration |

The most important prerequisite is Module 13.

Remember:

- Objects occupy storage.
- Objects have lifetimes.
- Variables and pointers are not necessarily the objects they refer to.
- An object may contain other objects or references to other resources.

Now we will investigate what happens when objects are copied.

---

# 4. Conceptual Foundations — What Is Copying? 🧠

## 4.1 Definition

**Object copying is the process of creating or assigning an object using information obtained from another object.**

The exact meaning depends on the programming language and operation being used.

For example:

```cpp
int a = 10;
int b = a;
```

Here, `b` receives the value of `a`.

Conceptually:

```text
       a                   b
    +------+            +------+
    |  10  |            |  10  |
    +------+            +------+
```

Changing `b` does not change `a`.

```cpp
b = 50;
```

Now:

```text
       a                   b
    +------+            +------+
    |  10  |            |  50  |
    +------+            +------+
```

This is straightforward value copying.

But objects can contain much more complicated data.

## 4.2 Copying an Object

Consider:

```cpp
class Student {
public:
    int age;
    double marks;
};

int main() {
    Student first;

    first.age = 20;
    first.marks = 90.5;

    Student second = first;
}
```

The second object is initialized using the first object.

Conceptually:

```text
       FIRST                  SECOND
    +----------+           +----------+
    | age: 20  |           | age: 20  |
    |          |           |          |
    | marks:   |           | marks:   |
    | 90.5     |           | 90.5     |
    +----------+           +----------+
```

Both objects have their own non-static data members.

For this simple class, the compiler-generated copy constructor performs member-wise copying.

---

# 5. Two Different Operations: Copy Construction vs Copy Assignment 🔥

This is one of the most important distinctions in C++.

Let's understand it carefully.

## 5.1 Copy Construction

Copy construction creates a new object using an existing object.

Example:

```cpp
Student first;

Student second = first;
```

Here:

- `first` already exists.
- `second` is being created.
- The existing object provides the initial state.

The copy constructor is selected.

### Visualisation

```text
       EXISTING OBJECT
       +------------+
       | Student A  |
       +------------+
              |
              | Copy construction
              v
        NEW OBJECT
       +------------+
       | Student B  |
       +------------+
```

## 5.2 Copy Assignment

Copy assignment assigns information from an existing object to another object that already exists.

Example:

```cpp
Student first;
Student second;

second = first;
```

Here:

- `first` already exists.
- `second` already exists.
- The assignment operation updates `second`.

The copy assignment operator is selected when the operands are suitable for copy assignment.

### Visualisation

```text
       EXISTING OBJECT
       +------------+
       | Student A  |
       +------------+
              |
              | Copy assignment
              v
       EXISTING OBJECT
       +------------+
       | Student B  |
       | Updated    |
       +------------+
```

## 5.3 The Important Comparison

| Feature | Copy Constructor | Copy Assignment |
|---|---|---|
| Purpose | Creates a new object | Updates an existing object |
| Target object | Does not exist yet | Already exists |
| Common syntax | `Student b = a;` | `b = a;` |
| C++ special member | Copy constructor | Copy assignment operator |
| Initialisation | Yes | No |
| Assignment | No | Yes |

### Memory Trick 🧠

**Construction = New object.**

**Assignment = Existing object gets updated.**

Do not confuse these operations simply because both use another object as their source.

---

# 6. C++ Copy Construction — Understanding the Mechanism ⚙️

C++ provides special member functions for copying objects.

A common copy constructor declaration is:

```cpp
ClassName(const ClassName& other);
```

Let's break it down.

| Component | Meaning |
|---|---|
| `ClassName` | Constructor belongs to this class |
| `const` | Source object is not modified through this reference |
| `ClassName&` | Reference to an existing object |
| `other` | Source object being copied |

## 6.1 A Complete Example

```cpp
#include <iostream>

class Student {
public:
    int age;
    double marks;

    Student(int a, double m)
        : age(a), marks(m) {}

    Student(const Student& other)
        : age(other.age),
          marks(other.marks) {

        std::cout << "Copy constructor called\n";
    }
};

int main() {
    Student first(20, 90.5);

    Student second = first;

    std::cout << second.age << '\n';
    std::cout << second.marks << '\n';

    return 0;
}
```

Expected output:

```text
Copy constructor called
20
90.5
```

## 6.2 Step-by-Step Execution

First:

```cpp
Student first(20, 90.5);
```

The ordinary parameterised constructor creates `first`.

Next:

```cpp
Student second = first;
```

The copy constructor is invoked.

Its parameter:

```cpp
const Student& other
```

refers to `first`.

Then:

```cpp
age(other.age)
```

copies the source object's age into the new object's age.

And:

```cpp
marks(other.marks)
```

copies its marks.

### Execution Visualisation

```text
        first CREATED
              |
              v
      second = first
              |
              v
       COPY CONSTRUCTOR
              |
       +------+------+
       |             |
       v             v
  Copy age       Copy marks
       |             |
       +------+------+
              |
              v
       second CREATED
```

---

# 7. Compiler-Generated Copy Constructors 🤖

Do we always need to write a copy constructor?

No.

C++ can implicitly declare and define a copy constructor when the language's special-member-function rules permit it.

Example:

```cpp
class Student {
public:
    int age;
    double marks;
};
```

Now:

```cpp
Student first{20, 90.5};

Student second = first;
```

The compiler-generated copy constructor performs member-wise copying.

For these ordinary members:

- `age` is copied.
- `marks` is copied.

We do not need to manually write the copy constructor.

## 7.1 What Does Member-Wise Copying Mean?

Suppose:

```cpp
class Student {
public:
    int id;
    double marks;
    char grade;
};
```

The compiler-generated copy constructor copies each relevant base-class and non-static data-member subobject according to C++ rules.

Conceptually:

```text
       SOURCE OBJECT           DESTINATION OBJECT
      +--------------+        +--------------+
      | id           | -----> | id           |
      +--------------+        +--------------+
      | marks        | -----> | marks        |
      +--------------+        +--------------+
      | grade        | -----> | grade        |
      +--------------+        +--------------+
```

This is useful for simple classes.

However, classes that manage resources may need carefully designed copy behaviour.

## 7.2 When Is the Implicit Copy Constructor Unavailable?

Certain class declarations can cause the compiler-generated copy constructor to be deleted or otherwise unavailable.

For example, a class containing a non-copyable member cannot automatically perform a valid member-wise copy.

A user-declared move constructor or move assignment operator also affects implicit copy special-member generation.

The exact rules are part of C++ special-member-function semantics.

We will study the interaction with move operations more deeply in Module 17.

---

# 8. Copy Assignment Operator in C++ 🔄

Now let's understand assignment.

A typical copy assignment operator declaration is:

```cpp
ClassName& operator=(const ClassName& other);
```

This is an overloaded operator.

It defines what should happen when one object is assigned from another object of the same class.

## 8.1 Example

```cpp
#include <iostream>

class Student {
public:
    int age;
    double marks;

    Student(int a, double m)
        : age(a), marks(m) {}

    Student& operator=(const Student& other) {
        std::cout << "Copy assignment called\n";

        age = other.age;
        marks = other.marks;

        return *this;
    }
};

int main() {
    Student first(20, 90.5);
    Student second(18, 75.0);

    second = first;

    std::cout << second.age << '\n';
    std::cout << second.marks << '\n';

    return 0;
}
```

Expected output:

```text
Copy assignment called
20
90.5
```

## 8.2 Understanding `operator=`

This:

```cpp
second = first;
```

is interpreted as an assignment operation.

The overloaded function handles the operation.

## 8.3 Why Return `Student&`?

The conventional return type is:

```cpp
Student&
```

This returns the current destination object.

The expression:

```cpp
return *this;
```

returns the object on the left side of the assignment.

This supports chained assignment:

```cpp
a = b = c;
```

Assignment associates from right to left:

```cpp
a = (b = c);
```

Returning a reference allows the next assignment to operate on the updated object.

---

# 9. The `this` Pointer and Copy Operations 🎯

Inside a non-static C++ member function, `this` provides access to the current object.

Example:

```cpp
Student& operator=(const Student& other) {
    this->age = other.age;
    this->marks = other.marks;

    return *this;
}
```

Understand these expressions:

| Expression | Meaning |
|---|---|
| `this` | Pointer to the current object |
| `*this` | The current object |
| `other` | Source object |
| `this->age` | Age of the destination object |
| `other.age` | Age of the source object |

Visualise:

```text
       DESTINATION                  SOURCE
      +-----------+               +-----------+
      | this      |               | other     |
      | age = 18  |               | age = 20  |
      +-----------+               +-----------+
            |                           |
            +------------+--------------+
                         |
                         v
                   COPY OPERATION
                         |
                         v
                 DESTINATION AGE = 20
```

---

# 10. Self-Assignment — What If an Object Copies Itself? 🤯

Consider:

```cpp
student = student;
```

This is called self-assignment.

For a simple class, it may be harmless.

But resource-owning classes can encounter problems if their copy-assignment implementation releases resources before safely obtaining the replacement data.

Example of a dangerous implementation:

```cpp
class Buffer {
private:
    int* data;

public:
    Buffer& operator=(const Buffer& other) {
        delete[] data;

        data = new int[10];

        for (int i = 0; i < 10; i++) {
            data[i] = other.data[i];
        }

        return *this;
    }
};
```

If the source and destination are the same object:

```cpp
buffer = buffer;
```

The function deletes the storage that `other.data` also refers to.

The subsequent copying reads invalidated storage.

This is unsafe.

## 10.1 Basic Self-Assignment Protection

```cpp
Buffer& operator=(const Buffer& other) {
    if (this == &other) {
        return *this;
    }

    // Perform assignment.

    return *this;
}
```

This checks whether the source and destination are the same object.

However, this is not the only way to implement safe assignment.

## 10.2 Copy-and-Swap Idiom

A common technique is to:

1. Create a temporary copy of the source.
2. Swap its state with the destination.
3. Allow the temporary object to destroy the old destination state.

Conceptually:

```text
      DESTINATION       SOURCE
           |               |
           +-------+-------+
                   |
                   v
             TEMPORARY COPY
                   |
                   v
               SWAP STATE
                   |
          +--------+--------+
          |                 |
          v                 v
     NEW DESTINATION   OLD STATE
                            |
                            v
                     TEMPORARY DESTROYED
```

Example:

```cpp
#include <algorithm>
#include <cstddef>

class Buffer {
private:
    std::size_t size = 0;
    int* data = nullptr;

public:
    explicit Buffer(std::size_t n)
        : size(n),
          data(n ? new int[n]{} : nullptr) {}

    Buffer(const Buffer& other)
        : size(other.size),
          data(other.size ? new int[other.size] : nullptr) {

        std::copy(
            other.data,
            other.data + other.size,
            data
        );
    }

    ~Buffer() {
        delete[] data;
    }

    friend void swap(Buffer& a, Buffer& b) noexcept {
        using std::swap;

        swap(a.size, b.size);
        swap(a.data, b.data);
    }

    Buffer& operator=(Buffer other) {
        swap(*this, other);
        return *this;
    }
};
```

This demonstrates the copy-and-swap technique.

A production implementation should also carefully handle edge cases, such as zero-sized buffers, allocation failure and pointer-range validity.

The by-value parameter may use either copy construction or move construction depending on the argument.

---

# 11. Copying Objects That Contain Pointers 🔗

Now things become interesting.

Consider:

```cpp
class Student {
public:
    int* marks;

    Student() {
        marks = new int(90);
    }

    ~Student() {
        delete marks;
    }
};
```

An object contains a pointer to dynamically allocated memory.

Now:

```cpp
Student first;

Student second = first;
```

What happens?

The compiler-generated copy constructor copies the pointer value.

It does not automatically allocate a new integer.

### Visualisation

Before copying:

```text
          FIRST
        +--------+
        | marks  |
        +--------+
            |
            v
        +--------+
        |   90   |
        +--------+
```

After the compiler-generated member-wise copy:

```text
          FIRST                 SECOND
        +--------+             +--------+
        | marks  |             | marks  |
        +--------+             +--------+
             \                   /
              \                 /
               \               /
                v             v
                 +-----------+
                 |    90     |
                 +-----------+
                  SHARED MEMORY
```

Both objects now contain the same pointer value.

When both destructors run, each attempts to delete the same allocation.

This can cause a double-free error and undefined behaviour.

**This is a major reason why copying resource-owning classes requires careful design.**

We will explore shallow and deep copying fully in Module 15.

---

# 12. Copy Semantics and Resource Ownership 🛡️

When designing a class, ask:

- Does it own resources?
- Are those resources copyable?
- Should copying duplicate them?
- Should copying share them?
- Should copying be forbidden?
- Is transferring ownership more appropriate?

For example:

```cpp
class Student {
private:
    int age;
    double marks;

public:
    Student(int a, double m)
        : age(a), marks(m) {}
};
```

This class can generally use compiler-generated copy operations.

But a class managing a unique operating-system resource may not be meaningfully copyable.

For such a class, copying can be disabled:

```cpp
class UniqueResource {
public:
    UniqueResource(const UniqueResource&) = delete;

    UniqueResource& operator=(
        const UniqueResource&
    ) = delete;
};
```

Now attempts to copy the object are rejected by the compiler.

This is an important part of modern C++ API design.

---

# 13. Object Copying in Java ☕

Java uses reference-based object variables.

This makes copying behaviour different from C++.

Consider:

```java
class Student {
    int age;
}

public class Main {
    public static void main(String[] args) {
        Student first = new Student();

        first.age = 20;

        Student second = first;
    }
}
```

What happens?

Java does not automatically duplicate the object here.

It copies the reference value.

### Visualisation

```text
       first                  second
     +--------+             +--------+
     | Ref    |             | Ref    |
     +--------+             +--------+
          \                    /
           \                  /
            \                /
             v              v
               STUDENT
             +--------+
             | age=20 |
             +--------+
```

Now:

```java
second.age = 30;
```

The change is visible through `first` because both references access the same object.

```java
System.out.println(first.age);
```

Output:

```text
30
```

## 13.1 How Can We Create an Independent Java Object?

We can create another object and copy the required values.

```java
class Student {
    int age;

    Student(int age) {
        this.age = age;
    }

    Student(Student other) {
        this.age = other.age;
    }
}
```

Usage:

```java
Student first = new Student(20);

Student second = new Student(first);
```

Now `first` and `second` refer to separate objects.

For this simple class, the constructor copies the age value.

If the class contains mutable nested objects, the copying policy must be designed carefully.

---

# 14. Java Cloning — The `clone()` Mechanism 🧬

Java provides a cloning mechanism through `Object.clone()`.

A common example:

```java
class Student implements Cloneable {
    int age;

    Student(int age) {
        this.age = age;
    }

    @Override
    public Student clone() {
        try {
            return (Student) super.clone();
        } catch (CloneNotSupportedException e) {
            throw new AssertionError(e);
        }
    }
}
```

Usage:

```java
Student first = new Student(20);

Student second = first.clone();
```

The standard `Object.clone()` mechanism performs field-by-field copying.

This is a shallow copy.

If a field contains a reference to another mutable object, both copies may still refer to the same nested object.

## Important Java Design Note

`Cloneable` is a marker interface.

It does not declare a public `clone()` method.

Java's cloning mechanism has historical design limitations.

In many modern Java designs, copy constructors or static factory methods are easier to understand and maintain than exposing `clone()`.

---

# 15. Object Copying in Python 🐍

Python uses object references.

Let's start with a simple example.

```python
class Student:
    def __init__(self, age):
        self.age = age


first = Student(20)

second = first
```

Here, `second` refers to the same object as `first`.

```python
print(first is second)
```

Output:

```text
True
```

The `is` operator checks object identity.

## 15.1 Independent Object Construction

```python
second = Student(first.age)
```

Now a separate object is created.

```python
print(first is second)
```

Output:

```text
False
```

The objects are different.

## 15.2 The `copy` Module

Python provides a standard module named `copy`.

It includes:

- `copy.copy()`
- `copy.deepcopy()`

Example:

```python
import copy

class Student:
    def __init__(self, age):
        self.age = age


first = Student(20)

second = copy.copy(first)
```

This creates a shallow copy.

For a class containing simple immutable attributes, this may be sufficient.

## 15.3 Deep Copy

```python
second = copy.deepcopy(first)
```

Deep copying recursively copies nested objects according to the copy protocol and its handling rules.

It is important to remember that `deepcopy()` is not magic.

Some objects may be shared, treated specially, or not be meaningfully deep-copyable.

---

# 16. Object Copying in JavaScript and TypeScript 🌐

JavaScript variables holding objects contain references.

Example:

```javascript
const first = {
    name: "Aman",
    age: 20
};

const second = first;
```

Both variables refer to the same object.

```javascript
second.age = 25;

console.log(first.age);
```

Output:

```text
25
```

## 16.1 Shallow Copy with Spread Syntax

```javascript
const second = { ...first };
```

This creates a new top-level object.

But nested objects are still shared.

Example:

```javascript
const first = {
    name: "Aman",
    address: {
        city: "Lucknow"
    }
};

const second = { ...first };

second.address.city = "Delhi";

console.log(first.address.city);
```

Output:

```text
Delhi
```

Why?

Because the nested `address` object is shared.

## 16.2 `structuredClone()`

Modern JavaScript environments provide:

```javascript
const second = structuredClone(first);
```

This supports deep cloning for supported structured-cloneable values.

However, it does not support every JavaScript value or preserve every possible class-specific behaviour.

Use it according to the data model and runtime support.

### TypeScript

TypeScript uses JavaScript runtime semantics.

Example:

```typescript
interface Student {
    name: string;
    age: number;
}

const first: Student = {
    name: "Aman",
    age: 20
};

const second: Student = { ...first };
```

The static type system checks the shape of the data.

It does not change how JavaScript object references work at runtime.

---

# 17. Object Copying in C# and Kotlin 🌍

## 17.1 C#

C# classes are reference types.

Example:

```csharp
class Student
{
    public int Age { get; set; }
}

Student first = new Student { Age = 20 };

Student second = first;
```

Both variables refer to the same object.

A separate object can be created with an explicit copy constructor:

```csharp
class Student
{
    public int Age { get; set; }

    public Student(int age)
    {
        Age = age;
    }

    public Student(Student other)
    {
        Age = other.Age;
    }
}
```

Usage:

```csharp
Student first = new Student(20);

Student second = new Student(first);
```

Again, nested mutable objects need an explicit copying policy.

## 17.2 Kotlin

Kotlin provides data classes with a generated `copy()` function.

Example:

```kotlin
data class Student(
    val name: String,
    val age: Int
)

fun main() {
    val first = Student("Aman", 20)

    val second = first.copy()
}
```

This creates a new data-class instance using the existing values.

But it is a shallow copy.

If a property refers to a mutable object, that referenced object may remain shared.

Example:

```kotlin
data class Student(
    val name: String,
    val subjects: MutableList<String>
)

val first = Student(
    "Aman",
    mutableListOf("DSA", "OOP")
)

val second = first.copy()

second.subjects.add("COA")
```

The underlying mutable list is shared.

Both objects can observe the added subject.

---

# 18. Object Copying in Rust 🦀

Rust has an especially interesting model.

It distinguishes between:

- `Copy`
- `Clone`

These traits are not interchangeable.

## 18.1 The `Copy` Trait

The `Copy` trait represents inexpensive, implicit value duplication.

Example:

```rust
fn main() {
    let a = 10;

    let b = a;

    println!("{a}");
    println!("{b}");
}
```

Both values remain usable.

Why?

Because integers implement `Copy`.

The assignment creates another value.

## 18.2 The `Clone` Trait

Some types require explicit duplication.

Example:

```rust
fn main() {
    let first = String::from("Aman");

    let second = first.clone();

    println!("{first}");
    println!("{second}");
}
```

`String` is not `Copy`.

Using `clone()` explicitly duplicates the owned string data.

## 18.3 Why Is String Not `Copy`?

A Rust `String` manages dynamically allocated storage.

Implicitly duplicating its ownership through ordinary bitwise copying would create multiple owners of the same allocation without the required ownership rules.

That could cause memory-management problems.

Instead:

- `Copy` is for types with appropriate copy semantics.
- `Clone` explicitly requests duplication.
- Ordinary assignment of a non-`Copy` value moves ownership.

This is an important difference from C++ and Java.

---

# 19. Multi-Language Copying Comparison 🌐

| Language | Ordinary Object Assignment | Independent Copy |
|---|---|---|
| C++ | Uses copy or move assignment depending on types and value categories | Copy constructor or custom copying |
| Java | Copies object reference | Copy constructor, factory or cloning |
| Python | Name assignment binds another reference | `copy.copy()` or `copy.deepcopy()` |
| C# | Class assignment copies reference | Explicit copy constructor or other copying method |
| JavaScript | Object assignment copies reference | Spread, `Object.assign()` or `structuredClone()` for supported values |
| TypeScript | JavaScript runtime semantics | JavaScript copying techniques |
| Kotlin | Class-reference assignment | Data-class `copy()` or explicit copying |
| Rust | `Copy` for `Copy` types; otherwise moves on ordinary assignment | `clone()` for types implementing `Clone` |
| Swift | Depends on value/reference semantics | Value copying or explicit class-copy design |
| Go | Struct assignment copies struct fields; pointers and references inside fields remain shared | Explicit copying or cloning logic |

### Important Principle

The word "copy" does not always mean the same thing in every programming language.

Always ask:

1. Is a new object created?
2. Are values copied?
3. Are references copied?
4. Are nested resources duplicated?
5. Is ownership transferred?
6. Does the language require an explicit operation?

---

# 20. Copying vs Cloning — Are They Different? 🧩

These terms are related but not universally distinct.

In many programming contexts:

- Copying means producing another representation or value from an existing one.
- Cloning means explicitly creating a duplicate using a defined cloning operation.

Some languages distinguish these concepts through their APIs.

Examples:

| Language | Relevant Mechanism |
|---|---|
| C++ | Copy constructor and assignment operator |
| Java | `clone()` or copy constructor |
| Python | `copy()` and `deepcopy()` |
| Rust | `Clone` trait |
| Kotlin | Data-class `copy()` |
| JavaScript | Spread syntax and `structuredClone()` |

The important thing is not the name of the operation.

It is the behaviour and guarantees it provides.

---

# 21. Common Copying Mistakes 🚨

## Mistake 1 — Assuming Assignment Always Creates a New Object

Java:

```java
Student second = first;
```

This copies a reference.

It does not automatically create a new student object.

## Mistake 2 — Assuming Shallow Copy Duplicates Everything

JavaScript:

```javascript
const second = { ...first };
```

Nested objects can remain shared.

## Mistake 3 — Forgetting Resource Ownership in C++

A compiler-generated copy operation may copy a raw pointer value.

If both objects believe they own the same allocation, double deletion can occur.

## Mistake 4 — Confusing Construction and Assignment

```cpp
Student second = first;
```

Initialises a new object.

```cpp
second = first;
```

Assigns to an existing object.

## Mistake 5 — Using Expensive Copies Unnecessarily

Large objects may contain substantial amounts of data.

Unnecessary copying can increase:

- Memory usage.
- CPU work.
- Allocation overhead.
- Latency.

Move semantics and references can help when appropriate.

## Mistake 6 — Assuming Rust Assignment Always Copies

For non-`Copy` types, assignment generally moves ownership.

The original binding cannot then be used as though it still owned the value.

---

# 22. Mathematical and Logical Foundations 🔢

We can describe object copying using a simple model.

Let the original object be:

```text
O = (a, b, c)
```

A simple independent value copy creates:

```text
O' = (a, b, c)
```

The initial values are equal:

```text
O = O'
```

in the sense of their contents.

But their identities can be different:

```text
Identity(O) ≠ Identity(O')
```

This is conceptual notation, not a universal programming-language equality operator.

## 22.1 Copy Independence

Suppose:

```text
O  = (20, 90)
O' = (20, 90)
```

Now modify the second object:

```text
O' = (21, 90)
```

If the copied data is independent:

```text
O  = (20, 90)
O' = (21, 90)
```

The first object remains unchanged.

## 22.2 Shared Reference Model

Suppose two objects refer to one resource `R`.

```text
O  → R
O' → R
```

A modification to `R` can be observed through both objects.

## 22.3 Copy Cost

A simplified copying-cost model:

```text
Copy Cost ≈ Amount of Data Duplicated
```

For a flat object containing `n` bytes, a straightforward value copy may involve work proportional to `n`.

However, actual performance depends on:

- Compiler optimisation.
- Copy elision.
- Object type.
- Memory layout.
- Allocation.
- Cache behaviour.
- Runtime implementation.

Never assume every copy physically copies all bytes.

---

# 23. Practical Coding Laboratory 🔬

Now let's move from theory to engineering.

Create:

```text
module-14-labs/
```

Suggested structure:

```text
module-14-labs/
├── 01-basic-value-copy.cpp
├── 02-copy-constructor.cpp
├── 03-copy-assignment.cpp
├── 04-self-assignment.cpp
├── 05-resource-copy.cpp
├── 06-java-copying/
├── 07-python-copying/
├── 08-javascript-copying/
├── 09-rust-copy-and-clone/
└── README.md
```

## LAB 01 — Basic Value Copy

**Objective:** Understand independent values.

```cpp
#include <iostream>

int main() {
    int first = 10;

    int second = first;

    second = 50;

    std::cout << first << '\n';
    std::cout << second << '\n';

    return 0;
}
```

Expected output:

```text
10
50
```

Explain why `first` remains unchanged.

## LAB 02 — Copy Constructor

**Objective:** Observe copy construction.

```cpp
#include <iostream>

class Student {
public:
    int age;

    Student(int a) : age(a) {}

    Student(const Student& other)
        : age(other.age) {

        std::cout << "Copy constructor executed\n";
    }
};

int main() {
    Student first(20);

    Student second = first;

    std::cout << second.age << '\n';
}
```

Your tasks:

1. Compile and run.
2. Observe the message.
3. Change the source object's age.
4. Check whether the destination changes.
5. Explain why.

## LAB 03 — Copy Assignment

**Objective:** Understand assignment of existing objects.

Implement:

```cpp
Student& operator=(const Student& other);
```

Requirements:

- Copy the age.
- Copy the marks.
- Print an execution message.
- Return `*this`.

Test with two already-created objects.

## LAB 04 — Self-Assignment

**Objective:** Investigate:

```cpp
student = student;
```

Implement a safe copy-assignment operation.

Test:

- Normal assignment.
- Self-assignment.
- Repeated assignment.

## LAB 05 — Resource Copy Investigation

**Objective:** Observe what happens when a class contains a pointer.

Create a class containing dynamically allocated integer storage.

Investigate the difference between:

- Compiler-generated pointer copying.
- Explicit independent allocation.
- Resource ownership.

Do not intentionally deploy a double-free implementation outside a controlled experiment.

## LAB 06 — Python Copying

Create a class with a nested list.

Test:

```python
import copy

first = {
    "name": "Aman",
    "subjects": ["DSA", "OOP"]
}

second = copy.copy(first)
third = copy.deepcopy(first)
```

Modify a nested list and compare the results.

## LAB 07 — JavaScript Copying

Test:

```javascript
const first = {
    name: "Aman",
    details: {
        age: 20
    }
};

const second = { ...first };
const third = structuredClone(first);
```

Modify nested data and compare the objects.

## LAB 08 — Rust Copy and Clone

Test:

- Integer assignment.
- `String` assignment.
- `String::clone()`.
- A custom type implementing `Copy`.
- A custom type implementing `Clone`.

Explain why Rust treats these cases differently.

---

# 24. Problem-Solving and Optimisation 🧠

## 24.1 When Should You Copy?

Copying is appropriate when:

- Independent data is required.
- The object is inexpensive to duplicate.
- The API explicitly promises value semantics.
- Shared mutable state would be undesirable.

## 24.2 When Should You Avoid Copying?

Avoid unnecessary copying when:

- Objects are very large.
- Resources are expensive to duplicate.
- Ownership should be transferred.
- A reference is sufficient.
- A shared immutable representation is appropriate.

## 24.3 Copy vs Reference vs Move

| Technique | Main Idea |
|---|---|
| Copy | Create or assign another value |
| Reference | Access an existing object |
| Move | Transfer resources or value ownership where supported |
| Clone | Explicitly duplicate according to a defined policy |

### Decision Visualisation

```text
             NEED ANOTHER VARIABLE?
                      |
                      v
              WHAT IS REQUIRED?
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
      Independent   Shared      Ownership
        Value       Access      Transfer
          |           |           |
          v           v           v
        COPY       REFERENCE     MOVE
          |
          v
     CLONE IF A
   DEEP DUPLICATE
    IS REQUIRED
```

This is a conceptual decision guide, not a universal syntax rule.

---

# 25. Requirements and Design Exercise 🏗️

## Exercise ID: STAGE-III-M14-D01

**Title:** Multi-Language Student Record Duplicator.

### Scenario

A university application needs to duplicate student records for archival, reporting and testing purposes.

### Requirements

1. Create a `Student` model.
2. Support independent copies.
3. Define copy behaviour explicitly.
4. Test whether nested information is shared.
5. Implement copying in C++.
6. Implement copying in Python.
7. Implement copying in Java or Kotlin.
8. Implement copying in JavaScript or TypeScript.
9. Compare the results.
10. Document language-specific semantics.

### Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
COPY_SEMANTICS.md
CPP_IMPLEMENTATION.md
PYTHON_IMPLEMENTATION.md
JAVA_IMPLEMENTATION.md
JAVASCRIPT_IMPLEMENTATION.md
COPY_BEHAVIOUR_TESTS.md
PERFORMANCE_OBSERVATIONS.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are deliverables to create in the repository.

---

# 26. Professional Development Workflow 💼

Copy-related bugs are common in real software systems.

Professional engineers must understand the behaviour of objects before changing their copy implementation.

Use this workflow:

```text
       RECEIVE REQUIREMENT
               |
               v
        IDENTIFY OBJECTS
               |
               v
       ANALYSE COPY SEMANTICS
               |
               v
      IDENTIFY OWNED RESOURCES
               |
               v
       DESIGN COPY BEHAVIOUR
               |
               v
       IMPLEMENT OPERATIONS
               |
               v
         WRITE TESTS
               |
               v
        DEBUG AND VALIDATE
               |
               v
          CODE REVIEW
               |
               v
        DOCUMENT DECISIONS
               |
               v
        SUBMIT PULL REQUEST
```

## Professional Review Questions

Before approving a copying implementation, ask:

- Does copying create a new object?
- Are nested objects copied or shared?
- Are resources duplicated correctly?
- Can copying fail?
- Is self-assignment handled?
- Is the destination left valid after an exception?
- Is copying unnecessarily expensive?
- Would moving be more appropriate?
- Does the API clearly document its behaviour?

---

# 27. Git and GitHub Practice 🌐

Create a branch:

```bash
git switch -c stage-iii/module-14-copying
```

Commit examples:

```bash
git add .
git commit -m "feat(module-14): add copy constructor experiments"
```

```bash
git commit -m "feat(module-14): implement copy assignment"
```

```bash
git commit -m "test(module-14): add object copying tests"
```

Push:

```bash
git push -u origin stage-iii/module-14-copying
```

Your pull request should include:

- What copying behaviour was implemented.
- Which language semantics were investigated.
- How correctness was tested.
- Whether nested resources are shared.
- Performance observations.
- Known limitations.

---

# 28. Testing and Quality Assurance 🧪

Copy operations require specific testing.

| Test | Expected Behaviour |
|---|---|
| Copy construction | New object initialised correctly |
| Copy assignment | Existing destination updated correctly |
| Independence | Modifying one independent copy does not change the other |
| Identity | Separate objects have separate identities where applicable |
| Nested data | Sharing or duplication matches the documented policy |
| Self-assignment | Object remains valid |
| Resource safety | No leaks or double-free errors |
| Exception safety | Object remains valid if copying fails |
| Performance | No unnecessary expensive copying |

### Example Test Scenario

Initial state:

```text
first.age = 20
second.age = 20
```

After modifying `second`:

```text
second.age = 25
```

Expected for independent copies:

```text
first.age = 20
second.age = 25
```

This test is simple, but it verifies an important semantic guarantee.

---

# 29. Debugging and Code Review 🔍

When debugging a copying problem, investigate:

1. Is the problem caused by copying or reference assignment?
2. Does the object contain pointers?
3. Does it contain nested mutable objects?
4. Does the copy operation allocate new resources?
5. Are two objects sharing the same allocation?
6. Is the copy operation self-assignment safe?
7. Does the language use value or reference semantics?
8. Are resources being released correctly?

### Example Review

Problematic C++:

```cpp
class Buffer {
public:
    int* data;

    Buffer() {
        data = new int[10];
    }

    ~Buffer() {
        delete[] data;
    }
};
```

Potential issue:

The class owns dynamically allocated memory but has not defined a correct copy policy.

The compiler-generated copy operations can duplicate the pointer value.

Possible solutions include:

- Implement correct copy operations.
- Delete copying if it is not permitted.
- Use `std::vector<int>`.
- Use an appropriate smart pointer.
- Follow the Rule of Zero where possible.

The best solution depends on the intended ownership semantics.

---

# 30. Industry Applications 🌍

Object copying appears throughout real software engineering.

| Domain | Application |
|---|---|
| Backend Systems | Request and response data transfer |
| Databases | Record duplication and snapshots |
| Android Development | Model objects and immutable data |
| Game Development | Entity duplication and object templates |
| Compilers | Syntax-tree and intermediate-representation transformations |
| Distributed Systems | Data serialisation and replication |
| UI Development | Immutable state updates |
| AI Systems | Configuration and model-state duplication |
| Systems Programming | Resource ownership and buffer duplication |
| Testing | Fixtures, test data and isolated object state |

### Important Industry Insight

In modern software systems, immutability is often used to make data sharing safer.

Instead of allowing multiple components to modify the same object, systems may create new values when state changes.

This can simplify debugging and reduce unexpected side effects.

However, immutable copying can also be expensive if implemented without structural sharing or suitable data structures.

---

# 31. Advanced Engineering Concepts 🚀

## 31.1 Copy Elision

C++ compilers can omit certain copy or move operations when the language permits it.

Example:

```cpp
class Student {
public:
    Student() = default;
};

Student createStudent() {
    return Student{};
}
```

In modern C++, certain prvalue cases benefit from guaranteed copy elision.

This means the compiler constructs the result directly rather than requiring an intermediate copy or move.

Do not assume every return statement performs a copy.

## 31.2 Return Value Optimisation

Return Value Optimisation (RVO) is an optimisation technique associated with constructing returned objects directly in their destination storage.

Named Return Value Optimisation (NRVO) applies to certain named local return objects.

Modern C++ also specifies guaranteed copy elision for certain prvalue initialisations.

These are related but not identical concepts.

## 31.3 Rule of Three

If a class manually manages a resource and needs custom implementations of any of the following:

1. Destructor.
2. Copy constructor.
3. Copy assignment operator.

It may need all three.

This is called the Rule of Three.

## 31.4 Rule of Five

Modern C++ extends this idea with move operations:

1. Destructor.
2. Copy constructor.
3. Copy assignment operator.
4. Move constructor.
5. Move assignment operator.

This is called the Rule of Five.

## 31.5 Rule of Zero

The Rule of Zero encourages designing classes so that resource management is delegated to appropriate member types.

For example:

```cpp
#include <string>
#include <vector>

class Student {
public:
    std::string name;
    std::vector<int> marks;
};
```

This class does not need a manually written destructor or copy operations.

Its member types manage their own resources and provide suitable value semantics.

**The Rule of Zero is generally the preferred design starting point in modern C++.** ⭐

---

# 32. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Fundamentals

1. Define object copying.
2. What is the difference between an object and a reference?
3. What is copy construction?
4. What is copy assignment?
5. Why are these operations different?

### T2 — C++ Copy Semantics

6. Write a copy constructor.
7. Write a copy assignment operator.
8. What is compiler-generated member-wise copying?
9. What is self-assignment?
10. Why does `operator=` commonly return a reference?

### T3 — Multi-Language Understanding

11. What happens when two Java variables refer to the same object?
12. Differentiate `copy.copy()` and `copy.deepcopy()`.
13. Explain Java's `clone()` mechanism.
14. Explain JavaScript spread copying.
15. Differentiate Rust `Copy` and `Clone`.

### T4 — Advanced Concepts

16. What is copy elision?
17. What is RVO?
18. Explain the Rule of Three.
19. Explain the Rule of Five.
20. Explain the Rule of Zero.

### T5 — Engineering

21. What happens when a compiler-generated copy constructor copies a raw pointer?
22. Why can this cause a double-free error?
23. How can self-assignment cause problems?
24. When should copying be disabled?
25. When might moving be preferable?

## Professional Assessment

1. Review a class containing raw pointers.
2. Identify whether its copying behaviour is safe.
3. Design a documented copy policy.
4. Implement copy operations.
5. Write automated copy tests.
6. Compare two language implementations.
7. Measure the cost of copying a large object.
8. Submit a reviewed pull request.

---

# 33. Mastery and Progress Tracker 📈

| Competency | Status |
|---|---|
| Understand copying | ⬜ |
| Understand copy construction | ⬜ |
| Understand copy assignment | ⬜ |
| Implement a C++ copy constructor | ⬜ |
| Implement copy assignment | ⬜ |
| Understand compiler-generated copying | ⬜ |
| Understand self-assignment | ⬜ |
| Understand Java reference assignment | ⬜ |
| Understand Python copying | ⬜ |
| Understand Java cloning | ⬜ |
| Understand JavaScript copying | ⬜ |
| Understand Rust `Copy` and `Clone` | ⬜ |
| Understand copy elision | ⬜ |
| Understand Rule of Three/Five/Zero | ⬜ |
| Complete practical laboratories | ⬜ |
| Complete engineering exercise | ⬜ |
| Complete technical assessment | ⬜ |
| Complete professional assessment | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 34. Module Completion Criteria 🏆

Module 14 is complete when you can independently:

- Explain object copying.
- Differentiate copying and assignment.
- Implement C++ copy constructors.
- Implement copy assignment operators.
- Explain compiler-generated copy behaviour.
- Understand self-assignment.
- Identify pointer-copying hazards.
- Explain Java reference assignment.
- Implement copying in Python.
- Explain Java cloning.
- Understand JavaScript shallow copying.
- Differentiate Rust `Copy` and `Clone`.
- Explain copy elision.
- Apply the Rule of Three, Five and Zero appropriately.
- Design and test copy behaviour in a real application.
- Review copying implementations professionally.

**Remember:** A copy operation is correct only when its behaviour matches the intended semantics of the type. 🎯

---

# 35. Final Mental Model 🧠

Whenever you encounter a copying operation, ask these questions:

```text
             COPY REQUEST
                  |
                  v
          WHAT ALREADY EXISTS?
                  |
                  v
          WHAT IS BEING COPIED?
                  |
          +-------+-------+
          |       |       |
          v       v       v
        VALUES REFERENCES RESOURCES
          |       |       |
          +-------+-------+
                  |
                  v
        WHAT IS THE COPY POLICY?
                  |
          +-------+-------+
          |       |       |
          v       v       v
      INDEPENDENT SHARED  TRANSFER
        COPY     ACCESS  OWNERSHIP
          |       |       |
          +-------+-------+
                  |
                  v
          VERIFY CORRECTNESS
```

Five questions to remember:

1. **Is a new object being created?**
2. **Are values or references being copied?**
3. **Are nested resources independent or shared?**
4. **Who owns the resources after the operation?**
5. **Does the resulting object behave correctly?**

If you can answer these five questions, you can reason about copying in unfamiliar programming languages and codebases.

---

# 36. Next Module Preview 🚀

## Module 15 — Shallow Copy, Deep Copy and Ownership

Now we are ready for the next major concept.

Suppose a student object contains:

- A name.
- An address.
- A list of subjects.
- A pointer to dynamically allocated marks.

If we copy the student, should all these internal resources be duplicated?

Or should some be shared?

What happens if two objects modify the same nested list?

What does ownership mean?

How do shallow copying and deep copying differ?

These are the questions we will answer in Module 15.

---

# 37. Module 14 Status 🎓

| Property | Status |
|---|---|
| Module Architecture | Defined |
| Conceptual Foundations | Covered |
| Copy Construction | Covered |
| Copy Assignment | Covered |
| Compiler-Generated Copying | Covered |
| Multi-Language Comparison | Covered |
| Cloning | Covered |
| Advanced C++ Rules | Covered |
| Practical Laboratories | Defined |
| Engineering Exercise | Defined |
| Professional Workflow | Defined |
| Assessments | Defined |
| Practical Mastery | Pending |

**Module 14 — Copying, Assignment and Object Cloning: Documentation Complete.** 📘

**Next:** Module 15 — Shallow Copy, Deep Copy and Ownership. 🚀
