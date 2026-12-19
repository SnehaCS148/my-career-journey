# 🚀 Chapter 34 — Move Semantics, Rvalue References & Smart Pointers

> **Engineering mindset:** Efficient C++ programming is not just about reducing execution time. It is about designing clear ownership, avoiding unnecessary resource duplication and managing object lifetimes correctly. 🧠

---

# 🎯 1. Chapter Mission

Modern C++ introduced move semantics in C++11 to make resource management more efficient.

Before understanding move semantics, we need to understand:

- Lvalues and rvalues.
- References and object lifetime.
- Copy operations.
- Resource ownership.
- Move operations.
- Smart pointers.

### Learning Outcomes

By the end of this chapter, you should be able to:

1. Differentiate lvalues and rvalues.
2. Understand lvalue references and rvalue references.
3. Understand the purpose of `std::move`.
4. Explain move constructors.
5. Implement move assignment operators.
6. Compare copy and move operations.
7. Understand moved-from object states.
8. Use `std::unique_ptr`.
9. Use `std::shared_ptr`.
10. Use `std::weak_ptr`.
11. Understand ownership transfer.
12. Identify memory leaks, double deletion and dangling pointers.
13. Apply RAII and smart pointers in practical applications.

### Chapter Roadmap

| Part | Topic |
|---|---|
| A | Understanding the copying problem |
| B | Lvalues and rvalues |
| C | Lvalue and rvalue references |
| D | `std::move` |
| E | Move constructors |
| F | Move assignment |
| G | Copy vs move |
| H | Smart pointers |
| I | Ownership and memory safety |
| J | Industry Reality Check |
| K | Coding Laboratory |

---

# 🧩 PART A — UNDERSTANDING THE COPYING PROBLEM

## 2. Why Do We Need Move Semantics?

Let's start with a simple example.

Suppose we have:

```cpp
#include <iostream>
#include <vector>

int main() {

    std::vector<int> first = {
        10, 20, 30, 40, 50
    };

    std::vector<int> second = first;

    return 0;
}
```

What happens here?

```cpp
std::vector<int> second = first;
```

This creates a copy of the vector.

Conceptually:

```text
first
  |
  v
[10, 20, 30, 40, 50]

second
  |
  v
[10, 20, 30, 40, 50]
```

The two vectors have separate storage.

Modifying one does not modify the other.

### The Problem

Imagine the vector contains 10 lakh elements.

Copying it may require:

1. Allocating another memory buffer.
2. Constructing or copying every element.
3. Maintaining separate storage.
4. Eventually destroying both collections.

This work may be unnecessary if the original object is no longer needed.

### Think Like an Engineer

Suppose an application downloads a large dataset.

After processing it, the application needs to transfer the dataset into another object.

Do we really need two independent copies?

Maybe not.

We might only need to transfer ownership of the existing resources.

**Move semantics makes this possible.** ⚡

---

## 3. Traditional Copying vs Moving

### Copying

```cpp
std::vector<int> first = {10, 20, 30};

std::vector<int> second = first;
```

Conceptually:

```text
first  ------> [10, 20, 30]

second ------> [10, 20, 30]
```

Two independent collections.

### Moving

```cpp
std::vector<int> first = {10, 20, 30};

std::vector<int> second = std::move(first);
```

Conceptually:

```text
Before:

first  ------> [10, 20, 30]

After:

first  ------> Moved-from state

second ------> [10, 20, 30]
```

For a typical vector move with the standard allocator, the underlying allocation can be transferred instead of copying every element.

The moved-from vector remains valid, but its contents are unspecified.

### Important Clarification

Moving does not mean that every object is guaranteed to transfer memory without performing work.

The behaviour depends on the type and its move operations.

For example:

- A vector can often transfer its allocation.
- A small integer may simply be copied.
- A custom class may implement its move constructor however its design requires.

**Move semantics enables efficient transfer; it does not guarantee that every move is faster than every copy.**

---

# 🔍 PART B — LVALUES AND RVALUES

## 4. What Is an Lvalue?

An lvalue is an expression that identifies an object or function.

A simple way to understand it:

An lvalue generally refers to an identifiable object that has a location.

Example:

```cpp
int number = 100;

number = 200;
```

Here:

```cpp
number
```

is an lvalue.

It identifies a particular object.

Other examples:

```cpp
int a = 10;

int& reference = a;

a;
reference;
```

Both `a` and `reference` are lvalue expressions.

### Visual Representation

```text
Variable: number

Memory location
       |
       v
   +-------+
   |  100  |
   +-------+

Expression: number
```

---

## 5. What Is an Rvalue?

An rvalue is an expression that does not fall into the lvalue category.

For beginner understanding, many temporary values are rvalues.

Example:

```cpp
int result = 10 + 20;
```

Here:

```cpp
10 + 20
```

is an rvalue expression.

Other examples:

```cpp
100;

a + b;

std::string("Hello");
```

These expressions produce values that can be used to initialize or assign objects.

### Comparison

| Lvalue | Rvalue |
|---|---|
| Identifies an object or function | Does not identify an object in the lvalue sense |
| Can generally appear on the left side of assignment when modifiable | Cannot generally be assigned to directly |
| Has identity | Often represents a temporary value |
| Example: `number` | Example: `10 + 20` |

### Important Technical Detail

C++ has more expression categories than just lvalue and rvalue.

The complete classification includes:

- lvalue
- xvalue
- prvalue
- glvalue
- rvalue

For this chapter, focus first on lvalues, prvalues, xvalues and the broader rvalue category.

---

## 6. Understanding Lvalue and Rvalue Through Code

Consider:

```cpp
int a = 10;

int b = a;
```

Here:

- `a` is an lvalue.
- `10` is a prvalue.
- `b` is initialized from the value of `a`.

Now:

```cpp
int c = a + b;
```

The expression:

```cpp
a + b
```

is a prvalue.

Now consider:

```cpp
int&& reference = 100;
```

The literal `100` is a prvalue.

An rvalue reference can bind to it.

### Quick Classification

| Expression | Category |
|---|---|
| `a` | lvalue |
| `b` | lvalue |
| `100` | prvalue |
| `a + b` | prvalue |
| `std::move(a)` | xvalue |
| `*ptr` | lvalue |
| `std::string("Hello")` | prvalue |

### Practical Exercise

Identify the expression category:

```cpp
int x = 10;

x;
10;
x + 5;
std::move(x);
```

Answers:

- `x` → lvalue
- `10` → prvalue
- `x + 5` → prvalue
- `std::move(x)` → xvalue

---

# 🔗 PART C — LVALUE REFERENCES AND RVALUE REFERENCES

## 7. Lvalue References

We already studied references in Chapter 13.

Example:

```cpp
int number = 100;

int& reference = number;
```

A reference acts as another name for an existing object.

### Important Rules

- An lvalue reference generally binds to an lvalue.
- It must be initialized.
- It cannot later be reseated to refer to another object.

Example:

```cpp
int a = 10;
int b = 20;

int& ref = a;

ref = b;
```

Does `ref` now refer to `b`?

No.

It still refers to `a`.

The assignment copies the value of `b` into `a`.

Afterward:

```text
a = 20
b = 20
ref refers to a
```

---

## 8. Rvalue References

C++11 introduced rvalue references.

Syntax:

```cpp
T&& reference;
```

Example:

```cpp
int&& reference = 100;
```

Here, `reference` is an rvalue reference bound to a temporary value.

### Why Are Rvalue References Important?

They allow functions to distinguish between:

- Objects that can be safely treated as existing named values.
- Objects whose resources may be transferred.

This distinction is central to move semantics.

### Example

```cpp
#include <iostream>

void display(int& value) {
    std::cout << "Lvalue reference\n";
}

void display(int&& value) {
    std::cout << "Rvalue reference\n";
}

int main() {

    int number = 100;

    display(number);

    display(200);

    return 0;
}
```

Output:

```text
Lvalue reference
Rvalue reference
```

### Why?

First call:

```cpp
display(number);
```

`number` is an lvalue.

Therefore, the lvalue-reference overload is selected.

Second call:

```cpp
display(200);
```

`200` is a prvalue.

Therefore, the rvalue-reference overload is selected.

### Important Rule: Named Rvalue References Are Lvalues

Consider:

```cpp
int&& reference = 100;
```

Although `reference` has type `int&&`, the expression:

```cpp
reference
```

is an lvalue because it is a named variable.

This is one of the most important rules in advanced C++.

Example:

```cpp
void process(int& value) {
    std::cout << "Lvalue";
}

void process(int&& value) {
    std::cout << "Rvalue";
}

int main() {

    int&& reference = 100;

    process(reference);

}
```

Output:

```text
Lvalue
```

Why?

Because the expression `reference` is an lvalue.

To cast it back to an xvalue, use:

```cpp
process(std::move(reference));
```

Output:

```text
Rvalue
```

---

# ⚡ PART D — STD::MOVE

## 9. What Is `std::move`?

`std::move` is a utility introduced in C++11.

Header:

```cpp
#include <utility>
```

It converts an expression into an xvalue.

This allows move constructors and move assignment operators to become eligible for overload resolution.

Example:

```cpp
#include <iostream>
#include <string>
#include <utility>

int main() {

    std::string first = "Modern C++";

    std::string second = std::move(first);

    std::cout << second;

    return 0;
}
```

Output:

```text
Modern C++
```

### What Actually Happened?

Before:

```text
first ------> "Modern C++"
```

After:

```text
first ------> Valid but moved-from state

second -----> "Modern C++"
```

The string's move constructor can transfer its resources.

### Critical Clarification

`std::move` does not itself move anything.

It is essentially a cast.

The type's move constructor or move assignment operator performs the actual operation.

### Conceptual Implementation

A simplified representation of `std::move` looks like:

```cpp
template <typename T>
std::remove_reference_t<T>&& move(T&& value) {

    return static_cast<
        std::remove_reference_t<T>&&
    >(value);

}
```

This is a conceptual implementation, not a complete replacement for the standard library implementation.

### Why Is `std::move` Useful?

- Enables move construction.
- Enables move assignment.
- Supports ownership transfer.
- Helps avoid unnecessary copying.
- Supports efficient resource management.

---

## 10. `std::move` Does Not Guarantee a Move

Consider:

```cpp
int a = 10;

int b = std::move(a);
```

The result is still:

```cpp
int b = 10;
```

There is no special resource transfer.

Integers have no dynamically managed resource to transfer.

The operation behaves like an ordinary value copy.

### Another Example

```cpp
const std::string first = "Hello";

std::string second = std::move(first);
```

Does this necessarily invoke the string move constructor?

No.

Because `first` is const, `std::move(first)` produces a `const std::string&&`.

The ordinary string move constructor expects a non-const rvalue reference.

The const-qualified source generally cannot bind to it, so copying is selected instead.

### Engineering Rule

Do not blindly add `std::move` everywhere.

Use it when transferring a resource is intentional and the object's state afterward is handled correctly.

---

# 🏗️ PART E — MOVE CONSTRUCTORS

## 11. What Is a Move Constructor?

A move constructor initializes a new object by taking resources from another object.

General syntax:

```cpp
ClassName(ClassName&& other);
```

Example:

```cpp
class Buffer {

public:

    Buffer(Buffer&& other);

};
```

It accepts an rvalue reference to another object of the same class.

### Why Do We Need It?

Consider a class that manages a dynamically allocated array.

Copying the array requires allocating new memory and copying its contents.

Moving can instead transfer ownership of the existing allocation.

---

## 12. Understanding Copy Constructor vs Move Constructor

Suppose we have:

```cpp
class Buffer {

private:

    int* data;

    int size;

};
```

A copy constructor might perform:

1. Allocate a new array.
2. Copy all elements.
3. Store the new pointer.

A move constructor might:

1. Take the source pointer.
2. Take the source size.
3. Reset the source object to an empty state.

### Conceptual Diagram

**Copy:**

```text
Original Object
       |
       v
   [10 20 30]

       |
       | Copy
       v

New Object
       |
       v
   [10 20 30]
```

**Move:**

```text
Original Object
       |
       v
   [10 20 30]

       |
       | Transfer ownership
       v

New Object
       |
       v
   [10 20 30]

Original becomes empty
```

---

## 13. Implementing a Move Constructor

Let's implement a resource-owning class.

```cpp
#include <iostream>
#include <utility>

class Buffer {

private:

    int* data;

    int size;

public:

    Buffer(int s)
        : data(new int[s]), size(s) {

        std::cout << "Constructor\n";

    }

    ~Buffer() {

        delete[] data;

        std::cout << "Destructor\n";

    }

    Buffer(const Buffer& other)
        : data(new int[other.size]), size(other.size) {

        for (int i = 0; i < size; i++) {
            data[i] = other.data[i];
        }

        std::cout << "Copy Constructor\n";

    }

    Buffer(Buffer&& other) noexcept
        : data(other.data), size(other.size) {

        other.data = nullptr;

        other.size = 0;

        std::cout << "Move Constructor\n";

    }

};

int main() {

    Buffer first(5);

    Buffer second = std::move(first);

    return 0;
}
```

Expected conceptual output:

```text
Constructor
Move Constructor
Destructor
Destructor
```

### Understand the Move Constructor

```cpp
Buffer(Buffer&& other) noexcept
```

This declares a move constructor.

```cpp
data(other.data)
```

Takes the source pointer.

```cpp
size(other.size)
```

Takes the source size.

```cpp
other.data = nullptr;
```

Prevents the source from retaining ownership of the allocation.

```cpp
other.size = 0;
```

Marks the source as empty.

### Why Is This Safe?

After the move:

- `second` owns the allocation.
- `first` no longer owns it.
- Both destructors can execute safely.
- The allocation is released once.

### Important Design Rule

A moved-from object must remain valid.

Its exact value may be unspecified unless the class documents a stronger postcondition.

In our example, we deliberately define the moved-from `Buffer` as empty.

---

# 🔁 PART F — MOVE ASSIGNMENT OPERATOR

## 14. What Is Move Assignment?

Move assignment transfers resources into an already existing object.

Syntax:

```cpp
ClassName& operator=(ClassName&& other);
```

### Difference Between Move Construction and Move Assignment

Move construction:

```cpp
Buffer second = std::move(first);
```

Creates a new object.

Move assignment:

```cpp
second = std::move(first);
```

Replaces the resources of an existing object.

### Comparison

| Move Constructor | Move Assignment |
|---|---|
| Creates a new object | Operates on an existing object |
| `Buffer(Buffer&&)` | `operator=(Buffer&&)` |
| No previous destination resources to release | Existing destination resources may need cleanup |

---

## 15. Implementing Move Assignment

Let's improve our `Buffer` class.

```cpp
#include <iostream>
#include <utility>

class Buffer {

private:

    int* data;

    int size;

public:

    Buffer(int s)
        : data(new int[s]), size(s) {

        std::cout << "Constructor\n";

    }

    ~Buffer() {

        delete[] data;

        std::cout << "Destructor\n";

    }

    Buffer(const Buffer& other)
        : data(new int[other.size]), size(other.size) {

        for (int i = 0; i < size; i++) {
            data[i] = other.data[i];
        }

        std::cout << "Copy Constructor\n";

    }

    Buffer(Buffer&& other) noexcept
        : data(other.data), size(other.size) {

        other.data = nullptr;

        other.size = 0;

        std::cout << "Move Constructor\n";

    }

    Buffer& operator=(Buffer&& other) noexcept {

        if (this == &other) {
            return *this;
        }

        delete[] data;

        data = other.data;

        size = other.size;

        other.data = nullptr;

        other.size = 0;

        std::cout << "Move Assignment\n";

        return *this;

    }

};

int main() {

    Buffer first(5);

    Buffer second(10);

    second = std::move(first);

    return 0;
}
```

### Understand the Steps

**Step 1 — Self-assignment protection**

```cpp
if (this == &other) {
    return *this;
}
```

Prevents unnecessary operations when the object is assigned to itself through an rvalue reference.

**Step 2 — Release existing destination resources**

```cpp
delete[] data;
```

The destination previously owned memory.

It must release that memory before taking ownership of another allocation.

**Step 3 — Transfer ownership**

```cpp
data = other.data;
size = other.size;
```

The destination takes the source resources.

**Step 4 — Reset the source**

```cpp
other.data = nullptr;
other.size = 0;
```

The source no longer owns the allocation.

**Step 5 — Return the destination**

```cpp
return *this;
```

Supports normal assignment-expression behaviour.

### Important Note

This class is educational.

Production resource-owning classes should strongly consider the Rule of Zero and standard containers instead of implementing raw memory ownership manually.

Also, a complete class with custom copy and move operations should be carefully designed for exception safety and invariants.

---

# ⚖️ PART G — COPY VS MOVE

## 16. Complete Comparison

| Feature | Copy | Move |
|---|---|---|
| Purpose | Duplicate value/resources | Transfer resources where supported |
| Source | Normally preserved | May become moved-from |
| Memory allocation | May allocate new storage | May avoid new allocation |
| Element processing | May copy elements | May transfer ownership |
| Performance | Can be expensive | Often cheaper for resource-owning types |
| Main operation | Copy constructor/assignment | Move constructor/assignment |

### Example

```cpp
std::string first = "Android";

std::string second = first;
```

Copying.

```cpp
std::string third = std::move(first);
```

Moving, when the appropriate move operation is selected.

### How to Observe Copy and Move?

Create a custom class that prints messages in:

- Constructor.
- Copy constructor.
- Move constructor.
- Copy assignment.
- Move assignment.
- Destructor.

Then run:

```cpp
Buffer first(5);

Buffer second = first;

Buffer third = std::move(first);
```

Observe which operations are called.

This is one of the best ways to understand C++ object behaviour.

---

# 🧠 PART H — SPECIAL MEMBER FUNCTIONS

## 17. Rule of Three, Rule of Five and Rule of Zero

These rules help developers design resource-owning classes.

### Rule of Three

If a class needs a custom implementation of any of these:

1. Destructor.
2. Copy constructor.
3. Copy assignment operator.

It probably needs all three.

This is especially relevant when the class manually manages resources.

### Rule of Five

C++11 added move operations to the discussion.

The five operations are:

1. Destructor.
2. Copy constructor.
3. Copy assignment.
4. Move constructor.
5. Move assignment.

A resource-owning class may need to define all five.

### Rule of Zero

The preferred modern approach is often to use types that manage their own resources.

Example:

```cpp
#include <vector>
#include <string>

class Student {

private:

    std::string name;

    std::vector<int> marks;

};
```

This class may not need any custom destructor, copy constructor or move constructor.

The member types already manage their resources.

### Engineering Takeaway

Prefer the Rule of Zero.

Implement custom special member functions only when there is a genuine design requirement.

---

# 🔐 PART I — SMART POINTERS

## 18. Why Do We Need Smart Pointers?

Consider:

```cpp
int* ptr = new int(100);
```

The programmer manually manages the allocated object.

The memory must eventually be released:

```cpp
delete ptr;
```

But what if the program returns early?

```cpp
int* ptr = new int(100);

if (someCondition) {
    return 0;
}

delete ptr;
```

If `someCondition` is true, the memory is not released.

This is a memory leak.

### What Is a Smart Pointer?

A smart pointer is an object that provides pointer-like access while managing resource ownership and lifetime.

C++11 introduced:

1. `std::unique_ptr`
2. `std::shared_ptr`
3. `std::weak_ptr`

Header:

```cpp
#include <memory>
```

Smart pointers work with RAII.

When the owning smart pointer is destroyed, its managed resource is released according to its ownership model and deleter.

---

# 🟢 PART J — UNIQUE_PTR

## 19. What Is `std::unique_ptr`?

`std::unique_ptr` represents exclusive ownership of a dynamically managed object.

Only one `unique_ptr` owns that object at a time.

Example:

```cpp
#include <iostream>
#include <memory>

int main() {

    std::unique_ptr<int> ptr =
        std::make_unique<int>(100);

    std::cout << *ptr;

    return 0;
}
```

Output:

```text
100
```

When `ptr` goes out of scope, the managed integer is automatically destroyed.

### Why Is This Better?

- No explicit `delete`.
- Clear ownership.
- Automatic cleanup.
- Supports ownership transfer.
- Helps prevent accidental shared ownership.

### Prefer `make_unique`

Instead of:

```cpp
std::unique_ptr<int> ptr(new int(100));
```

Prefer:

```cpp
auto ptr = std::make_unique<int>(100);
```

`std::make_unique` was introduced in C++14.

---

## 20. Unique Ownership

Consider:

```cpp
auto ptr1 = std::make_unique<int>(100);
```

This is valid.

But:

```cpp
auto ptr2 = ptr1;
```

This does not compile.

Why?

Because copying a `unique_ptr` is disabled.

There must not be two independent owners.

### Transfer Ownership

Use:

```cpp
auto ptr2 = std::move(ptr1);
```

Now:

```text
Before:

ptr1 ------> [100]

ptr2 ------> Empty

After:

ptr1 ------> Empty

ptr2 ------> [100]
```

### Example

```cpp
#include <iostream>
#include <memory>
#include <utility>

int main() {

    auto ptr1 = std::make_unique<int>(100);

    auto ptr2 = std::move(ptr1);

    if (ptr1 == nullptr) {
        std::cout << "ptr1 is empty\n";
    }

    std::cout << *ptr2;

    return 0;
}
```

Output:

```text
ptr1 is empty
100
```

### Important Rule

`unique_ptr` supports exclusive ownership, not exclusive access.

Other raw pointers or references may temporarily observe the object, but they do not own it.

Those observers must not outlive the managed object.

---

## 21. Passing `unique_ptr` to Functions

There are different ways to pass a smart pointer depending on ownership requirements.

### A. Borrow the Object

```cpp
void display(const Device& device);
```

This is often the best option if the function only needs to read the object.

### B. Borrow the Smart Pointer

```cpp
void inspect(const std::unique_ptr<Device>& device);
```

Use this when the function specifically needs to inspect the smart pointer itself.

### C. Transfer Ownership

```cpp
void process(std::unique_ptr<Device> device);
```

Calling:

```cpp
process(std::move(device));
```

transfers ownership to the function.

### Engineering Rule

Do not pass a smart pointer by value unless ownership transfer or shared ownership is actually part of the function's contract.

---

# 🔵 PART K — SHARED_PTR

## 22. What Is `std::shared_ptr`?

`std::shared_ptr` supports shared ownership.

Multiple `shared_ptr` objects can own the same resource.

The resource is destroyed when the final shared owner releases it.

Example:

```cpp
#include <iostream>
#include <memory>

int main() {

    auto ptr1 = std::make_shared<int>(100);

    auto ptr2 = ptr1;

    std::cout << ptr1.use_count();

    return 0;
}
```

Output:

```text
2
```

Both pointers share ownership.

### Visual Representation

```text
       ptr1
         |
         |
         v
    +-----------+
    | Shared    |
    | Control   |
    | Block     |
    +-----------+
         |
         v
       [100]
         ^
         |
       ptr2
```

The control block tracks shared ownership information.

It also manages the deleter and other control information.

### When Does the Object Get Destroyed?

```cpp
auto ptr1 = std::make_shared<int>(100);

{
    auto ptr2 = ptr1;
}

// ptr2 destroyed
// ptr1 still owns the object

```

The object remains alive because `ptr1` still owns it.

When `ptr1` is destroyed, the final shared owner releases the object.

---

## 23. `use_count()`

Example:

```cpp
#include <iostream>
#include <memory>

int main() {

    auto ptr1 = std::make_shared<int>(100);

    std::cout << ptr1.use_count() << '\n';

    auto ptr2 = ptr1;

    std::cout << ptr1.use_count() << '\n';

    auto ptr3 = ptr2;

    std::cout << ptr1.use_count() << '\n';

    return 0;
}
```

Output:

```text
1
2
3
```

The count represents the number of shared owners.

### Important Engineering Note

Do not build correctness-critical application logic around `use_count()` observations.

In multithreaded programs, the count can change concurrently.

Also, shared ownership does not automatically make the managed object's contents thread-safe.

---

# 🟡 PART L — WEAK_PTR

## 24. Why Do We Need `std::weak_ptr`?

Shared ownership can introduce a problem called a reference cycle.

Consider two objects:

```text
Object A ------> Object B

Object B ------> Object A
```

If both references are `shared_ptr`, they may keep each other alive forever.

Neither object's shared ownership count reaches zero.

This can cause a memory leak.

### Solution: `std::weak_ptr`

A `weak_ptr` observes an object managed by `shared_ptr` without increasing its strong ownership count.

Example:

```cpp
#include <iostream>
#include <memory>

int main() {

    auto shared = std::make_shared<int>(100);

    std::weak_ptr<int> weak = shared;

    std::cout << shared.use_count() << '\n';

    return 0;
}
```

Output:

```text
1
```

The weak pointer does not increase the shared ownership count.

---

## 25. Using `lock()`

A weak pointer cannot directly provide normal ownership-based access to the object.

Use:

```cpp
lock()
```

It attempts to create a temporary `shared_ptr`.

Example:

```cpp
#include <iostream>
#include <memory>

int main() {

    auto shared = std::make_shared<int>(100);

    std::weak_ptr<int> weak = shared;

    if (auto locked = weak.lock()) {

        std::cout << *locked;

    } else {

        std::cout << "Object no longer exists";

    }

    return 0;
}
```

Output:

```text
100
```

### What If the Object Is Destroyed?

```cpp
std::weak_ptr<int> weak;

{
    auto shared = std::make_shared<int>(100);

    weak = shared;
}

if (auto locked = weak.lock()) {
    std::cout << *locked;
} else {
    std::cout << "Expired";
}
```

Output:

```text
Expired
```

The shared owner disappeared.

The weak pointer can detect that the object no longer exists.

---

# ⚖️ PART M — SMART POINTER COMPARISON

## 26. Unique vs Shared vs Weak

| Feature | `unique_ptr` | `shared_ptr` | `weak_ptr` |
|---|---|---|---|
| Ownership | Exclusive | Shared | Non-owning observer |
| Copyable | No | Yes | Yes |
| Movable | Yes | Yes | Yes |
| Ownership count | No shared count | Strong reference count | Does not increase strong count |
| Resource cleanup | When owner is destroyed | When final shared owner is destroyed | Does not destroy resource |
| Main use | Single owner | Multiple owners | Observe shared resource |

### Which One Should You Use?

**Use `unique_ptr` when:**

- One component owns an object.
- Ownership transfer is required.
- Shared ownership is unnecessary.

**Use `shared_ptr` when:**

- Multiple components genuinely share ownership.
- The object's lifetime depends on multiple independent owners.

**Use `weak_ptr` when:**

- You need to observe a shared object.
- You need to avoid reference cycles.
- You need to check whether an object still exists.

### Important Engineering Principle

Prefer `unique_ptr` by default when dynamic ownership is required.

Use `shared_ptr` only when shared lifetime ownership is part of the actual design.

Shared ownership has additional bookkeeping and can make lifetime reasoning more complicated.

---

# ⚠️ PART N — COMMON MEMORY MANAGEMENT BUGS

## 27. Memory Leak

A memory leak occurs when dynamically allocated memory becomes unreachable without being released.

Example:

```cpp
int* ptr = new int(100);

ptr = nullptr;
```

The allocated integer is now unreachable.

The memory was not released.

### Solution

Use proper ownership and RAII:

```cpp
auto ptr = std::make_unique<int>(100);
```

---

## 28. Double Deletion

Example:

```cpp
int* ptr = new int(100);

delete ptr;

delete ptr;
```

Deleting the same allocation twice results in undefined behaviour.

### Better Approach

Avoid multiple independent raw owners.

Use a smart pointer with a clear ownership model.

---

## 29. Dangling Pointer

Example:

```cpp
int* ptr = nullptr;

{
    int number = 100;

    ptr = &number;
}

// number no longer exists
```

`ptr` is dangling after the block ends.

Dereferencing it is undefined behaviour.

### Solution

Ensure observers do not outlive the object they refer to.

Use appropriate ownership and lifetime design.

---

## 30. Shared Pointer Reference Cycle

Imagine:

```cpp
struct Node {

    std::shared_ptr<Node> next;

};
```

If two nodes strongly own each other, their reference counts may never reach zero.

A suitable relationship may instead use:

```cpp
struct Node {

    std::shared_ptr<Node> next;

    std::weak_ptr<Node> previous;

};
```

This is a common pattern for doubly linked ownership relationships.

---

# 🏢 PART O — INDUSTRY REALITY CHECK

## 31. Hypothetical Scenario: Android Native Image Processing Component

Imagine an Android native component written in C++.

It processes camera frames.

Each frame may contain a large pixel buffer.

The system must:

1. Receive image data.
2. Process it.
3. Transfer processed data.
4. Release memory safely.

### Problem 1 — Unnecessary Copying

A developer writes:

```cpp
std::vector<unsigned char> processFrame(
    std::vector<unsigned char> frame
) {

    // Process frame

    return frame;

}
```

Depending on how the function is called, copies may occur when an lvalue is passed.

### Investigation

Check:

- Function parameter type.
- Caller expression category.
- Return-value behaviour.
- Copy constructor calls.
- Move constructor calls.
- Allocation count.

### Possible Improvement

If the function is intended to consume ownership:

```cpp
std::vector<unsigned char> processFrame(
    std::vector<unsigned char> frame
) {

    // Process frame

    return frame;

}
```

Caller:

```cpp
auto processed = processFrame(std::move(frame));
```

The caller explicitly transfers the vector into the function.

The return can generally use move construction or copy elision as appropriate.

**Important:** Passing by value is not always the best API. If the function only needs to inspect the buffer, use a reference or a suitable non-owning view instead.

### Problem 2 — Unclear Ownership

Suppose several processing components need access to the same image resource.

A developer uses raw pointers everywhere.

Now it becomes unclear:

- Who owns the resource?
- Who destroys it?
- Can one component outlive another?
- Can a pointer become dangling?

### Possible Design

Use:

- `unique_ptr` for exclusive ownership.
- References or pointers for temporary borrowing.
- `shared_ptr` only when shared ownership is genuinely necessary.
- `weak_ptr` for non-owning observation of shared resources.

### Problem 3 — Performance Regression

A developer replaces every copy with `std::move`.

This can introduce bugs if the source object is used afterward.

Example:

```cpp
std::vector<int> data = {1, 2, 3};

auto result = std::move(data);

// Do not assume data still contains its original elements.
```

### Investigation

Use:

- Unit tests.
- Allocation profiling.
- Copy/move instrumentation.
- Sanitizers.
- Performance benchmarks.
- Code review.

### Engineering Takeaway

Move semantics is a tool, not a universal replacement for copying.

Correctness and ownership clarity come first. Performance improvements should be measured.

---

# 🧪 PART P — HANDS-ON CODING LAB

## 32. Level 1 — Beginner

### Problem 1: Lvalue and Rvalue

Write a program that demonstrates:

- Lvalue expressions.
- Prvalue expressions.
- `int&`.
- `int&&`.

### Problem 2: Reference Overloading

Create two functions:

```cpp
void display(int& value);

void display(int&& value);
```

Call both using:

- A named integer.
- An integer literal.
- `std::move()`.

Observe which overload executes.

### Problem 3: Unique Pointer

Create:

```cpp
std::unique_ptr<int>
```

Requirements:

1. Allocate an integer.
2. Display its value.
3. Modify the value.
4. Transfer ownership.
5. Check the original pointer.
6. Observe automatic destruction.

### Problem 4: Shared Pointer

Create three shared pointers referring to the same integer.

Print the ownership count after each declaration.

---

## 33. Level 2 — Intermediate

### Problem 5: Copy and Move Instrumentation

Create a class called `Student`.

Implement:

- Constructor.
- Copy constructor.
- Move constructor.
- Destructor.

Print messages from each operation.

Test:

```cpp
Student first;

Student second = first;

Student third = std::move(first);
```

Observe the output.

### Problem 6: Resource-Managed Buffer

Create a `Buffer` class that manages a dynamically allocated integer array.

Implement:

- Constructor.
- Destructor.
- Copy constructor.
- Move constructor.
- Move assignment.

Requirements:

- Correct memory allocation.
- No double deletion.
- Moved-from object remains valid.
- Self-move assignment is handled safely.

### Problem 7: Shared Ownership

Create a `Device` object using `std::make_shared`.

Create multiple shared pointers.

Observe:

- `use_count()`.
- Ownership after a pointer goes out of scope.
- Object destruction after the last owner disappears.

### Problem 8: Weak Pointer

Create a shared object and a weak pointer.

Test:

- `lock()`.
- `expired()`.
- Behaviour after the final shared owner disappears.

---

## 34. Level 3 — Engineering Challenge 🔥

### Project: Native Resource Manager

Build a small resource management system.

Create:

```cpp
struct Resource {

    int id;

    std::string name;

    std::vector<int> data;

};
```

Requirements:

1. Create resources dynamically.
2. Manage exclusive ownership using `unique_ptr`.
3. Transfer resources using `std::move`.
4. Implement a resource-processing function.
5. Demonstrate copy vs move behaviour.
6. Use `shared_ptr` for a genuinely shared resource.
7. Use `weak_ptr` for non-owning observation.
8. Prevent dangling pointers.
9. Ensure cleanup occurs automatically.
10. Add instrumentation to count resource allocations and destructions.

### Bonus Challenge

Create a resource transfer pipeline:

```text
Resource Creator
      |
      v
Resource Manager
      |
      v
Processing Component
      |
      v
Result Storage
```

Each stage should have a clearly defined ownership contract.

### Difficulty Assessment

| Level | Expected Skill |
|---|---|
| Beginner | Understand value categories and smart pointer syntax |
| Intermediate | Implement move operations |
| Engineering | Design resource ownership and transfer |

---

# 📝 PART Q — AKTU EXAM PREPARATION

## 35. Important Short Questions

1. Define lvalue and rvalue.
2. What is an rvalue reference?
3. What is move semantics?
4. What is `std::move`?
5. What is a move constructor?
6. What is a move assignment operator?
7. Differentiate copy and move operations.
8. What is a moved-from object?
9. What is `unique_ptr`?
10. What is `shared_ptr`?
11. What is `weak_ptr`?
12. What is a reference cycle?
13. Define Rule of Five.
14. What is RAII?

## 36. Important Long Questions

1. Explain lvalues and rvalues with examples.
2. Explain rvalue references and their importance.
3. Explain move semantics with suitable programs.
4. Differentiate copy constructor and move constructor.
5. Explain move assignment operator.
6. Discuss Rule of Three, Rule of Five and Rule of Zero.
7. Explain smart pointers in C++.
8. Differentiate `unique_ptr`, `shared_ptr` and `weak_ptr`.
9. Explain reference cycles and how `weak_ptr` prevents them.
10. Discuss the advantages of move semantics in modern C++.

## 37. Programming Questions

1. Write a program demonstrating lvalue and rvalue references.
2. Demonstrate the use of `std::move`.
3. Implement a move constructor.
4. Implement a move assignment operator.
5. Demonstrate copy and move operations.
6. Write a program using `unique_ptr`.
7. Demonstrate shared ownership using `shared_ptr`.
8. Demonstrate `weak_ptr` and its `lock()` operation.

---

# 🎤 PART R — INTERVIEW QUESTIONS

## 38. Test Your Understanding

**Q1. What is the difference between an lvalue and an rvalue?**

An lvalue identifies an object or function, whereas an rvalue is an expression that does not fall into the lvalue category.

**Q2. What is an xvalue?**

An xvalue is an expression category representing an object whose resources may be reused or moved from.

**Q3. What is an rvalue reference?**

A reference type written using `&&`, generally used to bind to rvalues and support move semantics.

**Q4. Does `std::move` move an object?**

No. It casts an expression to an xvalue. A move operation may then be selected.

**Q5. Why does a named rvalue reference behave as an lvalue expression?**

Because every named variable expression is an lvalue, regardless of whether its declared type is an rvalue reference.

**Q6. What is a move constructor?**

A special member function that initializes an object by taking resources from another object.

**Q7. What is a moved-from object?**

An object that has been the source of a move operation. It remains valid but its value may be unspecified.

**Q8. Why is `noexcept` important for move constructors?**

Some standard library operations can prefer copying over moving when a move constructor may throw, especially during operations such as vector reallocation. A truthful `noexcept` specification can enable more efficient relocation strategies.

**Q9. Can a unique_ptr be copied?**

No. It is move-only because it represents exclusive ownership.

**Q10. When is a shared_ptr destroyed?**

Its managed object is destroyed when the final strong shared owner releases it.

**Q11. Does weak_ptr increase the shared ownership count?**

No.

**Q12. How do you avoid shared pointer cycles?**

Use `weak_ptr` for relationships that should not create strong ownership.

**Q13. What is Rule of Zero?**

A design principle that prefers resource-managing member types so a class does not need custom special member functions.

**Q14. Is shared_ptr thread-safe?**

Separate `shared_ptr` instances sharing the same control block can safely perform their specified ownership operations concurrently, but concurrent unsynchronised access to the same `shared_ptr` variable and concurrent modification of the managed object require appropriate synchronisation.

---

# 📌 39. Chapter Summary

| Concept | Main Purpose |
|---|---|
| Lvalue | Identifies an object or function |
| Rvalue | Expression category other than lvalue |
| Xvalue | An expiring value expression |
| Rvalue Reference | Supports move-related operations |
| `std::move` | Converts an expression into an xvalue |
| Move Constructor | Initializes by transferring resources |
| Move Assignment | Transfers resources into an existing object |
| `unique_ptr` | Exclusive ownership |
| `shared_ptr` | Shared ownership |
| `weak_ptr` | Non-owning observation |
| RAII | Connects resource lifetime to object lifetime |
| Rule of Five | Five important special member functions |
| Rule of Zero | Prefer automatic resource management through member types |

### Essential Syntax Revision

```cpp
int&& reference = 100;
```

Rvalue reference.

```cpp
std::move(object);
```

Converts an expression to an xvalue.

```cpp
ClassName(ClassName&& other);
```

Move constructor.

```cpp
ClassName& operator=(ClassName&& other);
```

Move assignment.

```cpp
auto ptr = std::make_unique<int>(100);
```

Exclusive ownership.

```cpp
auto ptr = std::make_shared<int>(100);
```

Shared ownership.

```cpp
std::weak_ptr<int> observer = ptr;
```

Non-owning observation.

---

# 🧠 40. Final Engineering Mindset

Yaar, is chapter mein humne C++ ka ek bahut important part samjha hai. ❤️

Initially, programming mein hum sirf values ke baare mein sochte hain.

For example:

```cpp
int a = 10;
int b = a;
```

Lekin systems programming mein questions aur deep ho jaate hain:

- Is object ka owner kaun hai?
- Is memory ko release kaun karega?
- Kya copy karna necessary hai?
- Kya resource transfer kar sakte hain?
- Kya object ka lifetime abhi valid hai?
- Kya do components accidentally same resource ko destroy kar sakte hain?

Yahi questions C++ ko powerful bhi banate hain aur challenging bhi.

### Career Connection

Ye concepts particularly important hain:

- Android NDK development.
- Linux native applications.
- C++ system services.
- Embedded systems.
- Game engines.
- High-performance applications.
- Database engines.
- Native libraries.

Especially Android native development mein tumhe object lifetime, ownership, resource cleanup aur performance ka strong understanding chahiye.

### Chapter Completion Checklist

- [ ] Lvalues and rvalues understood.
- [ ] Xvalues and prvalues introduced.
- [ ] Lvalue references revised.
- [ ] Rvalue references implemented.
- [ ] Named rvalue reference rule understood.
- [ ] `std::move` understood.
- [ ] Move constructor implemented.
- [ ] Move assignment implemented.
- [ ] Copy vs move compared.
- [ ] Rule of Three/Five/Zero understood.
- [ ] `unique_ptr` implemented.
- [ ] `shared_ptr` implemented.
- [ ] `weak_ptr` implemented.
- [ ] Reference cycles understood.
- [ ] Native Resource Manager challenge attempted.

---

# ⏭️ NEXT CHAPTER 35 — RAII, RESOURCE MANAGEMENT & MEMORY SAFETY

Next chapter mein hum in sab concepts ko ek unified engineering model mein connect karenge.

Topics:

- Resource Acquisition Is Initialization.
- Object lifetime and resource lifetime.
- Stack and heap resource management.
- RAII wrappers.
- Exception safety.
- Memory leaks.
- Dangling pointers.
- Ownership contracts.
- Smart pointer design decisions.
- Memory safety testing.
- Sanitizers and debugging.
- Practical native resource management.

**Chapter 34 taught you how resources can move between objects. Chapter 35 will teach you how to design their entire lifecycle safely.** 🚀
