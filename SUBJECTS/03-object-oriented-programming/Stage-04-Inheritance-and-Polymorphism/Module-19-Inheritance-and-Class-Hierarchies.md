# 🧬 Module 19 — Inheritance and Class Hierarchies

> **Stage IV — Inheritance and Polymorphism** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module ID:** `STAGE-IV-M19`  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Track:** Inheritance, class hierarchies, object reuse and extensibility  
> **Professional Track:** Reusable component design, maintainability and software architecture

---

# 🌟 1. Module Introduction

Imagine that you are developing software for a university. 🎓

Your university has different types of people:

- Students.
- Teachers.
- Administrators.
- Librarians.
- Department heads.

Now think carefully: do all these people have completely different information? 🤔

Not really!

A student has a name, age and email address.  
A teacher also has a name, age and email address.  
An administrator has a name, age and email address.

However, they also have different responsibilities:

- A student attends classes.
- A teacher teaches students.
- An administrator manages university operations.

So, should we write the same code for storing names, ages and email addresses five different times? 😵

Absolutely not!

This is where **Inheritance** becomes useful. 💡

Inheritance allows one class to acquire and extend suitable characteristics and behaviour from another class.

Instead of repeatedly writing common functionality, we can define a common class and create specialised classes from it.

## 🧠 Our first visualisation

Imagine a family tree:

```text
                   PERSON
                     |
          +----------+----------+
          |          |          |
        STUDENT    TEACHER   ADMINISTRATOR
          |          |          |
        Studies    Teaches    Manages
```

The `PERSON` class represents common characteristics.

The other classes represent specialised types of people.

This is the fundamental idea behind an inheritance hierarchy. 🌳

## 🎯 Learning objectives

By completing this module, you should be able to:

1. Explain inheritance using real-world examples.
2. Understand base classes and derived classes.
3. Identify IS-A relationships.
4. Understand single inheritance.
5. Understand multilevel inheritance.
6. Understand hierarchical inheritance.
7. Understand multiple inheritance.
8. Understand hybrid inheritance.
9. Differentiate inheritance from composition.
10. Understand access control in inheritance.
11. Explain constructor and destructor behaviour.
12. Understand method overriding.
13. Compare inheritance across programming languages.
14. Identify inheritance-related design problems.
15. Design maintainable class hierarchies.
16. Implement inheritance-based systems.
17. Review inheritance designs like a professional software engineer.

---

# 📚 2. Prerequisites and Knowledge Connections

Before studying inheritance, recall the concepts from previous modules.

| Previous Concept | Connection to Module 19 |
|---|---|
| Module 01 — Introduction to OOP | Inheritance is an OOP mechanism |
| Module 02 — Programming Paradigms | OOP provides one approach to organising software |
| Module 03 — Objects, Identity, State and Behaviour | Derived objects contain state and behaviour |
| Module 04 — Four Pillars of OOP | Inheritance supports the OOP design model |
| Module 05 — Object-Oriented Analysis | Inheritance relationships are discovered during domain modelling |
| Module 06 — Choosing Programming Paradigms | Inheritance is not appropriate for every problem |
| Module 07 — Classes and Objects | Inheritance connects classes |
| Module 08 — Encapsulation | Access modifiers control member accessibility |
| Module 09 — Constructors | Base and derived objects require initialisation |
| Module 10 — Object Lifetime | Inheritance affects object construction and destruction |
| Module 11 — Static and Instance Members | Inherited classes interact with different member categories |
| Module 12 — Abstract Data Types | Inheritance can implement or extend abstract contracts |
| Modules 13–18 — Lifecycle and Memory | Inheritance interacts with memory, ownership and polymorphic destruction |

**Important:** Inheritance is not simply copying code from one class into another. It represents a relationship between types and establishes rules about behaviour, substitutability and access. ⚠️

---

# 🏙️ 3. Real-World Problem — Why Do We Need Inheritance?

Suppose you are building a university management application.

Initially, you create three classes.

### Without inheritance

```cpp
class Student {
public:
    string name;
    int age;
    string email;

    void attendClass() {}
};

class Teacher {
public:
    string name;
    int age;
    string email;

    void teach() {}
};

class Administrator {
public:
    string name;
    int age;
    string email;

    void manageUniversity() {}
};
```

Notice something suspicious. 👀

The attributes `name`, `age` and `email` are repeated in every class.

Imagine having 50 different types of university employees and users.

Would you enjoy maintaining the same information in 50 places?

Probably not. 😭

### Problems with this approach

- Code duplication.
- Repeated maintenance.
- Inconsistent implementations.
- Difficult expansion.
- Increased chances of mistakes.

### With inheritance

We introduce a common `Person` class.

```cpp
class Person {
public:
    string name;
    int age;
    string email;
};

class Student : public Person {
public:
    void attendClass() {}
};

class Teacher : public Person {
public:
    void teach() {}
};

class Administrator : public Person {
public:
    void manageUniversity() {}
};
```

Now the common characteristics are defined once.

The specialised classes acquire those characteristics through inheritance.

### Visual comparison

```text
WITHOUT INHERITANCE

Student        Teacher        Administrator
   |              |                  |
 name             name               name
 age              age                age
 email            email              email
 attendClass()    teach()             manage()


WITH INHERITANCE

                  PERSON
                    |
             name, age, email
                    |
          +---------+----------+
          |         |          |
       STUDENT   TEACHER   ADMINISTRATOR
          |         |          |
       attend()   teach()    manage()
```

💡 **Engineering insight:** Inheritance can reduce duplication, but its most important purpose is modelling meaningful type relationships and enabling specialised behaviour through a common abstraction.

---

# 🧩 4. Conceptual Foundations of Inheritance

## 4.1 What is inheritance?

**Definition:**

Inheritance is an object-oriented programming mechanism through which a new class derives from an existing class and acquires accessible members and behaviour, while being able to introduce additional members or specialise inherited behaviour.

Let's simplify that. 🧸

Imagine you receive a bicycle from your older sibling.

You already have:

- Wheels.
- Brakes.
- A handlebar.
- A seat.

Now you add:

- A basket.
- A headlight.
- A different seat.

You did not need to build the entire bicycle again.

You started with an existing structure and extended it.

Inheritance follows a similar conceptual idea.

However, remember that programming inheritance creates a type relationship, not a physical copying process like inheriting a bicycle. ⚠️

## 4.2 Important terminology

Consider this example:

```cpp
class Animal {
public:
    void eat() {
        cout << "Animal is eating\n";
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Dog is barking\n";
    }
};
```

Here:

| Term | Meaning | Example |
|---|---|---|
| Base class | Class being inherited from | `Animal` |
| Parent class | Another name for base class | `Animal` |
| Superclass | Common terminology in other languages | `Animal` |
| Derived class | Class that inherits from another class | `Dog` |
| Child class | Another name for derived class | `Dog` |
| Subclass | Common terminology in other languages | `Dog` |
| Inherited member | Accessible member obtained through inheritance | `eat()` |
| Specialised member | New member introduced by derived class | `bark()` |

### Visualisation

```text
       BASE CLASS
         ANIMAL
            |
       Inheritance
            |
       DERIVED CLASS
           DOG

Animal:
    eat()

Dog:
    eat()       ← inherited
    bark()      ← newly introduced
```

## 4.3 The IS-A relationship

One of the most important concepts in inheritance is the **IS-A relationship**.

A dog IS AN animal.

A student IS A person.

A car IS A vehicle.

A smartphone IS AN electronic device.

These relationships can often be represented using inheritance.

```text
DOG IS AN ANIMAL          ✓
STUDENT IS A PERSON       ✓
CAR IS A VEHICLE          ✓

ENGINE IS A CAR           ✗
WHEEL IS A CAR            ✗
```

Why are the last two incorrect?

Because an engine is a component of a car, not a type of car.

This distinction will become extremely important when we study composition in Module 21. 🧠

### The substitutability test

Ask yourself:

> If a function expects a `Person`, should it be reasonable to provide a `Student`?

If the answer is yes, and the `Student` correctly fulfils the expected `Person` behaviour, the relationship may be appropriate.

```cpp
void introduce(Person& person) {
    person.displayInformation();
}
```

A `Student` should be usable wherever a `Person` is expected if the inheritance contract is correctly designed.

This idea connects to the **Liskov Substitution Principle**, which we will study in Stage VII.

### Important distinction

An IS-A relationship should be semantically meaningful.

A class should not inherit from another class merely because it wants to reuse a few methods.

Inheritance communicates a type relationship to every developer who reads the architecture. ⚠️

---

# 🏗️ 5. Internal Working — What Actually Happens?

Let's understand inheritance beyond syntax.

Consider:

```cpp
class Animal {
public:
    string name;

    void eat() {
        cout << "Eating\n";
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Barking\n";
    }
};
```

When we create:

```cpp
Dog myDog;
```

The resulting `Dog` object contains its own `Animal` base-class subobject and its derived-class portion.

Conceptually:

```text
myDog
┌─────────────────────────────┐
│        DOG OBJECT           │
│                             │
│  ┌───────────────────────┐  │
│  │ ANIMAL BASE SUBOBJECT │  │
│  │                       │  │
│  │ name                  │  │
│  │                       │  │
│  └───────────────────────┘  │
│                             │
│  DOG-SPECIFIC PART          │
│                             │
│  bark() behaviour           │
│                             │
└─────────────────────────────┘
```

This is a conceptual diagram, not a guaranteed byte-for-byte memory layout.

### Step-by-step execution

1. `Dog` is declared as a derived class of `Animal`.
2. The compiler establishes the inheritance relationship.
3. A `Dog` object is created.
4. Its `Animal` base-class subobject is initialised.
5. The derived portion is initialised.
6. The object can use accessible inherited members and its own members.

### Try this

```cpp
Dog myDog;

myDog.name = "Bruno";

myDog.eat();
myDog.bark();
```

Output:

```text
Eating
Barking
```

Why does `myDog.eat()` work?

Because `Dog` publicly inherits from `Animal`, and `eat()` is a public member of `Animal`.

### Important internal distinction

Inheritance does not mean that the derived class automatically receives every possible internal detail of the base class.

Accessibility rules matter.

A private member of a base class remains inaccessible directly from the derived class, even though the base-class subobject exists inside the derived object.

---

# 🌳 6. Types of Inheritance

Traditional OOP education commonly identifies five inheritance structures.

1. Single inheritance.
2. Multilevel inheritance.
3. Multiple inheritance.
4. Hierarchical inheritance.
5. Hybrid inheritance.

Let's understand each one visually and technically.

## 6.1 Single Inheritance

### Definition

Single inheritance occurs when one derived class inherits directly from one base class.

### Visualisation

```text
       ANIMAL
          |
          |
          ▼
         DOG
```

One parent, one child.

### C++ implementation

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    void eat() {
        cout << "Animal is eating\n";
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Dog is barking\n";
    }
};

int main() {
    Dog d;

    d.eat();
    d.bark();

    return 0;
}
```

Output:

```text
Animal is eating
Dog is barking
```

### Python implementation

```python
class Animal:
    def eat(self):
        print("Animal is eating")


class Dog(Animal):
    def bark(self):
        print("Dog is barking")


d = Dog()

d.eat()
d.bark()
```

### Java implementation

```java
class Animal {
    void eat() {
        System.out.println("Animal is eating");
    }
}

class Dog extends Animal {
    void bark() {
        System.out.println("Dog is barking");
    }
}

public class Main {
    public static void main(String[] args) {
        Dog d = new Dog();

        d.eat();
        d.bark();
    }
}
```

### Real-world examples

- Person → Student.
- Vehicle → Car.
- Animal → Dog.
- Account → SavingsAccount.

### Advantages

- Simple hierarchy.
- Easy maintenance.
- Clear type relationship.
- Supports specialisation.

### Limitations

- A poorly designed base class can impose unnecessary behaviour on its derived classes.
- Excessive inheritance can make code difficult to understand.

---

## 6.2 Multilevel Inheritance

### Definition

Multilevel inheritance occurs when a class inherits from another derived class, creating a chain of inheritance.

### Visualisation

```text
          LIVING THING
                |
                ▼
              ANIMAL
                |
                ▼
                DOG
                |
                ▼
             PUPPY
```

Think of it as a chain.

`Dog` inherits from `Animal`.

`Puppy` inherits from `Dog`.

Therefore, `Puppy` can access suitable inherited members from both earlier levels.

### C++ implementation

```cpp
#include <iostream>
using namespace std;

class LivingThing {
public:
    void grow() {
        cout << "Growing\n";
    }
};

class Animal : public LivingThing {
public:
    void eat() {
        cout << "Eating\n";
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Barking\n";
    }
};

int main() {
    Dog d;

    d.grow();
    d.eat();
    d.bark();

    return 0;
}
```

Output:

```text
Growing
Eating
Barking
```

### Python implementation

```python
class LivingThing:
    def grow(self):
        print("Growing")


class Animal(LivingThing):
    def eat(self):
        print("Eating")


class Dog(Animal):
    def bark(self):
        print("Barking")


d = Dog()

d.grow()
d.eat()
d.bark()
```

### Understanding the inheritance chain

```text
LivingThing
    |
    | grow()
    |
    ▼
  Animal
    |
    | eat()
    |
    ▼
   Dog
    |
    | bark()
    |
    ▼
  Puppy
```

A class lower in the chain can acquire accessible members from earlier levels.

### Real-world example

```text
UniversityMember
       |
       ▼
    Employee
       |
       ▼
    Teacher
       |
       ▼
SeniorTeacher
```

### Advantages

- Supports progressive specialisation.
- Avoids repeated common definitions.
- Helps represent genuine layered classifications.

### Limitations

- Long inheritance chains become difficult to understand.
- Changes in a base class can affect many derived classes.
- Behaviour may become difficult to trace.
- Deep hierarchies can create strong coupling.

💡 **Professional recommendation:** Prefer shallow, meaningful hierarchies unless the domain genuinely requires deeper specialisation.

---

## 6.3 Multiple Inheritance

### Definition

Multiple inheritance occurs when one derived class inherits directly from two or more base classes.

### Visualisation

```text
       CAMERA       PHONE
           \         /
            \       /
             \     /
            SMARTPHONE
```

A smartphone combines capabilities associated with cameras and phones.

### C++ implementation

```cpp
#include <iostream>
using namespace std;

class Camera {
public:
    void takePhoto() {
        cout << "Photo captured\n";
    }
};

class Phone {
public:
    void makeCall() {
        cout << "Calling someone\n";
    }
};

class SmartPhone : public Camera, public Phone {
public:
    void browseInternet() {
        cout << "Browsing internet\n";
    }
};

int main() {
    SmartPhone s;

    s.takePhoto();
    s.makeCall();
    s.browseInternet();

    return 0;
}
```

Output:

```text
Photo captured
Calling someone
Browsing internet
```

### What happened?

`SmartPhone` inherits from:

- `Camera`.
- `Phone`.

It can use accessible functionality from both base classes.

### Python implementation

```python
class Camera:
    def take_photo(self):
        print("Photo captured")


class Phone:
    def make_call(self):
        print("Calling someone")


class SmartPhone(Camera, Phone):
    def browse_internet(self):
        print("Browsing internet")


s = SmartPhone()

s.take_photo()
s.make_call()
s.browse_internet()
```

### Java comparison

Java classes cannot extend multiple classes.

This is invalid:

```java
class SmartPhone extends Camera, Phone {
}
```

However, Java supports implementing multiple interfaces.

```java
interface Camera {
    void takePhoto();
}

interface Phone {
    void makeCall();
}

class SmartPhone implements Camera, Phone {

    public void takePhoto() {
        System.out.println("Photo captured");
    }

    public void makeCall() {
        System.out.println("Calling someone");
    }
}
```

This demonstrates an important difference between class inheritance and interface implementation.

### Multiple inheritance is not universally supported

| Language | Multiple Class Inheritance |
|---|---|
| C++ | Supported |
| Python | Supported |
| Java | Not supported |
| C# | Not supported |
| JavaScript | No native multiple class inheritance |
| TypeScript | No multiple class inheritance |
| Kotlin | One superclass, multiple interfaces |
| Swift | Class inheritance is single; protocols can be adopted multiple times |
| Go | Uses embedding and interfaces rather than conventional class inheritance |
| Rust | Uses traits rather than conventional class inheritance |

### When should multiple inheritance be used?

Use it when multiple base-type relationships are genuinely meaningful and the language's semantics make the resulting design understandable.

Do not use it simply because you want to combine unrelated utility methods.

---

# ⚠️ 7. The Diamond Problem

This is one of the most important topics associated with multiple inheritance in C++.

Let's understand it carefully.

Imagine:

- A person can receive university identification.
- A student is a person.
- An employee is also a person.
- A teaching assistant is both a student and an employee.

### Visualisation

```text
                 PERSON
                /      \
               /        \
              ▼          ▼
          STUDENT      EMPLOYEE
              \          /
               \        /
                ▼      ▼
             TEACHING ASSISTANT
```

Now imagine that both `Student` and `Employee` inherit from `Person` using ordinary, non-virtual inheritance.

The resulting `TeachingAssistant` object can contain two separate `Person` base-class subobjects.

```text
       TEACHING ASSISTANT
       ┌──────────────────────┐
       │                      │
       │ STUDENT PART         │
       │   └── PERSON PART A  │
       │                      │
       │ EMPLOYEE PART        │
       │   └── PERSON PART B  │
       │                      │
       └──────────────────────┘
```

Now consider:

```cpp
ta.name;
```

Which `Person::name` should the compiler select?

The one inherited through `Student` or the one inherited through `Employee`?

This can produce an ambiguity.

That is the classic **Diamond Problem**.

## 7.1 C++ solution: Virtual inheritance

C++ provides virtual inheritance to solve this shared-base-subobject problem.

```cpp
#include <iostream>
using namespace std;

class Person {
public:
    string name;
};

class Student : virtual public Person {
};

class Employee : virtual public Person {
};

class TeachingAssistant : public Student, public Employee {
};

int main() {
    TeachingAssistant ta;

    ta.name = "Aman";

    cout << ta.name << endl;

    return 0;
}
```

Output:

```text
Aman
```

### Visualisation after virtual inheritance

```text
              PERSON
             /      \
            /        \
           ▼          ▼
       STUDENT      EMPLOYEE
            \        /
             \      /
              ▼    ▼
       TEACHING ASSISTANT

       ONE SHARED PERSON
       BASE SUBOBJECT
```

Virtual inheritance allows the most-derived object to contain one shared virtual base-class subobject for that inheritance path.

### Important technical detail

The most-derived class is responsible for initialising virtual base classes in C++.

For example, if `TeachingAssistant` provides a constructor, it can initialise the virtual `Person` base.

```cpp
class Person {
public:
    string name;

    Person(string n) : name(n) {}
};

class Student : virtual public Person {
public:
    Student() : Person("Student") {}
};

class Employee : virtual public Person {
public:
    Employee() : Person("Employee") {}
};

class TeachingAssistant : public Student, public Employee {
public:
    TeachingAssistant() : Person("Teaching Assistant") {}
};
```

When constructing `TeachingAssistant`, its constructor controls the initialisation of the virtual `Person` base.

### Important

Virtual inheritance is not the same thing as virtual functions.

| Virtual Inheritance | Virtual Functions |
|---|---|
| Controls shared base-class subobjects | Enables runtime polymorphic dispatch |
| Addresses a multiple-inheritance diamond issue | Enables derived implementations to be selected through base interfaces |
| Uses `virtual` in the base-class specification | Uses `virtual` on member-function declarations in C++ |

Do not confuse these two concepts. 😄

### Professional perspective

Virtual inheritance solves a language-level ambiguity, but it does not automatically make a complicated hierarchy a good design.

Often, interfaces or composition can produce a simpler architecture.

---

## 7.2 Java's approach to the diamond issue

Java avoids multiple inheritance of classes.

However, interfaces can contain default methods, so conflicting inherited defaults must sometimes be resolved explicitly.

```java
interface A {
    default void display() {
        System.out.println("A");
    }
}

interface B {
    default void display() {
        System.out.println("B");
    }
}

class C implements A, B {

    @Override
    public void display() {
        A.super.display();
    }
}
```

The class explicitly resolves the conflict.

This is not identical to C++ virtual inheritance because the underlying class-object model is different.

---

# 🌲 8. Hierarchical Inheritance

### Definition

Hierarchical inheritance occurs when multiple derived classes inherit from the same base class.

### Visualisation

```text
                 VEHICLE
                    |
          +---------+---------+
          |         |         |
          ▼         ▼         ▼
         CAR      BIKE      TRUCK
```

All three derived classes inherit suitable characteristics from `Vehicle`.

### C++ implementation

```cpp
#include <iostream>
using namespace std;

class Vehicle {
public:
    void start() {
        cout << "Vehicle started\n";
    }
};

class Car : public Vehicle {
public:
    void fourWheels() {
        cout << "Car has four wheels\n";
    }
};

class Bike : public Vehicle {
public:
    void twoWheels() {
        cout << "Bike has two wheels\n";
    }
};

class Truck : public Vehicle {
public:
    void carryGoods() {
        cout << "Truck carries goods\n";
    }
};

int main() {
    Car c;
    Bike b;
    Truck t;

    c.start();
    c.fourWheels();

    b.start();
    b.twoWheels();

    t.start();
    t.carryGoods();

    return 0;
}
```

### Real-world applications

- Payment → CreditCardPayment, UpiPayment, CashPayment.
- Notification → EmailNotification, SMSNotification, PushNotification.
- Employee → Manager, Developer, Designer.
- Vehicle → Car, Motorcycle, Truck.

### Advantages

- Shared functionality is centralised.
- Each derived class can introduce specialised behaviour.
- Common interfaces can support future extensibility.

### Risks

If the base class contains too many unrelated responsibilities, every derived class becomes unnecessarily dependent on it.

---

# 🧪 9. Hybrid Inheritance

### Definition

Hybrid inheritance is a combination of two or more inheritance structures.

For example, a hierarchy may combine multilevel and multiple inheritance.

### Visualisation

```text
                 PERSON
                /      \
               /        \
              ▼          ▼
          STUDENT      EMPLOYEE
              \          /
               \        /
                ▼      ▼
             TEACHING ASSISTANT
                    |
                    ▼
              RESEARCH ASSISTANT
```

This combines:

- Hierarchical inheritance.
- Multiple inheritance.
- Multilevel inheritance.

### C++ implementation

```cpp
#include <iostream>
using namespace std;

class Person {
public:
    void identity() {
        cout << "I am a person\n";
    }
};

class Student : virtual public Person {
public:
    void study() {
        cout << "Studying\n";
    }
};

class Employee : virtual public Person {
public:
    void work() {
        cout << "Working\n";
    }
};

class TeachingAssistant : public Student, public Employee {
public:
    void assist() {
        cout << "Assisting students\n";
    }
};

int main() {
    TeachingAssistant ta;

    ta.identity();
    ta.study();
    ta.work();
    ta.assist();

    return 0;
}
```

Hybrid inheritance is a structural category, not a special keyword in C++.

Its exact implementation depends on the inheritance relationships involved.

### Advantages

- Represents complex classifications.
- Combines multiple specialisations.
- Can model genuine domain structures.

### Limitations

- Can produce complicated object relationships.
- Can introduce ambiguity.
- May increase coupling.
- Can become difficult to maintain.

---

# 📊 10. Comparison of All Five Inheritance Types

| Type | Structure | Main Idea |
|---|---|---|
| Single | A → B | One base, one derived class |
| Multilevel | A → B → C | Inheritance chain |
| Multiple | A + B → C | One class, multiple base classes |
| Hierarchical | A → B, C, D | Multiple derived classes share one base |
| Hybrid | Combination | Multiple inheritance structures combined |

### Memory trick 🧠

```text
SINGLE      = ONE PARENT
MULTILEVEL  = CHAIN
MULTIPLE    = MANY PARENTS
HIERARCHICAL= MANY CHILDREN
HYBRID      = COMBINATION
```

---

# 🔐 11. Access Control in Inheritance

Inheritance does not mean every member becomes accessible everywhere.

Access modifiers determine how members can be accessed.

Recall the three major C++ access modifiers:

- `public`
- `protected`
- `private`

Let's understand them using a university example.

```cpp
class Person {
public:
    string name;

protected:
    int age;

private:
    string password;
};
```

Now create:

```cpp
class Student : public Person {
public:
    void display() {
        cout << name << endl;
        cout << age << endl;

        // cout << password;
    }
};
```

Why is `password` inaccessible?

Because private members cannot be accessed directly from a derived class.

The base class can still provide controlled operations for accessing or modifying private state.

## 11.1 C++ inheritance modes

C++ supports three inheritance access modes:

```cpp
class Derived : public Base {
};

class Derived : protected Base {
};

class Derived : private Base {
};
```

These modes affect how inherited `public` and `protected` members are exposed through the derived class.

### Access conversion table

| Base Member | Public Inheritance | Protected Inheritance | Private Inheritance |
|---|---|---|---|
| Public | Public | Protected | Private |
| Protected | Protected | Protected | Private |
| Private | Not directly accessible | Not directly accessible | Not directly accessible |

### Important distinction

A private base-class member still exists as part of the base-class subobject, but a derived-class member cannot access it directly.

## 11.2 Visualisation

```text
BASE CLASS

Public       → Accessible through public interface
Protected    → Accessible in base and derived classes
Private      → Accessible inside base class only

              |
              ▼

DERIVED CLASS

Can directly access:
    Public members
    Protected members

Cannot directly access:
    Private members
```

## 11.3 Public inheritance

```cpp
class Animal {
public:
    void eat() {}
protected:
    int age;
private:
    int secret;
};

class Dog : public Animal {
};
```

Public inheritance preserves the public interface of the base class.

It normally represents an IS-A relationship.

## 11.4 Protected inheritance

```cpp
class Dog : protected Animal {
};
```

The inherited public and protected members become protected in the derived class.

They are not exposed as public members of `Dog`.

## 11.5 Private inheritance

```cpp
class Dog : private Animal {
};
```

The inherited public and protected members become private within `Dog`.

This represents an implementation relationship more than a public substitutable IS-A relationship.

### Engineering recommendation

Use public inheritance when the derived type should genuinely behave as a subtype of the base type.

Use protected or private inheritance only when their specific access and implementation semantics are justified.

---

# 🌍 12. Inheritance Across Programming Languages

Our subject is not limited to C++.

Different programming languages support different inheritance models.

Understanding these differences is essential for professional software engineering.

## 12.1 C++

C++ supports:

- Single inheritance.
- Multilevel inheritance.
- Multiple inheritance.
- Hierarchical inheritance.
- Hybrid inheritance.
- Public, protected and private inheritance.
- Virtual inheritance.

Example:

```cpp
class Animal {
public:
    void eat() {}
};

class Dog : public Animal {
public:
    void bark() {}
};
```

Important features:

- Multiple class inheritance is supported.
- Access modes affect inherited member accessibility.
- Base classes are initialised before derived-class members.
- Virtual inheritance can share a common virtual base subobject.
- Virtual functions support runtime polymorphism.

## 12.2 Java

Java supports:

- Single class inheritance.
- Multilevel inheritance.
- Hierarchical inheritance.
- Multiple interface implementation.

Java does not support multiple inheritance of classes.

Example:

```java
class Animal {
    void eat() {
        System.out.println("Eating");
    }
}

class Dog extends Animal {
    void bark() {
        System.out.println("Barking");
    }
}
```

Important keyword:

```java
extends
```

For interfaces:

```java
class SmartDevice implements Camera, InternetDevice {
}
```

Important keywords:

- `extends`
- `implements`
- `super`

Java's class hierarchy ultimately connects to `Object` unless a class directly or indirectly extends another class.

## 12.3 Python

Python supports:

- Single inheritance.
- Multilevel inheritance.
- Multiple inheritance.
- Hierarchical inheritance.
- Hybrid inheritance.

Example:

```python
class Animal:
    def eat(self):
        print("Eating")


class Dog(Animal):
    def bark(self):
        print("Barking")


d = Dog()

d.eat()
d.bark()
```

Python uses:

```python
class Derived(Base):
    pass
```

Python also provides:

- Method Resolution Order (MRO).
- `super()`.
- Multiple inheritance.
- Dynamic attribute lookup.

We will examine MRO and method resolution more deeply in Module 23.

## 12.4 C#

C# supports:

- Single class inheritance.
- Multilevel inheritance.
- Hierarchical inheritance.
- Multiple interface implementation.

It does not support multiple class inheritance.

Example:

```csharp
class Animal
{
    public void Eat()
    {
        Console.WriteLine("Eating");
    }
}

class Dog : Animal
{
    public void Bark()
    {
        Console.WriteLine("Barking");
    }
}
```

C# uses the colon `:` for inheritance and interface implementation.

## 12.5 JavaScript

JavaScript uses prototype-based inheritance.

Modern JavaScript provides `class` syntax, but classes are built on its prototype system.

```javascript
class Animal {
    eat() {
        console.log("Eating");
    }
}

class Dog extends Animal {
    bark() {
        console.log("Barking");
    }
}

const d = new Dog();

d.eat();
d.bark();
```

JavaScript does not provide native multiple class inheritance through multiple `extends` clauses.

Capabilities can be combined through composition, mixins and delegation.

## 12.6 TypeScript

TypeScript supports class inheritance and interface implementation.

```typescript
class Animal {
    eat(): void {
        console.log("Eating");
    }
}

class Dog extends Animal {
    bark(): void {
        console.log("Barking");
    }
}
```

TypeScript also supports multiple interface implementation.

```typescript
interface Camera {
    takePhoto(): void;
}

interface Phone {
    makeCall(): void;
}

class SmartPhone implements Camera, Phone {
    takePhoto(): void {
        console.log("Photo captured");
    }

    makeCall(): void {
        console.log("Calling");
    }
}
```

## 12.7 Kotlin

Kotlin supports single class inheritance and multiple interface implementation.

```kotlin
open class Animal {
    fun eat() {
        println("Eating")
    }
}

class Dog : Animal() {
    fun bark() {
        println("Barking")
    }
}
```

Notice something important:

Kotlin classes are final by default.

A class must be declared `open` to allow inheritance.

## 12.8 Swift

Swift supports single class inheritance and multiple protocol conformance.

```swift
class Animal {
    func eat() {
        print("Eating")
    }
}

class Dog: Animal {
    func bark() {
        print("Barking")
    }
}
```

Swift encourages protocol-oriented design and value types in many situations.

## 12.9 Go

Go does not use conventional class-based inheritance.

It provides:

- Structs.
- Methods.
- Interfaces.
- Embedding.
- Composition.

Example:

```go
package main

import "fmt"

type Animal struct{}

func (a Animal) Eat() {
    fmt.Println("Eating")
}

type Dog struct {
    Animal
}

func main() {
    d := Dog{}

    d.Eat()
}
```

The `Animal` field is embedded in `Dog`, and its promoted methods can be accessed through the `Dog` value.

However, embedding is not equivalent to traditional class inheritance.

A `Dog` is not automatically substitutable for an `Animal` merely because it embeds one.

Go's interfaces provide implicit behavioural contracts.

## 12.10 Rust

Rust does not provide conventional class inheritance.

It uses:

- Structs.
- Traits.
- Implementations.
- Composition.
- Generics.
- Ownership and borrowing.

Example:

```rust
trait Animal {
    fn eat(&self);
}

struct Dog;

impl Animal for Dog {
    fn eat(&self) {
        println!("Eating");
    }
}

fn main() {
    let d = Dog;
    d.eat();
}
```

A trait defines behaviour that a type can implement.

Traits are not identical to base classes.

### Language comparison summary

| Language | Class Inheritance | Multiple Class Inheritance | Alternative Mechanisms |
|---|---|---|---|
| C++ | Yes | Yes | Composition, templates |
| Java | Yes | No | Interfaces |
| Python | Yes | Yes | Protocols, composition |
| C# | Yes | No | Interfaces |
| JavaScript | Yes, prototype-based | No | Mixins, composition |
| TypeScript | Yes | No | Interfaces |
| Kotlin | Yes | No | Interfaces, delegation |
| Swift | Yes | No | Protocols |
| Go | No conventional class inheritance | No | Embedding, interfaces |
| Rust | No conventional class inheritance | No | Traits, composition |

**Remember:** A language without conventional class inheritance can still support abstraction, code reuse and polymorphism. 🧠

---

# 🏗️ 13. Constructors and Destructors in Inheritance

This section connects inheritance with Module 09 and Module 10.

When an object belongs to a derived class, its base-class portion must also be initialised.

## 13.1 Constructor execution order in C++

Consider:

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    Animal() {
        cout << "Animal constructor\n";
    }

    ~Animal() {
        cout << "Animal destructor\n";
    }
};

class Dog : public Animal {
public:
    Dog() {
        cout << "Dog constructor\n";
    }

    ~Dog() {
        cout << "Dog destructor\n";
    }
};

int main() {
    Dog d;
}
```

Output:

```text
Animal constructor
Dog constructor
Dog destructor
Animal destructor
```

### Why this order?

Construction:

```text
BASE CLASS
    |
    ▼
DERIVED CLASS
```

Destruction:

```text
DERIVED CLASS
    |
    ▼
BASE CLASS
```

The base subobject must be constructed before the derived-class portion can finish construction.

During destruction, the derived-class portion is destroyed before its base-class portion.

### Visual timeline

```text
OBJECT CREATION
──────────────────────────

1. Animal constructor
          |
          ▼
2. Dog constructor
          |
          ▼
      OBJECT READY


OBJECT DESTRUCTION
──────────────────────────

3. Dog destructor
          |
          ▼
4. Animal destructor
```

## 13.2 Parameterised base constructors

```cpp
#include <iostream>
using namespace std;

class Person {
public:
    string name;

    Person(string n) : name(n) {
        cout << "Person created\n";
    }
};

class Student : public Person {
public:
    int rollNumber;

    Student(string n, int r)
        : Person(n), rollNumber(r) {
        cout << "Student created\n";
    }
};

int main() {
    Student s("Aman", 101);

    cout << s.name << endl;
    cout << s.rollNumber << endl;

    return 0;
}
```

Output:

```text
Person created
Student created
Aman
101
```

Notice:

```cpp
: Person(n), rollNumber(r)
```

This is a member initialiser list.

It explicitly initialises the base class and the derived class's member.

### Important C++ rule

Base classes are initialised before derived-class members.

Within a class, members are initialised in their declaration order, not the order in which they appear in the member initialiser list.

## 13.3 Java constructor chaining

Java uses `super()` to invoke a superclass constructor.

```java
class Person {
    String name;

    Person(String name) {
        this.name = name;
        System.out.println("Person created");
    }
}

class Student extends Person {
    int rollNumber;

    Student(String name, int rollNumber) {
        super(name);

        this.rollNumber = rollNumber;

        System.out.println("Student created");
    }
}
```

The superclass constructor must be invoked before the derived constructor performs its ordinary instance initialisation work.

## 13.4 Python constructor chaining

Python commonly uses `super()`.

```python
class Person:
    def __init__(self, name):
        self.name = name
        print("Person created")


class Student(Person):
    def __init__(self, name, roll_number):
        super().__init__(name)

        self.roll_number = roll_number

        print("Student created")


s = Student("Aman", 101)
```

Output:

```text
Person created
Student created
```

### Why use `super()`?

It allows a class to invoke the next appropriate implementation in the method resolution order.

In simple single inheritance, this often means calling the parent implementation.

In multiple inheritance, cooperative `super()` calls can follow the full MRO.

---

# 🔄 14. Method Overriding

Inheritance also allows a derived class to provide a specialised implementation of an inherited method.

This is called **method overriding**.

### Example

Imagine that every animal makes a sound.

But different animals make different sounds.

```cpp
class Animal {
public:
    void sound() {
        cout << "Animal makes a sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() {
        cout << "Dog barks\n";
    }
};
```

Here, `Dog` defines a method with the same name and a matching signature as the accessible method in `Animal`.

This hides the base-class method for ordinary calls through a `Dog` object in this example.

```cpp
Dog d;

d.sound();
```

Output:

```text
Dog barks
```

### Important distinction

This example demonstrates method hiding, not runtime polymorphism.

For runtime polymorphism in C++, the base method needs to be virtual.

We will study virtual functions in Module 23.

### Java overriding

```java
class Animal {
    void sound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    @Override
    void sound() {
        System.out.println("Dog barks");
    }
}
```

The `@Override` annotation helps the compiler verify that the method is actually overriding an inherited method.

### Python overriding

```python
class Animal:
    def sound(self):
        print("Animal sound")


class Dog(Animal):
    def sound(self):
        print("Dog barks")


d = Dog()
d.sound()
```

Output:

```text
Dog barks
```

### Overriding vs overloading

| Method Overriding | Method Overloading |
|---|---|
| Redefines an inherited method | Provides multiple methods with the same name but different parameter lists where supported |
| Involves inheritance or an overriding relationship | Does not necessarily require inheritance |
| Specialises existing behaviour | Provides alternative ways to invoke an operation |
| C++ virtual methods enable runtime dispatch | C++ overload resolution happens at compile time |

Python does not support traditional signature-based method overloading in the same way as C++ or Java.

---

# 🧠 15. Inheritance vs Composition

This is one of the most important professional design decisions in OOP.

Inheritance:

```text
DOG IS AN ANIMAL
```

Composition:

```text
CAR HAS AN ENGINE
```

Let's understand the difference.

## 15.1 Inheritance example

```cpp
class Animal {
public:
    void eat() {}
};

class Dog : public Animal {
};
```

A dog is a type of animal.

## 15.2 Composition example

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

A car contains an engine.

An engine is not a type of car.

### Visual comparison

```text
INHERITANCE

        ANIMAL
           ▲
           |
           |
          DOG

        DOG IS AN ANIMAL


COMPOSITION

          CAR
           |
           | contains
           ▼
         ENGINE

        CAR HAS AN ENGINE
```

### Comparison

| Property | Inheritance | Composition |
|---|---|---|
| Relationship | IS-A | HAS-A |
| Main purpose | Type specialisation and substitutability | Building objects from collaborating components |
| Coupling | Often stronger | Often more flexible |
| Reuse | Inherited behaviour and contracts | Delegated component behaviour |
| Runtime flexibility | Depends on design | Often easier to replace components |
| Example | Dog → Animal | Car → Engine |

### When should you use inheritance?

Use inheritance when:

- A genuine IS-A relationship exists.
- The derived class can correctly fulfil the base-class contract.
- Shared behaviour and type relationships are meaningful.
- The hierarchy is understandable and maintainable.

### When should you use composition?

Use composition when:

- An object contains another object.
- Components can be replaced independently.
- You want to combine different behaviours.
- There is no meaningful IS-A relationship.
- You want to avoid unnecessary inheritance coupling.

💡 **Professional engineering rule:** Prefer composition when it models the domain more accurately; use inheritance when genuine subtype relationships justify it.

---

# 🏛️ 16. Inheritance and Software Architecture

Inheritance is not just a classroom concept.

It is used in real software systems.

## 16.1 Payment processing

```text
             PAYMENT
                |
       +--------+--------+
       |        |        |
       ▼        ▼        ▼
      UPI     CARD      CASH
```

Different payment implementations can specialise a common payment abstraction.

## 16.2 Notification systems

```text
            NOTIFICATION
                 |
       +---------+----------+
       |         |          |
       ▼         ▼          ▼
     EMAIL       SMS       PUSH
```

## 16.3 Android development

Android development uses class inheritance in several APIs.

For example, Android components such as activities are built on framework class hierarchies.

A simplified conceptual relationship:

```text
        Android Component
                 |
                 ▼
              Activity
                 |
                 ▼
           MainActivity
```

A real Android class hierarchy contains additional framework classes and lifecycle behaviour.

The example illustrates the general idea rather than a complete inheritance chain.

## 16.4 GUI frameworks

GUI frameworks often provide base classes for reusable interface components.

```text
              UI COMPONENT
                    |
          +---------+---------+
          |         |         |
          ▼         ▼         ▼
        BUTTON    TEXTBOX    PANEL
```

## 16.5 Game development

```text
              GAME OBJECT
                   |
          +--------+--------+
          |        |        |
          ▼        ▼        ▼
        PLAYER   ENEMY    NPC
```

Specialised game entities may share common state or behaviour.

However, modern game engines frequently combine inheritance with component-based architectures.

---

# 🧪 17. Practical Coding Laboratory

Now we move from understanding to engineering.

Complete these laboratories in C++ and Python first.

Then implement selected examples in Java and TypeScript.

## LAB 01 — Basic inheritance

**Objective:** Create a `Person` base class and a `Student` derived class.

Requirements:

- Person stores name and age.
- Student stores roll number.
- Student can display all information.
- Demonstrate inherited and derived members.

Expected output:

```text
Name: Aman
Age: 20
Roll Number: 101
```

## LAB 02 — Multilevel inheritance

Create:

```text
UniversityMember
       |
       ▼
    Employee
       |
       ▼
    Teacher
```

Requirements:

- UniversityMember stores name.
- Employee stores employee ID.
- Teacher stores subject.
- Display all information.

## LAB 03 — Multiple inheritance

Create:

```text
Camera       Phone
    \         /
     \       /
      SMARTPHONE
```

Requirements:

- Camera provides `takePhoto()`.
- Phone provides `makeCall()`.
- Smartphone provides `browseInternet()`.

Implement in C++ and Python.

Then explain why Java requires interfaces or composition for a comparable design.

## LAB 04 — Hierarchical inheritance

Create:

```text
              ACCOUNT
                 |
        +--------+--------+
        |        |        |
        ▼        ▼        ▼
     SAVINGS  CURRENT   STUDENT
```

Requirements:

- Account stores account number.
- Each derived type has its own specialised operation.
- Avoid repeating common account information.

## LAB 05 — Constructor execution

Create a three-level inheritance hierarchy.

Requirements:

- Give each class a constructor.
- Give each class a destructor in C++.
- Print execution order.
- Explain why construction and destruction occur in opposite directions.

## LAB 06 — Inheritance access control

Create a base class with:

- One public member.
- One protected member.
- One private member.

Derive another class using public inheritance.

Demonstrate which members are directly accessible.

Explain the reason for each result.

## LAB 07 — Diamond problem

Implement the diamond structure using C++.

Requirements:

- Create `Person`.
- Derive `Student` and `Employee`.
- Derive `TeachingAssistant` from both.
- Demonstrate ambiguity using ordinary inheritance.
- Resolve it using virtual inheritance.
- Explain how the shared virtual base works.

## LAB 08 — Method overriding

Create an `Animal` class with a `sound()` method.

Create derived classes:

- Dog.
- Cat.
- Cow.

Override the method in each class.

Then compare ordinary method hiding and virtual runtime dispatch in C++.

---

# 🧩 18. Problem-Solving and Engineering Analysis

Professional developers must decide whether inheritance is actually necessary.

Consider the following scenarios.

### Problem A

A university has students and teachers.

Both have names, email addresses and contact details.

**Question:** Would a common `Person` base class be appropriate?

Suggested reasoning:

Yes, if both types share a meaningful person contract and the system genuinely models them as specialised people.

### Problem B

A car has an engine.

**Question:** Should `Car` inherit from `Engine`?

Suggested reasoning:

No.

A car is not an engine.

Composition is more appropriate.

### Problem C

A smartphone can take photos and make calls.

**Question:** Must it inherit from two classes?

Suggested reasoning:

Not necessarily.

Depending on the language and architecture, interfaces, protocols, traits, composition or delegation may be more suitable.

### Problem D

A class inherits from five levels of base classes.

**Question:** Is this automatically good architecture?

Suggested reasoning:

No.

Deep inheritance can introduce coupling, obscure behaviour and make changes risky.

### Problem E

A derived class cannot correctly perform an operation promised by its base class.

**Question:** Is the inheritance relationship valid?

Suggested reasoning:

Probably not.

The derived class may violate the base-class contract, suggesting that the hierarchy needs redesign.

---

# 📐 19. Mathematical and Logical Foundations

Inheritance is primarily a type-system and software-design concept, but we can model its relationships logically.

## 19.1 Set-based model

Suppose:

- `Person` represents a set of people.
- `Student` represents a set of students.

If every student in the model is a person, then:

\[
Student \subseteq Person
\]

This means:

Every element of `Student` also belongs to `Person`.

Visualisation:

```text
          PERSON
     ┌─────────────────┐
     │                 │
     │    STUDENT      │
     │   ┌─────────┐   │
     │   │         │   │
     │   │         │   │
     │   └─────────┘   │
     │                 │
     └─────────────────┘
```

This is a useful conceptual model for subtype relationships.

However, software inheritance is not merely set inclusion: behavioural contracts and substitutability also matter.

## 19.2 Logical relationship

Let:

\[
Student(x) \Rightarrow Person(x)
\]

Meaning:

If an entity `x` is a student, then `x` is a person.

Similarly:

\[
Dog(x) \Rightarrow Animal(x)
\]

## 19.3 Hierarchy depth

Consider:

```text
A
|
B
|
C
|
D
```

The hierarchy depth from `A` to `D` is three inheritance edges.

A larger depth can increase the effort needed to understand inherited behaviour.

There is no universal mathematically correct maximum depth; the appropriate structure depends on domain complexity and language design.

---

# 🧑‍💻 20. Internship-Style Assignment

## Assignment ID: `STAGE-IV-M19-A01`

### Title: University Personnel Inheritance Framework

**Training level:** L1 — Guided Developer Training.

### Scenario

A university wants a software system that represents different categories of people.

The system must support:

- Students.
- Teachers.
- Administrators.
- Research assistants.
- Teaching assistants.

The university wants common information to be defined consistently while specialised behaviour remains separated.

### Functional requirements

1. Create a common `Person` base class.
2. Create a `Student` derived class.
3. Create an `Employee` derived class.
4. Create a `Teacher` derived class.
5. Create a `TeachingAssistant` type.
6. Store common person information.
7. Store specialised information in the relevant classes.
8. Demonstrate inheritance.
9. Demonstrate constructor chaining.
10. Demonstrate method overriding where appropriate.
11. Explain any multiple-inheritance design.
12. Avoid unnecessary class duplication.

### Non-functional requirements

- Maintainable architecture.
- Clear class responsibilities.
- Appropriate access control.
- Valid object initialisation.
- Consistent naming.
- Documented inheritance relationships.
- Understandable source code.
- Appropriate test coverage.

### Required implementations

| Implementation | Priority |
|---|---|
| C++20/23 | Mandatory |
| Python | Mandatory |
| Java | Comparative implementation |
| TypeScript | Comparative implementation |
| Kotlin | Optional extension |

### Expected deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
INHERITANCE_HIERARCHY.md
CLASS_DESIGN.md
CPP_IMPLEMENTATION.md
PYTHON_IMPLEMENTATION.md
LANGUAGE_COMPARISON.md
CONSTRUCTOR_EXECUTION.md
ACCESS_CONTROL_ANALYSIS.md
TEST_PLAN.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These documents are expected deliverables for your repository, not automatically generated project files.

### Submission requirements

Your submission should contain:

- Source code.
- Execution evidence.
- Test cases.
- Inheritance diagrams.
- Language comparison.
- Design explanation.
- Technical reflection.

### Review questions

1. Why did you create a `Person` base class?
2. Why does `Teacher` derive from `Employee`?
3. Should `TeachingAssistant` inherit from both `Student` and `Employee`?
4. Could composition produce a better model?
5. How does constructor execution work?
6. Which members are private, protected and public?
7. How would adding another personnel type affect your architecture?

---

# 🚀 21. Engineering Challenge

## Challenge ID: `STAGE-IV-M19-C01`

### Build a Multi-Category University System

Design a more advanced inheritance hierarchy.

The system should represent:

- Students.
- Undergraduate students.
- Postgraduate students.
- Employees.
- Teachers.
- Department heads.
- Administrators.

### Your challenge

Create an inheritance model that:

1. Minimises duplicated information.
2. Uses meaningful IS-A relationships.
3. Avoids unnecessarily deep hierarchies.
4. Maintains clear responsibilities.
5. Uses appropriate access modifiers.
6. Supports future extensions.
7. Avoids unnecessary multiple inheritance.
8. Has a documented design rationale.

### Advanced extension

Implement the same conceptual system in:

- C++.
- Java.
- Python.
- TypeScript.
- Kotlin.

Compare how each language expresses the same domain.

Do not force identical implementations when the languages have different type systems and inheritance mechanisms.

---

# 🔧 22. Professional Software Development Workflow

An engineer does not simply write classes and declare the task complete.

Follow this workflow.

### Step 1 — Understand the requirement

Identify the entities and their relationships.

### Step 2 — Analyse the domain

Determine:

- Which entities share characteristics?
- Which entities are genuine specialisations?
- Which relationships are IS-A?
- Which relationships are HAS-A?

### Step 3 — Design the hierarchy

Prepare an inheritance diagram before implementation.

### Step 4 — Select the language

Evaluate language capabilities and project requirements.

### Step 5 — Create a development branch

Example:

```bash
git switch -c feature/stage-iv-module-19-inheritance
```

### Step 6 — Implement

Write the base and derived classes.

### Step 7 — Test

Test:

- Inherited member accessibility.
- Constructor execution.
- Method overriding.
- Derived-class behaviour.
- Invalid operations.
- Relevant edge cases.

### Step 8 — Review

Check:

- Is inheritance justified?
- Is the hierarchy too deep?
- Are responsibilities clear?
- Is composition more appropriate?
- Are class contracts respected?

### Step 9 — Document

Explain the architecture and important design decisions.

### Step 10 — Submit a pull request

Provide:

- Problem description.
- Implementation summary.
- Test results.
- Design explanation.
- Known limitations.

---

# 🧪 23. Testing and Quality Assurance

Inheritance creates relationships that should be tested explicitly.

### Unit testing checklist

| Test ID | Test | Expected Result |
|---|---|---|
| T01 | Create base object | Successful construction |
| T02 | Create derived object | Successful construction |
| T03 | Access public inherited member | Accessible where permitted |
| T04 | Access protected member externally | Not directly accessible |
| T05 | Access private base member in derived class | Not directly accessible |
| T06 | Call inherited method | Correct inherited behaviour |
| T07 | Call overridden method | Correct specialised behaviour |
| T08 | Construct multilevel object | Correct construction order |
| T09 | Destroy derived object | Correct destruction sequence |
| T10 | Test invalid hierarchy assumptions | Design problem identified |

### C++ additional checks

Use:

- Compiler warnings.
- AddressSanitizer.
- UndefinedBehaviorSanitizer.
- Unit tests.
- Static analysis.

Example:

```bash
g++ -std=c++20 -Wall -Wextra -Wpedantic main.cpp -o app
```

Sanitizer-enabled example:

```bash
g++ -std=c++20 -g \
-fsanitize=address,undefined \
-fno-omit-frame-pointer \
main.cpp -o app
```

### Important memory-safety rule

If a C++ derived object is deleted through a base-class pointer, the base class generally needs a virtual destructor to ensure correct destruction of the derived object.

Example:

```cpp
class Base {
public:
    virtual ~Base() = default;
};

class Derived : public Base {
public:
    ~Derived() {
        // Release derived resources if necessary.
    }
};
```

This is an important connection to Modules 10 and 18.

---

# 🏭 24. Industry Applications

Inheritance and related type relationships appear in many engineering domains.

| Domain | Example |
|---|---|
| Android | Framework component hierarchies |
| Game development | Entity and specialised game-object models |
| GUI development | Widget and control hierarchies |
| Enterprise software | Employee and account models |
| Banking | Account specialisations |
| E-commerce | Product and product-category models |
| Networking | Protocol and transport abstractions |
| Backend development | Framework base classes and request handlers |
| Simulation | Physical entity hierarchies |
| Embedded software | Hardware abstraction and device specialisations |

### Systems engineering perspective

In systems software, inheritance must be evaluated carefully.

It can be useful for polymorphic interfaces and framework extension points.

However, composition, templates, traits, function pointers and explicit interfaces may be more suitable depending on the system's performance, memory and architectural requirements.

---

# 🧠 25. Common Mistakes and Misconceptions

| Misconception | Correct Understanding |
|---|---|
| Inheritance means copying code | It establishes a type relationship and inherited behaviour |
| Every derived class can access private base members | Private base members cannot be accessed directly by derived-class code |
| Multiple inheritance is available everywhere | Language support differs |
| Virtual inheritance and virtual functions are identical | They solve different problems |
| Inheritance is always better than composition | The relationship must justify inheritance |
| A derived class can always replace its base | It must satisfy the base-class contract |
| Every noun should become a class | Domain modelling requires responsibility and requirement analysis |
| More inheritance means better reuse | Excessive inheritance increases coupling |
| Java supports multiple class inheritance | Java supports multiple interface implementation instead |
| Go uses conventional class inheritance | Go uses composition, embedding and interfaces |
| Rust has traditional class inheritance | Rust uses traits, structs and composition |
| A public derived class is automatically well designed | Accessibility does not guarantee correct substitutability |

---

# 📝 26. Technical Assessment

## Part A — Conceptual Questions

1. Define inheritance.
2. Explain base class and derived class.
3. What is an IS-A relationship?
4. Explain single inheritance with an example.
5. Explain multilevel inheritance.
6. What is hierarchical inheritance?
7. Explain multiple inheritance.
8. What is hybrid inheritance?
9. Explain the diamond problem.
10. What is virtual inheritance in C++?
11. Explain public inheritance.
12. Differentiate public, protected and private inheritance.
13. Explain constructor execution order.
14. What is method overriding?
15. Differentiate inheritance and composition.

## Part B — Programming Questions

1. Implement single inheritance in C++.
2. Implement multilevel inheritance in Python.
3. Implement multiple inheritance in C++.
4. Implement hierarchical inheritance in Java.
5. Demonstrate constructor chaining.
6. Demonstrate access control.
7. Implement virtual inheritance to solve the diamond problem.
8. Demonstrate method overriding.
9. Create a university personnel hierarchy.
10. Compare a class-inheritance design with a composition-based design.

## Part C — Engineering Questions

1. When should inheritance be avoided?
2. How does inheritance influence coupling?
3. Why does Java restrict multiple class inheritance?
4. Why is composition useful for flexible architectures?
5. How can a derived class violate its base-class contract?
6. How does virtual inheritance affect C++ object construction?
7. Why should a polymorphic C++ base class generally have a virtual destructor?
8. How does Go model reusable behaviour without traditional class inheritance?

---

# 💼 27. Professional Assessment

| Assessment ID | Professional Skill |
|---|---|
| P01 | Requirement analysis |
| P02 | Domain relationship modelling |
| P03 | Inheritance hierarchy design |
| P04 | Language selection |
| P05 | Code organisation |
| P06 | Test design |
| P07 | Technical documentation |
| P08 | Git and GitHub workflow |
| P09 | Code review |
| P10 | Design justification |

### Suggested evaluation weights

| Component | Weight |
|---|---:|
| Inheritance fundamentals | 15% |
| Programming implementations | 20% |
| Language comparison | 10% |
| Hierarchy and domain modelling | 15% |
| Engineering assignment | 15% |
| Testing and debugging | 10% |
| Documentation and communication | 5% |
| Code review and delivery | 10% |
| **Total** | **100%** |

---

# 📈 28. Mastery and Progress Tracker

Track documentation, implementation, assessments and professional evidence separately.

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Inheritance fundamentals | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Base and derived classes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Single inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multilevel inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multiple inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Hierarchical inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Hybrid inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Diamond problem | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Access control | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Constructor chaining | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Method overriding | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-language comparison | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Inheritance vs composition | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional hierarchy design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery levels

- **L0 — Not Started:** Concept not yet studied.
- **L1 — Concepts Understood:** Can explain the concept.
- **L2 — Implementation Completed:** Can implement a guided example.
- **L3 — Standard Problems Solved:** Can independently solve ordinary problems.
- **L4 — Unfamiliar Problems Solved:** Can analyse unfamiliar requirements and select an appropriate design.
- **L5 — Advanced Mastery Demonstrated:** Can justify, implement, test, review and maintain professional-quality inheritance designs.

---

# ✅ 29. Module Completion Criteria

You can mark Module 19 as practically complete when you can:

- [ ] Explain inheritance without memorising a definition.
- [ ] Identify base and derived classes.
- [ ] Recognise meaningful IS-A relationships.
- [ ] Implement single inheritance.
- [ ] Implement multilevel inheritance.
- [ ] Implement multiple inheritance.
- [ ] Implement hierarchical inheritance.
- [ ] Explain hybrid inheritance.
- [ ] Explain the diamond problem.
- [ ] Resolve the C++ diamond problem using virtual inheritance.
- [ ] Understand public, protected and private inheritance.
- [ ] Explain constructor and destructor execution order.
- [ ] Implement constructor chaining in multiple languages.
- [ ] Understand method overriding.
- [ ] Distinguish overriding from overloading.
- [ ] Compare inheritance across the language ecosystem.
- [ ] Distinguish inheritance from composition.
- [ ] Design the University Personnel Inheritance Framework.
- [ ] Write automated tests.
- [ ] Document architecture decisions.
- [ ] Complete the internship-style assignment.
- [ ] Submit an engineering review.

---

# 🔗 30. Knowledge Connections — What Comes Next?

Module 19 establishes the foundations of inheritance.

The upcoming modules will extend this knowledge.

| Module | Topic | Connection |
|---|---|---|
| 20 | Multiple Inheritance, Interfaces and Mixins | Advanced reuse and behavioural contracts |
| 21 | Composition, Aggregation and Association | Object relationships and ownership |
| 22 | Compile-Time and Runtime Polymorphism | Different forms of polymorphic behaviour |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | How method selection works |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | Designing stable contracts |

### Your learning progression

```text
MODULE 19
Inheritance
    |
    ▼
MODULE 20
Interfaces and Mixins
    |
    ▼
MODULE 21
Object Relationships
    |
    ▼
MODULE 22
Polymorphism
    |
    ▼
MODULE 23
Dynamic Dispatch
    |
    ▼
MODULE 24
Abstraction and Interfaces
    |
    ▼
STAGE IV COMPLETION
```

---

# 🎓 31. Final Mental Model

Let's compress the entire module into one mental picture.

```text
                  INHERITANCE
                       |
           +-----------+-----------+
           |                       |
           ▼                       ▼
      BASE CLASS              DERIVED CLASS
           |                       |
           |                 Acquires suitable
           |                 inherited members
           |                       |
           +-----------+-----------+
                       |
                       ▼
                SPECIALISATION
                       |
           +-----------+-----------+
           |           |           |
           ▼           ▼           ▼
        SINGLE     MULTILEVEL   MULTIPLE
                       |
                       ▼
                  HIERARCHICAL
                       |
                       ▼
                     HYBRID
                       |
                       ▼
              SOFTWARE HIERARCHIES
                       |
                       ▼
              PROFESSIONAL DESIGN
```

Remember these five ideas:

1. **Inheritance establishes a type relationship.** 🧬
2. **A derived class can extend or specialise a base class.** 🏗️
3. **Access modifiers control inherited member accessibility.** 🔐
4. **Different programming languages implement inheritance differently.** 🌍
5. **Good engineering requires choosing inheritance only when the relationship makes sense.** 💡

The ultimate lesson is this:

> **Do not design a class hierarchy merely to reuse code; design it to represent meaningful relationships and preserve correct behaviour.** 🚀

---

# 📊 32. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Technical foundations | Documented |
| Inheritance structures | Documented |
| Multi-language comparisons | Documented |
| Visual explanations | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Assessment completion | Pending |
| Mastery evidence | Pending |

**Module 19 documentation: COMPLETE.** 📘

**Practical engineering mastery: PENDING.** 🛠️

**Next module: Module 20 — Multiple Inheritance, Interfaces and Mixins.** 🚀
