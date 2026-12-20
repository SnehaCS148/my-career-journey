# Module 39 — Structural Design Patterns 🧩

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VII:** Professional Design 🏛️  
> **Module:** 39 of 48 📚  
> **Technical Track:** Object composition, structural relationships, interfaces, delegation and system organisation. ⚙️  
> **Professional Track:** Integration, extensibility, maintainability, API design and architectural collaboration. 🤝  
> **Training Progression:** L2 → L3 🚀

---

# 0. Welcome to the Architecture LEGO Laboratory! 🧱

Imagine you are building a massive software application. 🖥️

It contains:

- Authentication.
- Database services.
- Payment systems.
- Notification systems.
- AI services.
- File storage.
- User interfaces.
- Reporting.
- Search engines.

Each component may work perfectly on its own.

But now comes the real challenge:

**How do you connect all these components into one working system?** 🤔

Consider three problems.

### Problem 1 — Incompatible interfaces 🔌

Your application expects:

```python
payment.pay(100)
```

But an external payment provider exposes:

```python
provider.make_payment(100)
```

Both systems perform payment operations, but their interfaces are different.

How do you connect them without rewriting the external provider?

### Problem 2 — Adding behaviour dynamically 🎁

You have a basic notification service.

Now you want to add:

- Logging.
- Encryption.
- Retry functionality.
- Performance monitoring.

Should you create a separate class for every possible combination?

Imagine:

```text
Notification
NotificationWithLogging
NotificationWithEncryption
NotificationWithLoggingAndEncryption
NotificationWithRetry
NotificationWithLoggingAndRetry
NotificationWithEncryptionAndRetry
...
```

Congratulations, you have invented a class explosion. 😂

### Problem 3 — Complicated subsystems 🏢

Your application needs:

- Database connections.
- Query execution.
- Transaction management.
- Caching.
- Connection pooling.

Should every client understand all these internal components?

Probably not.

You need a simpler interface.

These are structural design problems.

---

# 1. What Are Structural Design Patterns? 🧩

Structural design patterns are reusable approaches to organising classes and objects into larger structures.

They explain how components can be:

- Connected.
- Combined.
- Wrapped.
- Extended.
- Simplified.
- Shared.
- Accessed through controlled interfaces.

The central idea is:

**Structural patterns help organise objects and relationships so that larger software systems remain flexible and understandable.**

## 1.1 The three design pattern families

Before going further, remember the three major GoF pattern categories.

| Category | Main Concern | Analogy |
|---|---|---|
| Creational | How objects are created | Manufacturing products |
| Structural | How objects are organised | Assembling machines |
| Behavioural | How objects communicate and distribute responsibilities | Coordinating a team |

### Visual comparison

```text
              DESIGN PATTERNS
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
   CREATIONAL    STRUCTURAL    BEHAVIOURAL
       |             |             |
       v             v             v
   Create         Connect       Coordinate
   Objects        Objects       Behaviour
       |             |             |
       v             v             v
    Factory        Adapter       Observer
    Builder        Bridge        Strategy
    Prototype      Composite     Command
```

## 1.2 The seven classic GoF structural patterns

This module covers all seven classic structural design patterns.

| No. | Pattern | Main Purpose |
|---|---|---|
| 1 | Adapter | Connect incompatible interfaces |
| 2 | Bridge | Separate abstraction from implementation |
| 3 | Composite | Represent part-whole hierarchies |
| 4 | Decorator | Add behaviour dynamically through wrapping |
| 5 | Facade | Provide a simplified interface to a subsystem |
| 6 | Flyweight | Share intrinsic state to reduce memory usage |
| 7 | Proxy | Control access to another object |

### Our structural pattern map 🧠

```text
                 STRUCTURAL PATTERNS
                          |
        +-----------------+-----------------+
        |                 |                 |
        v                 v                 v

     CONNECT            EXTEND             ORGANISE
        |                 |                 |
        v                 v                 v
     ADAPTER           DECORATOR          COMPOSITE
     BRIDGE            PROXY              FACADE
                                          FLYWEIGHT
```

This is a conceptual grouping, not a strict formal classification.

---

# PART I — ADAPTER PATTERN

# 2. Adapter Pattern 🔌

## 2.1 Everyday analogy — Charging your phone

Imagine your phone uses a USB-C charging port.

But you have an old charger with a different connector.

The charger may provide electricity correctly, but its connector does not match your phone.

You need an adapter.

```text
OLD CHARGER
     |
     v
OLD CONNECTOR
     |
     v
+------------+
|  ADAPTER   |
+------------+
     |
     v
USB-C CONNECTOR
     |
     v
YOUR PHONE
```

The adapter does not need to redesign the charger or the phone.

It translates one interface into another.

That is exactly what the Adapter pattern does. 😎

## 2.2 Definition

The Adapter pattern converts the interface of an existing class into another interface expected by its client.

It allows incompatible interfaces to work together.

The important idea:

**The adapter translates between two interfaces without requiring the client or existing implementation to change.**

## 2.3 Why do incompatible interfaces exist?

Suppose your application expects this contract:

```python
class PaymentProcessor:

    def pay(self, amount):
        pass
```

But an external payment provider exposes:

```python
class ExternalPaymentGateway:

    def make_payment(self, amount):
        print("Processing payment:", amount)
```

The client expects `pay()`.

The external service provides `make_payment()`.

The functionality is similar, but the method names and interface do not match.

## 2.4 Adapter architecture

The Adapter pattern has four common participants.

| Participant | Responsibility |
|---|---|
| Target | Interface expected by the client |
| Client | Uses the Target interface |
| Adaptee | Existing implementation with an incompatible interface |
| Adapter | Converts Target operations into Adaptee operations |

### Visualisation

```text
                 CLIENT
                    |
                    v
              TARGET INTERFACE
                    |
                    v
                 ADAPTER
                    |
                    v
                 ADAPTEE
                    |
                    v
             EXISTING SYSTEM
```

## 2.5 Python implementation

First, define the expected interface.

```python
from abc import ABC, abstractmethod


class PaymentProcessor(ABC):

    @abstractmethod
    def pay(self, amount):
        pass
```

Now imagine an external payment provider.

```python
class ExternalPaymentGateway:

    def make_payment(self, amount):
        print(f"External payment processed: ₹{amount}")
```

Create an adapter.

```python
class PaymentAdapter(PaymentProcessor):

    def __init__(self, gateway):
        self.gateway = gateway

    def pay(self, amount):
        self.gateway.make_payment(amount)
```

Usage:

```python
gateway = ExternalPaymentGateway()

adapter = PaymentAdapter(gateway)

adapter.pay(500)
```

Output:

```text
External payment processed: ₹500
```

## 2.6 What happened internally? 🔍

```text
CLIENT
  |
  | pay(500)
  v
PAYMENT ADAPTER
  |
  | translates operation
  v
EXTERNAL GATEWAY
  |
  | make_payment(500)
  v
PAYMENT PROCESSED
```

The client does not need to know the external provider's method name.

The adapter handles the translation.

## 2.7 Object Adapter versus Class Adapter

There are two classical approaches.

### Object Adapter

Uses composition: the adapter contains or references an adaptee object.

```text
Adapter
   |
   +---- has-a ----> Adaptee
```

This is commonly used in modern application development.

### Class Adapter

Uses inheritance to adapt an existing class.

```text
Adapter
   |
   +---- inherits from ----> Adaptee
```

Class adapters depend on the inheritance facilities and constraints of the language.

Languages supporting multiple inheritance can implement certain class-adapter structures directly.

Object adapters are generally more flexible because they do not require inheriting from the adaptee.

## 2.8 Adapter in C++20/23

```cpp
#include <iostream>
#include <memory>

class PaymentProcessor {
public:
    virtual void pay(double amount) = 0;
    virtual ~PaymentProcessor() = default;
};

class ExternalGateway {
public:
    void makePayment(double amount) {
        std::cout << "Gateway payment: " << amount << '\n';
    }
};

class PaymentAdapter : public PaymentProcessor {
private:
    ExternalGateway& gateway;

public:
    explicit PaymentAdapter(ExternalGateway& g)
        : gateway(g) {}

    void pay(double amount) override {
        gateway.makePayment(amount);
    }
};

int main() {
    ExternalGateway gateway;

    PaymentAdapter adapter(gateway);

    PaymentProcessor& processor = adapter;

    processor.pay(500);
}
```

Notice that the adapter uses composition.

The existing gateway does not need to inherit from `PaymentProcessor`.

## 2.9 Adapter in Java

```java
interface PaymentProcessor {
    void pay(double amount);
}

class ExternalGateway {

    void makePayment(double amount) {
        System.out.println("Gateway payment: " + amount);
    }
}

class PaymentAdapter implements PaymentProcessor {

    private final ExternalGateway gateway;

    PaymentAdapter(ExternalGateway gateway) {
        this.gateway = gateway;
    }

    @Override
    public void pay(double amount) {
        gateway.makePayment(amount);
    }
}
```

## 2.10 Adapter in C#

```csharp
public interface IPaymentProcessor
{
    void Pay(decimal amount);
}

public class ExternalGateway
{
    public void MakePayment(decimal amount)
    {
        Console.WriteLine($"Gateway payment: {amount}");
    }
}

public class PaymentAdapter : IPaymentProcessor
{
    private readonly ExternalGateway gateway;

    public PaymentAdapter(ExternalGateway gateway)
    {
        this.gateway = gateway;
    }

    public void Pay(decimal amount)
    {
        gateway.MakePayment(amount);
    }
}
```

Using `decimal` is appropriate for many monetary calculations in C# because binary floating-point types cannot represent every decimal fraction exactly.

## 2.11 Adapter in TypeScript

```typescript
interface PaymentProcessor {
    pay(amount: number): void;
}

class ExternalGateway {

    makePayment(amount: number): void {
        console.log(`Gateway payment: ${amount}`);
    }
}

class PaymentAdapter implements PaymentProcessor {

    constructor(
        private gateway: ExternalGateway
    ) {}

    pay(amount: number): void {
        this.gateway.makePayment(amount);
    }
}
```

## 2.12 Adapter in Go

Go commonly implements adapters through composition and interface satisfaction.

```go
package main

import "fmt"

type PaymentProcessor interface {
    Pay(amount float64)
}

type ExternalGateway struct{}

func (ExternalGateway) MakePayment(amount float64) {
    fmt.Println("Gateway payment:", amount)
}

type PaymentAdapter struct {
    Gateway ExternalGateway
}

func (a PaymentAdapter) Pay(amount float64) {
    a.Gateway.MakePayment(amount)
}
```

## 2.13 Real-world applications

| Application | Adapter Use |
|---|---|
| Payment integration | Different provider APIs |
| Cloud platforms | Provider-specific SDKs |
| Logging | Different logging libraries |
| Database | Legacy database interfaces |
| APIs | Convert external data formats |
| Hardware | Connect incompatible device interfaces |
| Legacy software | Wrap old components with modern contracts |

## 2.14 Adapter versus Facade

These patterns are frequently confused.

| Adapter | Facade |
|---|---|
| Converts an interface | Simplifies a subsystem |
| Focuses on compatibility | Focuses on ease of use |
| Often wraps one adaptee | Often coordinates multiple components |
| Preserves functionality through translation | Offers a higher-level entry point |

**Memory trick:** Adapter = Make two incompatible interfaces understand each other. 🔌

---

# PART II — BRIDGE PATTERN

# 3. Bridge Pattern 🌉

## 3.1 Everyday analogy — Remote controls and televisions

Imagine you have:

- Samsung televisions.
- Sony televisions.
- Different remote controls.

A remote control should not need an entirely separate implementation for every television model.

Similarly, a television should not be permanently tied to one specific remote implementation.

We want two independently variable dimensions:

1. Remote control functionality.
2. Television implementation.

A Bridge separates these dimensions.

```text
REMOTE CONTROL SIDE          DEVICE SIDE

Basic Remote  ------------> Samsung TV

Advanced Remote -----------> Sony TV

Basic Remote  ------------> Sony TV

Advanced Remote -----------> Samsung TV
```

The relationship is flexible.

## 3.2 Definition

The Bridge pattern separates an abstraction from its implementation so that both can vary independently.

The key idea:

**Instead of creating a separate class for every combination, maintain two hierarchies connected through composition.**

## 3.3 The class explosion problem 😵

Suppose you have:

- 3 remote types.
- 4 device types.

Without a Bridge, you might create specialised combinations:

```text
BasicSamsungRemote
BasicSonyRemote
BasicLGRemote

AdvancedSamsungRemote
AdvancedSonyRemote
AdvancedLGRemote
```

The number of combinations grows.

In a general case:

```text
Number of combinations = A × B
```

Where:

- `A` = number of abstraction variations.
- `B` = number of implementation variations.

Bridge helps separate these dimensions.

It does not guarantee fewer classes in every system, but it avoids encoding every combination as a separate subclass.

## 3.4 Architecture

```text
              ABSTRACTION
                   |
                   v
             RemoteControl
                   |
          +--------+--------+
          |                 |
          v                 v
       Basic             Advanced
       Remote             Remote
          |                 |
          +--------+--------+
                   |
                   v
              DEVICE API
                   |
          +--------+--------+
          |                 |
          v                 v
       Samsung             Sony
          TV                TV
```

The abstraction holds a reference to the implementation interface.

## 3.5 Python implementation

First, create the implementation interface.

```python
from abc import ABC, abstractmethod


class Device(ABC):

    @abstractmethod
    def turn_on(self):
        pass

    @abstractmethod
    def turn_off(self):
        pass

    @abstractmethod
    def set_channel(self, channel):
        pass
```

Concrete implementations:

```python
class SamsungTV(Device):

    def turn_on(self):
        print("Samsung TV ON")

    def turn_off(self):
        print("Samsung TV OFF")

    def set_channel(self, channel):
        print("Samsung channel:", channel)


class SonyTV(Device):

    def turn_on(self):
        print("Sony TV ON")

    def turn_off(self):
        print("Sony TV OFF")

    def set_channel(self, channel):
        print("Sony channel:", channel)
```

Now create the abstraction.

```python
class RemoteControl:

    def __init__(self, device):
        self.device = device

    def power_on(self):
        self.device.turn_on()

    def power_off(self):
        self.device.turn_off()
```

Extended abstraction:

```python
class AdvancedRemote(RemoteControl):

    def change_channel(self, channel):
        self.device.set_channel(channel)
```

Usage:

```python
tv = SamsungTV()

remote = AdvancedRemote(tv)

remote.power_on()
remote.change_channel(5)
```

## 3.6 Dry run

```text
1. Create SamsungTV
          |
          v
2. Pass SamsungTV to AdvancedRemote
          |
          v
3. Remote stores Device reference
          |
          v
4. change_channel(5)
          |
          v
5. Device.set_channel(5)
          |
          v
6. SamsungTV changes channel
```

The remote does not need to know the internal implementation of SamsungTV.

## 3.7 Bridge in C++20/23

```cpp
#include <iostream>
#include <memory>

class Device {
public:
    virtual void powerOn() = 0;
    virtual void powerOff() = 0;
    virtual ~Device() = default;
};

class SamsungTV : public Device {
public:
    void powerOn() override {
        std::cout << "Samsung ON\n";
    }

    void powerOff() override {
        std::cout << "Samsung OFF\n";
    }
};

class SonyTV : public Device {
public:
    void powerOn() override {
        std::cout << "Sony ON\n";
    }

    void powerOff() override {
        std::cout << "Sony OFF\n";
    }
};

class RemoteControl {
protected:
    Device& device;

public:
    explicit RemoteControl(Device& d)
        : device(d) {}

    virtual void powerOn() {
        device.powerOn();
    }

    virtual ~RemoteControl() = default;
};

class AdvancedRemote : public RemoteControl {
public:
    using RemoteControl::RemoteControl;

    void mute() {
        std::cout << "Mute command\n";
    }
};
```

## 3.8 Bridge in Java

```java
interface Device {
    void powerOn();
    void powerOff();
}

class SamsungTV implements Device {

    public void powerOn() {
        System.out.println("Samsung ON");
    }

    public void powerOff() {
        System.out.println("Samsung OFF");
    }
}

class SonyTV implements Device {

    public void powerOn() {
        System.out.println("Sony ON");
    }

    public void powerOff() {
        System.out.println("Sony OFF");
    }
}

class RemoteControl {

    protected final Device device;

    RemoteControl(Device device) {
        this.device = device;
    }

    void powerOn() {
        device.powerOn();
    }

    void powerOff() {
        device.powerOff();
    }
}
```

## 3.9 Bridge versus Adapter ⚖️

| Adapter | Bridge |
|---|---|
| Usually used to make existing interfaces compatible | Designed to separate two dimensions of variation |
| Often introduced during integration | Often introduced during initial architecture design |
| Converts an interface | Maintains independent abstraction and implementation hierarchies |
| Solves interface mismatch | Solves structural coupling and combination growth |

## 3.10 Real-world applications

- Cross-platform UI frameworks.
- Graphics rendering backends.
- Database abstraction layers.
- Operating-system-specific implementations.
- Multiple payment processors.
- Different storage implementations.
- Cloud-provider abstractions.

**Memory trick:** Bridge = Two independent hierarchies connected through composition. 🌉

---

# PART III — COMPOSITE PATTERN

# 4. Composite Pattern 🌳

## 4.1 Everyday analogy — A university organisation

Imagine a university.

It contains:

- Departments.
- Faculty members.
- Students.
- Subdepartments.
- Administrative groups.

A department can contain other groups.

A group can contain individual people.

You want to interact with both individual objects and groups through a common interface.

That is the idea behind Composite.

## 4.2 Definition

The Composite pattern composes objects into tree structures to represent part-whole hierarchies.

It allows clients to treat individual objects and compositions of objects uniformly through a common abstraction.

## 4.3 Understand the tree structure

Consider a file system.

```text
ROOT
 |
 +---- Documents
 |        |
 |        +---- Resume.pdf
 |        +---- Notes.txt
 |
 +---- Projects
 |        |
 |        +---- SA Chat
 |        |       |
 |        |       +---- frontend
 |        |       +---- backend
 |        |
 |        +---- DHritii
 |
 +---- Photos
```

A folder contains:

- Files.
- Other folders.

Both are filesystem entries.

The client can interact with the root, folder or file through a common operation such as displaying its contents.

## 4.4 Composite architecture

The classic participants are:

| Participant | Responsibility |
|---|---|
| Component | Common abstraction |
| Leaf | Individual object with no children |
| Composite | Contains child components |
| Client | Uses components through the common abstraction |

### Visualisation

```text
                 COMPONENT
                     |
           +---------+---------+
           |                   |
           v                   v
          LEAF              COMPOSITE
        (File)                 |
                               |
                    +----------+----------+
                    |                     |
                    v                     v
                  LEAF                COMPOSITE
                (File)                    |
                                          v
                                         LEAF
```

## 4.5 Python implementation — File system

```python
from abc import ABC, abstractmethod


class FileSystemComponent(ABC):

    @abstractmethod
    def show(self, indent=0):
        pass
```

Leaf:

```python
class File(FileSystemComponent):

    def __init__(self, name):
        self.name = name

    def show(self, indent=0):
        print(" " * indent + self.name)
```

Composite:

```python
class Folder(FileSystemComponent):

    def __init__(self, name):
        self.name = name
        self.children = []

    def add(self, component):
        self.children.append(component)

    def remove(self, component):
        self.children.remove(component)

    def show(self, indent=0):

        print(" " * indent + self.name + "/")

        for child in self.children:
            child.show(indent + 2)
```

Usage:

```python
root = Folder("Root")

documents = Folder("Documents")

projects = Folder("Projects")

documents.add(File("Resume.pdf"))
documents.add(File("Notes.txt"))

projects.add(File("SA-Chat.zip"))

root.add(documents)
root.add(projects)

root.show()
```

Output:

```text
Root/
  Documents/
    Resume.pdf
    Notes.txt
  Projects/
    SA-Chat.zip
```

## 4.6 How does recursion help? 🧠

Notice:

```python
for child in self.children:
    child.show(indent + 2)
```

A child can be:

- A File.
- Another Folder.

If the child is a Folder, it can call `show()` on its own children.

This is recursion.

The structure naturally matches a recursive algorithm.

### Execution visualisation

```text
ROOT.show()
   |
   +---- DOCUMENTS.show()
   |          |
   |          +---- Resume.pdf.show()
   |          |
   |          +---- Notes.txt.show()
   |
   +---- PROJECTS.show()
              |
              +---- SA-Chat.zip.show()
```

## 4.7 Composite in C++20/23

```cpp
#include <iostream>
#include <memory>
#include <string>
#include <vector>

class Component {
public:
    virtual void show(int depth = 0) const = 0;
    virtual ~Component() = default;
};

class File : public Component {
private:
    std::string name;

public:
    explicit File(std::string n)
        : name(std::move(n)) {}

    void show(int depth = 0) const override {
        std::cout << std::string(depth, ' ')
                  << name << '\n';
    }
};

class Folder : public Component {
private:
    std::string name;

    std::vector<std::unique_ptr<Component>> children;

public:
    explicit Folder(std::string n)
        : name(std::move(n)) {}

    void add(std::unique_ptr<Component> component) {
        children.push_back(std::move(component));
    }

    void show(int depth = 0) const override {
        std::cout << std::string(depth, ' ')
                  << name << "/\n";

        for (const auto& child : children) {
            child->show(depth + 2);
        }
    }
};
```

The `unique_ptr` ownership expresses that a folder owns its child components.

## 4.8 Composite in Java

```java
import java.util.ArrayList;
import java.util.List;

interface Component {
    void show(int indent);
}

class File implements Component {

    private final String name;

    File(String name) {
        this.name = name;
    }

    public void show(int indent) {
        System.out.println(" ".repeat(indent) + name);
    }
}

class Folder implements Component {

    private final String name;
    private final List<Component> children = new ArrayList<>();

    Folder(String name) {
        this.name = name;
    }

    void add(Component component) {
        children.add(component);
    }

    public void show(int indent) {

        System.out.println(" ".repeat(indent) + name + "/");

        for (Component child : children) {
            child.show(indent + 2);
        }
    }
}
```

## 4.9 Composite in TypeScript

```typescript
interface FileSystemComponent {
    show(indent?: number): void;
}

class File implements FileSystemComponent {

    constructor(private name: string) {}

    show(indent = 0): void {
        console.log(" ".repeat(indent) + this.name);
    }
}

class Folder implements FileSystemComponent {

    private children: FileSystemComponent[] = [];

    constructor(private name: string) {}

    add(component: FileSystemComponent): void {
        this.children.push(component);
    }

    show(indent = 0): void {

        console.log(" ".repeat(indent) + this.name + "/");

        for (const child of this.children) {
            child.show(indent + 2);
        }
    }
}
```

## 4.10 Composite in Go

```go
package main

import (
    "fmt"
    "strings"
)

type Component interface {
    Show(indent int)
}

type File struct {
    Name string
}

func (f File) Show(indent int) {
    fmt.Println(strings.Repeat(" ", indent) + f.Name)
}

type Folder struct {
    Name     string
    Children []Component
}

func (f *Folder) Add(component Component) {
    f.Children = append(f.Children, component)
}

func (f Folder) Show(indent int) {

    fmt.Println(strings.Repeat(" ", indent) + f.Name + "/")

    for _, child := range f.Children {
        child.Show(indent + 2)
    }
}
```

## 4.11 Transparent versus Safe Composite

Two design approaches exist.

### Transparent Composite

The Component interface exposes child-management operations.

Even leaves may implement operations such as `add()` only to reject them or do nothing.

Advantages:

- Uniform interface.
- Simple client code.

Disadvantages:

- Some operations do not make sense for leaves.

### Safe Composite

Only Composite exposes child-management operations.

Advantages:

- More type-safe.
- Leaf objects do not expose meaningless operations.

Disadvantages:

- Client code may need to know whether a component is composite.

Choose based on the required API and safety constraints.

## 4.12 Important ownership distinction ⚠️

Composite describes a structural pattern.

It does not automatically define memory ownership or lifecycle.

For example:

- A C++ folder might own child objects through `unique_ptr`.
- A Java folder might reference child objects managed by the garbage collector.
- A database hierarchy might use foreign keys.
- A distributed file system might represent hierarchy through metadata.

The ownership policy must be designed separately.

## 4.13 Real-world applications

- File systems.
- Organisation charts.
- UI component trees.
- Menu structures.
- Scene graphs in games.
- Document structures.
- Expression trees.
- Nested configuration systems.

**Memory trick:** Composite = Treat one object and a group of objects uniformly. 🌳

---

# PART IV — DECORATOR PATTERN

# 5. Decorator Pattern 🎁

## 5.1 Everyday analogy — Customising a pizza 🍕

Imagine you order a basic pizza.

Then you add:

- Cheese.
- Mushrooms.
- Olives.
- Extra toppings.

Each addition extends the original pizza.

You do not need a completely different pizza class for every possible combination.

```text
BASIC PIZZA
     |
     v
+ CHEESE
     |
     v
+ MUSHROOMS
     |
     v
+ OLIVES
     |
     v
CUSTOM PIZZA
```

This is the core idea behind Decorator.

## 5.2 Definition

The Decorator pattern attaches additional responsibilities to an object dynamically.

It provides a flexible alternative to subclassing for extending functionality.

The important idea:

**Wrap an object with another object that implements the same interface and adds behaviour.**

## 5.3 The inheritance explosion problem 😵

Imagine a notification service.

You need:

- Basic notification.
- Notification with logging.
- Notification with encryption.
- Notification with retry.
- Notification with logging and encryption.
- Notification with logging and retry.
- Notification with encryption and retry.
- Notification with all three.

If you create a separate subclass for every combination, the number of classes grows rapidly.

For `n` independent optional features, there can be up to:

```text
2ⁿ combinations
```

For three features:

```text
2³ = 8 combinations
```

For ten features:

```text
2¹⁰ = 1024 combinations
```

Not every combination will necessarily need a class, but the problem illustrates why composition-based extension is useful.

## 5.4 Decorator architecture

```text
                COMPONENT
                    |
          +---------+---------+
          |                   |
          v                   v
      CONCRETE             DECORATOR
      COMPONENT                |
                               |
                         WRAPS COMPONENT
                               |
                    +----------+----------+
                    |          |          |
                    v          v          v
                 LOGGING   ENCRYPTION   RETRY
                 DECORATOR  DECORATOR  DECORATOR
```

Each decorator:

1. Implements the same component contract.
2. Holds a reference to another component.
3. Adds behaviour before or after delegating.

## 5.5 Python implementation — Notifications

```python
from abc import ABC, abstractmethod


class Notification(ABC):

    @abstractmethod
    def send(self, message):
        pass
```

Concrete component:

```python
class BasicNotification(Notification):

    def send(self, message):
        print("Sending notification:", message)
```

Base decorator:

```python
class NotificationDecorator(Notification):

    def __init__(self, notification):
        self.notification = notification

    def send(self, message):
        self.notification.send(message)
```

Logging decorator:

```python
class LoggingDecorator(NotificationDecorator):

    def send(self, message):

        print("LOG: Notification requested")

        self.notification.send(message)

        print("LOG: Notification completed")
```

Encryption decorator:

```python
class EncryptionDecorator(NotificationDecorator):

    def send(self, message):

        encrypted = "ENCRYPTED(" + message + ")"

        self.notification.send(encrypted)
```

Usage:

```python
notification = BasicNotification()

notification = EncryptionDecorator(notification)

notification = LoggingDecorator(notification)

notification.send("Hello University")
```

## 5.6 Execution flow 🔍

```text
CLIENT
  |
  v
LOGGING DECORATOR
  |
  v
ENCRYPTION DECORATOR
  |
  v
BASIC NOTIFICATION
  |
  v
SEND MESSAGE
```

The calls travel inward through the wrappers.

The result is returned or propagated outward.

## 5.7 Decorator order matters ⚠️

Consider:

```python
LoggingDecorator(
    EncryptionDecorator(
        BasicNotification()
    )
)
```

The logging wrapper sees the original message before delegation.

The encryption wrapper transforms the message before it reaches the basic notification.

Changing the order may change the observable behaviour.

```text
LOGGING → ENCRYPTION → SEND
```

is not always equivalent to:

```text
ENCRYPTION → LOGGING → SEND
```

Decorator composition is order-sensitive when operations are not commutative.

## 5.8 Decorator in C++20/23

```cpp
#include <iostream>
#include <memory>
#include <string>

class Notification {
public:
    virtual void send(const std::string& message) = 0;
    virtual ~Notification() = default;
};

class BasicNotification : public Notification {
public:
    void send(const std::string& message) override {
        std::cout << "Sending: " << message << '\n';
    }
};

class LoggingDecorator : public Notification {
private:
    std::unique_ptr<Notification> wrapped;

public:
    explicit LoggingDecorator(
        std::unique_ptr<Notification> notification
    ) : wrapped(std::move(notification)) {}

    void send(const std::string& message) override {

        std::cout << "LOG: Before sending\n";

        wrapped->send(message);

        std::cout << "LOG: After sending\n";
    }
};
```

This example uses exclusive ownership of the wrapped component.

## 5.9 Decorator in Java

```java
interface Notification {
    void send(String message);
}

class BasicNotification implements Notification {

    public void send(String message) {
        System.out.println("Sending: " + message);
    }
}

abstract class NotificationDecorator implements Notification {

    protected final Notification wrapped;

    NotificationDecorator(Notification wrapped) {
        this.wrapped = wrapped;
    }
}

class LoggingDecorator extends NotificationDecorator {

    LoggingDecorator(Notification wrapped) {
        super(wrapped);
    }

    public void send(String message) {

        System.out.println("LOG: Before sending");

        wrapped.send(message);

        System.out.println("LOG: After sending");
    }
}
```

## 5.10 Decorator in TypeScript

```typescript
interface Notification {
    send(message: string): void;
}

class BasicNotification implements Notification {

    send(message: string): void {
        console.log("Sending:", message);
    }
}

class LoggingDecorator implements Notification {

    constructor(
        private wrapped: Notification
    ) {}

    send(message: string): void {

        console.log("LOG: Before");

        this.wrapped.send(message);

        console.log("LOG: After");
    }
}
```

## 5.11 Decorator versus inheritance

| Inheritance | Decorator |
|---|---|
| Extends behaviour through subclassing | Wraps an existing object |
| Behaviour is defined in class hierarchy | Behaviour can be assembled dynamically |
| Can cause subclass explosion | Supports flexible combinations |
| Usually fixed by object type | Can be composed at runtime |
| Inheritance relationship | Composition relationship |

## 5.12 Important distinction — Decorator pattern versus language decorators

Python supports syntax such as:

```python
@staticmethod
def example():
    pass
```

TypeScript and JavaScript also support decorator syntax in supported language versions and configurations.

But the GoF Decorator pattern is a broader object-structuring design.

The two concepts are not identical.

## 5.13 Real-world applications

- Logging wrappers.
- Compression.
- Encryption.
- Retry policies.
- Metrics collection.
- Stream processing.
- UI component enhancement.
- HTTP middleware.
- Caching layers.

**Memory trick:** Decorator = Wrap an object to add behaviour without changing its original class. 🎁

---

# PART V — FACADE PATTERN

# 6. Facade Pattern 🏢

## 6.1 Everyday analogy — Hotel reception

Imagine entering a large hotel.

You need:

- A room.
- Food.
- Laundry.
- Transport.
- Internet access.

Would you walk around the hotel searching for five different departments every time?

No.

You approach the reception desk.

The receptionist coordinates the required departments.

```text
                 CUSTOMER
                     |
                     v
              HOTEL RECEPTION
                     |
          +----------+----------+
          |          |          |
          v          v          v
       ROOMS       FOOD       LAUNDRY
          |          |          |
          +----------+----------+
                     |
                     v
                HOTEL SERVICES
```

The reception desk provides a simpler entry point to a complicated subsystem.

That is the Facade pattern.

## 6.2 Definition

The Facade pattern provides a unified, simplified interface to a set of interfaces in a subsystem.

It reduces the complexity that clients need to understand.

**Facade hides subsystem coordination behind a convenient interface.**

## 6.3 The complexity problem

Imagine starting a video-rendering operation.

The subsystem requires:

1. Loading the video.
2. Reading metadata.
3. Decoding frames.
4. Applying filters.
5. Encoding output.
6. Saving the final file.

Without a Facade, every client must coordinate these steps.

That duplicates workflow logic.

## 6.4 Architecture

```text
                    CLIENT
                       |
                       v
                    FACADE
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
    LOADER           DECODER         FILTER
       |               |               |
       +---------------+---------------+
                       |
                       v
                    ENCODER
                       |
                       v
                    STORAGE
```

The client calls one high-level operation.

The Facade coordinates the subsystem.

## 6.5 Python implementation — University examination system

Subsystem components:

```python
class StudentService:

    def load_student(self, student_id):
        print("Loading student:", student_id)


class MarksService:

    def calculate_total(self):
        print("Calculating total marks")


class GradeService:

    def calculate_grade(self):
        print("Calculating grade")


class ReportService:

    def generate_report(self):
        print("Generating examination report")
```

Facade:

```python
class ExaminationFacade:

    def __init__(self):
        self.students = StudentService()
        self.marks = MarksService()
        self.grades = GradeService()
        self.reports = ReportService()

    def generate_student_result(self, student_id):

        self.students.load_student(student_id)

        self.marks.calculate_total()

        self.grades.calculate_grade()

        self.reports.generate_report()
```

Client:

```python
examination = ExaminationFacade()

examination.generate_student_result(101)
```

The client does not need to coordinate four subsystem classes.

## 6.6 What happens internally?

```text
CLIENT
  |
  v
generate_student_result(101)
  |
  +----> StudentService.load_student()
  |
  +----> MarksService.calculate_total()
  |
  +----> GradeService.calculate_grade()
  |
  +----> ReportService.generate_report()
  |
  v
RESULT GENERATION COMPLETE
```

## 6.7 Facade in C++20/23

```cpp
#include <iostream>

class StudentService {
public:
    void loadStudent(int id) {
        std::cout << "Loading student " << id << '\n';
    }
};

class MarksService {
public:
    void calculateTotal() {
        std::cout << "Calculating marks\n";
    }
};

class GradeService {
public:
    void calculateGrade() {
        std::cout << "Calculating grade\n";
    }
};

class ReportService {
public:
    void generateReport() {
        std::cout << "Generating report\n";
    }
};

class ExaminationFacade {
private:
    StudentService students;
    MarksService marks;
    GradeService grades;
    ReportService reports;

public:
    void generateResult(int studentId) {
        students.loadStudent(studentId);
        marks.calculateTotal();
        grades.calculateGrade();
        reports.generateReport();
    }
};
```

## 6.8 Facade in Java

```java
class StudentService {
    void loadStudent(int id) {
        System.out.println("Loading student " + id);
    }
}

class MarksService {
    void calculateTotal() {
        System.out.println("Calculating marks");
    }
}

class GradeService {
    void calculateGrade() {
        System.out.println("Calculating grade");
    }
}

class ReportService {
    void generateReport() {
        System.out.println("Generating report");
    }
}

class ExaminationFacade {

    private final StudentService students = new StudentService();
    private final MarksService marks = new MarksService();
    private final GradeService grades = new GradeService();
    private final ReportService reports = new ReportService();

    void generateResult(int id) {

        students.loadStudent(id);

        marks.calculateTotal();

        grades.calculateGrade();

        reports.generateReport();
    }
}
```

## 6.9 Facade versus Adapter versus Decorator

| Pattern | What It Does |
|---|---|
| Adapter | Converts an incompatible interface |
| Decorator | Adds behaviour around an object |
| Facade | Simplifies access to a subsystem |

A useful memory trick:

- Adapter changes the connector. 🔌
- Decorator adds another layer. 🎁
- Facade gives you one easy control panel. 🎛️

## 6.10 Does Facade eliminate subsystem access?

No.

Clients may still use subsystem components directly when necessary.

Facade provides a convenient higher-level interface.

It does not necessarily prevent direct access.

## 6.11 Real-world applications

- Payment checkout workflows.
- Database access APIs.
- Media processing.
- Authentication workflows.
- Cloud SDK wrappers.
- Application startup.
- Complex library integration.

**Memory trick:** Facade = One simple door to a complicated building. 🏢

---

# PART VI — FLYWEIGHT PATTERN

# 7. Flyweight Pattern 🪶

## 7.1 Everyday analogy — Thousands of trees in a game 🌳

Imagine a game containing 100,000 trees.

Each tree has:

- Tree type.
- Texture.
- Colour.
- Model.
- Position.
- Rotation.
- Health.

Suppose every tree independently stores its texture and model.

That wastes memory because thousands of trees may share the same visual information.

Instead, store shared data once.

Each tree stores only its unique information.

```text
             SHARED TREE DATA
             /      |       \
            /       |        \
           v        v         v
        TREE 1    TREE 2    TREE 3
        Position  Position  Position
        Rotation  Rotation  Rotation
```

The shared data is reused.

This is the Flyweight pattern.

## 7.2 Definition

The Flyweight pattern uses sharing to support large numbers of fine-grained objects efficiently.

It separates shared intrinsic state from variable extrinsic state.

The key idea:

**Store common data once and pass unique data separately.**

## 7.3 Intrinsic versus extrinsic state

These two terms are essential.

### Intrinsic state

Data that can be shared among many objects.

Examples:

- Tree texture.
- Font glyph shape.
- Character model.
- Common immutable configuration.
- Shared graphical resources.

### Extrinsic state

Data specific to an individual use or object.

Examples:

- Tree position.
- Rotation.
- Character location.
- Current animation frame.
- User-specific selection.

### Visualisation

```text
              TREE FLYWEIGHT
                    |
         +----------+----------+
         |                     |
         v                     v
    INTRINSIC STATE       EXTRINSIC STATE
         |                     |
         v                     v
    Shared texture         Tree position
    Shared model           Tree rotation
    Shared colour          Tree scale
```

## 7.4 Architecture

```text
                 CLIENT
                    |
                    v
              FLYWEIGHT FACTORY
                    |
                    v
              SHARED OBJECT
                    |
          +---------+---------+
          |         |         |
          v         v         v
       OBJECT 1  OBJECT 2  OBJECT 3
          |         |         |
          +---------+---------+
                    |
                    v
              UNIQUE STATE
```

A Flyweight Factory commonly maintains a pool or cache of reusable flyweights.

## 7.5 Python implementation — Game trees

```python
class TreeType:

    def __init__(self, name, colour, texture):
        self.name = name
        self.colour = colour
        self.texture = texture

    def render(self, x, y):
        print(
            self.name,
            self.colour,
            self.texture,
            "at",
            x,
            y
        )
```

Factory:

```python
class TreeFactory:

    _tree_types = {}

    @classmethod
    def get_tree_type(cls, name, colour, texture):

        key = (name, colour, texture)

        if key not in cls._tree_types:

            cls._tree_types[key] = TreeType(
                name,
                colour,
                texture
            )

        return cls._tree_types[key]
```

Context:

```python
class Tree:

    def __init__(self, x, y, tree_type):
        self.x = x
        self.y = y
        self.tree_type = tree_type

    def render(self):
        self.tree_type.render(self.x, self.y)
```

Usage:

```python
oak_type = TreeFactory.get_tree_type(
    "Oak",
    "Green",
    "OakTexture"
)

tree1 = Tree(10, 20, oak_type)

tree2 = Tree(30, 40, oak_type)

tree1.render()
tree2.render()

print(tree1.tree_type is tree2.tree_type)
```

Output:

```text
Oak Green OakTexture at 10 20
Oak Green OakTexture at 30 40
True
```

The two tree instances share one TreeType object.

## 7.6 Memory comparison 🧠

Assume:

- 10,000 trees.
- Each unique tree state requires 24 bytes.
- Shared tree-type state requires 200 bytes per type.
- There are only 5 types.

Without sharing:

```text
10,000 × 224 bytes = 2,240,000 bytes
```

With sharing:

```text
10,000 × 24 + 5 × 200

= 240,000 + 1,000

= 241,000 bytes
```

The illustrative saving is:

```text
2,240,000 - 241,000

= 1,999,000 bytes
```

These numbers are simplified assumptions.

Real memory usage depends on object headers, alignment, references, allocator overhead, container structures and runtime implementation.

The principle remains: sharing substantial immutable data can reduce memory consumption.

## 7.7 Flyweight in C++20/23

```cpp
#include <iostream>
#include <map>
#include <memory>
#include <string>
#include <tuple>

class TreeType {
public:
    std::string name;
    std::string texture;
    std::string colour;

    TreeType(
        std::string n,
        std::string t,
        std::string c
    )
        : name(std::move(n)),
          texture(std::move(t)),
          colour(std::move(c)) {}
};

class TreeFactory {

private:
    using Key = std::tuple<
        std::string,
        std::string,
        std::string
    >;

    std::map<Key, std::shared_ptr<const TreeType>> pool;

public:
    std::shared_ptr<const TreeType> get(
        const std::string& name,
        const std::string& texture,
        const std::string& colour
    ) {

        Key key{name, texture, colour};

        auto it = pool.find(key);

        if (it != pool.end()) {
            return it->second;
        }

        auto type = std::make_shared<const TreeType>(
            name,
            texture,
            colour
        );

        pool.emplace(key, type);

        return type;
    }
};
```

The shared flyweight is exposed as const to prevent accidental mutation of shared state through this interface.

## 7.8 Flyweight in Java

```java
import java.util.HashMap;
import java.util.Map;

record TreeType(String name, String texture, String colour) {}

class TreeFactory {

    private static final Map<String, TreeType> pool =
        new HashMap<>();

    static TreeType get(String name, String texture, String colour) {

        String key = name + "|" + texture + "|" + colour;

        return pool.computeIfAbsent(
            key,
            k -> new TreeType(name, texture, colour)
        );
    }
}
```

For concurrent access, use an appropriate concurrent design or synchronisation strategy.

## 7.9 Flyweight versus Singleton

| Flyweight | Singleton |
|---|---|
| Shares many reusable objects or state | Controls one instance |
| Reduces duplication | Restricts instance count |
| Usually uses a pool or cache | Uses controlled instance access |
| May support many different flyweights | Usually represents one logical instance within a scope |
| Focuses on memory efficiency | Focuses on instance uniqueness |

A Flyweight Factory may itself be a Singleton, but this is not required.

## 7.10 Important limitations ⚠️

Flyweight introduces:

- Shared-state management.
- Cache lifecycle concerns.
- Synchronisation requirements.
- Key design complexity.
- Potential memory retention.

Shared intrinsic state should generally be immutable or carefully controlled.

Do not use Flyweight just because many objects exist.

First measure memory usage and determine whether sharing is beneficial.

## 7.11 Real-world applications

- Game engines.
- Font rendering.
- Text editors.
- Large document systems.
- Map rendering.
- Repeated UI resources.
- Network protocol metadata.
- Reusable immutable configuration.

**Memory trick:** Flyweight = Share the heavy common data; keep unique data separate. 🪶

---

# PART VII — PROXY PATTERN

# 8. Proxy Pattern 🛡️

## 8.1 Everyday analogy — Security guard

Imagine entering a restricted office.

You want to access an important room.

But you cannot walk directly into it.

A security guard checks:

- Your identity.
- Your permissions.
- Whether the room is available.
- Whether access should be recorded.

The guard acts as an intermediary.

```text
              CLIENT
                 |
                 v
            SECURITY GUARD
                 |
        +--------+--------+
        |        |        |
        v        v        v
     CHECK    AUTHORISE  LOG
                 |
                 v
           REAL OBJECT
```

The guard does not replace the actual room.

It controls access to it.

This is the Proxy pattern.

## 8.2 Definition

The Proxy pattern provides a surrogate or placeholder for another object to control access to it.

The proxy and real subject generally expose the same interface.

The key idea:

**Place an intermediary object between the client and the real object to control how access occurs.**

## 8.3 Proxy participants

| Participant | Responsibility |
|---|---|
| Subject | Common interface |
| Real Subject | Actual implementation |
| Proxy | Controls access and delegates to the real subject |
| Client | Uses the Subject interface |

## 8.4 Types of proxies

Different proxies serve different purposes.

| Proxy Type | Purpose |
|---|---|
| Virtual Proxy | Delays expensive object creation |
| Protection Proxy | Controls access through permissions |
| Remote Proxy | Represents an object located remotely |
| Caching Proxy | Reuses previously obtained results |
| Logging Proxy | Records operations |
| Smart Reference Proxy | Adds reference-related management or validation |

These are commonly used proxy roles; implementations may combine multiple roles.

## 8.5 Python implementation — Protection Proxy

Subject:

```python
from abc import ABC, abstractmethod


class StudentRecords(ABC):

    @abstractmethod
    def view_records(self):
        pass
```

Real subject:

```python
class RealStudentRecords(StudentRecords):

    def view_records(self):
        print("Displaying confidential student records")
```

Proxy:

```python
class StudentRecordsProxy(StudentRecords):

    def __init__(self, user_role):
        self.user_role = user_role
        self.real_records = RealStudentRecords()

    def view_records(self):

        if self.user_role != "ADMIN":
            print("Access denied")
            return

        print("Access granted")

        self.real_records.view_records()
```

Usage:

```python
student = StudentRecordsProxy("STUDENT")

student.view_records()

admin = StudentRecordsProxy("ADMIN")

admin.view_records()
```

Output:

```text
Access denied
Access granted
Displaying confidential student records
```

## 8.6 Important security warning ⚠️

This is only a conceptual demonstration.

Real authorisation must not trust a role string supplied directly by an untrusted client.

A production system must derive identity and permissions from a trusted authentication and authorisation mechanism.

A proxy is not automatically a complete security boundary.

The actual underlying resource should also enforce appropriate security rules.

## 8.7 Virtual Proxy — Lazy loading

Imagine an application displays 500 high-resolution images.

Loading every image immediately may consume substantial memory and startup time.

A Virtual Proxy can delay loading until the image is actually needed.

```python
class RealImage:

    def __init__(self, filename):
        self.filename = filename
        self.load()

    def load(self):
        print("Loading image:", self.filename)

    def display(self):
        print("Displaying image:", self.filename)


class ImageProxy:

    def __init__(self, filename):
        self.filename = filename
        self.real_image = None

    def display(self):

        if self.real_image is None:
            self.real_image = RealImage(self.filename)

        self.real_image.display()
```

Usage:

```python
image = ImageProxy("large_photo.png")

print("Image proxy created")

image.display()

image.display()
```

The real image is loaded only when required.

The proxy then reuses it.

## 8.8 Proxy in C++20/23

```cpp
#include <iostream>
#include <memory>
#include <string>

class Image {
public:
    virtual void display() = 0;
    virtual ~Image() = default;
};

class RealImage : public Image {
private:
    std::string filename;

public:
    explicit RealImage(std::string name)
        : filename(std::move(name)) {
        std::cout << "Loading " << filename << '\n';
    }

    void display() override {
        std::cout << "Displaying " << filename << '\n';
    }
};

class ImageProxy : public Image {
private:
    std::string filename;
    std::unique_ptr<RealImage> image;

public:
    explicit ImageProxy(std::string name)
        : filename(std::move(name)) {}

    void display() override {

        if (!image) {
            image = std::make_unique<RealImage>(filename);
        }

        image->display();
    }
};
```

## 8.9 Proxy in Java

```java
interface Image {
    void display();
}

class RealImage implements Image {

    private final String filename;

    RealImage(String filename) {
        this.filename = filename;
        System.out.println("Loading " + filename);
    }

    public void display() {
        System.out.println("Displaying " + filename);
    }
}

class ImageProxy implements Image {

    private final String filename;
    private RealImage image;

    ImageProxy(String filename) {
        this.filename = filename;
    }

    public void display() {

        if (image == null) {
            image = new RealImage(filename);
        }

        image.display();
    }
}
```

## 8.10 Proxy versus Decorator ⚖️

This is one of the most important comparisons in this module.

Both patterns wrap an object and commonly implement the same interface.

But their primary intentions differ.

| Decorator | Proxy |
|---|---|
| Adds responsibilities or behaviour | Controls access to the real object |
| Focuses on extending functionality | Focuses on mediation |
| Often combines multiple wrappers | Often represents or protects a particular subject |
| Examples: logging, compression, encryption | Examples: lazy loading, remote access, authorisation |

The distinction is based on intent, not merely the presence of a wrapper.

A logging proxy and logging decorator can look structurally similar.

## 8.11 Proxy versus Adapter

| Adapter | Proxy |
|---|---|
| Converts an interface | Usually preserves the Subject interface |
| Makes incompatible components compatible | Controls access to a compatible real object |
| Changes how operations are presented | Mediates when or whether operations are performed |

## 8.12 Real-world applications

- ORM lazy loading.
- API gateways.
- Remote service clients.
- Access control.
- Caching.
- Image loading.
- Network proxies.
- Logging and auditing.
- Virtualised resources.

**Memory trick:** Proxy = A controlled representative that stands between you and the real object. 🛡️

---

# PART VIII — ALL SEVEN PATTERNS COMPARED

# 9. The Structural Pattern Control Room 🎛️

Let's place all seven patterns side by side.

| Pattern | Main Problem | Main Solution |
|---|---|---|
| Adapter | Incompatible interfaces | Interface conversion |
| Bridge | Tightly coupled abstraction and implementation | Independent hierarchies |
| Composite | Individual and grouped objects need uniform treatment | Tree composition |
| Decorator | Need optional additional behaviour | Dynamic wrapping |
| Facade | Subsystem is difficult to use | Simplified entry point |
| Flyweight | Too much duplicated shared state | Shared intrinsic data |
| Proxy | Direct access needs control | Intermediary object |

## 9.1 One-sentence memory map

```text
ADAPTER
"Make these two interfaces compatible."

BRIDGE
"Let these two dimensions change independently."

COMPOSITE
"Treat one object and a group uniformly."

DECORATOR
"Wrap this object to add behaviour."

FACADE
"Give me one simple interface to this subsystem."

FLYWEIGHT
"Share common data instead of duplicating it."

PROXY
"Control access to the real object."
```

## 9.2 Structural pattern decision tree 🌳

```text
                 STRUCTURAL DESIGN PROBLEM
                            |
          +-----------------+-----------------+
          |                 |                 |
          v                 v                 v

     INTERFACE           BEHAVIOUR          STRUCTURE
     PROBLEM             OR ACCESS           PROBLEM
          |                 |                 |
          v                 v                 v
       ADAPTER           DECORATOR          COMPOSITE
       BRIDGE            PROXY              FACADE
                          |                 FLYWEIGHT
                          |
                          v
                     CONTROL ACCESS
```

More specifically:

- Interface mismatch? → Adapter.
- Two independent dimensions of variation? → Bridge.
- Tree-like part-whole structure? → Composite.
- Add responsibilities dynamically? → Decorator.
- Simplify a complicated subsystem? → Facade.
- Repeated shared state is expensive? → Flyweight.
- Control access to an object? → Proxy.

---

# PART IX — STRUCTURAL PATTERNS IN PROFESSIONAL ARCHITECTURE

# 10. Structural Patterns and SOLID Principles 🧱

Structural patterns often support SOLID principles.

| Pattern | Related Principles | Why |
|---|---|---|
| Adapter | DIP, OCP | Allows external implementations to satisfy expected abstractions |
| Bridge | OCP, DIP | Separates independent dimensions of variation |
| Composite | OCP, LSP | Allows clients to work with individual and composite components through one contract |
| Decorator | OCP, SRP | Extends behaviour without modifying the wrapped implementation |
| Facade | SRP, DIP | Separates subsystem coordination from client code |
| Flyweight | SRP | Separates shared state from per-instance state |
| Proxy | OCP, DIP | Provides an interchangeable intermediary for controlled access |

These relationships are design opportunities, not automatic guarantees.

A poorly designed Adapter can still create tight coupling.

A Facade can become a giant class with too many responsibilities.

A Composite can expose unsafe operations.

A Proxy can become a hidden performance bottleneck.

Good engineering still requires careful design.

---

# 11. Structural Patterns and Object Relationships 🔗

These patterns connect directly to the relationships studied in earlier modules.

| Pattern | Common Structural Relationship |
|---|---|
| Adapter | Composition or inheritance |
| Bridge | Composition |
| Composite | Recursive composition |
| Decorator | Recursive wrapping through composition |
| Facade | Composition and delegation |
| Flyweight | Shared references |
| Proxy | Composition or reference delegation |

### A visual summary

```text
                    OBJECT RELATIONSHIPS
                            |
             +--------------+--------------+
             |              |              |
             v              v              v
         INHERITANCE     COMPOSITION     SHARING
             |              |              |
             v              v              v
          ADAPTER         BRIDGE        FLYWEIGHT
                           COMPOSITE
                           DECORATOR
                           FACADE
                           PROXY
```

This is simplified: Adapter may use composition or inheritance, and other patterns may involve additional relationships.

---

# PART X — CROSS-LANGUAGE ENGINEERING

# 12. How Different Languages Implement Structural Patterns 🌍

The patterns describe design intent.

They are not tied to one programming language.

However, each language offers different mechanisms.

| Language | Common Structural Mechanisms |
|---|---|
| C++ | Interfaces through abstract classes, templates, composition, smart pointers |
| Java | Interfaces, abstract classes, composition, generics |
| Python | Duck typing, ABC, protocols, delegation |
| C# | Interfaces, abstract classes, generics, delegates |
| JavaScript | Objects, prototypes, closures, composition |
| TypeScript | Structural typing, interfaces, generics |
| Kotlin | Interfaces, delegation, composition |
| Swift | Protocols, extensions, composition |
| Go | Interfaces, embedding, composition |
| Rust | Traits, generics, enums, ownership and borrowing |

## 12.1 Important language-specific differences

### C++

- Virtual functions can support runtime polymorphism.
- Templates can provide compile-time abstraction.
- Smart pointers help express ownership.
- RAII manages resource lifetimes.

### Java

- Interfaces and classes support object composition.
- Garbage collection manages ordinary object memory.
- Explicit resource management still matters through `AutoCloseable`.

### Python

- Duck typing allows structural compatibility at runtime.
- ABC and Protocol can express contracts.
- Wrappers can be implemented through delegation.

### TypeScript

- Structural typing allows compatible object shapes.
- Interfaces and types are primarily compile-time constructs.
- Runtime validation must be implemented separately.

### Go

- Interfaces are satisfied implicitly.
- Embedding promotes fields and methods but does not create conventional class inheritance.
- Composition and delegation are common.

### Rust

- Traits define behaviour contracts.
- Ownership and borrowing control references.
- `Box`, `Rc` and `Arc` express different ownership models.
- Trait objects support runtime polymorphism.

---

# PART XI — ADVANCED DESIGN CONSIDERATIONS

# 13. Performance, Memory and Concurrency ⚙️

Structural patterns can affect performance.

They should be evaluated based on real workload characteristics.

## 13.1 Indirection cost

Patterns such as Adapter, Decorator and Proxy introduce additional method calls or object references.

Potential effects:

- Additional dispatch.
- More allocations.
- Increased call depth.
- More complex debugging.

In many systems these costs are small.

Measure before optimising.

## 13.2 Memory considerations

| Pattern | Potential Memory Concern |
|---|---|
| Adapter | Additional wrapper objects |
| Bridge | Additional implementation references |
| Composite | Large object trees |
| Decorator | Multiple nested wrappers |
| Facade | Additional coordination objects |
| Flyweight | Cache and pool memory |
| Proxy | Wrapper and lazy-resource retention |

## 13.3 Concurrency considerations

Consider:

- Is a shared Flyweight immutable?
- Can two threads use a Proxy simultaneously?
- Is a Composite modified while being traversed?
- Can Decorator state be shared safely?
- Does a Facade coordinate thread-safe subsystem operations?
- Can an Adapter safely call a non-thread-safe external SDK?

Patterns do not automatically provide thread safety.

Concurrency must be designed explicitly.

## 13.4 Security considerations

Security can be integrated into structural design.

Examples:

- Protection Proxy for access checks.
- Adapter for validated external API input.
- Facade for controlled subsystem operations.
- Decorator for auditing and monitoring.

However, a wrapper should not be the only security control when the underlying resource can be accessed through other paths.

---

# PART XII — PRACTICAL CODING LABORATORY

# 14. Laboratory Exercises 🧪

Complete these exercises progressively.

## Lab 01 — Payment Adapter

**Objective:** Integrate an external payment API.

Requirements:

- Define an internal payment interface.
- Create two external providers with different method names.
- Build adapters.
- Test both implementations.

Deliverable:

`LAB-39-01-PAYMENT-ADAPTER/`

## Lab 02 — Cloud Storage Bridge

**Objective:** Separate storage abstraction from provider implementation.

Requirements:

- Abstract storage operations.
- Implement local storage.
- Implement a simulated cloud storage provider.
- Create basic and advanced storage abstractions.
- Demonstrate independent extension.

Deliverable:

`LAB-39-02-STORAGE-BRIDGE/`

## Lab 03 — File System Composite

**Objective:** Create a hierarchical file system.

Requirements:

- File component.
- Folder component.
- Recursive display.
- Add/remove operations.
- Nested directories.
- Tests for hierarchy behaviour.

Deliverable:

`LAB-39-03-FILE-COMPOSITE/`

## Lab 04 — Notification Decorator

**Objective:** Extend notification behaviour.

Implement:

- Basic notification.
- Logging decorator.
- Encryption decorator.
- Retry decorator.

Test different combinations and their ordering.

Deliverable:

`LAB-39-04-NOTIFICATION-DECORATOR/`

## Lab 05 — Examination Facade

**Objective:** Simplify a complex subsystem.

Create:

- Student service.
- Marks service.
- Grade service.
- Report service.
- Examination Facade.

The client should generate a result using one high-level operation.

Deliverable:

`LAB-39-05-EXAMINATION-FACADE/`

## Lab 06 — Game Tree Flyweight

**Objective:** Reduce duplicated state.

Requirements:

- Tree type.
- Individual tree.
- Flyweight factory.
- Shared textures.
- Individual positions.
- Memory comparison.

Deliverable:

`LAB-39-06-GAME-FLYWEIGHT/`

## Lab 07 — Lazy Image Proxy

**Objective:** Implement lazy loading.

Requirements:

- Image interface.
- Real image.
- Virtual proxy.
- Load only when first displayed.
- Reuse loaded object.

Deliverable:

`LAB-39-07-IMAGE-PROXY/`

## Lab 08 — Protection Proxy

**Objective:** Implement controlled access.

Requirements:

- Subject interface.
- Real resource.
- Proxy.
- Authentication/authorisation integration simulation.
- Access logging.
- Negative tests.

Deliverable:

`LAB-39-08-PROTECTION-PROXY/`

## Lab 09 — Multi-Language Comparison

Implement three selected patterns in:

- C++.
- Java.
- Python.
- TypeScript.

Compare:

- Interfaces.
- Composition.
- Ownership.
- Memory.
- Polymorphism.
- Testing.

Deliverable:

`LAB-39-09-MULTI-LANGUAGE-COMPARISON.md`

## Lab 10 — Pattern Identification

Study ten real-world design scenarios.

Select the appropriate structural pattern.

For every scenario, document:

1. The actual problem.
2. Selected pattern.
3. Why it fits.
4. Why other patterns are less suitable.
5. Expected trade-offs.

Deliverable:

`LAB-39-10-PATTERN-SELECTION.md`

---

# PART XIII — INTERNSHIP ASSIGNMENT

# 15. Assignment — Modular University Integration Framework 🏫

**Assignment ID:** `STAGE-VII-M39-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Progression:** L2 → L3

## 15.1 Problem statement

A university management system integrates several external and internal services.

Build a structural architecture that allows these services to work together through maintainable abstractions.

## 15.2 Required capabilities

- Integrate external payment providers.
- Support multiple storage implementations.
- Represent university departments and nested organisational structures.
- Extend notifications with logging and retry behaviour.
- Simplify examination workflows.
- Reuse common immutable resources.
- Control access to protected student records.

## 15.3 Pattern mapping

| Requirement | Pattern |
|---|---|
| External payment integration | Adapter |
| Multiple storage dimensions | Bridge |
| Department and organisation hierarchy | Composite |
| Notification enhancements | Decorator |
| Examination workflow | Facade |
| Shared immutable templates | Flyweight |
| Protected student records | Proxy |

## 15.4 Required repository structure

```text
STAGE-VII-M39-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── STRUCTURAL_ANALYSIS.md
│   ├── ADAPTER_DESIGN.md
│   ├── BRIDGE_DESIGN.md
│   ├── COMPOSITE_DESIGN.md
│   ├── DECORATOR_DESIGN.md
│   ├── FACADE_DESIGN.md
│   ├── FLYWEIGHT_DESIGN.md
│   ├── PROXY_DESIGN.md
│   ├── OBJECT_RELATIONSHIP_MODEL.md
│   ├── OWNERSHIP_AND_LIFECYCLE.md
│   ├── SECURITY_DESIGN.md
│   ├── TEST_PLAN.md
│   ├── DESIGN_DECISIONS.md
│   └── PROJECT_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 15.5 Required engineering evidence

- Structural diagrams.
- Class diagrams.
- Component relationships.
- Source code.
- Automated tests.
- Ownership documentation.
- Security considerations.
- Git history.
- Pull request.
- Code review report.

---

# PART XIV — ADVANCED ENGINEERING CHALLENGE

# 16. Challenge — Modular Companion Infrastructure Framework 🤖

**Challenge ID:** `STAGE-VII-M39-C01`  
**Difficulty:** Advanced

Design the structural layer of a modular AI companion platform.

The system needs to integrate:

- Multiple AI model providers.
- Multiple memory backends.
- Different search engines.
- Local and remote storage.
- Notification providers.
- Voice systems.
- Authentication services.
- Plugin integrations.

## 16.1 Suggested architecture

```text
                 COMPANION APPLICATION
                           |
                           v
                   APPLICATION FACADE
                           |
          +----------------+----------------+
          |                |                |
          v                v                v
      AI SERVICES      MEMORY SERVICES   VOICE SERVICES
          |                |                |
          v                v                v
       ADAPTERS           BRIDGE           PROXY
          |                |                |
          +----------------+----------------+
                           |
                           v
                    CORE INTERFACES
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
         DECORATORS     COMPOSITES     FLYWEIGHTS
             |             |             |
             v             v             v
         LOGGING       PLUGIN TREE    SHARED CONFIG
         RETRIES       WORKFLOWS      RESOURCES
```

This is a conceptual architecture. Actual pattern placement should follow the requirements rather than forcing every pattern into the system.

## 16.2 Design questions

### Adapter

How will incompatible AI and storage provider APIs be integrated?

### Bridge

How will provider implementations remain independent of application-level service abstractions?

### Composite

How can plugins, workflows and hierarchical tools be represented?

### Decorator

How can logging, metrics, retries and policy checks be composed around services?

### Facade

How can the application access complicated subsystems through stable high-level operations?

### Flyweight

Which immutable resources or metadata can be shared safely?

### Proxy

How can remote, expensive or protected services be accessed through controlled interfaces?

## 16.3 Production requirements

Consider:

- Failure handling.
- Resource cleanup.
- Authentication and authorisation.
- Configuration validation.
- Observability.
- API compatibility.
- Concurrent execution.
- Memory usage.
- Caching.
- Plugin isolation.
- Integration testing.

## 16.4 Required deliverables

```text
STAGE-VII-M39-C01/
│
├── README.md
│
├── docs/
│   ├── REQUIREMENTS.md
│   ├── STRUCTURAL_ARCHITECTURE.md
│   ├── ADAPTER_STRATEGY.md
│   ├── BRIDGE_ARCHITECTURE.md
│   ├── COMPOSITE_MODEL.md
│   ├── DECORATOR_PIPELINE.md
│   ├── FACADE_INTERFACES.md
│   ├── FLYWEIGHT_POLICY.md
│   ├── PROXY_SECURITY.md
│   ├── COMPONENT_DIAGRAM.md
│   ├── OWNERSHIP_POLICY.md
│   ├── PERFORMANCE_ANALYSIS.md
│   ├── TEST_STRATEGY.md
│   └── ARCHITECTURE_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 16.5 Success criteria

- All seven patterns are correctly understood.
- Pattern selection is justified.
- Interfaces remain stable.
- External integrations are isolated.
- Object ownership is documented.
- Shared state is safe.
- Subsystems remain independently testable.
- Security controls are not bypassable through alternate access paths.
- Performance trade-offs are measured.
- The architecture can accommodate new providers without unnecessary redesign.

---

# PART XV — INTERVIEW PREPARATION

# 17. Structural Design Pattern Interview Questions 🎤

### Q1. What are structural design patterns?

They are reusable approaches to organising classes and objects into larger structures.

### Q2. Name the seven classic GoF structural patterns.

Adapter, Bridge, Composite, Decorator, Facade, Flyweight and Proxy.

### Q3. What is Adapter?

Adapter converts an existing interface into one expected by the client.

### Q4. What is Bridge?

Bridge separates abstraction from implementation so that both can vary independently.

### Q5. What is Composite?

Composite represents part-whole hierarchies and lets clients treat individual objects and groups uniformly.

### Q6. What is Decorator?

Decorator dynamically adds responsibilities by wrapping an object.

### Q7. What is Facade?

Facade provides a simplified interface to a complex subsystem.

### Q8. What is Flyweight?

Flyweight shares intrinsic state among many objects to reduce duplication.

### Q9. What is Proxy?

Proxy provides a surrogate that controls access to another object.

### Q10. Difference between Adapter and Bridge?

Adapter makes existing incompatible interfaces work together. Bridge separates abstraction and implementation dimensions to allow independent variation.

### Q11. Difference between Decorator and Proxy?

Decorator primarily extends behaviour. Proxy primarily controls access.

### Q12. Difference between Facade and Adapter?

Facade simplifies a subsystem. Adapter converts an incompatible interface.

### Q13. What are intrinsic and extrinsic states?

Intrinsic state is shareable. Extrinsic state varies per object or usage.

### Q14. What is a Composite tree?

A hierarchical structure in which composite objects contain child components.

### Q15. Can Decorators be nested?

Yes. Multiple decorators can wrap one another.

### Q16. Does Facade prevent direct subsystem access?

Not necessarily. It provides a simpler alternative interface.

### Q17. Why is Flyweight useful?

It can reduce memory consumption when many objects share substantial common state.

### Q18. Is Proxy the same as Adapter?

No. Adapter translates interfaces; Proxy usually preserves the interface while controlling access.

### Q19. Does Composite automatically determine ownership?

No. Ownership and lifecycle are separate design decisions.

### Q20. Do structural patterns guarantee good architecture?

No. They are tools that must be selected and applied appropriately.

---

# PART XVI — KNOWLEDGE CHECK

# 18. Test Your Understanding 🧠

## Section A — Fundamentals

1. What are structural design patterns?
2. How are structural patterns different from creational patterns?
3. What is object composition?
4. Why do large applications need structural abstractions?

## Section B — Adapter and Bridge

5. What is an incompatible interface?
6. What are Target and Adaptee?
7. What is an Object Adapter?
8. What is the purpose of Bridge?
9. Why does Bridge use composition?
10. How does Bridge help avoid combination-based class explosion?

## Section C — Composite and Decorator

11. What is a leaf?
12. What is a composite object?
13. Why is recursion useful in Composite?
14. What is a Decorator?
15. How does Decorator differ from inheritance?
16. Why does decorator ordering matter?

## Section D — Facade and Flyweight

17. What is a subsystem?
18. What problem does Facade solve?
19. What is intrinsic state?
20. What is extrinsic state?
21. How does Flyweight reduce memory duplication?
22. Why should shared Flyweight state be immutable or controlled?

## Section E — Proxy

23. What is a proxy?
24. Explain Virtual Proxy.
25. Explain Protection Proxy.
26. What is a Remote Proxy?
27. How does Proxy differ from Decorator?

## Section F — Engineering

28. How can Adapter support DIP?
29. Why should a Facade avoid becoming a God Object?
30. How should Composite ownership be documented?
31. Why should shared state be considered during concurrency design?
32. Why must security not rely only on a wrapper?
33. How would you choose between the seven patterns?

---

# PART XVII — MASTERY TRACKER

# 19. Module 39 Progress Dashboard 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Adapter | Not started | Understood | Implemented | Integrated APIs | Designed reusable adapters | Mastered |
| Bridge | Not started | Understood | Implemented | Separated dimensions | Designed extensible architecture | Mastered |
| Composite | Not started | Understood | Implemented | Built recursive structures | Managed large hierarchies | Mastered |
| Decorator | Not started | Understood | Implemented | Composed behaviours | Designed flexible pipelines | Mastered |
| Facade | Not started | Understood | Implemented | Simplified subsystems | Designed stable subsystem APIs | Mastered |
| Flyweight | Not started | Understood | Implemented | Shared state safely | Optimised measured workloads | Mastered |
| Proxy | Not started | Understood | Implemented | Controlled access | Designed secure and scalable proxies | Mastered |
| Multi-language | Not started | Compared | Implemented two languages | Compared models | Evaluated trade-offs | Mastered |
| Professional Design | Not started | Observed | Documented | Reviewed | Owned architecture decisions | Mastered |

### Mastery evidence

Maintain:

- Source code.
- Tests.
- UML class diagrams.
- Component diagrams.
- Ownership decisions.
- Performance measurements.
- Security analysis.
- Git commits.
- Pull requests.
- Code review reports.

---

# 20. Module 39 Completion Criteria 🏆

## Technical completion

- [ ] Explain all seven structural patterns.
- [ ] Implement Adapter.
- [ ] Implement Bridge.
- [ ] Build a recursive Composite structure.
- [ ] Implement multiple Decorators.
- [ ] Build a Facade for a subsystem.
- [ ] Implement a Flyweight factory.
- [ ] Implement a Proxy.
- [ ] Compare Decorator, Proxy and Adapter.
- [ ] Explain intrinsic and extrinsic state.
- [ ] Explain ownership and lifecycle.
- [ ] Compare implementations across languages.
- [ ] Test normal and failure scenarios.

## Professional completion

- [ ] Analyse structural design problems.
- [ ] Select patterns based on requirements.
- [ ] Explain alternatives.
- [ ] Document component relationships.
- [ ] Design stable interfaces.
- [ ] Review memory and ownership.
- [ ] Evaluate performance.
- [ ] Consider security.
- [ ] Complete the internship assignment.
- [ ] Complete the advanced challenge.
- [ ] Submit reviewable GitHub work.

---

# 21. Recommended Learning Resources 📖

### Design Patterns

- Refactoring Guru — https://refactoring.guru/design-patterns
- SourceMaking — https://sourcemaking.com/design_patterns
- *Design Patterns: Elements of Reusable Object-Oriented Software* — Gamma, Helm, Johnson and Vlissides.

### C++

- C++ Reference — https://en.cppreference.com/
- C++ Core Guidelines — https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines

### Java

- Java Documentation — https://docs.oracle.com/en/java/

### Python

- Python Documentation — https://docs.python.org/3/
- Python ABC — https://docs.python.org/3/library/abc.html

### C#

- Microsoft C# Documentation — https://learn.microsoft.com/en-us/dotnet/csharp/

### TypeScript

- TypeScript Documentation — https://www.typescriptlang.org/docs/

### Go

- Effective Go — https://go.dev/doc/effective_go

### Rust

- The Rust Programming Language — https://doc.rust-lang.org/book/

---

# 22. Final Mental Model — Seven Structural Superpowers 🧠

Imagine you are constructing a large software city.

Each pattern provides a different architectural capability.

| Pattern | Superpower |
|---|---|
| Adapter | Connect incompatible systems |
| Bridge | Separate independently changing dimensions |
| Composite | Build hierarchical structures |
| Decorator | Add behaviour dynamically |
| Facade | Simplify complicated subsystems |
| Flyweight | Share common state efficiently |
| Proxy | Control access to objects |

### The seven golden rules 🏆

🔌 **Adapter:** Make incompatible interfaces work together.

🌉 **Bridge:** Separate abstraction from implementation.

🌳 **Composite:** Treat individual objects and groups uniformly.

🎁 **Decorator:** Add behaviour by wrapping objects.

🏢 **Facade:** Give clients a simpler interface to complex subsystems.

🪶 **Flyweight:** Share common state and separate unique state.

🛡️ **Proxy:** Control access to the real object.

And remember:

**A good structural design is not the one with the most classes. It is the one in which every relationship has a clear purpose.** 🧠

---

# 23. Module Status and Next Module 🚀

| Item | Status |
|---|---|
| Conceptual curriculum | Documented |
| Adapter | Covered |
| Bridge | Covered |
| Composite | Covered |
| Decorator | Covered |
| Facade | Covered |
| Flyweight | Covered |
| Proxy | Covered |
| Multi-language comparison | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Testing framework | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## Next Module — Module 40: Behavioural Design Patterns 🧠

Now that we know how to create objects and organise them, we need to understand how objects communicate and coordinate behaviour.

We'll explore:

1. Chain of Responsibility.
2. Command.
3. Interpreter.
4. Iterator.
5. Mediator.
6. Memento.
7. Observer.
8. State.
9. Strategy.
10. Template Method.
11. Visitor.

These patterns will help us build event-driven systems, flexible workflows, notification architectures, state machines, command systems and extensible application behaviour. 🚀

**Module 39 takeaway:** Structural patterns teach us how to turn individual software components into a flexible, connected and maintainable system. 🧩
