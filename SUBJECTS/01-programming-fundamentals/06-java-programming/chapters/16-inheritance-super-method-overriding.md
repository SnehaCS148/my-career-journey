
# Chapter 16 — Inheritance, `super` & Method Overriding

### ☕ Java Programming Internship — Day 16

**Role:** Junior Java Developer Intern  
**Department:** Object-Oriented Software Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Understand inheritance, reuse existing classes, access parent-class functionality and customize inherited behavior through method overriding.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What is inheritance?
2. Why do we need inheritance?
3. Parent class and child class.
4. `extends` keyword.
5. IS-A relationship.
6. Single inheritance.
7. Multilevel inheritance.
8. Hierarchical inheritance.
9. Why Java does not support multiple inheritance of classes.
10. Multiple inheritance through interfaces.
11. `super` keyword.
12. Accessing parent-class fields.
13. Calling parent-class methods.
14. Calling parent constructors.
15. Constructor execution order.
16. Method overriding.
17. Rules of method overriding.
18. `@Override` annotation.
19. Method overloading vs overriding.
20. Dynamic method dispatch.
21. Upcasting and downcasting.
22. Practical Employee Management System.
23. Industry-level inheritance design.

---

# 🧸 2. First Understand the Problem — Code Repetition

Imagine your company is developing a college management application.

It needs three classes:

- Student
- Teacher
- Employee

Let's create them without inheritance.

### Student.java

```java
class Student {

    String name;

    int age;

    String college;

    void display() {

        System.out.println(name);

        System.out.println(age);

        System.out.println(college);

    }

}
```

### Teacher.java

```java
class Teacher {

    String name;

    int age;

    String college;

    void display() {

        System.out.println(name);

        System.out.println(age);

        System.out.println(college);

    }

}
```

### Employee.java

```java
class Employee {

    String name;

    int age;

    String college;

    void display() {

        System.out.println(name);

        System.out.println(age);

        System.out.println(college);

    }

}
```

Wait a minute! 😭

Why are we writing the same code three times?

All three classes contain:

- Name.
- Age.
- College.
- Display method.

What if tomorrow we need to add email?

We must modify all three classes.

What if there are 50 classes?

Developer: "Mujhe ghar jaana hai!" 😂

We need a better approach.

This brings us to **Inheritance**.

---

# 🧬 3. What Is Inheritance?

### Definition

Inheritance is an Object-Oriented Programming mechanism through which one class acquires accessible fields and methods from another class.

Simple language:

**Inheritance ka matlab hai ek class doosri class ki existing functionality ko reuse kar sakti hai aur apni additional functionality bhi add kar sakti hai.**

### Real-World Analogy

Imagine:

```text
             HUMAN
               |
       ┌───────┴───────┐
       |               |
     STUDENT         TEACHER
```

Both Student and Teacher are humans.

They share some common characteristics:

- Name.
- Age.
- Gender.

But they also have different responsibilities.

Student:

- Study.
- Give exams.
- Submit assignments.

Teacher:

- Teach.
- Evaluate exams.
- Assign homework.

Instead of duplicating common characteristics, we can create a parent class.

### Java Representation

```text
             Person
               |
       ┌───────┴───────┐
       |               |
     Student         Teacher
```

Here:

- `Person` = Parent class.
- `Student` = Child class.
- `Teacher` = Child class.

Other terminology:

| Parent Class | Child Class |
|---|---|
| Superclass | Subclass |
| Base class | Derived class |

These terms are commonly used interchangeably.

---

# 🏗️ 4. How to Implement Inheritance in Java?

Java uses the `extends` keyword for class inheritance.

### Syntax

```java
class ChildClass extends ParentClass {

    // Child class members

}
```

Example:

```java
class Person {

    String name;

    int age;

}

class Student extends Person {

    int rollNumber;

}
```

Here:

- Person is the parent.
- Student is the child.
- Student inherits accessible members of Person.
- Student introduces its own rollNumber field.

### Complete Program

```java
class Person {

    String name;

    int age;

}

class Student extends Person {

    int rollNumber;

    void display() {

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

        System.out.println("Roll Number: " + rollNumber);

    }

}

public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        student.name = "Aman";

        student.age = 20;

        student.rollNumber = 101;

        student.display();

    }

}
```

### Output

```text
Name: Aman
Age: 20
Roll Number: 101
```

### What Happened?

When we created:

```java
Student student = new Student();
```

The Student object had access to:

From Person:

```java
name
age
```

From Student:

```java
rollNumber
display()
```

Therefore, Student can reuse inherited functionality.

### Important Technical Note

Inheritance does not mean the child class receives a separate copy of the parent class's source code.

It establishes a class relationship. An object of the child class includes the inherited instance state and behavior as part of its object structure, subject to Java's access and initialization rules.

Private members also exist as part of the superclass state, but they cannot be accessed directly by the subclass.

---

# 🧠 5. Why Do We Need Inheritance?

Inheritance offers several advantages.

### 1. Code Reusability

Common fields and methods can be written once in a parent class.

### 2. Reduced Code Duplication

We avoid repeatedly implementing the same functionality.

### 3. Extensibility

Child classes can introduce additional functionality.

### 4. Method Overriding

Child classes can provide specialized implementations of inherited methods.

### 5. Polymorphism

A parent-class reference can refer to objects of compatible child classes.

We will study this more deeply later in this chapter.

### 6. Maintainability

Common behavior can be maintained in one place.

### Engineering Example

Suppose an Android application has:

```text
BaseActivity
    |
    ├── LoginActivity
    ├── HomeActivity
    └── SettingsActivity
```

Common functionality can sometimes be shared through a base class.

However, modern Android development often prefers composition and lifecycle-aware components over building unnecessarily deep inheritance hierarchies.

---

# 🔗 6. IS-A Relationship

This is a very important OOP concept.

### Definition

An IS-A relationship represents inheritance between a subclass and its superclass.

Examples:

```text
Student IS-A Person

Teacher IS-A Person

Dog IS-A Animal

Car IS-A Vehicle
```

This helps us decide whether inheritance makes sense.

### Example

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
```

A Dog IS-A Animal.

Therefore:

```java
Dog dog = new Dog();

dog.eat();

dog.bark();
```

Output:

```text
Animal is eating
Dog is barking
```

### When Should You Use Inheritance?

Ask yourself:

"Is the child genuinely a specialized type of the parent?"

Examples:

- Dog IS-A Animal.
- Student IS-A Person.
- Manager IS-A Employee.

### When Should You Avoid It?

Consider:

```text
Car HAS-A Engine
```

A Car is not an Engine.

It contains an Engine.

This is a HAS-A relationship, which is usually modeled through composition.

We will discuss that distinction in the engineering section.

---

# 🧱 7. Types of Inheritance in Java

In introductory OOP, we commonly study five inheritance structures.

1. Single inheritance.
2. Multilevel inheritance.
3. Hierarchical inheritance.
4. Multiple inheritance.
5. Hybrid inheritance.

Java supports the first three directly through classes.

Java does not support multiple inheritance of classes.

Hybrid class inheritance involving multiple class parents is also not supported.

Let's understand each structure.

---

## 7.1 Single Inheritance

### Definition

When one child class inherits from one parent class, it is called single inheritance.

### Diagram

```text
        Animal
           |
           |
          Dog
```

### Program

```java
class Animal {

    void eat() {

        System.out.println("Animal eats food");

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

        dog.eat();

        dog.bark();

    }

}
```

Output:

```text
Animal eats food
Dog barks
```

### Explanation

Dog inherits the accessible `eat()` method from Animal.

Dog also defines its own `bark()` method.

This is single inheritance.

---

## 7.2 Multilevel Inheritance

### Definition

When a class inherits from another child class, creating multiple inheritance levels, it is called multilevel inheritance.

### Diagram

```text
          Animal
             |
             |
            Dog
             |
             |
         GermanShepherd
```

### Program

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

class GermanShepherd extends Dog {

    void guard() {

        System.out.println("Guarding");

    }

}

public class Main {

    public static void main(String[] args) {

        GermanShepherd dog = new GermanShepherd();

        dog.eat();

        dog.bark();

        dog.guard();

    }

}
```

Output:

```text
Eating
Barking
Guarding
```

### Explanation

GermanShepherd can access:

From Animal:

```java
eat()
```

From Dog:

```java
bark()
```

From GermanShepherd:

```java
guard()
```

This is multilevel inheritance.

---

## 7.3 Hierarchical Inheritance

### Definition

When multiple child classes inherit from the same parent class, it is called hierarchical inheritance.

### Diagram

```text
             Animal
                |
        ┌───────┴───────┐
        |               |
       Dog             Cat
```

### Program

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

        Dog dog = new Dog();

        dog.eat();

        dog.bark();

        Cat cat = new Cat();

        cat.eat();

        cat.meow();

    }

}
```

Output:

```text
Animal eats
Dog barks
Animal eats
Cat meows
```

Both Dog and Cat inherit from Animal.

---

## 7.4 Multiple Inheritance

### Definition

When one class inherits from more than one parent class, it is called multiple inheritance.

Conceptual diagram:

```text
       Father       Mother
          \           /
           \         /
             Child
```

Java does not support this structure through classes.

### Why?

Imagine:

```java
class Father {

    void show() {

        System.out.println("Father");

    }

}

class Mother {

    void show() {

        System.out.println("Mother");

    }

}
```

Now imagine Java allowed:

```java
class Child extends Father, Mother {

}
```

What happens when we write:

```java
Child child = new Child();

child.show();
```

Which method should execute?

Father's method or Mother's method?

This creates an ambiguity when both parents provide the same method implementation.

This is commonly illustrated using the **Diamond Problem**.

### Diamond Problem

```text
          A
         / \
        B   C
         \ /
          D
```

If B and C both inherit or override behavior from A, D may face ambiguity about which implementation to use.

Java avoids multiple inheritance of classes.

### Important

Java DOES support multiple inheritance of type through interfaces.

We will explore this properly in Chapter 18.

---

## 7.5 Hybrid Inheritance

Hybrid inheritance combines two or more inheritance structures.

For example:

```text
          A
         / \
        B   C
         \ /
          D
```

This combines hierarchical and multiple inheritance.

Java does not support this diamond structure through multiple class inheritance.

However, combinations of class inheritance and interfaces can model some similar designs.

---

# 📊 8. Inheritance Types — Quick Comparison

| Type | Meaning | Supported Through Classes? |
|---|---|---|
| Single | One parent, one child | Yes |
| Multilevel | Parent → Child → Grandchild | Yes |
| Hierarchical | Multiple children share one parent | Yes |
| Multiple | One class has multiple class parents | No |
| Hybrid | Combination of inheritance structures | Not through multiple class inheritance |

### AKTU Exam Tip 🎓

Be ready to draw diagrams for:

- Single inheritance.
- Multilevel inheritance.
- Hierarchical inheritance.
- Multiple inheritance.
- Hybrid inheritance.

Explain clearly that Java does not support multiple inheritance of classes but supports multiple interfaces.

---

# 🧠 9. Understanding the `super` Keyword

Now comes an important Java keyword.

Imagine:

```text
             Parent
               |
             Child
```

Both classes contain a field named `name`.

Which `name` should the child access?

Java provides the `super` keyword.

### Definition

`super` is a reference used inside a subclass to access accessible members of its immediate superclass.

It has three major uses:

1. Access parent-class fields.
2. Call parent-class methods.
3. Call parent-class constructors.

Let's understand them one by one.

---

## 9.1 Using `super` to Access Parent-Class Fields

Example:

```java
class Parent {

    String name = "Parent";

}

class Child extends Parent {

    String name = "Child";

    void display() {

        System.out.println(name);

        System.out.println(super.name);

    }

}

public class Main {

    public static void main(String[] args) {

        Child child = new Child();

        child.display();

    }

}
```

Output:

```text
Child
Parent
```

### Explanation

```java
name
```

Accesses the field declared in Child.

```java
super.name
```

Accesses the field declared in Parent.

### Memory Trick

```text
name        = My field

super.name  = Parent's field
```

Note: Field hiding is different from method overriding. Fields are selected according to the reference's compile-time type, not dynamically dispatched like overridden instance methods.

---

## 9.2 Using `super` to Call Parent-Class Methods

Imagine Parent has a method:

```java
class Parent {

    void display() {

        System.out.println("Parent display");

    }

}
```

Child overrides it:

```java
class Child extends Parent {

    @Override
    void display() {

        System.out.println("Child display");

    }

}
```

Now:

```java
Child child = new Child();

child.display();
```

Output:

```text
Child display
```

But what if we also want to execute the parent implementation?

Use:

```java
super.display();
```

### Complete Program

```java
class Parent {

    void display() {

        System.out.println("Parent display");

    }

}

class Child extends Parent {

    @Override
    void display() {

        super.display();

        System.out.println("Child display");

    }

}

public class Main {

    public static void main(String[] args) {

        Child child = new Child();

        child.display();

    }

}
```

Output:

```text
Parent display
Child display
```

### Explanation

First:

```java
super.display();
```

Calls the parent implementation.

Then:

```java
System.out.println("Child display");
```

Executes the child's additional behavior.

---

## 9.3 Using `super()` to Call Parent Constructors

This is extremely important.

Suppose:

```java
class Person {

    Person() {

        System.out.println("Person constructor");

    }

}

class Student extends Person {

    Student() {

        System.out.println("Student constructor");

    }

}
```

Now:

```java
Student student = new Student();
```

Output:

```text
Person constructor
Student constructor
```

Why?

Because the parent-class constructor executes before the child-class constructor body.

Java inserts an implicit no-argument superclass constructor invocation when appropriate and when the constructor does not explicitly invoke another constructor.

We can also call it explicitly.

### Example

```java
class Person {

    Person() {

        System.out.println("Person constructor");

    }

}

class Student extends Person {

    Student() {

        super();

        System.out.println("Student constructor");

    }

}
```

Here:

```java
super();
```

Explicitly calls the parent-class no-argument constructor.

### What If Parent Has a Parameterized Constructor?

Example:

```java
class Person {

    String name;

    Person(String name) {

        this.name = name;

    }

}

class Student extends Person {

    Student(String name) {

        super(name);

    }

}
```

Now:

```java
Student student = new Student("Aman");
```

The parent constructor initializes the inherited Person state.

### Important Rule

If a parent class does not provide an accessible no-argument constructor, the child constructor must explicitly invoke an appropriate accessible superclass constructor.

Otherwise, compilation fails.

---

# 🧬 10. Constructor Execution Order

This is a very important interview and examination concept.

Consider:

```java
class A {

    A() {

        System.out.println("A constructor");

    }

}

class B extends A {

    B() {

        System.out.println("B constructor");

    }

}

class C extends B {

    C() {

        System.out.println("C constructor");

    }

}

public class Main {

    public static void main(String[] args) {

        C obj = new C();

    }

}
```

Output:

```text
A constructor
B constructor
C constructor
```

### Why?

Because:

```text
C object creation
       |
       ▼
C constructor begins
       |
       ▼
B constructor executes
       |
       ▼
A constructor executes
       |
       ▼
A constructor body
       |
       ▼
B constructor body
       |
       ▼
C constructor body
```

The superclass initialization chain is completed before the subclass constructor body executes.

### Important Technical Detail

For ordinary Java constructor execution, the superclass initialization happens before the current class's instance initialization and constructor body.

The detailed sequence includes:

1. Memory allocation and default field initialization.
2. Constructor-chain processing.
3. Superclass initialization.
4. Current class instance field initializers and instance initializer blocks in textual order.
5. Current constructor body.

Constructor chaining through `this()` can add another layer to this sequence.

We studied constructor chaining in Chapter 14.

---

# 🔄 11. What Is Method Overriding?

Now imagine Animal has a method:

```java
class Animal {

    void sound() {

        System.out.println("Animal makes sound");

    }

}
```

But different animals make different sounds.

Dog:

```text
Bark!
```

Cat:

```text
Meow!
```

Should we create completely unrelated methods?

No!

We can override the inherited method.

### Definition

Method overriding occurs when a subclass provides its own implementation of an inherited instance method while following Java's overriding rules.

Simple language:

**Parent class ek method provide karta hai, aur child class us method ka apna specialized version banata hai.**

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

public class Main {

    public static void main(String[] args) {

        Dog dog = new Dog();

        dog.sound();

    }

}
```

Output:

```text
Dog barks
```

The child implementation replaces the inherited implementation for calls dispatched to the Dog object.

---

# 🧩 12. Why Is Method Overriding Useful?

Imagine you are building a payment application.

You have different payment methods:

- UPI.
- Credit Card.
- Net Banking.

All of them need to perform a payment.

But the implementation is different.

Conceptually:

```text
             Payment
                |
       ┌────────┼────────┐
       |        |        |
      UPI      Card    NetBanking
```

Each payment type can provide its own implementation of the common operation.

Example:

```java
class Payment {

    void pay() {

        System.out.println("Processing payment");

    }

}

class UpiPayment extends Payment {

    @Override
    void pay() {

        System.out.println("Processing UPI payment");

    }

}

class CardPayment extends Payment {

    @Override
    void pay() {

        System.out.println("Processing card payment");

    }

}
```

Now each class has its own payment behavior.

This is useful for:

- Specialized behavior.
- Runtime polymorphism.
- Extensible application architecture.
- Reusable APIs.

---

# 🏷️ 13. The `@Override` Annotation

You have seen:

```java
@Override
```

What is it?

### Definition

`@Override` is an annotation that tells the compiler that a method is intended to override a method from a superclass or implement a method declared by a supertype.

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

        System.out.println("Dog bark");

    }

}
```

### Why Should We Use It?

Imagine you accidentally write:

```java
class Dog extends Animal {

    @Override
    void sounds() {

        System.out.println("Dog bark");

    }

}
```

But the parent method is named `sound()`.

The compiler reports an error because `sounds()` does not override the parent method.

Without `@Override`, Java would treat it as a separate method.

### Engineering Rule

Use `@Override` whenever you intend to override an inherited method.

It helps catch mistakes early.

---

# ⚖️ 14. Rules of Method Overriding

These rules are important.

### Rule 1 — Same Method Name

The overriding method must have the same name as the inherited method.

### Rule 2 — Same Parameter List

It must have the same parameter types in the same order.

### Rule 3 — Compatible Return Type

The return type must be the same or covariant for reference types.

Example:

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

This is allowed because Dog is a subtype of Animal.

### Rule 4 — Access Cannot Become More Restrictive

Example:

Parent:

```java
public void display() {
}
```

Child cannot override it as:

```java
private void display() {
}
```

This is illegal.

The overriding method must provide at least as much accessibility as the inherited method.

### Rule 5 — Static Methods Are Not Overridden

Static methods are hidden, not overridden.

We will discuss this shortly.

### Rule 6 — Private Methods Are Not Overridden

Private methods are not inherited as accessible methods by subclasses.

A same-named method in the subclass is a separate method.

### Rule 7 — Final Methods Cannot Be Overridden

Example:

```java
class Parent {

    final void display() {

        System.out.println("Parent");

    }

}
```

A subclass cannot override `display()`.

### Rule 8 — Constructors Cannot Be Overridden

Constructors are not inherited.

A subclass defines its own constructors and can invoke superclass constructors using `super()`.

### Rule 9 — Checked Exceptions Have Restrictions

An overriding method cannot declare broader or new checked exceptions that are not permitted by the overridden method's declaration.

It may declare narrower checked exceptions or none.

Unchecked exceptions are not subject to the same overriding restriction.

---

# 🆚 15. Method Overloading vs Method Overriding

This is a frequently asked AKTU question.

| Method Overloading | Method Overriding |
|---|---|
| Same method name, different parameter lists | Same method signature in subclass |
| Can happen in one class | Requires inheritance or another overriding relationship |
| Compile-time method selection | Runtime dispatch for overridden instance methods |
| Return type alone cannot distinguish overloads | Return type must be compatible |
| Increases method flexibility | Enables specialized behavior |
| Inheritance is not required | Inheritance relationship is normally required |

### Overloading Example

```java
class Calculator {

    int add(int a, int b) {

        return a + b;

    }

    int add(int a, int b, int c) {

        return a + b + c;

    }

}
```

### Overriding Example

```java
class Animal {

    void sound() {

        System.out.println("Animal sound");

    }

}

class Dog extends Animal {

    @Override
    void sound() {

        System.out.println("Dog bark");

    }

}
```

### Memory Trick

```text
OVERLOADING
Same name + different parameters


OVERRIDING
Inherited method + specialized implementation
```

---

# 🚀 16. Dynamic Method Dispatch

Now we reach one of the most important OOP concepts.

Imagine:

```java
Animal animal = new Dog();
```

What does this mean?

The reference type is Animal.

But the actual object is Dog.

This is allowed because Dog extends Animal.

Now consider:

```java
animal.sound();
```

Which method executes?

Animal's sound() or Dog's sound()?

The answer is:

**Dog's sound() executes.**

This is dynamic method dispatch.

### Definition

Dynamic method dispatch is the mechanism through which Java selects an overridden instance method implementation at runtime based on the actual object's class.

### Complete Example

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

### Visual Explanation

```text
        Animal Reference
               |
               |
       ┌───────┴────────┐
       |                |
       ▼                ▼
     Dog Object       Cat Object
       |                |
       ▼                ▼
   Dog.sound()       Cat.sound()
```

Same reference type.

Different actual objects.

Different overridden implementations.

### Important

The compiler checks whether the reference type permits the method call.

At runtime, Java chooses the applicable overridden instance method based on the actual object.

---

# 🧠 17. Reference Type vs Object Type

Consider:

```java
Animal animal = new Dog();
```

There are two important concepts.

### Reference Type

```java
Animal
```

This determines which members are accessible through the reference at compile time.

### Object Type

```java
Dog
```

This determines which overridden instance method implementation executes at runtime.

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

        System.out.println("Dog bark");

    }

    void fetch() {

        System.out.println("Dog fetches ball");

    }

}
```

Now:

```java
Animal animal = new Dog();

animal.sound();
```

Allowed.

But:

```java
animal.fetch();
```

Compilation error.

Why?

Because `fetch()` is not declared in Animal.

Even though the actual object is Dog, the reference type controls what members can be accessed directly.

### Remember

```text
Reference Type → Compile-time access

Actual Object Type → Runtime overridden behavior
```

---

# ⬆️ 18. What Is Upcasting?

### Definition

Upcasting means converting a reference to a subclass object into a reference of its superclass type.

Example:

```java
Dog dog = new Dog();

Animal animal = dog;
```

This is upcasting.

It can also be written:

```java
Animal animal = (Animal) dog;
```

The cast is unnecessary because Java performs this conversion automatically.

### Why Is It Useful?

It allows multiple child types to be handled through a common parent type.

Example:

```java
Animal animal1 = new Dog();

Animal animal2 = new Cat();
```

Both can be handled through Animal references.

This is fundamental to polymorphism.

---

# ⬇️ 19. What Is Downcasting?

### Definition

Downcasting means converting a superclass reference back into a subclass reference.

Example:

```java
Animal animal = new Dog();

Dog dog = (Dog) animal;
```

Now:

```java
dog.fetch();
```

Works.

### But Be Careful! ⚠️

Consider:

```java
Animal animal = new Cat();

Dog dog = (Dog) animal;
```

This causes:

```text
ClassCastException
```

Why?

Because the actual object is Cat, not Dog.

### Safe Downcasting

Use `instanceof`.

```java
Animal animal = new Dog();

if (animal instanceof Dog) {

    Dog dog = (Dog) animal;

    dog.fetch();

}
```

### Modern Java Pattern Matching

Java 16 standardized pattern matching for `instanceof`.

Example:

```java
Animal animal = new Dog();

if (animal instanceof Dog dog) {

    dog.fetch();

}
```

Here Java checks the type and introduces the pattern variable `dog` when the check succeeds.

---

# ⚠️ 20. Important: Fields vs Overridden Methods

Beginners often assume fields behave like overridden methods.

They do not.

### Example

```java
class Parent {

    String name = "Parent";

    void display() {

        System.out.println("Parent method");

    }

}

class Child extends Parent {

    String name = "Child";

    @Override
    void display() {

        System.out.println("Child method");

    }

}

public class Main {

    public static void main(String[] args) {

        Parent obj = new Child();

        System.out.println(obj.name);

        obj.display();

    }

}
```

Output:

```text
Parent
Child method
```

### Why?

Field access is determined by the reference's compile-time type.

Overridden instance methods use dynamic method dispatch.

### Remember

```text
Fields → Reference type

Overridden instance methods → Actual object type
```

This distinction is important in technical interviews.

---

# ⚠️ 21. Static Method Hiding vs Method Overriding

Static methods belong to classes rather than individual object instances.

They are not dynamically overridden.

A subclass can declare a static method with the same signature, which hides the superclass static method.

Example:

```java
class Parent {

    static void show() {

        System.out.println("Parent static method");

    }

}

class Child extends Parent {

    static void show() {

        System.out.println("Child static method");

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
Parent static method
```

Why?

Because static method selection is based on the compile-time type of the reference when accessed this way.

### Professional Tip

Call static methods using the class name:

```java
Parent.show();

Child.show();
```

Avoid using object references to call static methods.

---

# 🧪 22. Practical Internship Lab — Employee Management System

Now your senior developer gives you a task.

The company needs an Employee Management System.

It has different employee types:

- Developer.
- Manager.
- Designer.

All employees share:

- Name.
- Employee ID.
- Salary.

But their responsibilities are different.

### Step 01 — Create Parent Class

```java
class Employee {

    protected String name;

    protected int employeeId;

    protected double salary;

    Employee(String name, int employeeId, double salary) {

        this.name = name;

        this.employeeId = employeeId;

        this.salary = salary;

    }

    void displayDetails() {

        System.out.println("Name: " + name);

        System.out.println("ID: " + employeeId);

        System.out.println("Salary: " + salary);

    }

    void work() {

        System.out.println("Employee is working");

    }

}
```

### Step 02 — Create Developer Class

```java
class Developer extends Employee {

    String programmingLanguage;

    Developer(
        String name,
        int employeeId,
        double salary,
        String programmingLanguage
    ) {

        super(name, employeeId, salary);

        this.programmingLanguage = programmingLanguage;

    }

    @Override
    void work() {

        System.out.println("Developer writes code");

    }

    void displayLanguage() {

        System.out.println(
            "Language: " + programmingLanguage
        );

    }

}
```

### Step 03 — Create Manager Class

```java
class Manager extends Employee {

    int teamSize;

    Manager(
        String name,
        int employeeId,
        double salary,
        int teamSize
    ) {

        super(name, employeeId, salary);

        this.teamSize = teamSize;

    }

    @Override
    void work() {

        System.out.println("Manager manages the team");

    }

    void displayTeamSize() {

        System.out.println("Team Size: " + teamSize);

    }

}
```

### Step 04 — Create Main Class

```java
public class Main {

    public static void main(String[] args) {

        Developer developer = new Developer(
            "Aman",
            101,
            50000,
            "Java"
        );

        Manager manager = new Manager(
            "Rahul",
            102,
            80000,
            8
        );

        developer.displayDetails();

        developer.work();

        developer.displayLanguage();

        System.out.println();

        manager.displayDetails();

        manager.work();

        manager.displayTeamSize();

    }

}
```

### Output

```text
Name: Aman
ID: 101
Salary: 50000.0
Developer writes code
Language: Java

Name: Rahul
ID: 102
Salary: 80000.0
Manager manages the team
Team Size: 8
```

### What Did We Learn?

| Concept | Implementation |
|---|---|
| Inheritance | `extends Employee` |
| Parent constructor | `super(...)` |
| Parent fields | `name`, `employeeId`, `salary` |
| Child-specific field | `programmingLanguage`, `teamSize` |
| Method overriding | `work()` |
| Constructor chaining | `super(...)` |

### Internship Challenge

Add a new class:

```java
class Designer extends Employee {

}
```

Give the Designer:

- A design tool.
- A customized `work()` method.
- A constructor calling `super()`.

---

# 🧪 23. Practical Lab — Runtime Polymorphism

Let's improve the previous example.

Instead of separately calling every employee, we can use a common Employee reference.

```java
public class Main {

    public static void main(String[] args) {

        Employee[] employees = {

            new Developer(
                "Aman",
                101,
                50000,
                "Java"
            ),

            new Manager(
                "Rahul",
                102,
                80000,
                8
            )

        };

        for (Employee employee : employees) {

            employee.displayDetails();

            employee.work();

            System.out.println();

        }

    }

}
```

Output:

```text
Name: Aman
ID: 101
Salary: 50000.0
Developer writes code

Name: Rahul
ID: 102
Salary: 80000.0
Manager manages the team
```

### What Happened?

The array type is:

```java
Employee[]
```

But it contains:

- Developer objects.
- Manager objects.

When we call:

```java
employee.work();
```

Java executes the appropriate overridden implementation.

This is runtime polymorphism.

### Industry Importance

This design allows new employee types to be introduced without changing every part of the code that processes employees.

This is one of the major benefits of polymorphism.

---

# 🏢 24. Industry Reality Check — Hypothetical Production Incident

## Scenario: Notification System Is Becoming Difficult to Maintain

Imagine a software company is developing a notification system.

It supports:

- Email notifications.
- SMS notifications.
- Push notifications.

The original implementation contains separate methods:

```java
sendEmail();

sendSMS();

sendPush();
```

As the application grows, developers repeatedly add conditional logic:

```java
if (type.equals("EMAIL")) {

    // Email logic

} else if (type.equals("SMS")) {

    // SMS logic

} else if (type.equals("PUSH")) {

    // Push logic

}
```

The implementation becomes difficult to extend and test.

### Step 01 — Identify the Problem

Different notification types need a common operation but have different implementations.

### Step 02 — Design a Parent Type

```java
class Notification {

    void send() {

        System.out.println("Sending notification");

    }

}
```

### Step 03 — Create Specialized Classes

```java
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

### Step 04 — Use a Common Reference

```java
Notification[] notifications = {

    new EmailNotification(),

    new SMSNotification(),

    new PushNotification()

};

for (Notification notification : notifications) {

    notification.send();

}
```

Output:

```text
Sending email
Sending SMS
Sending push notification
```

### Step 05 — Testing

Test each implementation independently.

| Notification | Expected Behavior |
|---|---|
| EmailNotification | Sends email |
| SMSNotification | Sends SMS |
| PushNotification | Sends push notification |

### Step 06 — Engineering Trade-Off

Inheritance is useful when there is a genuine IS-A relationship.

However, if notification providers are interchangeable components rather than specialized notification types, interfaces and composition may offer a better architecture.

For example, a notification service can contain a sender component.

### Career Connection

These design decisions are relevant to:

- Android application architecture.
- Backend APIs.
- Payment systems.
- Notification systems.
- Enterprise Java.
- Open-source software.

---

# 🧠 25. Inheritance vs Composition

This is an important engineering concept.

Inheritance represents:

```text
IS-A
```

Composition represents:

```text
HAS-A
```

### Inheritance Example

```text
Dog IS-A Animal
```

```java
class Animal {
}

class Dog extends Animal {
}
```

### Composition Example

```text
Car HAS-A Engine
```

```java
class Engine {

    void start() {

        System.out.println("Engine started");

    }

}

class Car {

    private Engine engine = new Engine();

    void startCar() {

        engine.start();

    }

}
```

### Comparison

| Inheritance | Composition |
|---|---|
| IS-A relationship | HAS-A relationship |
| Uses `extends` for class inheritance | Uses object references |
| Reuses inherited behavior | Reuses contained component behavior |
| Creates tighter class coupling | Often provides more flexibility |
| Can form deep hierarchies | Can support interchangeable components |

### Engineering Rule

Do not use inheritance simply because two classes share a few fields.

Use inheritance when the child is genuinely a specialized form of the parent.

Prefer composition when an object contains or uses another object.

---

# ⚠️ 26. Common Beginner Mistakes

### Mistake 01 — Forgetting `extends`

Incorrect:

```java
class Dog Animal {
}
```

Correct:

```java
class Dog extends Animal {
}
```

### Mistake 02 — Accessing Private Parent Fields Directly

Parent:

```java
class Person {

    private String name;

}
```

Child:

```java
class Student extends Person {

    void display() {

        // System.out.println(name);

    }

}
```

This is not allowed.

Use an appropriate superclass method or constructor to interact with the private state.

### Mistake 03 — Calling the Wrong Constructor

If the parent has only a parameterized constructor, the child must invoke an appropriate accessible constructor.

### Mistake 04 — Incorrect Overriding Signature

Parent:

```java
void display(int age) {
}
```

Child:

```java
void display(String name) {
}
```

This is overloading, not overriding.

### Mistake 05 — Reducing Access During Overriding

A public method cannot be overridden with a private method.

### Mistake 06 — Trying to Override a Final Method

A final method cannot be overridden.

### Mistake 07 — Confusing Fields and Methods

Fields are hidden, not dynamically overridden.

### Mistake 08 — Unsafe Downcasting

```java
Dog dog = (Dog) animal;
```

This can cause ClassCastException if the actual object is not a Dog.

Use `instanceof` when runtime type checking is needed.

### Mistake 09 — Creating Very Deep Inheritance Hierarchies

Excessive inheritance makes code difficult to understand and maintain.

### Mistake 10 — Using Inheritance for Every Shared Property

Shared fields alone do not automatically justify inheritance.

---

# 🧰 27. Professional Coding Practices

1. Use inheritance only for genuine IS-A relationships.
2. Keep inheritance hierarchies reasonably shallow.
3. Use `@Override` whenever overriding.
4. Use `super()` to initialize superclass state properly.
5. Prefer private fields and controlled access.
6. Avoid exposing unnecessary protected state.
7. Prefer composition when it gives better flexibility.
8. Avoid overriding methods in ways that break expected parent-class behavior.
9. Use polymorphism to reduce unnecessary type checks.
10. Test child classes independently.
11. Follow the Liskov Substitution Principle when designing inheritance relationships.
12. Document important superclass contracts.

### What Is the Liskov Substitution Principle?

A subtype should be usable wherever its parent type is expected without breaking the correctness of the program.

Simple language:

If Dog is treated as an Animal, it should behave consistently with the promises made by the Animal abstraction.

This principle is part of SOLID design and becomes important in professional software architecture.

---

# 🎓 28. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define inheritance.
2. What is a superclass?
3. What is a subclass?
4. What is the `extends` keyword?
5. Define IS-A relationship.
6. Name the types of inheritance.
7. Does Java support multiple inheritance through classes?
8. What is the `super` keyword?
9. What is method overriding?
10. What is the `@Override` annotation?
11. Define dynamic method dispatch.
12. What is upcasting?
13. What is downcasting?
14. What is the purpose of `super()`?
15. Can constructors be overridden?
16. Can static methods be overridden?
17. What is method hiding?
18. What is runtime polymorphism?

## Important 5-Mark Questions

1. Explain inheritance with an example.
2. Explain single inheritance.
3. Explain multilevel inheritance.
4. Explain hierarchical inheritance.
5. Explain why Java does not support multiple inheritance through classes.
6. Explain the `super` keyword.
7. Explain constructor chaining in inheritance.
8. Explain method overriding with an example.
9. Differentiate between overloading and overriding.
10. Explain dynamic method dispatch.
11. Explain upcasting and downcasting.
12. Differentiate between inheritance and composition.

## Important 10-Mark Questions

1. Explain inheritance and its types with suitable diagrams and Java programs.
2. Explain single, multilevel and hierarchical inheritance with examples.
3. Explain the `super` keyword and its uses with programs.
4. Explain constructor execution order in multilevel inheritance.
5. Explain method overriding and its rules with an example.
6. Explain dynamic method dispatch with a suitable program.
7. Differentiate between method overloading and overriding.
8. Explain why Java does not support multiple inheritance through classes.
9. Explain runtime polymorphism using inheritance.
10. Design a Java program demonstrating inheritance and method overriding.

### AKTU Answer-Writing Strategy

For a 10-mark inheritance question:

1. Definition.
2. Explanation.
3. Diagram.
4. Types of inheritance.
5. Java program.
6. Output.
7. Advantages.

For method overriding:

1. Definition.
2. Rules.
3. `@Override` annotation.
4. Java program.
5. Output.
6. Advantages.

For `super`:

1. Definition.
2. Field access.
3. Method invocation.
4. Constructor invocation.
5. Java program.
6. Output.

---

# 🧪 29. Internship Assignments

Your senior developer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Animal Classification

Create:

```text
Animal
  |
  ├── Dog
  └── Cat
```

Animal:

- `eat()`
- `sleep()`

Dog:

- `bark()`

Cat:

- `meow()`

Requirements:

1. Use inheritance.
2. Create objects.
3. Call parent methods.
4. Call child methods.
5. Display the output.

Skills tested:

- Inheritance.
- `extends`.
- Parent and child classes.

## 🟡 Assignment 02 — Intermediate

### Task: College Management System

Create:

```text
Person
  |
  ├── Student
  └── Teacher
```

Person:

- Name.
- Age.
- Display details.

Student:

- Roll number.
- Course.
- Override display method.

Teacher:

- Employee ID.
- Subject.
- Override display method.

Requirements:

1. Use private fields where appropriate.
2. Use constructors.
3. Use `super()`.
4. Override the display method.
5. Use `@Override`.
6. Test all classes.

Skills tested:

- Inheritance.
- Constructor chaining.
- Method overriding.
- Encapsulation.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Payment Processing System

Create:

```text
Payment
  |
  ├── UpiPayment
  ├── CardPayment
  └── NetBankingPayment
```

Payment:

- Transaction ID.
- Amount.
- Common validation.
- Common transaction information.

Each child class:

- Specialized payment processing.
- Customized `processPayment()` method.

Requirements:

1. Use inheritance appropriately.
2. Use constructor chaining.
3. Override `processPayment()`.
4. Use a common parent reference.
5. Store different payment objects in an array.
6. Demonstrate dynamic method dispatch.
7. Reject invalid payment amounts.
8. Write test cases.
9. Explain whether inheritance or an interface-based design would be better for a real payment integration.

Skills tested:

- Inheritance.
- Method overriding.
- Runtime polymorphism.
- Constructor chaining.
- Object-oriented design.
- Testing.

**Security note:** This is a learning simulation. Real payment processing requires secure provider integrations, authentication, authorization, idempotency, transaction handling and audit controls.

---

# 🧠 30. Final Knowledge Check

Try answering without reading the chapter.

1. What is inheritance?
2. Why do we use inheritance?
3. What is a parent class?
4. What is a child class?
5. What is the `extends` keyword?
6. What is an IS-A relationship?
7. Explain single inheritance.
8. Explain multilevel inheritance.
9. Explain hierarchical inheritance.
10. Why does Java not support multiple inheritance through classes?
11. What is the Diamond Problem?
12. What are interfaces?
13. What is the `super` keyword?
14. How do you access a parent-class field?
15. How do you call a parent-class method?
16. How do you call a parent constructor?
17. What is constructor chaining?
18. What is method overriding?
19. What is the `@Override` annotation?
20. State the rules of method overriding.
21. Can private methods be overridden?
22. Can final methods be overridden?
23. Can static methods be overridden?
24. What is method hiding?
25. What is dynamic method dispatch?
26. What is runtime polymorphism?
27. What is upcasting?
28. What is downcasting?
29. What is the difference between reference type and object type?
30. What is the difference between inheritance and composition?

---

# 🏁 31. Internship Day 16 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Inheritance | Reuse parent functionality |
| Parent Class | Define common behavior |
| Child Class | Extend existing functionality |
| `extends` | Establish class inheritance |
| IS-A | Identify valid inheritance relationships |
| Single Inheritance | Implement one parent-child relationship |
| Multilevel Inheritance | Build inheritance chains |
| Hierarchical Inheritance | Share one parent across children |
| Multiple Inheritance | Understand Java's class inheritance limitation |
| `super` | Access superclass members |
| `super()` | Invoke superclass constructors |
| Constructor Chaining | Understand initialization order |
| Overriding | Customize inherited instance methods |
| `@Override` | Verify overriding intent |
| Dynamic Dispatch | Understand runtime method selection |
| Upcasting | Refer to child object through parent type |
| Downcasting | Safely access subtype-specific functionality |
| Composition | Model HAS-A relationships |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how Java classes can inherit functionality and specialize behavior.

Let's revise the most important concepts.

### 🧬 Inheritance

```java
class Dog extends Animal {
}
```

Dog inherits accessible functionality from Animal.

### 🏷️ Superclass Constructor

```java
super(name);
```

Calls an appropriate parent constructor.

### 🔄 Method Overriding

```java
@Override
void sound() {

    System.out.println("Dog barks");

}
```

Provides a specialized implementation.

### 🚀 Runtime Polymorphism

```java
Animal animal = new Dog();

animal.sound();
```

The Dog implementation executes.

### 🧠 The Engineering Mindset

A beginner thinks:

"How can I copy this code into another class?"

A programmer thinks:

"Can I reuse an existing class?"

An engineer thinks:

"Is this genuinely an IS-A relationship? Will inheritance make the design easier to extend, test and maintain, or should I use composition?"

**That is the difference between writing code and designing software.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 17 — Polymorphism, Dynamic Method Dispatch & Type Casting

Today we used inheritance to make different objects behave differently.

Next, we will understand the bigger concept behind that behavior: **Polymorphism**.

We will study:

- What is polymorphism?
- Compile-time polymorphism.
- Runtime polymorphism.
- Method overloading.
- Method overriding.
- Dynamic method dispatch.
- Upcasting and downcasting in depth.
- `instanceof`.
- Reference type vs object type.
- Covariant return types.
- Practical notification system.

**Next day, one parent reference will control multiple child objects. Ek reference, multiple personalities!** 😂🎭
