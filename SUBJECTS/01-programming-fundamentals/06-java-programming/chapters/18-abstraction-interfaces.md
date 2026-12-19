
# Chapter 18 — Abstraction, Abstract Classes & Interfaces

### ☕ Java Programming Internship — Day 18

**Role:** Junior Java Developer Intern  
**Department:** Object-Oriented Software Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn how to define essential behavior, hide implementation details, design abstract classes and interfaces, and build flexible software architectures.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What is abstraction?
2. Why do we need abstraction?
3. Real-world examples of abstraction.
4. Abstraction vs encapsulation.
5. Abstract classes.
6. `abstract` keyword.
7. Abstract methods.
8. Concrete methods.
9. Rules of abstract classes.
10. Constructors in abstract classes.
11. Abstract classes and inheritance.
12. Interfaces.
13. `interface` keyword.
14. `implements` keyword.
15. Implementing multiple interfaces.
16. Multiple inheritance through interfaces.
17. Default methods.
18. Static methods in interfaces.
19. Private methods in interfaces.
20. Functional interface introduction.
21. Abstract class vs interface.
22. Practical payment gateway system.
23. Industry-level abstraction design.

---

# 🧸 2. First Understand Abstraction Through a Car

Imagine you are driving a car. 🚗

You have these controls:

| Control | What It Does |
|---|---|
| Steering | Changes direction |
| Accelerator | Increases speed |
| Brake | Reduces speed |
| Clutch | Helps control power transmission in manual cars |
| Gear | Selects transmission ratio |

You use these controls without needing to understand the entire internal engine mechanism.

The driver interacts with a simple interface.

The complicated implementation remains behind the scenes.

This is the basic idea of abstraction.

### Definition

Abstraction is an Object-Oriented Programming principle that hides unnecessary implementation details and exposes essential functionality to the user.

Simple language:

**Abstraction ka matlab hai user ko sirf zaroori functionality dikhana aur complicated internal implementation ko hide karna.**

### Another Example — ATM 🏧

Imagine you visit an ATM.

You select:

```text
Withdraw Money
```

You enter:

```text
₹5,000
```

The ATM handles several internal operations:

- Card verification.
- PIN validation.
- Account authentication.
- Balance checking.
- Transaction processing.
- Cash dispensing.

But you don't need to understand every internal operation to withdraw money.

You interact with a simple interface.

### Software Example

```java
payment.processPayment();
```

You request a payment operation.

You don't necessarily need to know the internal details of:

- Bank communication.
- Payment provider integration.
- Transaction validation.
- Network requests.
- Payment confirmation.

The implementation is handled internally.

---

# 🧠 3. Why Do We Need Abstraction?

Imagine a payment application.

It supports:

- UPI.
- Credit cards.
- Net banking.

Each payment method has complicated internal operations.

Without abstraction, the application might expose too many implementation details to every part of the system.

This creates unnecessary complexity.

Abstraction helps by:

1. Reducing complexity.
2. Hiding implementation details.
3. Defining clear contracts.
4. Improving maintainability.
5. Supporting extensibility.
6. Reducing dependency on concrete implementations.
7. Improving testability.
8. Supporting modular architecture.

### Engineering Example

Instead of writing code that depends directly on a particular payment provider:

```java
RazorpayPayment payment = new RazorpayPayment();

payment.process();
```

You could depend on a common abstraction:

```java
PaymentGateway payment = new RazorpayPayment();

payment.processPayment();
```

Now another implementation can also satisfy the same contract.

The application can work with different implementations through a common type.

---

# ⚖️ 4. Abstraction vs Encapsulation

You studied encapsulation in Chapter 15.

Let's distinguish them carefully.

### Encapsulation

Encapsulation combines data and related operations within a class while controlling access to internal state.

Example:

```java
class BankAccount {

    private double balance;

    public double getBalance() {

        return balance;

    }

}
```

The balance is protected through controlled access.

### Abstraction

Abstraction hides implementation details and exposes essential functionality.

Example:

```java
interface Payment {

    void processPayment();

}
```

The interface tells us what operation is available without defining the complete implementation.

### Comparison

| Encapsulation | Abstraction |
|---|---|
| Combines data and related behavior | Hides implementation complexity |
| Controls access to internal state | Exposes essential functionality |
| Commonly uses private fields and methods | Commonly uses abstract classes and interfaces |
| Focuses on data protection and controlled interaction | Focuses on essential behavior and design contracts |
| Answers: How is state controlled? | Answers: What functionality is exposed? |

### Memory Trick 🧠

```text
ENCAPSULATION
Protect internal state 🔐


ABSTRACTION
Hide implementation complexity 🎭
```

Both concepts work together in good object-oriented design.

---

# 🏗️ 5. What Is an Abstract Class?

Now imagine we have a general concept called Animal.

We know animals can:

- Eat.
- Sleep.
- Make sounds.

But different animals make different sounds.

Dog:

```text
Bark!
```

Cat:

```text
Meow!
```

Cow:

```text
Moo!
```

Can we create one general implementation of `sound()` that correctly represents every animal?

Not necessarily.

We need a general parent class that defines what an Animal is, while allowing specific subclasses to provide their own sound implementation.

Java provides abstract classes for this purpose.

### Definition

An abstract class is a class declared using the `abstract` keyword that cannot be instantiated directly and can contain abstract as well as concrete methods.

Simple language:

**Abstract class ek incomplete ya general blueprint hoti hai jiska direct object nahi bana sakte. Uske child classes usse extend karke required implementation provide kar sakte hain.**

### Syntax

```java
abstract class ClassName {

    // Fields

    // Constructors

    // Abstract methods

    // Concrete methods

}
```

### Example

```java
abstract class Animal {

    abstract void sound();

}
```

Here:

```java
abstract
```

Declares an abstract class.

And:

```java
abstract void sound();
```

Declares an abstract method.

### Can We Create Its Object?

No!

This is illegal:

```java
Animal animal = new Animal();
```

Compilation error!

Why?

Because Animal is abstract.

It is incomplete and cannot be instantiated directly.

---

# 🧩 6. What Is an Abstract Method?

### Definition

An abstract method is a method declared without an implementation in an abstract class or interface.

Example:

```java
abstract class Animal {

    abstract void sound();

}
```

Notice:

```java
abstract void sound();
```

There is no method body.

It ends with a semicolon.

### Concrete Method

A concrete method has an implementation.

Example:

```java
abstract class Animal {

    abstract void sound();

    void eat() {

        System.out.println("Animal eats food");

    }

}
```

Here:

```java
abstract void sound();
```

Abstract method.

```java
void eat() {

    System.out.println("Animal eats food");

}
```

Concrete method.

### Comparison

| Abstract Method | Concrete Method |
|---|---|
| No method body | Has method body |
| Declared using `abstract` in a class | Does not require `abstract` |
| Must be implemented by a concrete subclass unless already implemented | Can be inherited and used directly |
| Defines required behavior | Provides actual behavior |

---

# 🐶 7. Implementing an Abstract Class

Let's create an Animal hierarchy.

### Step 01 — Parent Class

```java
abstract class Animal {

    abstract void sound();

    void eat() {

        System.out.println("Animal eats food");

    }

}
```

### Step 02 — Dog Class

```java
class Dog extends Animal {

    @Override
    void sound() {

        System.out.println("Dog barks");

    }

}
```

### Step 03 — Cat Class

```java
class Cat extends Animal {

    @Override
    void sound() {

        System.out.println("Cat meows");

    }

}
```

### Step 04 — Main Class

```java
public class Main {

    public static void main(String[] args) {

        Animal dog = new Dog();

        dog.sound();

        dog.eat();

        Animal cat = new Cat();

        cat.sound();

        cat.eat();

    }

}
```

### Output

```text
Dog barks
Animal eats food
Cat meows
Animal eats food
```

### What Happened?

The abstract class defines:

```java
sound()
eat()
```

But their behavior is different.

`eat()` already has an implementation.

`sound()` requires a specialized implementation.

Dog and Cat provide their own `sound()` methods.

### Visual Explanation

```text
               Animal
             (Abstract)
                  |
          ┌───────┴───────┐
          |               |
         Dog             Cat
          |               |
       sound()          sound()
        Bark             Meow

       eat() is inherited
```

This is abstraction combined with inheritance and runtime polymorphism.

---

# ⚙️ 8. Important Rules of Abstract Classes

Remember these rules.

### Rule 01 — Abstract Class Cannot Be Instantiated

Incorrect:

```java
abstract class Animal {
}

Animal animal = new Animal();
```

Compilation error.

### Rule 02 — Abstract Class Can Have Constructors

Yes!

Example:

```java
abstract class Animal {

    String name;

    Animal(String name) {

        this.name = name;

    }

}
```

Although an abstract class cannot be instantiated directly, its constructor executes when a concrete subclass object is created.

### Rule 03 — Abstract Class Can Have Concrete Methods

Example:

```java
abstract class Animal {

    void eat() {

        System.out.println("Eating");

    }

}
```

Valid.

### Rule 04 — Abstract Class Can Have Abstract Methods

Example:

```java
abstract class Animal {

    abstract void sound();

}
```

Valid.

### Rule 05 — Abstract Class Can Have Fields

Example:

```java
abstract class Animal {

    String name;

    int age;

}
```

Valid.

### Rule 06 — Abstract Class Can Have Static Methods

Example:

```java
abstract class Animal {

    static void info() {

        System.out.println("Animals are living organisms");

    }

}
```

Valid.

### Rule 07 — Abstract Class Can Have Final Methods

Example:

```java
abstract class Animal {

    final void breathe() {

        System.out.println("Breathing");

    }

}
```

Valid.

The final method cannot be overridden by subclasses.

### Rule 08 — A Concrete Subclass Must Implement Inherited Abstract Methods

Example:

```java
abstract class Animal {

    abstract void sound();

}

class Dog extends Animal {

    @Override
    void sound() {

        System.out.println("Bark");

    }

}
```

Valid.

But:

```java
class Dog extends Animal {
}
```

Compilation error because Dog is concrete and has not implemented `sound()`.

### Rule 09 — An Abstract Subclass May Leave Methods Unimplemented

Example:

```java
abstract class Animal {

    abstract void sound();

}

abstract class Mammal extends Animal {

}
```

Valid.

Mammal remains abstract.

A concrete subclass must eventually implement the inherited abstract method.

---

# 🏗️ 9. Constructors in Abstract Classes

This is an important concept.

Some beginners think:

"Abstract classes cannot create objects, so why do they need constructors?"

Let's understand.

### Example

```java
abstract class Animal {

    String name;

    Animal(String name) {

        this.name = name;

        System.out.println("Animal constructor");

    }

    abstract void sound();

}

class Dog extends Animal {

    Dog(String name) {

        super(name);

        System.out.println("Dog constructor");

    }

    @Override
    void sound() {

        System.out.println("Dog barks");

    }

}

public class Main {

    public static void main(String[] args) {

        Dog dog = new Dog("Tommy");

        dog.sound();

    }

}
```

### Output

```text
Animal constructor
Dog constructor
Dog barks
```

### Explanation

We created:

```java
new Dog("Tommy");
```

Dog extends Animal.

Therefore:

```java
super(name);
```

Calls the Animal constructor.

The abstract parent class initializes the inherited state.

### Important

An abstract class constructor is executed as part of subclass object construction.

The abstract class itself is not directly instantiated.

---

# 🧬 10. Abstract Class Inheritance

Abstract classes can extend other abstract classes.

Example:

```java
abstract class Animal {

    abstract void sound();

}

abstract class Mammal extends Animal {

    abstract void walk();

}

class Dog extends Mammal {

    @Override
    void sound() {

        System.out.println("Dog barks");

    }

    @Override
    void walk() {

        System.out.println("Dog walks");

    }

}
```

Here:

```text
Animal
   |
Mammal
   |
  Dog
```

Animal declares `sound()`.

Mammal adds `walk()`.

Dog implements both.

### Main Program

```java
public class Main {

    public static void main(String[] args) {

        Dog dog = new Dog();

        dog.sound();

        dog.walk();

    }

}
```

Output:

```text
Dog barks
Dog walks
```

---

# 🎭 11. What Is an Interface?

Now we reach the second major abstraction mechanism.

Imagine a smartphone.

It supports multiple capabilities:

- Calling.
- Internet access.
- Camera.
- Bluetooth.
- GPS.

Different devices may implement these capabilities differently.

For example:

- Samsung phone.
- Google Pixel.
- OnePlus phone.

All may support a common capability such as taking pictures, but their internal implementations differ.

Java interfaces allow us to define common contracts that different classes can implement.

### Definition

An interface is a reference type in Java that defines a contract of methods and can also contain constants, default methods, static methods and private methods.

Simple language:

**Interface ek contract hai jo batata hai ki implementing class ko kaunsi functionality provide karni chahiye.**

### Syntax

```java
interface InterfaceName {

    void methodName();

}
```

Example:

```java
interface Vehicle {

    void start();

    void stop();

}
```

This interface defines two operations:

- `start()`
- `stop()`

It does not provide their ordinary implementation here.

---

# 🚗 12. Implementing an Interface

Java uses the `implements` keyword.

### Syntax

```java
class ClassName implements InterfaceName {

    // Implement interface methods

}
```

Example:

```java
interface Vehicle {

    void start();

    void stop();

}

class Car implements Vehicle {

    @Override
    public void start() {

        System.out.println("Car started");

    }

    @Override
    public void stop() {

        System.out.println("Car stopped");

    }

}
```

### Main Program

```java
public class Main {

    public static void main(String[] args) {

        Car car = new Car();

        car.start();

        car.stop();

    }

}
```

Output:

```text
Car started
Car stopped
```

### What Happened?

Interface:

```java
Vehicle
```

Defines a contract.

Class:

```java
Car
```

Implements that contract.

Car provides the required method implementations.

---

# ⚠️ 13. Important Interface Rules

These rules are essential.

### Rule 01 — Interfaces Cannot Be Instantiated Directly

Incorrect:

```java
Vehicle vehicle = new Vehicle();
```

Compilation error.

### Rule 02 — A Class Implements an Interface

```java
class Car implements Vehicle {
}
```

### Rule 03 — Ordinary Abstract Interface Methods Are Public and Abstract by Default

Example:

```java
interface Vehicle {

    void start();

}
```

This is effectively:

```java
public abstract void start();
```

Therefore, an implementing class must provide a public implementation.

Correct:

```java
class Car implements Vehicle {

    @Override
    public void start() {

        System.out.println("Started");

    }

}
```

Incorrect:

```java
class Car implements Vehicle {

    @Override
    private void start() {

        System.out.println("Started");

    }

}
```

Compilation error because the implementation cannot reduce the method's public accessibility.

### Rule 04 — Interface Fields Are Constants

Fields declared in an interface are implicitly:

```java
public static final
```

Example:

```java
interface Config {

    int MAX_USERS = 100;

}
```

This is effectively:

```java
public static final int MAX_USERS = 100;
```

You cannot change this constant through an implementing object.

### Rule 05 — Interfaces Cannot Have Ordinary Instance Fields

They can declare constants, but not normal per-object instance fields.

### Rule 06 — Interfaces Can Extend Other Interfaces

Example:

```java
interface Animal {

    void eat();

}

interface Pet extends Animal {

    void play();

}
```

Pet inherits the contract of Animal.

### Rule 07 — A Class Can Implement Multiple Interfaces

Example:

```java
class SmartPhone implements Camera, MusicPlayer {
}
```

This is one of the most important features of Java interfaces.

---

# 🔗 14. Multiple Inheritance Through Interfaces

Remember Chapter 16?

We studied that Java does not support multiple inheritance through classes.

But Java allows a class to implement multiple interfaces.

### Example

```java
interface Camera {

    void takePhoto();

}

interface MusicPlayer {

    void playMusic();

}

class SmartPhone implements Camera, MusicPlayer {

    @Override
    public void takePhoto() {

        System.out.println("Photo captured");

    }

    @Override
    public void playMusic() {

        System.out.println("Music playing");

    }

}

public class Main {

    public static void main(String[] args) {

        SmartPhone phone = new SmartPhone();

        phone.takePhoto();

        phone.playMusic();

    }

}
```

### Output

```text
Photo captured
Music playing
```

### Visual Explanation

```text
        Camera       MusicPlayer
           \             /
            \           /
             \         /
              SmartPhone
```

SmartPhone implements both contracts.

### Why Is This Useful?

A class can support multiple independent capabilities without inheriting implementation from multiple parent classes.

For example:

```text
SmartPhone
  |
  ├── Camera
  ├── MusicPlayer
  ├── GPS
  └── Bluetooth
```

This is interface-based multiple inheritance of type.

---

# ⚙️ 15. Default Methods in Interfaces

Now comes an interesting feature.

Earlier, interface methods were commonly abstract methods.

But what happens when we want to add a method to an existing interface without forcing every existing implementing class to immediately implement it?

Java provides default methods.

### Definition

A default method is an interface method with an implementation, declared using the `default` keyword.

Default methods became available in Java 8.

### Example

```java
interface Vehicle {

    void start();

    default void horn() {

        System.out.println("Vehicle horn");

    }

}
```

Now:

```java
class Car implements Vehicle {

    @Override
    public void start() {

        System.out.println("Car started");

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Car car = new Car();

        car.start();

        car.horn();

    }

}
```

Output:

```text
Car started
Vehicle horn
```

### What Happened?

Car implemented:

```java
start()
```

But it did not need to implement:

```java
horn()
```

Because the interface already provided a default implementation.

### Can a Class Override a Default Method?

Yes!

Example:

```java
class Car implements Vehicle {

    @Override
    public void start() {

        System.out.println("Car started");

    }

    @Override
    public void horn() {

        System.out.println("Car horn");

    }

}
```

Now Car provides its own horn implementation.

---

# ⚔️ 16. Default Method Conflict

What happens when a class implements two interfaces that provide the same default method signature?

Example:

```java
interface Camera {

    default void start() {

        System.out.println("Camera starts");

    }

}

interface MusicPlayer {

    default void start() {

        System.out.println("Music starts");

    }

}
```

Now:

```java
class SmartPhone implements Camera, MusicPlayer {
}
```

This causes a compilation error because Java cannot choose between the conflicting inherited default implementations.

### Solution

The class must override the method.

```java
class SmartPhone implements Camera, MusicPlayer {

    @Override
    public void start() {

        System.out.println("SmartPhone starts");

    }

}
```

Now the conflict is resolved.

### Can We Explicitly Call One Interface's Default Method?

Yes!

```java
class SmartPhone implements Camera, MusicPlayer {

    @Override
    public void start() {

        Camera.super.start();

    }

}
```

This calls Camera's default implementation.

Alternatively:

```java
MusicPlayer.super.start();
```

### Important

If an applicable superclass method already provides the implementation, it generally takes precedence over an interface default method.

The class still needs to resolve conflicts between unrelated interfaces when applicable.

---

# ⚡ 17. Static Methods in Interfaces

Interfaces can also contain static methods.

### Definition

A static interface method belongs to the interface itself and is called using the interface name.

Example:

```java
interface Calculator {

    static int add(int a, int b) {

        return a + b;

    }

}
```

Usage:

```java
public class Main {

    public static void main(String[] args) {

        System.out.println(
            Calculator.add(10, 20)
        );

    }

}
```

Output:

```text
30
```

### Important

Call the static method using the interface name:

```java
Calculator.add(10, 20);
```

A class implementing Calculator does not inherit the interface's static method as an instance method.

---

# 🔐 18. Private Methods in Interfaces

Java 9 introduced private methods in interfaces.

Why?

Imagine an interface contains multiple default methods that need the same internal helper logic.

Instead of duplicating code, the interface can define a private helper method.

### Example

```java
interface Vehicle {

    default void start() {

        checkSystem();

        System.out.println("Vehicle started");

    }

    default void restart() {

        checkSystem();

        System.out.println("Vehicle restarted");

    }

    private void checkSystem() {

        System.out.println("System check complete");

    }

}
```

### Main Program

```java
class Car implements Vehicle {
}

public class Main {

    public static void main(String[] args) {

        Car car = new Car();

        car.start();

        car.restart();

    }

}
```

Output:

```text
System check complete
Vehicle started
System check complete
Vehicle restarted
```

### Important

Private interface methods:

- Cannot be accessed directly by implementing classes.
- Can be used internally by methods of the interface.
- Help avoid duplicated implementation logic.

They are not part of the public contract.

---

# 🧠 19. Abstract Class vs Interface

This is one of the most important AKTU and interview questions.

Let's compare them carefully.

| Abstract Class | Interface |
|---|---|
| Declared using `abstract class` | Declared using `interface` |
| A class extends it | A class implements it |
| Can have instance fields | Can have constants, not ordinary instance fields |
| Can have constructors | Cannot have constructors |
| Can have abstract methods | Can have abstract methods |
| Can have concrete methods | Can have default, static and private methods |
| Can have different access levels for members | Ordinary abstract methods are public |
| A class can extend only one class | A class can implement multiple interfaces |
| Can maintain instance state | Does not maintain ordinary per-object instance state |
| Useful for closely related classes sharing state and implementation | Useful for defining capabilities and contracts |

### Example of Abstract Class

```java
abstract class Animal {

    String name;

    Animal(String name) {

        this.name = name;

    }

    abstract void sound();

    void sleep() {

        System.out.println("Sleeping");

    }

}
```

### Example of Interface

```java
interface Flyable {

    void fly();

}
```

### When Should You Use an Abstract Class?

Use an abstract class when:

- Classes share common state.
- Classes need common constructors.
- Classes share substantial implementation.
- You want a common base type with some required behavior.

### When Should You Use an Interface?

Use an interface when:

- Different classes should support the same capability.
- You want a common contract.
- Implementations may be unrelated.
- A class needs to implement multiple capabilities.
- You want flexible dependency design.

### Memory Trick

```text
ABSTRACT CLASS
Common identity + shared state + shared implementation


INTERFACE
Common capability + behavioral contract
```

---

# 🧩 20. Can an Abstract Class Implement an Interface?

Yes!

An abstract class can implement an interface without implementing every abstract method.

Example:

```java
interface Flyable {

    void fly();

}

abstract class Bird implements Flyable {

    abstract void eat();

}
```

This is valid.

Bird is abstract, so it can leave `fly()` unimplemented.

A concrete subclass must eventually implement all inherited abstract methods.

Example:

```java
class Eagle extends Bird {

    @Override
    public void fly() {

        System.out.println("Eagle flies");

    }

    @Override
    void eat() {

        System.out.println("Eagle eats");

    }

}
```

### Main Program

```java
public class Main {

    public static void main(String[] args) {

        Eagle eagle = new Eagle();

        eagle.fly();

        eagle.eat();

    }

}
```

Output:

```text
Eagle flies
Eagle eats
```

---

# 🔗 21. Can an Interface Extend Multiple Interfaces?

Yes!

This is another important feature.

Example:

```java
interface Camera {

    void takePhoto();

}

interface MusicPlayer {

    void playMusic();

}

interface SmartDevice extends Camera, MusicPlayer {

    void connectInternet();

}
```

Now:

```java
class SmartPhone implements SmartDevice {

    @Override
    public void takePhoto() {

        System.out.println("Photo captured");

    }

    @Override
    public void playMusic() {

        System.out.println("Music playing");

    }

    @Override
    public void connectInternet() {

        System.out.println("Internet connected");

    }

}
```

### Visual Explanation

```text
       Camera       MusicPlayer
          \             /
           \           /
            SmartDevice
                 |
                 |
             SmartPhone
```

Interfaces can extend multiple interfaces.

Classes can implement multiple interfaces.

But classes cannot extend multiple classes.

---

# 🎯 22. Functional Interface — Introduction

You will study Lambda Expressions deeply in Chapter 26.

But let's understand the basic concept now.

### Definition

A functional interface is an interface that has exactly one abstract method.

It may still contain default, static and private methods.

Example:

```java
@FunctionalInterface
interface Greeting {

    void sayHello();

}
```

This is a functional interface.

### Implementation Using a Class

```java
class EnglishGreeting implements Greeting {

    @Override
    public void sayHello() {

        System.out.println("Hello!");

    }

}
```

### Usage

```java
public class Main {

    public static void main(String[] args) {

        Greeting greeting = new EnglishGreeting();

        greeting.sayHello();

    }

}
```

Output:

```text
Hello!
```

### Why Is It Called Functional?

Because it represents a single abstract operation that can be implemented using a lambda expression.

Example:

```java
Greeting greeting = () -> System.out.println("Hello!");
```

Now:

```java
greeting.sayHello();
```

Output:

```text
Hello!
```

We will study lambda expressions properly in Chapter 26.

### Important

The `@FunctionalInterface` annotation asks the compiler to verify that the interface satisfies functional-interface requirements.

---

# 🧪 23. Practical Internship Lab — Payment Gateway Architecture

Now your senior developer gives you a task.

The company wants to build a payment application.

It supports:

- UPI.
- Credit Card.
- Net Banking.

But the application should not depend heavily on the internal implementation of each provider.

We need abstraction.

### Step 01 — Create an Interface

```java
interface PaymentGateway {

    void processPayment(double amount);

    void refundPayment(double amount);

}
```

This defines the payment contract.

### Step 02 — Create UPI Implementation

```java
class UpiGateway implements PaymentGateway {

    @Override
    public void processPayment(double amount) {

        System.out.println(
            "UPI payment processed: ₹" + amount
        );

    }

    @Override
    public void refundPayment(double amount) {

        System.out.println(
            "UPI refund processed: ₹" + amount
        );

    }

}
```

### Step 03 — Create Card Implementation

```java
class CardGateway implements PaymentGateway {

    @Override
    public void processPayment(double amount) {

        System.out.println(
            "Card payment processed: ₹" + amount
        );

    }

    @Override
    public void refundPayment(double amount) {

        System.out.println(
            "Card refund processed: ₹" + amount
        );

    }

}
```

### Step 04 — Create Net Banking Implementation

```java
class NetBankingGateway implements PaymentGateway {

    @Override
    public void processPayment(double amount) {

        System.out.println(
            "Net banking payment processed: ₹" + amount
        );

    }

    @Override
    public void refundPayment(double amount) {

        System.out.println(
            "Net banking refund processed: ₹" + amount
        );

    }

}
```

### Step 05 — Create Payment Service

```java
class PaymentService {

    private final PaymentGateway gateway;

    PaymentService(PaymentGateway gateway) {

        this.gateway = gateway;

    }

    void makePayment(double amount) {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Invalid payment amount"
            );

        }

        gateway.processPayment(amount);

    }

    void refund(double amount) {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Invalid refund amount"
            );

        }

        gateway.refundPayment(amount);

    }

}
```

### Step 06 — Main Program

```java
public class Main {

    public static void main(String[] args) {

        PaymentGateway upi = new UpiGateway();

        PaymentService service = new PaymentService(upi);

        service.makePayment(1000);

        service.refund(500);

        System.out.println();

        PaymentGateway card = new CardGateway();

        PaymentService cardService =
            new PaymentService(card);

        cardService.makePayment(2500);

    }

}
```

### Output

```text
UPI payment processed: ₹1000.0
UPI refund processed: ₹500.0

Card payment processed: ₹2500.0
```

### What Did We Achieve?

Our PaymentService depends on:

```java
PaymentGateway
```

Not directly on:

```java
UpiGateway
```

or:

```java
CardGateway
```

We can change the implementation without rewriting the PaymentService.

This is a practical application of abstraction and dependency inversion.

---

# 🧠 24. Understanding Dependency Inversion

This is an important software engineering concept.

Consider:

```java
class PaymentService {

    private UpiGateway gateway;

}
```

Here PaymentService directly depends on UpiGateway.

This creates tighter coupling.

Now consider:

```java
class PaymentService {

    private PaymentGateway gateway;

}
```

The service depends on an abstraction.

Different implementations can be supplied.

### Visual Comparison

Without abstraction:

```text
PaymentService
      |
      ▼
  UpiGateway
```

With abstraction:

```text
          PaymentService
                 |
                 ▼
          PaymentGateway
                 ▲
          ┌──────┼──────┐
          |      |      |
         UPI    Card   NetBanking
```

### Benefits

- Lower coupling.
- Easier testing.
- Easier replacement of implementations.
- Better extensibility.
- More flexible architecture.

### Important

This is a simplified example of the Dependency Inversion Principle.

The principle is part of SOLID design.

---

# 🧪 25. Testing Abstraction Through a Mock Implementation

One of the biggest advantages of abstraction is testability.

Imagine you want to test PaymentService without connecting to a real payment provider.

Create a fake implementation.

```java
class FakePaymentGateway implements PaymentGateway {

    boolean paymentProcessed = false;

    @Override
    public void processPayment(double amount) {

        paymentProcessed = true;

    }

    @Override
    public void refundPayment(double amount) {

        System.out.println("Fake refund");

    }

}
```

Now:

```java
public class Main {

    public static void main(String[] args) {

        FakePaymentGateway fake =
            new FakePaymentGateway();

        PaymentService service =
            new PaymentService(fake);

        service.makePayment(1000);

        System.out.println(fake.paymentProcessed);

    }

}
```

Output:

```text
true
```

### What Happened?

We tested PaymentService without using an actual payment provider.

This is an important testing technique.

In real projects, mocking frameworks such as Mockito can help create test doubles.

---

# 🏢 26. Industry Reality Check — Hypothetical Production Incident

## Scenario: A Payment Company Wants to Add a New Payment Provider

Imagine an application initially supports UPI and Card payments.

The company later wants to support Net Banking.

The original code contains direct dependencies:

```java
class PaymentService {

    private UpiGateway gateway = new UpiGateway();

}
```

Now the service is tightly coupled to one implementation.

### Step 01 — Identify the Problem

Changing payment providers requires modifying PaymentService.

### Step 02 — Root Cause

The service depends directly on a concrete implementation.

### Step 03 — Introduce Abstraction

```java
interface PaymentGateway {

    void processPayment(double amount);

}
```

### Step 04 — Inject an Implementation

```java
class PaymentService {

    private final PaymentGateway gateway;

    PaymentService(PaymentGateway gateway) {

        this.gateway = gateway;

    }

}
```

### Step 05 — Add New Implementations

```java
class NetBankingGateway implements PaymentGateway {

    @Override
    public void processPayment(double amount) {

        System.out.println("Net Banking payment");

    }

}
```

### Step 06 — Test

Test the service using:

- UPI implementation.
- Card implementation.
- Net Banking implementation.
- Fake test implementation.

### Step 07 — Trade-Offs

Abstraction introduces additional types and interfaces.

For a tiny application, this may be unnecessary complexity.

For a growing system with interchangeable implementations, the flexibility can be valuable.

### Career Connection

Understanding abstraction is important for:

- Java backend development.
- Spring Boot dependency injection.
- Android architecture.
- Repository patterns.
- Database abstraction.
- Payment integrations.
- Open-source systems engineering.

---

# ⚠️ 27. Common Beginner Mistakes

### Mistake 01 — Creating an Abstract Class Object

Incorrect:

```java
abstract class Animal {
}

Animal animal = new Animal();
```

Abstract classes cannot be instantiated directly.

### Mistake 02 — Forgetting to Implement Abstract Methods

Incorrect:

```java
abstract class Animal {

    abstract void sound();

}

class Dog extends Animal {
}
```

Dog must either implement the method or also be declared abstract.

### Mistake 03 — Forgetting `public` in Interface Implementations

Interface method:

```java
interface Vehicle {

    void start();

}
```

Incorrect:

```java
class Car implements Vehicle {

    void start() {
    }

}
```

This attempts weaker package-private access.

Correct:

```java
class Car implements Vehicle {

    @Override
    public void start() {
    }

}
```

### Mistake 04 — Trying to Instantiate an Interface

Incorrect:

```java
Vehicle vehicle = new Vehicle();
```

Interfaces cannot be instantiated directly.

### Mistake 05 — Thinking Interfaces Can Have Ordinary Instance Fields

They cannot.

Interface fields are implicitly public, static and final.

### Mistake 06 — Thinking Interfaces Cannot Have Method Implementations

Modern Java interfaces can have:

- Default methods.
- Static methods.
- Private methods.

### Mistake 07 — Confusing `extends` and `implements`

Class inheritance:

```java
class Dog extends Animal {
}
```

Interface implementation:

```java
class Car implements Vehicle {
}
```

Interface inheritance:

```java
interface SmartDevice extends Camera {
}
```

### Mistake 08 — Thinking an Abstract Class Must Contain Abstract Methods

Incorrect assumption!

An abstract class can have zero abstract methods.

Example:

```java
abstract class Animal {

    void eat() {

        System.out.println("Eating");

    }

}
```

This is valid.

### Mistake 09 — Thinking Every Interface Must Contain Abstract Methods

An interface can contain default and static methods, and it may contain no abstract methods.

### Mistake 10 — Using Abstraction Without a Clear Purpose

Do not create interfaces for every single class automatically.

An abstraction should represent a meaningful contract.

---

# 🧰 28. Professional Coding Practices

1. Use abstract classes when related classes share state and implementation.
2. Use interfaces to represent capabilities and contracts.
3. Depend on abstractions where it improves flexibility.
4. Keep interfaces focused.
5. Avoid unnecessarily large interfaces.
6. Implement only meaningful capabilities.
7. Use `@Override` for overridden and implemented methods.
8. Prefer constructor injection for required dependencies.
9. Use fake implementations or mocks for testing.
10. Avoid exposing implementation details unnecessarily.
11. Document important contracts and method behavior.
12. Avoid creating abstractions that add complexity without practical benefit.

### Senior Engineer's Rule

Before creating an interface, ask:

"What contract am I trying to define?"

Before creating an abstract class, ask:

"What common state or implementation should related subclasses share?"

These questions help you choose the correct design.

---

# 🎓 29. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define abstraction.
2. What is an abstract class?
3. What is an abstract method?
4. What is a concrete method?
5. Can an abstract class be instantiated?
6. Can an abstract class have a constructor?
7. What is an interface?
8. What is the `implements` keyword?
9. What is the `extends` keyword?
10. What is a default method?
11. What is a static method in an interface?
12. What is a functional interface?
13. Can a class implement multiple interfaces?
14. Can an interface extend multiple interfaces?
15. What is dependency inversion?
16. Differentiate abstraction and encapsulation.

## Important 5-Mark Questions

1. Explain abstraction with a suitable example.
2. Explain abstract classes.
3. Explain abstract methods and concrete methods.
4. Explain the rules of abstract classes.
5. Explain constructors in abstract classes.
6. Explain interfaces with an example.
7. Explain multiple inheritance through interfaces.
8. Explain default methods in interfaces.
9. Explain static methods in interfaces.
10. Explain private methods in interfaces.
11. Differentiate abstract classes and interfaces.
12. Explain functional interfaces.
13. Explain the role of abstraction in software design.

## Important 10-Mark Questions

1. Explain abstraction and its advantages with a Java program.
2. Explain abstract classes and abstract methods with examples.
3. Explain interfaces and their implementation with a Java program.
4. Differentiate between abstract classes and interfaces.
5. Explain multiple inheritance through interfaces with an example.
6. Explain default, static and private methods in interfaces.
7. Explain constructors in abstract classes.
8. Design a payment processing system using abstraction.
9. Explain how abstraction reduces coupling.
10. Explain dependency inversion using an appropriate Java example.

### AKTU Answer-Writing Strategy

For a 10-mark abstraction question:

1. Definition.
2. Explanation.
3. Real-world example.
4. Abstract class.
5. Interface.
6. Diagram.
7. Java program.
8. Output.
9. Advantages.

For abstract class vs interface:

1. Definition of both.
2. Syntax.
3. Comparison table.
4. Examples.
5. Use cases.

For multiple inheritance through interfaces:

1. Explain Java's class inheritance limitation.
2. Define interfaces.
3. Draw the diagram.
4. Write the Java program.
5. Show output.

---

# 🧪 30. Internship Assignments

Your senior developer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Shape Calculator

Create an abstract class:

```java
abstract class Shape {
}
```

Add:

```java
abstract double calculateArea();
```

Create:

- Circle.
- Rectangle.
- Triangle.

Each class must implement `calculateArea()`.

Requirements:

1. Use abstract class.
2. Use abstract method.
3. Use constructors.
4. Use overriding.
5. Display calculated areas.

Skills tested:

- Abstraction.
- Abstract classes.
- Method overriding.
- Constructors.

## 🟡 Assignment 02 — Intermediate

### Task: Smart Device System

Create interfaces:

```text
Camera
MusicPlayer
GPS
```

Methods:

Camera:
- `takePhoto()`

MusicPlayer:
- `playMusic()`

GPS:
- `getLocation()`

Create:

```java
class SmartPhone implements Camera, MusicPlayer, GPS
```

Requirements:

1. Implement all interfaces.
2. Add one default method.
3. Add one static interface method.
4. Create a SmartPhone object.
5. Test every operation.

Skills tested:

- Interfaces.
- Multiple interface implementation.
- Default methods.
- Static methods.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Extensible Payment Gateway

Create:

```java
interface PaymentGateway
```

Methods:

- `processPayment()`
- `refundPayment()`

Implement:

- UPI.
- Card.
- Net Banking.
- Wallet.

Create a PaymentService that accepts a PaymentGateway through its constructor.

Requirements:

1. Depend on the interface, not a concrete gateway.
2. Validate payment amounts.
3. Use polymorphism.
4. Implement fake payment providers for testing.
5. Test every payment implementation.
6. Add appropriate exception handling.
7. Explain the benefits of dependency inversion.
8. Explain when an abstract class would be more appropriate.
9. Explain whether the interface should contain default methods.

Skills tested:

- Abstraction.
- Interfaces.
- Polymorphism.
- Dependency injection.
- Dependency inversion.
- Software architecture.
- Testing.

---

# 🧠 31. Final Knowledge Check

Answer these without looking at the notes.

1. What is abstraction?
2. Why do we need abstraction?
3. What is the difference between abstraction and encapsulation?
4. What is an abstract class?
5. What is an abstract method?
6. What is a concrete method?
7. Can we instantiate an abstract class?
8. Can an abstract class have constructors?
9. Can an abstract class have static methods?
10. Can an abstract class have zero abstract methods?
11. What is an interface?
12. What is the `implements` keyword?
13. What is the difference between `extends` and `implements`?
14. Can a class implement multiple interfaces?
15. Can an interface extend multiple interfaces?
16. What are interface fields?
17. What is a default method?
18. What is a static interface method?
19. What is a private interface method?
20. What is a functional interface?
21. What is the difference between an abstract class and an interface?
22. What is multiple inheritance through interfaces?
23. What is dependency inversion?
24. Why should services depend on abstractions?
25. What is constructor injection?
26. How can abstraction improve testability?

---

# 🏁 32. Internship Day 18 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Abstraction | Hide implementation complexity |
| Encapsulation vs Abstraction | Explain the difference |
| Abstract Class | Create general base classes |
| Abstract Method | Define required behavior |
| Concrete Method | Provide shared implementation |
| Abstract Constructors | Initialize subclass state |
| Abstract Inheritance | Build abstract class hierarchies |
| Interface | Define behavioral contracts |
| `implements` | Implement interfaces |
| Multiple Interfaces | Support multiple capabilities |
| Default Methods | Provide reusable interface behavior |
| Static Methods | Define interface-level utilities |
| Private Methods | Reuse internal interface logic |
| Functional Interface | Understand one abstract operation |
| Dependency Inversion | Depend on abstractions |
| Constructor Injection | Supply required dependencies |
| Testing | Use fake implementations |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned two important abstraction mechanisms.

### 🏗️ Abstract Class

```java
abstract class Animal {

    abstract void sound();

}
```

Defines a common base with required behavior.

### 🔗 Interface

```java
interface Flyable {

    void fly();

}
```

Defines a capability or contract.

### 🧬 Implementation

```java
class Bird implements Flyable {

    @Override
    public void fly() {

        System.out.println("Bird flies");

    }

}
```

Provides the actual implementation.

### 🎯 Dependency Injection

```java
PaymentService(PaymentGateway gateway) {

    this.gateway = gateway;

}
```

Allows a dependency to be supplied through an abstraction.

---

## 🧠 The Engineering Mindset

A beginner thinks:

"How do I write the payment code?"

A programmer thinks:

"Can I use an abstract class or interface?"

An engineer thinks:

"What contract should the rest of the application depend on, and how can implementations be replaced without rewriting the consumers?"

**Abstraction is not about hiding code just for the sake of hiding it. It is about reducing complexity and creating clear boundaries between software components.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 19 — Final Keyword, Object Class, Nested & Inner Classes

Imagine you are developing a banking application.

Some things should never change:

- Account ID.
- Security configuration.
- Certain business rules.

Some objects should be protected from modification.

Java provides the `final` keyword for this.

We will also learn about the most fundamental class in Java:

`Object`

And then explore:

- `final` variables.
- `final` methods.
- `final` classes.
- Object class methods.
- `toString()`.
- `equals()`.
- `hashCode()`.
- `getClass()`.
- Nested classes.
- Static nested classes.
- Inner classes.
- Local classes.
- Anonymous classes.

**Next day, we will teach Java how to lock important things, inspect objects and create classes inside other classes!** 😂🔐
