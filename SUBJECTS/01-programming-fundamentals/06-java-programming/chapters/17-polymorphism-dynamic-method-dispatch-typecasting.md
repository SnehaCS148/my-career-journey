
# Chapter 17 — Polymorphism, Dynamic Method Dispatch & Type Casting

### ☕ Java Programming Internship — Day 17

**Role:** Junior Java Developer Intern  
**Department:** Object-Oriented Software Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Understand how one interface or reference can work with multiple object types, how Java selects methods at runtime, and how reference type conversion works.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What is polymorphism?
2. Why do we need polymorphism?
3. Types of polymorphism in Java.
4. Compile-time polymorphism.
5. Runtime polymorphism.
6. Method overloading.
7. Method overriding.
8. Static binding and dynamic binding.
9. Dynamic method dispatch.
10. Reference type vs actual object type.
11. Upcasting.
12. Downcasting.
13. `instanceof` operator.
14. Pattern matching with `instanceof`.
15. Covariant return types.
16. Overriding vs hiding.
17. Polymorphism using arrays and methods.
18. Practical payment processing system.
19. Industry-level polymorphic design.

---

# 🧸 2. First Understand Polymorphism Through a Funny Example

Imagine your school has three students:

- Aman.
- Rahul.
- Sneha.

Teacher says:

**"SPEAK!"** 🎤

Now what happens?

Aman:

```text
Hello!
```

Rahul:

```text
Good Morning!
```

Sneha:

```text
Namaste!
```

Same instruction.

Different responses.

This is the basic intuition behind polymorphism.

### Definition

Polymorphism is an OOP concept that allows a common interface or reference to represent different object types and enables different implementations of the same operation.

Simple language:

**Polymorphism ka matlab hai ek common method ya reference ke through different objects se different behavior perform karwana.**

### Word Meaning

The word Polymorphism comes from:

- Poly = Many.
- Morph = Forms.

Therefore:

**Polymorphism = Many Forms.**

### Java Example

```java
class Animal {

    void sound() {

        System.out.println("Animal makes sound");

    }

}

class Dog extends Animal {

    @Override
    void sound() {

        System.out.println("Dog barks");

    }

}

class Cat extends Animal {

    @Override
    void sound() {

        System.out.println("Cat meows");

    }

}
```

Now:

```java
public class Main {

    public static void main(String[] args) {

        Animal animal;

        animal = new Dog();

        animal.sound();

        animal = new Cat();

        animal.sound();

    }

}
```

Output:

```text
Dog barks
Cat meows
```

One reference:

```java
Animal animal;
```

Two different objects:

```java
new Dog();

new Cat();
```

Different behavior:

```text
Dog barks
Cat meows
```

Congratulations! You just saw runtime polymorphism. 🎉

---

# 🧠 3. Why Do We Need Polymorphism?

Imagine you are building a payment application.

It supports:

- UPI payment.
- Credit card payment.
- Net banking payment.

Without polymorphism, you might write:

```java
if (paymentType.equals("UPI")) {

    // UPI logic

}

else if (paymentType.equals("CARD")) {

    // Card logic

}

else if (paymentType.equals("NETBANKING")) {

    // Net banking logic

}
```

As the application grows, conditional logic becomes difficult to maintain.

Imagine adding:

- Wallet payment.
- International payment.
- Gift card payment.
- New payment providers.

Your code becomes a giant `if-else` monster. 👹

Polymorphism allows us to design a common operation:

```java
payment.processPayment();
```

Different payment objects provide their own implementation.

### Benefits

1. Code flexibility.
2. Reusability.
3. Easier extensibility.
4. Reduced unnecessary conditional logic.
5. Better maintainability.
6. Cleaner architecture.
7. Easier testing.

### Engineering Principle

Program against suitable abstractions rather than unnecessarily depending on specific implementations.

This principle is widely used in professional Java applications.

---

# 🧬 4. Types of Polymorphism in Java

In introductory Java courses, polymorphism is commonly divided into two categories:

1. Compile-time polymorphism.
2. Runtime polymorphism.

```text
             POLYMORPHISM
                   |
          ┌────────┴────────┐
          |                 |
       Compile-Time      Runtime
       Polymorphism     Polymorphism
          |                 |
      Overloading        Overriding
```

Let's understand both.

---

# 🟢 5. Compile-Time Polymorphism

### Definition

Compile-time polymorphism occurs when the compiler determines which overloaded method to invoke during compilation.

It is commonly achieved through **method overloading**.

Simple language:

Ek method ka naam same ho sakta hai, lekin parameters different ho sakte hain.

Java compiler arguments ke according suitable method select karta hai.

### Example

Imagine a calculator.

You want to add:

- Two integers.
- Three integers.
- Two decimal numbers.

Instead of creating three completely different method names, we can overload `add()`.

```java
class Calculator {

    int add(int a, int b) {

        return a + b;

    }

    int add(int a, int b, int c) {

        return a + b + c;

    }

    double add(double a, double b) {

        return a + b;

    }

}
```

### Main Program

```java
public class Main {

    public static void main(String[] args) {

        Calculator calculator = new Calculator();

        System.out.println(calculator.add(10, 20));

        System.out.println(calculator.add(10, 20, 30));

        System.out.println(calculator.add(10.5, 20.5));

    }

}
```

### Output

```text
30
60
31.0
```

### Dry Run

First call:

```java
calculator.add(10, 20);
```

Arguments:

```text
int, int
```

Compiler selects:

```java
int add(int a, int b)
```

Second call:

```java
calculator.add(10, 20, 30);
```

Arguments:

```text
int, int, int
```

Compiler selects:

```java
int add(int a, int b, int c)
```

Third call:

```java
calculator.add(10.5, 20.5);
```

Arguments:

```text
double, double
```

Compiler selects:

```java
double add(double a, double b)
```

### Important

The compiler uses the method name, argument count, argument types and applicable conversion rules to resolve an overloaded call.

---

# 🧩 6. Rules of Method Overloading

Remember these rules.

### Rule 1 — Method Name Must Be Same

```java
void display() {
}

void display(int age) {
}
```

Valid.

### Rule 2 — Parameters Must Differ

They can differ by:

- Number of parameters.
- Parameter types.
- Parameter order.

Example:

```java
void show(int a, String b) {
}

void show(String a, int b) {
}
```

Valid overloading.

### Rule 3 — Return Type Alone Cannot Differentiate Overloaded Methods

Incorrect:

```java
int add(int a, int b) {
    return a + b;
}

double add(int a, int b) {
    return a + b;
}
```

Compilation error.

Why?

Both methods have the same name and parameter list.

Changing only the return type does not create a valid overload.

### Rule 4 — Access Modifiers Can Differ

Example:

```java
public void display() {
}

private void display(int age) {
}
```

This is valid overloading.

### Rule 5 — Static and Instance Methods Can Be Overloaded

Example:

```java
class Calculator {

    static void add(int a, int b) {
        System.out.println(a + b);
    }

    void add(double a, double b) {
        System.out.println(a + b);
    }

}
```

The method signatures differ, so overloading is possible.

---

# 🧪 7. Practical Lab — Method Overloading

### Task: Student Information System

Create a class that can display student information in different forms.

```java
class Student {

    void display(String name) {

        System.out.println("Name: " + name);

    }

    void display(String name, int age) {

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

    }

    void display(String name, int age, String course) {

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

        System.out.println("Course: " + course);

    }

}

public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        student.display("Aman");

        System.out.println();

        student.display("Rahul", 20);

        System.out.println();

        student.display("Sneha", 19, "CSE");

    }

}
```

### Output

```text
Name: Aman

Name: Rahul
Age: 20

Name: Sneha
Age: 19
Course: CSE
```

### What Did We Learn?

One method name:

```java
display()
```

Three different parameter lists.

Three different behaviors.

This is method overloading.

---

# 🔵 8. Runtime Polymorphism

Now let's understand the second major type.

### Definition

Runtime polymorphism occurs when an overridden instance method is selected at runtime according to the actual object's class.

It is achieved through method overriding and dynamic method dispatch.

Simple language:

Compiler ko method call ki general permission pata hoti hai, lekin actual object ke according implementation runtime par select hota hai.

### Example

```java
class Animal {

    void sound() {

        System.out.println("Animal makes sound");

    }

}

class Dog extends Animal {

    @Override
    void sound() {

        System.out.println("Dog barks");

    }

}

class Cat extends Animal {

    @Override
    void sound() {

        System.out.println("Cat meows");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal animal;

        animal = new Dog();

        animal.sound();

        animal = new Cat();

        animal.sound();

    }

}
```

Output:

```text
Dog barks
Cat meows
```

### Important

Runtime polymorphism requires an appropriate overriding relationship for this classic example.

The same method call:

```java
animal.sound();
```

produces different behavior depending on the actual object.

---

# ⚖️ 9. Compile-Time vs Runtime Polymorphism

Very important AKTU examination topic.

| Compile-Time Polymorphism | Runtime Polymorphism |
|---|---|
| Achieved through method overloading | Achieved through method overriding |
| Method selection during compilation | Overridden implementation selected at runtime |
| Different parameter lists | Compatible overriding method signature |
| Inheritance is not required | Inheritance or another subtype relationship is required |
| Also called static polymorphism | Also called dynamic polymorphism |
| Depends on compile-time argument information | Depends on actual object type |

### Memory Trick 🧠

```text
OVERLOADING
Different parameters
Compiler selects method


OVERRIDING
Specialized inherited method
Runtime selects implementation
```

---

# ⚙️ 10. Static Binding and Dynamic Binding

Before understanding dynamic method dispatch, we need to understand binding.

### What Is Binding?

Binding means associating a method call with the method implementation that will execute.

Java commonly uses two important ideas:

1. Static binding.
2. Dynamic binding.

## 10.1 Static Binding

Static binding means method selection is resolved during compilation.

It is associated with:

- Method overloading.
- Static methods.
- Private methods.
- Other methods that are not dynamically overridden.

Example:

```java
class Calculator {

    void add(int a, int b) {

        System.out.println(a + b);

    }

    void add(double a, double b) {

        System.out.println(a + b);

    }

}
```

Call:

```java
calculator.add(10, 20);
```

The compiler resolves the applicable overload.

## 10.2 Dynamic Binding

Dynamic binding means the implementation of an overridden instance method is selected at runtime according to the actual object's class.

Example:

```java
Animal animal = new Dog();

animal.sound();
```

Dog's overridden method executes.

### Comparison

| Static Binding | Dynamic Binding |
|---|---|
| Resolved during compilation | Runtime dispatch |
| Overloaded methods | Overridden instance methods |
| Static methods | Instance methods participating in overriding |
| Based on compile-time information | Based on actual object class |

### Important Technical Note

The Java language specifies method invocation behavior, not a requirement that every implementation use a particular machine-level dispatch mechanism. JVM implementations may optimize method calls while preserving Java's observable behavior.

---

# 🎭 11. Dynamic Method Dispatch

This is one of the most important concepts of the chapter.

### Definition

Dynamic method dispatch is the mechanism through which Java determines at runtime which overridden instance method implementation should execute.

### Example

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

class Cat extends Animal {

    @Override
    void sound() {

        System.out.println("Cat meows");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal animal;

        animal = new Dog();

        animal.sound();

        animal = new Cat();

        animal.sound();

    }

}
```

### Dry Run

First:

```java
animal = new Dog();
```

Reference type:

```text
Animal
```

Actual object type:

```text
Dog
```

Next:

```java
animal.sound();
```

Java executes:

```java
Dog.sound()
```

Second:

```java
animal = new Cat();
```

Actual object type becomes:

```text
Cat
```

Next:

```java
animal.sound();
```

Java executes:

```java
Cat.sound()
```

### Visual Explanation

```text
           Animal Reference
                   |
             animal.sound()
                   |
           Runtime Selection
                   |
          ┌────────┴────────┐
          |                 |
       Dog Object        Cat Object
          |                 |
          ▼                 ▼
      Dog.sound()       Cat.sound()
```

### Important

The reference type determines whether the method call is allowed at compile time.

The actual object type determines the applicable overridden implementation at runtime.

---

# 🧠 12. Reference Type vs Actual Object Type

Consider:

```java
Animal animal = new Dog();
```

There are two different types here.

### Reference Type

```java
Animal
```

It controls which members can be accessed through the reference at compile time.

### Actual Object Type

```java
Dog
```

It controls which overridden instance method implementation is selected at runtime.

Let's test this.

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

    void fetch() {

        System.out.println("Dog fetches ball");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        animal.sound();

        // animal.fetch(); // Compilation error

    }

}
```

Output:

```text
Dog barks
```

Why does this fail?

```java
animal.fetch();
```

Because `fetch()` is declared in Dog, not Animal.

Although the actual object is Dog, the reference type is Animal.

### Memory Trick

```text
Reference Type
      |
      ▼
What can I call?


Actual Object Type
      |
      ▼
Which overridden implementation runs?
```

---

# ⬆️ 13. What Is Upcasting?

Imagine a Dog is an Animal.

Therefore, a Dog object can be referred to through an Animal reference.

### Definition

Upcasting is converting a subclass reference into a superclass reference.

### Example

```java
class Animal {

    void eat() {

        System.out.println("Animal eats");

    }

}

class Dog extends Animal {

    void bark() {

        System.out.println("Dog barks");

    }

}

public class Main {

    public static void main(String[] args) {

        Dog dog = new Dog();

        Animal animal = dog;

        animal.eat();

    }

}
```

Output:

```text
Animal eats
```

This is upcasting.

### Explicit Upcasting

You can also write:

```java
Animal animal = (Animal) dog;
```

However, the explicit cast is unnecessary.

Java performs upcasting automatically.

### Why Is Upcasting Useful?

Imagine a method:

```java
static void makeSound(Animal animal) {

    animal.eat();

}
```

Now:

```java
makeSound(new Dog());

makeSound(new Animal());
```

The method accepts different Animal subtypes through one common parent type.

This is useful for polymorphism.

### Important

Upcasting does not change the actual object.

It changes the reference type through which the object is accessed.

---

# ⬇️ 14. What Is Downcasting?

Now imagine:

```java
Animal animal = new Dog();
```

We want to access:

```java
bark()
```

But bark() is declared in Dog.

We can downcast the reference.

### Definition

Downcasting is converting a superclass reference into a subclass reference.

### Example

```java
class Animal {

    void eat() {

        System.out.println("Animal eats");

    }

}

class Dog extends Animal {

    void bark() {

        System.out.println("Dog barks");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        Dog dog = (Dog) animal;

        dog.bark();

    }

}
```

Output:

```text
Dog barks
```

### Why Does It Work?

Because the actual object is Dog.

We are simply accessing it through a more specific reference.

---

# ⚠️ 15. Dangerous Downcasting — ClassCastException

Now look at this example:

```java
Animal animal = new Animal();

Dog dog = (Dog) animal;
```

What happens?

Java throws:

```text
ClassCastException
```

Why?

Because the actual object is Animal, not Dog.

You cannot turn an ordinary Animal object into a Dog merely by casting its reference.

### Another Example

```java
Animal animal = new Cat();

Dog dog = (Dog) animal;
```

Again:

```text
ClassCastException
```

Because Cat is not a Dog.

### Important

A cast does not transform the underlying object.

It only asks Java to treat the reference as a particular type.

At runtime, Java checks whether that conversion is valid.

---

# 🔍 16. The `instanceof` Operator

How can we check an object's type before downcasting?

Java provides:

```java
instanceof
```

### Definition

The `instanceof` operator checks whether an object is compatible with a specified reference type.

### Syntax

```java
object instanceof ClassName
```

It produces a boolean result.

### Example

```java
class Animal {
}

class Dog extends Animal {
}

public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        System.out.println(animal instanceof Dog);

        System.out.println(animal instanceof Animal);

    }

}
```

Output:

```text
true
true
```

Why are both true?

Because Dog extends Animal.

A Dog object is also an Animal.

### Another Example

```java
Animal animal = new Dog();

System.out.println(animal instanceof Cat);
```

Assuming Cat is an unrelated sibling subclass of Animal, the result is:

```text
false
```

### Important

For a null reference:

```java
Animal animal = null;

System.out.println(animal instanceof Dog);
```

Output:

```text
false
```

---

# 🛡️ 17. Safe Downcasting Using `instanceof`

Let's combine everything.

```java
class Animal {

    void eat() {

        System.out.println("Animal eats");

    }

}

class Dog extends Animal {

    void bark() {

        System.out.println("Dog barks");

    }

}

class Cat extends Animal {

    void meow() {

        System.out.println("Cat meows");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        if (animal instanceof Dog) {

            Dog dog = (Dog) animal;

            dog.bark();

        }

    }

}
```

Output:

```text
Dog barks
```

### Dry Run

1. Animal reference created.
2. Dog object assigned.
3. `instanceof Dog` checks compatibility.
4. Result is true.
5. Downcasting occurs.
6. `bark()` executes.

This prevents an invalid cast in this specific flow.

---

# ✨ 18. Pattern Matching with `instanceof`

Modern Java provides a cleaner syntax.

Pattern matching for `instanceof` became a standard feature in Java 16.

### Traditional Approach

```java
if (animal instanceof Dog) {

    Dog dog = (Dog) animal;

    dog.bark();

}
```

### Modern Approach

```java
if (animal instanceof Dog dog) {

    dog.bark();

}
```

Here:

```java
Dog dog
```

Declares a pattern variable.

If the type check succeeds, the variable is available in the appropriate scope.

### Complete Example

```java
class Animal {
}

class Dog extends Animal {

    void bark() {

        System.out.println("Dog barks");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        if (animal instanceof Dog dog) {

            dog.bark();

        }

    }

}
```

Output:

```text
Dog barks
```

### Engineering Tip

Use pattern matching when it improves readability.

For beginner Java 17+ development, this is a useful modern syntax.

---

# 🧬 19. Covariant Return Types

This is an important advanced overriding concept.

### Definition

A covariant return type allows an overriding method to return a more specific reference type than the method declared in the superclass.

### Example

```java
class Animal {
}

class Dog extends Animal {
}

class Parent {

    Animal getAnimal() {

        return new Animal();

    }

}

class Child extends Parent {

    @Override
    Dog getAnimal() {

        return new Dog();

    }

}
```

This is valid.

Why?

Because:

```text
Dog IS-A Animal
```

The child method returns a more specific type.

### Another Example

```java
class Animal {
}

class Dog extends Animal {
}

class AnimalFactory {

    Animal create() {

        return new Animal();

    }

}

class DogFactory extends AnimalFactory {

    @Override
    Dog create() {

        return new Dog();

    }

}
```

### Important

Covariant return types apply to reference types.

Primitive return types cannot be changed this way.

---

# ⚖️ 20. Method Overriding vs Method Hiding

We briefly studied this in Chapter 16.

Let's revise it.

### Method Overriding

Applies to eligible instance methods.

The implementation is selected dynamically.

### Method Hiding

Occurs when a subclass declares a static method with the same signature as an accessible static method in its superclass.

Static methods are selected using compile-time type information.

### Example

```java
class Parent {

    static void show() {

        System.out.println("Parent static");

    }

}

class Child extends Parent {

    static void show() {

        System.out.println("Child static");

    }

}

public class Main {

    public static void main(String[] args) {

        Parent obj = new Child();

        obj.show();

    }

}
```

Output:

```text
Parent static
```

### Why?

Because the reference type is Parent.

For static method invocation through this expression, method selection is based on the compile-time type.

### Comparison

| Method Overriding | Method Hiding |
|---|---|
| Instance methods | Static methods |
| Runtime dispatch | Compile-time selection |
| Actual object type matters | Reference/class type matters |
| Supports runtime polymorphism | Does not provide runtime polymorphism |

---

# 🧪 21. Polymorphism Using Arrays

Now imagine we have multiple animal objects.

Without polymorphism, we might create separate variables:

```java
Dog dog = new Dog();

Cat cat = new Cat();
```

But what if there are 100 animals?

We need a better structure.

### Solution

Use a parent-type array.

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

class Cat extends Animal {

    @Override
    void sound() {

        System.out.println("Cat meows");

    }

}

class Cow extends Animal {

    @Override
    void sound() {

        System.out.println("Cow moos");

    }

}

public class Main {

    public static void main(String[] args) {

        Animal[] animals = {

            new Dog(),

            new Cat(),

            new Cow()

        };

        for (Animal animal : animals) {

            animal.sound();

        }

    }

}
```

Output:

```text
Dog barks
Cat meows
Cow moos
```

### What Happened?

Array type:

```java
Animal[]
```

Actual objects:

```java
Dog
Cat
Cow
```

The loop does not need to know the exact subclass.

It simply calls:

```java
animal.sound();
```

Java dispatches to the appropriate overridden method.

This is a practical example of polymorphism.

---

# 🧪 22. Polymorphism Using Methods

We can also accept a parent-type parameter in a method.

Example:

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

class Cat extends Animal {

    @Override
    void sound() {

        System.out.println("Cat meows");

    }

}

public class Main {

    static void makeSound(Animal animal) {

        animal.sound();

    }

    public static void main(String[] args) {

        makeSound(new Dog());

        makeSound(new Cat());

    }

}
```

Output:

```text
Dog barks
Cat meows
```

### Why Is This Powerful?

The method:

```java
makeSound(Animal animal)
```

does not need separate versions for Dog and Cat.

It accepts any compatible Animal subtype.

This makes software more extensible.

---

# 🏢 23. Practical Internship Lab — Payment Processing System

Now your senior developer gives you a real-world-style task.

The company wants a payment processing module.

Supported payment methods:

1. UPI.
2. Credit Card.
3. Net Banking.

Every payment should support:

```java
processPayment()
```

But each payment method has different behavior.

### Step 01 — Create Parent Class

```java
class Payment {

    protected double amount;

    Payment(double amount) {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Invalid payment amount"
            );

        }

        this.amount = amount;

    }

    void processPayment() {

        System.out.println("Processing payment");

    }

}
```

### Step 02 — Create UPI Payment

```java
class UpiPayment extends Payment {

    UpiPayment(double amount) {

        super(amount);

    }

    @Override
    void processPayment() {

        System.out.println(
            "Processing UPI payment of ₹" + amount
        );

    }

}
```

### Step 03 — Create Card Payment

```java
class CardPayment extends Payment {

    CardPayment(double amount) {

        super(amount);

    }

    @Override
    void processPayment() {

        System.out.println(
            "Processing Card payment of ₹" + amount
        );

    }

}
```

### Step 04 — Create Net Banking Payment

```java
class NetBankingPayment extends Payment {

    NetBankingPayment(double amount) {

        super(amount);

    }

    @Override
    void processPayment() {

        System.out.println(
            "Processing Net Banking payment of ₹" + amount
        );

    }

}
```

### Step 05 — Main Program

```java
public class Main {

    public static void main(String[] args) {

        Payment[] payments = {

            new UpiPayment(1000),

            new CardPayment(2500),

            new NetBankingPayment(5000)

        };

        for (Payment payment : payments) {

            payment.processPayment();

        }

    }

}
```

### Output

```text
Processing UPI payment of ₹1000.0
Processing Card payment of ₹2500.0
Processing Net Banking payment of ₹5000.0
```

### What Did We Learn?

| Concept | Implementation |
|---|---|
| Parent Class | Payment |
| Child Classes | UpiPayment, CardPayment, NetBankingPayment |
| Constructor Chaining | `super(amount)` |
| Method Overriding | `processPayment()` |
| Polymorphism | Payment references |
| Dynamic Dispatch | Appropriate payment implementation |

### Internship Challenge

Add:

```java
class WalletPayment extends Payment {

}
```

Override:

```java
processPayment()
```

Then add a WalletPayment object to the array.

You should not need to rewrite the processing loop.

That is extensibility through polymorphism.

---

# 🧪 24. Testing the Payment System

An engineer does not stop after seeing one successful output.

We need to test different cases.

| Test Case | Input | Expected Result |
|---|---|---|
| UPI payment | ₹1000 | Valid processing path |
| Card payment | ₹2500 | Valid processing path |
| Net banking | ₹5000 | Valid processing path |
| Zero amount | ₹0 | Rejected |
| Negative amount | -₹100 | Rejected |
| NaN amount | NaN | Rejected |
| Infinite amount | Infinity | Rejected |

### Why Test?

Because polymorphism can make code easier to extend, but it does not guarantee correct business behavior.

Each implementation needs its own tests.

### Production Warning

This is a simplified educational model.

A real payment system needs secure provider integrations, authentication, authorization, idempotency, transaction consistency, error handling and audit logging.

---

# 🏢 25. Industry Reality Check — Hypothetical Production Incident

## Scenario: Notification Application Is Breaking After Every New Notification Type

Imagine a company supports:

- Email.
- SMS.
- Push notifications.

Initially, the developer writes one class per notification type.

But the application contains repeated code to decide which notification method should run.

### Problem

Every new notification provider requires modifications in multiple places.

### Root Cause

The application depends too heavily on specific implementations.

### Solution

Use a common abstraction and polymorphic behavior.

```java
class Notification {

    void send() {

        System.out.println("Sending notification");

    }

}

class EmailNotification extends Notification {

    @Override
    void send() {

        System.out.println("Sending email");

    }

}

class SMSNotification extends Notification {

    @Override
    void send() {

        System.out.println("Sending SMS");

    }

}

class PushNotification extends Notification {

    @Override
    void send() {

        System.out.println("Sending push notification");

    }

}
```

Now:

```java
static void sendNotification(Notification notification) {

    notification.send();

}
```

Usage:

```java
sendNotification(new EmailNotification());

sendNotification(new SMSNotification());

sendNotification(new PushNotification());
```

### Expected Result

```text
Sending email
Sending SMS
Sending push notification
```

### Testing Strategy

1. Test every notification implementation.
2. Test invalid notification configuration.
3. Test provider failures.
4. Test retry behavior.
5. Test timeout handling.
6. Test logging and monitoring.

### Trade-Off

Inheritance-based polymorphism is useful when implementations share a meaningful parent relationship.

For interchangeable notification providers, an interface such as `NotificationSender` may be a better abstraction.

### Career Connection

These concepts are important for:

- Android development.
- Java backend engineering.
- API design.
- Payment processing.
- Notification architecture.
- Open-source software.

---

# ⚠️ 26. Common Beginner Mistakes

### Mistake 01 — Thinking Polymorphism Means Only Overloading

No!

Polymorphism includes compile-time and runtime forms in introductory Java terminology.

### Mistake 02 — Confusing Overloading and Overriding

Overloading:

Different parameter lists.

Overriding:

Specialized inherited instance method implementation.

### Mistake 03 — Assuming Reference Type and Object Type Are Always the Same

Incorrect assumption:

```java
Animal animal = new Dog();
```

Reference type is Animal.

Actual object type is Dog.

### Mistake 04 — Thinking Upcasting Changes the Object

It does not.

It changes the reference type.

### Mistake 05 — Thinking Downcasting Creates a Subclass Object

It does not.

A cast cannot transform an Animal object into a Dog object.

### Mistake 06 — Forgetting `instanceof`

Unsafe:

```java
Dog dog = (Dog) animal;
```

Safer when runtime type is uncertain:

```java
if (animal instanceof Dog dog) {

    dog.bark();

}
```

### Mistake 07 — Thinking Static Methods Are Overridden

Static methods are hidden, not dynamically overridden.

### Mistake 08 — Thinking Fields Are Dynamically Overridden

Fields are hidden, not overridden.

### Mistake 09 — Using Polymorphism Without a Suitable Abstraction

Not every class hierarchy needs inheritance.

Use an appropriate interface or composition where better.

### Mistake 10 — Assuming Polymorphism Automatically Guarantees Good Architecture

A poorly designed hierarchy can still create tightly coupled, difficult-to-maintain software.

---

# 🧰 27. Professional Coding Practices

1. Prefer clear abstractions.
2. Use overriding when subclasses provide specialized behavior.
3. Use `@Override` to catch mistakes.
4. Use upcasting for common parent-type handling.
5. Avoid unnecessary downcasting.
6. Use `instanceof` when runtime type checking is genuinely required.
7. Avoid giant `if-else` chains for behavior that naturally belongs to polymorphic implementations.
8. Keep method contracts consistent.
9. Write tests for every implementation.
10. Prefer interfaces for independent implementations sharing a contract.
11. Use composition when behavior should be replaceable or injected.
12. Follow the Liskov Substitution Principle.

### Senior Engineer's Rule

If your code contains many checks like:

```java
if (type == 1) {
    // ...
} else if (type == 2) {
    // ...
} else if (type == 3) {
    // ...
}
```

Ask:

"Could a common interface or superclass make this behavior easier to extend?"

Do not automatically replace every conditional with inheritance. Choose the design that best expresses the domain.

---

# 🎓 28. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define polymorphism.
2. What does the word polymorphism mean?
3. Name the types of polymorphism.
4. Define compile-time polymorphism.
5. Define runtime polymorphism.
6. What is method overloading?
7. What is method overriding?
8. Define dynamic method dispatch.
9. What is static binding?
10. What is dynamic binding?
11. What is upcasting?
12. What is downcasting?
13. What is the `instanceof` operator?
14. Define covariant return type.
15. What is method hiding?
16. Differentiate reference type and object type.

## Important 5-Mark Questions

1. Explain polymorphism with a Java example.
2. Explain compile-time polymorphism.
3. Explain runtime polymorphism.
4. Differentiate compile-time and runtime polymorphism.
5. Explain method overloading with an example.
6. Explain method overriding with an example.
7. Explain dynamic method dispatch.
8. Explain static and dynamic binding.
9. Explain upcasting and downcasting.
10. Explain the `instanceof` operator.
11. Differentiate method overriding and method hiding.
12. Explain covariant return types.

## Important 10-Mark Questions

1. Explain polymorphism and its types with suitable Java programs.
2. Explain compile-time and runtime polymorphism with examples.
3. Explain method overloading and overriding with differences.
4. Explain dynamic method dispatch with a suitable Java program.
5. Explain upcasting and downcasting with examples.
6. Explain the `instanceof` operator and safe downcasting.
7. Explain reference type and object type in Java.
8. Explain static binding and dynamic binding.
9. Explain polymorphism using inheritance and arrays.
10. Design a payment processing application using runtime polymorphism.

### AKTU Answer-Writing Strategy

For a 10-mark polymorphism question:

1. Definition.
2. Meaning.
3. Types of polymorphism.
4. Compile-time explanation.
5. Runtime explanation.
6. Diagram.
7. Java program.
8. Output.
9. Advantages.

For dynamic method dispatch:

1. Definition.
2. Parent class.
3. Child classes.
4. Parent reference.
5. Runtime selection.
6. Program.
7. Output.

---

# 🧪 29. Internship Assignments

Your senior developer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Calculator Using Method Overloading

Create a Calculator class.

Methods:

```java
add(int, int)

add(int, int, int)

add(double, double)

multiply(int, int)

multiply(double, double)
```

Requirements:

1. Use method overloading.
2. Test all methods.
3. Explain how the compiler selects an overload.
4. Explain why return type alone cannot distinguish overloaded methods.

Skills tested:

- Compile-time polymorphism.
- Method overloading.
- Method resolution.

## 🟡 Assignment 02 — Intermediate

### Task: Animal Sound System

Create:

```text
Animal
  |
  ├── Dog
  ├── Cat
  └── Cow
```

Requirements:

1. Override `sound()`.
2. Create an Animal array.
3. Store different animal objects.
4. Loop through the array.
5. Call `sound()` for each object.
6. Explain dynamic method dispatch.

Skills tested:

- Runtime polymorphism.
- Method overriding.
- Upcasting.
- Arrays.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Extensible Notification System

Create a common notification abstraction.

Implement:

- EmailNotification.
- SMSNotification.
- PushNotification.
- WhatsAppNotification.

Requirements:

1. Use a common parent type or interface.
2. Implement a common `send()` operation.
3. Store different implementations in a collection.
4. Process all notifications through a common reference.
5. Avoid unnecessary type-checking conditions.
6. Add input validation.
7. Handle simulated provider failures.
8. Write unit tests for each implementation.
9. Explain whether an interface or abstract class is more appropriate.
10. Explain how a new notification type can be introduced without rewriting the processing loop.

Skills tested:

- Polymorphism.
- Dynamic dispatch.
- Abstraction.
- Interface-oriented design.
- Extensibility.
- Testing.

---

# 🧠 30. Final Knowledge Check

Try answering without looking at the notes.

1. What is polymorphism?
2. Why do we need polymorphism?
3. What are the two commonly taught types of polymorphism?
4. What is compile-time polymorphism?
5. What is runtime polymorphism?
6. What is method overloading?
7. What is method overriding?
8. Can return type alone distinguish overloaded methods?
9. What is static binding?
10. What is dynamic binding?
11. What is dynamic method dispatch?
12. What is the difference between reference type and actual object type?
13. What is upcasting?
14. What is downcasting?
15. Can downcasting change the actual object?
16. What is ClassCastException?
17. What is the `instanceof` operator?
18. How does pattern matching simplify `instanceof`?
19. What is a covariant return type?
20. What is method hiding?
21. Can static methods be dynamically overridden?
22. How does polymorphism work with arrays?
23. How does polymorphism work with method parameters?
24. What is the difference between inheritance and composition?
25. Why should unnecessary downcasting be avoided?

---

# 🏁 31. Internship Day 17 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Polymorphism | Understand many forms of behavior |
| Compile-Time Polymorphism | Understand method overloading |
| Runtime Polymorphism | Understand method overriding |
| Overloading | Create different parameter lists |
| Overriding | Customize inherited methods |
| Static Binding | Understand compile-time method selection |
| Dynamic Binding | Understand runtime method selection |
| Dynamic Dispatch | Execute correct overridden implementation |
| Reference Type | Understand compile-time member access |
| Object Type | Understand runtime method behavior |
| Upcasting | Use child objects through parent references |
| Downcasting | Convert compatible parent references |
| `instanceof` | Check runtime type compatibility |
| Pattern Matching | Use modern Java type checks |
| Covariant Returns | Return more specific reference types |
| Method Hiding | Understand static method selection |
| Polymorphic Arrays | Process multiple subtypes uniformly |
| Polymorphic Methods | Accept different subtypes through a common type |

---

# 🎉 Congratulations, Junior Java Developer!

You have completed another important OOP chapter.

Let's revise the most important syntax.

### 🟢 Compile-Time Polymorphism

```java
void add(int a, int b) {
}

void add(double a, double b) {
}
```

Same method name, different parameters.

### 🔵 Runtime Polymorphism

```java
Animal animal = new Dog();

animal.sound();
```

Dog's overridden implementation executes.

### ⬆️ Upcasting

```java
Animal animal = new Dog();
```

Child object through parent reference.

### ⬇️ Downcasting

```java
Dog dog = (Dog) animal;
```

Convert a compatible parent reference into a child reference.

### 🔍 Type Checking

```java
if (animal instanceof Dog dog) {

    dog.bark();

}
```

Check and access a compatible subtype safely.

---

## 🧠 The Engineering Mindset

A beginner thinks:

"How do I call different methods for different objects?"

A programmer thinks:

"Can I use method overloading and overriding?"

An engineer thinks:

"Can I design a common abstraction so that new implementations can be introduced without changing existing consumers?"

**Polymorphism is not just about calling different methods. It is about designing software that can grow without becoming a giant collection of conditional statements.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 18 — Abstraction, Abstract Classes & Interfaces

Today you learned how objects can behave differently through a common reference.

Next, we will learn how to hide unnecessary implementation details and expose only essential functionality.

Imagine driving a car. 🚗

You press the accelerator.

The car moves.

You do not need to understand every internal engine operation to drive it.

That is the basic idea behind abstraction.

In Chapter 18, we will learn:

- What is abstraction?
- Why abstraction is needed.
- Abstract classes.
- Abstract methods.
- `abstract` keyword.
- Interfaces.
- `implements` keyword.
- Multiple inheritance through interfaces.
- Default methods.
- Static interface methods.
- Private interface methods.
- Abstract class vs interface.
- Practical payment gateway architecture.

**Next day: We will teach Java how to hide the complicated machinery and show only the buttons users actually need!** 😂🚗
