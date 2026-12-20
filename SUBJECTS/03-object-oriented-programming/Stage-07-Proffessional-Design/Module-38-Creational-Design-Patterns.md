# Module 38 — Creational Design Patterns 🏭

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VII:** Professional Design 🏛️  
> **Module:** 38 of 48 📚  
> **Technical Track:** Object creation, object lifecycle, abstraction and creational patterns. ⚙️  
> **Professional Track:** Flexible construction, dependency management, testing and maintainable object creation. 🤝  
> **Training Progression:** L2 → L3 🚀

---

# 0. Welcome to the Object Creation Factory! 🏭

Imagine you are building a university management application. 🏫

Your application needs to create:

- Students.
- Teachers.
- Examination records.
- Payment providers.
- Notification services.
- Database connections.
- Reports.
- Background tasks.

Initially, creating objects looks easy.

In Python:

```python
student = Student()
```

In Java:

```java
Student student = new Student();
```

In C++:

```cpp
Student student;
```

Simple, right? 😎

But imagine your application becomes larger.

You now need to create different kinds of students, multiple database providers, several notification systems and different report formats.

Suddenly, object creation becomes a design problem.

For example:

```python
if notification_type == "EMAIL":
    notification = EmailNotification()

elif notification_type == "SMS":
    notification = SMSNotification()

elif notification_type == "PUSH":
    notification = PushNotification()
```

Now imagine this logic is repeated across 20 different classes. 😵

What happens when you introduce WhatsApp notifications?

You may have to modify many places.

What happens when constructing an object requires:

- Configuration?
- Validation?
- Several dependencies?
- Resource allocation?
- Complex initialisation?
- Different construction steps?

This is where creational design patterns become useful. 🧠

## 0.1 What are Creational Design Patterns? 🏭

Creational design patterns are reusable approaches to managing how objects are created.

They help separate:

- What object is needed.
- Which concrete object should be created.
- How the object should be constructed.
- Which dependencies it requires.
- How construction complexity should be controlled.

Think of them as different object-creation strategies.

```text
                  APPLICATION
                       |
                       v
                NEEDS AN OBJECT
                       |
          +------------+------------+
          |            |            |
          v            v            v
       FACTORY       BUILDER      PROTOTYPE
          |            |            |
          v            v            v
       Choose       Construct     Clone or
       Object        Stepwise      Copy
          |
          +------------+
                       |
                       v
                  SINGLETON
                       |
                       v
                Controlled Shared
                   Instance
```

The five classic GoF creational patterns are:

| Pattern | Primary Purpose |
|---|---|
| Factory Method | Delegate object creation to specialised creators |
| Abstract Factory | Create families of related objects |
| Builder | Construct complex objects step by step |
| Prototype | Create new objects by copying existing prototypes |
| Singleton | Restrict a class to one controlled instance and provide access to it |

These patterns are described in the classic book *Design Patterns: Elements of Reusable Object-Oriented Software*, by Erich Gamma, Richard Helm, Ralph Johnson and John Vlissides, commonly called the Gang of Four (GoF).

## 0.2 What problem are we solving? 🤔

Consider this simple architecture.

```text
                APPLICATION
                     |
                     v
              CREATE OBJECTS
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
    Student       Database     Notification
    Creation      Creation      Creation
       |             |             |
       +-------------+-------------+
                     |
                     v
              COMPLEXITY GROWS
                     |
                     v
             MAINTENANCE PROBLEMS
```

Creational patterns help organise this construction logic.

They do not magically make every application better.

They are useful when the object creation problem justifies the additional structure.

---

# 1. Prerequisites — What Must You Understand First? 📚

Before learning the patterns, revise these concepts.

| Concept | Meaning |
|---|---|
| Class | A definition describing objects |
| Object | An instance of a class |
| Constructor | An operation or mechanism used to initialise an object |
| Encapsulation | Controlling access to internal state |
| Abstraction | Exposing essential functionality while hiding implementation details |
| Interface | A contract describing operations or capabilities |
| Polymorphism | Different implementations used through a common abstraction |
| Composition | Building an object using other objects |
| Dependency | A component that another component requires |
| Object lifecycle | The stages through which an object exists |
| Copying | Creating an object based on another object's state |

### A small mental model 🧠

Think about a mobile phone.

```text
             MOBILE PHONE
                  |
        +---------+---------+
        |         |         |
        v         v         v
     DISPLAY   CAMERA    BATTERY
        |         |         |
        +---------+---------+
                  |
                  v
            COMPLETE OBJECT
```

The phone is constructed using several components.

A software object may similarly require other objects, configuration and initialisation steps.

---

# 2. The Object Creation Problem — Why Do We Need These Patterns? 🚨

## 2.1 Direct object creation

Consider a notification application.

```python
class EmailNotification:

    def send(self, message):
        print("Email:", message)


class SMSNotification:

    def send(self, message):
        print("SMS:", message)


class NotificationService:

    def notify(self, notification_type, message):

        if notification_type == "EMAIL":
            notification = EmailNotification()

        elif notification_type == "SMS":
            notification = SMSNotification()

        notification.send(message)
```

This works for two notification types.

But what happens when we add:

- Push notifications.
- WhatsApp notifications.
- Telegram notifications.
- Voice notifications.

The object creation logic grows.

## 2.2 The hidden coupling problem 🔗

The `NotificationService` knows the concrete classes.

It knows how to construct each implementation.

This means two responsibilities are mixed:

1. Deciding what notification behaviour is needed.
2. Constructing the concrete notification object.

As the application grows, object creation can become difficult to manage.

## 2.3 The transformation we want

```text
BEFORE

Application
    |
    v
Construct concrete objects directly
    |
    v
Many dependencies and conditionals


AFTER

Application
    |
    v
Creation abstraction
    |
    v
Appropriate object constructed
    |
    v
Application uses the object
```

The goal is not to eliminate object construction.

The goal is to organise it appropriately.

---

# PART I — FACTORY METHOD PATTERN

# 3. Factory Method Pattern 🏭

## 3.1 The everyday analogy

Imagine you own a vehicle manufacturing company. 🚗

Your customers request:

- Cars.
- Motorcycles.
- Trucks.

The customer should not need to understand every internal manufacturing step.

They request a vehicle, and the appropriate manufacturing process creates it.

```text
                VEHICLE REQUEST
                       |
                       v
                MANUFACTURING
                       |
          +------------+------------+
          |            |            |
          v            v            v
         CAR        MOTORCYCLE     TRUCK
```

This is the basic intuition behind the Factory Method pattern.

## 3.2 Definition

The Factory Method pattern defines an interface for creating an object while allowing subclasses or specialised creators to decide which concrete product gets instantiated.

The important idea is:

**The creator delegates object construction to a specialised creation method.**

## 3.3 Understand the participants

The classic Factory Method structure contains four important participants.

| Participant | Responsibility |
|---|---|
| Product | Defines the common product contract |
| Concrete Product | Implements the product |
| Creator | Defines the factory method |
| Concrete Creator | Overrides the factory method to create a particular product |

### Architecture visualisation

```text
                   PRODUCT
                 <<interface>>
                      |
          +-----------+-----------+
          |                       |
          v                       v
     CONCRETE PRODUCT A      CONCRETE PRODUCT B


                    CREATOR
                       |
                factory_method()
                       |
          +------------+------------+
          |                         |
          v                         v
    CREATOR A                  CREATOR B
          |                         |
          v                         v
      PRODUCT A                 PRODUCT B
```

The exact structure can vary depending on the application.

## 3.4 Example — University notification system 📧

Suppose a university needs different notification systems.

It supports:

- Email.
- SMS.

First, define the product contract.

### Python implementation

```python
from abc import ABC, abstractmethod


class Notification(ABC):

    @abstractmethod
    def send(self, message):
        pass


class EmailNotification(Notification):

    def send(self, message):
        print(f"Email sent: {message}")


class SMSNotification(Notification):

    def send(self, message):
        print(f"SMS sent: {message}")
```

Now create the creator.

```python
class NotificationCreator(ABC):

    @abstractmethod
    def create_notification(self):
        pass

    def notify(self, message):

        notification = self.create_notification()

        notification.send(message)
```

Notice something important.

The `notify()` method does not know whether it is sending an email or SMS.

It simply requests an object from `create_notification()`.

Now create specialised creators.

```python
class EmailNotificationCreator(NotificationCreator):

    def create_notification(self):
        return EmailNotification()


class SMSNotificationCreator(NotificationCreator):

    def create_notification(self):
        return SMSNotification()
```

Usage:

```python
email_creator = EmailNotificationCreator()

email_creator.notify("Your examination is tomorrow.")


sms_creator = SMSNotificationCreator()

sms_creator.notify("Your fee payment is pending.")
```

## 3.5 Dry run — Understand what happens internally 🔍

Consider:

```python
email_creator.notify("Hello")
```

Execution:

```text
1. notify("Hello") is called
             |
             v
2. create_notification() is called
             |
             v
3. EmailNotification() is constructed
             |
             v
4. Object is returned
             |
             v
5. send("Hello") is called
             |
             v
6. Email is sent
```

The creator controls the creation mechanism.

The application uses the resulting product through the common contract.

## 3.6 Factory Method in C++20/23

```cpp
#include <iostream>
#include <memory>
#include <string>

class Notification {
public:
    virtual void send(const std::string& message) = 0;
    virtual ~Notification() = default;
};

class EmailNotification : public Notification {
public:
    void send(const std::string& message) override {
        std::cout << "Email: " << message << '\n';
    }
};

class SMSNotification : public Notification {
public:
    void send(const std::string& message) override {
        std::cout << "SMS: " << message << '\n';
    }
};

class NotificationCreator {
public:
    virtual std::unique_ptr<Notification>
    createNotification() const = 0;

    virtual ~NotificationCreator() = default;

    void notify(const std::string& message) const {
        auto notification = createNotification();
        notification->send(message);
    }
};

class EmailCreator : public NotificationCreator {
public:
    std::unique_ptr<Notification>
    createNotification() const override {
        return std::make_unique<EmailNotification>();
    }
};

class SMSCreator : public NotificationCreator {
public:
    std::unique_ptr<Notification>
    createNotification() const override {
        return std::make_unique<SMSNotification>();
    }
};
```

The factory returns `std::unique_ptr<Notification>`.

This communicates exclusive ownership of the created object.

## 3.7 Factory Method in Java

```java
interface Notification {
    void send(String message);
}

class EmailNotification implements Notification {

    public void send(String message) {
        System.out.println("Email: " + message);
    }
}

class SMSNotification implements Notification {

    public void send(String message) {
        System.out.println("SMS: " + message);
    }
}

abstract class NotificationCreator {

    protected abstract Notification createNotification();

    public void notifyUser(String message) {
        Notification notification = createNotification();
        notification.send(message);
    }
}

class EmailCreator extends NotificationCreator {

    protected Notification createNotification() {
        return new EmailNotification();
    }
}

class SMSCreator extends NotificationCreator {

    protected Notification createNotification() {
        return new SMSNotification();
    }
}
```

## 3.8 Factory Method in C#

```csharp
public interface INotification
{
    void Send(string message);
}

public class EmailNotification : INotification
{
    public void Send(string message)
    {
        Console.WriteLine($"Email: {message}");
    }
}

public abstract class NotificationCreator
{
    protected abstract INotification CreateNotification();

    public void Notify(string message)
    {
        var notification = CreateNotification();
        notification.Send(message);
    }
}

public class EmailCreator : NotificationCreator
{
    protected override INotification CreateNotification()
    {
        return new EmailNotification();
    }
}
```

## 3.9 Factory Method in TypeScript

```typescript
interface Notification {
    send(message: string): void;
}

class EmailNotification implements Notification {
    send(message: string): void {
        console.log(`Email: ${message}`);
    }
}

class SMSNotification implements Notification {
    send(message: string): void {
        console.log(`SMS: ${message}`);
    }
}

abstract class NotificationCreator {

    protected abstract createNotification(): Notification;

    notify(message: string): void {
        const notification = this.createNotification();
        notification.send(message);
    }
}

class EmailCreator extends NotificationCreator {

    protected createNotification(): Notification {
        return new EmailNotification();
    }
}
```

## 3.10 Factory Method in Go

Go does not use conventional class inheritance.

A function can provide a creation mechanism while returning an interface.

```go
package main

import "fmt"

type Notification interface {
    Send(message string)
}

type EmailNotification struct{}

func (EmailNotification) Send(message string) {
    fmt.Println("Email:", message)
}

type SMSNotification struct{}

func (SMSNotification) Send(message string) {
    fmt.Println("SMS:", message)
}

func NewNotification(kind string) (Notification, error) {
    switch kind {
    case "email":
        return EmailNotification{}, nil

    case "sms":
        return SMSNotification{}, nil

    default:
        return nil, fmt.Errorf("unknown notification type")
    }
}
```

This is a simple factory function, not the classic GoF Factory Method structure.

That distinction matters.

## 3.11 Factory Method versus Simple Factory ⚖️

These two are frequently confused.

### Simple Factory

A function or class decides which object to create.

```python
def create_notification(kind):

    if kind == "email":
        return EmailNotification()

    if kind == "sms":
        return SMSNotification()

    raise ValueError("Unknown notification type")
```

### Factory Method

A creator abstraction defines a creation method, and specialised creators decide which concrete product to construct.

| Simple Factory | Factory Method |
|---|---|
| Usually a function or helper class | Uses a creator abstraction |
| Selection often uses conditionals | Creation is delegated to specialised creators |
| Not one of the classic GoF patterns | A classic GoF creational pattern |
| Often simpler | More extensible for creator-specific workflows |

## 3.12 When should you use Factory Method? 🎯

Useful when:

- Different subclasses create different products.
- A workflow is common but product creation varies.
- The concrete product should be hidden from client code.
- A framework lets developers supply specialised creators.
- Construction rules belong to specialised creator types.

Avoid it when a simple constructor or factory function is sufficient.

## 3.13 Common mistakes ❌

- Calling every function that returns an object Factory Method.
- Introducing creator subclasses without a real need.
- Using Factory Method when direct construction is simpler.
- Making the factory depend on every concrete class unnecessarily.
- Forgetting object ownership and lifecycle considerations.

**Memory trick:** Factory Method = Let a specialised creator decide which product to manufacture. 🏭

---

# PART II — ABSTRACT FACTORY PATTERN

# 4. Abstract Factory Pattern 🏗️

## 4.1 Everyday analogy — Complete furniture sets 🛋️

Imagine you are furnishing a room.

You have two design themes:

- Modern furniture.
- Classic furniture.

Each theme includes:

- A chair.
- A sofa.
- A table.

You want all furniture in a room to follow the same theme.

You should not accidentally combine:

- A modern chair.
- A classic sofa.
- A modern table.

That would look like your furniture was purchased during three different centuries. 😂

An Abstract Factory provides a family of related products.

## 4.2 Definition

The Abstract Factory pattern provides an interface for creating families of related or compatible objects without specifying their concrete classes.

The key idea:

**Create multiple related products through one family-specific factory.**

## 4.3 Understand the difference from Factory Method

Factory Method focuses on delegating the creation of a product.

Abstract Factory focuses on creating a family of related products.

| Factory Method | Abstract Factory |
|---|---|
| Creates a product through a creation method | Creates families of related products |
| Often uses specialised creator subclasses | Often uses a factory interface with multiple creation methods |
| Focuses on a particular creation variation | Focuses on product-family consistency |
| Example: email creator | Example: modern furniture factory |

## 4.4 Architecture visualisation 🧠

```text
                 ABSTRACT FACTORY
                        |
          +-------------+-------------+
          |                           |
          v                           v
       CREATE CHAIR               CREATE SOFA
          |                           |
     +----+----+                 +----+----+
     |         |                 |         |
     v         v                 v         v
  MODERN    CLASSIC            MODERN    CLASSIC
  CHAIR     CHAIR              SOFA      SOFA
```

The application selects one family factory.

That factory supplies compatible products.

## 4.5 University application example 🏫

Imagine the university application supports two interface themes:

- Light Theme.
- Dark Theme.

Each theme needs:

- A button.
- A dialog.
- A menu.

We want components belonging to the same theme.

### Python implementation

```python
from abc import ABC, abstractmethod


class Button(ABC):

    @abstractmethod
    def render(self):
        pass


class Dialog(ABC):

    @abstractmethod
    def render(self):
        pass


class LightButton(Button):

    def render(self):
        print("Rendering light button")


class DarkButton(Button):

    def render(self):
        print("Rendering dark button")


class LightDialog(Dialog):

    def render(self):
        print("Rendering light dialog")


class DarkDialog(Dialog):

    def render(self):
        print("Rendering dark dialog")
```

Now define the abstract factory.

```python
class UIThemeFactory(ABC):

    @abstractmethod
    def create_button(self):
        pass

    @abstractmethod
    def create_dialog(self):
        pass
```

Concrete factories:

```python
class LightThemeFactory(UIThemeFactory):

    def create_button(self):
        return LightButton()

    def create_dialog(self):
        return LightDialog()


class DarkThemeFactory(UIThemeFactory):

    def create_button(self):
        return DarkButton()

    def create_dialog(self):
        return DarkDialog()
```

Application:

```python
def render_application(factory):

    button = factory.create_button()
    dialog = factory.create_dialog()

    button.render()
    dialog.render()


factory = DarkThemeFactory()

render_application(factory)
```

The application does not need to know the concrete classes.

It simply uses the selected factory.

## 4.6 Dry run 🔍

```text
1. Select DarkThemeFactory
             |
             v
2. Create Button
             |
             v
3. Receive DarkButton
             |
             v
4. Create Dialog
             |
             v
5. Receive DarkDialog
             |
             v
6. Render both components
```

The family remains consistent.

## 4.7 Abstract Factory in C++20/23

```cpp
#include <iostream>
#include <memory>

class Button {
public:
    virtual void render() const = 0;
    virtual ~Button() = default;
};

class Dialog {
public:
    virtual void render() const = 0;
    virtual ~Dialog() = default;
};

class LightButton : public Button {
public:
    void render() const override {
        std::cout << "Light Button\n";
    }
};

class DarkButton : public Button {
public:
    void render() const override {
        std::cout << "Dark Button\n";
    }
};

class LightDialog : public Dialog {
public:
    void render() const override {
        std::cout << "Light Dialog\n";
    }
};

class DarkDialog : public Dialog {
public:
    void render() const override {
        std::cout << "Dark Dialog\n";
    }
};

class UIFactory {
public:
    virtual std::unique_ptr<Button> createButton() const = 0;
    virtual std::unique_ptr<Dialog> createDialog() const = 0;
    virtual ~UIFactory() = default;
};

class DarkThemeFactory : public UIFactory {
public:
    std::unique_ptr<Button> createButton() const override {
        return std::make_unique<DarkButton>();
    }

    std::unique_ptr<Dialog> createDialog() const override {
        return std::make_unique<DarkDialog>();
    }
};
```

The factory creates a compatible product family.

## 4.8 Abstract Factory in Java

```java
interface Button {
    void render();
}

interface Dialog {
    void render();
}

class DarkButton implements Button {
    public void render() {
        System.out.println("Dark Button");
    }
}

class DarkDialog implements Dialog {
    public void render() {
        System.out.println("Dark Dialog");
    }
}

interface UIFactory {
    Button createButton();
    Dialog createDialog();
}

class DarkThemeFactory implements UIFactory {

    public Button createButton() {
        return new DarkButton();
    }

    public Dialog createDialog() {
        return new DarkDialog();
    }
}
```

## 4.9 Abstract Factory in TypeScript

```typescript
interface Button {
    render(): void;
}

interface Dialog {
    render(): void;
}

class DarkButton implements Button {
    render(): void {
        console.log("Dark Button");
    }
}

class DarkDialog implements Dialog {
    render(): void {
        console.log("Dark Dialog");
    }
}

interface UIFactory {
    createButton(): Button;
    createDialog(): Dialog;
}

class DarkThemeFactory implements UIFactory {

    createButton(): Button {
        return new DarkButton();
    }

    createDialog(): Dialog {
        return new DarkDialog();
    }
}
```

## 4.10 Abstract Factory in Go

```go
package main

import "fmt"

type Button interface {
    Render()
}

type Dialog interface {
    Render()
}

type DarkButton struct{}

func (DarkButton) Render() {
    fmt.Println("Dark Button")
}

type DarkDialog struct{}

func (DarkDialog) Render() {
    fmt.Println("Dark Dialog")
}

type UIFactory interface {
    CreateButton() Button
    CreateDialog() Dialog
}

type DarkThemeFactory struct{}

func (DarkThemeFactory) CreateButton() Button {
    return DarkButton{}
}

func (DarkThemeFactory) CreateDialog() Dialog {
    return DarkDialog{}
}
```

## 4.11 Product compatibility — The most important idea 🔐

Abstract Factory is particularly useful when products must be compatible.

Examples:

| Product Family | Related Products |
|---|---|
| Light UI | Light button, light dialog, light menu |
| Dark UI | Dark button, dark dialog, dark menu |
| Windows UI | Windows controls |
| macOS UI | macOS controls |
| Cloud Provider A | Storage, queue and database adapters |
| Cloud Provider B | Compatible storage, queue and database adapters |

The pattern helps maintain family consistency.

It does not automatically guarantee compatibility unless the factory implementations and contracts enforce it.

## 4.12 When should you use Abstract Factory? 🎯

Use it when:

- Several related objects must be created together.
- Product compatibility matters.
- The application supports interchangeable product families.
- Platform-specific components are required.
- Different environments require different implementations.

Avoid it when there is only one simple product and no meaningful product family.

## 4.13 Common mistakes ❌

- Using Abstract Factory for unrelated products.
- Creating too many factory layers.
- Confusing a product family with a product category.
- Allowing incompatible implementations inside one family.
- Making every small object part of a huge factory.

**Memory trick:** Abstract Factory = One factory produces a compatible family of products. 🛋️

---

# PART III — BUILDER PATTERN

# 5. Builder Pattern 🧱

## 5.1 Everyday analogy — Building a house 🏠

Imagine you want to construct a house.

A house needs:

- Foundation.
- Walls.
- Doors.
- Windows.
- Roof.
- Electrical system.
- Plumbing.

You cannot simply say:

```text
House()
```

and expect every house to be identical.

Some houses need:

- Two floors.
- Three bedrooms.
- A garage.
- A garden.
- A balcony.

The construction process may involve multiple steps.

The Builder pattern is designed for this kind of problem.

## 5.2 Definition

The Builder pattern separates the construction of a complex object from its representation.

It allows the same construction process to create different representations.

The central idea:

**Construct an object step by step through a controlled building interface.**

## 5.3 Why direct constructors become difficult 😵

Consider:

```python
house = House(
    3,
    2,
    True,
    False,
    True,
    "Modern",
    "Concrete",
    "Blue"
)
```

What do these values mean?

You need to remember the order of every parameter.

This is sometimes called a telescoping-constructor problem when many optional constructor arguments accumulate.

A better API makes construction explicit.

## 5.4 Builder architecture

```text
                  CLIENT
                    |
                    v
                  BUILDER
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
     STEP 1      STEP 2      STEP 3
   Foundation    Walls        Roof
        |           |           |
        +-----------+-----------+
                    |
                    v
               FINAL OBJECT
                    |
                    v
                   HOUSE
```

A Director can optionally coordinate the building sequence.

## 5.5 Builder participants

| Participant | Responsibility |
|---|---|
| Product | The complex object being constructed |
| Builder | Defines construction operations |
| Concrete Builder | Implements construction steps |
| Director | Coordinates a particular construction sequence |
| Client | Selects or uses the construction process |

A Director is optional in many modern implementations.

## 5.6 Example — University examination report 📄

Imagine an examination report needs:

- Student information.
- Subject marks.
- Total marks.
- Grade.
- Remarks.

Let's construct it step by step.

### Python implementation

```python
class ExamReport:

    def __init__(self):
        self.student_name = None
        self.marks = []
        self.grade = None
        self.remarks = None

    def show(self):
        print("Student:", self.student_name)
        print("Marks:", self.marks)
        print("Grade:", self.grade)
        print("Remarks:", self.remarks)
```

Builder:

```python
class ExamReportBuilder:

    def __init__(self):
        self.report = ExamReport()

    def set_student(self, name):
        self.report.student_name = name
        return self

    def add_marks(self, marks):
        self.report.marks.append(marks)
        return self

    def set_grade(self, grade):
        self.report.grade = grade
        return self

    def set_remarks(self, remarks):
        self.report.remarks = remarks
        return self

    def build(self):
        if self.report.student_name is None:
            raise ValueError("Student name is required")

        if self.report.grade is None:
            raise ValueError("Grade is required")

        result = self.report
        self.report = ExamReport()

        return result
```

Usage:

```python
report = (
    ExamReportBuilder()
    .set_student("Aman")
    .add_marks(85)
    .add_marks(92)
    .set_grade("A")
    .set_remarks("Excellent performance")
    .build()
)

report.show()
```

## 5.7 What is happening internally? 🔍

```text
ExamReportBuilder()
       |
       v
set_student("Aman")
       |
       v
add_marks(85)
       |
       v
add_marks(92)
       |
       v
set_grade("A")
       |
       v
set_remarks(...)
       |
       v
build()
       |
       v
VALIDATE REQUIRED DATA
       |
       v
RETURN FINAL REPORT
```

Each method modifies the object under construction and returns the builder for method chaining.

The `build()` method validates and returns the completed product.

The example resets the builder after construction so that repeated use does not accidentally reuse the previous report.

## 5.8 Why does method chaining work?

Consider:

```python
builder.set_student("Aman").add_marks(90)
```

The first method returns the same builder object.

Therefore, another builder method can be called.

Conceptually:

```text
builder
   |
   v
set_student()
   |
   +---- returns builder
                  |
                  v
              add_marks()
                  |
                  +---- returns builder
```

This is called a fluent interface.

## 5.9 C++20/23 Builder implementation

```cpp
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

struct ExamReport {
    std::string studentName;
    std::vector<int> marks;
    std::string grade;
};

class ExamReportBuilder {
private:
    ExamReport report;

public:
    ExamReportBuilder& setStudent(std::string name) {
        report.studentName = std::move(name);
        return *this;
    }

    ExamReportBuilder& addMarks(int mark) {
        report.marks.push_back(mark);
        return *this;
    }

    ExamReportBuilder& setGrade(std::string grade) {
        report.grade = std::move(grade);
        return *this;
    }

    ExamReport build() const {
        if (report.studentName.empty() || report.grade.empty()) {
            throw std::invalid_argument("Missing required fields");
        }

        return report;
    }
};
```

Usage:

```cpp
auto report = ExamReportBuilder{}
    .setStudent("Aman")
    .addMarks(90)
    .addMarks(85)
    .setGrade("A")
    .build();
```

This implementation returns a value, allowing normal C++ value semantics and copy elision opportunities.

## 5.10 Java Builder implementation

```java
class ExamReport {

    private final String studentName;
    private final int marks;
    private final String grade;

    private ExamReport(Builder builder) {
        this.studentName = builder.studentName;
        this.marks = builder.marks;
        this.grade = builder.grade;
    }

    static class Builder {

        private String studentName;
        private int marks;
        private String grade;

        Builder setStudentName(String name) {
            this.studentName = name;
            return this;
        }

        Builder setMarks(int marks) {
            this.marks = marks;
            return this;
        }

        Builder setGrade(String grade) {
            this.grade = grade;
            return this;
        }

        ExamReport build() {
            if (studentName == null || grade == null) {
                throw new IllegalStateException("Required fields missing");
            }

            return new ExamReport(this);
        }
    }
}
```

Usage:

```java
ExamReport report = new ExamReport.Builder()
    .setStudentName("Aman")
    .setMarks(90)
    .setGrade("A")
    .build();
```

The object uses final fields and controlled construction.

## 5.11 C# Builder implementation

```csharp
public class ExamReport
{
    public string StudentName { get; }
    public int Marks { get; }
    public string Grade { get; }

    public ExamReport(
        string studentName,
        int marks,
        string grade)
    {
        StudentName = studentName;
        Marks = marks;
        Grade = grade;
    }
}

public class ExamReportBuilder
{
    private string? studentName;
    private int marks;
    private string? grade;

    public ExamReportBuilder SetStudentName(string name)
    {
        studentName = name;
        return this;
    }

    public ExamReportBuilder SetMarks(int value)
    {
        marks = value;
        return this;
    }

    public ExamReportBuilder SetGrade(string value)
    {
        grade = value;
        return this;
    }

    public ExamReport Build()
    {
        if (studentName is null || grade is null)
        {
            throw new InvalidOperationException(
                "Required fields are missing.");
        }

        return new ExamReport(studentName, marks, grade);
    }
}
```

## 5.12 TypeScript Builder implementation

```typescript
interface ExamReport {
    studentName: string;
    marks: number[];
    grade: string;
}

class ExamReportBuilder {

    private studentName?: string;
    private marks: number[] = [];
    private grade?: string;

    setStudentName(name: string): this {
        this.studentName = name;
        return this;
    }

    addMarks(mark: number): this {
        this.marks.push(mark);
        return this;
    }

    setGrade(grade: string): this {
        this.grade = grade;
        return this;
    }

    build(): ExamReport {

        if (!this.studentName || !this.grade) {
            throw new Error("Required fields are missing");
        }

        return {
            studentName: this.studentName,
            marks: [...this.marks],
            grade: this.grade
        };
    }
}
```

The copied marks array prevents callers from receiving the builder's mutable internal array.

## 5.13 Builder with a Director 🏗️

Sometimes the construction sequence should be reusable.

For example:

- Standard examination report.
- Detailed examination report.
- International examination report.

A Director can define standard construction procedures.

```python
class ExamReportDirector:

    def __init__(self, builder):
        self.builder = builder

    def build_basic_report(self, student_name):
        return (
            self.builder
            .set_student(student_name)
            .add_marks(80)
            .set_grade("B")
            .build()
        )
```

The Director controls the sequence, while the Builder performs the construction.

## 5.14 Builder versus constructor ⚖️

| Constructor | Builder |
|---|---|
| Usually creates an object directly | Constructs through explicit steps |
| Suitable for simple construction | Useful for complex construction |
| Often uses constructor parameters | Uses named construction operations |
| Can become difficult with many optional arguments | Makes configuration more readable |
| Construction sequence is usually fixed | Construction can be stepwise |

## 5.15 Builder versus Factory ⚖️

This distinction is very important.

**Factory:** Focuses on which object should be created.

**Builder:** Focuses on how a complex object should be constructed.

Example:

```text
FACTORY

Which database?
     |
     +--> MySQL
     +--> PostgreSQL


BUILDER

How should the database configuration be constructed?
     |
     +--> Set host
     +--> Set port
     +--> Set credentials
     +--> Set connection limits
     +--> Build
```

A system can use both patterns together.

## 5.16 When should you use Builder? 🎯

Use Builder when:

- An object has many optional parameters.
- Construction requires several steps.
- Different representations share a construction process.
- Validation must happen before the object is returned.
- Construction should be readable and explicit.
- The object should be immutable after construction.

Avoid it when a simple constructor or object initializer is sufficient.

## 5.17 Common mistakes ❌

- Creating a builder for every simple class.
- Allowing incomplete objects to escape.
- Forgetting validation.
- Reusing mutable builder state unintentionally.
- Making every field optional when some are mandatory.
- Using method chaining without improving readability.

**Memory trick:** Builder = Assemble a complex object step by step. 🧱

---

# PART IV — PROTOTYPE PATTERN

# 6. Prototype Pattern 🧬

## 6.1 Everyday analogy — Copying a document 📄

Imagine you have created a perfect university admission form.

It already contains:

- University name.
- Department.
- Standard formatting.
- Common fields.
- Default instructions.

Now you need 500 copies.

Would you redesign the form 500 times?

Of course not. 😂

You copy the existing form and customise the required fields.

This is the central idea of Prototype.

## 6.2 Definition

The Prototype pattern creates new objects by copying an existing object called a prototype.

Instead of constructing a new object entirely from scratch, the system uses an existing object as a starting point.

## 6.3 Visualisation

```text
                PROTOTYPE OBJECT
                       |
              +--------+--------+
              |                 |
              v                 v
           CLONE A           CLONE B
              |                 |
              v                 v
        Customise A       Customise B
```

The cloned objects begin with the prototype's state.

Whether their internal data is shared or independently copied depends on the cloning strategy.

## 6.4 Example — University course templates 📚

Suppose you have a standard course template.

```python
class Course:

    def __init__(self, name, credits, department):
        self.name = name
        self.credits = credits
        self.department = department
```

Create a prototype:

```python
import copy

course_template = Course(
    "Introduction to Programming",
    4,
    "Computer Science"
)
```

Create a copy:

```python
new_course = copy.copy(course_template)

new_course.name = "Data Structures"
```

Now `new_course` starts with the prototype's information.

## 6.5 Shallow copy versus deep copy ⚠️

This is extremely important.

### Shallow copy

A shallow copy creates a new outer object but may share references to nested mutable objects.

```python
import copy


class Course:

    def __init__(self, name, topics):
        self.name = name
        self.topics = topics


original = Course(
    "Programming",
    ["Variables", "Loops"]
)

cloned = copy.copy(original)

cloned.topics.append("Functions")

print(original.topics)
```

Output:

```text
['Variables', 'Loops', 'Functions']
```

Why?

Because both objects reference the same nested list.

```text
ORIGINAL OBJECT             CLONED OBJECT
       |                          |
       +------------+-------------+
                    |
                    v
             SAME TOPICS LIST
```

The outer objects are different, but the nested list is shared.

### Deep copy

A deep copy recursively copies supported nested objects according to the copying protocol.

```python
deep_cloned = copy.deepcopy(original)

deep_cloned.topics.append("Classes")

print(original.topics)
```

The original and deep copy have separate nested list objects in this example.

```text
ORIGINAL OBJECT             DEEP COPY
       |                        |
       v                        v
 ORIGINAL LIST              NEW LIST
```

Important: deep copying is not universally appropriate.

Some objects should remain shared, such as:

- Database connections.
- File handles.
- Locks.
- Network sockets.
- Large immutable resources.

Copying is a semantic decision, not merely a technical operation.

## 6.6 Prototype implementation in C++20/23

C++ provides copying through copy constructors and copy operations.

A simple polymorphic prototype can use a virtual clone operation.

```cpp
#include <iostream>
#include <memory>
#include <string>

class Course {
public:
    virtual std::unique_ptr<Course> clone() const = 0;

    virtual void show() const = 0;

    virtual ~Course() = default;
};

class ProgrammingCourse : public Course {
private:
    std::string name;
    int credits;

public:
    ProgrammingCourse(std::string n, int c)
        : name(std::move(n)), credits(c) {}

    std::unique_ptr<Course> clone() const override {
        return std::make_unique<ProgrammingCourse>(*this);
    }

    void show() const override {
        std::cout << name << " - " << credits << '\n';
    }
};
```

Usage:

```cpp
ProgrammingCourse original("C++", 4);

auto cloned = original.clone();

cloned->show();
```

The clone operation returns an independently owned object.

## 6.7 Prototype in Java

Java provides copying-related mechanisms, but `Object.clone()` has awkward historical semantics and should not be treated as the default cloning solution.

A clearer approach is an explicit copy constructor.

```java
class Course {

    private String name;
    private int credits;

    Course(String name, int credits) {
        this.name = name;
        this.credits = credits;
    }

    Course(Course other) {
        this.name = other.name;
        this.credits = other.credits;
    }
}
```

Usage:

```java
Course original = new Course("C++", 4);

Course cloned = new Course(original);
```

For nested mutable state, the copy constructor must define whether it shares or independently copies that state.

## 6.8 Prototype in C#

```csharp
public class Course
{
    public string Name { get; set; }
    public int Credits { get; set; }

    public Course Clone()
    {
        return new Course
        {
            Name = Name,
            Credits = Credits
        };
    }
}
```

For complex object graphs, define an explicit cloning policy rather than assuming a member-by-member copy is always sufficient.

## 6.9 Prototype in TypeScript

```typescript
interface CoursePrototype {
    clone(): CoursePrototype;
}

class Course implements CoursePrototype {

    constructor(
        public name: string,
        public credits: number,
        public topics: string[]
    ) {}

    clone(): Course {
        return new Course(
            this.name,
            this.credits,
            [...this.topics]
        );
    }
}
```

This example copies the topics array.

If the array contained mutable objects, a deeper copying strategy might be necessary.

## 6.10 Prototype and JavaScript

JavaScript already has prototype-based object behaviour.

However, the Prototype design pattern is not the same thing as JavaScript's prototype chain.

These are two different concepts.

| Concept | Meaning |
|---|---|
| JavaScript prototype chain | Mechanism for property lookup and inheritance |
| Prototype design pattern | Creating new objects by copying existing prototypes |

Do not confuse them.

## 6.11 Prototype and Rust 🦀

Rust provides explicit cloning through the `Clone` trait.

```rust
#[derive(Clone)]
struct Course {
    name: String,
    credits: u32,
}
```

Usage:

```rust
let original = Course {
    name: String::from("C++"),
    credits: 4,
};

let cloned = original.clone();
```

Rust's `Clone` implementation defines how a value is duplicated.

It is not automatically a deep copy of every resource in every possible type.

For example, `Arc<T>` cloning generally increments a reference count and shares the same allocation.

## 6.12 When should you use Prototype? 🎯

Useful when:

- Creating a complex object repeatedly is expensive.
- Objects share substantial initial configuration.
- You need customised copies of templates.
- Runtime-selected prototypes are useful.
- Object creation should be based on existing instances.

Avoid it when:

- Copying semantics are unclear.
- Objects own non-copyable resources.
- Shared mutable state would create bugs.
- Constructing a new object is already cheap and simple.

**Memory trick:** Prototype = Start with an existing object and create a copy. 🧬

---

# PART V — SINGLETON PATTERN

# 7. Singleton Pattern 👑

## 7.1 Everyday analogy — One central university registry 🏛️

Imagine a university has one central registration authority.

All departments access the same authoritative registration service.

You do not want each department to maintain a completely independent and conflicting master registry.

The Singleton pattern is designed to ensure that a class has only one controlled instance within its intended scope and provides a way to access it.

## 7.2 Definition

The Singleton pattern ensures that a class has only one instance and provides a global access point to that instance.

Two important ideas:

1. Controlled instance creation.
2. Shared access to the instance.

## 7.3 Architecture

```text
                APPLICATION
                     |
          +----------+----------+
          |          |          |
          v          v          v
       MODULE A   MODULE B   MODULE C
          |          |          |
          +----------+----------+
                     |
                     v
              SINGLETON INSTANCE
                     |
                     v
               SHARED OBJECT
```

All consumers access the same instance within the intended process and lifecycle scope.

## 7.4 Basic Python implementation

```python
class ConfigurationManager:

    _instance = None

    def __new__(cls):

        if cls._instance is None:
            cls._instance = super().__new__(cls)

        return cls._instance

    def __init__(self):
        pass
```

Usage:

```python
a = ConfigurationManager()
b = ConfigurationManager()

print(a is b)
```

Output:

```text
True
```

Both variables refer to the same instance.

## 7.5 A subtle Python problem ⚠️

The previous implementation calls `__init__()` every time the class is instantiated.

This can unintentionally reset state if `__init__()` performs initialisation repeatedly.

A safer basic implementation:

```python
class ConfigurationManager:

    _instance = None
    _initialised = False

    def __new__(cls):

        if cls._instance is None:
            cls._instance = super().__new__(cls)

        return cls._instance

    def __init__(self):

        if not self._initialised:
            self.settings = {}
            self._initialised = True
```

This is a basic demonstration, not a complete concurrency-safe production Singleton implementation.

## 7.6 Singleton in C++11 and later

C++ function-local static initialisation is thread-safe since C++11.

```cpp
class ConfigurationManager {

public:
    static ConfigurationManager& instance() {

        static ConfigurationManager manager;

        return manager;
    }

    ConfigurationManager(const ConfigurationManager&) = delete;

    ConfigurationManager& operator=(
        const ConfigurationManager&
    ) = delete;

private:
    ConfigurationManager() = default;
};
```

Usage:

```cpp
auto& config = ConfigurationManager::instance();
```

The constructor is private, preventing ordinary external construction.

Copying is disabled.

The function-local static object is initialised once in a thread-safe manner under the C++ language rules.

## 7.7 Singleton in Java

```java
public class ConfigurationManager {

    private static final ConfigurationManager INSTANCE =
        new ConfigurationManager();

    private ConfigurationManager() {}

    public static ConfigurationManager getInstance() {
        return INSTANCE;
    }
}
```

This is an eager-initialisation example.

The instance is created when the class is initialised.

## 7.8 Singleton in C#

```csharp
public sealed class ConfigurationManager
{
    private static readonly ConfigurationManager instance =
        new ConfigurationManager();

    private ConfigurationManager() {}

    public static ConfigurationManager Instance => instance;
}
```

Static initialisation provides a straightforward thread-safe approach.

## 7.9 Singleton in TypeScript

```typescript
class ConfigurationManager {

    private static instance: ConfigurationManager;

    private constructor() {}

    static getInstance(): ConfigurationManager {

        if (!ConfigurationManager.instance) {
            ConfigurationManager.instance =
                new ConfigurationManager();
        }

        return ConfigurationManager.instance;
    }
}
```

Usage:

```typescript
const a = ConfigurationManager.getInstance();
const b = ConfigurationManager.getInstance();

console.log(a === b);
```

This demonstrates a basic JavaScript-runtime Singleton.

Its scope is the module/runtime instance in which the class exists, not a universal singleton across processes or workers.

## 7.10 Singleton in Go

Go often uses package-level state with `sync.Once`.

```go
package main

import "sync"

type ConfigurationManager struct {
    Settings map[string]string
}

var (
    instance *ConfigurationManager
    once     sync.Once
)

func GetConfigurationManager() *ConfigurationManager {

    once.Do(func() {
        instance = &ConfigurationManager{
            Settings: make(map[string]string),
        }
    })

    return instance
}
```

`sync.Once` ensures that the initialisation function executes only once for that `Once` value.

## 7.11 Singleton and thread safety 🔐

Imagine two threads try to create a Singleton simultaneously.

```text
THREAD A                 THREAD B
   |                         |
   v                         v
Check instance           Check instance
   |                         |
   v                         v
Instance absent           Instance absent
   |                         |
   +------------+------------+
                |
                v
        Both attempt creation
                |
                v
          TWO INSTANCES?
```

An unsafe implementation may accidentally create multiple instances.

A correct Singleton implementation must consider the concurrency model of its language and runtime.

C++ local static initialisation, Java class initialisation, C# static initialisation and Go `sync.Once` provide established approaches for their respective environments.

Python's basic `__new__` demonstration above should not be assumed to be a complete concurrency-safe implementation.

## 7.12 The Singleton controversy 😅

Singleton is one of the most debated design patterns.

Why?

Because it can introduce hidden global state.

Imagine:

```python
class PaymentService:

    def pay(self, amount):
        config = ConfigurationManager()
```

The service silently accesses global configuration.

This can make:

- Unit testing harder.
- Dependencies less visible.
- Parallel tests interfere.
- State management more complicated.
- Application isolation difficult.

### Singleton versus Dependency Injection

| Singleton | Dependency Injection |
|---|---|
| Controls a shared instance | Supplies dependencies externally |
| Often provides global access | Makes dependencies explicit |
| Can hide dependencies | Makes dependency relationships visible |
| Can complicate testing | Usually improves test substitution |
| May be useful for tightly controlled process-wide resources | Useful for modular application construction |

Dependency injection is often preferable for application services because it keeps object construction and dependency relationships explicit.

## 7.13 Important Singleton scope distinctions ⚠️

A Singleton is not automatically:

- One instance across all operating-system processes.
- One instance across every server in a cluster.
- One instance across distributed machines.
- One instance across every browser tab.
- One instance across all worker threads or isolates.

The actual scope depends on the runtime, process, module loading and deployment model.

For example, a server application with ten independent processes may have ten process-local Singleton instances.

If you need distributed coordination, a Singleton class is not the solution.

You may need a database constraint, distributed lock, leader election or another coordination mechanism.

## 7.14 When should you use Singleton? 🎯

Potentially useful for:

- Process-wide immutable configuration.
- Carefully controlled shared registries.
- Certain process-local infrastructure resources.
- Cases where exactly one instance is a genuine domain or runtime requirement.

Use cautiously for:

- Database connections.
- Logging systems.
- Application services.
- Caches.
- Mutable global state.

These may be better managed through dependency injection and explicit lifecycle scopes.

**Memory trick:** Singleton = One controlled instance within a defined scope. 👑

---

# PART VI — COMPARE ALL FIVE PATTERNS

# 8. The Five Patterns in One Visualisation 🧠

```text
              CREATIONAL DESIGN PATTERNS
                         |
       +---------+-------+-------+---------+
       |         |       |       |         |
       v         v       v       v         v

     FACTORY  ABSTRACT  BUILDER PROTOTYPE SINGLETON
     METHOD   FACTORY
       |         |       |       |         |
       v         v       v       v         v

     SELECT   PRODUCT   BUILD   COPY     CONTROL
     PRODUCT  FAMILY    STEPS   OBJECT   INSTANCE
```

## 8.1 Comparison table

| Pattern | Main Question | Core Mechanism |
|---|---|---|
| Factory Method | Which product should the creator construct? | Specialised creator method |
| Abstract Factory | Which related product family should be constructed? | Family factory |
| Builder | How should this complex object be assembled? | Stepwise construction |
| Prototype | Can we create a new object from an existing one? | Cloning or copying |
| Singleton | Should there be one controlled instance in this scope? | Controlled instance access |

## 8.2 Real-world analogy table

| Pattern | Analogy |
|---|---|
| Factory Method | Specialised manufacturing department |
| Abstract Factory | Complete matching furniture collection |
| Builder | Constructing a house step by step |
| Prototype | Copying a prepared document |
| Singleton | One controlled central registry |

## 8.3 Object creation decision tree 🌳

```text
              NEED TO CREATE AN OBJECT?
                         |
                         v
             IS CONSTRUCTION COMPLEX?
                   /           \
                 YES            NO
                  |              |
                  v              v
               BUILDER       SIMPLE CREATION
                                 |
                                 v
                     DOES PRODUCT TYPE VARY?
                           /          \
                         YES           NO
                          |             |
                          v             v
                    FACTORY METHOD   CONSTRUCTOR
                          |
                          v
                 ARE THERE MULTIPLE
                 RELATED PRODUCTS?
                      /       \
                    YES        NO
                     |          |
                     v          v
              ABSTRACT FACTORY  FACTORY METHOD


OTHER QUESTIONS:

Do you need to start from an existing object's state?
                 |
                 v
              PROTOTYPE

Must one controlled instance be shared within a defined scope?
                 |
                 v
              SINGLETON
```

This is a learning aid, not a rigid algorithm.

Patterns can be combined when the actual design problem requires it.

---

# PART VII — PATTERNS WORKING TOGETHER

# 9. A Realistic Combined Example — University Platform 🏫

Imagine a university application supporting:

- Different database providers.
- Multiple notification channels.
- Configurable examination reports.
- Standard application configuration.

We can combine creational patterns.

## 9.1 System architecture

```text
                 UNIVERSITY PLATFORM
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
      DATABASE        NOTIFICATION       REPORT
       FACTORY           FACTORY         BUILDER
          |               |               |
     +----+----+      +---+---+       +---+---+
     |         |      |       |       |       |
     v         v      v       v       v       v
   MySQL   Postgres  Email   SMS    PDF     HTML

                          |
                          v
                 CONFIGURATION MANAGER
                          |
                          v
                 CONTROLLED SHARED INSTANCE
```

## 9.2 Which pattern solves which problem?

| Requirement | Pattern | Reason |
|---|---|---|
| Select database provider | Factory Method or simple factory | Provider construction varies |
| Create a compatible family of cloud services | Abstract Factory | Multiple related products must match |
| Build a complex report | Builder | Construction has several steps |
| Create customised copies of templates | Prototype | Existing state is reused |
| Control a process-wide shared configuration instance | Singleton, if justified | One scoped instance is required |

## 9.3 Can we combine Factory and Builder? 🤔

Yes.

For example, a report factory may select a PDF report builder.

The builder then constructs the actual report.

```text
CLIENT
  |
  v
REPORT FACTORY
  |
  v
PDF REPORT BUILDER
  |
  +--> Add student information
  |
  +--> Add marks
  |
  +--> Add grade
  |
  v
FINAL PDF REPORT
```

This is perfectly reasonable if the system benefits from both selection and stepwise construction.

But avoid adding patterns simply because combining them looks impressive.

---

# PART VIII — CREATIONAL PATTERNS AND SOLID

# 10. How Do These Patterns Support SOLID? 🧱

Creational patterns and SOLID principles complement each other.

| Pattern | Related SOLID Principles | Explanation |
|---|---|---|
| Factory Method | OCP, DIP | New product creators can provide implementations through abstractions |
| Abstract Factory | OCP, DIP, ISP | Product families are created through focused contracts |
| Builder | SRP | Construction complexity can be separated from the final product's responsibilities |
| Prototype | OCP | New variants may be created through copying without hardcoding every construction path |
| Singleton | No automatic SOLID benefit | Must be evaluated for dependency visibility, testability and lifecycle concerns |

Important: using a pattern does not automatically guarantee SOLID compliance.

For example:

- A Factory can still violate SRP if it handles unrelated responsibilities.
- An Abstract Factory can expose an unnecessarily large interface.
- A Builder can create invalid objects.
- A Prototype can violate ownership expectations.
- A Singleton can introduce hidden global dependencies.

Patterns are tools, not certificates of good design.

---

# PART IX — OBJECT LIFECYCLE, MEMORY AND OWNERSHIP

# 11. What Happens After an Object Is Created? 🧠

Creational patterns explain how an object is constructed.

But construction is only one part of the object's lifecycle.

```text
              OBJECT LIFECYCLE
                     |
                     v
                 CONSTRUCTION
                     |
                     v
                  INITIALISED
                     |
                     v
                  IN USE
                     |
                     v
                NO LONGER NEEDED
                     |
                     v
                RELEASE / CLEANUP
```

Different languages manage object lifetimes differently.

| Language | Typical Object Lifecycle Model |
|---|---|
| C++ | Explicit lifetime, RAII and ownership |
| Java | Managed heap and garbage collection |
| Python | Runtime-managed objects, reference counting in CPython and cyclic GC |
| C# | Managed heap and garbage collection |
| JavaScript | Garbage-collected objects |
| Go | Garbage-collected memory |
| Rust | Ownership and deterministic drop semantics |

## 11.1 Factory and ownership

Consider a C++ factory returning:

```cpp
std::unique_ptr<Notification>
```

The caller receives exclusive ownership.

If it returns:

```cpp
std::shared_ptr<Notification>
```

Ownership is shared through reference counting.

If it returns:

```cpp
Notification*
```

The ownership contract must be documented separately.

Object creation and object ownership are related but different design decisions.

## 11.2 Prototype and memory

Copying an object does not necessarily duplicate every resource.

For example:

- A copied vector may contain independent elements.
- A copied pointer may still refer to the same allocation.
- A copied shared pointer shares ownership.
- A cloned Python object may share nested references depending on copy semantics.

Always define what cloning means for the particular type.

## 11.3 Singleton and lifetime

A Singleton may live for a large portion of the process lifetime.

This can create:

- Long-lived memory.
- Resource contention.
- Hidden state.
- Difficult shutdown ordering.
- Test isolation problems.

The pattern must be considered alongside resource management and lifecycle design.

---

# PART X — ADVANCED ENGINEERING CONSIDERATIONS

# 12. Object Creation Is Not Free ⚙️

Object creation may involve more than memory allocation.

It can include:

- Memory allocation.
- Constructor execution.
- Resource acquisition.
- Validation.
- Configuration loading.
- Dependency construction.
- Network operations.
- Database connections.
- File opening.
- Thread creation.

Therefore, a factory can become a useful location for construction policy.

However, expensive construction should not be hidden behind an innocent-looking method without documenting its behaviour.

For example:

```python
database = DatabaseFactory.create()
```

Does this:

- Allocate an object?
- Open a network connection?
- Authenticate?
- Create a connection pool?
- Start background threads?

The caller should understand the lifecycle and cost.

## 12.1 Lazy versus eager construction

### Eager construction

Create an object immediately.

```text
APPLICATION START
       |
       v
CREATE SERVICE
       |
       v
OBJECT READY
```

### Lazy construction

Create the object only when first needed.

```text
APPLICATION START
       |
       v
OBJECT NOT CREATED
       |
       v
FIRST REQUEST
       |
       v
CREATE OBJECT
```

Lazy construction may reduce startup work.

However, it can introduce first-use latency and concurrency considerations.

## 12.2 Expensive object creation and caching

Suppose generating a report template is expensive.

You might cache the template and reuse it.

But be careful:

- Is the object immutable?
- Can multiple threads safely use it?
- Does it contain mutable shared state?
- Does it own resources?
- Does reuse produce incorrect results?

Caching is not automatically equivalent to Prototype or Singleton.

These are separate design concepts that can be combined.

---

# PART XI — PROFESSIONAL TOOLING AND TESTING

# 13. Engineering Toolchain 🧰

| Area | Tools |
|---|---|
| C++ Development | GCC, Clang, MSVC |
| C++ Build | CMake |
| Java Development | JDK, IntelliJ IDEA |
| Java Build | Maven, Gradle |
| Python Development | Python, VS Code, PyCharm |
| Python Testing | pytest |
| C# Development | .NET SDK, Visual Studio |
| JavaScript/TypeScript | Node.js, TypeScript |
| TypeScript Testing | Vitest, Jest |
| Version Control | Git |
| Collaboration | GitHub |
| Static Analysis | clang-tidy, Ruff, SonarQube |
| Documentation | Markdown, Doxygen, Javadoc |
| CI/CD | GitHub Actions |

## 13.1 Testing creational patterns

### Factory testing

Verify that the correct product is created.

### Abstract Factory testing

Verify that products belong to the expected family and satisfy compatibility requirements.

### Builder testing

Verify that:

- Required fields are present.
- Invalid configurations are rejected.
- Construction produces the expected object.
- Different valid configurations work.

### Prototype testing

Verify:

- The clone has the expected state.
- Required nested data is copied correctly.
- Shared resources remain shared when intended.
- Mutable data is not accidentally shared.

### Singleton testing

Verify:

- Repeated access returns the same instance within the intended scope.
- Initialisation happens once.
- Shared state behaves correctly.
- Concurrency assumptions are satisfied.

---

# PART XII — PRACTICAL CODING LABORATORY

# 14. Laboratory Exercises 🧪

Complete the following exercises in sequence.

## Lab 01 — Simple Factory

Create a notification factory supporting:

- Email.
- SMS.
- Push notifications.

Requirements:

- Common notification contract.
- Factory function.
- Unknown-type error handling.
- Unit tests.

**Deliverable:** `LAB-38-01-SIMPLE-FACTORY/`

## Lab 02 — Factory Method

Create a document-processing framework.

Creators:

- PDF creator.
- HTML creator.
- Text creator.

Each creator should construct its corresponding document processor.

**Deliverable:** `LAB-38-02-FACTORY-METHOD/`

## Lab 03 — Abstract Factory

Create a UI framework supporting:

- Light theme.
- Dark theme.

Each factory creates:

- Button.
- Dialog.
- Menu.

Test product-family consistency.

**Deliverable:** `LAB-38-03-ABSTRACT-FACTORY/`

## Lab 04 — Builder

Create a student examination report builder.

Support:

- Student details.
- Subject marks.
- Total.
- Grade.
- Remarks.
- Validation.

**Deliverable:** `LAB-38-04-BUILDER/`

## Lab 05 — Builder with Director

Create two report construction procedures:

- Basic report.
- Detailed report.

Use a Director to coordinate the construction process.

**Deliverable:** `LAB-38-05-BUILDER-DIRECTOR/`

## Lab 06 — Prototype

Create a course template system.

Tasks:

- Create a prototype.
- Clone the prototype.
- Change the clone's name.
- Modify nested topics.
- Compare shallow and deep copy.
- Document resource-copying decisions.

**Deliverable:** `LAB-38-06-PROTOTYPE/`

## Lab 07 — Singleton

Implement a configuration manager.

Verify:

- Repeated access.
- Shared state.
- Initialisation.
- Thread-safety considerations.
- Testing limitations.

Implement it in at least two languages.

**Deliverable:** `LAB-38-07-SINGLETON/`

## Lab 08 — Factory and Dependency Injection

Create a notification service.

The service should receive a notification provider rather than constructing one directly.

Test using a fake provider.

**Deliverable:** `LAB-38-08-FACTORY-DI/`

## Lab 09 — Multi-Language Comparison

Implement one creational problem in:

- C++.
- Java.
- Python.
- TypeScript.

Compare object construction, ownership, abstraction and testing.

**Deliverable:** `LAB-38-09-MULTI-LANGUAGE-COMPARISON.md`

## Lab 10 — Pattern Selection Challenge

Given 10 real-world object creation scenarios, choose an appropriate approach:

- Direct construction.
- Factory Method.
- Abstract Factory.
- Builder.
- Prototype.
- Singleton.

Explain why the alternatives are unnecessary or unsuitable.

**Deliverable:** `LAB-38-10-PATTERN-SELECTION.md`

---

# PART XIII — INTERNSHIP ASSIGNMENT

# 15. Assignment — University Object Creation Framework 🏫

**Assignment ID:** `STAGE-VII-M38-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Level:** L2 → L3

## 15.1 Problem statement

Build an object creation framework for a university management application.

The application must support multiple service implementations and configurable object construction.

## 15.2 Required capabilities

1. Create notification providers.
2. Create database adapters.
3. Create compatible service families.
4. Build complex examination reports.
5. Clone course templates.
6. Manage application configuration.
7. Validate object construction.
8. Document ownership and lifecycle.

## 15.3 Required patterns

| Requirement | Pattern |
|---|---|
| Select a notification provider | Factory Method or an appropriately justified factory function |
| Create compatible infrastructure components | Abstract Factory |
| Construct complex reports | Builder |
| Clone course templates | Prototype |
| Manage one scoped configuration instance, if justified | Singleton |

The Singleton requirement should be evaluated rather than implemented blindly.

If a simpler dependency-managed design is better, document the reasoning and provide the alternative.

## 15.4 Repository structure

```text
STAGE-VII-M38-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── OBJECT_CREATION_ANALYSIS.md
│   ├── FACTORY_METHOD_DESIGN.md
│   ├── ABSTRACT_FACTORY_DESIGN.md
│   ├── BUILDER_DESIGN.md
│   ├── PROTOTYPE_DESIGN.md
│   ├── SINGLETON_DECISION.md
│   ├── OBJECT_LIFECYCLE.md
│   ├── OWNERSHIP_POLICY.md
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

## 15.5 Required documentation

Explain:

- Why each pattern was selected.
- Which creation problem it solves.
- How objects are constructed.
- Which dependencies are involved.
- How ownership is managed.
- What happens when construction fails.
- How the implementation is tested.
- What alternatives were considered.

## 15.6 Language requirement

Implement the main system in C++20/23 or Python.

Implement at least two subsystems in another language.

Advanced requirement:

Compare the same object creation problem in C++, Java, Python and TypeScript.

---

# PART XIV — ADVANCED ENGINEERING CHALLENGE

# 16. Challenge — Modular AI Companion Service Factory 🤖

**Challenge ID:** `STAGE-VII-M38-C01`  
**Difficulty:** Advanced

Imagine an AI companion platform that supports multiple implementations of:

- AI model providers.
- Memory backends.
- Search engines.
- Notification services.
- Voice systems.
- Storage providers.
- Authentication mechanisms.

Design an object creation architecture that allows the platform to select and construct these services appropriately.

## 16.1 Example architecture

```text
                 COMPANION PLATFORM
                         |
                  SERVICE REGISTRY
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
       AI FACTORY     MEMORY FACTORY   VOICE FACTORY
          |              |              |
      +---+---+       +---+---+      +---+---+
      |       |       |       |      |       |
      v       v       v       v      v       v
    LOCAL   REMOTE   VECTOR  SQLITE  LOCAL   REMOTE
    MODEL   MODEL    MEMORY  STORE   VOICE   VOICE
```

## 16.2 Engineering questions

### Factory Method

How can a service creator select an appropriate provider?

### Abstract Factory

Which services must be created as compatible families?

### Builder

Which services require complex configuration and validation?

### Prototype

Are there useful reusable configuration templates or object prototypes?

### Singleton

Does the platform genuinely need a process-scoped shared instance, or would explicit dependency management be safer?

## 16.3 Additional production concerns

Consider:

- Startup and shutdown ordering.
- Resource acquisition.
- Connection pooling.
- Asynchronous initialisation.
- Failure handling.
- Configuration validation.
- Secret management.
- Thread safety.
- Test isolation.
- Plugin discovery.
- Provider version compatibility.

## 16.4 Required deliverables

```text
STAGE-VII-M38-C01/
│
├── README.md
│
├── docs/
│   ├── REQUIREMENTS.md
│   ├── SERVICE_CATALOGUE.md
│   ├── CREATIONAL_ARCHITECTURE.md
│   ├── FACTORY_DESIGN.md
│   ├── BUILDER_DESIGN.md
│   ├── PROTOTYPE_POLICY.md
│   ├── SINGLETON_DECISION.md
│   ├── LIFECYCLE_AND_OWNERSHIP.md
│   ├── FAILURE_HANDLING.md
│   ├── SECURITY_CONSIDERATIONS.md
│   └── ARCHITECTURE_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 16.5 Success criteria

- Appropriate creation patterns are selected.
- New providers can be introduced cleanly.
- Related products remain compatible.
- Complex construction is validated.
- Copying semantics are explicit.
- Singleton scope is documented if used.
- Dependencies are visible.
- Resource ownership is correct.
- Automated tests cover construction behaviour.

---

# PART XV — COMMON INTERVIEW QUESTIONS

# 17. Creational Design Patterns Interview Preparation 🎤

### Q1. What are creational design patterns?

They are reusable approaches to managing object creation and construction.

### Q2. Name the five GoF creational patterns.

Factory Method, Abstract Factory, Builder, Prototype and Singleton.

### Q3. What is Factory Method?

It defines a creation method whose concrete product selection is delegated to specialised creators.

### Q4. What is Abstract Factory?

It provides an interface for creating families of related or compatible objects.

### Q5. Difference between Factory Method and Abstract Factory?

Factory Method delegates creation of a product, whereas Abstract Factory creates a family of related products.

### Q6. What is Builder?

Builder separates complex object construction from the final object's representation.

### Q7. When should Builder be used?

When object construction involves multiple steps, optional configuration, validation or different representations.

### Q8. What is Prototype?

Prototype creates new objects by copying existing objects.

### Q9. Difference between shallow and deep copy?

Shallow copy creates a new outer object but may share nested references. Deep copy recursively copies supported nested structures according to the copying policy.

### Q10. What is Singleton?

Singleton controls a class so that one instance is available within its intended scope.

### Q11. Is Singleton always thread-safe?

No. Thread safety depends on the implementation and runtime.

### Q12. Is Singleton recommended everywhere?

No. It can introduce global state and hidden dependencies.

### Q13. Can Factory and Builder be combined?

Yes. A factory can select a builder, and the builder can construct a complex product.

### Q14. Is a factory function the same as Factory Method?

No. A factory function is a simpler creation helper; the classic Factory Method pattern involves a creator abstraction and specialised creation methods.

### Q15. Does JavaScript's prototype chain mean it automatically uses the Prototype design pattern?

No. They are different concepts.

### Q16. Does C++ provide a built-in Prototype keyword?

No. Prototype is implemented using copying, clone operations or another suitable object-copying mechanism.

### Q17. Does Go use the classic class-based Factory Method structure?

Not naturally. Go commonly uses constructor or factory functions returning interfaces.

### Q18. Does Rust support Prototype?

Yes. Cloning can be implemented through `Clone` or a custom cloning abstraction, with explicit attention to ownership and resource semantics.

### Q19. What is the difference between Factory and Builder?

Factory selects or creates the appropriate product; Builder controls stepwise construction.

### Q20. Should every object use a design pattern?

No. Direct construction is often the simplest and best choice.

---

# PART XVI — KNOWLEDGE CHECK

# 18. Test Your Understanding 🧠

Try answering without looking at the explanations.

## Section A — Fundamentals

1. What is a creational design pattern?
2. Why does object creation become a problem in large systems?
3. What is the difference between a constructor and a factory?
4. What is a concrete product?
5. Why are object ownership and object creation separate concerns?

## Section B — Factory Method

6. What does the Factory Method pattern solve?
7. What are Product and Creator?
8. How does a Concrete Creator select a product?
9. How is Factory Method different from a simple factory function?
10. When would you avoid Factory Method?

## Section C — Abstract Factory

11. What is a product family?
12. Why is product compatibility important?
13. How is Abstract Factory different from Factory Method?
14. Give an example of a platform-specific product family.
15. Can Abstract Factory create unrelated products?

## Section D — Builder

16. What is complex object construction?
17. What is method chaining?
18. What is a Director?
19. Why should Builder validate required fields?
20. How does Builder differ from Factory?

## Section E — Prototype

21. What is cloning?
22. Explain shallow copy.
23. Explain deep copy.
24. Why might a file handle be unsuitable for ordinary deep copying?
25. Is JavaScript's prototype chain the Prototype design pattern?

## Section F — Singleton

26. What does Singleton guarantee?
27. What is global state?
28. Why can Singleton make testing difficult?
29. Why does thread safety matter?
30. Does a process-local Singleton create one instance across a distributed cluster?

## Section G — Engineering

31. How do Factory patterns support OCP?
32. How can Builder improve object validity?
33. What copying policy should Prototype define?
34. When is Singleton justified?
35. Why should design patterns not be applied mechanically?

---

# PART XVII — MASTERY TRACKER

# 19. Module 38 Progress Dashboard 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Factory Method | Not started | Understood | Implemented | Applied independently | Reviewed advanced creators | Mastered |
| Abstract Factory | Not started | Understood | Implemented | Created product families | Designed compatible families | Mastered |
| Builder | Not started | Understood | Implemented | Constructed complex objects | Designed robust construction APIs | Mastered |
| Prototype | Not started | Understood | Implemented | Handled nested copying | Designed ownership-aware cloning | Mastered |
| Singleton | Not started | Understood | Implemented | Addressed concurrency | Evaluated scope and alternatives | Mastered |
| Multi-language | Not started | Compared | Implemented two languages | Compared multiple models | Evaluated trade-offs | Mastered |
| Testing | Not started | Understood | Wrote tests | Tested creation contracts | Tested lifecycle and failure behaviour | Mastered |
| Professional Design | Not started | Observed | Documented decisions | Reviewed designs | Owned an architecture decision | Mastered |

### Evidence required

Maintain:

- Source code.
- Unit tests.
- Design diagrams.
- Object lifecycle notes.
- Ownership decisions.
- Git history.
- Pull requests.
- Code review reports.
- Design decision records.

Reading a pattern is not the same as demonstrating that you can use it correctly.

---

# 20. Module 38 Completion Criteria 🏆

## Technical completion

- [ ] Explain all five creational design patterns.
- [ ] Implement Factory Method.
- [ ] Distinguish Factory Method from simple factory functions.
- [ ] Implement Abstract Factory.
- [ ] Create compatible product families.
- [ ] Implement Builder.
- [ ] Explain method chaining.
- [ ] Implement a Director where justified.
- [ ] Explain Prototype.
- [ ] Demonstrate shallow and deep copying.
- [ ] Implement a cloning strategy.
- [ ] Explain Singleton and its limitations.
- [ ] Demonstrate thread-safety considerations.
- [ ] Compare implementations across languages.
- [ ] Explain object ownership and lifecycle.

## Professional completion

- [ ] Analyse object creation requirements.
- [ ] Select patterns based on actual problems.
- [ ] Explain why simpler alternatives were rejected.
- [ ] Design construction contracts.
- [ ] Write construction tests.
- [ ] Review ownership and resource handling.
- [ ] Document design decisions.
- [ ] Complete the internship assignment.
- [ ] Complete the advanced engineering challenge.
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
- Java Object Documentation — https://docs.oracle.com/en/java/javase/

### Python

- Python Documentation — https://docs.python.org/3/
- Python Copy Module — https://docs.python.org/3/library/copy.html

### C#

- Microsoft C# Documentation — https://learn.microsoft.com/en-us/dotnet/csharp/

### TypeScript

- TypeScript Documentation — https://www.typescriptlang.org/docs/

### Go

- Effective Go — https://go.dev/doc/effective_go
- Go Documentation — https://go.dev/doc/

### Rust

- Rust Book — https://doc.rust-lang.org/book/
- Rust Clone Trait — https://doc.rust-lang.org/std/clone/trait.Clone.html

---

# 22. Final Mental Model — Never Confuse These Five Again 🧠

Imagine you are running a manufacturing company.

You have five different problems.

| Problem | Your Solution |
|---|---|
| Which product should be manufactured? | Factory Method |
| Which compatible product family should be manufactured? | Abstract Factory |
| How should a complicated product be assembled? | Builder |
| Can an existing product be copied and customised? | Prototype |
| Should there be one controlled instance? | Singleton |

Visualise it:

```text
                 OBJECT CREATION FACTORY
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
     FACTORY            ABSTRACT             BUILDER
     METHOD              FACTORY                |
       |                   |                   |
       v                   v                   v
  SELECT PRODUCT      SELECT FAMILY       BUILD IN STEPS
       |                   |                   |
       +-------------------+-------------------+
                           |
             +-------------+-------------+
             |                           |
             v                           v
          PROTOTYPE                  SINGLETON
             |                           |
             v                           v
        COPY OBJECT                 CONTROL ONE
                                    INSTANCE
```

## Five golden rules 🏆

**Factory Method:** Delegate product creation to a specialised creator. 🏭

**Abstract Factory:** Create families of related products. 🏗️

**Builder:** Construct complex objects through controlled steps. 🧱

**Prototype:** Create new objects by copying existing prototypes. 🧬

**Singleton:** Control one shared instance within a defined scope. 👑

### The most important lesson

A good engineer does not ask:

"How many design patterns can I use in this application?" 😭

A good engineer asks:

"What object creation problem am I actually solving, and what is the simplest reliable design for it?" 🧠

Sometimes the answer is Factory Method.

Sometimes it is Builder.

Sometimes it is simply:

```python
student = Student()
```

And that is perfectly fine. 😂

---

# 23. Module Status and Next Module 🚀

| Item | Status |
|---|---|
| Conceptual curriculum | Documented |
| Factory Method | Covered |
| Abstract Factory | Covered |
| Builder | Covered |
| Prototype | Covered |
| Singleton | Covered |
| Multi-language comparison | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Testing framework | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## Next Module — Module 39: Structural Design Patterns 🧩

We will explore how objects and classes can be combined into larger, flexible structures.

The upcoming patterns are:

1. Adapter.
2. Bridge.
3. Composite.
4. Decorator.
5. Facade.
6. Flyweight.
7. Proxy.

We'll learn how to connect incompatible interfaces, simplify complicated subsystems, dynamically add behaviour, represent tree structures and control access to objects. 🚀

**Module 38 takeaway:** Creational patterns are not about creating more objects; they are about making object creation deliberate, controlled and maintainable. 🏭🧠
