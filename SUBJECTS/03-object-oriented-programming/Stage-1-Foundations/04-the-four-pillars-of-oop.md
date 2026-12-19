# Module 04 — The Four Pillars of Object-Oriented Programming 🏛️

![Module](https://img.shields.io/badge/Module-04-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-The%20Four%20Pillars%20of%20OOP-6c9bcf)
![Approach](https://img.shields.io/badge/Approach-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** Good object-oriented software protects its internal state, exposes meaningful interfaces, models reusable relationships and allows behaviour to vary without unnecessarily coupling components. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 Why do we need the four pillars? 🤔

Imagine you're building a banking application. 🏦

A bank account contains information such as:

- Account number.
- Account holder.
- Balance.
- Account status.

Now imagine that anyone can directly modify the balance.

Someone could execute:

```cpp
account.balance = -1000000;
```

Would that be acceptable?

Obviously not. 😭

The system needs rules to protect its information.

Now imagine that a customer wants to withdraw money.

Should the customer need to understand every internal banking operation, database query and security check?

No.

The customer should interact through a simple operation such as:

```cpp
account.withdraw(500);
```

Now imagine that the bank introduces different account types:

- Savings account.
- Current account.
- Salary account.

Each account may follow different rules.

We need a design that can represent these differences without duplicating everything.

This is where the four pillars become useful.

## 1.2 The four pillars

| Pillar | Central idea | Simple question |
|---|---|---|
| Encapsulation | Protect and organise data with behaviour | How do we control access? |
| Abstraction | Expose essential features and hide implementation details | What does the user need to know? |
| Inheritance | Derive specialised types from existing types | What can be reused and extended? |
| Polymorphism | Allow different implementations behind a common interface | How can one instruction produce different behaviour? |

### The four-pillar mental model

```text
                  OOP
                   |
        +----------+----------+
        |          |          |
        v          v          v
   ENCAPSULATION ABSTRACTION INHERITANCE
        |          |          |
        +----------+----------+
                   |
                   v
             POLYMORPHISM
```

This diagram introduces the four concepts together; it does not mean that polymorphism depends exclusively on the other three.

## 1.3 Learning objectives

### Technical objectives 💻

After completing this module, you should be able to:

1. Define all four pillars of OOP.
2. Explain encapsulation.
3. Understand access control.
4. Explain data hiding.
5. Understand abstraction.
6. Distinguish abstraction from encapsulation.
7. Explain inheritance.
8. Understand base and derived classes.
9. Understand inheritance relationships.
10. Explain polymorphism.
11. Distinguish compile-time and runtime polymorphism.
12. Understand method overriding and overloading.
13. Compare the four pillars across programming languages.
14. Implement all four pillars in C++, Java and Python.
15. Identify situations where inheritance is inappropriate.
16. Understand how the pillars contribute to software maintainability.

### Professional objectives 🧑🏻‍💻

You should also be able to:

- Protect sensitive application state.
- Design clear interfaces.
- Avoid unnecessary implementation exposure.
- Identify reusable components.
- Design extensible software.
- Evaluate inheritance versus composition.
- Reduce unnecessary coupling.
- Participate in design and code reviews.
- Justify object-oriented design decisions.

---

# 02. Prerequisites and Knowledge Connections 🔗

Before we start, let's connect the previous modules.

| Previous concept | Connection to this module |
|---|---|
| Class | Provides a type definition |
| Object | Contains identity, state and behaviour |
| Attributes | Store object information |
| Methods | Define operations |
| State | Can be protected through encapsulation |
| Object interaction | Can happen through abstraction-based interfaces |
| Object relationships | Include inheritance and composition |
| Programming paradigms | Help determine whether OOP is appropriate |

Remember our Module 03 example:

```cpp
class Student {
public:
    int age;

    void introduce() {
        std::cout << age;
    }
};
```

We know that:

- `Student` is a class.
- `age` is an attribute.
- `introduce()` is a method.

But there is a problem.

The attribute is publicly accessible.

Any code with access to the object can modify it directly.

The four pillars help us design more controlled and reusable systems.

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 Software without proper OOP design

Imagine a large university application.

It manages:

- Students.
- Faculty.
- Departments.
- Courses.
- Examination results.
- Payments.

Without proper design, developers might create:

- Publicly accessible data everywhere.
- Repeated code.
- Complicated conditional statements.
- Strong dependencies between components.
- Uncontrolled state modifications.

As the application grows, maintaining it becomes increasingly difficult.

## 3.2 Software with well-designed OOP

A better system may provide:

- Controlled access to important information.
- Simple interfaces for complex operations.
- Shared structures for genuinely related entities.
- Different implementations behind common interfaces.

These are the benefits we are going to explore.

## 3.3 Real-world analogy

Imagine a modern car. 🚗

You can:

- Press the accelerator.
- Apply the brakes.
- Turn the steering wheel.

You don't need to directly manipulate the engine's internal components.

Different vehicle models can also respond differently to the same driving instruction.

This gives us an intuitive starting point for understanding the four pillars.

---

# 04. Conceptual Foundations 📚

# 4.1 Pillar One — Encapsulation 🔐

## 4.1.1 What is encapsulation?

Encapsulation is the OOP principle of combining related data and operations into a unit while controlling how that internal state can be accessed or modified.

Let's break that definition into simple parts.

**Data:** Information stored by an object.

**Operations:** Actions performed by an object.

**Access control:** Rules determining which parts of the program can access particular members.

Encapsulation brings these ideas together.

### Real-world analogy: Medicine capsule 💊

A medicine capsule contains its contents inside a protective outer structure.

You don't normally interact with each internal ingredient independently.

You use the capsule as a controlled unit.

Similarly, an object can keep its internal information behind a defined interface.

### Visualisation

```text
               OBJECT
          +----------------+
          |                |
          |   INTERNAL     |
          |     DATA       |
          |                |
          |   OPERATIONS   |
          |                |
          +----------------+
                  |
                  v
           CONTROLLED ACCESS
                  |
          +-------+-------+
          |               |
          v               v
       Allowed         Rejected
       operation       operation
```

## 4.1.2 Why is encapsulation important?

Consider this poorly designed bank account:

```cpp
class BankAccount {
public:
    double balance;
};
```

Anyone with access to the object can modify its balance.

```cpp
BankAccount account;

account.balance = -50000;
```

This is dangerous because the class has no control over the modification.

A better design:

```cpp
#include <iostream>

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(1000);

    std::cout << account.getBalance();

    return 0;
}
```

Output:

```text
1000
```

Now the internal balance cannot be modified directly through ordinary external access.

The object controls its own state through its public interface.

## 4.1.3 Access specifiers

C++ provides three major access specifiers.

### Public

Members declared `public` can be accessed through the class's accessible interface.

```cpp
public:
    int age;
```

### Private

Members declared `private` can be accessed by member functions and friends, subject to C++ access rules.

```cpp
private:
    double balance;
```

### Protected

Members declared `protected` can be accessed by the class's member functions, friends and applicable derived-class members.

```cpp
protected:
    int id;
```

### Comparison

| Access specifier | Same class | Derived class | Unrelated external code |
|---|---|---|---|
| Public | Yes | Yes | Yes |
| Protected | Yes | Yes, subject to language rules | No |
| Private | Yes | No direct access | No |

**Important:** C++ access control also depends on inheritance mode and the exact expression being used.

## 4.1.4 Encapsulation versus data hiding

These terms are related, but not identical.

**Encapsulation** is the broader design principle of organising data and behaviour behind controlled boundaries.

**Data hiding** is the restriction of direct access to implementation details.

For example:

```cpp
class Student {
private:
    int age;

public:
    void setAge(int value) {
        if (value > 0 && value <= 120) {
            age = value;
        }
    }

    int getAge() const {
        return age;
    }
};
```

Here:

- The class combines data and behaviour.
- The age is hidden from direct external access.
- The setter enforces a validity rule.
- The getter exposes controlled read access.

## 4.1.5 Encapsulation protects invariants

An invariant is a condition that must remain true for a valid object.

Consider:

```text
Bank account balance must follow
the account's permitted balance rules.
```

Or:

```text
Battery percentage must remain
between 0 and 100.
```

A properly designed object should prevent invalid operations from violating its invariants.

Example:

```cpp
class Smartphone {
private:
    int battery = 50;

public:
    void setBattery(int value) {
        if (value >= 0 && value <= 100) {
            battery = value;
        }
    }

    int getBattery() const {
        return battery;
    }
};
```

The class controls how battery state changes.

## 4.1.6 Encapsulation in other languages

### Java

```java
class BankAccount {
    private double balance;

    public void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    public double getBalance() {
        return balance;
    }
}
```

### Python

Python does not enforce private instance attributes in the same way as C++ or Java.

A leading underscore indicates that an attribute is intended for internal use by convention.

```python
class BankAccount:
    def __init__(self):
        self._balance = 0

    def deposit(self, amount):
        if amount > 0:
            self._balance += amount

    def get_balance(self):
        return self._balance
```

Python also supports name mangling for identifiers beginning with two leading underscores.

However, this is not absolute security or strict access restriction.

### C#

```csharp
public class BankAccount
{
    private decimal balance;

    public void Deposit(decimal amount)
    {
        if (amount > 0)
            balance += amount;
    }

    public decimal GetBalance()
    {
        return balance;
    }
}
```

## 4.1.7 Advantages of encapsulation

- Protects internal state.
- Enforces business rules.
- Reduces accidental modifications.
- Makes components easier to maintain.
- Reduces unnecessary dependencies.
- Allows implementation changes behind stable interfaces.

## 4.1.8 Limitations and mistakes

Encapsulation can be poorly designed.

Examples:

- Making every field private without considering actual requirements.
- Creating unnecessary getters and setters for every attribute.
- Hiding important behaviour behind confusing interfaces.
- Making classes unnecessarily difficult to test.

**Professional principle:** Encapsulation should protect meaningful invariants and clarify responsibilities, not simply make every variable private.

---

# 4.2 Pillar Two — Abstraction 🎭

## 4.2.1 What is abstraction?

Abstraction is the process of exposing essential features while hiding unnecessary implementation details.

Let's use a smartphone.

You tap the camera icon.

The camera application opens.

You press the capture button.

A photograph is created.

Do you need to understand:

- Sensor readout?
- Image signal processing?
- Exposure calculations?
- Memory allocation?
- Image encoding?
- Hardware communication?

No.

You interact through a simple interface.

That's abstraction.

### Visualisation

```text
                 USER
                   |
                   v
           SIMPLE INTERFACE
                   |
             capturePhoto()
                   |
                   v
          +------------------+
          | INTERNAL SYSTEM  |
          |                  |
          | Sensor           |
          | Image Processing |
          | Memory           |
          | Encoding         |
          +------------------+
                   |
                   v
              PHOTOGRAPH
```

The user sees the required operation, not every internal mechanism.

## 4.2.2 Abstraction in programming

Consider:

```cpp
class PaymentSystem {
public:
    void makePayment(double amount);
};
```

A user of this interface only needs to understand how to request a payment.

The implementation may involve:

- Authentication.
- Payment validation.
- Network communication.
- Bank integration.
- Transaction recording.
- Error handling.

These details can remain hidden behind the interface.

## 4.2.3 Abstract classes in C++

An abstract class is a class that cannot be instantiated directly because it contains at least one pure virtual function.

Example:

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() = 0;

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!";
    }
};

int main() {
    Dog dog;

    dog.makeSound();

    return 0;
}
```

Output:

```text
Woof!
```

Here:

```cpp
virtual void makeSound() = 0;
```

declares a pure virtual function.

The `Animal` class defines an abstraction that derived classes must implement.

## 4.2.4 Interfaces in Java

Java provides interfaces as a major mechanism for abstraction.

```java
interface Payment {
    void processPayment(double amount);
}

class UpiPayment implements Payment {
    public void processPayment(double amount) {
        System.out.println("Processing UPI payment");
    }
}
```

The interface describes a contract.

The implementing class provides the behaviour.

## 4.2.5 Abstraction using Python

Python does not require every abstraction to use a formal interface.

It supports abstract base classes through the `abc` module.

```python
from abc import ABC, abstractmethod

class Animal(ABC):

    @abstractmethod
    def make_sound(self):
        pass


class Dog(Animal):

    def make_sound(self):
        return "Woof!"
```

The `Animal` abstraction establishes a required operation.

`Dog` supplies its implementation.

Python also supports structural typing and protocols, which we will study later.

## 4.2.6 Levels of abstraction

Imagine a computer system.

```text
HIGH LEVEL
    |
    v
User Application
    |
    v
Operating System
    |
    v
Hardware Interface
    |
    v
Processor and Devices
    |
    v
LOW LEVEL
```

At a higher level, a developer may call:

```cpp
file.open();
```

They do not need to manually control every underlying storage operation.

Abstraction allows developers to work at an appropriate level of detail.

## 4.2.7 Advantages of abstraction

- Reduces unnecessary complexity.
- Provides clear interfaces.
- Hides implementation details.
- Supports modularity.
- Allows implementation changes.
- Makes large systems easier to reason about.

## 4.2.8 Common mistakes

- Creating abstractions that do not simplify anything.
- Hiding important behaviour.
- Designing interfaces with too many unrelated responsibilities.
- Making abstractions so general that they become difficult to understand.

**Professional principle:** An abstraction should make the correct operation easier to understand and use.

---

# 4.3 Encapsulation versus Abstraction 🔍

Students frequently confuse these two concepts.

Let's settle this permanently. 😭

Imagine a television remote.

### Encapsulation

The remote contains internal electronic components.

Its implementation is organised behind a controlled interface.

### Abstraction

You see simple buttons:

- Power.
- Volume.
- Channel.

You do not need to understand every electronic mechanism.

### Comparison

| Encapsulation | Abstraction |
|---|---|
| Organises data and behaviour behind controlled boundaries | Exposes essential features and hides unnecessary details |
| Focuses on controlled access | Focuses on essential interfaces |
| Helps protect internal state | Helps manage complexity |
| Uses access control and class design | Uses interfaces, abstract classes and suitable API design |
| Example: private bank balance | Example: `withdraw()` operation |

### Memory trick 🧠

**Encapsulation = Protect the inside.**

**Abstraction = Simplify the outside.**

They complement each other, but they are not identical.

---

# 4.4 Pillar Three — Inheritance 🌳

## 4.4.1 What is inheritance?

Inheritance is an OOP mechanism through which one class derives from another and acquires or specialises its accessible members.

Let's use a simple family-tree analogy.

A child inherits certain characteristics from their parents.

Similarly, a derived class can inherit characteristics and behaviour from a base class.

### Visualisation

```text
                 VEHICLE
                    |
          +---------+---------+
          |                   |
          v                   v
         CAR             MOTORCYCLE
          |                   |
      Four wheels         Two wheels
      Car-specific        Bike-specific
      features            features
```

The general concept is `Vehicle`.

`Car` and `Motorcycle` are specialised types.

## 4.4.2 Base class and derived class

The class being inherited from is called the base class in C++.

The class that inherits is called the derived class.

Example:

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

The `Car` class can use the accessible `start()` operation inherited from `Vehicle`.

It also provides its own `drive()` operation.

## 4.4.3 Why do we use inheritance?

Imagine that we have:

```text
Car
Motorcycle
Truck
Bus
```

All these entities may share characteristics:

- Start.
- Stop.
- Speed.
- Movement.

Instead of repeating every shared definition, we can model a suitable common base type.

However, inheritance should represent a genuine type relationship.

## 4.4.4 The IS-A relationship

Inheritance commonly models an IS-A relationship.

Examples:

```text
Car IS-A Vehicle.
Dog IS-A Animal.
SavingsAccount IS-A BankAccount.
```

But consider:

```text
Car HAS-A Engine.
```

A car is not an engine.

It contains or uses an engine.

This is a composition relationship, not inheritance.

### Visual distinction

```text
INHERITANCE

Car
 |
 | IS-A
 v
Vehicle


COMPOSITION

Car
 |
 | HAS-A
 v
Engine
```

This distinction is extremely important for professional software design.

## 4.4.5 Types of inheritance in C++

### Single inheritance

One derived class inherits from one base class.

```text
      Animal
         |
         v
        Dog
```

```cpp
class Animal {};
class Dog : public Animal {};
```

### Multilevel inheritance

A class derives from another derived class.

```text
      LivingBeing
           |
           v
         Animal
           |
           v
          Dog
```

```cpp
class LivingBeing {};
class Animal : public LivingBeing {};
class Dog : public Animal {};
```

### Hierarchical inheritance

Multiple derived classes inherit from the same base class.

```text
         Vehicle
        /   |   \
       /    |    \
     Car   Bus   Bike
```

### Multiple inheritance

One class inherits from multiple base classes.

```text
       Camera      Phone
           \       /
            \     /
           SmartPhone
```

```cpp
class Camera {};
class Phone {};

class SmartPhone : public Camera, public Phone {};
```

### Hybrid inheritance

A combination of inheritance forms.

Its exact structure depends on the class hierarchy.

## 4.4.6 Access modes in C++ inheritance

C++ supports:

- Public inheritance.
- Protected inheritance.
- Private inheritance.

For a public base member:

| Inheritance mode | Accessibility in derived class | Accessibility through derived object |
|---|---|---|
| Public | Public | Public |
| Protected | Protected | Not directly public |
| Private | Private | Not directly public |

Private base-class members are not directly accessible by derived-class member functions.

The base class's own access rules still apply.

Public inheritance is commonly used to represent an IS-A relationship.

## 4.4.7 Method overriding

A derived class can provide a specialised implementation of an inherited virtual function.

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() {
        std::cout << "Some animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!\n";
    }
};
```

Here:

- `Animal` defines the general behaviour.
- `Dog` provides a specialised implementation.
- `override` confirms that the function overrides a virtual base-class function.

## 4.4.8 Advantages of inheritance

- Reuses suitable shared behaviour.
- Models specialised types.
- Supports polymorphism.
- Reduces duplication in appropriate hierarchies.
- Establishes relationships between types.

## 4.4.9 Disadvantages and risks

- Deep hierarchies can become difficult to understand.
- Base-class changes can affect derived classes.
- Inheritance can create tight coupling.
- Poor IS-A relationships produce confusing designs.
- Multiple inheritance can introduce ambiguity and complexity.

**Professional principle:** Use inheritance when a genuine subtype relationship exists, not simply because two classes share a few variables.

---

# 4.5 Pillar Four — Polymorphism 🎭

## 4.5.1 What is polymorphism?

Polymorphism means "many forms".

In OOP, polymorphism allows a common interface or operation to represent different behaviours depending on the applicable type or implementation.

Imagine a universal remote.

You press the power button.

A television turns on.

An air conditioner responds to its power command.

The same conceptual instruction produces different device-specific behaviour.

That's the intuition behind polymorphism.

### Visualisation

```text
                 COMMON COMMAND
                    powerOn()
                       |
             +---------+---------+
             |         |         |
             v         v         v
          Television  AC       Speaker
             |         |         |
             v         v         v
          TV-specific AC-specific Audio-specific
           response    response   response
```

## 4.5.2 Types of polymorphism

Two commonly taught categories are:

1. Compile-time polymorphism.
2. Runtime polymorphism.

---

## 4.5.3 Compile-time polymorphism

Compile-time polymorphism is resolved during compilation.

Common mechanisms include:

- Function overloading.
- Operator overloading.
- Templates in C++.

### Function overloading

Multiple functions can have the same name but different parameter lists.

```cpp
#include <iostream>

class Calculator {
public:
    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }
};

int main() {
    Calculator calculator;

    std::cout << calculator.add(2, 3) << '\n';
    std::cout << calculator.add(2.5, 3.5);

    return 0;
}
```

Output:

```text
5
6
```

The compiler selects the appropriate overload based on the arguments and overload-resolution rules.

**Important:** Functions cannot be overloaded solely by changing their return type.

### Operator overloading

C++ allows certain operators to be given user-defined meanings for user-defined types.

```cpp
#include <iostream>

class Number {
public:
    int value;

    Number(int v) : value(v) {}

    Number operator+(const Number& other) const {
        return Number(value + other.value);
    }
};

int main() {
    Number a(10);
    Number b(20);

    Number result = a + b;

    std::cout << result.value;

    return 0;
}
```

Output:

```text
30
```

The `+` operator has been defined for the `Number` class.

### Templates

Templates support generic programming.

```cpp
#include <iostream>

template <typename T>
T add(T a, T b) {
    return a + b;
}

int main() {
    std::cout << add(10, 20) << '\n';
    std::cout << add(2.5, 3.5);

    return 0;
}
```

Templates are often discussed under compile-time polymorphism in introductory C++ courses, although generic programming is a broader concept.

---

## 4.5.4 Runtime polymorphism

Runtime polymorphism allows the appropriate implementation to be selected during program execution.

In C++, it is commonly achieved through virtual functions and base-class pointers or references.

Example:

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() {
        std::cout << "Animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!\n";
    }
};

class Cat : public Animal {
public:
    void makeSound() override {
        std::cout << "Meow!\n";
    }
};

int main() {
    Dog dog;
    Cat cat;

    Animal* animal1 = &dog;
    Animal* animal2 = &cat;

    animal1->makeSound();
    animal2->makeSound();

    return 0;
}
```

Output:

```text
Woof!
Meow!
```

Why does this happen?

Both pointers have the static type:

```cpp
Animal*
```

But they refer to different derived objects.

Because `makeSound()` is virtual, the appropriate overridden implementation is selected according to the actual object's dynamic type.

### Runtime dispatch visualisation

```text
             Animal*
                |
        +-------+-------+
        |               |
        v               v
       Dog             Cat
        |               |
        v               v
    makeSound()     makeSound()
        |               |
        v               v
      Woof!            Meow!
```

## 4.5.5 The role of virtual functions

In C++, the `virtual` keyword enables dynamic dispatch for applicable virtual member functions.

Without virtual dispatch, calling an overridden function through a base pointer or reference generally uses the statically selected base implementation.

Example:

```cpp
class Animal {
public:
    void makeSound() {
        std::cout << "Animal sound";
    }
};
```

If `Dog` hides this function, a call through an `Animal*` does not automatically select `Dog::makeSound()`.

Adding `virtual` changes the dispatch behaviour.

## 4.5.6 Method overriding versus method overloading

| Overloading | Overriding |
|---|---|
| Same function name with different parameter lists | Derived class provides a replacement implementation of an inherited virtual function |
| Commonly associated with compile-time resolution | Supports runtime polymorphism |
| Can occur in the same class | Requires an applicable inheritance relationship |
| Different signatures | Matching virtual function signature, subject to language rules |

## 4.5.7 Polymorphism in Java

Java supports runtime polymorphism through method overriding.

```java
class Animal {
    void makeSound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    @Override
    void makeSound() {
        System.out.println("Woof!");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal animal = new Dog();

        animal.makeSound();
    }
}
```

Output:

```text
Woof!
```

The reference has type `Animal`, but the actual object is `Dog`.

## 4.5.8 Polymorphism in Python

Python supports polymorphic behaviour through dynamic method lookup and duck typing.

```python
class Dog:
    def make_sound(self):
        return "Woof!"


class Cat:
    def make_sound(self):
        return "Meow!"


def make_animal_sound(animal):
    print(animal.make_sound())


make_animal_sound(Dog())
make_animal_sound(Cat())
```

Output:

```text
Woof!
Meow!
```

The function works with different objects that provide the required operation.

Python does not require these classes to inherit from the same base class.

This is an example of duck typing.

## 4.5.9 Advantages of polymorphism

- Supports flexible software design.
- Allows common interfaces.
- Reduces repeated conditional logic in appropriate designs.
- Makes systems extensible.
- Helps separate callers from concrete implementations.
- Supports interchangeable components.

## 4.5.10 Common mistakes

- Assuming every method with the same name is runtime polymorphism.
- Forgetting `virtual` in C++ when dynamic dispatch is required.
- Confusing overloading and overriding.
- Using inheritance only to obtain polymorphism.
- Designing overly complicated class hierarchies.

**Professional principle:** Polymorphism is most valuable when different implementations can be used through a stable common contract.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Encapsulation as controlled state transition

Consider an object state:

```text
S = Current account balance
```

An operation:

```text
deposit(amount)
```

produces:

```text
S(next) = S(current) + amount
```

But the operation must satisfy:

```text
amount > 0
```

Encapsulation controls how this state transition occurs.

## 5.2 Abstraction as an interface

We can represent an interface as a set of available operations.

For example:

```text
Payment Interface:

processPayment()
refundPayment()
getStatus()
```

The user of the interface depends on these operations rather than the concrete implementation details.

## 5.3 Inheritance as a type relationship

Suppose:

```text
Dog IS-A Animal
```

Then `Dog` can be treated as an `Animal` in contexts where the subtype relationship is valid.

This idea supports substitutability.

## 5.4 Polymorphism as implementation selection

Let:

```text
f(x)
```

represent an operation defined by a common interface.

Different object types can provide different implementations:

```text
f(Dog) = Dog-specific behaviour

f(Cat) = Cat-specific behaviour
```

The calling code can use a common operation without manually selecting every implementation.

## 5.5 Substitutability and the Liskov Substitution Principle

The Liskov Substitution Principle is a SOLID design principle introduced formally in Module 37.

Its basic intuition:

A derived type should be usable wherever its base type is expected without breaking the correctness of the program.

For example, if a function accepts an `Animal`, it should not unexpectedly fail when given a valid `Dog`.

Inheritance is not automatically good merely because the language permits it.

The behaviour of the derived class must remain consistent with the expectations established by the base abstraction.

---

# 06. Internal Working and Architecture ⚙️

## 6.1 How do the four pillars work together?

Let's design a simplified payment system.

### Encapsulation

The payment's internal status is controlled.

### Abstraction

The application uses a common payment interface.

### Inheritance or interface implementation

Different payment types provide specialised implementations.

### Polymorphism

The application can process different payment implementations through the common interface.

### Architecture

```text
                  PAYMENT CLIENT
                        |
                        v
                 PAYMENT INTERFACE
                        |
              +---------+---------+
              |         |         |
              v         v         v
             UPI       Card      Wallet
              |         |         |
              v         v         v
           UPI Impl  Card Impl  Wallet Impl
              |         |         |
              +---------+---------+
                        |
                        v
                 PAYMENT RESULT
```

Each implementation controls its own internal state and exposes the required operations.

## 6.2 Important architectural distinction

The four pillars are concepts, not mandatory architectural layers.

You do not need to use all four in every class.

For example:

- A simple immutable value type may need little encapsulation logic.
- A utility class may not need inheritance.
- A small application may not need runtime polymorphism.
- A simple function may provide a perfectly good abstraction.

Use the pillars where they improve the design.

---

# 07. Multi-Language Concept Comparison 🌐

Different programming languages support the four pillars through different mechanisms.

| Language | Encapsulation | Abstraction | Inheritance / alternatives | Polymorphism |
|---|---|---|---|---|
| C++ | Access specifiers | Abstract classes, interfaces through design | Class inheritance | Virtual functions, overloading |
| Java | Access modifiers | Interfaces, abstract classes | Class and interface inheritance | Overriding, overloading |
| Python | Naming conventions, properties, descriptors | ABCs and protocols | Class inheritance and mixins | Dynamic dispatch, duck typing |
| C# | Access modifiers, properties | Interfaces and abstract classes | Class and interface inheritance | Overriding, overloading |
| TypeScript | Access modifiers and structural typing | Interfaces and abstract classes | Class inheritance and interfaces | Structural and subtype polymorphism |
| Kotlin | Visibility modifiers | Interfaces and abstract classes | Class inheritance, interfaces | Overriding, overloading |
| Swift | Access control | Protocols and abstractions | Class inheritance, protocol conformance | Dynamic dispatch and protocol-based mechanisms |
| Rust | Module privacy and visibility | Traits | Composition and traits rather than class inheritance | Trait-based polymorphism |
| Go | Package visibility and encapsulation | Interfaces | Composition and embedding | Interface-based polymorphism |

**Important:** These languages do not implement OOP identically.

Rust and Go, for example, do not use conventional class inheritance.

Swift also places considerable emphasis on protocols and value types.

We will explore these differences in Stage V.

---

# 08. Language-Specific Implementation Laboratory 💻

## Lab 01 — Encapsulation in C++

```cpp
#include <iostream>

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    bool withdraw(double amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }

        balance -= amount;
        return true;
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(1000);
    account.withdraw(300);

    std::cout << account.getBalance();

    return 0;
}
```

Expected output:

```text
700
```

## Lab 02 — Abstraction in C++

```cpp
#include <iostream>
#include <memory>
#include <vector>

class Shape {
public:
    virtual double area() const = 0;

    virtual ~Shape() = default;
};

class Rectangle : public Shape {
private:
    double width;
    double height;

public:
    Rectangle(double w, double h)
        : width(w), height(h) {}

    double area() const override {
        return width * height;
    }
};

int main() {
    std::vector<std::unique_ptr<Shape>> shapes;

    shapes.push_back(
        std::make_unique<Rectangle>(5, 4)
    );

    std::cout << shapes[0]->area();

    return 0;
}
```

Expected output:

```text
20
```

The caller uses the abstract `Shape` interface without needing to know every implementation detail.

## Lab 03 — Inheritance in Java

```java
class Vehicle {
    void start() {
        System.out.println("Vehicle started");
    }
}

class Car extends Vehicle {
    void drive() {
        System.out.println("Car is moving");
    }
}

public class Main {
    public static void main(String[] args) {
        Car car = new Car();

        car.start();
        car.drive();
    }
}
```

## Lab 04 — Polymorphism in Python

```python
class Shape:
    def area(self):
        raise NotImplementedError


class Rectangle(Shape):
    def __init__(self, width, height):
        self.width = width
        self.height = height

    def area(self):
        return self.width * self.height


class Circle(Shape):
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14159 * self.radius ** 2


shapes = [
    Rectangle(5, 4),
    Circle(3)
]

for shape in shapes:
    print(shape.area())
```

Both objects respond to the same operation, `area()`, using different implementations.

---

# 09. Innovative Visualisation and Interactive Learning 🎨

## 9.1 Four-pillar building model 🏛️

Imagine that you're constructing a software building.

Each pillar provides a different capability.

```text
             SOFTWARE BUILDING
          ______________________
         |                      |
         |   APPLICATION LOGIC  |
         |______________________|
           |       |       |
           |       |       |
           |       |       |
        ENCAP.  ABSTR.  INHERITANCE
           |       |       |
           |       |       |
           +-------+-------+
                   |
             POLYMORPHISM
                   |
                FOUNDATION
```

Think of the four pillars as complementary design principles that support a well-organised object-oriented system.

## 9.2 Interactive four-pillar explorer

Explore how the same banking application uses each pillar differently. 🏦







## 9.3 Object-oriented design decision map

When designing a component, ask:

```text
               WHAT IS THE REQUIREMENT?
                         |
                         v
             Does it contain important
                  internal state?
                         |
              +----------+----------+
              |                     |
             YES                    NO
              |                     |
              v                     v
        Consider control       Consider a simple
        through encapsulation  function or interface
              |
              v
       Is implementation complexity
           unnecessary to callers?
              |
              v
       Consider abstraction
              |
              v
       Is there a genuine subtype
             relationship?
              |
              v
       Consider inheritance or
       interface-based alternatives
              |
              v
       Must implementations be
         interchangeable?
              |
              v
       Consider polymorphism
```

This is a thinking aid, not a mandatory design algorithm.

---

# 10. Practical Coding Laboratory 🧪

## Lab 01 — Secure Banking Application

### Objective

Implement encapsulation and controlled state transitions.

Requirements:

- Private account balance.
- Deposit operation.
- Withdrawal operation.
- Balance enquiry.
- Validation for invalid transactions.

Test cases:

| Operation | Expected result |
|---|---|
| Deposit ₹1000 | Balance ₹1000 |
| Withdraw ₹300 | Balance ₹700 |
| Deposit -₹500 | Rejected |
| Withdraw ₹2000 | Rejected |

Implement in C++ and Java.

## Lab 02 — Shape Abstraction

Create an abstract `Shape` type.

Implement:

- Rectangle.
- Circle.
- Triangle.

Each should provide an area calculation.

Compare how different shapes expose the same general operation.

## Lab 03 — Vehicle Inheritance

Create:

```text
Vehicle
Car
Bike
Truck
```

Identify:

- Shared behaviour.
- Specialised behaviour.
- Appropriate inheritance relationships.

Then explain whether every shared operation should necessarily be inherited.

## Lab 04 — Runtime Polymorphism

Create an `Animal` base type.

Implement:

- Dog.
- Cat.
- Cow.

Use a common interface to invoke their sound-producing behaviour.

## Lab 05 — Cross-Language Comparison

Implement a simple payment abstraction in:

- C++.
- Java.
- Python.

Compare:

- Access control.
- Interfaces.
- Method overriding.
- Dynamic dispatch.
- Type restrictions.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 Choosing the correct pillar

Consider the following situations.

| Situation | Relevant pillar |
|---|---|
| Prevent direct modification of account balance | Encapsulation |
| Hide payment-processing implementation | Abstraction |
| Represent a savings account as a specialised bank account | Inheritance |
| Support multiple payment implementations through one interface | Polymorphism |

## 11.2 The inheritance trap

Imagine these classes:

```text
Bird
  |
  +-- Sparrow
  |
  +-- Penguin
```

Now suppose the base class contains:

```cpp
virtual void fly();
```

The design becomes problematic because penguins cannot fly.

This demonstrates an important engineering lesson:

A relationship that looks correct conceptually may become incorrect when behaviour is considered.

A better design might separate flying capability into an interface or capability abstraction.

For example:

```text
Bird
 |
 +-- Sparrow
 |
 +-- Penguin

Flyable
 |
 +-- Sparrow
```

This is an introductory example of designing around actual capabilities.

## 11.3 Composition versus inheritance

Consider:

```text
Car HAS-A Engine.
```

A car contains or uses an engine.

It should not inherit from `Engine`.

Example:

```cpp
class Engine {
public:
    void start() {}
};

class Car {
private:
    Engine engine;

public:
    void startCar() {
        engine.start();
    }
};
```

This demonstrates composition.

Composition is often preferable when a component uses another component rather than being a specialised form of it.

We will investigate this more deeply in Module 21.

---

# 12. Requirements and Design Exercise 📋

## Exercise — University Management System

### Scenario

A university wants to manage:

- Students.
- Faculty.
- Courses.
- Departments.

### Task A — Encapsulation

Determine which information should have controlled access.

Examples:

- Student ID.
- Examination marks.
- Faculty records.
- Course registration status.

### Task B — Abstraction

Define suitable interfaces for:

- Result management.
- Course registration.
- Notification delivery.

### Task C — Inheritance

Identify genuine subtype relationships.

For example:

```text
UniversityMember
       |
   +---+---+
   |       |
Student   Faculty
```

Check whether the shared behaviour is genuinely valid for both types.

### Task D — Polymorphism

Implement different notification channels:

- Email.
- SMS.
- Application notification.

Each should support a common operation such as:

```text
send(message)
```

### Deliverables

```text
OOP_PILLAR_ANALYSIS.md
ENCAPSULATION_DESIGN.md
ABSTRACTION_DESIGN.md
INHERITANCE_DESIGN.md
POLYMORPHISM_DESIGN.md
```

---

# 13. Software Development Workflow 🏗️

## 13.1 Professional development sequence

```text
          RECEIVE REQUIREMENT
                   |
                   v
             ANALYSE DATA
                   |
                   v
          IDENTIFY RESPONSIBILITIES
                   |
                   v
          DEFINE OBJECT BOUNDARIES
                   |
                   v
          DESIGN PUBLIC INTERFACES
                   |
                   v
          PROTECT INTERNAL STATE
                   |
                   v
        IDENTIFY GENUINE TYPE RELATIONS
                   |
                   v
          DEFINE COMMON CONTRACTS
                   |
                   v
             IMPLEMENT SYSTEM
                   |
                   v
             TEST AND REVIEW
```

## 13.2 Design review questions

Before approving an implementation, ask:

**Encapsulation:**

- Can invalid state be created?
- Are access boundaries meaningful?

**Abstraction:**

- Is the public interface understandable?
- Are unnecessary details hidden?

**Inheritance:**

- Is the subtype relationship valid?
- Does the derived type preserve the base contract?

**Polymorphism:**

- Are implementations genuinely interchangeable?
- Is dynamic dispatch actually needed?

---

# 14. Git and GitHub Practice 🐙

## 14.1 Suggested laboratory structure

```text
oop-four-pillars-lab/
│
├── README.md
│
├── encapsulation/
│   ├── cpp/
│   └── java/
│
├── abstraction/
│   ├── cpp/
│   └── java/
│
├── inheritance/
│   ├── cpp/
│   └── java/
│
├── polymorphism/
│   ├── cpp/
│   └── python/
│
└── documentation/
    ├── DESIGN_ANALYSIS.md
    └── IMPLEMENTATION_COMPARISON.md
```

## 14.2 Git workflow

```bash
git switch -c feature/oop-four-pillars

git add .

git commit -m "Implement four OOP pillars examples"

git push -u origin feature/oop-four-pillars
```

Create a pull request.

Include:

- Implementation overview.
- Design decisions.
- Test results.
- Language comparisons.
- Known limitations.

---

# 15. Testing and Quality Assurance 🧪

## 15.1 Encapsulation testing

Verify that:

- Invalid values are rejected.
- Valid operations work.
- Internal state remains consistent.
- Public operations enforce expected rules.

## 15.2 Abstraction testing

Verify that:

- The public interface behaves as documented.
- Concrete implementations satisfy the interface contract.
- Callers do not depend unnecessarily on internal details.

## 15.3 Inheritance testing

Verify that:

- Derived objects satisfy base-type expectations.
- Overridden methods behave correctly.
- Base-class destruction is safe where polymorphic deletion is supported.

In C++, polymorphic base classes generally need an appropriate virtual destructor when objects may be deleted through base-class pointers.

## 15.4 Polymorphism testing

Verify that:

- The intended implementation is invoked.
- Different implementations produce appropriate behaviour.
- The common interface is respected.
- Unsupported operations fail safely.

---

# 16. Debugging and Code Review 🔍

Consider:

```cpp
class BankAccount {
public:
    double balance;
};
```

Review this design.

### Problem

The balance can be modified without validation.

### Improvement

```cpp
class BankAccount {
private:
    double balance = 0;

public:
    bool deposit(double amount) {
        if (amount <= 0) {
            return false;
        }

        balance += amount;
        return true;
    }
};
```

Now the operation enforces a basic business rule.

### Review this inheritance design

```cpp
class Animal {
public:
    virtual void fly() = 0;
};

class Penguin : public Animal {
};
```

Question:

Should every animal be required to fly?

No.

The abstraction is too restrictive.

A better design separates capabilities from the general animal abstraction.

This is a useful introduction to interface segregation and substitutability.

---

# 17. Industry Applications 🌍

## 17.1 Android development 📱

Android software uses:

- Encapsulation for internal component state.
- Abstraction for repository and service interfaces.
- Inheritance where framework or domain hierarchies are appropriate.
- Polymorphism for interchangeable implementations.

Kotlin also encourages composition and interface-oriented design.

## 17.2 Banking software 🏦

Encapsulation protects account invariants.

Abstraction hides transaction-processing details.

Polymorphism can support different payment mechanisms.

## 17.3 Game development 🎮

Different game entities can share common contracts while implementing specialised behaviour.

However, large game engines often use composition and data-oriented techniques rather than relying entirely on inheritance.

## 17.4 Operating systems and systems software 🖥️

OOP principles can help organise:

- Device interfaces.
- Resource abstractions.
- Storage components.
- Network components.

But systems programming also relies heavily on procedural, generic and data-oriented approaches.

## 17.5 Enterprise software 🏢

Enterprise applications frequently use:

- Encapsulated domain entities.
- Abstract service contracts.
- Interface-based implementations.
- Dependency injection.
- Polymorphic components.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M04-A01

### Project: Multi-Method Payment System

**Training level:** L1 — Guided Developer Training.

### Scenario

A company wants a payment application supporting:

- UPI.
- Credit card.
- Digital wallet.

The system must:

1. Accept payment requests.
2. Validate payment amounts.
3. Process different payment methods.
4. Maintain transaction status.
5. Return payment results.

### Task A — Encapsulation

Protect transaction state and enforce valid payment amounts.

### Task B — Abstraction

Define a common payment interface.

### Task C — Inheritance or interface implementation

Create suitable concrete payment implementations.

### Task D — Polymorphism

Process different payment types through a common interface.

### Task E — Testing

Test:

- Valid payment.
- Invalid amount.
- Unsupported payment.
- Failed transaction.
- Successful transaction.

### Task F — Documentation

Create:

```text
PAYMENT_REQUIREMENTS.md
PAYMENT_DOMAIN_MODEL.md
PAYMENT_INTERFACE_DESIGN.md
PAYMENT_IMPLEMENTATION.md
PAYMENT_TEST_REPORT.md
PAYMENT_ARCHITECTURE_REVIEW.md
```

### Acceptance criteria

- Internal state is controlled.
- Interfaces are clearly defined.
- Implementation responsibilities are separated.
- Polymorphic behaviour works correctly.
- Invalid requests are handled.
- Design decisions are documented.

---

# 19. Engineering Challenge 🚀

## Challenge — Design a Modular Smart Device Ecosystem

### Scenario

You are developing software for a family of smart devices.

Supported devices:

- Smartphones.
- Smart televisions.
- Smart speakers.
- Smart watches.

They share some capabilities but have different specialised behaviours.

### Your mission

Design a system using the four pillars appropriately.

### Suggested conceptual model

```text
                 SMART DEVICE
                      |
             +--------+--------+
             |                 |
             v                 v
        Common Identity    Common State
             |                 |
             +--------+--------+
                      |
               COMMON INTERFACE
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
   Smartphone       TV          Smart Speaker
       |              |              |
       v              v              v
   Specialised    Specialised     Specialised
   Behaviour      Behaviour       Behaviour
```

### Advanced questions

1. Which attributes should be private?
2. Which operations should be public?
3. Which capabilities should be represented through interfaces?
4. Which devices should share a base type?
5. Should every smart device inherit from one large class?
6. Which operations should use runtime polymorphism?
7. Would composition be more appropriate for some components?
8. How would you test each implementation?
9. How would you add a new device without changing unrelated components?
10. How would you prevent invalid device states?

### Expected deliverable

A professional architecture document containing:

- Object model.
- Encapsulation strategy.
- Abstraction interfaces.
- Type relationships.
- Polymorphic operations.
- Design trade-offs.
- Test strategy.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define encapsulation.
2. Define abstraction.
3. Define inheritance.
4. Define polymorphism.
5. Explain public, private and protected access.
6. What is an abstract class?
7. What is a pure virtual function?
8. What is method overriding?
9. What is function overloading?
10. What is runtime polymorphism?

### T2 — Comparison Questions

1. Differentiate encapsulation and abstraction.
2. Differentiate inheritance and composition.
3. Differentiate overloading and overriding.
4. Compare compile-time and runtime polymorphism.
5. Compare abstract classes and interfaces.

### T3 — Logical Questions

1. Why should account balance be encapsulated?
2. Why does a payment system benefit from abstraction?
3. Why is a car an inappropriate subtype of engine?
4. Why should a penguin not automatically inherit a flying requirement?
5. Why can excessive inheritance create tight coupling?

### T4 — Programming Questions

1. Implement a bank account using encapsulation.
2. Create an abstract shape class.
3. Implement single and multilevel inheritance.
4. Demonstrate function overloading.
5. Demonstrate runtime polymorphism.

### T5 — Engineering Questions

Design a payment-processing system using the four pillars.

Explain why each pillar is useful in your design.

## Professional Assessment

| Assessment | Expected capability |
|---|---|
| P1 — Requirement Analysis | Identify design responsibilities |
| P2 — Interface Design | Create meaningful abstractions |
| P3 — Architecture | Select appropriate relationships |
| P4 — Code Review | Identify poor OOP design |
| P5 — Technical Communication | Defend design decisions |

---

# 21. Mastery and Progress Tracker 📈

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 04 checklist

- [ ] Understand encapsulation.
- [ ] Understand access specifiers.
- [ ] Understand data hiding.
- [ ] Understand object invariants.
- [ ] Understand abstraction.
- [ ] Understand abstract classes.
- [ ] Understand interfaces.
- [ ] Understand inheritance.
- [ ] Understand inheritance types.
- [ ] Understand method overriding.
- [ ] Understand polymorphism.
- [ ] Understand function overloading.
- [ ] Understand operator overloading.
- [ ] Understand runtime dispatch.
- [ ] Distinguish all four pillars.
- [ ] Compare C++, Java and Python implementations.
- [ ] Complete the payment laboratory.
- [ ] Complete the professional assignment.
- [ ] Complete the engineering challenge.

### Mastery record

```text
Module: 04

Title:
The Four Pillars of Object-Oriented Programming

Documentation Status: Not Started

Conceptual Mastery: L0
Implementation Mastery: L0
Problem-Solving Mastery: L0
Professional Mastery: L0

Technical Assessment: Pending
Professional Assessment: Pending

Engineering Evidence: Pending

Overall Mastery: L0
```

---

# 22. Completion Criteria and Next Steps 🏁

## 22.1 When is this module complete?

You should be able to:

- Explain the four pillars clearly.
- Implement encapsulation.
- Design useful abstractions.
- Identify appropriate inheritance relationships.
- Implement polymorphic behaviour.
- Distinguish abstraction from encapsulation.
- Distinguish inheritance from composition.
- Understand compile-time and runtime polymorphism.
- Compare different language implementations.
- Review object-oriented designs professionally.

## 22.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| Encapsulation only means making variables private | It is a broader organisation and access-control principle |
| Abstraction and encapsulation are identical | They solve related but different design problems |
| Every class should inherit from another class | Independent classes are perfectly valid |
| Inheritance always improves reuse | Poor inheritance can create tight coupling |
| Overloading is runtime polymorphism | It is generally resolved at compile time |
| Every language uses the same OOP mechanisms | Language models differ |
| Polymorphism requires inheritance in every language | Duck typing and interface-based mechanisms can also provide polymorphic behaviour |
| More abstraction means better architecture | Abstractions should simplify the design |

## 22.3 Next module ➡️

**Module 05 — Object-Oriented Analysis and Problem Modelling.**

Now that you understand the four pillars, we'll learn how to examine a real-world problem and identify:

- Entities.
- Responsibilities.
- Attributes.
- Operations.
- Relationships.
- System boundaries.
- Requirements.
- Initial object models.

We'll move from understanding OOP concepts to designing software systems.

---

# Final Mental Model 🧠

Remember the four pillars using this compact model:

```text
                  OOP
                   |
     +-------------+-------------+
     |             |             |
     v             v             v
 ENCAPSULATION  ABSTRACTION  INHERITANCE
     |             |             |
 Protect         Simplify       Extend
 Internal       External       Related
 State          Interface      Types
     |             |             |
     +-------------+-------------+
                   |
                   v
              POLYMORPHISM
                   |
                   v
          Different Behaviours
           Through Common
              Interfaces
```

The four pillars help developers create software that is easier to understand, extend, test and maintain when applied appropriately.

---

## Module 04 — Final Reminder ❤️

Imagine you're reviewing a developer's code.

You find that:

- Anyone can modify important internal information.
- Every component knows unnecessary implementation details.
- The same code is duplicated everywhere.
- Adding a new implementation requires rewriting existing code.

You should immediately recognise opportunities for better object-oriented design. 🧠

But remember something equally important: **the goal is not to use all four pillars everywhere. The goal is to use the right concepts where they solve real engineering problems.** 💗

Protect the inside. Simplify the outside. Model genuine relationships. Support different behaviours. 

That's the heart of good object-oriented design. 🏛️🚀# Module 04 — The Four Pillars of Object-Oriented Programming 🏛️

![Module](https://img.shields.io/badge/Module-04-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-The%20Four%20Pillars%20of%20OOP-6c9bcf)
![Approach](https://img.shields.io/badge/Approach-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** Good object-oriented software protects its internal state, exposes meaningful interfaces, models reusable relationships and allows behaviour to vary without unnecessarily coupling components. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 Why do we need the four pillars? 🤔

Imagine you're building a banking application. 🏦

A bank account contains information such as:

- Account number.
- Account holder.
- Balance.
- Account status.

Now imagine that anyone can directly modify the balance.

Someone could execute:

```cpp
account.balance = -1000000;
```

Would that be acceptable?

Obviously not. 😭

The system needs rules to protect its information.

Now imagine that a customer wants to withdraw money.

Should the customer need to understand every internal banking operation, database query and security check?

No.

The customer should interact through a simple operation such as:

```cpp
account.withdraw(500);
```

Now imagine that the bank introduces different account types:

- Savings account.
- Current account.
- Salary account.

Each account may follow different rules.

We need a design that can represent these differences without duplicating everything.

This is where the four pillars become useful.

## 1.2 The four pillars

| Pillar | Central idea | Simple question |
|---|---|---|
| Encapsulation | Protect and organise data with behaviour | How do we control access? |
| Abstraction | Expose essential features and hide implementation details | What does the user need to know? |
| Inheritance | Derive specialised types from existing types | What can be reused and extended? |
| Polymorphism | Allow different implementations behind a common interface | How can one instruction produce different behaviour? |

### The four-pillar mental model

```text
                  OOP
                   |
        +----------+----------+
        |          |          |
        v          v          v
   ENCAPSULATION ABSTRACTION INHERITANCE
        |          |          |
        +----------+----------+
                   |
                   v
             POLYMORPHISM
```

This diagram introduces the four concepts together; it does not mean that polymorphism depends exclusively on the other three.

## 1.3 Learning objectives

### Technical objectives 💻

After completing this module, you should be able to:

1. Define all four pillars of OOP.
2. Explain encapsulation.
3. Understand access control.
4. Explain data hiding.
5. Understand abstraction.
6. Distinguish abstraction from encapsulation.
7. Explain inheritance.
8. Understand base and derived classes.
9. Understand inheritance relationships.
10. Explain polymorphism.
11. Distinguish compile-time and runtime polymorphism.
12. Understand method overriding and overloading.
13. Compare the four pillars across programming languages.
14. Implement all four pillars in C++, Java and Python.
15. Identify situations where inheritance is inappropriate.
16. Understand how the pillars contribute to software maintainability.

### Professional objectives 🧑🏻‍💻

You should also be able to:

- Protect sensitive application state.
- Design clear interfaces.
- Avoid unnecessary implementation exposure.
- Identify reusable components.
- Design extensible software.
- Evaluate inheritance versus composition.
- Reduce unnecessary coupling.
- Participate in design and code reviews.
- Justify object-oriented design decisions.

---

# 02. Prerequisites and Knowledge Connections 🔗

Before we start, let's connect the previous modules.

| Previous concept | Connection to this module |
|---|---|
| Class | Provides a type definition |
| Object | Contains identity, state and behaviour |
| Attributes | Store object information |
| Methods | Define operations |
| State | Can be protected through encapsulation |
| Object interaction | Can happen through abstraction-based interfaces |
| Object relationships | Include inheritance and composition |
| Programming paradigms | Help determine whether OOP is appropriate |

Remember our Module 03 example:

```cpp
class Student {
public:
    int age;

    void introduce() {
        std::cout << age;
    }
};
```

We know that:

- `Student` is a class.
- `age` is an attribute.
- `introduce()` is a method.

But there is a problem.

The attribute is publicly accessible.

Any code with access to the object can modify it directly.

The four pillars help us design more controlled and reusable systems.

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 Software without proper OOP design

Imagine a large university application.

It manages:

- Students.
- Faculty.
- Departments.
- Courses.
- Examination results.
- Payments.

Without proper design, developers might create:

- Publicly accessible data everywhere.
- Repeated code.
- Complicated conditional statements.
- Strong dependencies between components.
- Uncontrolled state modifications.

As the application grows, maintaining it becomes increasingly difficult.

## 3.2 Software with well-designed OOP

A better system may provide:

- Controlled access to important information.
- Simple interfaces for complex operations.
- Shared structures for genuinely related entities.
- Different implementations behind common interfaces.

These are the benefits we are going to explore.

## 3.3 Real-world analogy

Imagine a modern car. 🚗

You can:

- Press the accelerator.
- Apply the brakes.
- Turn the steering wheel.

You don't need to directly manipulate the engine's internal components.

Different vehicle models can also respond differently to the same driving instruction.

This gives us an intuitive starting point for understanding the four pillars.

---

# 04. Conceptual Foundations 📚

# 4.1 Pillar One — Encapsulation 🔐

## 4.1.1 What is encapsulation?

Encapsulation is the OOP principle of combining related data and operations into a unit while controlling how that internal state can be accessed or modified.

Let's break that definition into simple parts.

**Data:** Information stored by an object.

**Operations:** Actions performed by an object.

**Access control:** Rules determining which parts of the program can access particular members.

Encapsulation brings these ideas together.

### Real-world analogy: Medicine capsule 💊

A medicine capsule contains its contents inside a protective outer structure.

You don't normally interact with each internal ingredient independently.

You use the capsule as a controlled unit.

Similarly, an object can keep its internal information behind a defined interface.

### Visualisation

```text
               OBJECT
          +----------------+
          |                |
          |   INTERNAL     |
          |     DATA       |
          |                |
          |   OPERATIONS   |
          |                |
          +----------------+
                  |
                  v
           CONTROLLED ACCESS
                  |
          +-------+-------+
          |               |
          v               v
       Allowed         Rejected
       operation       operation
```

## 4.1.2 Why is encapsulation important?

Consider this poorly designed bank account:

```cpp
class BankAccount {
public:
    double balance;
};
```

Anyone with access to the object can modify its balance.

```cpp
BankAccount account;

account.balance = -50000;
```

This is dangerous because the class has no control over the modification.

A better design:

```cpp
#include <iostream>

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(1000);

    std::cout << account.getBalance();

    return 0;
}
```

Output:

```text
1000
```

Now the internal balance cannot be modified directly through ordinary external access.

The object controls its own state through its public interface.

## 4.1.3 Access specifiers

C++ provides three major access specifiers.

### Public

Members declared `public` can be accessed through the class's accessible interface.

```cpp
public:
    int age;
```

### Private

Members declared `private` can be accessed by member functions and friends, subject to C++ access rules.

```cpp
private:
    double balance;
```

### Protected

Members declared `protected` can be accessed by the class's member functions, friends and applicable derived-class members.

```cpp
protected:
    int id;
```

### Comparison

| Access specifier | Same class | Derived class | Unrelated external code |
|---|---|---|---|
| Public | Yes | Yes | Yes |
| Protected | Yes | Yes, subject to language rules | No |
| Private | Yes | No direct access | No |

**Important:** C++ access control also depends on inheritance mode and the exact expression being used.

## 4.1.4 Encapsulation versus data hiding

These terms are related, but not identical.

**Encapsulation** is the broader design principle of organising data and behaviour behind controlled boundaries.

**Data hiding** is the restriction of direct access to implementation details.

For example:

```cpp
class Student {
private:
    int age;

public:
    void setAge(int value) {
        if (value > 0 && value <= 120) {
            age = value;
        }
    }

    int getAge() const {
        return age;
    }
};
```

Here:

- The class combines data and behaviour.
- The age is hidden from direct external access.
- The setter enforces a validity rule.
- The getter exposes controlled read access.

## 4.1.5 Encapsulation protects invariants

An invariant is a condition that must remain true for a valid object.

Consider:

```text
Bank account balance must follow
the account's permitted balance rules.
```

Or:

```text
Battery percentage must remain
between 0 and 100.
```

A properly designed object should prevent invalid operations from violating its invariants.

Example:

```cpp
class Smartphone {
private:
    int battery = 50;

public:
    void setBattery(int value) {
        if (value >= 0 && value <= 100) {
            battery = value;
        }
    }

    int getBattery() const {
        return battery;
    }
};
```

The class controls how battery state changes.

## 4.1.6 Encapsulation in other languages

### Java

```java
class BankAccount {
    private double balance;

    public void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    public double getBalance() {
        return balance;
    }
}
```

### Python

Python does not enforce private instance attributes in the same way as C++ or Java.

A leading underscore indicates that an attribute is intended for internal use by convention.

```python
class BankAccount:
    def __init__(self):
        self._balance = 0

    def deposit(self, amount):
        if amount > 0:
            self._balance += amount

    def get_balance(self):
        return self._balance
```

Python also supports name mangling for identifiers beginning with two leading underscores.

However, this is not absolute security or strict access restriction.

### C#

```csharp
public class BankAccount
{
    private decimal balance;

    public void Deposit(decimal amount)
    {
        if (amount > 0)
            balance += amount;
    }

    public decimal GetBalance()
    {
        return balance;
    }
}
```

## 4.1.7 Advantages of encapsulation

- Protects internal state.
- Enforces business rules.
- Reduces accidental modifications.
- Makes components easier to maintain.
- Reduces unnecessary dependencies.
- Allows implementation changes behind stable interfaces.

## 4.1.8 Limitations and mistakes

Encapsulation can be poorly designed.

Examples:

- Making every field private without considering actual requirements.
- Creating unnecessary getters and setters for every attribute.
- Hiding important behaviour behind confusing interfaces.
- Making classes unnecessarily difficult to test.

**Professional principle:** Encapsulation should protect meaningful invariants and clarify responsibilities, not simply make every variable private.

---

# 4.2 Pillar Two — Abstraction 🎭

## 4.2.1 What is abstraction?

Abstraction is the process of exposing essential features while hiding unnecessary implementation details.

Let's use a smartphone.

You tap the camera icon.

The camera application opens.

You press the capture button.

A photograph is created.

Do you need to understand:

- Sensor readout?
- Image signal processing?
- Exposure calculations?
- Memory allocation?
- Image encoding?
- Hardware communication?

No.

You interact through a simple interface.

That's abstraction.

### Visualisation

```text
                 USER
                   |
                   v
           SIMPLE INTERFACE
                   |
             capturePhoto()
                   |
                   v
          +------------------+
          | INTERNAL SYSTEM  |
          |                  |
          | Sensor           |
          | Image Processing |
          | Memory           |
          | Encoding         |
          +------------------+
                   |
                   v
              PHOTOGRAPH
```

The user sees the required operation, not every internal mechanism.

## 4.2.2 Abstraction in programming

Consider:

```cpp
class PaymentSystem {
public:
    void makePayment(double amount);
};
```

A user of this interface only needs to understand how to request a payment.

The implementation may involve:

- Authentication.
- Payment validation.
- Network communication.
- Bank integration.
- Transaction recording.
- Error handling.

These details can remain hidden behind the interface.

## 4.2.3 Abstract classes in C++

An abstract class is a class that cannot be instantiated directly because it contains at least one pure virtual function.

Example:

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() = 0;

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!";
    }
};

int main() {
    Dog dog;

    dog.makeSound();

    return 0;
}
```

Output:

```text
Woof!
```

Here:

```cpp
virtual void makeSound() = 0;
```

declares a pure virtual function.

The `Animal` class defines an abstraction that derived classes must implement.

## 4.2.4 Interfaces in Java

Java provides interfaces as a major mechanism for abstraction.

```java
interface Payment {
    void processPayment(double amount);
}

class UpiPayment implements Payment {
    public void processPayment(double amount) {
        System.out.println("Processing UPI payment");
    }
}
```

The interface describes a contract.

The implementing class provides the behaviour.

## 4.2.5 Abstraction using Python

Python does not require every abstraction to use a formal interface.

It supports abstract base classes through the `abc` module.

```python
from abc import ABC, abstractmethod

class Animal(ABC):

    @abstractmethod
    def make_sound(self):
        pass


class Dog(Animal):

    def make_sound(self):
        return "Woof!"
```

The `Animal` abstraction establishes a required operation.

`Dog` supplies its implementation.

Python also supports structural typing and protocols, which we will study later.

## 4.2.6 Levels of abstraction

Imagine a computer system.

```text
HIGH LEVEL
    |
    v
User Application
    |
    v
Operating System
    |
    v
Hardware Interface
    |
    v
Processor and Devices
    |
    v
LOW LEVEL
```

At a higher level, a developer may call:

```cpp
file.open();
```

They do not need to manually control every underlying storage operation.

Abstraction allows developers to work at an appropriate level of detail.

## 4.2.7 Advantages of abstraction

- Reduces unnecessary complexity.
- Provides clear interfaces.
- Hides implementation details.
- Supports modularity.
- Allows implementation changes.
- Makes large systems easier to reason about.

## 4.2.8 Common mistakes

- Creating abstractions that do not simplify anything.
- Hiding important behaviour.
- Designing interfaces with too many unrelated responsibilities.
- Making abstractions so general that they become difficult to understand.

**Professional principle:** An abstraction should make the correct operation easier to understand and use.

---

# 4.3 Encapsulation versus Abstraction 🔍

Students frequently confuse these two concepts.

Let's settle this permanently. 😭

Imagine a television remote.

### Encapsulation

The remote contains internal electronic components.

Its implementation is organised behind a controlled interface.

### Abstraction

You see simple buttons:

- Power.
- Volume.
- Channel.

You do not need to understand every electronic mechanism.

### Comparison

| Encapsulation | Abstraction |
|---|---|
| Organises data and behaviour behind controlled boundaries | Exposes essential features and hides unnecessary details |
| Focuses on controlled access | Focuses on essential interfaces |
| Helps protect internal state | Helps manage complexity |
| Uses access control and class design | Uses interfaces, abstract classes and suitable API design |
| Example: private bank balance | Example: `withdraw()` operation |

### Memory trick 🧠

**Encapsulation = Protect the inside.**

**Abstraction = Simplify the outside.**

They complement each other, but they are not identical.

---

# 4.4 Pillar Three — Inheritance 🌳

## 4.4.1 What is inheritance?

Inheritance is an OOP mechanism through which one class derives from another and acquires or specialises its accessible members.

Let's use a simple family-tree analogy.

A child inherits certain characteristics from their parents.

Similarly, a derived class can inherit characteristics and behaviour from a base class.

### Visualisation

```text
                 VEHICLE
                    |
          +---------+---------+
          |                   |
          v                   v
         CAR             MOTORCYCLE
          |                   |
      Four wheels         Two wheels
      Car-specific        Bike-specific
      features            features
```

The general concept is `Vehicle`.

`Car` and `Motorcycle` are specialised types.

## 4.4.2 Base class and derived class

The class being inherited from is called the base class in C++.

The class that inherits is called the derived class.

Example:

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

The `Car` class can use the accessible `start()` operation inherited from `Vehicle`.

It also provides its own `drive()` operation.

## 4.4.3 Why do we use inheritance?

Imagine that we have:

```text
Car
Motorcycle
Truck
Bus
```

All these entities may share characteristics:

- Start.
- Stop.
- Speed.
- Movement.

Instead of repeating every shared definition, we can model a suitable common base type.

However, inheritance should represent a genuine type relationship.

## 4.4.4 The IS-A relationship

Inheritance commonly models an IS-A relationship.

Examples:

```text
Car IS-A Vehicle.
Dog IS-A Animal.
SavingsAccount IS-A BankAccount.
```

But consider:

```text
Car HAS-A Engine.
```

A car is not an engine.

It contains or uses an engine.

This is a composition relationship, not inheritance.

### Visual distinction

```text
INHERITANCE

Car
 |
 | IS-A
 v
Vehicle


COMPOSITION

Car
 |
 | HAS-A
 v
Engine
```

This distinction is extremely important for professional software design.

## 4.4.5 Types of inheritance in C++

### Single inheritance

One derived class inherits from one base class.

```text
      Animal
         |
         v
        Dog
```

```cpp
class Animal {};
class Dog : public Animal {};
```

### Multilevel inheritance

A class derives from another derived class.

```text
      LivingBeing
           |
           v
         Animal
           |
           v
          Dog
```

```cpp
class LivingBeing {};
class Animal : public LivingBeing {};
class Dog : public Animal {};
```

### Hierarchical inheritance

Multiple derived classes inherit from the same base class.

```text
         Vehicle
        /   |   \
       /    |    \
     Car   Bus   Bike
```

### Multiple inheritance

One class inherits from multiple base classes.

```text
       Camera      Phone
           \       /
            \     /
           SmartPhone
```

```cpp
class Camera {};
class Phone {};

class SmartPhone : public Camera, public Phone {};
```

### Hybrid inheritance

A combination of inheritance forms.

Its exact structure depends on the class hierarchy.

## 4.4.6 Access modes in C++ inheritance

C++ supports:

- Public inheritance.
- Protected inheritance.
- Private inheritance.

For a public base member:

| Inheritance mode | Accessibility in derived class | Accessibility through derived object |
|---|---|---|
| Public | Public | Public |
| Protected | Protected | Not directly public |
| Private | Private | Not directly public |

Private base-class members are not directly accessible by derived-class member functions.

The base class's own access rules still apply.

Public inheritance is commonly used to represent an IS-A relationship.

## 4.4.7 Method overriding

A derived class can provide a specialised implementation of an inherited virtual function.

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() {
        std::cout << "Some animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!\n";
    }
};
```

Here:

- `Animal` defines the general behaviour.
- `Dog` provides a specialised implementation.
- `override` confirms that the function overrides a virtual base-class function.

## 4.4.8 Advantages of inheritance

- Reuses suitable shared behaviour.
- Models specialised types.
- Supports polymorphism.
- Reduces duplication in appropriate hierarchies.
- Establishes relationships between types.

## 4.4.9 Disadvantages and risks

- Deep hierarchies can become difficult to understand.
- Base-class changes can affect derived classes.
- Inheritance can create tight coupling.
- Poor IS-A relationships produce confusing designs.
- Multiple inheritance can introduce ambiguity and complexity.

**Professional principle:** Use inheritance when a genuine subtype relationship exists, not simply because two classes share a few variables.

---

# 4.5 Pillar Four — Polymorphism 🎭

## 4.5.1 What is polymorphism?

Polymorphism means "many forms".

In OOP, polymorphism allows a common interface or operation to represent different behaviours depending on the applicable type or implementation.

Imagine a universal remote.

You press the power button.

A television turns on.

An air conditioner responds to its power command.

The same conceptual instruction produces different device-specific behaviour.

That's the intuition behind polymorphism.

### Visualisation

```text
                 COMMON COMMAND
                    powerOn()
                       |
             +---------+---------+
             |         |         |
             v         v         v
          Television  AC       Speaker
             |         |         |
             v         v         v
          TV-specific AC-specific Audio-specific
           response    response   response
```

## 4.5.2 Types of polymorphism

Two commonly taught categories are:

1. Compile-time polymorphism.
2. Runtime polymorphism.

---

## 4.5.3 Compile-time polymorphism

Compile-time polymorphism is resolved during compilation.

Common mechanisms include:

- Function overloading.
- Operator overloading.
- Templates in C++.

### Function overloading

Multiple functions can have the same name but different parameter lists.

```cpp
#include <iostream>

class Calculator {
public:
    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }
};

int main() {
    Calculator calculator;

    std::cout << calculator.add(2, 3) << '\n';
    std::cout << calculator.add(2.5, 3.5);

    return 0;
}
```

Output:

```text
5
6
```

The compiler selects the appropriate overload based on the arguments and overload-resolution rules.

**Important:** Functions cannot be overloaded solely by changing their return type.

### Operator overloading

C++ allows certain operators to be given user-defined meanings for user-defined types.

```cpp
#include <iostream>

class Number {
public:
    int value;

    Number(int v) : value(v) {}

    Number operator+(const Number& other) const {
        return Number(value + other.value);
    }
};

int main() {
    Number a(10);
    Number b(20);

    Number result = a + b;

    std::cout << result.value;

    return 0;
}
```

Output:

```text
30
```

The `+` operator has been defined for the `Number` class.

### Templates

Templates support generic programming.

```cpp
#include <iostream>

template <typename T>
T add(T a, T b) {
    return a + b;
}

int main() {
    std::cout << add(10, 20) << '\n';
    std::cout << add(2.5, 3.5);

    return 0;
}
```

Templates are often discussed under compile-time polymorphism in introductory C++ courses, although generic programming is a broader concept.

---

## 4.5.4 Runtime polymorphism

Runtime polymorphism allows the appropriate implementation to be selected during program execution.

In C++, it is commonly achieved through virtual functions and base-class pointers or references.

Example:

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() {
        std::cout << "Animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!\n";
    }
};

class Cat : public Animal {
public:
    void makeSound() override {
        std::cout << "Meow!\n";
    }
};

int main() {
    Dog dog;
    Cat cat;

    Animal* animal1 = &dog;
    Animal* animal2 = &cat;

    animal1->makeSound();
    animal2->makeSound();

    return 0;
}
```

Output:

```text
Woof!
Meow!
```

Why does this happen?

Both pointers have the static type:

```cpp
Animal*
```

But they refer to different derived objects.

Because `makeSound()` is virtual, the appropriate overridden implementation is selected according to the actual object's dynamic type.

### Runtime dispatch visualisation

```text
             Animal*
                |
        +-------+-------+
        |               |
        v               v
       Dog             Cat
        |               |
        v               v
    makeSound()     makeSound()
        |               |
        v               v
      Woof!            Meow!
```

## 4.5.5 The role of virtual functions

In C++, the `virtual` keyword enables dynamic dispatch for applicable virtual member functions.

Without virtual dispatch, calling an overridden function through a base pointer or reference generally uses the statically selected base implementation.

Example:

```cpp
class Animal {
public:
    void makeSound() {
        std::cout << "Animal sound";
    }
};
```

If `Dog` hides this function, a call through an `Animal*` does not automatically select `Dog::makeSound()`.

Adding `virtual` changes the dispatch behaviour.

## 4.5.6 Method overriding versus method overloading

| Overloading | Overriding |
|---|---|
| Same function name with different parameter lists | Derived class provides a replacement implementation of an inherited virtual function |
| Commonly associated with compile-time resolution | Supports runtime polymorphism |
| Can occur in the same class | Requires an applicable inheritance relationship |
| Different signatures | Matching virtual function signature, subject to language rules |

## 4.5.7 Polymorphism in Java

Java supports runtime polymorphism through method overriding.

```java
class Animal {
    void makeSound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    @Override
    void makeSound() {
        System.out.println("Woof!");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal animal = new Dog();

        animal.makeSound();
    }
}
```

Output:

```text
Woof!
```

The reference has type `Animal`, but the actual object is `Dog`.

## 4.5.8 Polymorphism in Python

Python supports polymorphic behaviour through dynamic method lookup and duck typing.

```python
class Dog:
    def make_sound(self):
        return "Woof!"


class Cat:
    def make_sound(self):
        return "Meow!"


def make_animal_sound(animal):
    print(animal.make_sound())


make_animal_sound(Dog())
make_animal_sound(Cat())
```

Output:

```text
Woof!
Meow!
```

The function works with different objects that provide the required operation.

Python does not require these classes to inherit from the same base class.

This is an example of duck typing.

## 4.5.9 Advantages of polymorphism

- Supports flexible software design.
- Allows common interfaces.
- Reduces repeated conditional logic in appropriate designs.
- Makes systems extensible.
- Helps separate callers from concrete implementations.
- Supports interchangeable components.

## 4.5.10 Common mistakes

- Assuming every method with the same name is runtime polymorphism.
- Forgetting `virtual` in C++ when dynamic dispatch is required.
- Confusing overloading and overriding.
- Using inheritance only to obtain polymorphism.
- Designing overly complicated class hierarchies.

**Professional principle:** Polymorphism is most valuable when different implementations can be used through a stable common contract.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Encapsulation as controlled state transition

Consider an object state:

```text
S = Current account balance
```

An operation:

```text
deposit(amount)
```

produces:

```text
S(next) = S(current) + amount
```

But the operation must satisfy:

```text
amount > 0
```

Encapsulation controls how this state transition occurs.

## 5.2 Abstraction as an interface

We can represent an interface as a set of available operations.

For example:

```text
Payment Interface:

processPayment()
refundPayment()
getStatus()
```

The user of the interface depends on these operations rather than the concrete implementation details.

## 5.3 Inheritance as a type relationship

Suppose:

```text
Dog IS-A Animal
```

Then `Dog` can be treated as an `Animal` in contexts where the subtype relationship is valid.

This idea supports substitutability.

## 5.4 Polymorphism as implementation selection

Let:

```text
f(x)
```

represent an operation defined by a common interface.

Different object types can provide different implementations:

```text
f(Dog) = Dog-specific behaviour

f(Cat) = Cat-specific behaviour
```

The calling code can use a common operation without manually selecting every implementation.

## 5.5 Substitutability and the Liskov Substitution Principle

The Liskov Substitution Principle is a SOLID design principle introduced formally in Module 37.

Its basic intuition:

A derived type should be usable wherever its base type is expected without breaking the correctness of the program.

For example, if a function accepts an `Animal`, it should not unexpectedly fail when given a valid `Dog`.

Inheritance is not automatically good merely because the language permits it.

The behaviour of the derived class must remain consistent with the expectations established by the base abstraction.

---

# 06. Internal Working and Architecture ⚙️

## 6.1 How do the four pillars work together?

Let's design a simplified payment system.

### Encapsulation

The payment's internal status is controlled.

### Abstraction

The application uses a common payment interface.

### Inheritance or interface implementation

Different payment types provide specialised implementations.

### Polymorphism

The application can process different payment implementations through the common interface.

### Architecture

```text
                  PAYMENT CLIENT
                        |
                        v
                 PAYMENT INTERFACE
                        |
              +---------+---------+
              |         |         |
              v         v         v
             UPI       Card      Wallet
              |         |         |
              v         v         v
           UPI Impl  Card Impl  Wallet Impl
              |         |         |
              +---------+---------+
                        |
                        v
                 PAYMENT RESULT
```

Each implementation controls its own internal state and exposes the required operations.

## 6.2 Important architectural distinction

The four pillars are concepts, not mandatory architectural layers.

You do not need to use all four in every class.

For example:

- A simple immutable value type may need little encapsulation logic.
- A utility class may not need inheritance.
- A small application may not need runtime polymorphism.
- A simple function may provide a perfectly good abstraction.

Use the pillars where they improve the design.

---

# 07. Multi-Language Concept Comparison 🌐

Different programming languages support the four pillars through different mechanisms.

| Language | Encapsulation | Abstraction | Inheritance / alternatives | Polymorphism |
|---|---|---|---|---|
| C++ | Access specifiers | Abstract classes, interfaces through design | Class inheritance | Virtual functions, overloading |
| Java | Access modifiers | Interfaces, abstract classes | Class and interface inheritance | Overriding, overloading |
| Python | Naming conventions, properties, descriptors | ABCs and protocols | Class inheritance and mixins | Dynamic dispatch, duck typing |
| C# | Access modifiers, properties | Interfaces and abstract classes | Class and interface inheritance | Overriding, overloading |
| TypeScript | Access modifiers and structural typing | Interfaces and abstract classes | Class inheritance and interfaces | Structural and subtype polymorphism |
| Kotlin | Visibility modifiers | Interfaces and abstract classes | Class inheritance, interfaces | Overriding, overloading |
| Swift | Access control | Protocols and abstractions | Class inheritance, protocol conformance | Dynamic dispatch and protocol-based mechanisms |
| Rust | Module privacy and visibility | Traits | Composition and traits rather than class inheritance | Trait-based polymorphism |
| Go | Package visibility and encapsulation | Interfaces | Composition and embedding | Interface-based polymorphism |

**Important:** These languages do not implement OOP identically.

Rust and Go, for example, do not use conventional class inheritance.

Swift also places considerable emphasis on protocols and value types.

We will explore these differences in Stage V.

---

# 08. Language-Specific Implementation Laboratory 💻

## Lab 01 — Encapsulation in C++

```cpp
#include <iostream>

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    bool withdraw(double amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }

        balance -= amount;
        return true;
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(1000);
    account.withdraw(300);

    std::cout << account.getBalance();

    return 0;
}
```

Expected output:

```text
700
```

## Lab 02 — Abstraction in C++

```cpp
#include <iostream>
#include <memory>
#include <vector>

class Shape {
public:
    virtual double area() const = 0;

    virtual ~Shape() = default;
};

class Rectangle : public Shape {
private:
    double width;
    double height;

public:
    Rectangle(double w, double h)
        : width(w), height(h) {}

    double area() const override {
        return width * height;
    }
};

int main() {
    std::vector<std::unique_ptr<Shape>> shapes;

    shapes.push_back(
        std::make_unique<Rectangle>(5, 4)
    );

    std::cout << shapes[0]->area();

    return 0;
}
```

Expected output:

```text
20
```

The caller uses the abstract `Shape` interface without needing to know every implementation detail.

## Lab 03 — Inheritance in Java

```java
class Vehicle {
    void start() {
        System.out.println("Vehicle started");
    }
}

class Car extends Vehicle {
    void drive() {
        System.out.println("Car is moving");
    }
}

public class Main {
    public static void main(String[] args) {
        Car car = new Car();

        car.start();
        car.drive();
    }
}
```

## Lab 04 — Polymorphism in Python

```python
class Shape:
    def area(self):
        raise NotImplementedError


class Rectangle(Shape):
    def __init__(self, width, height):
        self.width = width
        self.height = height

    def area(self):
        return self.width * self.height


class Circle(Shape):
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14159 * self.radius ** 2


shapes = [
    Rectangle(5, 4),
    Circle(3)
]

for shape in shapes:
    print(shape.area())
```

Both objects respond to the same operation, `area()`, using different implementations.

---

# 09. Innovative Visualisation and Interactive Learning 🎨

## 9.1 Four-pillar building model 🏛️

Imagine that you're constructing a software building.

Each pillar provides a different capability.

```text
             SOFTWARE BUILDING
          ______________________
         |                      |
         |   APPLICATION LOGIC  |
         |______________________|
           |       |       |
           |       |       |
           |       |       |
        ENCAP.  ABSTR.  INHERITANCE
           |       |       |
           |       |       |
           +-------+-------+
                   |
             POLYMORPHISM
                   |
                FOUNDATION
```

Think of the four pillars as complementary design principles that support a well-organised object-oriented system.

## 9.2 Interactive four-pillar explorer

Explore how the same banking application uses each pillar differently. 🏦







## 9.3 Object-oriented design decision map

When designing a component, ask:

```text
               WHAT IS THE REQUIREMENT?
                         |
                         v
             Does it contain important
                  internal state?
                         |
              +----------+----------+
              |                     |
             YES                    NO
              |                     |
              v                     v
        Consider control       Consider a simple
        through encapsulation  function or interface
              |
              v
       Is implementation complexity
           unnecessary to callers?
              |
              v
       Consider abstraction
              |
              v
       Is there a genuine subtype
             relationship?
              |
              v
       Consider inheritance or
       interface-based alternatives
              |
              v
       Must implementations be
         interchangeable?
              |
              v
       Consider polymorphism
```

This is a thinking aid, not a mandatory design algorithm.

---

# 10. Practical Coding Laboratory 🧪

## Lab 01 — Secure Banking Application

### Objective

Implement encapsulation and controlled state transitions.

Requirements:

- Private account balance.
- Deposit operation.
- Withdrawal operation.
- Balance enquiry.
- Validation for invalid transactions.

Test cases:

| Operation | Expected result |
|---|---|
| Deposit ₹1000 | Balance ₹1000 |
| Withdraw ₹300 | Balance ₹700 |
| Deposit -₹500 | Rejected |
| Withdraw ₹2000 | Rejected |

Implement in C++ and Java.

## Lab 02 — Shape Abstraction

Create an abstract `Shape` type.

Implement:

- Rectangle.
- Circle.
- Triangle.

Each should provide an area calculation.

Compare how different shapes expose the same general operation.

## Lab 03 — Vehicle Inheritance

Create:

```text
Vehicle
Car
Bike
Truck
```

Identify:

- Shared behaviour.
- Specialised behaviour.
- Appropriate inheritance relationships.

Then explain whether every shared operation should necessarily be inherited.

## Lab 04 — Runtime Polymorphism

Create an `Animal` base type.

Implement:

- Dog.
- Cat.
- Cow.

Use a common interface to invoke their sound-producing behaviour.

## Lab 05 — Cross-Language Comparison

Implement a simple payment abstraction in:

- C++.
- Java.
- Python.

Compare:

- Access control.
- Interfaces.
- Method overriding.
- Dynamic dispatch.
- Type restrictions.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 Choosing the correct pillar

Consider the following situations.

| Situation | Relevant pillar |
|---|---|
| Prevent direct modification of account balance | Encapsulation |
| Hide payment-processing implementation | Abstraction |
| Represent a savings account as a specialised bank account | Inheritance |
| Support multiple payment implementations through one interface | Polymorphism |

## 11.2 The inheritance trap

Imagine these classes:

```text
Bird
  |
  +-- Sparrow
  |
  +-- Penguin
```

Now suppose the base class contains:

```cpp
virtual void fly();
```

The design becomes problematic because penguins cannot fly.

This demonstrates an important engineering lesson:

A relationship that looks correct conceptually may become incorrect when behaviour is considered.

A better design might separate flying capability into an interface or capability abstraction.

For example:

```text
Bird
 |
 +-- Sparrow
 |
 +-- Penguin

Flyable
 |
 +-- Sparrow
```

This is an introductory example of designing around actual capabilities.

## 11.3 Composition versus inheritance

Consider:

```text
Car HAS-A Engine.
```

A car contains or uses an engine.

It should not inherit from `Engine`.

Example:

```cpp
class Engine {
public:
    void start() {}
};

class Car {
private:
    Engine engine;

public:
    void startCar() {
        engine.start();
    }
};
```

This demonstrates composition.

Composition is often preferable when a component uses another component rather than being a specialised form of it.

We will investigate this more deeply in Module 21.

---

# 12. Requirements and Design Exercise 📋

## Exercise — University Management System

### Scenario

A university wants to manage:

- Students.
- Faculty.
- Courses.
- Departments.

### Task A — Encapsulation

Determine which information should have controlled access.

Examples:

- Student ID.
- Examination marks.
- Faculty records.
- Course registration status.

### Task B — Abstraction

Define suitable interfaces for:

- Result management.
- Course registration.
- Notification delivery.

### Task C — Inheritance

Identify genuine subtype relationships.

For example:

```text
UniversityMember
       |
   +---+---+
   |       |
Student   Faculty
```

Check whether the shared behaviour is genuinely valid for both types.

### Task D — Polymorphism

Implement different notification channels:

- Email.
- SMS.
- Application notification.

Each should support a common operation such as:

```text
send(message)
```

### Deliverables

```text
OOP_PILLAR_ANALYSIS.md
ENCAPSULATION_DESIGN.md
ABSTRACTION_DESIGN.md
INHERITANCE_DESIGN.md
POLYMORPHISM_DESIGN.md
```

---

# 13. Software Development Workflow 🏗️

## 13.1 Professional development sequence

```text
          RECEIVE REQUIREMENT
                   |
                   v
             ANALYSE DATA
                   |
                   v
          IDENTIFY RESPONSIBILITIES
                   |
                   v
          DEFINE OBJECT BOUNDARIES
                   |
                   v
          DESIGN PUBLIC INTERFACES
                   |
                   v
          PROTECT INTERNAL STATE
                   |
                   v
        IDENTIFY GENUINE TYPE RELATIONS
                   |
                   v
          DEFINE COMMON CONTRACTS
                   |
                   v
             IMPLEMENT SYSTEM
                   |
                   v
             TEST AND REVIEW
```

## 13.2 Design review questions

Before approving an implementation, ask:

**Encapsulation:**

- Can invalid state be created?
- Are access boundaries meaningful?

**Abstraction:**

- Is the public interface understandable?
- Are unnecessary details hidden?

**Inheritance:**

- Is the subtype relationship valid?
- Does the derived type preserve the base contract?

**Polymorphism:**

- Are implementations genuinely interchangeable?
- Is dynamic dispatch actually needed?

---

# 14. Git and GitHub Practice 🐙

## 14.1 Suggested laboratory structure

```text
oop-four-pillars-lab/
│
├── README.md
│
├── encapsulation/
│   ├── cpp/
│   └── java/
│
├── abstraction/
│   ├── cpp/
│   └── java/
│
├── inheritance/
│   ├── cpp/
│   └── java/
│
├── polymorphism/
│   ├── cpp/
│   └── python/
│
└── documentation/
    ├── DESIGN_ANALYSIS.md
    └── IMPLEMENTATION_COMPARISON.md
```

## 14.2 Git workflow

```bash
git switch -c feature/oop-four-pillars

git add .

git commit -m "Implement four OOP pillars examples"

git push -u origin feature/oop-four-pillars
```

Create a pull request.

Include:

- Implementation overview.
- Design decisions.
- Test results.
- Language comparisons.
- Known limitations.

---

# 15. Testing and Quality Assurance 🧪

## 15.1 Encapsulation testing

Verify that:

- Invalid values are rejected.
- Valid operations work.
- Internal state remains consistent.
- Public operations enforce expected rules.

## 15.2 Abstraction testing

Verify that:

- The public interface behaves as documented.
- Concrete implementations satisfy the interface contract.
- Callers do not depend unnecessarily on internal details.

## 15.3 Inheritance testing

Verify that:

- Derived objects satisfy base-type expectations.
- Overridden methods behave correctly.
- Base-class destruction is safe where polymorphic deletion is supported.

In C++, polymorphic base classes generally need an appropriate virtual destructor when objects may be deleted through base-class pointers.

## 15.4 Polymorphism testing

Verify that:

- The intended implementation is invoked.
- Different implementations produce appropriate behaviour.
- The common interface is respected.
- Unsupported operations fail safely.

---

# 16. Debugging and Code Review 🔍

Consider:

```cpp
class BankAccount {
public:
    double balance;
};
```

Review this design.

### Problem

The balance can be modified without validation.

### Improvement

```cpp
class BankAccount {
private:
    double balance = 0;

public:
    bool deposit(double amount) {
        if (amount <= 0) {
            return false;
        }

        balance += amount;
        return true;
    }
};
```

Now the operation enforces a basic business rule.

### Review this inheritance design

```cpp
class Animal {
public:
    virtual void fly() = 0;
};

class Penguin : public Animal {
};
```

Question:

Should every animal be required to fly?

No.

The abstraction is too restrictive.

A better design separates capabilities from the general animal abstraction.

This is a useful introduction to interface segregation and substitutability.

---

# 17. Industry Applications 🌍

## 17.1 Android development 📱

Android software uses:

- Encapsulation for internal component state.
- Abstraction for repository and service interfaces.
- Inheritance where framework or domain hierarchies are appropriate.
- Polymorphism for interchangeable implementations.

Kotlin also encourages composition and interface-oriented design.

## 17.2 Banking software 🏦

Encapsulation protects account invariants.

Abstraction hides transaction-processing details.

Polymorphism can support different payment mechanisms.

## 17.3 Game development 🎮

Different game entities can share common contracts while implementing specialised behaviour.

However, large game engines often use composition and data-oriented techniques rather than relying entirely on inheritance.

## 17.4 Operating systems and systems software 🖥️

OOP principles can help organise:

- Device interfaces.
- Resource abstractions.
- Storage components.
- Network components.

But systems programming also relies heavily on procedural, generic and data-oriented approaches.

## 17.5 Enterprise software 🏢

Enterprise applications frequently use:

- Encapsulated domain entities.
- Abstract service contracts.
- Interface-based implementations.
- Dependency injection.
- Polymorphic components.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M04-A01

### Project: Multi-Method Payment System

**Training level:** L1 — Guided Developer Training.

### Scenario

A company wants a payment application supporting:

- UPI.
- Credit card.
- Digital wallet.

The system must:

1. Accept payment requests.
2. Validate payment amounts.
3. Process different payment methods.
4. Maintain transaction status.
5. Return payment results.

### Task A — Encapsulation

Protect transaction state and enforce valid payment amounts.

### Task B — Abstraction

Define a common payment interface.

### Task C — Inheritance or interface implementation

Create suitable concrete payment implementations.

### Task D — Polymorphism

Process different payment types through a common interface.

### Task E — Testing

Test:

- Valid payment.
- Invalid amount.
- Unsupported payment.
- Failed transaction.
- Successful transaction.

### Task F — Documentation

Create:

```text
PAYMENT_REQUIREMENTS.md
PAYMENT_DOMAIN_MODEL.md
PAYMENT_INTERFACE_DESIGN.md
PAYMENT_IMPLEMENTATION.md
PAYMENT_TEST_REPORT.md
PAYMENT_ARCHITECTURE_REVIEW.md
```

### Acceptance criteria

- Internal state is controlled.
- Interfaces are clearly defined.
- Implementation responsibilities are separated.
- Polymorphic behaviour works correctly.
- Invalid requests are handled.
- Design decisions are documented.

---

# 19. Engineering Challenge 🚀

## Challenge — Design a Modular Smart Device Ecosystem

### Scenario

You are developing software for a family of smart devices.

Supported devices:

- Smartphones.
- Smart televisions.
- Smart speakers.
- Smart watches.

They share some capabilities but have different specialised behaviours.

### Your mission

Design a system using the four pillars appropriately.

### Suggested conceptual model

```text
                 SMART DEVICE
                      |
             +--------+--------+
             |                 |
             v                 v
        Common Identity    Common State
             |                 |
             +--------+--------+
                      |
               COMMON INTERFACE
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
   Smartphone       TV          Smart Speaker
       |              |              |
       v              v              v
   Specialised    Specialised     Specialised
   Behaviour      Behaviour       Behaviour
```

### Advanced questions

1. Which attributes should be private?
2. Which operations should be public?
3. Which capabilities should be represented through interfaces?
4. Which devices should share a base type?
5. Should every smart device inherit from one large class?
6. Which operations should use runtime polymorphism?
7. Would composition be more appropriate for some components?
8. How would you test each implementation?
9. How would you add a new device without changing unrelated components?
10. How would you prevent invalid device states?

### Expected deliverable

A professional architecture document containing:

- Object model.
- Encapsulation strategy.
- Abstraction interfaces.
- Type relationships.
- Polymorphic operations.
- Design trade-offs.
- Test strategy.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define encapsulation.
2. Define abstraction.
3. Define inheritance.
4. Define polymorphism.
5. Explain public, private and protected access.
6. What is an abstract class?
7. What is a pure virtual function?
8. What is method overriding?
9. What is function overloading?
10. What is runtime polymorphism?

### T2 — Comparison Questions

1. Differentiate encapsulation and abstraction.
2. Differentiate inheritance and composition.
3. Differentiate overloading and overriding.
4. Compare compile-time and runtime polymorphism.
5. Compare abstract classes and interfaces.

### T3 — Logical Questions

1. Why should account balance be encapsulated?
2. Why does a payment system benefit from abstraction?
3. Why is a car an inappropriate subtype of engine?
4. Why should a penguin not automatically inherit a flying requirement?
5. Why can excessive inheritance create tight coupling?

### T4 — Programming Questions

1. Implement a bank account using encapsulation.
2. Create an abstract shape class.
3. Implement single and multilevel inheritance.
4. Demonstrate function overloading.
5. Demonstrate runtime polymorphism.

### T5 — Engineering Questions

Design a payment-processing system using the four pillars.

Explain why each pillar is useful in your design.

## Professional Assessment

| Assessment | Expected capability |
|---|---|
| P1 — Requirement Analysis | Identify design responsibilities |
| P2 — Interface Design | Create meaningful abstractions |
| P3 — Architecture | Select appropriate relationships |
| P4 — Code Review | Identify poor OOP design |
| P5 — Technical Communication | Defend design decisions |

---

# 21. Mastery and Progress Tracker 📈

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 04 checklist

- [ ] Understand encapsulation.
- [ ] Understand access specifiers.
- [ ] Understand data hiding.
- [ ] Understand object invariants.
- [ ] Understand abstraction.
- [ ] Understand abstract classes.
- [ ] Understand interfaces.
- [ ] Understand inheritance.
- [ ] Understand inheritance types.
- [ ] Understand method overriding.
- [ ] Understand polymorphism.
- [ ] Understand function overloading.
- [ ] Understand operator overloading.
- [ ] Understand runtime dispatch.
- [ ] Distinguish all four pillars.
- [ ] Compare C++, Java and Python implementations.
- [ ] Complete the payment laboratory.
- [ ] Complete the professional assignment.
- [ ] Complete the engineering challenge.

### Mastery record

```text
Module: 04

Title:
The Four Pillars of Object-Oriented Programming

Documentation Status: Not Started

Conceptual Mastery: L0
Implementation Mastery: L0
Problem-Solving Mastery: L0
Professional Mastery: L0

Technical Assessment: Pending
Professional Assessment: Pending

Engineering Evidence: Pending

Overall Mastery: L0
```

---

# 22. Completion Criteria and Next Steps 🏁

## 22.1 When is this module complete?

You should be able to:

- Explain the four pillars clearly.
- Implement encapsulation.
- Design useful abstractions.
- Identify appropriate inheritance relationships.
- Implement polymorphic behaviour.
- Distinguish abstraction from encapsulation.
- Distinguish inheritance from composition.
- Understand compile-time and runtime polymorphism.
- Compare different language implementations.
- Review object-oriented designs professionally.

## 22.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| Encapsulation only means making variables private | It is a broader organisation and access-control principle |
| Abstraction and encapsulation are identical | They solve related but different design problems |
| Every class should inherit from another class | Independent classes are perfectly valid |
| Inheritance always improves reuse | Poor inheritance can create tight coupling |
| Overloading is runtime polymorphism | It is generally resolved at compile time |
| Every language uses the same OOP mechanisms | Language models differ |
| Polymorphism requires inheritance in every language | Duck typing and interface-based mechanisms can also provide polymorphic behaviour |
| More abstraction means better architecture | Abstractions should simplify the design |

## 22.3 Next module ➡️

**Module 05 — Object-Oriented Analysis and Problem Modelling.**

Now that you understand the four pillars, we'll learn how to examine a real-world problem and identify:

- Entities.
- Responsibilities.
- Attributes.
- Operations.
- Relationships.
- System boundaries.
- Requirements.
- Initial object models.

We'll move from understanding OOP concepts to designing software systems.

---

# Final Mental Model 🧠

Remember the four pillars using this compact model:

```text
                  OOP
                   |
     +-------------+-------------+
     |             |             |
     v             v             v
 ENCAPSULATION  ABSTRACTION  INHERITANCE
     |             |             |
 Protect         Simplify       Extend
 Internal       External       Related
 State          Interface      Types
     |             |             |
     +-------------+-------------+
                   |
                   v
              POLYMORPHISM
                   |
                   v
          Different Behaviours
           Through Common
              Interfaces
```

The four pillars help developers create software that is easier to understand, extend, test and maintain when applied appropriately.

---

## Module 04 — Final Reminder ❤️

Imagine you're reviewing a developer's code.

You find that:

- Anyone can modify important internal information.
- Every component knows unnecessary implementation details.
- The same code is duplicated everywhere.
- Adding a new implementation requires rewriting existing code.

You should immediately recognise opportunities for better object-oriented design. 🧠

But remember something equally important: **the goal is not to use all four pillars everywhere. The goal is to use the right concepts where they solve real engineering problems.** 💗

Protect the inside. Simplify the outside. Model genuine relationships. Support different behaviours. 

That's the heart of good object-oriented design. 🏛️🚀# Module 04 — The Four Pillars of Object-Oriented Programming 🏛️

![Module](https://img.shields.io/badge/Module-04-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-The%20Four%20Pillars%20of%20OOP-6c9bcf)
![Approach](https://img.shields.io/badge/Approach-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** Good object-oriented software protects its internal state, exposes meaningful interfaces, models reusable relationships and allows behaviour to vary without unnecessarily coupling components. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 Why do we need the four pillars? 🤔

Imagine you're building a banking application. 🏦

A bank account contains information such as:

- Account number.
- Account holder.
- Balance.
- Account status.

Now imagine that anyone can directly modify the balance.

Someone could execute:

```cpp
account.balance = -1000000;
```

Would that be acceptable?

Obviously not. 😭

The system needs rules to protect its information.

Now imagine that a customer wants to withdraw money.

Should the customer need to understand every internal banking operation, database query and security check?

No.

The customer should interact through a simple operation such as:

```cpp
account.withdraw(500);
```

Now imagine that the bank introduces different account types:

- Savings account.
- Current account.
- Salary account.

Each account may follow different rules.

We need a design that can represent these differences without duplicating everything.

This is where the four pillars become useful.

## 1.2 The four pillars

| Pillar | Central idea | Simple question |
|---|---|---|
| Encapsulation | Protect and organise data with behaviour | How do we control access? |
| Abstraction | Expose essential features and hide implementation details | What does the user need to know? |
| Inheritance | Derive specialised types from existing types | What can be reused and extended? |
| Polymorphism | Allow different implementations behind a common interface | How can one instruction produce different behaviour? |

### The four-pillar mental model

```text
                  OOP
                   |
        +----------+----------+
        |          |          |
        v          v          v
   ENCAPSULATION ABSTRACTION INHERITANCE
        |          |          |
        +----------+----------+
                   |
                   v
             POLYMORPHISM
```

This diagram introduces the four concepts together; it does not mean that polymorphism depends exclusively on the other three.

## 1.3 Learning objectives

### Technical objectives 💻

After completing this module, you should be able to:

1. Define all four pillars of OOP.
2. Explain encapsulation.
3. Understand access control.
4. Explain data hiding.
5. Understand abstraction.
6. Distinguish abstraction from encapsulation.
7. Explain inheritance.
8. Understand base and derived classes.
9. Understand inheritance relationships.
10. Explain polymorphism.
11. Distinguish compile-time and runtime polymorphism.
12. Understand method overriding and overloading.
13. Compare the four pillars across programming languages.
14. Implement all four pillars in C++, Java and Python.
15. Identify situations where inheritance is inappropriate.
16. Understand how the pillars contribute to software maintainability.

### Professional objectives 🧑🏻‍💻

You should also be able to:

- Protect sensitive application state.
- Design clear interfaces.
- Avoid unnecessary implementation exposure.
- Identify reusable components.
- Design extensible software.
- Evaluate inheritance versus composition.
- Reduce unnecessary coupling.
- Participate in design and code reviews.
- Justify object-oriented design decisions.

---

# 02. Prerequisites and Knowledge Connections 🔗

Before we start, let's connect the previous modules.

| Previous concept | Connection to this module |
|---|---|
| Class | Provides a type definition |
| Object | Contains identity, state and behaviour |
| Attributes | Store object information |
| Methods | Define operations |
| State | Can be protected through encapsulation |
| Object interaction | Can happen through abstraction-based interfaces |
| Object relationships | Include inheritance and composition |
| Programming paradigms | Help determine whether OOP is appropriate |

Remember our Module 03 example:

```cpp
class Student {
public:
    int age;

    void introduce() {
        std::cout << age;
    }
};
```

We know that:

- `Student` is a class.
- `age` is an attribute.
- `introduce()` is a method.

But there is a problem.

The attribute is publicly accessible.

Any code with access to the object can modify it directly.

The four pillars help us design more controlled and reusable systems.

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 Software without proper OOP design

Imagine a large university application.

It manages:

- Students.
- Faculty.
- Departments.
- Courses.
- Examination results.
- Payments.

Without proper design, developers might create:

- Publicly accessible data everywhere.
- Repeated code.
- Complicated conditional statements.
- Strong dependencies between components.
- Uncontrolled state modifications.

As the application grows, maintaining it becomes increasingly difficult.

## 3.2 Software with well-designed OOP

A better system may provide:

- Controlled access to important information.
- Simple interfaces for complex operations.
- Shared structures for genuinely related entities.
- Different implementations behind common interfaces.

These are the benefits we are going to explore.

## 3.3 Real-world analogy

Imagine a modern car. 🚗

You can:

- Press the accelerator.
- Apply the brakes.
- Turn the steering wheel.

You don't need to directly manipulate the engine's internal components.

Different vehicle models can also respond differently to the same driving instruction.

This gives us an intuitive starting point for understanding the four pillars.

---

# 04. Conceptual Foundations 📚

# 4.1 Pillar One — Encapsulation 🔐

## 4.1.1 What is encapsulation?

Encapsulation is the OOP principle of combining related data and operations into a unit while controlling how that internal state can be accessed or modified.

Let's break that definition into simple parts.

**Data:** Information stored by an object.

**Operations:** Actions performed by an object.

**Access control:** Rules determining which parts of the program can access particular members.

Encapsulation brings these ideas together.

### Real-world analogy: Medicine capsule 💊

A medicine capsule contains its contents inside a protective outer structure.

You don't normally interact with each internal ingredient independently.

You use the capsule as a controlled unit.

Similarly, an object can keep its internal information behind a defined interface.

### Visualisation

```text
               OBJECT
          +----------------+
          |                |
          |   INTERNAL     |
          |     DATA       |
          |                |
          |   OPERATIONS   |
          |                |
          +----------------+
                  |
                  v
           CONTROLLED ACCESS
                  |
          +-------+-------+
          |               |
          v               v
       Allowed         Rejected
       operation       operation
```

## 4.1.2 Why is encapsulation important?

Consider this poorly designed bank account:

```cpp
class BankAccount {
public:
    double balance;
};
```

Anyone with access to the object can modify its balance.

```cpp
BankAccount account;

account.balance = -50000;
```

This is dangerous because the class has no control over the modification.

A better design:

```cpp
#include <iostream>

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(1000);

    std::cout << account.getBalance();

    return 0;
}
```

Output:

```text
1000
```

Now the internal balance cannot be modified directly through ordinary external access.

The object controls its own state through its public interface.

## 4.1.3 Access specifiers

C++ provides three major access specifiers.

### Public

Members declared `public` can be accessed through the class's accessible interface.

```cpp
public:
    int age;
```

### Private

Members declared `private` can be accessed by member functions and friends, subject to C++ access rules.

```cpp
private:
    double balance;
```

### Protected

Members declared `protected` can be accessed by the class's member functions, friends and applicable derived-class members.

```cpp
protected:
    int id;
```

### Comparison

| Access specifier | Same class | Derived class | Unrelated external code |
|---|---|---|---|
| Public | Yes | Yes | Yes |
| Protected | Yes | Yes, subject to language rules | No |
| Private | Yes | No direct access | No |

**Important:** C++ access control also depends on inheritance mode and the exact expression being used.

## 4.1.4 Encapsulation versus data hiding

These terms are related, but not identical.

**Encapsulation** is the broader design principle of organising data and behaviour behind controlled boundaries.

**Data hiding** is the restriction of direct access to implementation details.

For example:

```cpp
class Student {
private:
    int age;

public:
    void setAge(int value) {
        if (value > 0 && value <= 120) {
            age = value;
        }
    }

    int getAge() const {
        return age;
    }
};
```

Here:

- The class combines data and behaviour.
- The age is hidden from direct external access.
- The setter enforces a validity rule.
- The getter exposes controlled read access.

## 4.1.5 Encapsulation protects invariants

An invariant is a condition that must remain true for a valid object.

Consider:

```text
Bank account balance must follow
the account's permitted balance rules.
```

Or:

```text
Battery percentage must remain
between 0 and 100.
```

A properly designed object should prevent invalid operations from violating its invariants.

Example:

```cpp
class Smartphone {
private:
    int battery = 50;

public:
    void setBattery(int value) {
        if (value >= 0 && value <= 100) {
            battery = value;
        }
    }

    int getBattery() const {
        return battery;
    }
};
```

The class controls how battery state changes.

## 4.1.6 Encapsulation in other languages

### Java

```java
class BankAccount {
    private double balance;

    public void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    public double getBalance() {
        return balance;
    }
}
```

### Python

Python does not enforce private instance attributes in the same way as C++ or Java.

A leading underscore indicates that an attribute is intended for internal use by convention.

```python
class BankAccount:
    def __init__(self):
        self._balance = 0

    def deposit(self, amount):
        if amount > 0:
            self._balance += amount

    def get_balance(self):
        return self._balance
```

Python also supports name mangling for identifiers beginning with two leading underscores.

However, this is not absolute security or strict access restriction.

### C#

```csharp
public class BankAccount
{
    private decimal balance;

    public void Deposit(decimal amount)
    {
        if (amount > 0)
            balance += amount;
    }

    public decimal GetBalance()
    {
        return balance;
    }
}
```

## 4.1.7 Advantages of encapsulation

- Protects internal state.
- Enforces business rules.
- Reduces accidental modifications.
- Makes components easier to maintain.
- Reduces unnecessary dependencies.
- Allows implementation changes behind stable interfaces.

## 4.1.8 Limitations and mistakes

Encapsulation can be poorly designed.

Examples:

- Making every field private without considering actual requirements.
- Creating unnecessary getters and setters for every attribute.
- Hiding important behaviour behind confusing interfaces.
- Making classes unnecessarily difficult to test.

**Professional principle:** Encapsulation should protect meaningful invariants and clarify responsibilities, not simply make every variable private.

---

# 4.2 Pillar Two — Abstraction 🎭

## 4.2.1 What is abstraction?

Abstraction is the process of exposing essential features while hiding unnecessary implementation details.

Let's use a smartphone.

You tap the camera icon.

The camera application opens.

You press the capture button.

A photograph is created.

Do you need to understand:

- Sensor readout?
- Image signal processing?
- Exposure calculations?
- Memory allocation?
- Image encoding?
- Hardware communication?

No.

You interact through a simple interface.

That's abstraction.

### Visualisation

```text
                 USER
                   |
                   v
           SIMPLE INTERFACE
                   |
             capturePhoto()
                   |
                   v
          +------------------+
          | INTERNAL SYSTEM  |
          |                  |
          | Sensor           |
          | Image Processing |
          | Memory           |
          | Encoding         |
          +------------------+
                   |
                   v
              PHOTOGRAPH
```

The user sees the required operation, not every internal mechanism.

## 4.2.2 Abstraction in programming

Consider:

```cpp
class PaymentSystem {
public:
    void makePayment(double amount);
};
```

A user of this interface only needs to understand how to request a payment.

The implementation may involve:

- Authentication.
- Payment validation.
- Network communication.
- Bank integration.
- Transaction recording.
- Error handling.

These details can remain hidden behind the interface.

## 4.2.3 Abstract classes in C++

An abstract class is a class that cannot be instantiated directly because it contains at least one pure virtual function.

Example:

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() = 0;

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!";
    }
};

int main() {
    Dog dog;

    dog.makeSound();

    return 0;
}
```

Output:

```text
Woof!
```

Here:

```cpp
virtual void makeSound() = 0;
```

declares a pure virtual function.

The `Animal` class defines an abstraction that derived classes must implement.

## 4.2.4 Interfaces in Java

Java provides interfaces as a major mechanism for abstraction.

```java
interface Payment {
    void processPayment(double amount);
}

class UpiPayment implements Payment {
    public void processPayment(double amount) {
        System.out.println("Processing UPI payment");
    }
}
```

The interface describes a contract.

The implementing class provides the behaviour.

## 4.2.5 Abstraction using Python

Python does not require every abstraction to use a formal interface.

It supports abstract base classes through the `abc` module.

```python
from abc import ABC, abstractmethod

class Animal(ABC):

    @abstractmethod
    def make_sound(self):
        pass


class Dog(Animal):

    def make_sound(self):
        return "Woof!"
```

The `Animal` abstraction establishes a required operation.

`Dog` supplies its implementation.

Python also supports structural typing and protocols, which we will study later.

## 4.2.6 Levels of abstraction

Imagine a computer system.

```text
HIGH LEVEL
    |
    v
User Application
    |
    v
Operating System
    |
    v
Hardware Interface
    |
    v
Processor and Devices
    |
    v
LOW LEVEL
```

At a higher level, a developer may call:

```cpp
file.open();
```

They do not need to manually control every underlying storage operation.

Abstraction allows developers to work at an appropriate level of detail.

## 4.2.7 Advantages of abstraction

- Reduces unnecessary complexity.
- Provides clear interfaces.
- Hides implementation details.
- Supports modularity.
- Allows implementation changes.
- Makes large systems easier to reason about.

## 4.2.8 Common mistakes

- Creating abstractions that do not simplify anything.
- Hiding important behaviour.
- Designing interfaces with too many unrelated responsibilities.
- Making abstractions so general that they become difficult to understand.

**Professional principle:** An abstraction should make the correct operation easier to understand and use.

---

# 4.3 Encapsulation versus Abstraction 🔍

Students frequently confuse these two concepts.

Let's settle this permanently. 😭

Imagine a television remote.

### Encapsulation

The remote contains internal electronic components.

Its implementation is organised behind a controlled interface.

### Abstraction

You see simple buttons:

- Power.
- Volume.
- Channel.

You do not need to understand every electronic mechanism.

### Comparison

| Encapsulation | Abstraction |
|---|---|
| Organises data and behaviour behind controlled boundaries | Exposes essential features and hides unnecessary details |
| Focuses on controlled access | Focuses on essential interfaces |
| Helps protect internal state | Helps manage complexity |
| Uses access control and class design | Uses interfaces, abstract classes and suitable API design |
| Example: private bank balance | Example: `withdraw()` operation |

### Memory trick 🧠

**Encapsulation = Protect the inside.**

**Abstraction = Simplify the outside.**

They complement each other, but they are not identical.

---

# 4.4 Pillar Three — Inheritance 🌳

## 4.4.1 What is inheritance?

Inheritance is an OOP mechanism through which one class derives from another and acquires or specialises its accessible members.

Let's use a simple family-tree analogy.

A child inherits certain characteristics from their parents.

Similarly, a derived class can inherit characteristics and behaviour from a base class.

### Visualisation

```text
                 VEHICLE
                    |
          +---------+---------+
          |                   |
          v                   v
         CAR             MOTORCYCLE
          |                   |
      Four wheels         Two wheels
      Car-specific        Bike-specific
      features            features
```

The general concept is `Vehicle`.

`Car` and `Motorcycle` are specialised types.

## 4.4.2 Base class and derived class

The class being inherited from is called the base class in C++.

The class that inherits is called the derived class.

Example:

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

The `Car` class can use the accessible `start()` operation inherited from `Vehicle`.

It also provides its own `drive()` operation.

## 4.4.3 Why do we use inheritance?

Imagine that we have:

```text
Car
Motorcycle
Truck
Bus
```

All these entities may share characteristics:

- Start.
- Stop.
- Speed.
- Movement.

Instead of repeating every shared definition, we can model a suitable common base type.

However, inheritance should represent a genuine type relationship.

## 4.4.4 The IS-A relationship

Inheritance commonly models an IS-A relationship.

Examples:

```text
Car IS-A Vehicle.
Dog IS-A Animal.
SavingsAccount IS-A BankAccount.
```

But consider:

```text
Car HAS-A Engine.
```

A car is not an engine.

It contains or uses an engine.

This is a composition relationship, not inheritance.

### Visual distinction

```text
INHERITANCE

Car
 |
 | IS-A
 v
Vehicle


COMPOSITION

Car
 |
 | HAS-A
 v
Engine
```

This distinction is extremely important for professional software design.

## 4.4.5 Types of inheritance in C++

### Single inheritance

One derived class inherits from one base class.

```text
      Animal
         |
         v
        Dog
```

```cpp
class Animal {};
class Dog : public Animal {};
```

### Multilevel inheritance

A class derives from another derived class.

```text
      LivingBeing
           |
           v
         Animal
           |
           v
          Dog
```

```cpp
class LivingBeing {};
class Animal : public LivingBeing {};
class Dog : public Animal {};
```

### Hierarchical inheritance

Multiple derived classes inherit from the same base class.

```text
         Vehicle
        /   |   \
       /    |    \
     Car   Bus   Bike
```

### Multiple inheritance

One class inherits from multiple base classes.

```text
       Camera      Phone
           \       /
            \     /
           SmartPhone
```

```cpp
class Camera {};
class Phone {};

class SmartPhone : public Camera, public Phone {};
```

### Hybrid inheritance

A combination of inheritance forms.

Its exact structure depends on the class hierarchy.

## 4.4.6 Access modes in C++ inheritance

C++ supports:

- Public inheritance.
- Protected inheritance.
- Private inheritance.

For a public base member:

| Inheritance mode | Accessibility in derived class | Accessibility through derived object |
|---|---|---|
| Public | Public | Public |
| Protected | Protected | Not directly public |
| Private | Private | Not directly public |

Private base-class members are not directly accessible by derived-class member functions.

The base class's own access rules still apply.

Public inheritance is commonly used to represent an IS-A relationship.

## 4.4.7 Method overriding

A derived class can provide a specialised implementation of an inherited virtual function.

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() {
        std::cout << "Some animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!\n";
    }
};
```

Here:

- `Animal` defines the general behaviour.
- `Dog` provides a specialised implementation.
- `override` confirms that the function overrides a virtual base-class function.

## 4.4.8 Advantages of inheritance

- Reuses suitable shared behaviour.
- Models specialised types.
- Supports polymorphism.
- Reduces duplication in appropriate hierarchies.
- Establishes relationships between types.

## 4.4.9 Disadvantages and risks

- Deep hierarchies can become difficult to understand.
- Base-class changes can affect derived classes.
- Inheritance can create tight coupling.
- Poor IS-A relationships produce confusing designs.
- Multiple inheritance can introduce ambiguity and complexity.

**Professional principle:** Use inheritance when a genuine subtype relationship exists, not simply because two classes share a few variables.

---

# 4.5 Pillar Four — Polymorphism 🎭

## 4.5.1 What is polymorphism?

Polymorphism means "many forms".

In OOP, polymorphism allows a common interface or operation to represent different behaviours depending on the applicable type or implementation.

Imagine a universal remote.

You press the power button.

A television turns on.

An air conditioner responds to its power command.

The same conceptual instruction produces different device-specific behaviour.

That's the intuition behind polymorphism.

### Visualisation

```text
                 COMMON COMMAND
                    powerOn()
                       |
             +---------+---------+
             |         |         |
             v         v         v
          Television  AC       Speaker
             |         |         |
             v         v         v
          TV-specific AC-specific Audio-specific
           response    response   response
```

## 4.5.2 Types of polymorphism

Two commonly taught categories are:

1. Compile-time polymorphism.
2. Runtime polymorphism.

---

## 4.5.3 Compile-time polymorphism

Compile-time polymorphism is resolved during compilation.

Common mechanisms include:

- Function overloading.
- Operator overloading.
- Templates in C++.

### Function overloading

Multiple functions can have the same name but different parameter lists.

```cpp
#include <iostream>

class Calculator {
public:
    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }
};

int main() {
    Calculator calculator;

    std::cout << calculator.add(2, 3) << '\n';
    std::cout << calculator.add(2.5, 3.5);

    return 0;
}
```

Output:

```text
5
6
```

The compiler selects the appropriate overload based on the arguments and overload-resolution rules.

**Important:** Functions cannot be overloaded solely by changing their return type.

### Operator overloading

C++ allows certain operators to be given user-defined meanings for user-defined types.

```cpp
#include <iostream>

class Number {
public:
    int value;

    Number(int v) : value(v) {}

    Number operator+(const Number& other) const {
        return Number(value + other.value);
    }
};

int main() {
    Number a(10);
    Number b(20);

    Number result = a + b;

    std::cout << result.value;

    return 0;
}
```

Output:

```text
30
```

The `+` operator has been defined for the `Number` class.

### Templates

Templates support generic programming.

```cpp
#include <iostream>

template <typename T>
T add(T a, T b) {
    return a + b;
}

int main() {
    std::cout << add(10, 20) << '\n';
    std::cout << add(2.5, 3.5);

    return 0;
}
```

Templates are often discussed under compile-time polymorphism in introductory C++ courses, although generic programming is a broader concept.

---

## 4.5.4 Runtime polymorphism

Runtime polymorphism allows the appropriate implementation to be selected during program execution.

In C++, it is commonly achieved through virtual functions and base-class pointers or references.

Example:

```cpp
#include <iostream>

class Animal {
public:
    virtual void makeSound() {
        std::cout << "Animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void makeSound() override {
        std::cout << "Woof!\n";
    }
};

class Cat : public Animal {
public:
    void makeSound() override {
        std::cout << "Meow!\n";
    }
};

int main() {
    Dog dog;
    Cat cat;

    Animal* animal1 = &dog;
    Animal* animal2 = &cat;

    animal1->makeSound();
    animal2->makeSound();

    return 0;
}
```

Output:

```text
Woof!
Meow!
```

Why does this happen?

Both pointers have the static type:

```cpp
Animal*
```

But they refer to different derived objects.

Because `makeSound()` is virtual, the appropriate overridden implementation is selected according to the actual object's dynamic type.

### Runtime dispatch visualisation

```text
             Animal*
                |
        +-------+-------+
        |               |
        v               v
       Dog             Cat
        |               |
        v               v
    makeSound()     makeSound()
        |               |
        v               v
      Woof!            Meow!
```

## 4.5.5 The role of virtual functions

In C++, the `virtual` keyword enables dynamic dispatch for applicable virtual member functions.

Without virtual dispatch, calling an overridden function through a base pointer or reference generally uses the statically selected base implementation.

Example:

```cpp
class Animal {
public:
    void makeSound() {
        std::cout << "Animal sound";
    }
};
```

If `Dog` hides this function, a call through an `Animal*` does not automatically select `Dog::makeSound()`.

Adding `virtual` changes the dispatch behaviour.

## 4.5.6 Method overriding versus method overloading

| Overloading | Overriding |
|---|---|
| Same function name with different parameter lists | Derived class provides a replacement implementation of an inherited virtual function |
| Commonly associated with compile-time resolution | Supports runtime polymorphism |
| Can occur in the same class | Requires an applicable inheritance relationship |
| Different signatures | Matching virtual function signature, subject to language rules |

## 4.5.7 Polymorphism in Java

Java supports runtime polymorphism through method overriding.

```java
class Animal {
    void makeSound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    @Override
    void makeSound() {
        System.out.println("Woof!");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal animal = new Dog();

        animal.makeSound();
    }
}
```

Output:

```text
Woof!
```

The reference has type `Animal`, but the actual object is `Dog`.

## 4.5.8 Polymorphism in Python

Python supports polymorphic behaviour through dynamic method lookup and duck typing.

```python
class Dog:
    def make_sound(self):
        return "Woof!"


class Cat:
    def make_sound(self):
        return "Meow!"


def make_animal_sound(animal):
    print(animal.make_sound())


make_animal_sound(Dog())
make_animal_sound(Cat())
```

Output:

```text
Woof!
Meow!
```

The function works with different objects that provide the required operation.

Python does not require these classes to inherit from the same base class.

This is an example of duck typing.

## 4.5.9 Advantages of polymorphism

- Supports flexible software design.
- Allows common interfaces.
- Reduces repeated conditional logic in appropriate designs.
- Makes systems extensible.
- Helps separate callers from concrete implementations.
- Supports interchangeable components.

## 4.5.10 Common mistakes

- Assuming every method with the same name is runtime polymorphism.
- Forgetting `virtual` in C++ when dynamic dispatch is required.
- Confusing overloading and overriding.
- Using inheritance only to obtain polymorphism.
- Designing overly complicated class hierarchies.

**Professional principle:** Polymorphism is most valuable when different implementations can be used through a stable common contract.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Encapsulation as controlled state transition

Consider an object state:

```text
S = Current account balance
```

An operation:

```text
deposit(amount)
```

produces:

```text
S(next) = S(current) + amount
```

But the operation must satisfy:

```text
amount > 0
```

Encapsulation controls how this state transition occurs.

## 5.2 Abstraction as an interface

We can represent an interface as a set of available operations.

For example:

```text
Payment Interface:

processPayment()
refundPayment()
getStatus()
```

The user of the interface depends on these operations rather than the concrete implementation details.

## 5.3 Inheritance as a type relationship

Suppose:

```text
Dog IS-A Animal
```

Then `Dog` can be treated as an `Animal` in contexts where the subtype relationship is valid.

This idea supports substitutability.

## 5.4 Polymorphism as implementation selection

Let:

```text
f(x)
```

represent an operation defined by a common interface.

Different object types can provide different implementations:

```text
f(Dog) = Dog-specific behaviour

f(Cat) = Cat-specific behaviour
```

The calling code can use a common operation without manually selecting every implementation.

## 5.5 Substitutability and the Liskov Substitution Principle

The Liskov Substitution Principle is a SOLID design principle introduced formally in Module 37.

Its basic intuition:

A derived type should be usable wherever its base type is expected without breaking the correctness of the program.

For example, if a function accepts an `Animal`, it should not unexpectedly fail when given a valid `Dog`.

Inheritance is not automatically good merely because the language permits it.

The behaviour of the derived class must remain consistent with the expectations established by the base abstraction.

---

# 06. Internal Working and Architecture ⚙️

## 6.1 How do the four pillars work together?

Let's design a simplified payment system.

### Encapsulation

The payment's internal status is controlled.

### Abstraction

The application uses a common payment interface.

### Inheritance or interface implementation

Different payment types provide specialised implementations.

### Polymorphism

The application can process different payment implementations through the common interface.

### Architecture

```text
                  PAYMENT CLIENT
                        |
                        v
                 PAYMENT INTERFACE
                        |
              +---------+---------+
              |         |         |
              v         v         v
             UPI       Card      Wallet
              |         |         |
              v         v         v
           UPI Impl  Card Impl  Wallet Impl
              |         |         |
              +---------+---------+
                        |
                        v
                 PAYMENT RESULT
```

Each implementation controls its own internal state and exposes the required operations.

## 6.2 Important architectural distinction

The four pillars are concepts, not mandatory architectural layers.

You do not need to use all four in every class.

For example:

- A simple immutable value type may need little encapsulation logic.
- A utility class may not need inheritance.
- A small application may not need runtime polymorphism.
- A simple function may provide a perfectly good abstraction.

Use the pillars where they improve the design.

---

# 07. Multi-Language Concept Comparison 🌐

Different programming languages support the four pillars through different mechanisms.

| Language | Encapsulation | Abstraction | Inheritance / alternatives | Polymorphism |
|---|---|---|---|---|
| C++ | Access specifiers | Abstract classes, interfaces through design | Class inheritance | Virtual functions, overloading |
| Java | Access modifiers | Interfaces, abstract classes | Class and interface inheritance | Overriding, overloading |
| Python | Naming conventions, properties, descriptors | ABCs and protocols | Class inheritance and mixins | Dynamic dispatch, duck typing |
| C# | Access modifiers, properties | Interfaces and abstract classes | Class and interface inheritance | Overriding, overloading |
| TypeScript | Access modifiers and structural typing | Interfaces and abstract classes | Class inheritance and interfaces | Structural and subtype polymorphism |
| Kotlin | Visibility modifiers | Interfaces and abstract classes | Class inheritance, interfaces | Overriding, overloading |
| Swift | Access control | Protocols and abstractions | Class inheritance, protocol conformance | Dynamic dispatch and protocol-based mechanisms |
| Rust | Module privacy and visibility | Traits | Composition and traits rather than class inheritance | Trait-based polymorphism |
| Go | Package visibility and encapsulation | Interfaces | Composition and embedding | Interface-based polymorphism |

**Important:** These languages do not implement OOP identically.

Rust and Go, for example, do not use conventional class inheritance.

Swift also places considerable emphasis on protocols and value types.

We will explore these differences in Stage V.

---

# 08. Language-Specific Implementation Laboratory 💻

## Lab 01 — Encapsulation in C++

```cpp
#include <iostream>

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    bool withdraw(double amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }

        balance -= amount;
        return true;
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(1000);
    account.withdraw(300);

    std::cout << account.getBalance();

    return 0;
}
```

Expected output:

```text
700
```

## Lab 02 — Abstraction in C++

```cpp
#include <iostream>
#include <memory>
#include <vector>

class Shape {
public:
    virtual double area() const = 0;

    virtual ~Shape() = default;
};

class Rectangle : public Shape {
private:
    double width;
    double height;

public:
    Rectangle(double w, double h)
        : width(w), height(h) {}

    double area() const override {
        return width * height;
    }
};

int main() {
    std::vector<std::unique_ptr<Shape>> shapes;

    shapes.push_back(
        std::make_unique<Rectangle>(5, 4)
    );

    std::cout << shapes[0]->area();

    return 0;
}
```

Expected output:

```text
20
```

The caller uses the abstract `Shape` interface without needing to know every implementation detail.

## Lab 03 — Inheritance in Java

```java
class Vehicle {
    void start() {
        System.out.println("Vehicle started");
    }
}

class Car extends Vehicle {
    void drive() {
        System.out.println("Car is moving");
    }
}

public class Main {
    public static void main(String[] args) {
        Car car = new Car();

        car.start();
        car.drive();
    }
}
```

## Lab 04 — Polymorphism in Python

```python
class Shape:
    def area(self):
        raise NotImplementedError


class Rectangle(Shape):
    def __init__(self, width, height):
        self.width = width
        self.height = height

    def area(self):
        return self.width * self.height


class Circle(Shape):
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14159 * self.radius ** 2


shapes = [
    Rectangle(5, 4),
    Circle(3)
]

for shape in shapes:
    print(shape.area())
```

Both objects respond to the same operation, `area()`, using different implementations.

---

# 09. Innovative Visualisation and Interactive Learning 🎨

## 9.1 Four-pillar building model 🏛️

Imagine that you're constructing a software building.

Each pillar provides a different capability.

```text
             SOFTWARE BUILDING
          ______________________
         |                      |
         |   APPLICATION LOGIC  |
         |______________________|
           |       |       |
           |       |       |
           |       |       |
        ENCAP.  ABSTR.  INHERITANCE
           |       |       |
           |       |       |
           +-------+-------+
                   |
             POLYMORPHISM
                   |
                FOUNDATION
```

Think of the four pillars as complementary design principles that support a well-organised object-oriented system.

## 9.2 Interactive four-pillar explorer

Explore how the same banking application uses each pillar differently. 🏦







## 9.3 Object-oriented design decision map

When designing a component, ask:

```text
               WHAT IS THE REQUIREMENT?
                         |
                         v
             Does it contain important
                  internal state?
                         |
              +----------+----------+
              |                     |
             YES                    NO
              |                     |
              v                     v
        Consider control       Consider a simple
        through encapsulation  function or interface
              |
              v
       Is implementation complexity
           unnecessary to callers?
              |
              v
       Consider abstraction
              |
              v
       Is there a genuine subtype
             relationship?
              |
              v
       Consider inheritance or
       interface-based alternatives
              |
              v
       Must implementations be
         interchangeable?
              |
              v
       Consider polymorphism
```

This is a thinking aid, not a mandatory design algorithm.

---

# 10. Practical Coding Laboratory 🧪

## Lab 01 — Secure Banking Application

### Objective

Implement encapsulation and controlled state transitions.

Requirements:

- Private account balance.
- Deposit operation.
- Withdrawal operation.
- Balance enquiry.
- Validation for invalid transactions.

Test cases:

| Operation | Expected result |
|---|---|
| Deposit ₹1000 | Balance ₹1000 |
| Withdraw ₹300 | Balance ₹700 |
| Deposit -₹500 | Rejected |
| Withdraw ₹2000 | Rejected |

Implement in C++ and Java.

## Lab 02 — Shape Abstraction

Create an abstract `Shape` type.

Implement:

- Rectangle.
- Circle.
- Triangle.

Each should provide an area calculation.

Compare how different shapes expose the same general operation.

## Lab 03 — Vehicle Inheritance

Create:

```text
Vehicle
Car
Bike
Truck
```

Identify:

- Shared behaviour.
- Specialised behaviour.
- Appropriate inheritance relationships.

Then explain whether every shared operation should necessarily be inherited.

## Lab 04 — Runtime Polymorphism

Create an `Animal` base type.

Implement:

- Dog.
- Cat.
- Cow.

Use a common interface to invoke their sound-producing behaviour.

## Lab 05 — Cross-Language Comparison

Implement a simple payment abstraction in:

- C++.
- Java.
- Python.

Compare:

- Access control.
- Interfaces.
- Method overriding.
- Dynamic dispatch.
- Type restrictions.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 Choosing the correct pillar

Consider the following situations.

| Situation | Relevant pillar |
|---|---|
| Prevent direct modification of account balance | Encapsulation |
| Hide payment-processing implementation | Abstraction |
| Represent a savings account as a specialised bank account | Inheritance |
| Support multiple payment implementations through one interface | Polymorphism |

## 11.2 The inheritance trap

Imagine these classes:

```text
Bird
  |
  +-- Sparrow
  |
  +-- Penguin
```

Now suppose the base class contains:

```cpp
virtual void fly();
```

The design becomes problematic because penguins cannot fly.

This demonstrates an important engineering lesson:

A relationship that looks correct conceptually may become incorrect when behaviour is considered.

A better design might separate flying capability into an interface or capability abstraction.

For example:

```text
Bird
 |
 +-- Sparrow
 |
 +-- Penguin

Flyable
 |
 +-- Sparrow
```

This is an introductory example of designing around actual capabilities.

## 11.3 Composition versus inheritance

Consider:

```text
Car HAS-A Engine.
```

A car contains or uses an engine.

It should not inherit from `Engine`.

Example:

```cpp
class Engine {
public:
    void start() {}
};

class Car {
private:
    Engine engine;

public:
    void startCar() {
        engine.start();
    }
};
```

This demonstrates composition.

Composition is often preferable when a component uses another component rather than being a specialised form of it.

We will investigate this more deeply in Module 21.

---

# 12. Requirements and Design Exercise 📋

## Exercise — University Management System

### Scenario

A university wants to manage:

- Students.
- Faculty.
- Courses.
- Departments.

### Task A — Encapsulation

Determine which information should have controlled access.

Examples:

- Student ID.
- Examination marks.
- Faculty records.
- Course registration status.

### Task B — Abstraction

Define suitable interfaces for:

- Result management.
- Course registration.
- Notification delivery.

### Task C — Inheritance

Identify genuine subtype relationships.

For example:

```text
UniversityMember
       |
   +---+---+
   |       |
Student   Faculty
```

Check whether the shared behaviour is genuinely valid for both types.

### Task D — Polymorphism

Implement different notification channels:

- Email.
- SMS.
- Application notification.

Each should support a common operation such as:

```text
send(message)
```

### Deliverables

```text
OOP_PILLAR_ANALYSIS.md
ENCAPSULATION_DESIGN.md
ABSTRACTION_DESIGN.md
INHERITANCE_DESIGN.md
POLYMORPHISM_DESIGN.md
```

---

# 13. Software Development Workflow 🏗️

## 13.1 Professional development sequence

```text
          RECEIVE REQUIREMENT
                   |
                   v
             ANALYSE DATA
                   |
                   v
          IDENTIFY RESPONSIBILITIES
                   |
                   v
          DEFINE OBJECT BOUNDARIES
                   |
                   v
          DESIGN PUBLIC INTERFACES
                   |
                   v
          PROTECT INTERNAL STATE
                   |
                   v
        IDENTIFY GENUINE TYPE RELATIONS
                   |
                   v
          DEFINE COMMON CONTRACTS
                   |
                   v
             IMPLEMENT SYSTEM
                   |
                   v
             TEST AND REVIEW
```

## 13.2 Design review questions

Before approving an implementation, ask:

**Encapsulation:**

- Can invalid state be created?
- Are access boundaries meaningful?

**Abstraction:**

- Is the public interface understandable?
- Are unnecessary details hidden?

**Inheritance:**

- Is the subtype relationship valid?
- Does the derived type preserve the base contract?

**Polymorphism:**

- Are implementations genuinely interchangeable?
- Is dynamic dispatch actually needed?

---

# 14. Git and GitHub Practice 🐙

## 14.1 Suggested laboratory structure

```text
oop-four-pillars-lab/
│
├── README.md
│
├── encapsulation/
│   ├── cpp/
│   └── java/
│
├── abstraction/
│   ├── cpp/
│   └── java/
│
├── inheritance/
│   ├── cpp/
│   └── java/
│
├── polymorphism/
│   ├── cpp/
│   └── python/
│
└── documentation/
    ├── DESIGN_ANALYSIS.md
    └── IMPLEMENTATION_COMPARISON.md
```

## 14.2 Git workflow

```bash
git switch -c feature/oop-four-pillars

git add .

git commit -m "Implement four OOP pillars examples"

git push -u origin feature/oop-four-pillars
```

Create a pull request.

Include:

- Implementation overview.
- Design decisions.
- Test results.
- Language comparisons.
- Known limitations.

---

# 15. Testing and Quality Assurance 🧪

## 15.1 Encapsulation testing

Verify that:

- Invalid values are rejected.
- Valid operations work.
- Internal state remains consistent.
- Public operations enforce expected rules.

## 15.2 Abstraction testing

Verify that:

- The public interface behaves as documented.
- Concrete implementations satisfy the interface contract.
- Callers do not depend unnecessarily on internal details.

## 15.3 Inheritance testing

Verify that:

- Derived objects satisfy base-type expectations.
- Overridden methods behave correctly.
- Base-class destruction is safe where polymorphic deletion is supported.

In C++, polymorphic base classes generally need an appropriate virtual destructor when objects may be deleted through base-class pointers.

## 15.4 Polymorphism testing

Verify that:

- The intended implementation is invoked.
- Different implementations produce appropriate behaviour.
- The common interface is respected.
- Unsupported operations fail safely.

---

# 16. Debugging and Code Review 🔍

Consider:

```cpp
class BankAccount {
public:
    double balance;
};
```

Review this design.

### Problem

The balance can be modified without validation.

### Improvement

```cpp
class BankAccount {
private:
    double balance = 0;

public:
    bool deposit(double amount) {
        if (amount <= 0) {
            return false;
        }

        balance += amount;
        return true;
    }
};
```

Now the operation enforces a basic business rule.

### Review this inheritance design

```cpp
class Animal {
public:
    virtual void fly() = 0;
};

class Penguin : public Animal {
};
```

Question:

Should every animal be required to fly?

No.

The abstraction is too restrictive.

A better design separates capabilities from the general animal abstraction.

This is a useful introduction to interface segregation and substitutability.

---

# 17. Industry Applications 🌍

## 17.1 Android development 📱

Android software uses:

- Encapsulation for internal component state.
- Abstraction for repository and service interfaces.
- Inheritance where framework or domain hierarchies are appropriate.
- Polymorphism for interchangeable implementations.

Kotlin also encourages composition and interface-oriented design.

## 17.2 Banking software 🏦

Encapsulation protects account invariants.

Abstraction hides transaction-processing details.

Polymorphism can support different payment mechanisms.

## 17.3 Game development 🎮

Different game entities can share common contracts while implementing specialised behaviour.

However, large game engines often use composition and data-oriented techniques rather than relying entirely on inheritance.

## 17.4 Operating systems and systems software 🖥️

OOP principles can help organise:

- Device interfaces.
- Resource abstractions.
- Storage components.
- Network components.

But systems programming also relies heavily on procedural, generic and data-oriented approaches.

## 17.5 Enterprise software 🏢

Enterprise applications frequently use:

- Encapsulated domain entities.
- Abstract service contracts.
- Interface-based implementations.
- Dependency injection.
- Polymorphic components.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M04-A01

### Project: Multi-Method Payment System

**Training level:** L1 — Guided Developer Training.

### Scenario

A company wants a payment application supporting:

- UPI.
- Credit card.
- Digital wallet.

The system must:

1. Accept payment requests.
2. Validate payment amounts.
3. Process different payment methods.
4. Maintain transaction status.
5. Return payment results.

### Task A — Encapsulation

Protect transaction state and enforce valid payment amounts.

### Task B — Abstraction

Define a common payment interface.

### Task C — Inheritance or interface implementation

Create suitable concrete payment implementations.

### Task D — Polymorphism

Process different payment types through a common interface.

### Task E — Testing

Test:

- Valid payment.
- Invalid amount.
- Unsupported payment.
- Failed transaction.
- Successful transaction.

### Task F — Documentation

Create:

```text
PAYMENT_REQUIREMENTS.md
PAYMENT_DOMAIN_MODEL.md
PAYMENT_INTERFACE_DESIGN.md
PAYMENT_IMPLEMENTATION.md
PAYMENT_TEST_REPORT.md
PAYMENT_ARCHITECTURE_REVIEW.md
```

### Acceptance criteria

- Internal state is controlled.
- Interfaces are clearly defined.
- Implementation responsibilities are separated.
- Polymorphic behaviour works correctly.
- Invalid requests are handled.
- Design decisions are documented.

---

# 19. Engineering Challenge 🚀

## Challenge — Design a Modular Smart Device Ecosystem

### Scenario

You are developing software for a family of smart devices.

Supported devices:

- Smartphones.
- Smart televisions.
- Smart speakers.
- Smart watches.

They share some capabilities but have different specialised behaviours.

### Your mission

Design a system using the four pillars appropriately.

### Suggested conceptual model

```text
                 SMART DEVICE
                      |
             +--------+--------+
             |                 |
             v                 v
        Common Identity    Common State
             |                 |
             +--------+--------+
                      |
               COMMON INTERFACE
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
   Smartphone       TV          Smart Speaker
       |              |              |
       v              v              v
   Specialised    Specialised     Specialised
   Behaviour      Behaviour       Behaviour
```

### Advanced questions

1. Which attributes should be private?
2. Which operations should be public?
3. Which capabilities should be represented through interfaces?
4. Which devices should share a base type?
5. Should every smart device inherit from one large class?
6. Which operations should use runtime polymorphism?
7. Would composition be more appropriate for some components?
8. How would you test each implementation?
9. How would you add a new device without changing unrelated components?
10. How would you prevent invalid device states?

### Expected deliverable

A professional architecture document containing:

- Object model.
- Encapsulation strategy.
- Abstraction interfaces.
- Type relationships.
- Polymorphic operations.
- Design trade-offs.
- Test strategy.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define encapsulation.
2. Define abstraction.
3. Define inheritance.
4. Define polymorphism.
5. Explain public, private and protected access.
6. What is an abstract class?
7. What is a pure virtual function?
8. What is method overriding?
9. What is function overloading?
10. What is runtime polymorphism?

### T2 — Comparison Questions

1. Differentiate encapsulation and abstraction.
2. Differentiate inheritance and composition.
3. Differentiate overloading and overriding.
4. Compare compile-time and runtime polymorphism.
5. Compare abstract classes and interfaces.

### T3 — Logical Questions

1. Why should account balance be encapsulated?
2. Why does a payment system benefit from abstraction?
3. Why is a car an inappropriate subtype of engine?
4. Why should a penguin not automatically inherit a flying requirement?
5. Why can excessive inheritance create tight coupling?

### T4 — Programming Questions

1. Implement a bank account using encapsulation.
2. Create an abstract shape class.
3. Implement single and multilevel inheritance.
4. Demonstrate function overloading.
5. Demonstrate runtime polymorphism.

### T5 — Engineering Questions

Design a payment-processing system using the four pillars.

Explain why each pillar is useful in your design.

## Professional Assessment

| Assessment | Expected capability |
|---|---|
| P1 — Requirement Analysis | Identify design responsibilities |
| P2 — Interface Design | Create meaningful abstractions |
| P3 — Architecture | Select appropriate relationships |
| P4 — Code Review | Identify poor OOP design |
| P5 — Technical Communication | Defend design decisions |

---

# 21. Mastery and Progress Tracker 📈

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 04 checklist

- [ ] Understand encapsulation.
- [ ] Understand access specifiers.
- [ ] Understand data hiding.
- [ ] Understand object invariants.
- [ ] Understand abstraction.
- [ ] Understand abstract classes.
- [ ] Understand interfaces.
- [ ] Understand inheritance.
- [ ] Understand inheritance types.
- [ ] Understand method overriding.
- [ ] Understand polymorphism.
- [ ] Understand function overloading.
- [ ] Understand operator overloading.
- [ ] Understand runtime dispatch.
- [ ] Distinguish all four pillars.
- [ ] Compare C++, Java and Python implementations.
- [ ] Complete the payment laboratory.
- [ ] Complete the professional assignment.
- [ ] Complete the engineering challenge.

### Mastery record

```text
Module: 04

Title:
The Four Pillars of Object-Oriented Programming

Documentation Status: Not Started

Conceptual Mastery: L0
Implementation Mastery: L0
Problem-Solving Mastery: L0
Professional Mastery: L0

Technical Assessment: Pending
Professional Assessment: Pending

Engineering Evidence: Pending

Overall Mastery: L0
```

---

# 22. Completion Criteria and Next Steps 🏁

## 22.1 When is this module complete?

You should be able to:

- Explain the four pillars clearly.
- Implement encapsulation.
- Design useful abstractions.
- Identify appropriate inheritance relationships.
- Implement polymorphic behaviour.
- Distinguish abstraction from encapsulation.
- Distinguish inheritance from composition.
- Understand compile-time and runtime polymorphism.
- Compare different language implementations.
- Review object-oriented designs professionally.

## 22.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| Encapsulation only means making variables private | It is a broader organisation and access-control principle |
| Abstraction and encapsulation are identical | They solve related but different design problems |
| Every class should inherit from another class | Independent classes are perfectly valid |
| Inheritance always improves reuse | Poor inheritance can create tight coupling |
| Overloading is runtime polymorphism | It is generally resolved at compile time |
| Every language uses the same OOP mechanisms | Language models differ |
| Polymorphism requires inheritance in every language | Duck typing and interface-based mechanisms can also provide polymorphic behaviour |
| More abstraction means better architecture | Abstractions should simplify the design |

## 22.3 Next module ➡️

**Module 05 — Object-Oriented Analysis and Problem Modelling.**

Now that you understand the four pillars, we'll learn how to examine a real-world problem and identify:

- Entities.
- Responsibilities.
- Attributes.
- Operations.
- Relationships.
- System boundaries.
- Requirements.
- Initial object models.

We'll move from understanding OOP concepts to designing software systems.

---

# Final Mental Model 🧠

Remember the four pillars using this compact model:

```text
                  OOP
                   |
     +-------------+-------------+
     |             |             |
     v             v             v
 ENCAPSULATION  ABSTRACTION  INHERITANCE
     |             |             |
 Protect         Simplify       Extend
 Internal       External       Related
 State          Interface      Types
     |             |             |
     +-------------+-------------+
                   |
                   v
              POLYMORPHISM
                   |
                   v
          Different Behaviours
           Through Common
              Interfaces
```

The four pillars help developers create software that is easier to understand, extend, test and maintain when applied appropriately.

---

## Module 04 — Final Reminder ❤️

Imagine you're reviewing a developer's code.

You find that:

- Anyone can modify important internal information.
- Every component knows unnecessary implementation details.
- The same code is duplicated everywhere.
- Adding a new implementation requires rewriting existing code.

You should immediately recognise opportunities for better object-oriented design. 🧠

But remember something equally important: **the goal is not to use all four pillars everywhere. The goal is to use the right concepts where they solve real engineering problems.** 💗

Protect the inside. Simplify the outside. Model genuine relationships. Support different behaviours. 

That's the heart of good object-oriented design. 🏛️🚀
