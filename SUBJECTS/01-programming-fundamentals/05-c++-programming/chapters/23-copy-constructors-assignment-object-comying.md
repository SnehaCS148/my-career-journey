# 🚀 Chapter 23 — Copy Constructors, Assignment & Object Copying

> **Engineering mindset:** Copying an object should copy its intended value and preserve its ownership rules—not accidentally duplicate responsibility for the same resource. 🧠

---

# 🎯 1. Chapter Mission — Aaj Kya Seekhenge?

Pichhle chapters mein humne seekha:

- Classes and Objects
- Constructors and Destructors
- Static Members
- Inheritance
- Polymorphism
- Abstraction
- Function and Operator Overloading

Ab ek practical question:

Suppose tumne ek `Student` object create kiya:

```cpp
Student student1("Aman", 85);
```

Ab tum uski copy banana chahte ho:

```cpp
Student student2 = student1;
```

Compiler ko kaise pata chalega ki `student1` ka data `student2` mein kaise copy karna hai?

C++ iske liye **Copy Constructor** provide karta hai.

Lekin story yahin khatam nahi hoti! 😄

Agar object ke andar raw pointers, dynamically allocated memory ya file handles hain, toh copying complicated ho sakti hai.

### Learning Outcomes

Is chapter ke baad tum:

1. Copy constructor implement kar paoge.
2. Copy initialization aur copy assignment distinguish kar paoge.
3. Shallow copy aur deep copy samajh paoge.
4. Compiler-generated copy operations ka behaviour understand kar paoge.
5. Resource ownership problems identify kar paoge.
6. Rule of Three, Rule of Five aur Rule of Zero samajh paoge.
7. `std::unique_ptr`, `std::shared_ptr` aur `std::vector` ke saath safe object design kar paoge.
8. Copy-related bugs debug karne ki foundation develop kar paoge.

---

# 🧩 PART A — UNDERSTANDING OBJECT COPYING

## 2. Object Copying Kya Hai?

Object copying ka matlab ek existing object ke state se doosre object ko initialise ya update karna hai.

Example:

```cpp
#include <iostream>
#include <string>

class Student {
public:
    std::string name;
    int marks;
};

int main() {
    Student student1;

    student1.name = "Aman";
    student1.marks = 85;

    Student student2 = student1;

    std::cout << student2.name << '\n';
    std::cout << student2.marks << '\n';

    return 0;
}
```

### Output

```text
Aman
85
```

Notice karo:

`student2` mein `student1` ki values aa gayi.

Dono separate objects hain, lekin unki initial values same hain.

Agar hum change karein:

```cpp
student2.marks = 95;
```

Toh `student1.marks` ab bhi `85` rahega.

Kyun?

Because `std::string` and `int` members are copied according to their value semantics.

### Visual Understanding

```text
student1
+------------------+
| name = "Aman"    |
| marks = 85       |
+------------------+

student2
+------------------+
| name = "Aman"    |
| marks = 85       |
+------------------+
```

Dono objects ka data independently maintain hota hai.

**Important:** Copying an object does not mean that both object variables become the same object.

---

## 3. Copy Constructor Kya Hai?

Copy constructor ek special constructor hai jo existing object se new object initialise karta hai.

### General Syntax

```cpp
ClassName(const ClassName& other);
```

Breakdown:

| Component | Meaning |
|---|---|
| `ClassName` | Constructor name |
| `const ClassName&` | Existing object ka reference |
| `other` | Source object |

Example:

```cpp
#include <iostream>

class Student {
private:
    int marks;

public:
    Student(int m) : marks(m) {}

    Student(const Student& other) {
        marks = other.marks;
        std::cout << "Copy constructor called\n";
    }

    void display() const {
        std::cout << "Marks: " << marks << '\n';
    }
};

int main() {
    Student s1(85);

    Student s2 = s1;

    s2.display();

    return 0;
}
```

### Output

```text
Copy constructor called
Marks: 85
```

### Copy Constructor Kaise Work Karta Hai?

```cpp
Student s2 = s1;
```

Is statement mein:

1. `s1` already exists.
2. `s2` ek new object hai.
3. Compiler suitable constructor select karta hai.
4. Copy constructor `s1` se state read karta hai.
5. `s2` initialise hota hai.

### Why `const ClassName&`?

Teen reasons:

**1. Reference:** Existing object ko unnecessary copy karne se bachata hai.

**2. Const:** Source object ko accidentally modify hone se protect karta hai.

**3. Same Class Type:** Copy constructor same class ke object se initialise karta hai.

Agar copy constructor parameter by value hota:

```cpp
Student(Student other);
```

Toh parameter `other` ko initialise karne ke liye copy constructor ko phir call karna padta. Isse recursive copying problem create hoti.

Isliye standard pattern hai:

```cpp
Student(const Student& other);
```

---

## 4. Copy Constructor Kab Call Hota Hai?

Ye exam aur practical programming dono ke liye important hai. 🎯

### Case 1 — Copy Initialization

```cpp
Student s1(80);

Student s2 = s1;
```

New object `s2` is copy-initialised from `s1`.

### Case 2 — Direct Initialization

```cpp
Student s1(80);

Student s2(s1);
```

Yahan bhi copy constructor use hota hai.

### Case 3 — Direct List Initialization

```cpp
Student s1(80);

Student s2{s1};
```

Yahan bhi copy constructor select ho sakta hai.

### Case 4 — Function Pass by Value

```cpp
void displayStudent(Student s) {
    // Work with copied parameter
}
```

```cpp
Student s1(80);

displayStudent(s1);
```

Function parameter ko initialise karne ke liye copy operation required ho sakta hai.

However, compiler copy elision ya other permitted optimisations apply kar sakta hai in applicable situations.

### Case 5 — Returning Objects

```cpp
Student createStudent() {
    Student s(90);
    return s;
}
```

Modern C++ mein return-by-value often efficient hota hai because copy elision can eliminate unnecessary copies.

**Important:** Har object return hone par copy constructor necessarily call nahi hota.

---

# ⚖️ PART B — COPY CONSTRUCTOR VS COPY ASSIGNMENT

## 5. Copy Constructor Aur Copy Assignment Mein Difference

Ab ek common confusion clear karte hain.

In dono statements ko dekho:

```cpp
Student s2 = s1;
```

```cpp
s2 = s1;
```

Dikhne mein almost same lag rahe hain.

Lekin internally different operations hain.

### A. Copy Constructor

```cpp
Student s2 = s1;
```

Yahan `s2` create ho raha hai.

Copy constructor existing object se new object initialise karta hai.

### B. Copy Assignment Operator

```cpp
Student s2(50);

s2 = s1;
```

Yahan `s2` already exists.

Copy assignment operator existing object ki state update karta hai.

### Comparison Table

| Feature | Copy Constructor | Copy Assignment |
|---|---|---|
| Purpose | New object initialise | Existing object update |
| Syntax | `Student b = a;` | `b = a;` |
| Object existence | New object | Already existing |
| Function | `Student(const Student&)` | `operator=(const Student&)` |
| Lifecycle | Construction | Assignment |

### Practical Example

```cpp
#include <iostream>

class Number {
private:
    int value;

public:
    Number(int v = 0) : value(v) {
        std::cout << "Constructor\n";
    }

    Number(const Number& other)
        : value(other.value) {
        std::cout << "Copy constructor\n";
    }

    Number& operator=(const Number& other) {
        std::cout << "Copy assignment\n";

        if (this != &other) {
            value = other.value;
        }

        return *this;
    }

    void display() const {
        std::cout << value << '\n';
    }
};

int main() {
    Number a(10);

    Number b = a;

    Number c(20);

    c = a;

    b.display();
    c.display();

    return 0;
}
```

### Expected Output

```text
Constructor
Copy constructor
Constructor
Copy assignment
10
10
```

### Understanding `this != &other`

```cpp
if (this != &other)
```

Ye self-assignment check hai.

Imagine:

```cpp
a = a;
```

Source aur destination same object hain.

Simple integer assignment mein generally issue nahi hota, lekin resource-owning classes mein careless assignment dangerous ho sakta hai.

Self-assignment-safe implementation object ko accidentally destroy karne se bachati hai.

---

# ⚠️ PART C — SHALLOW COPY VS DEEP COPY

## 6. Shallow Copy Kya Hai?

Ab chapter ka sabse important practical concept! 🔥

Suppose ek class dynamically allocated memory use karti hai.

```cpp
int* data;
```

Pointer kisi dynamically allocated integer ko point karta hai.

Example:

```cpp
int* data = new int(100);
```

Memory ko conceptual form mein dekho:

```text
Object
+----------------+
| data ----------|------+
+----------------+      |
                        v
                  +-----------+
                  |    100    |
                  +-----------+
                  Dynamic Memory
```

Ab object ki copy banate hain.

Agar pointer ka address copy ho gaya, toh dono objects same memory location ko point karenge.

Is behaviour ko **Shallow Copy** kehte hain.

### Shallow Copy Example

```cpp
#include <iostream>

class Box {
public:
    int* value;

    Box(int v) {
        value = new int(v);
    }
};

int main() {
    Box b1(100);

    Box b2 = b1;

    std::cout << *b1.value << '\n';
    std::cout << *b2.value << '\n';

    return 0;
}
```

Compiler-generated copy constructor pointer ka address copy karta hai.

Conceptually:

```text
b1
+-------------+
| value ------|------+
+-------------+      |
                     |
                     v
                +---------+
                |   100   |
                +---------+
                     ^
                     |
b2                   |
+-------------+      |
| value ------|------+
+-------------+
```

Dono objects same dynamically allocated memory ko point kar rahe hain.

### Problem Kya Hai?

Agar ek object memory delete kar de:

```cpp
delete b1.value;
```

Toh `b2.value` dangling pointer ban jayega.

Agar `b2` bhi usi memory ko delete kare, toh double deletion ho sakti hai.

Ye undefined behaviour hai.

**Real engineering lesson:** Pointer copy karna aur resource ownership copy karna same cheez nahi hai.

---

## 7. Deep Copy Kya Hai?

Deep copy mein destination object ke liye separate resource create kiya jata hai.

Instead of copying the pointer address, hum pointed-to value copy karte hain.

### Deep Copy Diagram

```text
b1
+-------------+
| value ------|------+
+-------------+      |
                     v
                +---------+
                |   100   |
                +---------+


b2
+-------------+
| value ------|------+
+-------------+      |
                     v
                +---------+
                |   100   |
                +---------+
```

Ab dono objects ki memory independent hai.

Agar `b1` ka value change ho:

```cpp
*b1.value = 200;
```

Toh `b2` ka value `100` hi rahega.

### Deep Copy Implementation

```cpp
#include <iostream>

class Box {
private:
    int* value;

public:
    Box(int v) {
        value = new int(v);
    }

    // Copy constructor
    Box(const Box& other) {
        value = new int(*other.value);
    }

    // Destructor
    ~Box() {
        delete value;
    }

    void setValue(int v) {
        *value = v;
    }

    void display() const {
        std::cout << *value << '\n';
    }
};

int main() {
    Box b1(100);

    Box b2 = b1;

    b1.setValue(200);

    b1.display();
    b2.display();

    return 0;
}
```

### Output

```text
200
100
```

### Step-by-Step Execution

1. `b1` create hota hai.
2. Constructor memory allocate karta hai.
3. `b2 = b1` copy constructor call karta hai.
4. Copy constructor new memory allocate karta hai.
5. Original value destination memory mein copy hoti hai.
6. `b1` aur `b2` independent resources own karte hain.
7. Scope end hone par dono destructors apni memory release karte hain.

Yahi deep copy ka core idea hai.

---

# 🏗️ PART D — RESOURCE MANAGEMENT RULES

## 8. Rule of Three

Ab imagine karo tumhari class manually manage karti hai:

- Dynamic memory
- Raw resource handles
- Custom resource ownership

Agar tumhe inmein se kisi ek special member function ko custom implement karna pad raha hai, toh often remaining two ki requirement bhi evaluate karni chahiye.

Is design guideline ko **Rule of Three** kehte hain.

### Rule of Three Includes

1. Destructor
2. Copy Constructor
3. Copy Assignment Operator

### Why These Three?

**Destructor:** Resource release karta hai.

**Copy Constructor:** New object ke liye correct copy/ownership establish karta hai.

**Copy Assignment:** Existing object ke resource ownership ko safely replace karta hai.

### Example — Resource Owning Buffer

```cpp
#include <algorithm>
#include <cstddef>
#include <iostream>

class Buffer {
private:
    std::size_t size;
    int* data;

public:
    Buffer(std::size_t n)
        : size(n), data(n ? new int[n]{} : nullptr) {
    }

    // Deep copy constructor
    Buffer(const Buffer& other)
        : size(other.size),
          data(size ? new int[size] : nullptr) {

        std::copy(other.data, other.data + size, data);
    }

    // Copy assignment
    Buffer& operator=(const Buffer& other) {
        if (this == &other) {
            return *this;
        }

        int* newData =
            other.size ? new int[other.size] : nullptr;

        std::copy(
            other.data,
            other.data + other.size,
            newData
        );

        delete[] data;

        data = newData;
        size = other.size;

        return *this;
    }

    // Destructor
    ~Buffer() {
        delete[] data;
    }

    void set(std::size_t index, int value) {
        if (index < size) {
            data[index] = value;
        }
    }

    void display() const {
        for (std::size_t i = 0; i < size; ++i) {
            std::cout << data[i] << " ";
        }

        std::cout << '\n';
    }
};

int main() {
    Buffer b1(3);

    b1.set(0, 10);
    b1.set(1, 20);
    b1.set(2, 30);

    Buffer b2 = b1;

    b2.set(0, 99);

    b1.display();
    b2.display();

    return 0;
}
```

### Output

```text
10 20 30
99 20 30
```

### Engineering Analysis

Notice the order in copy assignment:

1. Allocate replacement memory.
2. Copy source data into replacement memory.
3. Release destination's old memory.
4. Update destination pointer and size.

Is order ka benefit hai: agar allocation fail ho jaye, destination ka old state destroy nahi hota.

This is an example of providing the **strong exception guarantee** for allocation failure in this operation.

### Important Technical Note

Standard algorithms such as `std::copy` work with valid iterator ranges.

For production code, prefer a simpler ownership model wherever possible rather than manually maintaining raw pointers.

The example demonstrates Rule of Three mechanics; it is not a recommendation to build every dynamic container manually.

---

## 9. Rule of Five — Modern C++ Resource Management

C++11 ne move semantics introduce ki.

Ab resource-owning class ke special member functions ki important list mein five operations consider kiye jaate hain.

### Rule of Five

1. Destructor
2. Copy Constructor
3. Copy Assignment Operator
4. Move Constructor
5. Move Assignment Operator

### Move Constructor Kya Hai?

Copy operation generally existing resource ki independent copy create karta hai.

Move operation resource ownership ko transfer kar sakta hai.

Example:

```cpp
Buffer b1(1000);

Buffer b2 = std::move(b1);
```

`std::move` itself resource move nahi karta.

It converts an expression into an xvalue, allowing an appropriate move operation to be selected.

### Copy vs Move

| Copy | Move |
|---|---|
| Usually duplicates state/resources | Can transfer ownership |
| Source remains unchanged | Source remains valid but may be modified |
| May require allocation | May avoid allocation |
| Copy constructor | Move constructor |

### Move Constructor Syntax

```cpp
Buffer(Buffer&& other);
```

Double ampersand `&&` yahan rvalue reference represent karta hai.

A typical resource-owning move constructor transfers the pointer and resets the source to a safe state.

Example:

```cpp
Buffer(Buffer&& other) noexcept
    : size(other.size), data(other.data) {

    other.size = 0;
    other.data = nullptr;
}
```

This is a move-constructor pattern for the earlier `Buffer` class.

**Important:** Agar class custom destructor ya copy operations declare karti hai, toh compiler-generated move operations ki availability rules change ho sakti hain. Rule of Five ka purpose isi resource-management responsibility ko consciously handle karna hai.

---

## 10. Rule of Zero — Modern C++ Ka Preferred Design

Ab ek question:

Kya humein har class ke liye destructor, copy constructor aur assignment operator likhna chahiye?

Bilkul nahi! 😄

Modern C++ ka preferred design principle hai **Rule of Zero**.

Iska matlab:

> Prefer member types that manage their own resources, so your class does not need custom special member functions.

Example:

```cpp
#include <iostream>
#include <string>
#include <vector>

class Student {
private:
    std::string name;
    std::vector<int> marks;

public:
    Student(std::string n, std::vector<int> m)
        : name(std::move(n)), marks(std::move(m)) {}

    void display() const {
        std::cout << name << '\n';

        for (int mark : marks) {
            std::cout << mark << " ";
        }

        std::cout << '\n';
    }
};

int main() {
    Student s1("Aman", {80, 85, 90});

    Student s2 = s1;

    s2.display();

    return 0;
}
```

Humne manually:

- Destructor nahi likha.
- Copy constructor nahi likha.
- Copy assignment nahi likha.
- Move constructor nahi likha.
- Move assignment nahi likha.

Compiler-generated operations member types ke operations use kar sakte hain.

`std::string` aur `std::vector` apne resources manage karte hain.

### Rule of Zero Ka Benefit

- Less code
- Fewer ownership bugs
- Easier maintenance
- Better exception safety
- More idiomatic modern C++

**Professional recommendation:** Prefer Rule of Zero. Use Rule of Three/Five when you genuinely need to manage a resource manually or define special copying/moving semantics.

---

# 🧠 PART E — PRACTICAL RESOURCE OWNERSHIP

## 11. Smart Pointers And Copying

Raw pointers ke saath copying complicated ho sakti hai.

Modern C++ smart pointers ownership rules ko type system mein express karne mein help karte hain.

### A. `std::unique_ptr`

Unique ownership represent karta hai.

```cpp
#include <iostream>
#include <memory>

int main() {
    auto p1 = std::make_unique<int>(100);

    // auto p2 = p1;  // Compilation error

    auto p2 = std::move(p1);

    std::cout << *p2 << '\n';

    if (!p1) {
        std::cout << "p1 is empty\n";
    }

    return 0;
}
```

Output:

```text
100
p1 is empty
```

`unique_ptr` copyable nahi hota.

Ownership transfer ke liye move operation use hota hai.

### B. `std::shared_ptr`

Shared ownership represent karta hai.

```cpp
#include <iostream>
#include <memory>

int main() {
    auto p1 = std::make_shared<int>(500);

    auto p2 = p1;

    std::cout << *p1 << '\n';
    std::cout << *p2 << '\n';

    std::cout << p1.use_count() << '\n';

    return 0;
}
```

Output:

```text
500
500
2
```

Dono shared pointers same managed object own karte hain.

Last owning `shared_ptr` destroy hone par managed object release hota hai.

### C. `std::weak_ptr`

`weak_ptr` shared ownership ko extend nahi karta.

It allows observation of an object managed by `shared_ptr` without increasing its strong ownership count.

Ye cyclic ownership problems avoid karne mein useful hai.

---

# 🏢 PART F — INDUSTRY REALITY CHECK

## 12. Hypothetical Engineering Scenario: Native Buffer Management

**Context:** Imagine karo tum ek Android native component ya image-processing module develop kar rahe ho.

Module large image buffers maintain karta hai.

Ek buffer object ko doosre worker component ko copy karke diya ja raha hai.

### Production-Style Problem

Suppose original implementation raw pointer use karti hai:

```cpp
class ImageBuffer {
public:
    unsigned char* data;
};
```

Copy operation default compiler-generated behaviour follow karti hai.

Result:

- Both objects may point to the same memory.
- One object may release memory while the other still uses it.
- Double deletion may occur.
- Use-after-free may crash the process.

Ye ek hypothetical failure scenario hai, kisi specific company ka documented incident nahi.

### Step 1 — Root Cause Analysis

Engineer ko ye questions investigate karne chahiye:

1. Memory allocate kahan ho rahi hai?
2. Ownership kis object ke paas hai?
3. Copy operation actual bytes copy karti hai ya address?
4. Destructor kab execute hota hai?
5. Multiple components same resource release toh nahi kar rahe?

### Step 2 — Solution Design

Possible solutions:

| Requirement | Suitable Design |
|---|---|
| Independent buffer copies | Deep copy |
| Single ownership transfer | `std::unique_ptr` |
| Shared ownership genuinely needed | `std::shared_ptr` |
| Managed dynamic sequence | `std::vector` |
| No manual ownership requirement | Rule of Zero |

### Step 3 — Testing

Useful techniques:

- Unit tests for copy construction.
- Tests for copy assignment.
- Self-assignment tests.
- AddressSanitizer.
- Leak detection tools.
- Stress tests with repeated allocation and destruction.

Example compilation with GCC or Clang:

```bash
g++ -std=c++17 -Wall -Wextra -g \
    -fsanitize=address \
    buffer.cpp -o buffer
```

Run:

```bash
./buffer
```

AddressSanitizer can help detect errors such as use-after-free, double-free and out-of-bounds memory accesses.

### Step 4 — Engineering Trade-Off

Deep copying provides independent ownership but may consume additional memory and CPU time.

Shared ownership can reduce duplicate resources but introduces reference-counting overhead and ownership complexity.

Move semantics can transfer ownership efficiently, but the moved-from object must remain valid according to its type's contract.

**Industry takeaway:** Correct ownership design is often more important than writing fewer lines of code. 🔥

---

# 🧪 PART G — HANDS-ON CODING LAB

## 13. Level 1 — Foundation Problems

### Problem 1: Student Copy

Create a `Student` class containing:

- Name
- Roll number
- Marks

Implement:

- Parameterised constructor
- Copy constructor
- Display function

Create two objects and verify their independent values.

### Problem 2: Copy Constructor Counter

Create a class that counts how many times its copy constructor is called.

Test:

```cpp
Number a(10);
Number b = a;
Number c(a);
```

Observe how many copy operations are performed.

Remember that copy elision and compiler optimisation can affect some experiments. Choose a simple case where the copy is required.

### Problem 3: Copy vs Assignment

Create two objects and demonstrate:

```cpp
Object b = a;
```

and:

```cpp
b = a;
```

Explain which special member function is selected.

---

## 14. Level 2 — Application Problems

### Problem 4: Dynamic Integer Array

Create a class `DynamicArray`.

Requirements:

- Allocate memory dynamically.
- Implement destructor.
- Implement deep copy constructor.
- Implement copy assignment.
- Add a display function.
- Test independent copies.

### Problem 5: Library Book Record

Create a `Book` class containing:

- Title
- Author
- Page count
- Dynamic metadata array

Implement safe copying.

Test what happens when one copied object changes its metadata.

### Problem 6: Resource Ownership

Create a class that owns a dynamically allocated integer.

Implement:

- Destructor
- Copy constructor
- Copy assignment
- Move constructor
- Move assignment

Verify that ownership is handled correctly.

---

## 15. Level 3 — Engineering Challenge 🔥

### Challenge: Image Buffer Simulator

Create an `ImageBuffer` class.

Requirements:

1. Store width and height.
2. Allocate pixel storage dynamically.
3. Implement deep copy.
4. Implement copy assignment.
5. Implement move constructor.
6. Implement move assignment.
7. Implement bounds-checked pixel access.
8. Implement destructor.
9. Test self-assignment.
10. Test copying and moving.

### Testing Checklist

| Test | Expected Result |
|---|---|
| Create buffer | Memory allocated |
| Copy buffer | Independent storage |
| Modify copied buffer | Original unchanged |
| Copy assignment | Destination updated safely |
| Self-assignment | Object remains valid |
| Move construction | Ownership transferred |
| Destroy objects | No double deletion |
| Invalid index | Error handled safely |

**Bonus:** Implement the same project using `std::vector<unsigned char>`. Compare the manual resource-management approach with Rule of Zero.

---

# 📝 PART H — AKTU EXAM PREPARATION

## 16. Important Definitions

### Copy Constructor

A copy constructor is a special member function used to initialise an object using another object of the same class.

General syntax:

```cpp
ClassName(const ClassName& other);
```

### Copy Assignment Operator

A copy assignment operator assigns the state of an existing object to another existing object of the same class.

General syntax:

```cpp
ClassName& operator=(const ClassName& other);
```

### Shallow Copy

Shallow copy copies member values directly. For pointer members, this generally means copying pointer addresses rather than the dynamically allocated data they point to.

### Deep Copy

Deep copy creates independent copies of the resources or data that need independent ownership.

### Rule of Three

If a class requires a custom destructor, copy constructor or copy assignment operator for resource management, it should usually consider all three.

---

## 17. Important AKTU-Style Questions

### Short Answer Questions

1. Define copy constructor.
2. What is the syntax of a copy constructor?
3. Differentiate between copy constructor and assignment operator.
4. What is shallow copy?
5. What is deep copy?
6. Explain self-assignment.
7. What is the Rule of Three?
8. What is the Rule of Five?
9. Explain the Rule of Zero.
10. What is the purpose of `std::move`?

### Long Answer Questions

1. Explain copy constructor with a suitable C++ program.
2. Differentiate between shallow copy and deep copy.
3. Explain copy constructor and copy assignment operator.
4. Write a C++ program demonstrating deep copy of dynamically allocated memory.
5. Explain Rule of Three and Rule of Five.
6. Explain move constructor with an example.
7. Explain smart pointers and their role in resource management.

### Programming Questions

1. Create a class with a copy constructor.
2. Implement deep copying for a dynamically allocated array.
3. Implement copy assignment for a resource-owning class.
4. Demonstrate move construction using `std::move`.
5. Implement a class using Rule of Zero.

---

# 🎯 PART I — INTERVIEW & GATE CONCEPTS

## 18. Interview Questions

**Q1. Why does a copy constructor take a reference?**

To avoid creating another copy of the source object while initialising the destination.

**Q2. Why is the copy constructor parameter usually const?**

To prevent accidental modification of the source object.

**Q3. Can a copy constructor be private?**

Yes. Access control can restrict who is allowed to copy objects.

**Q4. What is the difference between shallow copy and deep copy?**

Shallow copying a pointer copies its address. Deep copying creates independent resource storage when required.

**Q5. What happens if a class does not define a copy constructor?**

The compiler may implicitly declare one, subject to the language rules. Its generated behaviour performs memberwise copying.

**Q6. Does compiler-generated copying always perform deep copy?**

No. Pointer members are copied as pointer values, not by automatically duplicating the pointed-to resources.

**Q7. What is a dangling pointer?**

A pointer that refers to an object or storage whose lifetime has ended or that is otherwise no longer valid to access.

**Q8. What is the Rule of Zero?**

Design classes using resource-managing member types so custom special member functions are generally unnecessary.

**Q9. Does `std::move` itself move an object?**

No. It produces an xvalue expression that can enable move overloads to be selected.

**Q10. Is `std::unique_ptr` copyable?**

No. It supports unique ownership and can transfer ownership through move operations.

---

# 📌 19. Chapter Summary — Concepts You Must Remember

| Concept | Key Takeaway |
|---|---|
| Object Copying | Initialise or update object state from another |
| Copy Constructor | Creates a new object from an existing object |
| Copy Assignment | Updates an existing object |
| Shallow Copy | Pointer addresses may be shared |
| Deep Copy | Resources are independently duplicated |
| Rule of Three | Destructor, copy constructor, copy assignment |
| Rule of Five | Adds move constructor and move assignment |
| Rule of Zero | Prefer resource-managing member types |
| `unique_ptr` | Exclusive ownership |
| `shared_ptr` | Shared ownership |
| `weak_ptr` | Non-owning observation |
| `std::move` | Enables move overload selection |

---

# 🧠 20. Final Engineering Mindset

Yaar, ab ek important shift notice karo. ❤️

Earlier tum objects create karna aur classes design karna seekh rahe the.

Ab tum ye questions poochna seekh rahe ho:

- Object copy hone par uske resources ka kya hoga?
- Kya source aur destination independent hone chahiye?
- Resource ka owner kaun hai?
- Assignment ke waqt old resource safely release ho raha hai?
- Kya move operation unnecessary copying avoid kar sakta hai?
- Kya standard library types use karke manual memory management eliminate ki ja sakti hai?

Ye wahi questions hain jo systems programming, native Android development, embedded software aur performance-sensitive applications mein important hote hain. 🚀

### Chapter Completion Checklist

- [ ] Copy constructor implement kiya.
- [ ] Copy assignment implement kiya.
- [ ] Copy construction vs assignment distinguish kiya.
- [ ] Shallow copy ka memory behaviour samjha.
- [ ] Deep copy implement ki.
- [ ] Rule of Three revise kiya.
- [ ] Rule of Five samjha.
- [ ] Rule of Zero samjha.
- [ ] Smart pointers ke ownership models samjhe.
- [ ] At least three practical problems solve kiye.

### 🏆 Final Challenge

Without looking at this chapter, implement a resource-owning `DynamicArray` class.

It should support:

```cpp
DynamicArray a(5);

DynamicArray b = a;

DynamicArray c(10);

c = a;
```

Then demonstrate:

- Independent copies
- Safe assignment
- Self-assignment
- Correct destruction
- Move construction

Agar tum ye independently implement aur test kar paate ho, toh tumhari C++ memory-management understanding ek significant level improve ho chuki hai. 💪🔥

---

## ⏭️ Next Chapter 24 — Templates, Function Templates & Class Templates

Next chapter mein hum generic programming explore karenge.

Imagine karo tumhe same sorting logic `int`, `double`, `float` aur custom objects ke liye implement karna hai.

Kya har data type ke liye separate function likhoge?

Ya ek reusable implementation bana sakte ho?

C++ Templates isi problem ko solve karte hain. 🚀
