# 🏗️ Chapter 16 — Classes, Objects, Access Specifiers & Encapsulation

> Designing Reliable C++ Classes — Object State, Memory, Access Control and Data Integrity 💻

---

# 🎯 1. Welcome Back, Programmer!

Hey yaar! 👋

Pichhle chapter mein humne Object-Oriented Programming ka foundation establish kiya tha.

Humne jaana:

- Class kya hoti hai?
- Object kya hota hai?
- Encapsulation ka purpose kya hai?
- Abstraction kya hai?
- Inheritance aur polymorphism ka basic idea kya hai?

Lekin ab ek practical question:

**Agar tumhe ek production-style C++ class likhni ho, toh uska internal design kaise decide karoge?**

Imagine ek smartphone object:

```text
                SMARTPHONE
          ┌──────────────────────┐
          │       STATE          │
          │                      │
          │ batteryPercentage    │
          │ volume               │
          │ modelName            │
          │ isLocked             │
          │                      │
          ├──────────────────────┤
          │     BEHAVIOUR        │
          │                      │
          │ increaseVolume()     │
          │ decreaseVolume()     │
          │ lock()               │
          │ unlock()             │
          │ charge()             │
          └──────────────────────┘
```

Ab socho:

- Battery percentage negative nahi hona chahiye.
- Volume allowed range se bahar nahi jaana chahiye.
- Locked phone ke kuch operations restricted hone chahiye.
- Model name ko arbitrary external code modify nahi karna chahiye.

Ye sirf variables aur functions ka question nahi hai.

Ye **class design, access control aur object invariants** ka question hai.

### 🎓 Learning Outcomes

Chapter complete karne ke baad tum:

1. C++ classes declare aur define kar paoge.
2. Objects create aur initialise kar paoge.
3. Data members aur member functions samajh paoge.
4. Public, private aur protected access control use kar paoge.
5. Encapsulation implement kar paoge.
6. Getters aur setters design kar paoge.
7. `this` pointer understand kar paoge.
8. Const member functions implement kar paoge.
9. Static aur non-static members differentiate kar paoge.
10. Object-oriented engineering problems solve kar paoge.

Chalo, proper class design shuru karte hain! 🔥

---

# 2. Anatomy of a C++ Class

Sabse pehle ek class ko internally samajhte hain.

### Definition

A class is a user-defined type that specifies the data members, member functions and access rules of its objects.

Simple language:

Class ek custom type define karti hai jo batati hai ki us type ke objects ke paas kaunsa data aur kaunsa behaviour hoga.

### General Syntax

```cpp
class ClassName {

private:

    // Private data members
    // Private member functions

public:

    // Public data members
    // Public member functions

protected:

    // Protected members

};
```

### Let's Build a Student Class

```cpp
#include <iostream>

class Student {

public:

    int rollNumber;

    float marks;

    void display() {

        std::cout << rollNumber << '\n';

        std::cout << marks << '\n';

    }

};

int main() {

    Student s1;

    s1.rollNumber = 101;

    s1.marks = 85.5f;

    s1.display();

    return 0;
}
```

Output:

```text
101
85.5
```

### Code Breakdown

| Code | Meaning |
|---|---|
| `class Student` | Defines a class |
| `public:` | Starts public access section |
| `int rollNumber` | Data member |
| `float marks` | Data member |
| `void display()` | Member function |
| `Student s1` | Creates an object |
| `s1.display()` | Calls a member function |

### Important Syntax Rule

Class definition ke end mein semicolon mandatory hai.

```cpp
class Student {

    // Members

};
```

Agar semicolon miss kar diya, compiler error aa sakta hai.

---

# 3. Data Members and Member Functions

Class ke members broadly do important categories mein divide kiye jaate hain.

## 3.1 Data Members

Data members object ki information represent karte hain.

Example:

```cpp
class Employee {

public:

    int employeeId;

    float salary;

    char departmentCode;

};
```

Here:

- `employeeId`
- `salary`
- `departmentCode`

are data members.

## 3.2 Member Functions

Member functions class ke objects ke behaviour ko define karte hain.

Example:

```cpp
class Employee {

public:

    int employeeId;

    float salary;

    void displayDetails() {

        std::cout << employeeId << '\n';

        std::cout << salary << '\n';

    }

};
```

### Complete Program

```cpp
#include <iostream>

class Employee {

public:

    int employeeId;

    float salary;

    void displayDetails() {

        std::cout << "Employee ID: "
                  << employeeId << '\n';

        std::cout << "Salary: "
                  << salary << '\n';

    }

    void increaseSalary(float amount) {

        salary += amount;

    }

};

int main() {

    Employee e1;

    e1.employeeId = 1001;

    e1.salary = 30000;

    e1.displayDetails();

    e1.increaseSalary(5000);

    std::cout << "\nAfter Salary Update:\n";

    e1.displayDetails();

    return 0;
}
```

Output:

```text
Employee ID: 1001
Salary: 30000

After Salary Update:
Employee ID: 1001
Salary: 35000
```

### Engineering Insight 🧠

Data members represent state.

Member functions define operations on that state.

A well-designed class should provide meaningful operations rather than exposing every internal variable for unrestricted modification.

---

# 4. Object Creation and Object Memory

Ab ek important systems-level concept samajhte hain.

When we create an object, what actually happens?

Example:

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

Here, `s1` is an object of type `Student`.

Its non-static data members are part of the object.

### Conceptual Memory Representation

```text
              OBJECT: s1

        ┌────────────────────┐
        │ rollNumber         │
        │                    │
        │ marks              │
        └────────────────────┘
```

Agar multiple objects create karte hain:

```cpp
Student s1;

Student s2;

Student s3;
```

Toh har object ke paas apne non-static data members ka separate state hota hai.

```text
          CLASS: Student
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
      s1       s2       s3

    ┌─────┐  ┌─────┐  ┌─────┐
    │ 101 │  │ 102 │  │ 103 │
    │ 85  │  │ 90  │  │ 75  │
    └─────┘  └─────┘  └─────┘
```

### Do All Objects Have Their Own Member Functions?

Important question!

Non-static member functions are functions associated with the class.

They are not normally duplicated as separate function bodies inside every object.

Each object has its own non-static data members, while member functions operate on a particular object when called.

### Example

```cpp
class Counter {

public:

    int value = 0;

    void increment() {

        value++;

    }

};
```

```cpp
Counter c1;

Counter c2;

c1.increment();

c1.increment();

c2.increment();
```

Now:

```text
c1.value = 2
c2.value = 1
```

Because each object has independent non-static state.

### `sizeof` and Object Size

Consider:

```cpp
#include <iostream>

class Example {

public:

    int number;

    double value;

};

int main() {

    Example obj;

    std::cout << sizeof(obj);

    return 0;

}
```

The size of an object is implementation-dependent.

It can include:

- Non-static data members.
- Padding for alignment.
- Other implementation-required storage.

Do not assume that object size is always exactly the sum of member sizes.

Static data members are not stored separately inside each object.

---

# 5. Creating Multiple Objects

A class can be used to create multiple objects.

```cpp
class Car {

public:

    int speed;

    void accelerate() {

        speed += 10;

    }

};

int main() {

    Car car1;

    Car car2;

    car1.speed = 50;

    car2.speed = 100;

    car1.accelerate();

    std::cout << car1.speed << '\n';

    std::cout << car2.speed << '\n';

}
```

Output:

```text
60
100
```

### What Happened?

- `car1` has its own speed.
- `car2` has its own speed.
- Calling `car1.accelerate()` changes only `car1`.

### Practice Your Thinking

Imagine five students in a class.

Would you create five separate classes?

No!

You create one `Student` class and five objects.

```cpp
Student s1;

Student s2;

Student s3;

Student s4;

Student s5;
```

**One class can describe thousands of objects.**

That's the power of reusable type design. 🚀

---

# 6. Access Specifiers — Controlling Access

Now comes one of the most important concepts in this chapter.

Imagine a BankAccount class.

```cpp
class BankAccount {

public:

    double balance;

};
```

An external function can write:

```cpp
BankAccount account;

account.balance = -500000;
```

This is allowed because `balance` is public.

But logically, a bank account should not accept arbitrary invalid balance updates.

We need access control.

C++ provides three major access specifiers:

1. Public
2. Private
3. Protected

## 6.1 Public

Members declared under `public` are accessible from outside the class through objects.

Example:

```cpp
class Student {

public:

    int rollNumber;

};

int main() {

    Student s1;

    s1.rollNumber = 101;

}
```

This is valid.

## 6.2 Private

Members declared under `private` can be accessed by member functions and friends of the class, but not directly by unrelated external code.

Example:

```cpp
class Student {

private:

    int marks;

public:

    void setMarks(int value) {

        marks = value;

    }

};
```

This is invalid:

```cpp
Student s1;

s1.marks = 90;
```

Compiler will reject the access.

## 6.3 Protected

Protected members are accessible within the class, its friends and derived classes, subject to inheritance access rules.

Example:

```cpp
class Parent {

protected:

    int value = 100;

};

class Child : public Parent {

public:

    void display() {

        std::cout << value;

    }

};
```

Here, the derived class can access the protected member.

### Comparison Table

| Access Specifier | Own Class | Derived Class | Unrelated External Code |
|---|---|---|---|
| Public | Yes | Yes | Yes |
| Protected | Yes | Yes | No |
| Private | Yes | No direct access | No |

### Default Access

```cpp
class Student {

    int marks;

};
```

Here, `marks` is private by default.

But:

```cpp
struct Student {

    int marks;

};
```

Here, `marks` is public by default.

### AKTU Exam Point 🎓

**Default access specifier of class = private.**

**Default access specifier of structure = public.**

Remember this distinction!

---

# 7. Encapsulation — Protecting Internal State

Ab ek actual engineering problem solve karte hain.

Suppose a BankAccount has a balance.

Requirements:

- Balance must not be negative.
- Deposit amount must be positive.
- Withdrawal must not exceed available balance.

A poorly designed class may allow external code to break these rules.

Encapsulation helps us control how the object's state is accessed and modified.

### Definition

Encapsulation is the bundling of data and associated functions into a class while controlling access to the internal state.

### Without Encapsulation

```cpp
#include <iostream>

class BankAccount {

public:

    double balance = 5000;

};

int main() {

    BankAccount account;

    account.balance = -100000;

    std::cout << account.balance;

}
```

Problem:

Invalid balance is accepted.

### With Encapsulation

```cpp
#include <iostream>

class BankAccount {

private:

    double balance = 5000;

public:

    void deposit(double amount) {

        if (amount <= 0) {

            std::cout << "Invalid amount\n";

            return;

        }

        balance += amount;

    }

    void displayBalance() const {

        std::cout << "Balance: "
                  << balance << '\n';

    }

};

int main() {

    BankAccount account;

    account.deposit(2000);

    account.displayBalance();

    return 0;

}
```

Output:

```text
Balance: 7000
```

Now external code cannot directly access the balance.

It must interact through the public interface.

### Why Is Encapsulation Important?

- Controls access to internal data.
- Helps maintain valid object state.
- Reduces accidental modification.
- Improves modularity.
- Makes implementation easier to change.
- Simplifies testing of class operations.

### Engineering Principle

A class should protect its important invariants.

An invariant is a condition that should remain true for a valid object.

Example:

```text
BankAccount invariant:

balance >= 0
```

A class's public operations should preserve that invariant.

---

# 8. Getters and Setters

Sometimes external code needs to read or update private data.

We can expose controlled methods.

## Getter

A getter returns a value from a private member.

## Setter

A setter modifies a private member, potentially applying validation.

### Example

```cpp
#include <iostream>

class Student {

private:

    float marks = 0;

public:

    void setMarks(float value) {

        if (value >= 0 && value <= 100) {

            marks = value;

        }

    }

    float getMarks() const {

        return marks;

    }

};

int main() {

    Student s1;

    s1.setMarks(85.5f);

    std::cout << s1.getMarks();

    return 0;

}
```

Output:

```text
85.5
```

### Invalid Input

```cpp
s1.setMarks(150);
```

The setter rejects this value.

### Why Is `getMarks()` Const?

```cpp
float getMarks() const
```

The trailing `const` promises that this member function will not modify the object's non-mutable data members.

This makes the function suitable for read-only access.

### Do We Always Need Getters and Setters?

No!

A common beginner mistake is creating getters and setters for every member automatically.

Consider:

```cpp
account.setBalance(100000);
```

This may bypass meaningful financial operations.

A better interface may be:

```cpp
account.deposit(1000);

account.withdraw(500);
```

The public interface should express valid operations, not merely expose internal variables.

---

# 9. Defining Member Functions Outside the Class

So far, we have defined member functions inside the class body.

But C++ also allows us to declare functions inside the class and define them outside.

This is useful for larger classes and better code organisation.

### Example

```cpp
#include <iostream>

class Student {

private:

    int rollNumber;

    float marks;

public:

    void setDetails(int roll, float value);

    void display();

};

void Student::setDetails(int roll, float value) {

    rollNumber = roll;

    marks = value;

}

void Student::display() {

    std::cout << rollNumber << '\n';

    std::cout << marks << '\n';

}

int main() {

    Student s1;

    s1.setDetails(101, 90);

    s1.display();

    return 0;

}
```

Output:

```text
101
90
```

### Understanding the Scope Resolution Operator (`::`)

Notice:

```cpp
void Student::display()
```

The `::` operator is called the scope resolution operator.

It tells the compiler that `display()` belongs to the `Student` class.

### Why Define Functions Outside?

- Keeps class declarations readable.
- Separates interface from implementation.
- Helps organise multi-file projects.
- Supports cleaner project architecture.

### Header and Source File Organisation

A larger C++ project may use:

```text
StudentProject/
│
├── Student.h
├── Student.cpp
└── main.cpp
```

`Student.h` contains class declarations.

`Student.cpp` contains member function definitions.

`main.cpp` contains the program entry point.

We will explore modular programming and multi-file compilation in the relevant later chapter.

---

# 10. The `this` Pointer

Now comes a very important C++ concept.

Imagine:

```cpp
class Student {

private:

    int marks;

public:

    void setMarks(int marks) {

        marks = marks;

    }

};
```

What is wrong here?

Both the function parameter and the data member have the same name.

The parameter hides the member name inside the function.

So this statement:

```cpp
marks = marks;
```

assigns the parameter to itself.

The object's data member does not get updated.

We need a way to explicitly refer to the current object.

C++ provides the `this` pointer.

## Definition

`this` is a pointer available in non-static member functions that refers to the current object.

### Correct Example

```cpp
#include <iostream>

class Student {

private:

    int marks;

public:

    void setMarks(int marks) {

        this->marks = marks;

    }

    void display() const {

        std::cout << this->marks;

    }

};

int main() {

    Student s1;

    s1.setMarks(90);

    s1.display();

    return 0;

}
```

Output:

```text
90
```

### Understanding

```cpp
this->marks
```

means:

Access the `marks` member of the current object.

Whereas:

```cpp
marks
```

refers to the parameter because it shadows the member name in this function.

### Conceptual Representation

Suppose:

```cpp
Student s1;

Student s2;
```

When we call:

```cpp
s1.setMarks(90);
```

`this` refers to `s1`.

When we call:

```cpp
s2.setMarks(80);
```

`this` refers to `s2`.

### Important Facts

- `this` is available in non-static member functions.
- It refers to the current object.
- It is a pointer.
- It cannot be used in a static member function.
- In a `const` member function, it points to a const-qualified version of the class type.

### Practical Use Cases

- Resolving name conflicts.
- Returning the current object by reference.
- Implementing fluent interfaces.
- Writing some operator overloads.
- Working with current-object identity.

---

# 11. Const Member Functions

Imagine a function that only displays an object's data.

Should it be allowed to modify the object?

Ideally, no.

C++ allows us to declare such member functions as `const`.

### Syntax

```cpp
returnType functionName() const {

    // Read-only operations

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

    Student(int roll, float value) {

        rollNumber = roll;

        marks = value;

    }

    void display() const {

        std::cout << rollNumber << '\n';

        std::cout << marks << '\n';

    }

};

int main() {

    const Student s1(101, 90);

    s1.display();

    return 0;

}
```

Output:

```text
101
90
```

Notice:

```cpp
void display() const
```

The function is const-qualified.

A const object can call suitable const member functions.

### Incorrect Example

```cpp
void increaseMarks() const {

    marks += 10;

}
```

This is not allowed if `marks` is an ordinary non-mutable data member.

Because a const member function cannot modify the object's ordinary non-mutable state.

### Why Is This Useful?

- Documents read-only behaviour.
- Allows functions to work with const objects.
- Improves interface clarity.
- Helps prevent accidental modification.
- Supports better API design.

### Important Distinction

These are different:

```cpp
const Student s1;
```

This declares a const object.

```cpp
void display() const;
```

This declares a const-qualified member function.

A const object generally needs const-qualified member functions for normal member-function calls.

---

# 12. Static and Non-Static Data Members

Now let's solve another real-world problem.

Imagine an application creates 1000 Employee objects.

Each employee has:

- Employee ID.
- Salary.
- Department.

But all employees belong to the same company.

Should the company name be independently stored in every employee object if it represents one shared class-wide value?

Not necessarily.

C++ provides static data members.

## 12.1 Non-Static Data Members

Each object has its own instance of a non-static member.

Example:

```cpp
class Employee {

public:

    int employeeId;

};
```

Each employee object has its own `employeeId`.

## 12.2 Static Data Members

A static data member belongs to the class rather than to an individual object.

All objects of that class share the same static data member.

### Example

```cpp
#include <iostream>

class Employee {

public:

    int employeeId;

    static int employeeCount;

};

int Employee::employeeCount = 0;

int main() {

    Employee e1;

    Employee e2;

    e1.employeeId = 101;

    e2.employeeId = 102;

    Employee::employeeCount = 2;

    std::cout << Employee::employeeCount;

    return 0;

}
```

Output:

```text
2
```

### Important Explanation

```cpp
static int employeeCount;
```

This declares a static data member.

For this traditional out-of-class definition:

```cpp
int Employee::employeeCount = 0;
```

we define and initialise the member.

### Accessing Static Members

You can access it through the class name:

```cpp
Employee::employeeCount
```

It can also be accessed through an object, although class-name access is usually clearer.

### Memory Concept

```text
           CLASS: Employee
                  |
          STATIC MEMBER
         employeeCount = 2
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
      e1         e2         e3
   employeeId employeeId employeeId
      101        102        103
```

The static member is shared, not duplicated as a separate non-static member in every object.

### C++17 Inline Static Member

Modern C++17 allows:

```cpp
class Employee {

public:

    static inline int employeeCount = 0;

};
```

This allows the static member to be defined and initialised within the class definition.

### Practical Applications

- Object counters.
- Shared configuration.
- Class-wide constants.
- Shared statistics.
- Common class-level state.

---

# 13. Static Member Functions

Static member functions also belong to the class rather than to a particular object.

They can be called using the class name.

### Example

```cpp
#include <iostream>

class Calculator {

public:

    static int add(int a, int b) {

        return a + b;

    }

};

int main() {

    std::cout << Calculator::add(10, 20);

    return 0;

}
```

Output:

```text
30
```

### Important Properties

A static member function:

- Can be called using the class name.
- Does not have a `this` pointer.
- Cannot directly access non-static data members without an object.
- Can access static members.

### Example

```cpp
#include <iostream>

class Counter {

private:

    static int count;

public:

    static void displayCount() {

        std::cout << count;

    }

};

int Counter::count = 10;

int main() {

    Counter::displayCount();

    return 0;

}
```

Output:

```text
10
```

### Why No `this` Pointer?

A static member function is not invoked on a particular object in the usual sense.

It has no current object to refer to.

Therefore, `this` is unavailable.

---

# 14. Object Initialisation — A Preview of Constructors

Ab ek practical question.

Suppose hum create karte hain:

```cpp
Student s1;
```

What happens to the data members?

It depends on the class's constructors and member initialisers.

For a class with no user-declared constructors, default initialisation of an object with built-in members may leave those members indeterminate.

We should not assume that ordinary uninitialised integer and floating-point members automatically become zero.

A reliable class should establish a valid initial state.

### Example Using Default Member Initialisers

```cpp
class Student {

private:

    int rollNumber = 0;

    float marks = 0.0f;

public:

    void display() const {

        std::cout << rollNumber << '\n';

        std::cout << marks << '\n';

    }

};
```

Now the members have specified default values.

### Initialisation Through Constructor Preview

```cpp
class Student {

private:

    int rollNumber;

    float marks;

public:

    Student(int roll, float value)
        : rollNumber(roll),
          marks(value) {

    }

};
```

This is a constructor with a member-initialiser list.

We will study constructors and destructors deeply in Chapter 17.

For now, remember:

**A good class should establish a valid initial state when its objects are created.**

---

# 15. Practical Engineering Project — Smartphone State Manager

Now let's combine the chapter concepts.

Imagine you are building a small software model of a smartphone.

### Requirements

The smartphone should:

1. Store model name.
2. Store battery percentage.
3. Store volume level.
4. Maintain locked/unlocked state.
5. Support volume changes.
6. Support charging.
7. Provide read-only status information.
8. Prevent invalid values.

### Step 1 — Identify Data Members

- `modelName`
- `batteryPercentage`
- `volume`
- `locked`

### Step 2 — Decide Access Control

All internal state should be private.

External code should use public operations.

### Step 3 — Implement

```cpp
#include <iostream>
#include <string>

class Smartphone {

private:

    std::string modelName;

    int batteryPercentage;

    int volume;

    bool locked;

public:

    Smartphone(
        const std::string& model,
        int battery
    )
        : modelName(model),
          batteryPercentage(
              battery >= 0 && battery <= 100
                  ? battery
                  : 0
          ),
          volume(50),
          locked(true) {

    }

    void increaseVolume() {

        if (volume < 100) {

            volume++;

        }

    }

    void decreaseVolume() {

        if (volume > 0) {

            volume--;

        }

    }

    void charge(int amount) {

        if (amount <= 0) {

            return;

        }

        if (amount > 100 - batteryPercentage) {

            batteryPercentage = 100;

        } else {

            batteryPercentage += amount;

        }

    }

    void unlock() {

        locked = false;

    }

    void lock() {

        locked = true;

    }

    void displayStatus() const {

        std::cout << "\nModel: "
                  << modelName << '\n';

        std::cout << "Battery: "
                  << batteryPercentage << "%\n";

        std::cout << "Volume: "
                  << volume << '\n';

        std::cout << "Locked: "
                  << (locked ? "Yes" : "No")
                  << '\n';

    }

};

int main() {

    Smartphone phone("Pixel", 60);

    phone.displayStatus();

    phone.unlock();

    phone.increaseVolume();

    phone.increaseVolume();

    phone.charge(20);

    phone.displayStatus();

    phone.lock();

    phone.displayStatus();

    return 0;

}
```

### Expected Output

```text
Model: Pixel
Battery: 60%
Volume: 50
Locked: Yes

Model: Pixel
Battery: 80%
Volume: 52
Locked: No

Model: Pixel
Battery: 80%
Volume: 52
Locked: Yes
```

### What Did We Use?

| Concept | Implementation |
|---|---|
| Class | Smartphone |
| Object | phone |
| Private members | Battery, volume, model |
| Public methods | charge, lock, unlock |
| Encapsulation | Internal state protection |
| Const member function | displayStatus |
| Constructor | Initial object state |
| Member initialiser list | Initialises data members |

### Important Engineering Discussion

This is a simplified simulation.

A real smartphone operating system needs much more than a class containing a battery percentage.

Actual battery management may involve:

- Battery management hardware.
- Kernel drivers.
- Power-management frameworks.
- Charging controllers.
- Thermal monitoring.
- Hardware telemetry.

The class is a software model for understanding object design, not an implementation of real battery control.

---

# 16. Industry Reality Check — Invalid Object State

Let's simulate a hypothetical software-engineering incident. 🏢

### Scenario

Imagine an embedded-device application manages battery state.

The original class exposes battery percentage publicly.

```cpp
class Battery {

public:

    int percentage;

};
```

Different modules directly modify this variable.

One module accidentally writes:

```cpp
battery.percentage = 150;
```

Another writes:

```cpp
battery.percentage = -20;
```

Now the system contains impossible battery states.

### Root-Cause Analysis

The underlying issue is unrestricted access to internal state.

There is no central validation boundary.

### Solution Design

Use encapsulation.

```cpp
class Battery {

private:

    int percentage = 0;

public:

    bool setPercentage(int value) {

        if (value < 0 || value > 100) {

            return false;

        }

        percentage = value;

        return true;

    }

    int getPercentage() const {

        return percentage;

    }

};
```

Now external code cannot directly modify the percentage.

It must pass through the validation method.

### Testing Strategy

Test these values:

| Input | Expected Result |
|---|---|
| -10 | Rejected |
| 0 | Accepted |
| 50 | Accepted |
| 100 | Accepted |
| 101 | Rejected |

Also test:

- Default state.
- Repeated updates.
- Boundary conditions.
- Read-only access.
- Multiple independent objects.

### Trade-Offs

Encapsulation improves control, but it introduces additional methods and design decisions.

A poorly designed class can still contain incorrect logic.

Access control does not replace testing.

### Career Connection

This concept is useful in:

- Android native services.
- Embedded software.
- Device configuration systems.
- Linux user-space applications.
- Hardware abstraction layers.
- Financial applications.
- Enterprise software.

**Engineering Lesson:** Protect important state at the component boundary. Do not rely on every caller to behave correctly.

---

# 17. Problem-Solving Framework — Design a Class from Scratch

Ab tum ek repeatable engineering method seekho.

Whenever you receive a programming problem, use this sequence.

### Step 1 — Identify the Entity

Example:

A library book.

Entity:

`Book`

### Step 2 — Identify Its State

- Book ID.
- Title.
- Author.
- Availability.

### Step 3 — Identify Its Behaviour

- Issue book.
- Return book.
- Display details.

### Step 4 — Decide Access Control

Which members should be private?

Which operations should be public?

### Step 5 — Identify Invariants

For example:

- A book cannot be issued if already issued.
- A book cannot be returned if it was not issued.

### Step 6 — Implement the Class

Create data members and member functions.

### Step 7 — Test the Class

Test:

- Valid operations.
- Invalid operations.
- Boundary conditions.
- Repeated operations.
- Multiple objects.

### Your Design Challenge

Design a `MobilePhone` class.

Before coding, write down:

```text
Class Name:
Data Members:
Public Methods:
Private Methods:
Object Invariants:
Test Cases:
```

Try to complete this design independently.

This is how your problem-solving ability develops. 🧠

---

# 18. Common Beginner Mistakes

Let's save ourselves from some painful compiler errors. 😂

### Mistake 1 — Forgetting the Class Semicolon

Incorrect:

```cpp
class Student {

};
```

Correct code already includes the semicolon above.

Remember, this is mandatory.

### Mistake 2 — Accessing Private Members Directly

Incorrect:

```cpp
Student s1;

s1.marks = 90;
```

If `marks` is private, external direct access is prohibited.

Use an appropriate public operation.

### Mistake 3 — Forgetting Object Initialisation

Do not assume uninitialised built-in data members automatically contain zero.

Establish a valid initial state using default member initialisers or constructors.

### Mistake 4 — Confusing Static and Non-Static Members

Non-static members belong to individual objects.

Static members are shared at class level.

### Mistake 5 — Using `this` in Static Functions

A static member function has no `this` pointer.

### Mistake 6 — Modifying Data Inside Const Member Functions

A const member function cannot modify ordinary non-mutable data members.

### Mistake 7 — Making Every Member Public

This weakens control over the object's state.

Use access specifiers according to the class's responsibilities.

---

# 19. Practical Laboratory — Build Your Class Design Skills

Time to put your knowledge to work! 🔥

## Level 1 — Beginner 🟢

**Lab 01 — Student Class**

Create a class with roll number, name and marks.

**Lab 02 — Multiple Objects**

Create five objects and demonstrate independent state.

**Lab 03 — Employee Class**

Create data members and a display function.

**Lab 04 — Car Class**

Implement accelerate and brake operations.

**Lab 05 — Class Function Outside Definition**

Declare member functions inside the class and define them outside.

## Level 2 — Intermediate 🟡

**Lab 06 — Private Data**

Create private data members and public functions.

**Lab 07 — Getter and Setter**

Implement validated marks updates.

**Lab 08 — Bank Account**

Implement deposit and withdrawal with validation.

**Lab 09 — Const Member Function**

Create read-only display operations.

**Lab 10 — `this` Pointer**

Resolve parameter and data-member name conflicts using `this`.

## Level 3 — Applied Engineering 🔴

**Lab 11 — Static Counter**

Count the number of currently existing objects using appropriate constructor and destructor logic. We will study those lifecycle concepts in Chapter 17.

**Lab 12 — Static Utility Class**

Create a class with static mathematical functions.

**Lab 13 — Smartphone State Manager**

Implement volume, battery and lock state.

**Lab 14 — Library Book Class**

Implement issue and return operations.

**Lab 15 — Device Configuration**

Create a class that validates device configuration data.

---

# 20. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define a class in C++.
2. What is an object?
3. What are data members?
4. What are member functions?
5. Define access specifiers.
6. Explain public access.
7. Explain private access.
8. Explain protected access.
9. What is encapsulation?
10. What is a getter?
11. What is a setter?
12. What is the `this` pointer?
13. What is a const member function?
14. What is a static data member?
15. What is a static member function?
16. What is the difference between static and non-static members?

## Important Long Questions

1. Explain the structure of a C++ class with an example.
2. Explain object creation and member access.
3. Explain public, private and protected access specifiers.
4. Explain encapsulation with a suitable program.
5. Explain getters and setters.
6. Explain how member functions are defined outside a class.
7. Explain the `this` pointer with an example.
8. Explain const member functions.
9. Explain static data members and static member functions.
10. Differentiate between static and non-static members.

## Important Programming Questions

- Create a Student class.
- Implement a BankAccount class using encapsulation.
- Demonstrate private data members.
- Implement getters and setters.
- Demonstrate the `this` pointer.
- Implement a const member function.
- Create a static object counter.
- Create a static member function.
- Design a Smartphone class.

### Exam Answer-Writing Strategy

For a 7-mark question on encapsulation:

1. Definition.
2. Explanation.
3. Need for access control.
4. Diagram.
5. C++ implementation.
6. Output.
7. Advantages.

For the `this` pointer:

1. Definition.
2. Syntax.
3. Example.
4. Explanation of current object.
5. Applications.

---

# 21. GATE-Oriented Conceptual Questions 🧠

**Q1. What is a class?**

A user-defined type that specifies the members and behaviour of its objects.

**Q2. What is an object?**

An instance of a class.

**Q3. What is the default access level of a class?**

Private.

**Q4. What is the default access level of a structure?**

Public.

**Q5. Which access specifier allows access from derived classes but not unrelated external code?**

Protected.

**Q6. What is the `this` pointer?**

A pointer available in non-static member functions that refers to the current object.

**Q7. Can a static member function access non-static members directly?**

No. It requires an object to access non-static members.

**Q8. Do static data members belong independently to each object?**

No. They are shared at class level.

**Q9. What does a const member function guarantee?**

It cannot modify ordinary non-mutable data members of the object.

**Q10. Can a const object call a non-const member function?**

Not through ordinary member-function invocation.

**Q11. What is encapsulation?**

Bundling data and associated operations while controlling access to internal state.

**Q12. Are member functions stored separately in every object?**

Non-static member functions are class-associated functions, not ordinarily duplicated as separate function bodies in each object.

---

# 22. Interview Questions 💼

**Q1. What is the difference between class and object?**

Class defines a type; object is an instance of that type.

**Q2. Why are private members useful?**

They prevent unrelated external code from directly accessing internal state.

**Q3. What is the difference between public and protected?**

Both are accessible within the class and through permitted inheritance contexts, but protected members are not directly accessible from unrelated external code.

**Q4. Why use getters and setters?**

To provide controlled access and optionally enforce validation.

**Q5. What is the purpose of the `this` pointer?**

It refers to the current object in non-static member functions.

**Q6. Can we use `this` inside a static function?**

No.

**Q7. What is a const member function?**

A member function that cannot modify ordinary non-mutable object state.

**Q8. What is a static data member?**

A class-level data member shared among objects of that class.

**Q9. What is a static member function?**

A function associated with the class rather than a particular object.

**Q10. What is an object invariant?**

A condition that should remain true for every valid state of an object.

**Q11. Is encapsulation the same as security?**

No. Encapsulation controls access at the programming-language level; application security requires additional mechanisms.

**Q12. Should every private member have a setter?**

No. Expose only operations that make sense for the class's design and invariants.

---

# 🏆 23. Chapter Completion Checklist

Before moving to Chapter 17, verify that you can:

- [ ] Define a C++ class.
- [ ] Identify data members.
- [ ] Identify member functions.
- [ ] Create objects.
- [ ] Create multiple independent objects.
- [ ] Understand object state.
- [ ] Explain object memory at a basic level.
- [ ] Use public access.
- [ ] Use private access.
- [ ] Use protected access.
- [ ] Implement encapsulation.
- [ ] Design getters and setters.
- [ ] Define member functions outside a class.
- [ ] Use the scope resolution operator.
- [ ] Explain the `this` pointer.
- [ ] Implement const member functions.
- [ ] Understand static data members.
- [ ] Implement static member functions.
- [ ] Differentiate static and non-static members.
- [ ] Establish valid object initialisation.
- [ ] Design a practical Smartphone class.

---

# ❤️ 24. Final Takeaway — You Are Becoming a Class Designer!

Yaar, ek second! 😭💙

Aaj tumne C++ OOP ka ek important practical layer complete kiya.

Ab tumhe sirf ye nahi pata ki class kya hoti hai.

Tum ye bhi understand karte ho:

- Class ke andar data kaise organise hota hai.
- Objects apna state kaise maintain karte hain.
- Access specifiers data ko kaise control karte hain.
- Encapsulation invalid states ko prevent karne mein kaise help karta hai.
- `this` current object ko kaise refer karta hai.
- Const member functions read-only behaviour kaise express karte hain.
- Static members class-level information kaise maintain karte hain.

### Your New Engineering Mental Model

```text
         REAL-WORLD REQUIREMENT
                  |
                  v
             DESIGN CLASS
                  |
                  v
          IDENTIFY DATA MEMBERS
                  |
                  v
         DEFINE MEMBER FUNCTIONS
                  |
                  v
           APPLY ACCESS CONTROL
                  |
                  v
         ESTABLISH VALID STATE
                  |
                  v
             CREATE OBJECTS
                  |
                  v
            TEST OPERATIONS
                  |
                  v
          RELIABLE COMPONENT
```

### Golden Engineering Principle

> A well-designed class should expose a clear interface, protect its internal state and maintain the invariants expected by its users.

Remember this line. It will become increasingly important as we move into advanced C++ and systems programming.

And please, ek baat yaad rakhna:

Agar pehli baar `this` pointer, const member functions ya static members confusing lag rahe hain, that's completely normal. In concepts ko small programs mein implement karne se clarity build hoti hai.

**Understand → Implement → Test → Debug → Improve.**

Yahi actual engineering learning cycle hai. ❤️🔥

---

# 🚀 NEXT CHAPTER

# Chapter 17 — Constructors, Destructors & Object Lifecycle

Ab ek interesting question:

Jab object create hota hai, uske members ko properly initialise kaun karta hai?

Aur jab object destroy hota hai, uske resources clean up kaun karta hai?

Yahin se constructors aur destructors ki journey start hogi!

Next chapter topics:

- Constructors.
- Default constructors.
- Parameterised constructors.
- Constructor overloading.
- Copy constructors.
- Member initialiser lists.
- Destructors.
- Object lifecycle.
- Constructor and destructor execution order.
- Dynamic resource management.
- Practical Resource Manager project.
- Industry Reality Check.

**Next milestone: Understanding the Complete Life of a C++ Object!** 😎💻
