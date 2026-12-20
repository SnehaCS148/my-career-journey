# Module 15 — Shallow Copy, Deep Copy and Ownership 🔗

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage III:** Lifecycle and Memory  
> **Module:** 15 of 48  
> **Technical Track:** Copy Semantics, Resource Sharing and Ownership Models  
> **Professional Track:** Resource Ownership, Data Integrity and Memory Safety  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Training Level:** L1 Guided Developer Training → L2 Independent Feature Development

---

# 1. Welcome to the World of Shared Data! 🚀

Imagine you have a university management application.

You create a student:

```cpp
Student first("Aman");
```

The student has:

- A name.
- An address.
- A list of subjects.
- A collection of marks.

Now you want to duplicate this student object.

You write:

```cpp
Student second = first;
```

You might assume that everything has been duplicated.

But what if the two objects share the same subject list?

What if modifying the address through one object changes what the other object sees?

What if both objects believe they own the same dynamically allocated memory?

And what happens when both objects are destroyed?

Welcome to one of the most important topics in software engineering. 🧠

**The central question of this module is:**

> When we copy an object, do we also copy the resources and objects that it refers to, or do we continue sharing them?

Let's investigate.

---

# 2. Learning Objectives 🎯

By completing this module, you should be able to:

1. Explain references and shared data.
2. Understand aliasing.
3. Explain shallow copying.
4. Explain deep copying.
5. Differentiate copying an object from copying its referenced resources.
6. Understand nested objects and reference relationships.
7. Understand ownership and resource responsibility.
8. Distinguish unique ownership from shared ownership.
9. Understand ownership transfer.
10. Implement safe copying in C++.
11. Understand Python shallow and deep copying.
12. Understand Java and JavaScript reference sharing.
13. Understand Go pointers and struct copying.
14. Understand Rust ownership, borrowing and cloning.
15. Identify double-free, dangling-reference and shared-mutation problems.
16. Select suitable ownership models for software components.
17. Test and review resource-management implementations.

---

# 3. Prerequisites and Knowledge Connections 📚

This module builds directly on the previous four modules.

| Previous Module | Connection |
|---|---|
| Module 09 | Object creation and initialisation |
| Module 10 | Destruction and object lifetime |
| Module 12 | ADTs, invariants and information hiding |
| Module 13 | Memory layout and storage duration |
| Module 14 | Copy construction and assignment |

Remember these important concepts:

- A pointer stores an address.
- A reference provides access to an existing object.
- Two variables can refer to the same object.
- Copy construction and copy assignment are different operations.
- Objects may contain other objects or references to resources.

Now let's understand what happens when these relationships become complicated.

---

# 4. The Ultimate Analogy — Two Students, One Notebook 📒

Imagine two students, Aman and Rahul.

Aman owns a notebook containing his university notes.

Rahul wants a copy.

There are several possibilities.

## Possibility A — Complete Independent Notebook

Aman photocopies every page.

Rahul receives a separate notebook.

```text
       AMAN                         RAHUL
    +----------+                 +----------+
    | Notebook |                 | Notebook |
    +----------+                 +----------+
    | Page 1   |                 | Page 1   |
    | Page 2   |                 | Page 2   |
    | Page 3   |                 | Page 3   |
    +----------+                 +----------+

       Independent                  Independent
          Data                         Data
```

If Rahul writes something in his notebook, Aman's notebook remains unchanged.

This resembles a deep copy of the relevant mutable structure.

## Possibility B — Same Notebook, Two Owners

Aman gives Rahul access to the original notebook.

```text
       AMAN                         RAHUL
         |                            |
         +-------------+--------------+
                       |
                       v
                 SAME NOTEBOOK
                 +------------+
                 | Page 1     |
                 | Page 2     |
                 | Page 3     |
                 +------------+
```

Now both students can see the same notebook.

If Rahul modifies it, Aman sees the modification too.

This is shared access.

## Possibility C — Photocopy the Cover, Share the Pages

Aman creates another notebook cover but keeps the original pages attached through shared references.

```text
       AMAN                         RAHUL
    +----------+                 +----------+
    | Cover A  |                 | Cover B  |
    +----------+                 +----------+
          |                            |
          +-------------+--------------+
                        |
                        v
                  SHARED PAGES
                  +------------+
                  | Page 1     |
                  | Page 2     |
                  | Page 3     |
                  +------------+
```

This is a useful analogy for shallow copying a nested structure.

The top-level object is different, but some referenced resources are shared.

**This is the main difference we need to understand.** 🧠

---

# 5. Understanding References and Aliasing 🔗

Before shallow and deep copying, we must understand aliasing.

## 5.1 What Is a Reference?

A reference provides another way to access an existing object.

In C++:

```cpp
int age = 20;

int& reference = age;
```

Now both names refer to the same integer object.

```text
       age                reference
        |                     |
        +----------+----------+
                   |
                   v
              +--------+
              |   20   |
              +--------+
```

Changing through the reference changes the original object:

```cpp
reference = 25;
```

Now:

```cpp
std::cout << age;
```

Output:

```text
25
```

## 5.2 What Is Aliasing?

**Aliasing occurs when multiple expressions, variables or references can access the same underlying object or resource.**

Example:

```cpp
int number = 10;

int& first = number;
int& second = number;
```

All three names access the same integer.

```text
       number
          |
     +----+----+
     |         |
     v         v
   first     second
          |
          v
      SAME OBJECT
       +------+
       |  10  |
       +------+
```

Aliasing is not automatically bad.

It is useful in:

- Shared data structures.
- Function parameters.
- Graphs and trees.
- Shared configuration.
- Database entities.
- Operating-system resources.

However, uncontrolled aliasing can create unexpected side effects.

---

# 6. What Is Shallow Copy? 📋

Let's start with the simplest definition.

**A shallow copy duplicates the outer object while preserving references or pointer values to nested objects or resources, rather than recursively duplicating all of them.**

The exact behaviour depends on the language and type.

Consider this JavaScript example:

```javascript
const first = {
    name: "Aman",
    address: {
        city: "Lucknow"
    }
};

const second = { ...first };
```

What happened?

- A new outer object was created.
- The `name` property was copied.
- The `address` property contains a reference to the existing nested object.

Visualisation:

```text
             FIRST
        +-------------+
        | name        |
        | "Aman"      |
        +-------------+
        | address Ref |
        +-------------+
               |
               |
               v
          ADDRESS OBJECT
          +-------------+
          | city        |
          | Lucknow     |
          +-------------+
               ^
               |
        +-------------+
        | address Ref |
        +-------------+
             SECOND
```

Both outer objects are independent.

Their nested address object is shared.

## 6.1 Demonstration

```javascript
const first = {
    name: "Aman",
    address: {
        city: "Lucknow"
    }
};

const second = { ...first };

second.name = "Rahul";

console.log(first.name);
console.log(second.name);
```

Output:

```text
Aman
Rahul
```

Why?

Because the top-level `name` values were copied independently.

Now:

```javascript
second.address.city = "Delhi";

console.log(first.address.city);
```

Output:

```text
Delhi
```

Why?

Because both objects refer to the same nested address object.

**That is shallow copying in action.** 😭

---

# 7. What Is Deep Copy? 🧬

A deep copy creates an independent copy of the relevant nested object structure, rather than merely copying the outer object and preserving all nested references.

Example:

```javascript
const first = {
    name: "Aman",
    address: {
        city: "Lucknow"
    }
};

const second = structuredClone(first);
```

Conceptually:

```text
              FIRST
         +-------------+
         | name: Aman  |
         +-------------+
         | address Ref |
         +-------------+
                |
                v
          ADDRESS A
          +-------------+
          | Lucknow     |
          +-------------+


              SECOND
         +-------------+
         | name: Aman  |
         +-------------+
         | address Ref |
         +-------------+
                |
                v
          ADDRESS B
          +-------------+
          | Lucknow     |
          +-------------+
```

Now the nested address objects are independent.

Test:

```javascript
second.address.city = "Delhi";

console.log(first.address.city);
console.log(second.address.city);
```

Output:

```text
Lucknow
Delhi
```

The original remains unchanged.

## 7.1 Important Deep-Copy Rule

A deep copy does not necessarily mean that every reachable thing in an entire program is duplicated.

A deep-copy operation follows a defined copying policy.

Some resources cannot meaningfully be duplicated.

Examples:

- Operating-system file handles.
- Network sockets.
- Database connections.
- Mutexes.
- External services.
- Hardware devices.

For these resources, sharing, reopening, transferring ownership or rejecting copying may be more appropriate.

---

# 8. Shallow Copy vs Deep Copy — Complete Comparison ⚔️

| Feature | Shallow Copy | Deep Copy |
|---|---|---|
| Outer object | New object | New object |
| Direct value members | Copied | Copied |
| Nested mutable objects | Often shared | Duplicated according to policy |
| Memory usage | Usually lower | Usually higher |
| Copying cost | Often lower | Often higher |
| Shared mutations | Possible | Avoided for duplicated mutable resources |
| Complexity | Usually simpler | Can be complex |
| Appropriate for | Shared immutable or intentionally shared data | Independent mutable structures |

### Remember This

**Shallow copy:** Copy the outer structure; retain nested references.

**Deep copy:** Duplicate the relevant nested structure according to the defined copy policy.

Neither is universally better.

The correct choice depends on the required behaviour.

---

# 9. Nested Objects — The Real Source of Confusion 🧩

Consider a student management system.

```text
Student
  |
  +-- Name
  |
  +-- Address
  |      |
  |      +-- City
  |      +-- State
  |
  +-- Subjects
         |
         +-- DSA
         +-- OOP
         +-- COA
```

When we copy the student, we must decide what happens to:

- Name.
- Address.
- Subject list.
- Other nested objects.

A copying policy might look like this:

| Component | Copy Policy |
|---|---|
| Name string | Independent value |
| Age | Independent value |
| Address | Deep copy |
| Subject list | Deep copy |
| University reference | Shared reference |
| External database connection | Not copied; managed separately |

This is an example of a domain-specific copy policy.

The most important lesson:

**Not every nested resource should automatically be copied or shared.**

The requirements determine the correct behaviour.

---

# 10. C++ Shallow Copy — Pointer-Based Example ⚙️

Let's understand the issue using C++.

```cpp
#include <iostream>

class Student {
public:
    int* marks;

    Student(int value) {
        marks = new int(value);
    }

    ~Student() {
        delete marks;
    }
};
```

Create an object:

```cpp
Student first(90);
```

Now copy it:

```cpp
Student second = first;
```

The compiler-generated copy constructor copies the pointer value.

It does not allocate another integer.

Visualisation:

```text
       FIRST                    SECOND
    +----------+              +----------+
    | marks    |              | marks    |
    +----------+              +----------+
         |                          |
         +------------+-------------+
                      |
                      v
                 +---------+
                 |   90    |
                 +---------+
```

Now both objects point to the same allocation.

When the first object is destroyed:

```cpp
delete marks;
```

The allocation is released.

When the second object is destroyed, it attempts to release the same allocation again.

This is a double-free problem and causes undefined behaviour.

## 10.1 Why Did This Happen?

Because the default copy operation copied the pointer value.

It did not create a separate resource.

The class had an ownership responsibility but had not defined safe copy semantics.

---

# 11. C++ Deep Copy — Implementing Independent Resources 🛠️

Let's implement a proper deep copy.

```cpp
#include <iostream>

class Student {
private:
    int* marks;

public:
    Student(int value) {
        marks = new int(value);
    }

    Student(const Student& other) {
        marks = new int(*other.marks);

        std::cout << "Deep copy created\n";
    }

    ~Student() {
        delete marks;
    }

    void setMarks(int value) {
        *marks = value;
    }

    int getMarks() const {
        return *marks;
    }
};

int main() {
    Student first(90);

    Student second = first;

    second.setMarks(75);

    std::cout << first.getMarks() << '\n';
    std::cout << second.getMarks() << '\n';
}
```

Output:

```text
Deep copy created
90
75
```

Why?

The copy constructor creates a separate allocation:

```cpp
marks = new int(*other.marks);
```

Let's break this down:

- `other.marks` obtains the source pointer.
- `*other.marks` reads the source integer value.
- `new int(...)` allocates a new integer.
- The new object owns its independent allocation.

Visualisation:

```text
       FIRST                    SECOND
    +----------+              +----------+
    | marks    |              | marks    |
    +----------+              +----------+
         |                          |
         v                          v
     +-------+                  +-------+
     |  90   |                  |  90   |
     +-------+                  +-------+
     RESOURCE A                 RESOURCE B
```

Now modifying one allocation does not change the other.

## 11.1 Important Limitation

This example implements a deep-copy constructor, but it does not yet provide a correct copy-assignment operator.

The compiler-generated assignment operator would still copy the pointer value.

A complete resource-owning class must define or deliberately disable its relevant copy operations.

We will implement that next.

---

# 12. Complete C++ Copy Management — The Rule of Three 🏗️

When a C++ class manually manages a resource and needs a custom implementation of any of these:

1. Destructor.
2. Copy constructor.
3. Copy assignment operator.

It may need all three.

This is known as the **Rule of Three**.

Let's implement a complete example.

```cpp
#include <algorithm>
#include <cstddef>
#include <iostream>

class Student {
private:
    std::size_t size;
    int* marks;

public:
    explicit Student(std::size_t count)
        : size(count),
          marks(count ? new int[count]{} : nullptr) {}

    // Copy constructor
    Student(const Student& other)
        : size(other.size),
          marks(other.size ? new int[other.size] : nullptr) {

        std::copy(
            other.marks,
            other.marks + other.size,
            marks
        );
    }

    // Copy assignment
    Student& operator=(const Student& other) {
        if (this == &other) {
            return *this;
        }

        int* newMarks =
            other.size ? new int[other.size] : nullptr;

        std::copy(
            other.marks,
            other.marks + other.size,
            newMarks
        );

        delete[] marks;

        marks = newMarks;
        size = other.size;

        return *this;
    }

    // Destructor
    ~Student() {
        delete[] marks;
    }

    void setMark(std::size_t index, int value) {
        if (index >= size) {
            return;
        }

        marks[index] = value;
    }

    int getMark(std::size_t index) const {
        if (index >= size) {
            return -1;
        }

        return marks[index];
    }

    std::size_t getSize() const {
        return size;
    }
};

int main() {
    Student first(3);

    first.setMark(0, 90);
    first.setMark(1, 85);
    first.setMark(2, 95);

    Student second = first;

    second.setMark(0, 50);

    std::cout << first.getMark(0) << '\n';
    std::cout << second.getMark(0) << '\n';
}
```

Expected output:

```text
90
50
```

The two objects have independent arrays.

### Important Production-Code Note

The example illustrates the Rule of Three.

A production implementation should also consider:

- Zero-sized allocation handling.
- Exception safety.
- Pointer-range validity.
- Allocation failure.
- Whether a standard container would eliminate the need for manual management.

In this particular class, `std::vector<int>` would usually be the better design.

---

# 13. The Rule of Five and Rule of Zero 🔥

## 13.1 Rule of Five

Modern C++ also includes move operations.

The five special member functions are:

1. Destructor.
2. Copy constructor.
3. Copy assignment operator.
4. Move constructor.
5. Move assignment operator.

If a class manually manages a resource, its design may need to account for all five.

## 13.2 Rule of Zero

The Rule of Zero encourages using types that already manage their own resources.

Example:

```cpp
#include <vector>

class Student {
private:
    std::vector<int> marks;

public:
    explicit Student(std::size_t count)
        : marks(count) {}
};
```

Now the vector manages its own memory.

The `Student` class can usually use compiler-generated copy and move operations safely.

The vector already implements suitable resource-management semantics.

### Comparison

| Rule | Main Idea |
|---|---|
| Rule of Three | Resource-owning class may need destructor and copy operations |
| Rule of Five | Also consider move operations |
| Rule of Zero | Prefer member types that manage resources themselves |

**Modern C++ generally favours the Rule of Zero.** ⭐

---

# 14. Python Shallow Copy and Deep Copy 🐍

Python provides the `copy` module.

Let's investigate it.

## 14.1 Shallow Copy

```python
import copy

first = {
    "name": "Aman",
    "subjects": ["DSA", "OOP"]
}

second = copy.copy(first)
```

Now:

```python
print(first is second)
```

Output:

```text
False
```

The outer dictionaries are different objects.

But:

```python
print(first["subjects"] is second["subjects"])
```

Output:

```text
True
```

The nested list is shared.

### Visualisation

```text
        FIRST DICTIONARY
        +---------------+
        | name          |
        | subjects Ref  |
        +---------------+
                |
                |
                v
           SHARED LIST
        +---------------+
        | DSA           |
        | OOP           |
        +---------------+
                ^
                |
        +---------------+
        | subjects Ref  |
        | name          |
        +---------------+
        SECOND DICTIONARY
```

## 14.2 Deep Copy

```python
third = copy.deepcopy(first)
```

Now:

```python
print(first is third)
```

Output:

```text
False
```

And:

```python
print(first["subjects"] is third["subjects"])
```

Output:

```text
False
```

The nested list is duplicated.

## 14.3 Practical Demonstration

```python
import copy

first = {
    "name": "Aman",
    "subjects": ["DSA", "OOP"]
}

second = copy.copy(first)
third = copy.deepcopy(first)

second["subjects"].append("COA")

print(first["subjects"])
print(second["subjects"])
print(third["subjects"])
```

Output:

```text
['DSA', 'OOP', 'COA']
['DSA', 'OOP', 'COA']
['DSA', 'OOP']
```

Why?

- `first` and `second` share the nested list.
- `third` has its own nested list.

## 14.4 Python's Important Behaviour

`copy.deepcopy()` maintains a memoisation structure while copying objects.

This helps handle:

- Repeated references.
- Certain cyclic object graphs.
- Recursive object relationships.

It does not blindly duplicate every reachable resource.

Classes can customise copying behaviour using mechanisms such as `__copy__()` and `__deepcopy__()`.

---

# 15. Java — Reference Sharing and Independent Objects ☕

Java variables of class types hold references.

Example:

```java
class Address {
    String city;

    Address(String city) {
        this.city = city;
    }
}

class Student {
    String name;
    Address address;

    Student(String name, Address address) {
        this.name = name;
        this.address = address;
    }
}
```

Create:

```java
Address address = new Address("Lucknow");

Student first = new Student("Aman", address);

Student second = first;
```

Both variables refer to the same student object.

Now:

```java
second.name = "Rahul";
```

The change is visible through `first`.

## 15.1 Creating a Shallow Copy

```java
Student second = new Student(
    first.name,
    first.address
);
```

Now:

- `first` and `second` are separate student objects.
- Both refer to the same address object.

## 15.2 Creating a Deep Copy

```java
Student second = new Student(
    first.name,
    new Address(first.address.city)
);
```

Now the student and address objects are independently created.

### Important Java Principle

Java assignment copies references.

Java does not automatically deep-copy object graphs.

A copy constructor or explicit copying method must define the intended behaviour.

---

# 16. JavaScript and TypeScript 🌐

JavaScript provides several useful copying mechanisms.

## 16.1 Spread Syntax

```javascript
const first = {
    name: "Aman",
    address: {
        city: "Lucknow"
    }
};

const second = { ...first };
```

This creates a shallow copy.

## 16.2 `Object.assign()`

```javascript
const second = Object.assign({}, first);
```

This also creates a shallow copy of enumerable own properties.

Nested objects remain shared.

## 16.3 `structuredClone()`

```javascript
const second = structuredClone(first);
```

This creates a deep clone for supported structured-cloneable values.

It supports many built-in data types, but not every JavaScript value.

For example, functions are not structured-cloneable.

### TypeScript

TypeScript has the same JavaScript runtime copying behaviour.

Its type system does not automatically make a shallow copy deep.

Example:

```typescript
interface Student {
    name: string;
    subjects: string[];
}

const first: Student = {
    name: "Aman",
    subjects: ["DSA", "OOP"]
};

const second = { ...first };
```

The `subjects` array remains shared.

---

# 17. Go — Struct Copying and Shared References 🐹

Go provides an interesting combination.

A struct assignment copies the struct's fields.

But if those fields contain pointers, slices or maps, their underlying data may remain shared.

Example:

```go
package main

import "fmt"

type Student struct {
    Name     string
    Subjects []string
}

func main() {
    first := Student{
        Name:     "Aman",
        Subjects: []string{"DSA", "OOP"},
    }

    second := first

    second.Subjects[0] = "COA"

    fmt.Println(first.Subjects)
    fmt.Println(second.Subjects)
}
```

Possible output:

```text
[COA OOP]
[COA OOP]
```

Why?

The struct value was copied, but the slice values refer to shared underlying array storage.

### Visualisation

```text
       FIRST STRUCT             SECOND STRUCT
      +-------------+          +-------------+
      | Name        |          | Name        |
      | Subjects    |          | Subjects    |
      +-------------+          +-------------+
            |                        |
            +-----------+------------+
                        |
                        v
                 SHARED ARRAY
                +------------+
                | DSA        |
                | OOP        |
                +------------+
```

A deep copy of the slice requires explicit allocation and copying.

Example:

```go
second.Subjects = append(
    []string(nil),
    first.Subjects...,
)
```

This creates an independent slice backing array for the copied elements.

---

# 18. Rust — Ownership, Borrowing and Cloning 🦀

Rust approaches this problem differently.

Its ownership model prevents many accidental sharing and resource-management problems.

## 18.1 Ownership Transfer

```rust
fn main() {
    let first = String::from("Aman");

    let second = first;

    println!("{}", second);
}
```

The `String` value is moved from `first` to `second`.

The original binding can no longer be used as though it still owned the string.

### Visualisation

```text
       BEFORE MOVE

       first
         |
         v
      +-------+
      | Aman  |
      +-------+


       AFTER MOVE

       first              second
      (invalid)              |
                             v
                          +-------+
                          | Aman  |
                          +-------+
```

The allocation is not automatically duplicated.

Ownership changes.

## 18.2 Borrowing

Rust allows temporary access through references.

```rust
fn display(value: &String) {
    println!("{}", value);
}

fn main() {
    let first = String::from("Aman");

    display(&first);

    println!("{}", first);
}
```

The function borrows the string instead of taking ownership.

## 18.3 Cloning

If independent duplication is required:

```rust
fn main() {
    let first = String::from("Aman");

    let second = first.clone();

    println!("{}", first);
    println!("{}", second);
}
```

Now both strings own independent string data.

## 18.4 Shared Ownership

Rust also provides `Rc<T>` and `Arc<T>` for shared ownership.

- `Rc<T>` supports reference-counted shared ownership in single-threaded contexts.
- `Arc<T>` supports atomic reference counting for shared ownership across threads.

These types manage shared ownership, but interior mutability and thread-safety rules still matter.

---

# 19. Ownership — Who Is Responsible for the Resource? 👑

Now let's study the second major concept.

**Ownership describes responsibility for managing a resource or controlling its lifetime.**

Imagine your university owns a laboratory computer.

Someone must be responsible for:

- Maintaining it.
- Tracking its usage.
- Releasing it when it is no longer required.
- Preventing two independent owners from destroying the same resource.

Programming has similar responsibilities.

## 19.1 Ownership in C++

Consider:

```cpp
auto student = std::make_unique<int>(90);
```

The `unique_ptr` owns the dynamically allocated integer.

When the `unique_ptr` is destroyed, it releases the resource.

Conceptually:

```text
       UNIQUE OWNER
       +-----------+
       | student   |
       +-----------+
             |
             v
       +-----------+
       |   90      |
       +-----------+
          RESOURCE
```

There is one exclusive owner.

## 19.2 Ownership vs Access

A crucial distinction:

**Having access to a resource does not necessarily mean owning it.**

For example:

```cpp
void display(const int& value) {
    std::cout << value;
}
```

The function can access the integer.

It does not own the integer.

This distinction is essential for designing safe APIs.

---

# 20. Unique Ownership vs Shared Ownership 🔐

There are several common ownership models.

## 20.1 Unique Ownership

One owner controls the resource.

```text
       OWNER
         |
         v
      RESOURCE
```

Example:

```cpp
auto student = std::make_unique<Student>();
```

`std::unique_ptr` expresses exclusive ownership.

It cannot be copied, but it can be moved.

## 20.2 Shared Ownership

Multiple owners participate in controlling the lifetime of a resource.

```text
       OWNER A       OWNER B
          |             |
          +------+------+
                 |
                 v
              RESOURCE
```

C++ example:

```cpp
auto first = std::make_shared<Student>();

auto second = first;
```

Both smart pointers share ownership of the same object.

The object remains alive while shared ownership remains.

## 20.3 Non-Owning Access

A component may access a resource without controlling its lifetime.

```text
       OWNER
         |
         v
      RESOURCE
         ^
         |
      BORROWER
```

C++ references and raw pointers can be used for non-owning access when the lifetime contract is respected.

Rust makes borrowing rules part of its type system.

---

# 21. C++ Smart Pointers and Ownership Models 🛠️

C++ provides useful ownership abstractions.

## 21.1 `std::unique_ptr`

Exclusive ownership:

```cpp
#include <memory>

auto first = std::make_unique<int>(100);
```

Ownership cannot be copied.

It can be transferred:

```cpp
auto second = std::move(first);
```

After the move, `first` is empty.

## 21.2 `std::shared_ptr`

Shared ownership:

```cpp
#include <memory>

auto first = std::make_shared<int>(100);

auto second = first;
```

Both pointers share ownership of the same allocation.

## 21.3 `std::weak_ptr`

A non-owning observer of a resource managed by `shared_ptr`.

Example:

```cpp
#include <iostream>
#include <memory>

int main() {
    auto first = std::make_shared<int>(100);

    std::weak_ptr<int> observer = first;

    if (auto locked = observer.lock()) {
        std::cout << *locked << '\n';
    }
}
```

A `weak_ptr` does not increase the shared ownership count.

It can be used to avoid certain circular ownership problems.

### Comparison

| Smart Pointer | Ownership Model | Copyable? |
|---|---|---|
| `unique_ptr` | Exclusive | No |
| `shared_ptr` | Shared | Yes |
| `weak_ptr` | Non-owning observation | Yes |

---

# 22. Circular References and Ownership Problems 🔄

Consider two objects:

```text
      OBJECT A
          |
          v
      OBJECT B
          |
          v
      OBJECT A
```

This is a circular relationship.

Circular references are not automatically a memory leak in every language.

Their effect depends on the memory-management model.

## 22.1 Reference Counting Problem

In a simple reference-counting system, two objects may keep each other alive even when no external reference can reach either one.

This can prevent their reference counts from reaching zero.

## 22.2 C++ Shared Ownership Example

If object A owns B through `shared_ptr`, and B owns A through `shared_ptr`, a cycle can keep both alive.

A `weak_ptr` can break the ownership cycle.

## 22.3 Python

CPython includes cyclic garbage collection to handle many reference cycles involving supported container and object structures.

## 22.4 Java and Go

Tracing garbage collectors can reclaim unreachable cycles because they determine reachability from roots rather than relying solely on reference counts.

## 22.5 Rust

Rust's `Rc` and `Arc` use reference counting.

Cycles can still retain allocations.

`Weak` references can help break such cycles.

**Important lesson:** Reference sharing and ownership are separate design decisions.

---

# 23. Ownership Models Across Languages 🌍

| Language | Common Ownership/Resource Model |
|---|---|
| C++ | RAII, smart pointers, references and explicit ownership design |
| C | Manual allocation and explicit resource responsibility |
| Java | References, garbage collection and explicit resource APIs |
| Python | References, reference counting in CPython and cyclic GC |
| C# | Managed references, garbage collection and `IDisposable` |
| JavaScript | References and tracing garbage collection |
| TypeScript | JavaScript runtime memory model |
| Kotlin | JVM references and garbage collection |
| Swift | ARC for class references and value/reference semantics |
| Go | Garbage collection and explicit resource cleanup patterns |
| Rust | Ownership, borrowing, lifetimes, `Rc` and `Arc` |

### Important Distinction

Garbage collection does not eliminate the need for resource ownership.

For example, a program may still need to close:

- Files.
- Database connections.
- Network sockets.
- Operating-system handles.

Memory reclamation and external-resource cleanup are related but different responsibilities.

---

# 24. Mathematical and Logical Foundations 🔢

Let's model ownership and references.

Suppose two objects exist:

```text
A
B
```

And both reference resource `R`:

```text
A → R
B → R
```

We can describe the relationship as:

```text
References(R) = {A, B}
```

This is a conceptual set of references, not a language-level data structure.

## 24.1 Independent Copy

```text
A → R1
B → R2
```

Here, R1 and R2 are separate resources.

## 24.2 Shared Reference

```text
A → R
B → R
```

Both access the same resource.

## 24.3 Unique Ownership

A simplified unique-ownership invariant can be expressed as:

```text
Owners(R) = 1
```

For a uniquely owned resource, there is exactly one controlling owner at a time.

This is a conceptual model; actual ownership rules differ by language and API.

## 24.4 Shared Ownership

A shared ownership model permits multiple controlling owners:

```text
Owners(R) ≥ 1
```

The resource remains alive while ownership remains.

## 24.5 Deep-Copy Cost

Suppose an object graph contains `n` elements.

A straightforward deep copy may require work proportional to the number of elements and relationships copied:

```text
Time Complexity ≈ O(n)
```

Memory usage can also grow with the duplicated structure:

```text
Additional Memory ≈ O(n)
```

These are simplified models.

Cycles, custom copy rules, shared subgraphs, allocation overhead and data structures can change actual complexity.

---

# 25. Practical Coding Laboratories 🔬

Create:

```text
module-15-labs/
```

Suggested structure:

```text
module-15-labs/
├── 01-aliasing.cpp
├── 02-shallow-copy.cpp
├── 03-deep-copy.cpp
├── 04-ownership.cpp
├── 05-unique-ptr.cpp
├── 06-shared-ptr.cpp
├── 07-weak-ptr.cpp
├── 08-python-copying/
├── 09-java-copying/
├── 10-javascript-copying/
├── 11-go-copying/
├── 12-rust-ownership/
└── README.md
```

## LAB 01 — Aliasing Explorer

**Objective:** Understand multiple references to the same object.

```cpp
#include <iostream>

int main() {
    int number = 10;

    int& first = number;
    int& second = number;

    second = 50;

    std::cout << number << '\n';
    std::cout << first << '\n';
    std::cout << second << '\n';
}
```

Expected output:

```text
50
50
50
```

Explain why all three expressions observe the same value.

## LAB 02 — Shallow Copy

**Objective:** Observe pointer sharing.

Create a class containing a pointer.

Implement or observe member-wise pointer copying.

Inspect whether both objects point to the same allocation.

Do not leave both objects independently deleting the same resource.

## LAB 03 — Deep Copy

**Objective:** Create independent resources.

Implement:

- Constructor.
- Copy constructor.
- Copy assignment.
- Destructor.

Verify that changing one object's data does not change the other.

## LAB 04 — Unique Ownership

**Objective:** Understand `std::unique_ptr`.

```cpp
#include <iostream>
#include <memory>

int main() {
    auto first = std::make_unique<int>(100);

    auto second = std::move(first);

    std::cout << *second << '\n';

    if (!first) {
        std::cout << "first is empty\n";
    }
}
```

Explain the ownership transfer.

## LAB 05 — Shared Ownership

**Objective:** Understand reference-counted ownership.

```cpp
#include <iostream>
#include <memory>

int main() {
    auto first = std::make_shared<int>(100);

    auto second = first;

    std::cout << first.use_count() << '\n';
}
```

Expected output:

```text
2
```

Explain why the count is two.

## LAB 06 — Weak Ownership

**Objective:** Observe non-owning references.

Use `std::weak_ptr` and `lock()` to inspect whether a shared resource is still alive.

## LAB 07 — Python Shallow and Deep Copy

**Objective:** Compare nested object sharing.

```python
import copy

first = {
    "name": "Aman",
    "subjects": ["DSA", "OOP"]
}

shallow = copy.copy(first)
deep = copy.deepcopy(first)

shallow["subjects"].append("COA")
deep["subjects"].append("Python")

print(first)
print(shallow)
print(deep)
```

Record the output and explain the shared list.

## LAB 08 — JavaScript Structured Cloning

Compare:

```javascript
const shallow = { ...first };
const deep = structuredClone(first);
```

Modify nested objects and compare the results.

## LAB 09 — Go Slice Copying

Create a struct with a slice.

Assign the struct to another variable.

Modify the slice through the copied struct.

Then implement independent slice copying.

## LAB 10 — Rust Ownership

Experiment with:

- Moving a `String`.
- Borrowing a `String`.
- Cloning a `String`.
- Shared ownership through `Rc`.
- Non-owning observation through `Weak`.

---

# 26. Problem-Solving and Optimisation 🧠

## 26.1 Should We Always Deep Copy?

No.

Imagine a university application containing 10,000 student records.

If every component deep-copies every referenced object whenever it needs access, memory usage can grow significantly.

Sometimes shared immutable data is a better solution.

## 26.2 When Is Shallow Copy Appropriate?

Examples:

- Immutable configuration objects.
- Shared read-only metadata.
- Lightweight wrapper objects.
- Intentionally shared resources.

## 26.3 When Is Deep Copy Appropriate?

Examples:

- Independent editable document structures.
- Isolated test fixtures.
- Snapshot creation.
- Independent configuration editing.
- Duplicating mutable application state.

## 26.4 When Is Ownership Transfer Better?

Examples:

- Transferring a large buffer.
- Returning a newly allocated resource.
- Moving a unique file-management object.
- Passing exclusive ownership between components.

### Decision Model

```text
          NEED TO DUPLICATE DATA?
                    |
                    v
            MUST DATA BE INDEPENDENT?
                    |
             +------+------+
             |             |
            YES            NO
             |             |
             v             v
        DEEP COPY     CAN IT BE SHARED?
                           |
                      +----+----+
                      |         |
                     YES        NO
                      |         |
                      v         v
                  SHARE      TRANSFER
                 OWNERSHIP   OWNERSHIP
```

Always document the intended ownership and mutation behaviour.

---

# 27. Requirements and Design Exercise 🏗️

## Exercise ID: STAGE-III-M15-D01

**Title:** Independent Student Record and Shared University Resources.

### Scenario

A university system manages students, addresses, subjects, departments and shared institutional configuration.

The application must support student-record duplication without accidentally sharing mutable student information.

At the same time, certain institutional resources may intentionally be shared.

### Functional Requirements

1. Create student objects.
2. Store student details.
3. Maintain address information.
4. Maintain subject collections.
5. Duplicate student records.
6. Support independent modification of copied student details.
7. Share appropriate immutable university information.
8. Define ownership of dynamically allocated resources.
9. Avoid double-free errors.
10. Prevent unintended shared mutation.

### Non-Functional Requirements

- Clear ownership rules.
- Safe resource management.
- Maintainable design.
- Predictable copy behaviour.
- Automated tests.
- Documented assumptions.

### Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
OWNERSHIP_MODEL.md
SHALLOW_COPY_ANALYSIS.md
DEEP_COPY_DESIGN.md
RESOURCE_OWNERSHIP.md
COPY_POLICY.md
TEST_PLAN.md
MEMORY_SAFETY_REPORT.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

---

# 28. Professional Engineering Workflow 💼

Ownership-related bugs can be difficult to diagnose because the incorrect relationship may be created long before the failure becomes visible.

Use this workflow:

```text
       RECEIVE REQUIREMENT
               |
               v
        IDENTIFY RESOURCES
               |
               v
        MAP REFERENCES
               |
               v
       DEFINE OWNERSHIP
               |
               v
       SELECT COPY POLICY
               |
               v
        IMPLEMENT DESIGN
               |
               v
         WRITE TESTS
               |
               v
       CHECK RESOURCE SAFETY
               |
               v
         DEBUG ISSUES
               |
               v
         REVIEW CODE
               |
               v
       DOCUMENT DECISIONS
               |
               v
       SUBMIT PULL REQUEST
```

## Required Professional Questions

Before approving a design, ask:

1. Who owns this resource?
2. Who merely accesses it?
3. Can multiple objects modify it?
4. Is sharing intentional?
5. Does copying duplicate nested resources?
6. Can circular ownership occur?
7. What happens when an owner is destroyed?
8. Can a reference outlive its target?
9. Is resource cleanup deterministic?
10. Does the design match the business requirements?

---

# 29. Git and GitHub Practice 🌐

Create a feature branch:

```bash
git switch -c stage-iii/module-15-ownership
```

Suggested commits:

```bash
git add .
git commit -m "feat(module-15): demonstrate object aliasing"
```

```bash
git commit -m "feat(module-15): implement deep copy"
```

```bash
git commit -m "feat(module-15): add smart pointer ownership labs"
```

```bash
git commit -m "test(module-15): verify independent resource copies"
```

Push:

```bash
git push -u origin stage-iii/module-15-ownership
```

Your pull request should document:

- Ownership decisions.
- Copying behaviour.
- Resource-sharing assumptions.
- Test results.
- Memory-safety considerations.
- Known limitations.

---

# 30. Testing and Quality Assurance 🧪

Copying and ownership require specific tests.

| Test | What to Verify |
|---|---|
| Identity test | Are the objects actually distinct? |
| Aliasing test | Do both objects access the same nested resource? |
| Mutation test | Does modifying one object affect another? |
| Deep-copy test | Are mutable nested resources independent? |
| Ownership test | Is the resource's owner correctly defined? |
| Lifetime test | Does the resource remain alive while required? |
| Destruction test | Is the resource released correctly? |
| Circular-reference test | Can ownership cycles retain resources? |
| Exception test | Does failed copying leave objects valid? |
| Performance test | Is duplication unnecessarily expensive? |

## Example Test Scenario

Initial data:

```text
Student A:
Name: Aman
City: Lucknow
Subjects: DSA, OOP
```

Create a copy.

Modify the copied student's city:

```text
Student B:
Name: Aman
City: Delhi
Subjects: DSA, OOP
```

Expected result for an independent deep copy:

```text
Student A:
City: Lucknow

Student B:
City: Delhi
```

The original student's address remains unchanged.

---

# 31. Debugging and Code Review 🔍

When debugging shared-data problems, investigate:

### References

- Are multiple variables referring to the same object?
- Is a pointer being copied rather than the resource?
- Is the object still alive?

### Copy Behaviour

- Is the copy shallow or deep?
- Are nested objects independent?
- Is the copy policy documented?

### Ownership

- Who releases the resource?
- Are there multiple exclusive owners?
- Is shared ownership necessary?
- Can a cycle prevent reclamation?

### Safety

- Can a dangling pointer occur?
- Can double-free occur?
- Can an object outlive its dependencies?
- Can concurrent modifications create data races?

### Example Code Review Finding

Problematic:

```cpp
class Document {
public:
    std::string* content;
};
```

Questions:

- Who owns `content`?
- Can multiple documents point to the same string?
- Who deletes it?
- Should the resource be owned directly?
- Would `std::string` as a direct member be better?

A simpler design:

```cpp
class Document {
private:
    std::string content;
};
```

The `std::string` member manages its own storage.

This often eliminates unnecessary ownership complexity.

---

# 32. Industry Applications 🌍

| Engineering Domain | Application |
|---|---|
| Android Development | Data models and shared mutable state |
| Backend Engineering | Request objects and shared configuration |
| Database Systems | Snapshots and record duplication |
| Game Development | Entity cloning and resource sharing |
| AI Systems | Model configuration and tensor ownership |
| Distributed Systems | Data replication and serialisation |
| UI Development | Immutable state updates |
| Operating Systems | Resource ownership and shared memory |
| C++ Systems Programming | Smart pointers and memory safety |
| Rust Systems Programming | Ownership and borrowing |

### Real Engineering Insight

In large systems, copying policies are part of API design.

An API should make it reasonably clear whether a caller:

- Receives an independent value.
- Receives a shared reference.
- Borrows a resource.
- Takes ownership.
- Shares ownership.

Ambiguous ownership contracts are a major source of maintenance problems.

---

# 33. Advanced Engineering Concepts 🚀

## 33.1 Copy-on-Write

Copy-on-Write (COW) is a strategy where multiple objects initially share underlying data.

A physical copy is created only when a modification requires independent data.

Conceptually:

```text
       OBJECT A             OBJECT B
           |                    |
           +---------+----------+
                     |
                     v
                SHARED DATA
```

When B modifies the data:

```text
       OBJECT A             OBJECT B
           |                    |
           v                    v
        DATA A                DATA B
```

COW can reduce unnecessary copying.

However, it requires careful implementation, especially with concurrency and mutation.

It should not be assumed that ordinary C++ copying automatically uses COW.

## 33.2 Immutable Data Sharing

If data cannot be modified, sharing becomes safer.

For example, several components can access the same immutable configuration object without worrying about concurrent mutation.

Immutability is therefore a useful design technique for reducing accidental shared-state bugs.

## 33.3 Structural Sharing

Some advanced data structures reuse unchanged parts of an object graph rather than duplicating everything.

This is useful in:

- Functional programming.
- Persistent data structures.
- Immutable application state.
- Versioned documents.

## 33.4 Ownership Graphs

A large software system can be represented as a graph.

Nodes represent objects or resources.

Edges represent relationships such as:

- Owns.
- Borrows.
- References.
- Shares ownership.
- Depends on.

Example:

```text
        APPLICATION
             |
          OWNS
             |
             v
       STUDENT REGISTRY
          /       \
       OWNS       OWNS
        /           \
       v             v
   STUDENT A      STUDENT B
       |             |
     BORROWS       BORROWS
       |             |
       +------+------+
              |
              v
       SHARED UNIVERSITY
          CONFIGURATION
```

This kind of diagram helps engineers identify lifecycle and ownership responsibilities before implementation.

## 33.5 Serialization Is Not the Same as Copying

Serialization converts data into a representation suitable for storage or transmission.

Deserialization reconstructs data from that representation.

Although serialization can be used to produce independent objects, it is not automatically equivalent to deep copying.

It may:

- Omit fields.
- Transform values.
- Lose object identity relationships.
- Reject unsupported types.
- Produce different runtime types.

Use serialization when data interchange or persistence is the actual requirement.

---

# 34. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Fundamentals

1. Define aliasing.
2. What is a shallow copy?
3. What is a deep copy?
4. Differentiate shared references and independent objects.
5. Why does copying an object not always duplicate its nested resources?

### T2 — C++ Ownership

6. What happens when a compiler-generated copy constructor copies a raw pointer?
7. Why can double-free occur?
8. What is the Rule of Three?
9. What is the Rule of Five?
10. Why is the Rule of Zero recommended?

### T3 — Multi-Language Models

11. Differentiate Python `copy.copy()` and `copy.deepcopy()`.
12. Why does Java assignment not create an independent object?
13. What does JavaScript spread syntax copy?
14. How does Go struct copying interact with slices?
15. Differentiate Rust borrowing and cloning.

### T4 — Ownership Models

16. What is unique ownership?
17. What is shared ownership?
18. What is a non-owning reference?
19. What is an ownership cycle?
20. How can `weak_ptr` help in C++?

### T5 — Engineering

21. When should deep copying be avoided?
22. Why is immutable data sharing useful?
23. What is Copy-on-Write?
24. What is structural sharing?
25. Why must an API document its ownership contract?

## Professional Assessment

1. Inspect an unfamiliar object graph.
2. Identify shared resources.
3. Draw an ownership graph.
4. Recommend copy policies.
5. Implement a deep-copy operation.
6. Write tests for nested mutable objects.
7. Identify potential ownership cycles.
8. Review a resource-owning component.
9. Submit a documented pull request.

---

# 35. Mastery and Progress Tracker 📈

| Competency | Status |
|---|---|
| Understand references | ⬜ |
| Understand aliasing | ⬜ |
| Understand shallow copying | ⬜ |
| Understand deep copying | ⬜ |
| Analyse nested objects | ⬜ |
| Implement C++ deep copying | ⬜ |
| Understand Rule of Three | ⬜ |
| Understand Rule of Five and Zero | ⬜ |
| Understand Python copy protocols | ⬜ |
| Understand Java reference sharing | ⬜ |
| Understand JavaScript cloning | ⬜ |
| Understand Go struct and slice copying | ⬜ |
| Understand Rust ownership | ⬜ |
| Understand unique ownership | ⬜ |
| Understand shared ownership | ⬜ |
| Understand `unique_ptr`, `shared_ptr`, `weak_ptr` | ⬜ |
| Identify circular ownership | ⬜ |
| Complete practical laboratories | ⬜ |
| Complete engineering exercise | ⬜ |
| Complete assessments | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 36. Module Completion Criteria 🏆

Module 15 is complete when you can independently:

- Explain references and aliasing.
- Differentiate shallow and deep copying.
- Draw nested object-reference diagrams.
- Explain pointer-copying problems in C++.
- Implement safe deep-copy operations.
- Apply the Rule of Three where necessary.
- Explain the Rule of Five and Rule of Zero.
- Understand Python shallow and deep copying.
- Understand Java reference sharing.
- Explain JavaScript and TypeScript copying.
- Understand Go struct and slice copying.
- Explain Rust ownership, borrowing and cloning.
- Distinguish unique ownership from shared ownership.
- Use C++ smart pointers appropriately.
- Identify ownership cycles.
- Design and test a resource-ownership policy.
- Review ownership relationships in unfamiliar code.

**Documentation alone does not establish mastery. Practical implementation, testing and explanation are required.** 🎯

---

# 37. Final Mental Model 🧠

Let's compress the entire module into one visual.

```text
              ORIGINAL OBJECT
                     |
                     v
               COPY REQUEST
                     |
                     v
             WHAT IS DUPLICATED?
                     |
            +--------+--------+
            |                 |
            v                 v
       OUTER OBJECT       NESTED RESOURCES
            |                 |
            v                 v
       NEW OBJECT         SHARED OR COPIED?
                              |
                       +------+------+
                       |             |
                       v             v
                    SHARED        INDEPENDENT
                       |             |
                       v             v
                   ALIASING      DEEP COPY
                       |             |
                       +------+------+
                              |
                              v
                       OWNERSHIP RULES
                              |
                              v
                        SAFE LIFETIME
                              |
                              v
                       CORRECT SOFTWARE
```

Remember these six questions:

1. **What exactly is being copied?**
2. **Which objects are new?**
3. **Which resources remain shared?**
4. **Who owns each resource?**
5. **Who is allowed to modify it?**
6. **Who is responsible for releasing it?**

If you can answer these questions, you are developing the ability to reason about complex object graphs and resource lifecycles.

---

# 38. Next Module Preview 🚀

## Module 16 — Resource Management, RAII and Garbage Collection

Now that we understand copying, sharing and ownership, we are ready for the next question:

**What happens when a program no longer needs a resource?**

Consider:

- A file opened by an application.
- A database connection.
- A dynamically allocated object.
- A network socket.
- A mutex.
- A memory buffer.

Who releases these resources?

What is RAII?

How does garbage collection work?

Why does Java still need explicit resource cleanup?

How does Python use context managers?

Why does Rust use deterministic destruction?

These are the topics we will explore in Module 16. 🧹

---

# 39. Module 15 Status 🎓

| Property | Status |
|---|---|
| Module Architecture | Defined |
| References and Aliasing | Covered |
| Shallow Copy | Covered |
| Deep Copy | Covered |
| C++ Resource Copying | Covered |
| Rule of Three/Five/Zero | Covered |
| Multi-Language Comparison | Covered |
| Ownership Models | Covered |
| Smart Pointers | Covered |
| Circular Ownership | Covered |
| Practical Laboratories | Defined |
| Engineering Exercise | Defined |
| Professional Workflow | Defined |
| Assessments | Defined |
| Practical Mastery | Pending |

**Module 15 — Shallow Copy, Deep Copy and Ownership: Documentation Complete.** 📘

**Next:** Module 16 — Resource Management, RAII and Garbage Collection. 🚀
