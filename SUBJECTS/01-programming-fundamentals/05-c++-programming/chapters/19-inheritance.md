# 🏗️ Chapter 19 — Inheritance and Its Types

> Reusability, Class Relationships, Extensibility & Object-Oriented Design in C++ 💻

---

# 🎯 1. The Problem That Introduces Inheritance

Yaar, ek practical situation imagine karo. 😎

Tum ek Vehicle Management System develop kar rahe ho.

System mein different vehicles hain:

- Car 🚗
- Bike 🏍️
- Truck 🚚

In teeno vehicles ki kuch properties common hain:

- Brand
- Model
- Speed
- Registration number

Aur kuch behaviours bhi common hain:

- Start
- Stop
- Display information

Lekin har vehicle ki kuch specialised properties bhi hain.

| Car | Bike | Truck |
|---|---|---|
| Number of doors | Engine capacity | Load capacity |
| Air conditioning | Handle type | Cargo volume |
| Seating capacity | Gear type | Axle count |

Ab ek beginner developer kya kar sakta hai?

Har class separately create kar sakta hai:

```cpp
class Car {
public:
    std::string brand;
    int speed;
};

class Bike {
public:
    std::string brand;
    int speed;
};

class Truck {
public:
    std::string brand;
    int speed;
};
```

Problem dekho:

- Same code repeat ho raha hai.
- Common functionality maintain karna difficult hoga.
- Changes multiple classes mein karne padenge.
- Future expansion mein duplication badhega.

Is problem ko hum **code duplication** kehte hain.

Ab question hai:

Kya hum ek common Vehicle class bana sakte hain aur Car, Bike aur Truck ko usse derive kar sakte hain?

**YES! That's inheritance.** 🔥

---

# 2. What Is Inheritance?

## Definition

Inheritance is an object-oriented programming mechanism in which a new class acquires accessible members and behaviours from an existing class.

Simple language:

Ek existing class ke features use karke hum ek new class create kar sakte hain.

### Important Terminology

Inheritance mein mainly do classes hoti hain:

**1. Base Class (Parent Class)**

The class whose features are inherited.

**2. Derived Class (Child Class)**

The class that inherits from the base class.

### Visual Representation

```text
              BASE CLASS
                VEHICLE
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
         CAR      BIKE     TRUCK
       DERIVED   DERIVED   DERIVED
        CLASS     CLASS     CLASS
```

Here:

- Vehicle is the base class.
- Car is a derived class.
- Bike is a derived class.
- Truck is a derived class.

### Why Does Inheritance Exist?

Inheritance helps us:

1. Reuse existing functionality.
2. Reduce unnecessary code duplication.
3. Extend existing classes.
4. Represent IS-A relationships.
5. Organise related classes into hierarchies.
6. Support polymorphism when used with virtual functions.

### Industry Applications

Inheritance can appear in:

- Game development.
- GUI frameworks.
- Device abstractions.
- Simulation software.
- Graphics applications.
- Application frameworks.
- Plugin architectures.

**Important:** Inheritance should model a meaningful relationship, not merely provide a way to reuse some code.

---

# 3. Basic Syntax of Inheritance

Let's understand the syntax first.

```cpp
class BaseClass {

    // Base class members

};

class DerivedClass : accessSpecifier BaseClass {

    // Derived class members

};
```

### Example

```cpp
#include <iostream>

class Animal {

public:

    void eat() {

        std::cout << "Animal is eating\n";

    }

};

class Dog : public Animal {

public:

    void bark() {

        std::cout << "Dog is barking\n";

    }

};

int main() {

    Dog d1;

    d1.eat();

    d1.bark();

    return 0;

}
```

### Output

```text
Animal is eating
Dog is barking
```

### Code Explanation

First, we created:

```cpp
class Animal
```

This is our base class.

Then:

```cpp
class Dog : public Animal
```

This means Dog publicly inherits from Animal.

Now Dog can use the accessible public members of Animal.

Therefore:

```cpp
d1.eat();
```

works even though `eat()` is declared inside Animal.

And:

```cpp
d1.bark();
```

calls Dog's own member function.

### What Actually Happened?

```text
             ANIMAL
                |
                | public inheritance
                |
                ▼
               DOG
                |
         ┌──────┴──────┐
         |             |
         ▼             ▼
        eat()        bark()
      inherited      own method
```

The derived class can extend the functionality of its base class.

---

# 4. Understanding the IS-A Relationship

This is one of the most important concepts in inheritance.

Inheritance generally represents an **IS-A relationship**.

Examples:

- Dog IS-A Animal.
- Car IS-A Vehicle.
- SavingsAccount IS-A BankAccount.
- AndroidPhone IS-A Smartphone.

### Example

```cpp
class Vehicle {
};

class Car : public Vehicle {
};
```

A Car is a Vehicle.

Therefore, this relationship makes conceptual sense.

### But Consider This

```cpp
class Engine {
};

class Car : public Engine {
};
```

Does a Car IS-A Engine?

No!

A Car HAS-A Engine.

This relationship is generally better represented using composition.

### Visual Difference

**Inheritance — IS-A**

```text
       VEHICLE
          |
          ▼
         CAR
```

**Composition — HAS-A**

```text
         CAR
          |
          ▼
        ENGINE
```

### Engineering Principle

Use inheritance when the derived class is genuinely a specialised form of the base class.

Use composition when one object contains or uses another object.

This distinction becomes extremely important in large software systems.

---

# 5. Types of Inheritance in C++

C++ commonly describes five structural types of inheritance:

1. Single Inheritance.
2. Multiple Inheritance.
3. Multilevel Inheritance.
4. Hierarchical Inheritance.
5. Hybrid Inheritance.

Let's explore each with diagrams and practical programs.

---

# 6. Single Inheritance

## Definition

Single inheritance occurs when one derived class inherits from one base class.

### Diagram

```text
          BASE CLASS
               A
               |
               ▼
          DERIVED CLASS
               B
```

One parent, one child.

### Example — Person and Student

A Student is a Person.

```cpp
#include <iostream>
#include <string>

class Person {

public:

    std::string name;

    void displayName() {

        std::cout << "Name: "
                  << name << '\n';

    }

};

class Student : public Person {

public:

    int rollNumber;

    void displayRollNumber() {

        std::cout << "Roll Number: "
                  << rollNumber << '\n';

    }

};

int main() {

    Student s1;

    s1.name = "Aman";

    s1.rollNumber = 101;

    s1.displayName();

    s1.displayRollNumber();

    return 0;

}
```

### Output

```text
Name: Aman
Roll Number: 101
```

### Understanding

Person contains common information.

Student inherits Person and adds student-specific information.

```text
            PERSON
         ┌───────────┐
         | name      |
         | display() |
         └───────────┘
               |
               ▼
            STUDENT
         ┌───────────────┐
         | rollNumber    |
         | displayRoll() |
         └───────────────┘
```

### Applications

- Person → Student.
- Vehicle → Car.
- Account → SavingsAccount.
- Employee → Manager.

### Mind-Building Question 🧠

If Student inherits Person, should Student separately declare another `name` variable?

Usually no. The inherited name already represents the person's name.

Avoid unnecessary duplicate state.

---

# 7. Multiple Inheritance

## Definition

Multiple inheritance occurs when one derived class inherits from more than one base class.

### Diagram

```text
       BASE CLASS A       BASE CLASS B
             |                  |
             |                  |
             └────────┬─────────┘
                      |
                      ▼
                 DERIVED CLASS C
```

One child, multiple parents.

### Practical Example — Smart Device

Imagine a smart device that has:

- Camera functionality.
- Internet connectivity.

We can model these capabilities using two base classes.

```cpp
#include <iostream>

class Camera {

public:

    void takePhoto() {

        std::cout << "Photo captured\n";

    }

};

class Internet {

public:

    void connectInternet() {

        std::cout << "Internet connected\n";

    }

};

class SmartPhone : public Camera, public Internet {

public:

    void makeCall() {

        std::cout << "Calling...\n";

    }

};

int main() {

    SmartPhone phone;

    phone.takePhoto();

    phone.connectInternet();

    phone.makeCall();

    return 0;

}
```

### Output

```text
Photo captured
Internet connected
Calling...
```

### Understanding

SmartPhone inherits from both Camera and Internet.

Therefore, it can use their accessible public functionality.

```text
        CAMERA          INTERNET
           |                |
           |                |
           └───────┬────────┘
                   |
                   ▼
               SMARTPHONE
                   |
              makeCall()
```

### Practical Applications

- Combining independent interfaces.
- GUI components.
- Device capability models.
- Plugin systems.
- Specialised framework classes.

### ⚠️ Important Engineering Consideration

Multiple inheritance can introduce ambiguity.

Let's understand that.

---

# 8. Ambiguity Problem in Multiple Inheritance

Imagine both parent classes contain a function with the same name.

```cpp
#include <iostream>

class A {

public:

    void display() {

        std::cout << "Class A\n";

    }

};

class B {

public:

    void display() {

        std::cout << "Class B\n";

    }

};

class C : public A, public B {

};

int main() {

    C obj;

    // obj.display(); // Ambiguous

    obj.A::display();

    obj.B::display();

    return 0;

}
```

### Output

```text
Class A
Class B
```

### Why Does Ambiguity Occur?

Class C inherits two functions named `display()`.

When we write:

```cpp
obj.display();
```

The compiler cannot determine which base-class implementation we intend.

### Solution — Scope Resolution Operator

We explicitly specify the base class.

```cpp
obj.A::display();

obj.B::display();
```

This removes ambiguity.

### Engineering Lesson

Multiple inheritance can be powerful, but it requires careful API design.

Before combining classes, inspect whether their member names, responsibilities and object layouts create conflicts.

---

# 9. Multilevel Inheritance

## Definition

Multilevel inheritance occurs when a class is derived from another derived class.

Inheritance forms a chain.

### Diagram

```text
           CLASS A
              |
              ▼
           CLASS B
              |
              ▼
           CLASS C
```

A is the base of B.

B is the base of C.

C indirectly inherits accessible features from A through B.

### Practical Example — Person, Employee and Manager

```cpp
#include <iostream>
#include <string>

class Person {

public:

    std::string name;

    void showName() {

        std::cout << "Name: "
                  << name << '\n';

    }

};

class Employee : public Person {

public:

    int employeeId;

    void showEmployeeId() {

        std::cout << "Employee ID: "
                  << employeeId << '\n';

    }

};

class Manager : public Employee {

public:

    std::string department;

    void showDepartment() {

        std::cout << "Department: "
                  << department << '\n';

    }

};

int main() {

    Manager m1;

    m1.name = "Rahul";

    m1.employeeId = 501;

    m1.department = "Engineering";

    m1.showName();

    m1.showEmployeeId();

    m1.showDepartment();

    return 0;

}
```

### Output

```text
Name: Rahul
Employee ID: 501
Department: Engineering
```

### Understanding

Manager inherits from Employee.

Employee inherits from Person.

Therefore, Manager can access the accessible inherited functionality from both levels.

```text
            PERSON
               |
               ▼
           EMPLOYEE
               |
               ▼
            MANAGER
```

### Practical Applications

- Employee hierarchies.
- Account specialisation.
- Device class hierarchies.
- Framework extensions.

### Engineering Warning

Deep inheritance hierarchies can become difficult to understand and maintain.

A class that depends on many levels of inherited behaviour can be harder to debug.

Keep hierarchies meaningful and reasonably simple.

---

# 10. Hierarchical Inheritance

## Definition

Hierarchical inheritance occurs when multiple derived classes inherit from the same base class.

### Diagram

```text
                BASE CLASS A
                     |
           ┌─────────┼─────────┐
           |         |         |
           ▼         ▼         ▼
       CLASS B    CLASS C    CLASS D
```

One parent, multiple children.

### Practical Example — Bank Accounts

Imagine a banking system.

Different account types share common functionality:

- Account number.
- Account holder.
- Balance.
- Account information.

But savings and current accounts have different specialised rules.

```cpp
#include <iostream>
#include <string>

class BankAccount {

protected:

    std::string accountHolder;

    double balance;

public:

    BankAccount(
        std::string holder,
        double amount
    )
        : accountHolder(holder),
          balance(amount) {

    }

    void displayBalance() const {

        std::cout << "Balance: "
                  << balance << '\n';

    }

};

class SavingsAccount : public BankAccount {

public:

    SavingsAccount(
        std::string holder,
        double amount
    )
        : BankAccount(holder, amount) {

    }

    void calculateInterest() const {

        std::cout << "Savings interest calculation\n";

    }

};

class CurrentAccount : public BankAccount {

public:

    CurrentAccount(
        std::string holder,
        double amount
    )
        : BankAccount(holder, amount) {

    }

    void businessTransaction() const {

        std::cout << "Business transaction enabled\n";

    }

};

int main() {

    SavingsAccount savings("Aman", 10000);

    CurrentAccount current("Rahul", 25000);

    savings.displayBalance();

    savings.calculateInterest();

    current.displayBalance();

    current.businessTransaction();

    return 0;

}
```

### Output

```text
Balance: 10000
Savings interest calculation
Balance: 25000
Business transaction enabled
```

### Understanding

Both account types inherit common behaviour from BankAccount.

Each derived class adds its own specialised behaviour.

```text
             BANK ACCOUNT
                   |
          ┌────────┴────────┐
          |                 |
          ▼                 ▼
     SAVINGS ACCOUNT   CURRENT ACCOUNT
          |                 |
     Interest logic    Business logic
```

### Applications

- Account management systems.
- Employee management.
- Product categorisation.
- Device families.
- GUI widget hierarchies.

### Important Design Point

A derived class should not inherit functionality that makes no conceptual sense for it.

Inheritance should represent genuine specialisation.

---

# 11. Hybrid Inheritance

## Definition

Hybrid inheritance is a combination of two or more inheritance types.

For example, multiple inheritance and multilevel inheritance can be combined.

### Diagram

```text
                CLASS A
                   |
                   |
              CLASS B
                   |
          ┌────────┴────────┐
          |                 |
          ▼                 ▼
       CLASS C           CLASS D
          |                 |
          └────────┬────────┘
                   |
                   ▼
                CLASS E
```

The exact structure of hybrid inheritance depends on the inheritance patterns being combined.

### Important

Hybrid inheritance is not one fixed structure.

It describes a combination of inheritance forms.

### Practical Example

Imagine a system where:

- A base class provides common identity.
- An intermediate class provides employee functionality.
- Two specialised classes provide technical and management capabilities.
- A final class combines those capabilities.

Such a hierarchy can represent a hybrid inheritance structure.

However, combining many inheritance paths can create complexity.

One particularly important issue is the **diamond problem**.

---

# 12. Diamond Problem in Multiple Inheritance

This is an important C++ concept.

Let's understand it slowly.

Imagine the following structure:

```text
                  A
                 / \
                /   \
               B     C
                \   /
                 \ /
                  D
```

Class B inherits from A.

Class C also inherits from A.

Class D inherits from both B and C.

Now consider what happens to the base class A.

Without virtual inheritance, D contains two separate A base-class subobjects:

- One through B.
- One through C.

### Example

```cpp
#include <iostream>

class A {

public:

    int value = 10;

};

class B : public A {
};

class C : public A {
};

class D : public B, public C {
};

int main() {

    D obj;

    // std::cout << obj.value; // Ambiguous

    std::cout << obj.B::value << '\n';

    std::cout << obj.C::value << '\n';

    return 0;

}
```

### Output

```text
10
10
```

### Why Is `obj.value` Ambiguous?

Because D contains two inherited A subobjects.

The compiler cannot determine which `value` we mean.

### Solution — Virtual Inheritance

C++ provides virtual inheritance.

It allows multiple inheritance paths to share one virtual base-class subobject.

### Syntax

```cpp
class B : virtual public A {
};

class C : virtual public A {
};
```

### Complete Example

```cpp
#include <iostream>

class A {

public:

    int value = 10;

};

class B : virtual public A {
};

class C : virtual public A {
};

class D : public B, public C {
};

int main() {

    D obj;

    std::cout << obj.value;

    return 0;

}
```

### Output

```text
10
```

### Diagram

```text
                 A
            (Virtual Base)
                 |
          ┌──────┴──────┐
          |             |
          ▼             ▼
          B             C
          |             |
          └──────┬──────┘
                 |
                 ▼
                 D
```

Both paths share one virtual A base subobject.

### Important Examination Point

Virtual inheritance is used to solve the diamond problem by ensuring that the most-derived object contains one shared virtual base-class subobject.

It does not mean that all inherited data or functions become virtual.

**Virtual inheritance and virtual functions are different C++ concepts.**

---

# 13. Access Specifiers in Inheritance

Now comes a very important topic.

Chapter 16 mein humne study kiya tha:

- Public
- Private
- Protected

Inheritance ke saath access specifiers ka behaviour samajhna zaroori hai.

C++ supports three inheritance access modes:

1. Public inheritance.
2. Protected inheritance.
3. Private inheritance.

### Syntax

```cpp
class Derived : public Base {
};

class Derived : protected Base {
};

class Derived : private Base {
};
```

Let's understand each.

---

# 14. Public Inheritance

When a class publicly inherits from another class:

- Base public members remain public in the derived class.
- Base protected members remain protected.
- Base private members cannot be accessed directly by derived-class member functions.

### Example

```cpp
class Base {

public:

    int a = 10;

protected:

    int b = 20;

private:

    int c = 30;

};

class Derived : public Base {

public:

    void display() {

        std::cout << a << '\n';

        std::cout << b << '\n';

        // std::cout << c; // Not allowed

    }

};
```

### Access Summary

| Base Member | In Derived Class |
|---|---|
| Public | Public |
| Protected | Protected |
| Private | Not directly accessible |

### Most Common Use

Public inheritance usually models an IS-A relationship.

Example:

```cpp
class Dog : public Animal {
};
```

A Dog is an Animal.

---

# 15. Protected Inheritance

When a class uses protected inheritance:

- Base public members become protected.
- Base protected members remain protected.
- Base private members are not directly accessible.

### Example

```cpp
class Base {

public:

    int a = 10;

protected:

    int b = 20;

};

class Derived : protected Base {

public:

    void display() {

        std::cout << a << '\n';

        std::cout << b << '\n';

    }

};
```

Both `a` and `b` are accessible inside Derived.

However, they are protected in Derived.

Therefore, ordinary external code cannot access them through a Derived object.

---

# 16. Private Inheritance

When a class privately inherits from another class:

- Base public members become private.
- Base protected members become private.
- Base private members remain inaccessible directly.

### Example

```cpp
class Base {

public:

    int a = 10;

protected:

    int b = 20;

};

class Derived : private Base {

public:

    void display() {

        std::cout << a << '\n';

        std::cout << b << '\n';

    }

};
```

Inside Derived, both inherited members can be accessed.

But external code cannot access them directly.

### Access Transformation Table

| Base Member | Public Inheritance | Protected Inheritance | Private Inheritance |
|---|---|---|---|
| Public | Public | Protected | Private |
| Protected | Protected | Protected | Private |
| Private | Not directly accessible | Not directly accessible | Not directly accessible |

### Remember This

Base-class private members still exist as part of the base-class subobject in a derived object.

But derived-class member functions cannot access them directly.

They must use accessible base-class member functions or another suitable interface.

---

# 17. Default Inheritance Access

One more examination-oriented concept.

The default inheritance access depends on whether we use `class` or `struct`.

### With Class

```cpp
class Derived : Base {
};
```

Default inheritance is private.

### With Struct

```cpp
struct Derived : Base {
};
```

Default inheritance is public.

### Quick Comparison

| Declaration | Default Inheritance |
|---|---|
| `class Derived : Base` | Private |
| `struct Derived : Base` | Public |

### Recommendation

Explicitly write the inheritance mode.

It improves readability and prevents confusion.

---

# 18. Constructors and Destructors in Inheritance

Ab ek very important practical concept.

Imagine a derived class inherits from a base class.

When an object of the derived class is created, which constructor runs first?

Base or Derived?

**Base constructor runs first.**

And during destruction?

**Derived destructor runs first, followed by the base destructor.**

### Construction Order

```text
       BASE CONSTRUCTOR
               |
               ▼
      DERIVED CONSTRUCTOR
```

### Destruction Order

```text
      DERIVED DESTRUCTOR
               |
               ▼
        BASE DESTRUCTOR
```

### Example

```cpp
#include <iostream>

class Base {

public:

    Base() {

        std::cout << "Base Constructor\n";

    }

    ~Base() {

        std::cout << "Base Destructor\n";

    }

};

class Derived : public Base {

public:

    Derived() {

        std::cout << "Derived Constructor\n";

    }

    ~Derived() {

        std::cout << "Derived Destructor\n";

    }

};

int main() {

    Derived obj;

    return 0;

}
```

### Output

```text
Base Constructor
Derived Constructor
Derived Destructor
Base Destructor
```

### Why?

The base-class subobject must be constructed before the derived-class portion can be constructed.

During destruction, the derived portion is destroyed first, followed by its base subobject.

### Practical Importance

This matters when:

- Base classes acquire resources.
- Derived classes depend on base state.
- Constructors initialise inherited objects.
- Destructors release resources.

---

# 19. Parameterised Base-Class Constructors

Suppose the base class has a parameterised constructor.

How does the derived class initialise it?

Using the member initialiser list.

### Example

```cpp
#include <iostream>

class Person {

protected:

    std::string name;

public:

    Person(const std::string& n)
        : name(n) {

        std::cout << "Person Constructor\n";

    }

};

class Student : public Person {

private:

    int rollNumber;

public:

    Student(
        const std::string& n,
        int roll
    )
        : Person(n),
          rollNumber(roll) {

        std::cout << "Student Constructor\n";

    }

    void display() const {

        std::cout << name << '\n';

        std::cout << rollNumber << '\n';

    }

};

int main() {

    Student s1("Aman", 101);

    s1.display();

    return 0;

}
```

### Output

```text
Person Constructor
Student Constructor
Aman
101
```

### Important Syntax

```cpp
Student(...)
    : Person(n),
      rollNumber(roll)
```

Here:

- `Person(n)` initialises the base-class subobject.
- `rollNumber(roll)` initialises the derived-class member.

### Engineering Rule

Initialise the base class through the derived class's member initialiser list.

Do not attempt to initialise the base class by assigning to its private data from the derived constructor body.

---

# 20. Method Overriding — Introduction

Inheritance allows a derived class to provide its own implementation of an inherited virtual function.

This is called function overriding.

Let's introduce it here; polymorphism will be covered deeply in Chapter 20.

### Example

```cpp
#include <iostream>

class Animal {

public:

    virtual void sound() const {

        std::cout << "Animal sound\n";

    }

    virtual ~Animal() = default;

};

class Dog : public Animal {

public:

    void sound() const override {

        std::cout << "Dog barks\n";

    }

};

int main() {

    Dog d1;

    d1.sound();

    return 0;

}
```

### Output

```text
Dog barks
```

### Important Terms

`virtual`:

Enables dynamic dispatch for the function.

`override`:

Tells the compiler that the derived function is intended to override a virtual base-class function.

### Important Distinction

Not every function with the same name in a derived class is an override.

For runtime polymorphic overriding, the base-class function must be virtual and the derived declaration must match the required signature.

---

# 21. Inheritance vs Composition

Yaar, this is where we start thinking like software engineers instead of just writing syntax. 🧠

Suppose we are designing a Car class.

A Car uses an Engine.

Should Car inherit Engine?

No.

A Car HAS-A Engine.

### Composition Example

```cpp
#include <iostream>

class Engine {

public:

    void start() {

        std::cout << "Engine started\n";

    }

};

class Car {

private:

    Engine engine;

public:

    void startCar() {

        engine.start();

        std::cout << "Car is ready\n";

    }

};

int main() {

    Car car;

    car.startCar();

    return 0;

}
```

### Output

```text
Engine started
Car is ready
```

### Inheritance Example

```cpp
class Vehicle {
};

class Car : public Vehicle {
};
```

Car IS-A Vehicle.

### Comparison

| Inheritance | Composition |
|---|---|
| Represents IS-A | Represents HAS-A |
| Derived class inherits behaviour | Class contains or uses another object |
| Creates an inheritance relationship | Creates a containment/usage relationship |
| Can support polymorphism | Can combine independent components |
| Can create tight coupling | Often provides more flexible component design |

### Engineering Principle

Prefer composition when an object is built from other objects.

Use inheritance when the relationship genuinely represents specialisation.

---

# 22. Industry Reality Check — Device Driver Architecture

Let's simulate a hypothetical engineering problem. 🏢

### Scenario

Imagine you are developing a device management framework.

Your system supports:

- Keyboard devices.
- Mouse devices.
- Touchscreen devices.

All devices have common requirements:

- Initialise.
- Shut down.
- Report device identity.

But each device has different input behaviour.

### Initial Design Problem

A beginner might write completely separate classes with duplicated initialisation and shutdown logic.

This creates maintenance problems.

### Possible Design

Create a common base class:

```cpp
class InputDevice {

public:

    void initialise() {

        // Shared initialisation logic

    }

    void shutdown() {

        // Shared shutdown logic

    }

};
```

Then derive specialised classes:

```cpp
class Keyboard : public InputDevice {

public:

    void readKeys() {

        // Keyboard-specific logic

    }

};

class Mouse : public InputDevice {

public:

    void readMovement() {

        // Mouse-specific logic

    }

};

class Touchscreen : public InputDevice {

public:

    void readTouch() {

        // Touchscreen-specific logic

    }

};
```

### Benefits

- Shared functionality is centralised.
- Specialised behaviour remains separate.
- Common code is easier to maintain.
- New device types can extend the design.

### Root-Cause Analysis

The original problem was duplicated common functionality.

The new design introduces a common abstraction.

### But There Is a Trade-Off

Not every device necessarily has identical lifecycle requirements.

A poorly designed base class may force derived classes to implement meaningless operations.

An excessively deep hierarchy may make behaviour difficult to trace.

### Better Engineering Approach

1. Identify genuinely shared behaviour.
2. Identify specialised behaviour.
3. Verify the IS-A relationship.
4. Use virtual functions when runtime polymorphism is required.
5. Prefer composition for independent capabilities.
6. Test base and derived behaviour.
7. Review ownership and destructor design.

### Testing Strategy

Test:

- Base-class initialisation.
- Derived-class initialisation.
- Construction and destruction order.
- Access restrictions.
- Correct method resolution.
- Resource cleanup.
- Invalid or unsupported operations.

### Career Connection

Inheritance is useful for understanding many object-oriented frameworks and APIs.

In Android and native systems development, you will encounter class hierarchies, interfaces, framework abstractions and specialised components.

But real-world architecture also uses composition, delegation and interfaces extensively.

The skill is knowing which relationship best represents the problem.

---

# 23. Common Beginner Mistakes

Let's clear these before they become habits. 😂

### Mistake 1 — Confusing IS-A and HAS-A

Incorrect:

Car inherits Engine.

Correct:

Car contains or uses Engine.

### Mistake 2 — Thinking Private Members Are Not Inherited

Private base-class members form part of the base-class subobject.

However, derived-class member functions cannot access them directly.

### Mistake 3 — Confusing Inheritance Types

Remember:

- Single: One base, one derived.
- Multiple: Multiple bases, one derived.
- Multilevel: Inheritance chain.
- Hierarchical: One base, multiple derived.
- Hybrid: Combination of inheritance structures.

### Mistake 4 — Ignoring Ambiguity

Multiple inheritance can introduce ambiguous member names.

Use qualified names or redesign the interfaces where appropriate.

### Mistake 5 — Confusing Virtual Inheritance and Virtual Functions

Virtual inheritance solves the shared-base-subobject diamond problem.

Virtual functions support dynamic dispatch.

They are different concepts.

### Mistake 6 — Ignoring Constructor Order

Base constructors execute before derived constructors.

Destruction occurs in reverse order.

### Mistake 7 — Using Inheritance Only for Code Reuse

A meaningful class relationship matters more than simply reducing duplicate lines.

### Mistake 8 — Making Every Member Protected

Protected access should be intentional.

Prefer private state with carefully designed interfaces unless derived classes genuinely require direct access.

---

# 24. Practical Laboratory — Build Your Engineering Mind

Ab theory se practical problems ki taraf chalte hain. 🔥

## 🟢 Level 1 — Beginner

### Lab 01: Person and Student

Create Person as a base class and Student as a derived class.

### Lab 02: Animal Hierarchy

Create Animal and derive Dog, Cat and Cow.

### Lab 03: Vehicle and Car

Implement single inheritance.

### Lab 04: Employee and Manager

Implement multilevel inheritance.

### Lab 05: Bank Account Types

Implement hierarchical inheritance.

---

## 🟡 Level 2 — Intermediate

### Lab 06: Multiple Inheritance

Create a SmartPhone class that inherits Camera and Internet functionality.

### Lab 07: Ambiguity Resolution

Create two parent classes with the same function name.

Resolve ambiguity using the scope resolution operator.

### Lab 08: Access Modes

Demonstrate public, protected and private inheritance.

### Lab 09: Constructor Order

Print construction and destruction sequences.

### Lab 10: Diamond Problem

Create a diamond inheritance hierarchy.

Solve it using virtual inheritance.

---

## 🔴 Level 3 — Applied Engineering

### Lab 11: University Management System

Create:

- Person.
- Student.
- Teacher.
- ResearchScholar.

Design the hierarchy carefully.

### Lab 12: Device Management System

Create a base Device class and specialised device classes.

### Lab 13: Banking Architecture

Create Account, SavingsAccount and CurrentAccount.

### Lab 14: Game Character System

Create a Character hierarchy with specialised player and enemy classes.

### Lab 15: Design Review

Given a collection of classes, decide whether each relationship should use inheritance or composition.

Explain your reasoning.

---

# 25. Mini Project — Vehicle Management System

Now let's combine multiple inheritance concepts into one practical project.

### Requirements

Create a vehicle management program with:

- Common Vehicle properties.
- Car-specific functionality.
- Bike-specific functionality.
- Truck-specific functionality.
- Constructor initialisation.
- Inherited display behaviour.

### Implementation

```cpp
#include <iostream>
#include <string>

class Vehicle {

protected:

    std::string brand;

    int speed;

public:

    Vehicle(
        const std::string& b,
        int s
    )
        : brand(b),
          speed(s) {

    }

    void displayVehicle() const {

        std::cout << "Brand: "
                  << brand << '\n';

        std::cout << "Speed: "
                  << speed << " km/h\n";

    }

};

class Car : public Vehicle {

private:

    int doors;

public:

    Car(
        const std::string& b,
        int s,
        int d
    )
        : Vehicle(b, s),
          doors(d) {

    }

    void displayCar() const {

        displayVehicle();

        std::cout << "Doors: "
                  << doors << '\n';

    }

};

class Bike : public Vehicle {

private:

    int engineCC;

public:

    Bike(
        const std::string& b,
        int s,
        int cc
    )
        : Vehicle(b, s),
          engineCC(cc) {

    }

    void displayBike() const {

        displayVehicle();

        std::cout << "Engine: "
                  << engineCC << " CC\n";

    }

};

class Truck : public Vehicle {

private:

    int loadCapacity;

public:

    Truck(
        const std::string& b,
        int s,
        int capacity
    )
        : Vehicle(b, s),
          loadCapacity(capacity) {

    }

    void displayTruck() const {

        displayVehicle();

        std::cout << "Load Capacity: "
                  << loadCapacity << " tons\n";

    }

};

int main() {

    Car car("Toyota", 180, 4);

    Bike bike("Yamaha", 120, 150);

    Truck truck("Volvo", 100, 20);

    std::cout << "\n--- CAR ---\n";

    car.displayCar();

    std::cout << "\n--- BIKE ---\n";

    bike.displayBike();

    std::cout << "\n--- TRUCK ---\n";

    truck.displayTruck();

    return 0;

}
```

### Expected Output

```text
--- CAR ---
Brand: Toyota
Speed: 180 km/h
Doors: 4

--- BIKE ---
Brand: Yamaha
Speed: 120 km/h
Engine: 150 CC

--- TRUCK ---
Brand: Volvo
Speed: 100 km/h
Load Capacity: 20 tons
```

### What Did We Build?

One common base class.

Three specialised derived classes.

Common functionality is reused, and specialised properties remain in their respective classes.

### Further Improvements

A production-quality version could include:

- Input validation.
- Private state with suitable accessors.
- Virtual functions.
- Runtime polymorphism.
- Unit tests.
- Persistent vehicle records.
- Error handling.

We will build toward these concepts in upcoming chapters.

---

# 26. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define inheritance.
2. What is a base class?
3. What is a derived class?
4. Explain the IS-A relationship.
5. List the types of inheritance.
6. Define single inheritance.
7. Define multiple inheritance.
8. Define multilevel inheritance.
9. Define hierarchical inheritance.
10. Define hybrid inheritance.
11. What is ambiguity in multiple inheritance?
12. What is virtual inheritance?
13. What is the diamond problem?
14. What is the difference between public and private inheritance?
15. What is the order of constructor execution in inheritance?

## Important Long Questions

1. Explain inheritance with syntax and example.
2. Explain all five types of inheritance with diagrams.
3. Explain multiple inheritance with a C++ program.
4. Explain multilevel inheritance with a suitable example.
5. Explain hierarchical inheritance.
6. Explain hybrid inheritance with a diagram.
7. Explain the diamond problem and its solution.
8. Differentiate between public, protected and private inheritance.
9. Explain constructor and destructor execution in inheritance.
10. Explain inheritance versus composition.

## Important Programming Questions

- Write a program demonstrating single inheritance.
- Write a program demonstrating multiple inheritance.
- Write a program demonstrating multilevel inheritance.
- Write a program demonstrating hierarchical inheritance.
- Demonstrate ambiguity in multiple inheritance.
- Solve the diamond problem using virtual inheritance.
- Demonstrate public, protected and private inheritance.
- Demonstrate constructor and destructor execution order.

### AKTU Answer-Writing Strategy

For an inheritance question, follow this structure:

1. Definition.
2. Explanation.
3. Syntax.
4. Diagram.
5. Program.
6. Output.
7. Applications.

**Important:** Diagrams matter. Draw inheritance relationships clearly and label base and derived classes.

---

# 27. GATE-Oriented Conceptual Questions 🧠

### Q1. What is inheritance?

A mechanism through which a derived class acquires accessible members and behaviours from a base class.

### Q2. How many base classes can a class inherit from in C++?

C++ allows multiple direct base classes.

### Q3. What is multiple inheritance?

A class inherits from more than one base class.

### Q4. What is multilevel inheritance?

A derived class becomes the base class of another derived class.

### Q5. What is hierarchical inheritance?

Multiple derived classes inherit from one common base class.

### Q6. What is the diamond problem?

Ambiguity caused by multiple inheritance paths to the same base class, potentially producing multiple base-class subobjects.

### Q7. How does virtual inheritance help?

It allows a most-derived object to contain one shared virtual base-class subobject for the relevant inheritance hierarchy.

### Q8. Which constructor executes first?

The virtual base-class constructors, followed by non-virtual direct base classes in declaration order, then members in declaration order, and finally the derived constructor body.

For simple non-virtual single inheritance, the base constructor runs before the derived constructor.

### Q9. Which destructor executes first?

The derived destructor body executes before destruction of its members and base subobjects.

### Q10. Does private inheritance mean private base members become accessible?

No. Base private members remain inaccessible directly.

### Q11. Is inheritance always better than composition?

No. The choice depends on the actual relationship and design requirements.

### Q12. What does public inheritance usually represent?

An IS-A relationship.

---

# 28. Interview Questions 💼

**Q1. Why is inheritance useful?**

It supports specialisation, reuse and class hierarchies.

**Q2. What is the difference between multiple and multilevel inheritance?**

Multiple inheritance has multiple direct base classes; multilevel inheritance forms a chain of inheritance.

**Q3. What is the diamond problem?**

It occurs when multiple inheritance paths lead to the same base class.

**Q4. What is virtual inheritance?**

A mechanism that allows shared virtual base-class subobjects in multiple inheritance hierarchies.

**Q5. Can constructors be inherited?**

C++ supports inherited constructors through a using-declaration, but construction of the base-class subobject still follows normal base construction rules.

**Q6. Are constructors virtual?**

No. Constructors cannot be virtual.

**Q7. Can destructors be virtual?**

Yes. A virtual destructor is important when objects may be deleted through a base-class pointer.

**Q8. What is the difference between overriding and overloading?**

Overriding replaces an inherited virtual function implementation in a derived class. Overloading defines multiple functions with the same name but different parameter lists.

**Q9. What is the difference between inheritance and composition?**

Inheritance represents specialisation; composition represents a class containing or using other objects.

**Q10. Why should deep inheritance hierarchies be avoided when unnecessary?**

They increase coupling and make behaviour harder to trace and maintain.

---

# 29. Chapter Completion Checklist 🏆

Before moving to Chapter 20, verify that you can:

- [ ] Define inheritance.
- [ ] Explain base and derived classes.
- [ ] Write basic inheritance syntax.
- [ ] Explain IS-A relationships.
- [ ] Differentiate IS-A and HAS-A.
- [ ] Implement single inheritance.
- [ ] Implement multiple inheritance.
- [ ] Resolve ambiguity using scope resolution.
- [ ] Implement multilevel inheritance.
- [ ] Implement hierarchical inheritance.
- [ ] Explain hybrid inheritance.
- [ ] Explain the diamond problem.
- [ ] Solve it using virtual inheritance.
- [ ] Explain public inheritance.
- [ ] Explain protected inheritance.
- [ ] Explain private inheritance.
- [ ] Understand default inheritance access.
- [ ] Explain constructor execution order.
- [ ] Explain destructor execution order.
- [ ] Initialise base classes through member initialiser lists.
- [ ] Understand method overriding.
- [ ] Compare inheritance and composition.
- [ ] Build a practical inheritance-based system.

---

# ❤️ 30. Final Takeaway — Think in Relationships, Not Just Classes

Yaar, ek important baat yaad rakhna. ❤️

Inheritance ka purpose sirf ek class ka code doosri class mein reuse karna nahi hai.

Its deeper purpose is to model relationships between types.

Aaj tumne seekha:

```text
             INHERITANCE
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
    REUSE     EXTENSION   HIERARCHY
       |          |          |
       └──────────┼──────────┘
                  |
                  ▼
          OBJECT-ORIENTED
             DESIGN
```

### Seven Golden Rules

1. Base class provides common functionality.
2. Derived class specialises or extends the base class.
3. Public inheritance generally models IS-A.
4. Multiple inheritance can introduce ambiguity.
5. Virtual inheritance addresses shared-base diamond problems.
6. Base constructors execute before derived constructors.
7. Composition is often better when the relationship is HAS-A.

### Your Engineering Mindset Upgrade 🧠

Earlier, you might have looked at a problem and thought:

"Kitni classes banani hain?"

Now start asking:

- Which objects have common properties?
- Which behaviours are genuinely shared?
- Is this an IS-A or HAS-A relationship?
- Should I use inheritance or composition?
- Can this hierarchy become unnecessarily complicated?
- What happens during object construction and destruction?

These questions are the beginning of proper software design.

**Programming skill grows when you stop thinking only about writing code and start thinking about designing systems.** 🚀

---

# 🚀 NEXT CHAPTER

# Chapter 20 — Polymorphism, Function Overriding & Virtual Functions

Next chapter mein hum ek extremely powerful concept unlock karenge.

Imagine:

```text
             ANIMAL
                |
        ┌───────┼───────┐
        |       |       |
        ▼       ▼       ▼
       DOG     CAT     COW
        |       |       |
        ▼       ▼       ▼
      Bark    Meow     Moo
```

Ek common interface se different objects kaise different behaviours perform karte hain?

We will explore:

- What is polymorphism?
- Compile-time polymorphism.
- Runtime polymorphism.
- Function overloading.
- Function overriding.
- Virtual functions.
- Dynamic binding.
- Base-class pointers.
- Virtual destructors.
- Pure virtual functions introduction.
- Practical payment and device systems.
- Industry Reality Check.

**Next milestone: Understanding How One Interface Can Represent Many Behaviours!** 😎🔥
