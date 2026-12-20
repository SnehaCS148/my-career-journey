# 🧬 Module 20 — Multiple Inheritance, Interfaces and Mixins

> **Stage IV — Inheritance and Polymorphism** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module ID:** `STAGE-IV-M20`  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Track:** Multiple inheritance, interfaces, mixins, traits and behavioural composition  
> **Professional Track:** Contract-based component development and reusable software architecture

---

# 🌟 1. Module Introduction

Imagine you are developing a smartphone operating system. 📱

Your smartphone can:

- Make phone calls. 📞
- Capture photographs. 📸
- Connect to the internet. 🌐
- Play music. 🎵
- Record videos. 🎥
- Send notifications. 🔔

Now here comes an interesting question. 🤔

Should we create one enormous class containing every possible feature?

```text
                  SMARTPHONE
                      |
       +--------------+--------------+
       |              |              |
       ▼              ▼              ▼
    CAMERA           PHONE          INTERNET
       |              |              |
    Photos           Calls          Network
```

That might work initially.

But imagine adding hundreds of features.

Your `Smartphone` class would become enormous, difficult to maintain and tightly coupled to everything.

We need better ways to organise capabilities.

This is where three important software engineering concepts enter the picture:

1. **Multiple Inheritance** — inheriting from multiple base classes where supported.
2. **Interfaces** — defining behavioural contracts that types agree to implement.
3. **Mixins** — reusing behaviour across unrelated classes without requiring a conventional shared parent hierarchy.

These concepts help engineers design flexible and reusable software.

## 🧠 Our central visualisation

Imagine building a superhero.

A superhero might have:

- Flying capability.
- Swimming capability.
- Fighting capability.
- Communication capability.

Instead of making one giant superhero blueprint, we can organise these capabilities separately.

```text
             SUPERHERO
                 |
      +----------+----------+
      |          |          |
      ▼          ▼          ▼
    FLYING    SWIMMING   COMMUNICATION
   CAPABILITY CAPABILITY  CAPABILITY
      |          |          |
      +----------+----------+
                 |
                 ▼
          COMPLETE HERO
```

This is a conceptual illustration of combining capabilities.

Different programming languages provide different mechanisms for achieving this.

**Our goal:** Understand those mechanisms and learn when each is appropriate. 🎯

## 🎯 Learning Objectives

By completing this module, you should be able to:

1. Explain multiple inheritance.
2. Understand the difference between multiple inheritance and multilevel inheritance.
3. Identify ambiguity in multiple inheritance.
4. Explain the diamond problem from Module 19.
5. Understand method resolution.
6. Understand interfaces and behavioural contracts.
7. Differentiate abstract classes and interfaces.
8. Understand default interface methods.
9. Understand mixins.
10. Understand traits in Rust.
11. Understand protocols in Swift.
12. Understand implicit interfaces in Go.
13. Understand Python's Method Resolution Order.
14. Understand C++ virtual inheritance.
15. Compare multiple inheritance mechanisms across languages.
16. Use composition and delegation as alternatives.
17. Design reusable capability-based components.
18. Build professional software using contract-based architecture.

---

# 📚 2. Prerequisites and Knowledge Connections

This module builds directly upon earlier concepts.

| Previous Module | Connection |
|---|---|
| Module 01 — Introduction to OOP | Understanding object-oriented design |
| Module 02 — Programming Paradigms | Different approaches to software organisation |
| Module 03 — Objects, Identity, State and Behaviour | Objects and their responsibilities |
| Module 04 — Four Pillars of OOP | Inheritance and abstraction |
| Module 05 — Object-Oriented Analysis | Identifying relationships and responsibilities |
| Module 06 — Choosing Programming Paradigms | Selecting appropriate programming models |
| Module 07 — Classes and Objects | Building reusable classes |
| Module 08 — Encapsulation | Controlling access to implementation |
| Module 09 — Constructors | Object initialisation |
| Module 10 — Object Lifetime | Managing inherited objects |
| Module 11 — Static and Instance Members | Shared and individual class state |
| Module 12 — Abstract Data Types | Behavioural contracts |
| Modules 13–18 — Lifecycle and Memory | Resource ownership and safe object design |
| Module 19 — Inheritance and Class Hierarchies | Base classes, derived classes and inheritance structures |

### Important distinction

Module 19 primarily explained:

**How one class inherits from another.**

Module 20 extends this idea:

**How a class can combine multiple capabilities and satisfy multiple behavioural contracts.**

---

# 🧩 3. Why Do We Need Multiple Inheritance, Interfaces and Mixins?

Let's start with a real-world problem.

## 3.1 The problem: Smart University Devices

Suppose you are building software for smart devices used across a university.

Your system has:

- Smart cameras.
- Smart speakers.
- Smartphones.
- Security devices.
- Network routers.

Different devices share different capabilities.

For example:

| Device | Camera | Network | Audio | Recording |
|---|---|---|---|---|
| Smartphone | Yes | Yes | Yes | Yes |
| Smart Camera | Yes | Yes | No | Yes |
| Smart Speaker | No | Yes | Yes | No |
| Security Device | Yes | Yes | Yes | Yes |
| Router | No | Yes | No | No |

Notice something important.

Not every device belongs to one simple category.

A smartphone is simultaneously:

- A communication device.
- A camera device.
- A network-connected device.
- An audio device.

How can we represent these capabilities without duplicating code?

There are multiple possible solutions.

### Solution A — Multiple inheritance

Where the language supports it, a class can inherit from multiple base classes.

### Solution B — Interfaces

A class agrees to implement multiple behavioural contracts.

### Solution C — Mixins

A class combines reusable behaviour supplied by mixin mechanisms.

### Solution D — Composition and delegation

A class contains separate objects and delegates work to them.

These are different design techniques. They are not interchangeable in every situation.

---

# 🧠 4. Understanding Multiple Inheritance

## 4.1 Definition

**Multiple inheritance** is an inheritance mechanism in which one derived class inherits directly from two or more base classes.

Let's simplify.

Suppose:

```text
      CAMERA        PHONE
          \          /
           \        /
            \      /
           SMARTPHONE
```

A smartphone inherits functionality from both `Camera` and `Phone`.

It can therefore use appropriate members inherited from both base classes.

## 4.2 C++ implementation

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
        cout << "Making a phone call\n";
    }
};

class Smartphone : public Camera, public Phone {
public:
    void browseInternet() {
        cout << "Browsing the internet\n";
    }
};

int main() {
    Smartphone device;

    device.takePhoto();
    device.makeCall();
    device.browseInternet();

    return 0;
}
```

### Output

```text
Photo captured
Making a phone call
Browsing the internet
```

### Understanding the syntax

```cpp
class Smartphone : public Camera, public Phone
```

Break it down:

- `class Smartphone` declares a new class.
- `public Camera` establishes public inheritance from `Camera`.
- `public Phone` establishes public inheritance from `Phone`.

The resulting class has two base-class subobjects, one from each base class.

### Memory visualisation

```text
             SMARTPHONE OBJECT
       ┌───────────────────────────┐
       │                           │
       │       CAMERA PART         │
       │    takePhoto()            │
       │                           │
       ├───────────────────────────┤
       │                           │
       │        PHONE PART         │
       │    makeCall()             │
       │                           │
       ├───────────────────────────┤
       │                           │
       │    SMARTPHONE PART        │
       │    browseInternet()       │
       │                           │
       └───────────────────────────┘
```

This is a conceptual representation, not a guaranteed physical memory layout.

---

# ⚠️ 5. Problems with Multiple Inheritance

Multiple inheritance is powerful, but it introduces additional complexity.

Let's understand the major problems.

## 5.1 Ambiguity

Imagine two base classes contain a method with the same name.

```cpp
#include <iostream>
using namespace std;

class Camera {
public:
    void start() {
        cout << "Camera started\n";
    }
};

class MusicPlayer {
public:
    void start() {
        cout << "Music player started\n";
    }
};

class SmartDevice : public Camera, public MusicPlayer {
};

int main() {
    SmartDevice device;

    // device.start();  // Ambiguous

    return 0;
}
```

Why is this ambiguous?

Because the compiler sees two possible inherited methods:

```text
Camera::start()
MusicPlayer::start()
```

Which one should it execute?

The compiler cannot choose automatically.

## 5.2 Resolving ambiguity using scope resolution

C++ allows us to specify the exact base-class method.

```cpp
int main() {
    SmartDevice device;

    device.Camera::start();

    device.MusicPlayer::start();

    return 0;
}
```

Output:

```text
Camera started
Music player started
```

We can also resolve the ambiguity inside the derived class.

```cpp
class SmartDevice : public Camera, public MusicPlayer {
public:
    void startCamera() {
        Camera::start();
    }

    void startMusic() {
        MusicPlayer::start();
    }
};
```

## 5.3 The diamond problem

Recall Module 19.

```text
              PERSON
             /      \
            /        \
           ▼          ▼
        STUDENT    EMPLOYEE
            \        /
             \      /
              ▼    ▼
        TEACHING ASSISTANT
```

If both `Student` and `Employee` independently inherit from `Person`, an ordinary C++ multiple-inheritance hierarchy can contain two separate `Person` base subobjects.

This can produce ambiguity.

### Solution: Virtual inheritance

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

### What did virtual inheritance accomplish?

It makes the two inheritance paths share one virtual `Person` base subobject in the final object.

### Important

Virtual inheritance and virtual functions solve different problems.

| Virtual Inheritance | Virtual Functions |
|---|---|
| Controls shared virtual base subobjects | Supports runtime polymorphic dispatch |
| Helps resolve certain multiple-inheritance diamond problems | Allows derived overrides to be selected through base interfaces |
| Used in inheritance declarations | Used in member-function declarations |

---

# 🌐 6. Understanding Interfaces

Now let's explore one of the most important concepts in software architecture.

## 6.1 What is an interface?

An **interface** defines a contract describing operations that a type promises to provide.

It tells us:

- What operations are available.
- What behaviour is expected.
- How other components can interact with the implementation.

An interface generally focuses on what a component can do rather than how it performs that work.

### Everyday analogy

Imagine a USB port. 🔌

You can connect:

- A keyboard.
- A mouse.
- A USB drive.
- A webcam.

The computer does not need every device to be internally manufactured in the same way.

It needs the devices to communicate through compatible protocols and expectations.

An interface in software serves a similar architectural purpose.

### Visualisation

```text
               USB CONTRACT
                    |
          +---------+---------+
          |         |         |
          ▼         ▼         ▼
       KEYBOARD    MOUSE     WEBCAM
          |         |         |
          ▼         ▼         ▼
       Different internal implementations
```

The common contract enables interaction without requiring identical implementations.

## 6.2 Interface example

Suppose we define a payment contract.

A payment processor must support:

```text
processPayment()
```

Different payment providers can implement this operation differently.

```text
             PAYMENT INTERFACE
                     |
          +----------+----------+
          |          |          |
          ▼          ▼          ▼
         UPI        CARD       WALLET
       PAYMENT    PAYMENT     PAYMENT
```

The application interacts with the common contract rather than depending directly on every payment implementation.

---

# ☕ 7. Interfaces in Java

Java provides a dedicated `interface` keyword.

Let's build a simple payment system.

```java
interface Payment {
    void processPayment(double amount);
}
```

This declares a payment contract.

Now implement it.

```java
class UpiPayment implements Payment {

    @Override
    public void processPayment(double amount) {
        System.out.println("UPI payment: " + amount);
    }
}
```

Another implementation:

```java
class CardPayment implements Payment {

    @Override
    public void processPayment(double amount) {
        System.out.println("Card payment: " + amount);
    }
}
```

### Complete program

```java
interface Payment {
    void processPayment(double amount);
}

class UpiPayment implements Payment {

    public void processPayment(double amount) {
        System.out.println("UPI payment: " + amount);
    }
}

class CardPayment implements Payment {

    public void processPayment(double amount) {
        System.out.println("Card payment: " + amount);
    }
}

public class Main {

    public static void main(String[] args) {

        Payment payment = new UpiPayment();

        payment.processPayment(500.0);

        payment = new CardPayment();

        payment.processPayment(1000.0);
    }
}
```

### Output

```text
UPI payment: 500.0
Card payment: 1000.0
```

### What is happening?

Look at this declaration:

```java
Payment payment = new UpiPayment();
```

The reference is declared using the interface type.

The actual object is a `UpiPayment`.

This allows the application to work with the common payment contract.

The same reference can later refer to another compatible implementation.

This is one of the foundations of polymorphism.

We will study the broader concept in Module 22.

---

# 🧱 8. Abstract Classes vs Interfaces

These two concepts are often confused.

Let's separate them carefully.

## 8.1 Abstract class

An abstract class is a class that cannot normally be instantiated directly and may contain abstract operations that derived classes must implement.

It can also contain:

- Fields.
- Constructors.
- Concrete methods.
- Abstract methods.
- Shared implementation.

Example in Java:

```java
abstract class Animal {

    String name;

    Animal(String name) {
        this.name = name;
    }

    void eat() {
        System.out.println(name + " is eating");
    }

    abstract void sound();
}
```

A derived class implements the abstract method.

```java
class Dog extends Animal {

    Dog(String name) {
        super(name);
    }

    @Override
    void sound() {
        System.out.println("Dog barks");
    }
}
```

Usage:

```java
public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog("Bruno");

        animal.eat();
        animal.sound();
    }
}
```

Output:

```text
Bruno is eating
Dog barks
```

## 8.2 Interface

An interface primarily defines a behavioural contract.

```java
interface Flyable {
    void fly();
}
```

A class implements it:

```java
class Bird implements Flyable {

    @Override
    public void fly() {
        System.out.println("Bird is flying");
    }
}
```

## 8.3 Comparison

| Feature | Abstract Class | Interface |
|---|---|---|
| Main purpose | Shared base abstraction | Behavioural contract |
| Instantiation | Cannot instantiate directly | Cannot instantiate directly |
| Instance fields | Can have instance fields | Java interfaces cannot have ordinary instance fields |
| Constructors | Can have constructors | No ordinary instance constructors |
| Concrete methods | Supported | Supported through permitted method forms |
| Abstract methods | Supported | Supported |
| Multiple inheritance | One class superclass in Java | Multiple interfaces can be implemented |
| State | Can maintain instance state | Usually focuses on contracts |
| Relationship | Shared class hierarchy | Capability or contract |

### Important modern Java detail

Java interfaces can contain:

- Abstract methods.
- Default methods.
- Static methods.
- Private helper methods.

Interface fields are implicitly `public static final`.

Therefore, the old statement that interfaces contain only abstract methods is incomplete.

---

# 🧠 9. Default Interface Methods

Sometimes an interface needs to provide a common implementation.

Modern languages provide different mechanisms for this.

### Java example

```java
interface Device {

    void start();

    default void showStatus() {
        System.out.println("Device is operational");
    }
}
```

Implementing class:

```java
class Smartphone implements Device {

    @Override
    public void start() {
        System.out.println("Smartphone started");
    }
}
```

Usage:

```java
Smartphone phone = new Smartphone();

phone.start();
phone.showStatus();
```

Output:

```text
Smartphone started
Device is operational
```

The class implements `start()` and inherits the default implementation of `showStatus()`.

### Why is this useful?

Imagine an interface already used by hundreds of classes.

Adding a new abstract method could require every implementation to change.

A suitable default method can sometimes extend the contract without requiring all implementations to provide their own version.

However, default methods need careful design because conflicting defaults can create ambiguity.

---

# 🧩 10. Understanding Mixins

Now comes a very interesting concept. 😎

## 10.1 What is a mixin?

A **mixin** is a language- or framework-specific mechanism for adding reusable behaviour to a class or object without requiring that behaviour to be represented as a conventional standalone superclass in a single-inheritance hierarchy.

The exact meaning and implementation vary across languages.

Think of mixins as reusable capability packages.

### Everyday analogy

Imagine a character in a game.

The character can acquire:

- Flying ability.
- Swimming ability.
- Healing ability.
- Invisible ability.

These capabilities can be combined in different ways.

```text
             CHARACTER
                 |
       +---------+---------+
       |         |         |
       ▼         ▼         ▼
     FLYING    HEALING   INVISIBILITY
      MIXIN     MIXIN       MIXIN
       |         |           |
       +---------+-----------+
                 |
                 ▼
           ENHANCED CHARACTER
```

The idea is to reuse behaviour without forcing every character into one rigid inheritance hierarchy.

## 10.2 Python mixin example

Python is especially suitable for demonstrating mixin patterns.

```python
class LoggerMixin:

    def log(self, message):
        print("[LOG]", message)


class SaveMixin:

    def save(self):
        print("Data saved")


class UserService(LoggerMixin, SaveMixin):

    def create_user(self):
        self.log("Creating user")
        self.save()


service = UserService()

service.create_user()
```

Output:

```text
[LOG] Creating user
Data saved
```

### What happened?

`LoggerMixin` provides reusable logging behaviour.

`SaveMixin` provides reusable saving behaviour.

`UserService` combines both.

### Visualisation

```text
       LOGGER MIXIN       SAVE MIXIN
             \              /
              \            /
               \          /
                ▼        ▼
                USER SERVICE
                     |
                     ▼
                create_user()
```

### Important design rule

A good mixin should usually have a focused responsibility.

For example:

- LoggingMixin.
- TimestampMixin.
- SerializationMixin.
- ValidationMixin.

Avoid building a giant mixin that handles unrelated operations.

---

# 🧭 11. Python Method Resolution Order (MRO)

When Python supports multiple inheritance, a question naturally appears:

**If two parent classes define the same method, which one should Python execute?**

Python uses the Method Resolution Order, commonly called MRO.

Let's understand it.

## 11.1 Simple example

```python
class A:
    def display(self):
        print("A")


class B:
    def display(self):
        print("B")


class C(A, B):
    pass


obj = C()

obj.display()
```

Output:

```text
A
```

Why?

Because Python resolves the method using the class's MRO.

Check it:

```python
print(C.mro())
```

Conceptually:

```text
C → A → B → object
```

Python searches the resolution order until it finds the requested method.

## 11.2 The C3 linearisation algorithm

Python uses C3 linearisation to calculate the MRO.

It aims to preserve:

1. Local precedence order.
2. Monotonicity.
3. A consistent ordering of inherited classes.

You do not need to manually calculate every MRO at first.

However, you should understand the result.

## 11.3 Another example

```python
class A:
    def show(self):
        print("A")


class B(A):
    def show(self):
        print("B")


class C(A):
    def show(self):
        print("C")


class D(B, C):
    pass


obj = D()

obj.show()

print(D.mro())
```

The resolution order is:

```text
D → B → C → A → object
```

Therefore, `B.show()` is selected.

## 11.4 Understanding `super()`

Python's `super()` does not simply mean "call my direct parent."

It means access the next implementation in the MRO.

Example:

```python
class A:
    def show(self):
        print("A")


class B(A):
    def show(self):
        print("B")
        super().show()


class C(A):
    def show(self):
        print("C")
        super().show()


class D(B, C):
    def show(self):
        print("D")
        super().show()


obj = D()
obj.show()
```

Output:

```text
D
B
C
A
```

This works because the classes cooperate through `super()` and follow the calculated MRO.

### Critical rule

For cooperative multiple inheritance, constructors and methods should be designed consistently.

Blindly using `super()` in classes that do not follow a compatible cooperative design can cause unexpected behaviour.

---

# 🌍 12. Multiple Inheritance and Interfaces Across Languages

Now we compare how different languages express these ideas.

## 12.1 C++

C++ supports:

- Multiple class inheritance.
- Abstract classes.
- Pure virtual functions.
- Virtual inheritance.
- Composition.

Example:

```cpp
class Printable {
public:
    virtual void print() = 0;

    virtual ~Printable() = default;
};

class Saveable {
public:
    virtual void save() = 0;

    virtual ~Saveable() = default;
};

class Document : public Printable, public Saveable {
public:
    void print() override {
        cout << "Printing document\n";
    }

    void save() override {
        cout << "Saving document\n";
    }
};
```

Here, `Printable` and `Saveable` are abstract classes used as interface-like contracts.

C++ does not have a separate built-in `interface` keyword.

## 12.2 Java

Java supports:

- One direct superclass.
- Multiple interface implementation.
- Default interface methods.
- Abstract classes.
- Interface-based polymorphism.

```java
interface Printable {
    void print();
}

interface Saveable {
    void save();
}

class Document implements Printable, Saveable {

    public void print() {
        System.out.println("Printing");
    }

    public void save() {
        System.out.println("Saving");
    }
}
```

## 12.3 Python

Python supports:

- Multiple class inheritance.
- Mixins.
- Abstract Base Classes.
- Protocols.
- Duck typing.
- MRO.

Example:

```python
from abc import ABC, abstractmethod


class Payment(ABC):

    @abstractmethod
    def process(self, amount):
        pass


class UpiPayment(Payment):

    def process(self, amount):
        print("UPI:", amount)
```

Python also supports structural contracts using `typing.Protocol`.

```python
from typing import Protocol


class Printable(Protocol):

    def print_document(self) -> None:
        ...


class Report:

    def print_document(self) -> None:
        print("Printing report")
```

A type can satisfy the protocol structurally without explicitly inheriting from it.

## 12.4 C#

C# supports:

- Single class inheritance.
- Multiple interface implementation.
- Abstract classes.
- Default interface implementations.
- Explicit interface implementation.

```csharp
interface IPrintable
{
    void Print();
}

interface ISaveable
{
    void Save();
}

class Document : IPrintable, ISaveable
{
    public void Print()
    {
        Console.WriteLine("Printing");
    }

    public void Save()
    {
        Console.WriteLine("Saving");
    }
}
```

C# commonly uses the `I` prefix for interface names, such as `IPrintable`.

This is a naming convention, not a language requirement.

## 12.5 JavaScript

JavaScript uses:

- Prototype-based inheritance.
- Classes.
- Mixins through object composition or copying.
- Delegation.

Example:

```javascript
const LoggerMixin = {
    log(message) {
        console.log("[LOG]", message);
    }
};

const SaveMixin = {
    save() {
        console.log("Saved");
    }
};

class UserService {
    createUser() {
        this.log("Creating user");
        this.save();
    }
}

Object.assign(
    UserService.prototype,
    LoggerMixin,
    SaveMixin
);

const service = new UserService();

service.createUser();
```

This is a simple mixin pattern.

However, copying methods onto a prototype has collision and inheritance considerations. More explicit composition may be preferable in larger systems.

## 12.6 TypeScript

TypeScript supports:

- Single class inheritance.
- Multiple interface implementation.
- Structural typing.
- Mixins through patterns and generic constructors.

Example:

```typescript
interface Printable {
    print(): void;
}

interface Saveable {
    save(): void;
}

class Document implements Printable, Saveable {

    print(): void {
        console.log("Printing");
    }

    save(): void {
        console.log("Saving");
    }
}
```

TypeScript interfaces primarily exist for static type checking and are erased from ordinary JavaScript output.

They are not runtime implementation objects.

## 12.7 Kotlin

Kotlin supports:

- Single class inheritance.
- Multiple interface implementation.
- Interface default implementations.
- Delegation using `by`.
- Abstract classes.

Example:

```kotlin
interface Printable {
    fun print()
}

interface Saveable {
    fun save()
}

class Document : Printable, Saveable {

    override fun print() {
        println("Printing")
    }

    override fun save() {
        println("Saving")
    }
}
```

### Kotlin delegation

```kotlin
interface Logger {
    fun log(message: String)
}

class ConsoleLogger : Logger {

    override fun log(message: String) {
        println(message)
    }
}

class UserService(
    private val logger: Logger
) : Logger by logger
```

Kotlin delegates the interface implementation to another object.

This is an important alternative to inheritance-based code reuse.

## 12.8 Swift

Swift uses:

- Protocols.
- Protocol extensions.
- Protocol composition.
- Single class inheritance.
- Delegation and composition.

Example:

```swift
protocol Printable {
    func printDocument()
}

protocol Saveable {
    func save()
}

class Document: Printable, Saveable {

    func printDocument() {
        print("Printing")
    }

    func save() {
        print("Saving")
    }
}
```

A type can conform to multiple protocols.

## 12.9 Go

Go uses:

- Interfaces.
- Implicit interface satisfaction.
- Struct embedding.
- Composition.
- Methods.

Example:

```go
package main

import "fmt"

type Printable interface {
    Print()
}

type Report struct{}

func (r Report) Print() {
    fmt.Println("Printing report")
}

func process(p Printable) {
    p.Print()
}

func main() {
    report := Report{}

    process(report)
}
```

Notice that `Report` does not explicitly declare that it implements `Printable`.

It satisfies the interface because it provides the required method.

This is called implicit interface implementation.

## 12.10 Rust

Rust uses:

- Traits.
- Trait implementations.
- Trait bounds.
- Trait objects.
- Composition.
- Generic programming.

Example:

```rust
trait Printable {
    fn print(&self);
}

trait Saveable {
    fn save(&self);
}

struct Document;

impl Printable for Document {
    fn print(&self) {
        println!("Printing");
    }
}

impl Saveable for Document {
    fn save(&self) {
        println!("Saving");
    }
}
```

A type can implement multiple traits.

Traits can also provide default method implementations.

```rust
trait Logger {
    fn log(&self, message: &str) {
        println!("[LOG] {}", message);
    }
}
```

### Important distinction

Rust traits are not identical to Java interfaces or C++ base classes.

They support different rules for coherence, generics, method dispatch and implementation.

---

# 📊 13. Complete Language Comparison

| Language | Multiple Class Inheritance | Interfaces / Contracts | Mixins / Alternatives |
|---|---|---|---|
| C++ | Yes | Abstract classes and pure virtual functions | Composition, templates |
| Java | No | Interfaces | Default methods, composition |
| Python | Yes | ABCs and Protocols | Mixins, multiple inheritance |
| C# | No | Interfaces | Default interface methods, composition |
| JavaScript | No native multiple class inheritance | No built-in nominal interface system | Prototype mixins, composition |
| TypeScript | No | Interfaces | Structural typing, mixin patterns |
| Kotlin | No | Interfaces | Delegation, composition |
| Swift | No | Protocols | Protocol extensions, composition |
| Go | No conventional class inheritance | Interfaces | Embedding, composition |
| Rust | No conventional class inheritance | Traits | Trait implementations, composition |

### Remember

A language may provide multiple ways to combine behaviour without supporting multiple class inheritance.

That distinction is extremely important.

---

# 🧠 14. Interface Segregation — A Preview of SOLID

Let's consider a poorly designed interface.

```java
interface Machine {
    void print();
    void scan();
    void fax();
}
```

Now imagine implementing it in a simple printer that cannot scan or fax.

What should the class do?

It may be forced to implement meaningless methods.

That is a design problem.

### Better design

```java
interface Printable {
    void print();
}

interface Scannable {
    void scan();
}

interface Faxable {
    void fax();
}
```

Now a printer can implement only the capabilities it actually supports.

```java
class SimplePrinter implements Printable {

    public void print() {
        System.out.println("Printing");
    }
}
```

A multifunction printer can implement all three.

```java
class MultiFunctionPrinter
        implements Printable, Scannable, Faxable {

    public void print() {}

    public void scan() {}

    public void fax() {}
}
```

### Visualisation

```text
        PRINTABLE
             |
             ▼
       SIMPLE PRINTER


 PRINTABLE  SCANNABLE  FAXABLE
      \         |        /
       \        |       /
        ▼       ▼      ▼
       MULTIFUNCTION PRINTER
```

### What principle are we approaching?

The **Interface Segregation Principle (ISP)**.

It says that clients should not be forced to depend on methods they do not use.

We will study SOLID thoroughly in Stage VII.

---

# 🏗️ 15. Composition and Delegation as Alternatives

Multiple inheritance and mixins are not the only ways to reuse behaviour.

Composition is often a better solution.

## 15.1 Composition

Composition means constructing an object using other objects as its components.

Example:

```cpp
#include <iostream>
using namespace std;

class Logger {
public:
    void log(string message) {
        cout << "[LOG] " << message << endl;
    }
};

class UserService {
private:
    Logger logger;

public:
    void createUser() {
        logger.log("Creating user");
        cout << "User created\n";
    }
};

int main() {
    UserService service;

    service.createUser();

    return 0;
}
```

Here, `UserService` contains a `Logger`.

It does not inherit from `Logger`.

## 15.2 Delegation

Delegation occurs when one object forwards a task to another object.

```text
             USER SERVICE
                   |
                   |
              delegates
                   |
                   ▼
                 LOGGER
                   |
                   ▼
              Writes log
```

### Why is delegation useful?

- Components can be replaced.
- Dependencies can be injected.
- Testing becomes easier.
- Responsibilities remain separated.
- The design avoids unnecessary inheritance relationships.

## 15.3 Dependency injection example

```python
class Logger:
    def log(self, message):
        print("[LOG]", message)


class UserService:

    def __init__(self, logger):
        self.logger = logger

    def create_user(self):
        self.logger.log("Creating user")


logger = Logger()

service = UserService(logger)

service.create_user()
```

`UserService` receives its logger from outside.

This is a basic form of dependency injection.

We will study dependency injection and inversion of control more deeply in Module 41.

---

# 🔬 16. Internal Working and Architectural Models

Let's compare how these mechanisms work conceptually.

## 16.1 Multiple inheritance

A derived type inherits from multiple base types.

```text
BASE A       BASE B
   \           /
    \         /
     ▼       ▼
      DERIVED
```

In C++, this creates base-class subobjects for the inheritance relationships, with virtual inheritance changing how shared virtual bases are represented.

## 16.2 Interface implementation

A type agrees to provide operations required by a contract.

```text
         INTERFACE
              |
              |
       IMPLEMENTATION
```

The language decides how the contract is checked and represented.

## 16.3 Mixin

A class receives reusable behaviour through a language-specific mixin mechanism.

```text
MIXIN A      MIXIN B
    \          /
     \        /
      ▼      ▼
       CLASS
```

## 16.4 Composition

One object contains other objects.

```text
        MAIN OBJECT
             |
       +-----+-----+
       |           |
       ▼           ▼
    LOGGER      STORAGE
```

### Summary

| Mechanism | What is being combined? |
|---|---|
| Multiple inheritance | Base-class relationships |
| Interface implementation | Behavioural contracts |
| Mixins | Reusable behaviour |
| Composition | Objects and components |
| Delegation | Responsibilities and operations |
| Traits | Behavioural capabilities and contracts in languages such as Rust |

---

# 🧪 17. Practical Coding Laboratories

Now let's apply everything.

Complete the following laboratories in C++ and Python first.

Then implement comparative versions in Java and TypeScript.

## LAB 01 — Multiple inheritance

**Objective:** Create a SmartDevice.

Requirements:

- `Camera` provides `takePhoto()`.
- `Phone` provides `makeCall()`.
- `SmartDevice` inherits from both.
- Add `browseInternet()`.

Expected output:

```text
Photo captured
Making call
Browsing internet
```

Languages:

- C++.
- Python.

## LAB 02 — Resolve ambiguity

Create two base classes with the same method name.

Requirements:

- Demonstrate ambiguity.
- Resolve using C++ scope resolution.
- Add a derived-class wrapper method.
- Explain why the compiler cannot choose automatically.

## LAB 03 — Diamond problem

Create:

```text
             PERSON
             /    \
            /      \
        STUDENT   EMPLOYEE
            \      /
             \    /
       TEACHING ASSISTANT
```

Requirements:

- First use ordinary inheritance.
- Observe duplicated base subobjects.
- Demonstrate ambiguity.
- Apply virtual inheritance.
- Explain the resulting object structure.

## LAB 04 — Java interfaces

Create:

- `Printable`.
- `Saveable`.
- `Document`.

Requirements:

- Document implements both interfaces.
- Implement all required methods.
- Use an interface reference to access the object.

## LAB 05 — Python mixins

Create:

- `LoggerMixin`.
- `TimestampMixin`.
- `SerializationMixin`.
- `UserService`.

Requirements:

- Combine reusable behaviour.
- Avoid duplicating methods.
- Keep each mixin focused.
- Inspect the MRO.

## LAB 06 — Go interfaces

Create:

- `Reader`.
- `Writer`.
- `FileStorage`.

Requirements:

- Implement required methods.
- Pass `FileStorage` to functions expecting the interfaces.
- Demonstrate implicit satisfaction.

## LAB 07 — Rust traits

Create:

- `Printable`.
- `Saveable`.
- `Document`.

Requirements:

- Implement both traits.
- Add a default method.
- Demonstrate trait-bound usage.

## LAB 08 — Composition and delegation

Create:

- `Logger`.
- `Database`.
- `UserService`.

Requirements:

- Inject Logger and Database.
- Delegate appropriate operations.
- Test using replaceable components.

---

# 🧩 18. Problem-Solving and Engineering Analysis

Analyse the following scenarios.

### Problem A — Smartphone

A smartphone can make calls, take photos and connect to the internet.

Which approach is appropriate?

Possible solutions:

- Multiple inheritance.
- Interfaces.
- Composition.
- Mixins.

There is no universally correct answer.

Evaluate language support, behaviour, ownership and architecture.

### Problem B — Printer

A printer can print, while a multifunction printer can print, scan and fax.

Should every printer implement all three operations?

No.

Smaller interfaces are more appropriate.

### Problem C — Logging

Many unrelated classes need logging functionality.

Should every class inherit from a common `Logger` base class?

Not necessarily.

A mixin, trait, interface-backed component or composition-based logger may be better.

### Problem D — Go service

A service must provide both reading and writing operations.

Should Go use multiple class inheritance?

Go does not provide conventional class inheritance.

Use interfaces and composition.

### Problem E — Python mixin

Two mixins define the same method.

What happens?

The result depends on Python's MRO and how the methods cooperate.

Inspect:

```python
print(MyClass.mro())
```

### Problem F — Interface evolution

An interface is implemented by hundreds of classes.

What happens if a new required abstract method is added?

Implementations may need updating.

Consider default methods where supported, interface versioning, adapter layers or smaller focused contracts.

---

# 📐 19. Mathematical and Logical Foundations

These concepts can be represented using sets, contracts and logical conditions.

## 19.1 Multiple capability model

Suppose:

\[
C = \{Camera, Phone, Network\}
\]

A smartphone supports:

\[
Smartphone = \{Camera, Phone, Network\}
\]

A smart camera supports:

\[
SmartCamera = \{Camera, Network\}
\]

This represents the capabilities available to each type.

It does not require these capabilities to be implemented using multiple inheritance.

## 19.2 Interface contract model

Suppose an interface requires two operations:

\[
I = \{f_1, f_2\}
\]

A concrete implementation must provide behaviour satisfying both operations.

For example:

\[
Payment = \{process(), refund()\}
\]

A payment implementation must meet the expected contract for both operations.

The actual language may express these requirements differently.

## 19.3 Behavioural substitutability

Suppose a component expects a type that supports a contract \(I\).

A concrete implementation \(T\) should satisfy the contract's requirements.

Conceptually:

\[
T \models I
\]

This means that type \(T\) fulfils interface contract \(I\).

The notation is conceptual rather than a universal programming-language operator.

## 19.4 MRO as an ordered search

Suppose Python calculates:

\[
MRO(D) = [D, B, C, A, object]
\]

When looking up a method, Python searches the resolution order according to its method lookup rules.

This ordered sequence determines which implementation is found first.

---

# 🧑‍💻 20. Internship-Style Assignment

## Assignment ID: `STAGE-IV-M20-A01`

### Title: Multi-Capability Smart University Device Framework

**Training level:** L1 — Guided Developer Training.

### Scenario

A university wants a platform for managing smart devices.

The system must support:

- Smart cameras.
- Smart speakers.
- Smart displays.
- Smartphones.
- Network devices.
- Security devices.

Different devices expose different capabilities.

### Functional requirements

1. Define a camera capability.
2. Define an audio capability.
3. Define a network capability.
4. Define a recording capability.
5. Implement appropriate capabilities for each device.
6. Demonstrate multiple inheritance where appropriate.
7. Demonstrate interfaces in Java or TypeScript.
8. Demonstrate mixins in Python.
9. Demonstrate traits in Rust.
10. Demonstrate implicit interfaces in Go.
11. Explain composition-based alternatives.
12. Avoid unnecessary dependencies.

### Non-functional requirements

- Clear component responsibilities.
- Reusable capabilities.
- Maintainable interfaces.
- Appropriate access control.
- Minimal coupling.
- Automated tests.
- Documented architecture.
- Idiomatic language implementations.

### Required implementations

| Language | Requirement |
|---|---|
| C++20/23 | Mandatory |
| Python | Mandatory |
| Java | Comparative implementation |
| TypeScript | Comparative implementation |
| Go | Comparative implementation |
| Rust | Advanced comparative implementation |

### Expected deliverables

```text
PROJECT_REQUIREMENTS.md
CAPABILITY_MODEL.md
INTERFACE_SPECIFICATION.md
MULTIPLE_INHERITANCE_DESIGN.md
MIXIN_DESIGN.md
CPP_IMPLEMENTATION.md
PYTHON_IMPLEMENTATION.md
JAVA_IMPLEMENTATION.md
TYPESCRIPT_IMPLEMENTATION.md
GO_IMPLEMENTATION.md
RUST_IMPLEMENTATION.md
COMPOSITION_ANALYSIS.md
TEST_PLAN.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected repository artefacts, not automatically created files.

### Submission evidence

- Source code.
- Architecture diagrams.
- Execution results.
- Test results.
- Interface documentation.
- Language comparison.
- Code review.
- Design justification.

---

# 🚀 21. Engineering Challenge

## Challenge ID: `STAGE-IV-M20-C01`

### Build a Modular University Capability Framework

Develop a system in which different components can acquire different capabilities.

Example capabilities:

```text
Authentication
Notification
Logging
Storage
Serialization
NetworkCommunication
Monitoring
```

Example components:

```text
StudentService
TeacherService
AdminService
NotificationService
DeviceService
```

### Your challenge

1. Design focused behavioural contracts.
2. Select appropriate reuse mechanisms.
3. Avoid giant interfaces.
4. Avoid unnecessary multiple inheritance.
5. Implement reusable mixins or traits where idiomatic.
6. Demonstrate composition and delegation.
7. Compare implementations across languages.
8. Test each capability independently.
9. Document architectural trade-offs.

### Advanced requirement

Design the framework so that a new notification provider can be introduced without rewriting the entire application.

This tests whether your architecture supports extension without unnecessary modification.

---

# 🔧 22. Professional Software Development Workflow

Use the following workflow for the assignment.

### Step 1 — Understand requirements

Identify what each component must do.

### Step 2 — Identify capabilities

Separate unrelated responsibilities.

### Step 3 — Define contracts

Write the required operations before implementation.

### Step 4 — Select reuse mechanisms

Choose among:

- Multiple inheritance.
- Interfaces.
- Mixins.
- Traits.
- Composition.
- Delegation.

### Step 5 — Create a feature branch

```bash
git switch -c feature/stage-iv-module-20-capability-framework
```

### Step 6 — Implement

Develop components independently.

### Step 7 — Test contracts

Verify that each implementation behaves correctly.

### Step 8 — Perform code review

Check coupling, cohesion, ambiguity and unnecessary abstractions.

### Step 9 — Document

Explain design choices and language-specific decisions.

### Step 10 — Submit a pull request

Include implementation details, test evidence and known limitations.

---

# 🧪 23. Testing and Quality Assurance

| Test ID | Test | Expected Result |
|---|---|---|
| T01 | Create a class with multiple C++ bases | Successful compilation |
| T02 | Call an ambiguous inherited method | Ambiguity detected |
| T03 | Resolve ambiguity with scope resolution | Correct method called |
| T04 | Use virtual inheritance | Shared virtual base subobject |
| T05 | Implement Java interface | Required methods supplied |
| T06 | Implement multiple interfaces | All required contracts satisfied |
| T07 | Combine Python mixins | Expected behaviour available |
| T08 | Inspect Python MRO | Correct resolution order |
| T09 | Use Go interface | Compatible type accepted |
| T10 | Implement Rust traits | Trait requirements fulfilled |
| T11 | Replace a composed component | Dependent component remains functional |
| T12 | Test invalid capability assumptions | Errors or rejected operations handled correctly |

### C++ compilation

```bash
g++ -std=c++20 -Wall -Wextra -Wpedantic main.cpp -o app
```

### Python tests

```bash
python -m pytest
```

### Java compilation

```bash
javac Main.java
java Main
```

### Go tests

```bash
go test ./...
```

### Rust tests

```bash
cargo test
```

---

# 🏭 24. Industry Applications

| Domain | Application |
|---|---|
| Android | Interface-based framework components |
| Backend engineering | Payment and notification contracts |
| Game development | Reusable capabilities and traits |
| Operating systems | Interfaces and device abstraction |
| Networking | Reader/writer and transport contracts |
| Enterprise applications | Repository and service interfaces |
| Web development | TypeScript structural contracts |
| Python automation | Mixins and abstract base classes |
| Cloud systems | Pluggable storage and monitoring providers |
| Embedded systems | Capability-oriented abstractions |

### Systems engineering perspective

In systems software, multiple inheritance should be evaluated against:

- Memory overhead.
- Object layout.
- Binary compatibility.
- ABI stability.
- Method dispatch.
- Runtime cost.
- Maintainability.

For some systems, composition, templates, traits or function tables may provide a simpler design.

The correct decision depends on actual constraints.

---

# ⚠️ 25. Common Mistakes and Misconceptions

| Misconception | Correct Understanding |
|---|---|
| Interfaces are the same as abstract classes | Their contracts and language semantics differ |
| Every language supports multiple class inheritance | Many languages restrict it |
| Mixins are identical to interfaces | Mixins provide reusable behaviour; interfaces primarily specify contracts |
| Go embedding is conventional inheritance | Embedding is a composition mechanism with method promotion |
| Rust traits are base classes | Traits define behaviour and type constraints |
| Python `super()` always calls the direct parent | It calls the next implementation in the MRO |
| Default methods remove all interface conflicts | Conflicting defaults still require resolution |
| Multiple inheritance is always bad | It can be useful when carefully designed |
| Multiple inheritance is always good for reuse | It can introduce ambiguity and coupling |
| Composition and inheritance are identical | They represent different relationships |
| TypeScript interfaces exist at runtime | Ordinary TypeScript interfaces are erased during compilation |
| Every mixin should contain many methods | Focused mixins are generally easier to maintain |

---

# 📝 26. Technical Assessment

## Part A — Conceptual Questions

1. Define multiple inheritance.
2. Explain the advantages and limitations of multiple inheritance.
3. What is ambiguity in multiple inheritance?
4. Explain virtual inheritance.
5. Define interface.
6. Explain behavioural contracts.
7. Differentiate abstract classes and interfaces.
8. What are default interface methods?
9. Define mixin.
10. Explain Python MRO.
11. What is C3 linearisation?
12. Explain the purpose of `super()` in Python.
13. What are traits in Rust?
14. Explain implicit interface implementation in Go.
15. Differentiate inheritance and composition.

## Part B — Programming Questions

1. Implement multiple inheritance in C++.
2. Resolve inherited method ambiguity.
3. Implement the diamond problem using virtual inheritance.
4. Create two Java interfaces and implement both.
5. Implement a Python mixin.
6. Display and explain a Python MRO.
7. Create a Go interface and a compatible implementation.
8. Implement two Rust traits for one struct.
9. Implement a TypeScript interface-based system.
10. Build a composition-based notification service.

## Part C — Engineering Questions

1. When is multiple inheritance appropriate?
2. Why do some languages avoid multiple class inheritance?
3. How do interfaces reduce implementation coupling?
4. When should a mixin be used?
5. How does Python resolve method conflicts?
6. Why is composition often more flexible?
7. How does interface segregation improve architecture?
8. What are the trade-offs between inheritance and delegation?

---

# 💼 27. Professional Assessment

| Assessment ID | Professional Skill |
|---|---|
| P01 | Requirement analysis |
| P02 | Capability identification |
| P03 | Contract design |
| P04 | Multiple inheritance analysis |
| P05 | Interface design |
| P06 | Reusable mixin development |
| P07 | Composition and delegation |
| P08 | Testing and debugging |
| P09 | GitHub collaboration |
| P10 | Architectural documentation |

### Suggested evaluation weights

| Component | Weight |
|---|---:|
| Multiple inheritance concepts | 10% |
| Interface and contract design | 15% |
| Mixins and traits | 15% |
| Multi-language implementation | 20% |
| Architecture and composition | 15% |
| Testing and quality | 10% |
| Documentation | 5% |
| Professional delivery | 10% |
| **Total** | **100%** |

---

# 📈 28. Mastery and Progress Tracker

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Multiple inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Ambiguity resolution | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Diamond problem | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Virtual inheritance | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Interface fundamentals | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Abstract classes vs interfaces | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Default interface methods | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Python mixins | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Python MRO | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Go interfaces | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Rust traits | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Composition and delegation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-language comparison | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional contract design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery levels

- **L0 — Not Started:** Concept not studied.
- **L1 — Concepts Understood:** Can explain the concept.
- **L2 — Implementation Completed:** Can implement a guided example.
- **L3 — Standard Problems Solved:** Can independently solve ordinary problems.
- **L4 — Unfamiliar Problems Solved:** Can select and justify appropriate mechanisms.
- **L5 — Advanced Mastery Demonstrated:** Can build, test, review and maintain reusable professional components.

---

# ✅ 29. Module Completion Criteria

Mark Module 20 as practically complete when you can:

- [ ] Explain multiple inheritance.
- [ ] Implement multiple inheritance in C++.
- [ ] Identify and resolve ambiguity.
- [ ] Explain the diamond problem.
- [ ] Implement virtual inheritance.
- [ ] Explain interfaces and behavioural contracts.
- [ ] Differentiate abstract classes and interfaces.
- [ ] Implement multiple Java interfaces.
- [ ] Understand default interface methods.
- [ ] Implement Python mixins.
- [ ] Explain Python MRO.
- [ ] Understand cooperative `super()` calls.
- [ ] Understand Go interfaces.
- [ ] Understand Rust traits.
- [ ] Understand Swift protocols.
- [ ] Compare interface mechanisms across languages.
- [ ] Explain composition and delegation.
- [ ] Design focused interfaces.
- [ ] Complete the Smart University Device Framework.
- [ ] Write automated tests.
- [ ] Document architecture decisions.
- [ ] Complete the internship-style assignment.

---

# 🔗 30. Knowledge Connections — What Comes Next?

Module 20 taught us how different classes can combine capabilities and satisfy contracts.

But we still need to understand the relationships between objects themselves.

For example:

- Does a university contain departments?
- Does a department contain teachers?
- Can a teacher exist independently of a department?
- Does a student belong to multiple courses?
- Does a course own its enrolment records?

These questions lead directly to Module 21.

| Module | Topic | Connection |
|---|---|---|
| 19 | Inheritance and Class Hierarchies | Type relationships |
| 20 | Multiple Inheritance, Interfaces and Mixins | Capabilities and contracts |
| 21 | Composition, Aggregation and Association | Object relationships |
| 22 | Compile-Time and Runtime Polymorphism | Polymorphic behaviour |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | Runtime method selection |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | Stable software contracts |

### Learning progression

```text
MODULE 19
Inheritance
    |
    ▼
MODULE 20
Multiple Inheritance
Interfaces
Mixins
    |
    ▼
MODULE 21
Composition
Aggregation
Association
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
Abstraction
Interface-Based Design
    |
    ▼
STAGE IV COMPLETION
```

---

# 🎓 31. Final Mental Model

Let's remember the entire module through one visual.

```text
           REUSABLE SOFTWARE CAPABILITIES
                         |
       +-----------------+-----------------+
       |                 |                 |
       ▼                 ▼                 ▼
MULTIPLE             INTERFACES          MIXINS
INHERITANCE          / CONTRACTS          / TRAITS
       |                 |                 |
       ▼                 ▼                 ▼
Combine base        Define expected     Reuse focused
classes             behaviour           behaviour
       |                 |                 |
       +-----------------+-----------------+
                         |
                         ▼
                COMPOSITION & DELEGATION
                         |
                         ▼
               FLEXIBLE SOFTWARE DESIGN
                         |
                         ▼
               PROFESSIONAL ENGINEERING
```

Remember these six principles:

1. **Multiple inheritance combines multiple base-class relationships.** 🧬
2. **Interfaces define behavioural contracts.** 📜
3. **Mixins provide reusable behaviour through language-specific mechanisms.** 🧩
4. **Traits and protocols offer alternative capability models.** 🌍
5. **Composition and delegation can avoid unnecessary inheritance coupling.** 🏗️
6. **The best architecture is the one that expresses the problem clearly and remains maintainable.** 💡

> **Professional engineering is not about using the maximum number of OOP features; it is about selecting the simplest mechanism that correctly models the required behaviour.** 🚀

---

# 📊 32. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Technical foundations | Documented |
| Multiple inheritance | Documented |
| Interfaces and contracts | Documented |
| Mixins and traits | Documented |
| Python MRO | Documented |
| Multi-language comparison | Documented |
| Visual explanations | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Assessment completion | Pending |
| Mastery evidence | Pending |

**Module 20 documentation: COMPLETE.** 📘

**Practical engineering mastery: PENDING.** 🛠️

**Next module: Module 21 — Composition, Aggregation and Association.** 🚀
