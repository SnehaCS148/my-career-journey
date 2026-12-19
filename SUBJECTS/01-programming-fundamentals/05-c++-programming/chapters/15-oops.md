# 🏗️ Chapter 15 — Introduction to Object-Oriented Programming (OOP)

> From Procedural Programming to Object-Oriented Design — Understanding How Real-World Systems Are Modelled in C++ 💻

---

# 🎯 1. Welcome to Object-Oriented Programming!

Hey programmer! 👋

Ek chhota sa thought experiment karte hain.

Imagine tumhe ek **Bank Management System** develop karna hai.

System mein thousands of bank accounts ho sakte hain.

Har account ke paas:

- Account Number
- Account Holder Name
- Balance
- Account Type

Aur har account par kuch operations perform kiye ja sakte hain:

- Deposit Money
- Withdraw Money
- Check Balance
- Transfer Money

Ab ek important question:

Kya account ka data aur us account ke operations ko logically ek saath organise karna better nahi hoga?

Bilkul!

Yahi thinking Object-Oriented Programming ki foundation hai. 🔥

## What Is Object-Oriented Programming?

**Object-Oriented Programming (OOP) is a programming paradigm that organises software around objects, which combine data and associated behaviour.**

Simple language mein:

OOP ek programming approach hai jisme hum software ko objects ke form mein design karte hain.

An object represents an entity and can contain:

1. **Data (State):** Object ki properties ya information.
2. **Behaviour:** Operations jo object perform kar sakta hai.

### Example: Bank Account

```text
             BANK ACCOUNT
          ┌─────────────────────┐
          │       DATA          │
          │                     │
          │ Account Number      │
          │ Account Holder      │
          │ Balance             │
          │                     │
          ├─────────────────────┤
          │     BEHAVIOUR       │
          │                     │
          │ deposit()           │
          │ withdraw()          │
          │ checkBalance()      │
          │ transfer()          │
          └─────────────────────┘
```

Dekha?

Data aur related behaviour ek logical unit mein organise hain.

### Learning Outcomes 🎓

Chapter complete karne ke baad tum:

- Procedural aur OOP approaches differentiate kar paoge.
- OOP ki necessity explain kar paoge.
- Classes aur objects understand kar paoge.
- Object state, behaviour aur identity identify kar paoge.
- Encapsulation ka purpose samajh paoge.
- Abstraction, inheritance aur polymorphism ka foundation understand kar paoge.
- C++ mein basic classes aur objects implement kar paoge.
- Real-world problems ko object-oriented models mein convert kar paoge.

---

# 2. Why Do We Need OOP?

Pehle ek problem samajhte hain.

Imagine ek college application mein students ka data manage karna hai.

Har student ke paas:

- Name
- Roll Number
- Marks

Aur operations:

- Display Details
- Update Marks
- Calculate Percentage

## Procedural Approach

Procedural programming mein program primarily functions aur procedures ke around organise hota hai.

Example:

```cpp
#include <iostream>

int rollNumber = 101;

float marks = 85.5f;

void displayStudent() {

    std::cout << rollNumber << '\n';

    std::cout << marks << '\n';

}

void updateMarks(float newMarks) {

    marks = newMarks;

}

int main() {

    displayStudent();

    updateMarks(95.0f);

    displayStudent();

    return 0;
}
```

Ye program small scale par kaam karta hai.

Lekin imagine karo:

- 10 students.
- 100 students.
- 10,000 students.
- Multiple users updating records.
- Different operations on each student.

Aise system mein separate variables aur functions ko manage karna difficult ho sakta hai.

Global variables ka uncontrolled use data consistency aur maintenance problems create kar sakta hai.

## Object-Oriented Approach

OOP mein hum Student ko ek logical entity ke roop mein model kar sakte hain.

```text
             STUDENT SYSTEM
                   |
         ┌─────────┼─────────┐
         |         |         |
         ▼         ▼         ▼
      Student1  Student2  Student3
         |         |         |
      Data +    Data +    Data +
      Methods   Methods   Methods
```

Har object apna state maintain karta hai.

### Why OOP Exists

OOP software design mein kuch important challenges address karne mein help karta hai:

1. **Modularity:** Software ko logical components mein divide karna.
2. **Encapsulation:** Data aur related operations ko ek unit mein organise karna.
3. **Abstraction:** Unnecessary implementation details hide karna.
4. **Reusability:** Existing types ko extend aur reuse karna.
5. **Maintainability:** Large systems ko manage karna easier banana.
6. **Extensibility:** New functionality add karna without unnecessarily disturbing existing components.

### Industry Reality

Large software systems mein hundreds ya thousands of types ho sakte hain.

Android applications, desktop software, games, simulation systems aur enterprise applications mein object-oriented design commonly use hota hai.

Lekin ek important engineering truth:

**OOP har problem ka best solution nahi hai.**

Some systems procedural, functional, data-oriented ya hybrid approaches se better solve hote hain.

Professional engineers problem ke according programming paradigm select karte hain.

---

# 3. Procedural Programming vs Object-Oriented Programming

Ab dono approaches ko compare karte hain.

## Procedural Programming

Procedural programming mein emphasis hota hai:

- Functions.
- Procedures.
- Sequential instructions.
- Data processing.

Example:

```cpp
#include <iostream>

void deposit(float& balance, float amount) {

    balance += amount;

}

int main() {

    float balance = 5000;

    deposit(balance, 1000);

    std::cout << balance;

    return 0;
}
```

Yahan function directly balance variable ko modify kar raha hai.

## Object-Oriented Programming

OOP mein data aur related behaviour ko class ke through organise kiya ja sakta hai.

```cpp
#include <iostream>

class BankAccount {

public:

    float balance = 5000;

    void deposit(float amount) {

        balance += amount;

    }

};

int main() {

    BankAccount account;

    account.deposit(1000);

    std::cout << account.balance;

    return 0;
}
```

Yahan `BankAccount` ek type hai aur `account` us type ka object hai.

## Comparison Table

| Feature | Procedural Programming | Object-Oriented Programming |
|---|---|---|
| Primary organisation | Functions | Objects and classes |
| Main focus | Procedures and operations | State and behaviour |
| Data organisation | Often separate from functions | Grouped with associated behaviour |
| Reusability | Functions and modules | Classes, composition and inheritance |
| Data protection | Depends on program design | Encapsulation and access control |
| Large system design | Possible, with modular techniques | Object-based modelling is one option |
| Examples | C-style procedural programs | C++ OOP applications |

### Important Clarification

Procedural programming is not automatically bad.

C, C++ and many other languages support multiple programming styles.

C++ is a multi-paradigm language.

It supports procedural, object-oriented and generic programming.

---

# 4. Understanding Classes

Ab OOP ka most important building block samajhte hain.

## Definition

**A class is a user-defined type that defines the data members and member functions that its objects can have.**

Simple language:

Class ek blueprint ya design hoti hai jiske according objects create kiye jaate hain.

### Real-World Analogy

Imagine ek house ka architectural blueprint.

Blueprint define karta hai:

- Rooms.
- Doors.
- Windows.
- Dimensions.
- Layout.

Lekin blueprint khud actual house nahi hota.

Us blueprint se multiple houses construct kiye ja sakte hain.

Similarly:

- Class = Blueprint.
- Object = Actual instance created from that blueprint.

### Visual Representation

```text
               CLASS: CAR
          ┌────────────────────┐
          │    DATA MEMBERS    │
          │                    │
          │ brand              │
          │ speed              │
          │ fuelLevel          │
          │                    │
          ├────────────────────┤
          │  MEMBER FUNCTIONS  │
          │                    │
          │ start()            │
          │ accelerate()       │
          │ brake()            │
          │ stop()             │
          └────────────────────┘
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        Car1      Car2      Car3
```

One class can be used to create multiple objects.

## Syntax of a Class

```cpp
class ClassName {

    // Data members

    // Member functions

};
```

Notice:

- `class` is the keyword.
- `ClassName` is the class identifier.
- Class body contains members.
- Semicolon after the closing brace is mandatory.

### First C++ Class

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

Congratulations! 🎉

Tumne apni first C++ class create kar li.

Ab code ko samajhte hain.

### Class Declaration

```cpp
class Student {
```

Humne `Student` naam ki class define ki.

### Access Specifier

```cpp
public:
```

Iske baad declared members public hain.

Inhe class ke bahar accessible banaya gaya hai.

### Data Members

```cpp
int rollNumber;

float marks;
```

Ye class ke data members hain.

### Member Function

```cpp
void display() {

    std::cout << rollNumber;

}
```

Ye class ka member function hai.

It can directly access the class's accessible members through the current object.

### Object Creation

```cpp
Student s1;
```

Yahan `s1` ek object hai.

### Member Access

```cpp
s1.rollNumber = 101;
```

Dot operator se object ke public member ko access kiya gaya.

---

# 5. Understanding Objects

Ab class samajh aa gayi.

Lekin actual programming mein objects kaise behave karte hain?

## Definition

**An object is an instance of a class.**

Class define karti hai object ka structure aur behaviour.

Object actual instance hota hai jiska apna state hota hai.

### Example

```cpp
class Student {

public:

    int rollNumber;

    float marks;

};
```

Objects:

```cpp
Student s1;

Student s2;

Student s3;
```

Yahan three separate objects create hue.

### Memory and Object Representation

Conceptually:

```text
             Student CLASS
        ┌─────────────────────┐
        │ int rollNumber      │
        │ float marks         │
        └─────────────────────┘
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
    OBJECT 1   OBJECT 2   OBJECT 3

      s1         s2         s3
   ┌───────┐  ┌───────┐  ┌───────┐
   │ 101   │  │ 102   │  │ 103   │
   │ 85.5  │  │ 92.0  │  │ 78.0  │
   └───────┘  └───────┘  └───────┘
```

Each object has its own non-static data members.

### Complete Example

```cpp
#include <iostream>

class Student {

public:

    int rollNumber;

    float marks;

};

int main() {

    Student s1;

    Student s2;

    s1.rollNumber = 101;

    s1.marks = 85.5f;

    s2.rollNumber = 102;

    s2.marks = 92.0f;

    std::cout << "Student 1: "
              << s1.rollNumber << " "
              << s1.marks << '\n';

    std::cout << "Student 2: "
              << s2.rollNumber << " "
              << s2.marks << '\n';

    return 0;
}
```

Output:

```text
Student 1: 101 85.5
Student 2: 102 92
```

### Important Concept

Changing `s1.marks` does not automatically change `s2.marks`.

They are separate objects with separate non-static data members.

This is called independent object state.

---

# 6. State, Behaviour and Identity

An object can be understood through three important concepts.

## 6.1 State

State means the current data or condition of an object.

Example:

```cpp
class Car {

public:

    int speed = 0;

    int fuelLevel = 100;

};
```

For an object:

```cpp
Car car1;
```

Its state includes:

```text
speed = 0
fuelLevel = 100
```

After acceleration or fuel consumption, its state may change.

## 6.2 Behaviour

Behaviour describes what an object can do.

Example:

```cpp
class Car {

public:

    int speed = 0;

    void accelerate() {

        speed += 10;

    }

    void brake() {

        speed -= 10;

    }

};
```

The methods `accelerate()` and `brake()` represent behaviour.

## 6.3 Identity

Identity distinguishes one object from another.

Example:

```cpp
Car car1;

Car car2;
```

Both objects belong to the same class.

But they are separate objects.

Even if their current data values are identical, they remain distinct objects.

### Summary

| Concept | Meaning | Example |
|---|---|---|
| State | Current data | Speed = 60 |
| Behaviour | Available operations | accelerate() |
| Identity | Individual object distinction | car1 vs car2 |

### Mind-Building Exercise

Think about a smartphone.

Identify:

- State: Battery percentage, volume, network status.
- Behaviour: Call, lock, unlock, increase volume.
- Identity: Device serial number or another unique device identifier.

This is object-oriented thinking.

---

# 7. Access Specifiers in C++

Now comes an important concept.

Should every piece of data inside a class be accessible from everywhere?

Imagine a bank account.

If anyone can directly write:

```cpp
account.balance = -500000;
```

then the application can enter an invalid state.

We need access control.

C++ provides three main access specifiers.

## 7.1 Public

Members declared under `public` can be accessed from outside the class through an object, subject to other language rules.

```cpp
class Student {

public:

    int rollNumber;

};
```

Usage:

```cpp
Student s1;

s1.rollNumber = 101;
```

## 7.2 Private

Members declared under `private` are accessible to the class's member functions and its friends, but not directly from unrelated external code.

```cpp
class Student {

private:

    int marks;

};
```

This is invalid:

```cpp
Student s1;

s1.marks = 90;
```

Because `marks` is private.

## 7.3 Protected

Protected members are accessible within the class, its friends and derived classes, subject to inheritance rules.

We will understand this properly in the inheritance section.

### Comparison

| Access Specifier | Inside Class | Outside Class | Derived Class |
|---|---|---|---|
| Public | Yes | Yes | Yes |
| Private | Yes | No | No direct access |
| Protected | Yes | No | Yes |

### Default Access

An important examination point:

- `class` members are private by default.
- `struct` members are public by default.

Example:

```cpp
class Student {

    int marks;

};
```

Here, `marks` is private.

Whereas:

```cpp
struct Student {

    int marks;

};
```

Here, `marks` is public.

---

# 8. Encapsulation — Protecting Object Data

Now we can understand one of the four major OOP principles.

## Definition

**Encapsulation is the bundling of data and associated operations within a class, together with controlled access to its internal state.**

Simple language:

Encapsulation ka matlab hai data aur usse related functions ko class mein organise karna aur access ko control karna.

### Real-World Example: ATM

Imagine ATM machine.

You can:

- Deposit money.
- Withdraw money.
- Check balance.

But you cannot directly open its internal banking database and modify account balances.

You interact through controlled operations.

Similarly, a class can expose public functions while keeping internal data private.

### Without Encapsulation

```cpp
class BankAccount {

public:

    double balance;

};

int main() {

    BankAccount account;

    account.balance = -5000;

}
```

Problem:

External code can assign an invalid balance.

### With Encapsulation

```cpp
#include <iostream>

class BankAccount {

private:

    double balance = 0.0;

public:

    void deposit(double amount) {

        if (amount > 0) {

            balance += amount;

        }

    }

    void displayBalance() const {

        std::cout << "Balance: "
                  << balance << '\n';

    }

};

int main() {

    BankAccount account;

    account.deposit(5000);

    account.displayBalance();

    return 0;
}
```

Output:

```text
Balance: 5000
```

Now external code cannot directly modify `balance`.

It must use the public interface.

### What Did We Achieve?

1. Internal data is private.
2. Public functions control modifications.
3. Validation rules can be implemented.
4. Object state becomes easier to protect.
5. Internal implementation can change without necessarily changing the public interface.

### Important Engineering Insight

Encapsulation does not automatically guarantee correctness.

The class must still implement proper validation and business rules.

For example, a banking system also needs transaction consistency, authentication, concurrency control and persistent storage.

A beginner class is only a small model of those larger engineering requirements.

---

# 9. Getters and Setters

A common technique for controlled member access is using getter and setter functions.

### Getter

A getter provides read access to a private member.

### Setter

A setter provides controlled modification of a private member.

Example:

```cpp
#include <iostream>

class Student {

private:

    float marks = 0.0f;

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

### Why Use a Setter?

Consider:

```cpp
s1.setMarks(150);
```

The setter rejects the invalid value.

Without validation, the object could store an impossible academic percentage.

### Why Is Getter Const?

```cpp
float getMarks() const
```

The trailing `const` indicates that this member function does not modify the object's non-mutable state.

### Important Design Lesson

Not every private member needs both a getter and a setter.

Sometimes data should be readable but not freely modifiable.

Sometimes a public operation is better than exposing a raw setter.

For example:

```cpp
account.deposit(1000);
```

is often a better interface than:

```cpp
account.setBalance(5000);
```

Because depositing money is a meaningful business operation, while directly setting a balance may violate business rules.

---

# 10. Abstraction — Showing What Matters

Now imagine driving a car.

You use:

- Steering wheel.
- Accelerator.
- Brake.
- Gear controls.

You don't need to understand every internal engine mechanism to drive.

The complex implementation is hidden behind a simpler interface.

This is the idea of abstraction.

## Definition

**Abstraction is the process of exposing essential features while hiding unnecessary implementation details.**

Simple language:

User ko batana ki operation kaise use karna hai, without forcing them to understand every internal detail.

### Example

```cpp
class CoffeeMachine {

public:

    void makeCoffee() {

        heatWater();

        grindBeans();

        brewCoffee();

    }

private:

    void heatWater() {

        // Internal heating logic

    }

    void grindBeans() {

        // Internal grinding logic

    }

    void brewCoffee() {

        // Internal brewing logic

    }

};
```

External code:

```cpp
CoffeeMachine machine;

machine.makeCoffee();
```

The user interacts with one public operation.

The internal steps remain hidden.

### Encapsulation vs Abstraction

| Encapsulation | Abstraction |
|---|---|
| Organises data and behaviour with controlled access | Exposes essential features and hides unnecessary details |
| Focuses on access and internal state management | Focuses on interface and complexity reduction |
| Uses classes and access control | Uses interfaces, public operations and implementation hiding |
| Example: Private balance | Example: deposit() hides transaction implementation |

### Important

Encapsulation and abstraction are related, but they are not identical.

Encapsulation helps implement abstraction, but abstraction is a broader design concept.

---

# 11. Inheritance — Reusing and Extending Existing Types

Imagine a software application has:

- Car.
- Bike.
- Truck.

All are vehicles.

They share some common properties:

- Speed.
- Brand.
- Registration Number.

They also have specialised features.

Instead of independently repeating every common property, we can model a general Vehicle type and specialised types derived from it.

This is inheritance.

## Definition

**Inheritance is an OOP mechanism through which a class can derive from another class and reuse or extend its accessible members and behaviour.**

### Basic Terminology

- Base class: Existing class from which another class derives.
- Derived class: New class that inherits from the base class.

### Visual Representation

```text
                 VEHICLE
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
         CAR       BIKE      TRUCK
```

### Example

```cpp
#include <iostream>

class Vehicle {

public:

    void start() {

        std::cout << "Vehicle started\n";

    }

};

class Car : public Vehicle {

public:

    void drive() {

        std::cout << "Car is moving\n";

    }

};

int main() {

    Car car;

    car.start();

    car.drive();

    return 0;
}
```

Output:

```text
Vehicle started
Car is moving
```

### Understanding the Code

```cpp
class Car : public Vehicle
```

This declares `Car` as a class derived publicly from `Vehicle`.

The derived class can use the accessible public members inherited from the base class.

### Important

Inheritance represents an **IS-A relationship** when used appropriately.

Examples:

- Car IS-A Vehicle.
- Dog IS-AN Animal.
- SavingsAccount IS-A BankAccount.

But a Car is not an Engine.

A Car HAS-AN Engine.

That relationship is composition, which is another important object-oriented design technique.

### Engineering Insight

Inheritance is useful, but unnecessary inheritance can make systems tightly coupled.

In many designs, composition is preferable.

Remember:

**Prefer composition over inheritance when a HAS-A relationship better represents the problem.**

---

# 12. Polymorphism — One Interface, Different Behaviour

Let's take another example.

A payment system may support:

- UPI Payment.
- Card Payment.
- Net Banking Payment.

All payment methods may expose a common operation:

```cpp
processPayment()
```

But each method performs the operation differently.

This is polymorphism.

## Definition

**Polymorphism is an OOP concept that allows a common interface to represent different forms of behaviour.**

The word polymorphism means many forms.

### Basic Concept

```text
             PAYMENT
                |
       processPayment()
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
      UPI      CARD    BANKING
       |        |        |
   Different implementations
```

### Simple Example

```cpp
#include <iostream>

class Animal {

public:

    void sound() {

        std::cout << "Animal makes a sound\n";

    }

};

class Dog : public Animal {

public:

    void sound() {

        std::cout << "Dog barks\n";

    }

};

int main() {

    Animal a;

    Dog d;

    a.sound();

    d.sound();

    return 0;
}
```

Output:

```text
Animal makes a sound
Dog barks
```

This example demonstrates member-function hiding, not runtime polymorphism.

For runtime polymorphism in C++, we will need virtual functions and appropriate base-class interfaces.

We will study that in the dedicated polymorphism chapter.

### Two Important Forms

1. **Compile-Time Polymorphism**
   - Function overloading.
   - Operator overloading.
   - Templates.

2. **Runtime Polymorphism**
   - Virtual functions.
   - Function overriding through virtual dispatch.

Don't worry if these terms feel new right now.

We will implement them step by step.

---

# 13. The Four Pillars of OOP

The four commonly taught fundamental OOP principles are:

1. Encapsulation.
2. Abstraction.
3. Inheritance.
4. Polymorphism.

Let's connect them.

| Pillar | Core Idea | Example |
|---|---|---|
| Encapsulation | Controlled access to object data | Private bank balance |
| Abstraction | Hide unnecessary implementation details | `makeCoffee()` |
| Inheritance | Extend an existing class | Car derived from Vehicle |
| Polymorphism | Different behaviour through a common interface | Different payment implementations |

### Remember This

Encapsulation protects and organises.

Abstraction simplifies interaction.

Inheritance enables specialised types.

Polymorphism enables different implementations through common interfaces.

These concepts work together in object-oriented system design.

---

# 14. Practical Project — Bank Account System

Now let's apply our knowledge.

Yaar, ab tak theory mein objects samjhe. Let's build something that behaves like a real software component. 😎

## Problem Statement

Create a Bank Account class that supports:

1. Account holder name.
2. Account number.
3. Private balance.
4. Deposit operation.
5. Withdrawal operation.
6. Balance display.

### Step 1 — Identify the Entity

Main entity:

`BankAccount`

### Step 2 — Identify the State

- Account holder.
- Account number.
- Balance.

### Step 3 — Identify the Behaviour

- deposit()
- withdraw()
- displayBalance()

### Step 4 — Identify Access Rules

- Account information should not be freely modified from outside.
- Balance should be private.
- Deposits should be positive.
- Withdrawals should be positive and should not exceed the available balance.

### Step 5 — Implement the Class

```cpp
#include <iostream>
#include <string>

class BankAccount {

private:

    std::string holderName;

    int accountNumber;

    double balance;

public:

    BankAccount(
        std::string name,
        int number,
        double initialBalance
    ) {

        holderName = name;

        accountNumber = number;

        balance = initialBalance >= 0
                    ? initialBalance
                    : 0;

    }

    void deposit(double amount) {

        if (amount <= 0) {

            std::cout << "Invalid deposit amount\n";

            return;

        }

        balance += amount;

        std::cout << "Deposit successful\n";

    }

    void withdraw(double amount) {

        if (amount <= 0) {

            std::cout << "Invalid withdrawal amount\n";

            return;

        }

        if (amount > balance) {

            std::cout << "Insufficient balance\n";

            return;

        }

        balance -= amount;

        std::cout << "Withdrawal successful\n";

    }

    void displayBalance() const {

        std::cout << "\nAccount Holder: "
                  << holderName << '\n';

        std::cout << "Account Number: "
                  << accountNumber << '\n';

        std::cout << "Current Balance: "
                  << balance << '\n';

    }

};

int main() {

    BankAccount account(

        "Aman",

        1001,

        5000

    );

    account.displayBalance();

    account.deposit(2000);

    account.withdraw(1500);

    account.displayBalance();

    return 0;

}
```

### Expected Output

```text
Account Holder: Aman
Account Number: 1001
Current Balance: 5000

Deposit successful

Withdrawal successful

Account Holder: Aman
Account Number: 1001
Current Balance: 5500
```

### What Did We Implement?

- Class creation.
- Object creation.
- Private data members.
- Public member functions.
- Encapsulation.
- Input validation.
- Object state modification.

### Important Production Note

This is an educational model, not a production banking system.

Real financial systems require additional controls, including:

- Precise monetary representation.
- Transaction consistency.
- Authentication and authorisation.
- Persistent storage.
- Concurrency handling.
- Audit logs.
- Failure recovery.
- Regulatory controls.

For example, production systems often use integer minor units or suitable decimal representations rather than relying on ordinary binary floating-point for financial calculations.

---

# 15. Industry Reality Check — Designing a Reliable Payment Component

Let's simulate a hypothetical engineering scenario. 🏢

### Scenario

Imagine an engineering team is developing a payment application.

Initially, the application stores transaction details in unrelated variables.

```cpp
int transactionId;

double amount;

int paymentStatus;

int paymentMethod;
```

Different functions modify these values.

Over time, the application becomes difficult to maintain.

### Problems

- Invalid transaction states can be created.
- Different payment methods require different processing logic.
- Functions become tightly coupled.
- Validation is repeated.
- Testing individual components becomes difficult.

### Root-Cause Analysis

The deeper problem is poor separation of responsibilities and uncontrolled data access.

The team needs a better model for representing payment transactions.

### Solution Design

A simplified object-oriented model could look like:

```cpp
#include <string>

enum class PaymentStatus {

    Pending,

    Processing,

    Completed,

    Failed

};

enum class PaymentMethod {

    UPI,

    Card,

    NetBanking

};

class Payment {

private:

    int transactionId;

    double amount;

    PaymentStatus status;

    PaymentMethod method;

public:

    Payment(
        int id,
        double value,
        PaymentMethod paymentMethod
    )
        : transactionId(id),
          amount(value),
          status(PaymentStatus::Pending),
          method(paymentMethod) {

    }

    PaymentStatus getStatus() const {

        return status;

    }

};
```

This example demonstrates data organisation and access control.

It does not yet implement a real payment gateway.

### Testing Strategy

Engineers should test:

1. Valid transaction initialisation.
2. Invalid transaction amounts.
3. Status transitions.
4. Payment-method-specific behaviour.
5. Repeated transaction requests.
6. Failure handling.
7. Concurrent transaction scenarios.

### Trade-Offs

OOP can improve modularity, but excessive abstraction and unnecessary class hierarchies can increase complexity.

Good design is not about creating the maximum number of classes.

It is about creating meaningful boundaries and responsibilities.

### Career Connection

This style of modelling is useful in:

- Android application architecture.
- Payment applications.
- Desktop applications.
- Embedded device software.
- Game engines.
- Backend services.
- Linux user-space utilities.

**Engineering Lesson:** A well-designed class should represent a meaningful responsibility, protect its invariants and expose a clear interface.

---

# 16. Problem-Solving Framework — Think Like an OOP Engineer

Ab ek reusable thinking process build karte hain.

Whenever you receive a real-world programming problem, follow these steps.

## Step 1 — Identify Entities

Question:

"What are the important things in this problem?"

Example:

For an online shopping system:

- Customer.
- Product.
- Cart.
- Order.
- Payment.

## Step 2 — Identify Properties

For Product:

- Product ID.
- Name.
- Price.
- Stock Quantity.

## Step 3 — Identify Behaviours

For Product:

- updateStock()
- getPrice()
- displayDetails()

For Cart:

- addProduct()
- removeProduct()
- calculateTotal()

## Step 4 — Identify Relationships

Examples:

- Customer HAS-A Cart.
- Order CONTAINS Products.
- Payment belongs to an Order.

## Step 5 — Decide Access Control

Which information should be private?

Which operations should be public?

What validation rules are necessary?

## Step 6 — Implement and Test

Write the class.

Create objects.

Call methods.

Test valid and invalid inputs.

### Practice Example

Problem:

"Design a Library Management System."

Think:

```text
LIBRARY SYSTEM
│
├── Book
│   ├── bookId
│   ├── title
│   └── author
│
├── Member
│   ├── memberId
│   └── name
│
└── Library
    ├── books
    ├── members
    ├── issueBook()
    └── returnBook()
```

This is only a conceptual starting point.

A complete design would also need to model loans, due dates, availability and validation rules.

### Mind-Building Challenge 🧠

Before writing code, try answering:

1. What are the main entities?
2. What data belongs to each entity?
3. What operations should each entity support?
4. Which members should be private?
5. What relationships exist between entities?
6. What invalid states must be prevented?

If you can answer these questions, you are developing object-oriented design skills.

---

# 17. Common Beginner Mistakes

Let's avoid some common traps. 😂

### Mistake 1 — Thinking Class and Object Are the Same

Incorrect understanding:

Class = Object.

Correct:

A class defines a type; an object is an instance of that type.

### Mistake 2 — Making Every Member Public

This allows unrestricted external access.

Use private members when internal state needs protection.

### Mistake 3 — Creating Classes Without Responsibilities

A class should represent a meaningful concept or responsibility.

Do not create classes merely to make code look object-oriented.

### Mistake 4 — Using Inheritance for Every Relationship

Not every relationship is an IS-A relationship.

A Car HAS-A Engine, so composition is usually the more natural model.

### Mistake 5 — Confusing Encapsulation and Abstraction

Encapsulation is about grouping and controlled access.

Abstraction is about exposing essential features while hiding unnecessary detail.

### Mistake 6 — Assuming OOP Automatically Makes Software Secure

Access specifiers help control C++ language-level access.

They do not replace authentication, authorisation, input validation or security architecture.

---

# 18. Practical Laboratory — Build Your OOP Skills

Time to move from understanding to implementation! 🔥

## Level 1 — Beginner 🟢

**Lab 01 — Student Class**

Create a Student class with roll number and marks.

**Lab 02 — Multiple Objects**

Create five Student objects and display their information.

**Lab 03 — Car Class**

Create a Car class with brand, speed and fuel level.

**Lab 04 — Employee Class**

Create an Employee class with name, employee ID and salary.

**Lab 05 — Member Functions**

Create a class containing functions to calculate and display results.

## Level 2 — Intermediate 🟡

**Lab 06 — Access Specifiers**

Demonstrate public, private and protected access.

**Lab 07 — Encapsulation**

Create a BankAccount class with private balance.

**Lab 08 — Getter and Setter**

Implement controlled access to Student marks.

**Lab 09 — Input Validation**

Prevent invalid marks and negative deposit amounts.

**Lab 10 — Abstraction**

Create a CoffeeMachine class with public operations and private implementation functions.

## Level 3 — Applied OOP 🔴

**Lab 11 — Vehicle Hierarchy**

Create Vehicle as a base class and Car as a derived class.

**Lab 12 — Employee Management**

Design Employee and Department data models.

**Lab 13 — Library System**

Create Book and Member classes.

**Lab 14 — Payment Component**

Create a Payment class with transaction information.

**Lab 15 — Object Modelling Challenge**

Design a smartphone management system.

Identify its state, behaviour, identity and relationships.

---

# 19. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define Object-Oriented Programming.
2. What is a programming paradigm?
3. Define a class.
4. Define an object.
5. Differentiate between class and object.
6. What is encapsulation?
7. Define abstraction.
8. What is inheritance?
9. Define polymorphism.
10. What are access specifiers?
11. Explain public, private and protected.
12. What is a member function?
13. What is an object state?
14. Differentiate between procedural and object-oriented programming.

## Important Long Questions

1. Explain the concept of OOP and its features.
2. Differentiate between procedural and object-oriented programming.
3. Explain classes and objects with a suitable C++ program.
4. Explain the four fundamental principles of OOP.
5. Explain encapsulation and abstraction with examples.
6. Explain inheritance and its advantages.
7. Explain polymorphism and its types.
8. Explain access specifiers in C++.
9. Discuss the advantages and limitations of OOP.
10. Explain how real-world problems can be modelled using OOP.

## Important Programming Questions

- Create a Student class and display details.
- Create multiple objects of a class.
- Demonstrate public and private access.
- Implement encapsulation using BankAccount.
- Implement getters and setters.
- Create a Car class with member functions.
- Demonstrate a simple inheritance relationship.
- Design an employee management model.

### AKTU Answer-Writing Strategy

For a 7-mark OOP question:

1. Write the definition.
2. Explain the concept.
3. Draw a suitable diagram.
4. Explain important features.
5. Write a C++ program.
6. Show the output.
7. Mention applications.

This structure helps keep your answer complete and organised.

---

# 20. GATE-Oriented Conceptual Questions 🧠

**Q1. What is an object?**

An instance of a class.

**Q2. What is the relationship between class and object?**

A class defines a type; objects are instances of that type.

**Q3. Which OOP principle provides controlled access to data?**

Encapsulation.

**Q4. Which OOP principle hides unnecessary implementation details?**

Abstraction.

**Q5. What is inheritance?**

A mechanism for deriving a class from another class.

**Q6. What is polymorphism?**

The ability to use a common interface for different forms of behaviour.

**Q7. What is the default access specifier in a C++ class?**

Private.

**Q8. What is the default access specifier in a C++ structure?**

Public.

**Q9. Does creating a class automatically create an object?**

No.

**Q10. Can a C++ class contain data members and member functions?**

Yes.

**Q11. What is object state?**

The current values of an object's data members.

**Q12. What is composition?**

A relationship in which one object contains or manages another object as part of its structure.

---

# 21. Interview Questions 💼

**Q1. Why do we use OOP?**

To organise software around objects and their state and behaviour, supporting modularity, reuse and maintainability.

**Q2. What is the difference between a class and an object?**

A class defines a type; an object is an instance of that type.

**Q3. Can multiple objects be created from one class?**

Yes. Each object has its own non-static state.

**Q4. What is encapsulation?**

Combining data and related behaviour with controlled access to internal state.

**Q5. Is encapsulation the same as data hiding?**

No. Data hiding is one aspect of access control that encapsulation can provide.

**Q6. What is abstraction?**

Exposing essential operations while hiding unnecessary implementation details.

**Q7. What is the difference between inheritance and composition?**

Inheritance models an IS-A relationship; composition models a HAS-A relationship.

**Q8. Does OOP always improve performance?**

No. Performance depends on implementation, architecture, compiler optimisations and workload.

**Q9. Can C++ support procedural programming?**

Yes. C++ is a multi-paradigm language.

**Q10. What is the role of access specifiers?**

They control which parts of a class can be accessed from different contexts.

---

# 🏆 22. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Define OOP.
- [ ] Explain why OOP is useful.
- [ ] Differentiate procedural and OOP approaches.
- [ ] Define a class.
- [ ] Define an object.
- [ ] Create a class in C++.
- [ ] Create multiple objects.
- [ ] Explain object state.
- [ ] Explain object behaviour.
- [ ] Explain object identity.
- [ ] Use public members.
- [ ] Use private members.
- [ ] Understand protected access.
- [ ] Explain encapsulation.
- [ ] Implement getters and setters.
- [ ] Explain abstraction.
- [ ] Explain inheritance.
- [ ] Explain polymorphism.
- [ ] Understand composition.
- [ ] Design a basic BankAccount class.
- [ ] Convert a real-world problem into an object model.

---

# ❤️ 23. Final Takeaway — You Are Learning to Design Software!

Yaar, ek important baat samajhna.

Aaj tumne sirf ek naya programming concept nahi padha.

Tumne software ko dekhne ka ek naya perspective develop karna start kiya hai. 🧠

Earlier, your thinking was:

```text
INPUT
  |
  v
VARIABLES
  |
  v
FUNCTIONS
  |
  v
OUTPUT
```

Now, your thinking can also be:

```text
REAL-WORLD PROBLEM
        |
        v
IDENTIFY ENTITIES
        |
        v
DESIGN CLASSES
        |
        v
CREATE OBJECTS
        |
        v
DEFINE BEHAVIOUR
        |
        v
CONTROL ACCESS
        |
        v
BUILD APPLICATION
```

### Remember These Five Ideas

1. Class is a blueprint for a type.
2. Object is an instance of a class.
3. Encapsulation organises data and controls access.
4. Abstraction simplifies interaction.
5. Inheritance and polymorphism support extensible object-oriented designs.

And one more thing:

**OOP is not about writing more classes. It is about choosing meaningful abstractions and responsibilities.**

Agar tum problem ko entities, properties, behaviours aur relationships mein break karna seekh gaye, then you're developing an important software-engineering skill.

Keep practising. Confusion aana normal hai. Concepts ko code mein implement karoge toh clarity progressively build hogi. ❤️

---

# 🚀 NEXT CHAPTER

# Chapter 16 — Classes, Objects, Access Specifiers & Encapsulation

Chapter 15 mein humne OOP ka big picture samjha.

Ab Chapter 16 mein hum classes aur objects ko deeply implement karenge.

Topics:

- Class declaration and definition.
- Object creation and memory.
- Member variables and member functions.
- Access specifiers.
- Private data members.
- Public interfaces.
- Encapsulation.
- Getters and setters.
- `this` pointer introduction.
- Const member functions.
- Static vs non-static members preview.
- Object modelling exercises.
- Practical Engineering Challenge.

**Next milestone: From Understanding OOP to Writing Proper C++ Classes!** 😎🔥
