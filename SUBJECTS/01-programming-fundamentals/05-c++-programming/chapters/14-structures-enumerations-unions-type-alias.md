# 🧩 Chapter 14 — Structures, Enumerations, Unions & Type Aliases

> Designing User-Defined Data Types to Represent Real-World Information in C++ 💻

---

# 🎯 1. Welcome to User-Defined Data Types!

Hey programmer! 👋

Pichhle chapters mein humne built-in data types explore kiye:

```cpp
int age = 20;

float percentage = 85.5f;

char grade = 'A';

bool isPassed = true;
```

Har variable ek particular type ka data represent karta hai.

Lekin real-world applications mein information itni simple nahi hoti.

Imagine ek student:

```text
Student
│
├── Name: Aman
├── Roll Number: 101
├── Age: 20
├── Percentage: 85.5
├── Grade: A
└── Passed: Yes
```

Ye saari information ek hi logical entity — Student — se related hai.

Agar hum ise separate variables mein represent karenge, toh program large hone par management difficult ho sakta hai.

Humein ek aisa mechanism chahiye jo different data types ko logically group kar sake.

C++ humein ye capability deta hai.

### What Are User-Defined Data Types?

User-defined data types are types created by programmers to represent data according to application requirements.

C++ mein important user-defined type mechanisms include:

- Structures (`struct`)
- Classes (`class`)
- Enumerations (`enum`, `enum class`)
- Unions (`union`)
- Type aliases (`using`, `typedef`)

Aaj hum structures, enumerations, unions aur type aliases cover karenge. Classes ko upcoming OOP chapters mein deeply study karenge.

## 🧠 Learning Outcomes

Chapter complete karne ke baad tum:

- Structures define aur initialise kar paoge.
- Structure members access kar paoge.
- Structures ko functions mein pass kar paoge.
- Structure pointers use kar paoge.
- Nested structures create kar paoge.
- Arrays of structures implement kar paoge.
- Enumerations aur scoped enumerations samajh paoge.
- Unions ka memory behaviour understand kar paoge.
- `typedef` aur `using` se type aliases bana paoge.
- Real-world data models design kar paoge.

Let's begin! 🔥

---

# 2. Introduction to Structures (`struct`)

### Definition

A structure is a user-defined type that groups multiple data members, potentially of different types, under a single name.

Simple language:

**Structure ek aisa container hai jisme hum different data types ke related variables ko ek logical unit mein organise kar sakte hain.**

### Syntax

```cpp
struct StructureName {

    data_type member1;

    data_type member2;

    data_type member3;

};
```

Notice:

- `struct` is the keyword.
- `StructureName` is the name of the structure.
- Members define the information stored in the structure.
- The closing brace is followed by a semicolon.

### Example — Student Structure

```cpp
struct Student {

    int rollNumber;

    int age;

    float percentage;

    char grade;

};
```

We have created a new type named `Student`.

It contains four members:

| Member | Data Type | Purpose |
|---|---|---|
| `rollNumber` | `int` | Student identification |
| `age` | `int` | Student age |
| `percentage` | `float` | Academic percentage |
| `grade` | `char` | Academic grade |

But notice one important thing.

**Defining a structure does not automatically create a student object.**

We have only defined a type.

To create an actual object, we declare a variable of that type.

---

# 3. Creating Structure Variables

Consider our structure:

```cpp
struct Student {

    int rollNumber;

    int age;

    float percentage;

    char grade;

};
```

Now create an object:

```cpp
Student s1;
```

Here:

- `Student` is the type.
- `s1` is an object of that type.

We can create multiple objects:

```cpp
Student s1;

Student s2;

Student s3;
```

Each object has its own members.

### Visual Representation

```text
              Student Structure
          ┌───────────────────────┐
          │ rollNumber: int       │
          │ age: int              │
          │ percentage: float    │
          │ grade: char           │
          └───────────────────────┘
                    │
          ┌─────────┼─────────┐
          │         │         │
          ▼         ▼         ▼
        s1        s2        s3
```

Each object contains its own member values.

### Complete Program

```cpp
#include <iostream>

struct Student {

    int rollNumber;

    int age;

    float percentage;

    char grade;

};

int main() {

    Student s1;

    s1.rollNumber = 101;

    s1.age = 20;

    s1.percentage = 85.5f;

    s1.grade = 'A';

    std::cout << "Roll Number: "
              << s1.rollNumber << '\n';

    std::cout << "Age: "
              << s1.age << '\n';

    std::cout << "Percentage: "
              << s1.percentage << '\n';

    std::cout << "Grade: "
              << s1.grade << '\n';

    return 0;
}
```

Output:

```text
Roll Number: 101
Age: 20
Percentage: 85.5
Grade: A
```

Congratulations! 🎉

You have created your first custom data type.

---

# 4. Accessing Structure Members — Dot Operator (`.`)

Structure members are accessed using the dot operator.

### Syntax

```cpp
objectName.memberName
```

Example:

```cpp
Student s1;

s1.rollNumber = 101;

s1.age = 20;
```

Here:

- `s1` identifies the object.
- `.` accesses a member.
- `rollNumber` and `age` are member names.

### Example

```cpp
#include <iostream>

struct Employee {

    int employeeId;

    float salary;

    char departmentCode;

};

int main() {

    Employee e1{1001, 45000.0f, 'T'};

    std::cout << e1.employeeId << '\n';

    std::cout << e1.salary << '\n';

    std::cout << e1.departmentCode << '\n';

    return 0;
}
```

Output:

```text
1001
45000
T
```

### Important Observation

We initialised the object directly:

```cpp
Employee e1{1001, 45000.0f, 'T'};
```

This is aggregate initialisation.

The values correspond to the members in declaration order.

For example:

```cpp
Student s1{101, 20, 85.5f, 'A'};
```

The values are assigned in this order:

```text
rollNumber = 101
age        = 20
percentage = 85.5
grade      = 'A'
```

You can also use:

```cpp
Student s2{};
```

This value-initialises the members.

For these fundamental member types, the values become zero-initialised.

---

# 5. Structure Initialisation

There are several ways to initialise structure objects.

## 5.1 Member-by-Member Initialisation

```cpp
Student s1;

s1.rollNumber = 101;

s1.age = 20;

s1.percentage = 85.5f;

s1.grade = 'A';
```

This approach assigns values after object creation.

## 5.2 Aggregate Initialisation

```cpp
Student s1{101, 20, 85.5f, 'A'};
```

Values are supplied in declaration order.

## 5.3 Default Member Initialisers

We can provide default values in the structure definition.

```cpp
struct Student {

    int rollNumber{0};

    int age{18};

    float percentage{0.0f};

    char grade{'N'};

};
```

Now:

```cpp
Student s1;
```

will use the specified default member initialisers.

### Why Does This Matter?

In a real application, data may be incomplete when an object is first created.

Good defaults help establish a predictable initial state.

---

# 6. Array of Structures

Now let's solve a practical problem.

Imagine a college wants to maintain information about 100 students.

Creating separate variables manually would be inconvenient.

Instead, we can create an array of structures.

### Syntax

```cpp
StructureName arrayName[size];
```

Example:

```cpp
Student students[100];
```

This creates an array containing 100 `Student` objects.

### Visual Representation

```text
students[0]       students[1]       students[2]
┌─────────────┐   ┌─────────────┐   ┌─────────────┐
│ Roll: 101   │   │ Roll: 102   │   │ Roll: 103   │
│ Age: 20     │   │ Age: 19     │   │ Age: 21     │
│ Marks: 85   │   │ Marks: 90   │   │ Marks: 78   │
└─────────────┘   └─────────────┘   └─────────────┘
```

### Complete Program

```cpp
#include <iostream>

struct Student {

    int rollNumber;

    float marks;

};

int main() {

    Student students[3];

    for (int i = 0; i < 3; i++) {

        std::cout << "Enter roll number: ";

        std::cin >> students[i].rollNumber;

        std::cout << "Enter marks: ";

        std::cin >> students[i].marks;

    }

    std::cout << "\nStudent Records\n";

    for (int i = 0; i < 3; i++) {

        std::cout << "Roll Number: "
                  << students[i].rollNumber << '\n';

        std::cout << "Marks: "
                  << students[i].marks << "\n\n";

    }

    return 0;
}
```

### What Did We Learn?

The array stores multiple structure objects.

We access a particular member using:

```cpp
students[i].rollNumber
```

Let's break it down:

- `students` is the array.
- `[i]` selects one Student object.
- `.` accesses its member.
- `rollNumber` identifies the member.

### Practical Applications

Arrays of structures can represent:

- Student records.
- Employee records.
- Product inventories.
- Hospital patient records.
- Library book records.
- Device configuration entries.

This is a major step towards data modelling. 🚀

---

# 7. Nested Structures

Now imagine a Student record contains address information.

An address itself has multiple fields:

- House number.
- City.
- PIN code.

We can define a separate structure for the address and use it inside Student.

This is called a nested structure or composition of structures.

### Example

```cpp
#include <iostream>
#include <string>

struct Address {

    std::string city;

    int pinCode;

};

struct Student {

    int rollNumber;

    std::string name;

    Address address;

};
```

Here, `Student` contains an `Address` object.

### Complete Program

```cpp
#include <iostream>
#include <string>

struct Address {

    std::string city;

    int pinCode;

};

struct Student {

    int rollNumber;

    std::string name;

    Address address;

};

int main() {

    Student s1{

        101,

        "Aman",

        {"Kanpur", 208001}

    };

    std::cout << "Name: "
              << s1.name << '\n';

    std::cout << "Roll Number: "
              << s1.rollNumber << '\n';

    std::cout << "City: "
              << s1.address.city << '\n';

    std::cout << "PIN Code: "
              << s1.address.pinCode << '\n';

    return 0;
}
```

Output:

```text
Name: Aman
Roll Number: 101
City: Kanpur
PIN Code: 208001
```

### Understanding Member Access

```cpp
s1.address.city
```

Read it step by step:

1. Access the `s1` object.
2. Access its `address` member.
3. Access the `city` member inside that address.

### Why Is This Useful?

Real-world data naturally contains smaller components.

For example:

```text
Employee
│
├── Personal Information
│
├── Address
│
└── Department Information
```

Nested structures help represent such relationships.

---

# 8. Structures and Functions

Structures can be passed to functions.

This allows us to separate data representation from processing logic.

Let's explore three common approaches.

## 8.1 Pass by Value

```cpp
void display(Student s) {

    std::cout << s.rollNumber;

}
```

Here, the function receives a copy of the structure object.

Modifying `s` does not modify the original object.

## 8.2 Pass by Reference

```cpp
void update(Student& s) {

    s.marks = 95;

}
```

The function receives a reference to the original object.

Changes affect the original.

## 8.3 Pass by Const Reference

```cpp
void display(const Student& s) {

    std::cout << s.rollNumber;

}
```

This avoids an ordinary object copy and prevents modification through the parameter.

### Complete Example

```cpp
#include <iostream>
#include <string>

struct Student {

    int rollNumber;

    std::string name;

    float marks;

};

void displayStudent(const Student& s) {

    std::cout << "Roll Number: "
              << s.rollNumber << '\n';

    std::cout << "Name: "
              << s.name << '\n';

    std::cout << "Marks: "
              << s.marks << '\n';

}

void updateMarks(Student& s, float newMarks) {

    s.marks = newMarks;

}

int main() {

    Student s1{101, "Aman", 80.0f};

    std::cout << "Before Update:\n";

    displayStudent(s1);

    updateMarks(s1, 95.0f);

    std::cout << "\nAfter Update:\n";

    displayStudent(s1);

    return 0;
}
```

### Engineering Insight

A clean application separates responsibilities:

- Structures represent data.
- Functions process data.
- References control whether functions modify the original object.
- Const references support read-only access without an ordinary copy.

This is the foundation of organised program design.

---

# 9. Pointers to Structures

Remember Chapter 12?

We studied pointers.

Now let's combine pointers with structures.

### Declaration

```cpp
Student s1;

Student* ptr = &s1;
```

Here, `ptr` points to the structure object `s1`.

### Accessing Members Through a Pointer

There are two ways.

**Method 1 — Dereference and Dot**

```cpp
(*ptr).rollNumber = 101;
```

**Method 2 — Arrow Operator**

```cpp
ptr->rollNumber = 101;
```

Both access the same member.

### What Is the Arrow Operator?

The arrow operator `->` is used to access a member through a pointer to an object.

Conceptually:

```cpp
ptr->rollNumber
```

is equivalent to:

```cpp
(*ptr).rollNumber
```

Parentheses matter because the member-access operator has higher precedence than unary dereferencing.

### Complete Program

```cpp
#include <iostream>

struct Student {

    int rollNumber;

    float marks;

};

int main() {

    Student s1{101, 85.5f};

    Student* ptr = &s1;

    std::cout << "Roll Number: "
              << ptr->rollNumber << '\n';

    std::cout << "Marks: "
              << ptr->marks << '\n';

    ptr->marks = 95.0f;

    std::cout << "Updated Marks: "
              << s1.marks << '\n';

    return 0;
}
```

Output:

```text
Roll Number: 101
Marks: 85.5
Updated Marks: 95
```

### Important Difference

| Operator | Usage |
|---|---|
| `.` | Access member through an object |
| `->` | Access member through a pointer |

Example:

```cpp
s1.marks
```

But:

```cpp
ptr->marks
```

### Null Pointer Safety

Never access a structure member through a null pointer.

Incorrect:

```cpp
Student* ptr = nullptr;

ptr->marks = 90;
```

Correct approach:

```cpp
if (ptr != nullptr) {

    ptr->marks = 90;

}
```

---

# 10. Structures and Dynamic Memory

Let's connect Chapter 13 with Chapter 14.

What if we want to dynamically allocate a Student object?

We can do this:

```cpp
Student* ptr = new Student{};
```

This creates a dynamically allocated `Student` object.

### Example

```cpp
#include <iostream>
#include <string>

struct Student {

    int rollNumber;

    std::string name;

    float marks;

};

int main() {

    Student* ptr = new Student{

        101,

        "Aman",

        90.5f

    };

    std::cout << ptr->name << '\n';

    std::cout << ptr->marks << '\n';

    delete ptr;

    ptr = nullptr;

    return 0;
}
```

Output:

```text
Aman
90.5
```

### Modern C++ Alternative

Prefer RAII-based ownership:

```cpp
#include <iostream>
#include <memory>
#include <string>

struct Student {

    int rollNumber;

    std::string name;

    float marks;

};

int main() {

    auto student = std::make_unique<Student>(
        Student{101, "Aman", 90.5f}
    );

    std::cout << student->name;

    return 0;
}
```

Here, the `unique_ptr` manages the lifetime of the dynamically allocated Student object.

No manual `delete` is required.

---

# 11. Introduction to Enumerations (`enum`)

Now let's solve another practical problem.

Imagine an application stores the status of an order.

Possible states:

- Pending.
- Processing.
- Shipped.
- Delivered.
- Cancelled.

We could use integers:

```cpp
int status = 2;
```

But what does `2` mean?

Does it represent Shipped or Processing?

The code is not self-explanatory.

C++ provides enumerations to represent a fixed set of named values.

### Definition

An enumeration is a user-defined type consisting of a set of named enumerator values.

### Syntax

```cpp
enum EnumName {

    VALUE1,

    VALUE2,

    VALUE3

};
```

### Example

```cpp
enum OrderStatus {

    Pending,

    Processing,

    Shipped,

    Delivered,

    Cancelled

};
```

Now we can declare:

```cpp
OrderStatus status = Shipped;
```

The code is easier to understand.

### Complete Program

```cpp
#include <iostream>

enum OrderStatus {

    Pending,

    Processing,

    Shipped,

    Delivered,

    Cancelled

};

int main() {

    OrderStatus status = Shipped;

    if (status == Shipped) {

        std::cout << "Order has been shipped";

    }

    return 0;
}
```

Output:

```text
Order has been shipped
```

### Default Enumerator Values

By default, enumerators receive integer values starting from zero.

```text
Pending     = 0
Processing  = 1
Shipped     = 2
Delivered   = 3
Cancelled   = 4
```

You can explicitly assign values too:

```cpp
enum OrderStatus {

    Pending = 1,

    Processing = 2,

    Shipped = 3,

    Delivered = 4,

    Cancelled = 5

};
```

### Where Are Enumerations Useful?

- Order status.
- Payment status.
- Device states.
- Network connection states.
- Menu choices.
- Game states.
- Error categories.

---

# 12. Scoped Enumerations — `enum class`

Traditional enumerations have some limitations.

For example, their enumerator names can enter the surrounding scope.

This can create naming conflicts.

Modern C++ provides scoped enumerations.

### Syntax

```cpp
enum class OrderStatus {

    Pending,

    Processing,

    Shipped,

    Delivered

};
```

Usage:

```cpp
OrderStatus status = OrderStatus::Shipped;
```

Notice:

```cpp
OrderStatus::Shipped
```

The enumerator is accessed through its enum type.

### Complete Program

```cpp
#include <iostream>

enum class OrderStatus {

    Pending,

    Processing,

    Shipped,

    Delivered

};

int main() {

    OrderStatus status = OrderStatus::Processing;

    if (status == OrderStatus::Processing) {

        std::cout << "Order is being processed";

    }

    return 0;
}
```

Output:

```text
Order is being processed
```

### Advantages of `enum class`

- Scoped enumerator names.
- Stronger type safety.
- No implicit conversion to integer.
- Explicit underlying type can be specified.

Example:

```cpp
enum class DeviceState : unsigned char {

    Off,

    Starting,

    Running,

    Stopped

};
```

### Important Difference

| Feature | `enum` | `enum class` |
|---|---|---|
| Scope | Unscoped | Scoped |
| Enumerator access | `Shipped` | `OrderStatus::Shipped` |
| Implicit conversion to integer | Yes, subject to enum rules | No |
| Type safety | Weaker | Stronger |
| Underlying type | Implementation-selected unless specified | Implementation-selected unless specified |

### Professional Recommendation

Prefer `enum class` in modern C++ when you want a strongly typed enumeration.

It reduces accidental conversions and naming conflicts.

---

# 13. Unions (`union`)

Now comes a different concept.

Imagine a system needs to store one of several alternative data representations.

For example, a sensor reading may be:

- An integer value.
- A floating-point value.
- A character code.

A union provides storage that can be shared by its non-static data members.

### Definition

A union is a user-defined type in which its non-static data members share the same storage.

### Syntax

```cpp
union Data {

    int integerValue;

    float floatValue;

    char characterValue;

};
```

### Important Concept

Unlike a structure, whose ordinary non-static data members are separate members of the same object, union members share storage.

A union's size is sufficient to accommodate its largest member, subject to alignment and implementation requirements.

### Visual Representation

```text
             UNION: Data
       ┌─────────────────────┐
       │ Shared Storage      │
       │                     │
       │ int                 │
       │ float               │
       │ char                │
       │                     │
       └─────────────────────┘

      Members share storage.
```

### Example

```cpp
#include <iostream>

union Data {

    int integerValue;

    float floatValue;

    char characterValue;

};

int main() {

    Data data{};

    data.integerValue = 100;

    std::cout << data.integerValue << '\n';

    data.floatValue = 25.5f;

    std::cout << data.floatValue << '\n';

    return 0;
}
```

Output:

```text
100
25.5
```

Notice that we assign one member and then another.

When we assign `floatValue`, the active member changes to `floatValue`.

We should not assume the previous integer value remains available as an independently stored value.

### Active Union Member

For a union, it is important to understand which member is currently active.

Reading a different member without satisfying the language's rules for union type-punning can produce undefined behaviour.

Do not treat a union as a normal structure where every member independently retains its value.

### Union vs Structure

| Feature | Structure | Union |
|---|---|---|
| Member storage | Separate member storage | Shared storage |
| Can hold multiple member values simultaneously | Yes | Generally one active member at a time |
| Size | Includes space for all members plus padding | Sufficient for the largest member plus alignment requirements |
| Common use | Group related information | Alternative representations |

### When Are Unions Used?

- Low-level data representation.
- Embedded systems.
- Protocol parsing.
- Hardware-related interfaces.
- Memory-constrained applications.
- Tagged variant implementations.

### Engineering Warning

Unions are powerful but require careful handling of object lifetime and active-member rules.

For many ordinary application-level alternatives, `std::variant` is a safer modern C++ option.

We will encounter such modern library types in the appropriate advanced section.

---

# 14. Type Aliases — `typedef`

Sometimes a data type has a long or complicated name.

Writing it repeatedly can make code difficult to read.

C++ allows us to define an alias for an existing type.

One traditional mechanism is `typedef`.

### Syntax

```cpp
typedef existing_type new_name;
```

Example:

```cpp
typedef unsigned int uint;
```

Now:

```cpp
uint number = 100;
```

is equivalent to:

```cpp
unsigned int number = 100;
```

### Structure with Typedef

Traditional style:

```cpp
typedef struct Student {

    int rollNumber;

    float marks;

} Student;
```

Now we can declare:

```cpp
Student s1;
```

### Important C++ Note

In C++, a structure's name can already be used as a type name.

Therefore, unlike traditional C, we do not need `typedef` just to avoid writing `struct` before the type name.

This works directly:

```cpp
struct Student {

    int rollNumber;

};

Student s1;
```

---

# 15. Modern Type Aliases — `using`

Modern C++ generally prefers the `using` alias declaration.

### Syntax

```cpp
using NewName = ExistingType;
```

Example:

```cpp
using Marks = float;

Marks percentage = 85.5f;
```

Here, `Marks` is an alias for `float`.

### Another Example

```cpp
using StudentId = unsigned int;

StudentId id = 101;
```

### Type Alias for Pointers

```cpp
using IntPointer = int*;

int number = 10;

IntPointer ptr = &number;
```

### Type Alias for Complex Types

```cpp
#include <vector>

using StudentMarks = std::vector<int>;
```

Now:

```cpp
StudentMarks marks{80, 90, 85};
```

### `typedef` vs `using`

| Feature | `typedef` | `using` |
|---|---|---|
| Purpose | Type alias | Type alias |
| Syntax | `typedef old_type new_name;` | `using new_name = old_type;` |
| Modern style | Traditional | Preferred in modern C++ |
| Alias templates | Not directly supported | Supported |

### Example — Alias Template

```cpp
#include <vector>

template <typename T>
using List = std::vector<T>;
```

Now:

```cpp
List<int> numbers;

List<double> prices;
```

This is a major advantage of `using`.

---

# 16. Structure vs Class — A Small Preview

We will study OOP deeply in upcoming chapters.

But one important distinction is useful here.

C++ provides both:

```cpp
struct
```

and:

```cpp
class
```

They are very similar.

The important default difference is:

| Feature | `struct` | `class` |
|---|---|---|
| Default member access | Public | Private |
| Default base-class inheritance access | Public | Private |
| Can have functions | Yes | Yes |
| Can have constructors | Yes | Yes |
| Can use inheritance | Yes | Yes |

Example:

```cpp
struct Student {

    int rollNumber;

};
```

The member is public by default.

Whereas:

```cpp
class Student {

    int rollNumber;

};
```

The member is private by default.

### Important

A `struct` in C++ is not limited to storing data.

It can also contain member functions, constructors, access specifiers and other class features.

The choice between `struct` and `class` is often based on design convention:

- Use `struct` commonly for simple public data aggregates.
- Use `class` commonly when encapsulation and controlled access are central.

We will explore this properly in Chapter 15 and Chapter 16.

---

# 17. Practical Engineering Project — Student Record Management System

Now let's combine what we've learned.

Imagine you're building a small college record-management application.

The application should:

1. Store multiple students.
2. Store student identity and academic information.
3. Store address information.
4. Represent academic status using an enumeration.
5. Display student records.
6. Update marks through a function.
7. Use a vector to manage a dynamic number of records.

This is a realistic beginner-level data-modelling problem.

### Step 1 — Identify the Entities

We need:

- Student.
- Address.
- Academic status.

### Step 2 — Identify Their Properties

Student:

- Roll number.
- Name.
- Marks.
- Address.
- Status.

Address:

- City.
- PIN code.

Status:

- Enrolled.
- Graduated.
- Suspended.

### Step 3 — Implement

```cpp
#include <iostream>
#include <string>
#include <vector>

struct Address {

    std::string city;

    int pinCode;

};

enum class AcademicStatus {

    Enrolled,

    Graduated,

    Suspended

};

struct Student {

    int rollNumber;

    std::string name;

    float marks;

    Address address;

    AcademicStatus status;

};

void displayStudent(const Student& student) {

    std::cout << "\nStudent Record\n";

    std::cout << "Roll Number: "
              << student.rollNumber << '\n';

    std::cout << "Name: "
              << student.name << '\n';

    std::cout << "Marks: "
              << student.marks << '\n';

    std::cout << "City: "
              << student.address.city << '\n';

    std::cout << "PIN Code: "
              << student.address.pinCode << '\n';

    std::cout << "Status: ";

    switch (student.status) {

        case AcademicStatus::Enrolled:

            std::cout << "Enrolled";

            break;

        case AcademicStatus::Graduated:

            std::cout << "Graduated";

            break;

        case AcademicStatus::Suspended:

            std::cout << "Suspended";

            break;

    }

    std::cout << '\n';

}

void updateMarks(Student& student, float marks) {

    if (marks >= 0 && marks <= 100) {

        student.marks = marks;

    }

}

int main() {

    std::vector<Student> students{

        {
            101,
            "Aman",
            85.5f,
            {"Kanpur", 208001},
            AcademicStatus::Enrolled
        },

        {
            102,
            "Rahul",
            92.0f,
            {"Lucknow", 226001},
            AcademicStatus::Graduated
        }

    };

    for (const Student& student : students) {

        displayStudent(student);

    }

    updateMarks(students[0], 95.0f);

    std::cout << "\nAfter Marks Update:\n";

    displayStudent(students[0]);

    return 0;

}
```

### What Did We Combine?

| Concept | Application |
|---|---|
| Structure | Student and Address |
| Nested structure | Student contains Address |
| Enumeration | AcademicStatus |
| `enum class` | Strongly typed status |
| Vector | Dynamic student collection |
| Const reference | Read-only display function |
| Reference parameter | Update original student |
| Switch | Process different status values |

### Why Is This Important?

Because real applications are not just collections of isolated variables.

They are built around entities, relationships, data models and operations.

You have now started learning how to represent those models in C++. 🚀

---

# 18. Industry Reality Check — Device Configuration System

Let's simulate a hypothetical systems-engineering problem. 🏢

### Scenario

Imagine an embedded device has a configuration containing:

- Device ID.
- Operating mode.
- Temperature threshold.
- Network state.

The engineering team initially stores these values in unrelated global variables.

```cpp
int deviceId;

float temperatureLimit;

int networkState;

int operatingMode;
```

As the application grows, multiple functions access these variables.

Problems begin appearing:

- Variables become difficult to track.
- Related information is scattered.
- Function interfaces become unnecessarily large.
- Invalid combinations of values become easier to create.
- Maintenance becomes harder.

### Root-Cause Analysis

The issue is not simply that the program has many variables.

The deeper issue is poor data organisation.

Related properties belong to a logical entity.

### Solution Design

Create a structured data model.

```cpp
#include <string>

enum class NetworkState {

    Disconnected,

    Connecting,

    Connected

};

enum class OperatingMode {

    Normal,

    PowerSaving,

    Maintenance

};

struct DeviceConfig {

    int deviceId;

    float temperatureLimit;

    NetworkState networkState;

    OperatingMode operatingMode;

};
```

Now related configuration values are grouped.

A function can receive the complete configuration:

```cpp
void applyConfiguration(const DeviceConfig& config) {

    // Read configuration values.

}
```

### Testing Strategy

Engineers should verify:

1. Default configuration values.
2. Valid and invalid configuration inputs.
3. Enumeration state transitions.
4. Structure initialisation.
5. Data consistency.
6. Boundary values for numeric fields.

### Trade-Off

Structures improve organisation, but they do not automatically enforce all business rules.

For example, a `temperatureLimit` field can still contain an invalid value unless the program validates it.

For more complex systems, encapsulation and class invariants become important.

We will explore those concepts in the OOP section.

### Career Connection

These data-modelling concepts are useful in:

- Embedded software.
- Device configuration.
- Linux system utilities.
- Android native components.
- Network protocol implementations.
- Hardware interfaces.
- Application backends.

**Engineering Lesson:** Good data modelling makes software easier to understand, test and maintain. 🛡️

---

# 19. Problem-Solving Framework — How to Design a Structure

Ab ek important habit develop karte hain.

Whenever you receive a problem statement, don't immediately start writing code.

First, identify the data model.

### Example Problem

"Create a program to manage books in a library."

### Step 1 — Identify the Main Entity

What is the central object?

Answer:

`Book`

### Step 2 — Identify Its Properties

- Book ID.
- Title.
- Author.
- Price.
- Availability.

### Step 3 — Choose Data Types

| Property | Data Type |
|---|---|
| Book ID | `int` |
| Title | `std::string` |
| Author | `std::string` |
| Price | `double` |
| Availability | `bool` |

### Step 4 — Create the Structure

```cpp
#include <string>

struct Book {

    int bookId;

    std::string title;

    std::string author;

    double price;

    bool available;

};
```

### Step 5 — Identify Operations

- Add book.
- Display book.
- Search book.
- Update availability.
- Remove book.

These operations can later become functions or class methods.

### Step 6 — Identify Collection Requirements

If the number of books changes at runtime, a `std::vector<Book>` may be appropriate.

### Your Mind-Building Exercise

Try designing these data models:

1. Mobile phone.
2. Employee.
3. Hospital patient.
4. Bank account.
5. Online shopping product.
6. Vehicle.
7. Library book.
8. Computer hardware configuration.

Don't worry about advanced OOP yet.

Just practise identifying entities, properties and suitable data types.

---

# 20. Practical Laboratory — Build Your Skills

Let's divide the practice into levels. 😂💙

## Beginner Level 🟢

### Lab 01 — Student Structure

Create a Student structure with roll number, name and marks.

### Lab 02 — Employee Structure

Create an Employee structure with employee ID, name and salary.

### Lab 03 — Structure Initialisation

Initialise a structure using aggregate initialisation.

### Lab 04 — Member Modification

Modify structure members using the dot operator.

### Lab 05 — Array of Structures

Store and display five student records.

### Lab 06 — Nested Structure

Create a Student structure containing an Address structure.

## Intermediate Level 🟡

### Lab 07 — Structure Function

Pass a structure to a display function using const reference.

### Lab 08 — Update Function

Modify an original structure object using a reference parameter.

### Lab 09 — Structure Pointer

Access structure members using the arrow operator.

### Lab 10 — Dynamic Structure

Allocate a structure dynamically.

### Lab 11 — Enumeration

Create an enumeration for order status.

### Lab 12 — Scoped Enumeration

Create an `enum class` for device operating modes.

### Lab 13 — Union

Demonstrate shared storage using a simple union.

### Lab 14 — Type Alias

Create aliases using both `typedef` and `using`.

## Advanced Beginner Level 🔴

### Lab 15 — Student Record Manager

Create a dynamic collection of student records using `std::vector`.

### Lab 16 — Library Management Data Model

Represent books using structures and availability using an enumeration.

### Lab 17 — Employee Database

Store multiple employees and find the employee with the highest salary.

### Lab 18 — Device Configuration

Represent a device configuration using structures and scoped enumerations.

### Lab 19 — Structure Search

Search an array or vector of structures using an ID.

### Lab 20 — Data Validation

Create functions that validate structure member values before accepting updates.

---

# 21. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define a structure in C++.
2. Explain structure declaration.
3. What is a structure variable?
4. What is the dot operator?
5. What is an array of structures?
6. What is a nested structure?
7. How can structures be passed to functions?
8. What is a pointer to structure?
9. Explain the arrow operator.
10. Define enumeration.
11. What is `enum class`?
12. Define union.
13. Differentiate between structure and union.
14. What is a type alias?
15. Explain `typedef` and `using`.

## Important Long Questions

1. Explain structures with suitable examples.
2. Explain array of structures with a program.
3. Explain nested structures.
4. Explain structures and functions.
5. Explain pointers to structures.
6. Explain enumerations and their applications.
7. Differentiate between traditional enum and enum class.
8. Explain unions and their memory behaviour.
9. Differentiate between structures and unions.
10. Explain type aliases using typedef and using.

## Important Programming Questions

- Create and display a Student structure.
- Store multiple students using an array of structures.
- Create a nested structure for employee address.
- Pass a structure to a function.
- Modify structure members through a pointer.
- Demonstrate the arrow operator.
- Implement an order status enumeration.
- Demonstrate `enum class`.
- Demonstrate union member storage.
- Create a Student Record Management System.

### Exam Writing Tip

For a long-answer question on structures, use this order:

1. Definition.
2. Syntax.
3. Structure declaration.
4. Object declaration.
5. Member access.
6. Program.
7. Output.
8. Applications.

This makes your answer organised and easy to evaluate.

---

# 22. GATE-Oriented Conceptual Questions 🧠

### Q1. What is a structure?

**Answer:** A user-defined type that groups multiple data members under one name.

### Q2. Are structure members stored independently?

**Answer:** Ordinary non-static data members have distinct storage within the structure object, subject to layout and padding rules.

### Q3. What does the dot operator do?

**Answer:** Accesses a member through an object.

### Q4. What does the arrow operator do?

**Answer:** Accesses a member through a pointer to an object.

### Q5. What is a nested structure?

**Answer:** A structure containing another structure as a member.

### Q6. What is an enumeration?

**Answer:** A user-defined type consisting of named enumerator values.

### Q7. What is the main advantage of `enum class`?

**Answer:** Scoped enumerators and stronger type safety.

### Q8. Do union members share storage?

**Answer:** Yes, non-static union data members share storage.

### Q9. Can all union members be treated as simultaneously active?

**Answer:** No. A union has an active member, and accessing inactive members must follow specific language rules.

### Q10. What is a type alias?

**Answer:** An alternative name for an existing type.

### Q11. Which is preferred for modern alias declarations?

**Answer:** `using`.

### Q12. What is the default access level of a C++ structure?

**Answer:** Public.

---

# 23. Interview Questions 💼

**Q1. Why do we use structures?**

To group related data of potentially different types into a single logical entity.

**Q2. What is the difference between an array and a structure?**

An array stores elements of the same type, while a structure can group members of different types.

**Q3. What is the difference between `.` and `->`?**

`.` accesses a member through an object; `->` accesses a member through a pointer.

**Q4. Can a structure contain another structure?**

Yes. This is commonly used to model composition.

**Q5. Can structures contain functions in C++?**

Yes. C++ structures can contain member functions, constructors and other class features.

**Q6. What is the difference between `struct` and `class`?**

Their main default differences are member access and inheritance access: public for `struct`, private for `class`.

**Q7. Why is `enum class` safer?**

It prevents implicit integer conversions and scopes enumerator names.

**Q8. When should you use a union?**

When alternative data representations need to share storage and active-member handling is carefully controlled.

**Q9. Why is `using` useful?**

It provides readable type aliases and supports alias templates.

**Q10. Why is data modelling important?**

It organises related information and improves program readability, maintainability and interface design.

---

# 🏆 24. Chapter Completion Checklist

Before moving to Chapter 15, verify that you can:

- [ ] Define a structure.
- [ ] Declare structure objects.
- [ ] Initialise structure members.
- [ ] Use the dot operator.
- [ ] Create arrays of structures.
- [ ] Create nested structures.
- [ ] Pass structures by value.
- [ ] Pass structures by reference.
- [ ] Pass structures by const reference.
- [ ] Use pointers to structures.
- [ ] Use the arrow operator.
- [ ] Dynamically allocate structure objects.
- [ ] Define enumerations.
- [ ] Understand default enumerator values.
- [ ] Use `enum class`.
- [ ] Explain unions.
- [ ] Understand active union members.
- [ ] Differentiate structures and unions.
- [ ] Create aliases using `typedef`.
- [ ] Create aliases using `using`.
- [ ] Design a Student Record Management System.
- [ ] Model real-world entities using custom data types.

---

# ❤️ 25. Final Takeaway — You Can Now Model Real-World Data!

Yaar, ek second! 😭💙

Aaj humne programming ka ek important transition complete kiya.

Pehle hum individual values handle kar rahe the:

```cpp
int age = 20;

float marks = 85.5f;
```

Ab hum related information ko ek meaningful entity mein organise kar sakte hain:

```cpp
struct Student {

    int age;

    float marks;

};
```

Aur ab tum:

- Multiple students represent kar sakte ho.
- Nested information organise kar sakte ho.
- Enumerations se meaningful states represent kar sakte ho.
- Unions se alternative representations handle kar sakte ho.
- Type aliases se complex types ko readable bana sakte ho.

### 🧠 Your New Mental Model

```text
REAL-WORLD ENTITY
       |
       v
IDENTIFY PROPERTIES
       |
       v
CHOOSE DATA TYPES
       |
       v
CREATE STRUCTURE
       |
       v
CREATE OBJECTS
       |
       v
DEFINE OPERATIONS
       |
       v
BUILD APPLICATION
```

### Golden Engineering Principle

> **Good software begins with good data modelling. Before deciding how to process information, understand what information your application needs to represent.**

Ye thinking tumhare future Android, Linux, embedded aur backend engineering projects mein bhi kaam aayegi.

Aur yaad rakhna — abhi tumhe advanced OOP aana zaroori nahi hai. Pehle entities aur data relationships ko clearly identify karna seekho.

Coding ka confidence tab build hota hai jab tum problem statement ko chhote, understandable parts mein break karna seekh jaate ho. 😎

**You are not just storing values anymore. You are designing data models!** ❤️🚀

---

# 🚀 NEXT CHAPTER

# Chapter 15 — Introduction to Object-Oriented Programming

Ab hum ek exciting transition lene wale hain!

Ab tak structures ke through data organise kiya.

Lekin imagine ek Bank Account object:

```text
Bank Account
│
├── Account Number
├── Balance
│
├── deposit()
├── withdraw()
└── displayBalance()
```

Yahan data ke saath related operations bhi ek logical unit mein organise ho sakte hain.

This is where Object-Oriented Programming begins!

Next chapter mein hum study karenge:

- What is OOP?
- Why OOP exists.
- Procedural vs Object-Oriented Programming.
- Classes and Objects introduction.
- Data and behaviour.
- Encapsulation introduction.
- Abstraction introduction.
- Inheritance introduction.
- Polymorphism introduction.
- Real-world OOP modelling.
- Practical Bank Account design.

**Next stop: From Data Modelling to Object-Oriented Thinking!** 🧠🔥
