# 🐍 Chapter 22 — Inheritance, Polymorphism & Encapsulation

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 22 of 42  
> **Level:** Intermediate  
> **Focus:** Inheritance, Parent and Child Classes, Method Overriding, `super()`, Multiple Inheritance, MRO, Polymorphism, Duck Typing & Encapsulation

---

# 🎯 1. Learning Objectives

Welcome back, Python engineers! 😂🔥

Aaj hum Object-Oriented Programming ke three major pillars explore karenge:

1. Inheritance.
2. Polymorphism.
3. Encapsulation.

Chapter ke end tak tum:

- Inheritance define kar paoge.
- Parent and child classes create kar paoge.
- Single, multiple, multilevel and hierarchical inheritance implement kar paoge.
- Method overriding understand karoge.
- `super()` use kar paoge.
- Method Resolution Order (MRO) explain kar paoge.
- Polymorphism implement kar paoge.
- Duck typing understand karoge.
- Encapsulation explain karoge.
- Public, protected and private naming conventions understand karoge.
- Name mangling demonstrate kar paoge.
- Properties ke through controlled attribute access implement kar paoge.
- Real-world class hierarchies design kar paoge.

---

# 🧠 2. Understanding Inheritance

Bhai, pehle ek real-world situation imagine karo. 😂

Ek company mein different employees hain:

- Software Engineer.
- Manager.
- Designer.
- System Administrator.

Sabke common details hain:

- Name.
- Employee ID.
- Salary.

Lekin har role ka behaviour different ho sakta hai.

Software Engineer code likhta hai.

Manager team manage karta hai.

Designer interfaces design karta hai.

Ab kya har class mein name, employee ID aur salary ka code separately likhenge?

Nahi!

Common functionality ko ek parent class mein organise kar sakte hain.

Yahin inheritance ka concept aata hai.

## 2.1 What Is Inheritance?

**Inheritance is an OOP mechanism through which a class can derive attributes and methods from another class.**

Simple language:

Ek existing class se new class create karna, jisme existing functionality reuse ya extend ki ja sake.

### Important Terminology

| Term | Meaning |
|---|---|
| Parent Class | Class from which another class inherits |
| Base Class | Another name for parent class |
| Child Class | Class that inherits from another class |
| Derived Class | Another name for child class |
| Inheritance | Mechanism of deriving class behaviour |

## 2.2 Real-World Diagram

```text
                 Employee
              (Parent Class)
                    |
          ┌─────────┼──────────┐
          |         |          |
          v         v          v
       Engineer   Manager   Designer
          |         |          |
       Coding    Managing   Designing
```

Parent class common information provide karti hai.

Child classes specialised behaviour add karti hain.

---

# 🏗️ 3. Implementing Inheritance in Python

## 3.1 Basic Syntax

```python
class Parent:

    # Parent attributes and methods

    pass


class Child(Parent):

    # Child attributes and methods

    pass
```

Notice:

```python
class Child(Parent):
```

Parent class ka name parentheses ke andar diya gaya hai.

Iska meaning hai ki `Child` class `Parent` se inherit karti hai.

## 3.2 First Practical Example

```python
class Animal:

    def eat(self):

        print("Animal is eating")


class Dog(Animal):

    pass


dog = Dog()

dog.eat()
```

Output:

```text
Animal is eating
```

Interesting! 😂

`Dog` class mein `eat()` method define nahi hai.

Phir bhi object method access kar pa raha hai because it inherits from `Animal`.

## 3.3 Adding Child-Specific Behaviour

```python
class Animal:

    def eat(self):

        print("Animal is eating")


class Dog(Animal):

    def bark(self):

        print("Dog is barking")


dog = Dog()

dog.eat()

dog.bark()
```

Output:

```text
Animal is eating
Dog is barking
```

Child class parent functionality use kar sakti hai aur apna additional behaviour define kar sakti hai.

---

# 🧩 4. Types of Inheritance

Python commonly discussed inheritance structures support karta hai.

Important types:

1. Single Inheritance.
2. Multiple Inheritance.
3. Multilevel Inheritance.
4. Hierarchical Inheritance.
5. Hybrid Inheritance.

Let's understand each one.

---

## 4.1 Single Inheritance

Single inheritance mein ek child class ek parent class se inherit karti hai.

### Diagram

```text
       Parent
          |
          v
        Child
```

### Example

```python
class Vehicle:

    def start(self):

        print("Vehicle started")


class Car(Vehicle):

    def drive(self):

        print("Car is moving")


car = Car()

car.start()

car.drive()
```

Output:

```text
Vehicle started
Car is moving
```

### Explanation

`Car` class `Vehicle` se inherit karti hai.

Therefore:

- `start()` inherited method hai.
- `drive()` child-specific method hai.

### Industry Use

A vehicle management system mein common vehicle behaviour parent class mein organise kiya ja sakta hai.

---

## 4.2 Multiple Inheritance

Multiple inheritance mein ek child class multiple parent classes se inherit karti hai.

### Diagram

```text
       Parent A       Parent B
           \             /
            \           /
             \         /
               Child
```

### Example

```python
class Camera:

    def take_photo(self):

        print("Taking photo")


class MusicPlayer:

    def play_music(self):

        print("Playing music")


class Smartphone(Camera, MusicPlayer):

    def make_call(self):

        print("Making call")


phone = Smartphone()

phone.take_photo()

phone.play_music()

phone.make_call()
```

Output:

```text
Taking photo
Playing music
Making call
```

`Smartphone` class dono parent classes ke methods inherit kar rahi hai.

### Industry Connection

Multifunctional systems mein different capabilities combine karne ke liye multiple inheritance use ho sakta hai.

However, excessive multiple inheritance class relationships ko complicated bana sakta hai.

---

## 4.3 Multilevel Inheritance

Multilevel inheritance mein ek class doosri class se inherit karti hai aur third class us child se inherit karti hai.

### Diagram

```text
       Grandparent
            |
            v
          Parent
            |
            v
           Child
```

### Example

```python
class LivingBeing:

    def breathe(self):

        print("Breathing")


class Animal(LivingBeing):

    def eat(self):

        print("Eating")


class Dog(Animal):

    def bark(self):

        print("Barking")


dog = Dog()

dog.breathe()

dog.eat()

dog.bark()
```

Output:

```text
Breathing
Eating
Barking
```

`Dog` class indirectly `LivingBeing` se bhi functionality inherit karti hai.

### Industry Use

A software system mein generic entity se specialised entity tak class hierarchies model ki ja sakti hain.

But hierarchy unnecessarily deep nahi honi chahiye.

---

## 4.4 Hierarchical Inheritance

Hierarchical inheritance mein multiple child classes same parent class se inherit karti hain.

### Diagram

```text
              Parent
                 |
         ┌───────┼───────┐
         |       |       |
         v       v       v
       Child1  Child2  Child3
```

### Example

```python
class Employee:

    def login(self):

        print("Employee logged in")


class Engineer(Employee):

    def write_code(self):

        print("Writing code")


class Manager(Employee):

    def manage_team(self):

        print("Managing team")


class Designer(Employee):

    def design_ui(self):

        print("Designing interface")
```

Usage:

```python
engineer = Engineer()

manager = Manager()

designer = Designer()

engineer.login()

manager.login()

designer.login()
```

All child classes common login behaviour inherit karti hain.

---

## 4.5 Hybrid Inheritance

Hybrid inheritance multiple inheritance structures ka combination hota hai.

Example:

```text
             A
           /   \
          B     C
           \   /
             D
```

Python mein such structures possible hain.

Lekin multiple inheritance ke case mein method lookup order carefully understand karna important hai.

We'll study MRO shortly.

---

# 🔄 5. Method Overriding

Ab ek interesting situation.

Parent class mein `speak()` method hai.

Dog aur Cat dono speak karte hain.

But unki sound different hai.

Kya parent method ko child class mein replace kiya ja sakta hai?

YES! 😎

Is concept ko method overriding kehte hain.

## 5.1 What Is Method Overriding?

**Method overriding occurs when a child class defines a method with the same name as an inherited method, providing its own implementation.**

### Example

```python
class Animal:

    def speak(self):

        print("Animal makes a sound")


class Dog(Animal):

    def speak(self):

        print("Dog barks")


class Cat(Animal):

    def speak(self):

        print("Cat meows")


dog = Dog()

cat = Cat()

dog.speak()

cat.speak()
```

Output:

```text
Dog barks
Cat meows
```

Child class ka method inherited method ko override kar raha hai.

## 5.2 Why Method Overriding?

Because different specialised classes ko same operation ka different implementation provide karna ho sakta hai.

Example:

- `Animal.speak()`
- `Dog.speak()`
- `Cat.speak()`
- `Bird.speak()`

Same method name, different implementation.

## 5.3 Calling Parent Implementation

Sometimes child method apna behaviour add karna chahta hai, but parent implementation bhi execute karni hoti hai.

Yahan `super()` useful hai.

---

# 🧬 6. Understanding super()

`super()` Python ka built-in mechanism hai jo Method Resolution Order (MRO) ke according next class implementation access karne mein help karta hai.

Simple language:

Parent implementation ko directly hardcode kiye bina inherited method behaviour reuse kar sakte hain.

## 6.1 Basic Example

```python
class Animal:

    def speak(self):

        print("Animal makes a sound")


class Dog(Animal):

    def speak(self):

        super().speak()

        print("Dog barks")


dog = Dog()

dog.speak()
```

Output:

```text
Animal makes a sound
Dog barks
```

## 6.2 super() in Constructors

Very important!

```python
class Person:

    def __init__(self, name):

        self.name = name


class Student(Person):

    def __init__(self, name, roll_number):

        super().__init__(name)

        self.roll_number = roll_number


student = Student("Aman", 101)

print(student.name)

print(student.roll_number)
```

Output:

```text
Aman
101
```

### Explanation

Parent class `Person` name initialise karti hai.

Child class `Student` roll number initialise karti hai.

`super().__init__(name)` parent initialisation logic reuse karta hai.

### Engineering Insight

Inheritance mein parent initialisation correctly handle karna important hai.

Otherwise required parent attributes initialise nahi honge.

---

# 🧭 7. Method Resolution Order (MRO)

Ab Python multiple inheritance ka ek critical concept!

Suppose:

```python
class A:
    pass


class B:
    pass


class C(A, B):
    pass
```

Question:

Agar `A` aur `B` dono mein same method defined ho, toh `C` kis method ko use karegi?

Python ko decide karna hota hai ki methods kis order mein search honge.

Is order ko **Method Resolution Order (MRO)** kehte hain.

## 7.1 What Is MRO?

MRO defines the order in which Python searches classes for attributes and methods during inheritance-based lookup.

Python uses the C3 linearization algorithm to calculate MRO.

## 7.2 Example

```python
class A:

    def show(self):

        print("Class A")


class B(A):

    def show(self):

        print("Class B")


class C(A):

    def show(self):

        print("Class C")


class D(B, C):

    pass


obj = D()

obj.show()
```

Output:

```text
Class B
```

Why?

Because `D` ka MRO `B` ko `C` se pehle search karta hai.

## 7.3 Inspecting MRO

```python
print(D.mro())
```

Output:

```text
[<class '__main__.D'>,
 <class '__main__.B'>,
 <class '__main__.C'>,
 <class '__main__.A'>,
 <class 'object'>]
```

## 7.4 Understanding the Order

```text
          A
         / \
        B   C
         \ /
          D
```

Lookup order:

```text
D → B → C → A → object
```

## 7.5 MRO and super()

Remember:

`super()` does not simply mean "call my direct parent."

It means continue lookup after the current class in the MRO.

This distinction becomes especially important in cooperative multiple inheritance.

### Practical Example

```python
class A:

    def show(self):

        print("A")

        super().show()


class B:

    def show(self):

        print("B")

        super().show()


class C:

    def show(self):

        print("C")


class D(A, B, C):

    pass


obj = D()

obj.show()
```

Output:

```text
A
B
C
```

Here each method cooperates with the next implementation in the MRO.

### Important

Cooperative multiple inheritance works best when classes follow compatible method signatures and consistently use `super()`.

---

# 🎭 8. Understanding Polymorphism

Ab OOP ka second major pillar!

Word breakdown:

- Poly = Many.
- Morph = Forms.

Polymorphism means one interface or operation can work with different object types, with each type providing its own behaviour.

## 8.1 Definition

**Polymorphism is an OOP concept in which a common interface can represent different underlying implementations.**

Simple example:

Different animals have different sounds.

But all can support a common `speak()` operation.

## 8.2 Example

```python
class Dog:

    def speak(self):

        print("Bark")


class Cat:

    def speak(self):

        print("Meow")


class Cow:

    def speak(self):

        print("Moo")


animals = [
    Dog(),
    Cat(),
    Cow()
]


for animal in animals:

    animal.speak()
```

Output:

```text
Bark
Meow
Moo
```

Notice:

Loop ko ye jaanne ki zaroorat nahi hai ki current object Dog hai, Cat hai ya Cow.

It only expects the object to support `speak()`.

This is a practical form of polymorphic behaviour.

---

# 🔁 9. Polymorphism Through Method Overriding

Inheritance and polymorphism often work together.

```python
class Shape:

    def area(self):

        raise NotImplementedError


class Rectangle(Shape):

    def __init__(self, length, width):

        self.length = length
        self.width = width

    def area(self):

        return self.length * self.width


class Circle(Shape):

    def __init__(self, radius):

        self.radius = radius

    def area(self):

        return 3.14159 * self.radius ** 2


shapes = [
    Rectangle(10, 5),
    Circle(7)
]


for shape in shapes:

    print(shape.area())
```

Output:

```text
50
153.93791
```

Same operation:

```python
shape.area()
```

Different implementations:

- Rectangle calculates length × width.
- Circle calculates π × radius².

### Engineering Use

Rendering engines, payment processors, notification systems aur storage adapters mein common interfaces ke through different implementations use ki ja sakti hain.

---

# 🦆 10. Duck Typing

Ab Python ka ek famous concept!

**If it walks like a duck and it quacks like a duck, treat it like a duck.** 😂🦆

Python mein object ka exact class type check karne ke bajay uske supported behaviour par focus kiya ja sakta hai.

## 10.1 Definition

Duck typing is a programming approach in which an object's suitability is determined primarily by the operations it supports rather than its explicit inheritance relationship or declared type.

## 10.2 Example

```python
class Laptop:

    def start(self):

        print("Laptop starting")


class Smartphone:

    def start(self):

        print("Smartphone starting")


class Server:

    def start(self):

        print("Server starting")
```

Common function:

```python
def boot_device(device):

    device.start()
```

Usage:

```python
devices = [
    Laptop(),
    Smartphone(),
    Server()
]


for device in devices:

    boot_device(device)
```

Output:

```text
Laptop starting
Smartphone starting
Server starting
```

Function ko inheritance ki requirement nahi hai.

Bas object mein compatible `start()` operation available hona chahiye.

## 10.3 Why Duck Typing Is Useful?

- Flexible interfaces.
- Less rigid inheritance requirements.
- Easier integration of unrelated classes.
- Supports reusable functions.
- Fits Python's dynamic object model.

## 10.4 Potential Risk

Agar object expected method provide nahi karta:

```python
class Printer:
    pass


boot_device(Printer())
```

An `AttributeError` occurs because `start()` is missing.

Therefore, robust systems should validate inputs or define clear interface contracts.

---

# 🔐 11. Understanding Encapsulation

Ab third major pillar!

Suppose ek bank account hai.

Balance ₹50,000 hai.

Kya application ke kisi bhi part ko directly balance ko ₹50 crore set kar dena chahiye?

Obviously nahi! 😂

Balance update controlled operations ke through hona chahiye.

Yahi encapsulation ka motivation hai.

## 11.1 Definition

**Encapsulation is the practice of organising data and related operations within a class while controlling how the object's internal state is accessed or modified.**

Simple language:

Data aur related methods ko class mein organise karna, aur object ke internal state ko controlled interface ke through expose karna.

## 11.2 Example Without Controlled Access

```python
class BankAccount:

    def __init__(self, balance):

        self.balance = balance


account = BankAccount(1000)

account.balance = -500000
```

Problem:

Invalid balance directly assign ho gaya.

## 11.3 Controlled Access

```python
class BankAccount:

    def __init__(self, balance):

        if balance < 0:

            raise ValueError("Invalid balance")

        self.balance = balance

    def deposit(self, amount):

        if amount <= 0:

            raise ValueError("Invalid amount")

        self.balance += amount

    def withdraw(self, amount):

        if amount <= 0:

            raise ValueError("Invalid amount")

        if amount > self.balance:

            raise ValueError("Insufficient balance")

        self.balance -= amount
```

Usage:

```python
account = BankAccount(1000)

account.deposit(500)

account.withdraw(200)

print(account.balance)
```

Output:

```text
1300
```

Now updates validation methods ke through ho rahe hain.

### Important

Python encapsulation convention-based hai.

Normal attribute access completely private nahi banata. Real security boundaries require proper system-level controls.

---

# 🏷️ 12. Public, Protected and Private Naming Conventions

Python attribute naming conventions provide karta hai jo intended visibility communicate karte hain.

Three common categories:

1. Public.
2. Protected-style.
3. Private-style.

## 12.1 Public Attributes

Public attributes normal access ke liye intended hote hain.

```python
class Student:

    def __init__(self):

        self.name = "Aman"
```

Access:

```python
student = Student()

print(student.name)
```

## 12.2 Protected-Style Attributes

Single leading underscore convention indicate karta hai ki attribute internal use ke liye intended hai.

```python
class Student:

    def __init__(self):

        self._marks = 90
```

Usage:

```python
student = Student()

print(student._marks)
```

This is still accessible.

Python automatically access block nahi karta.

## 12.3 Private-Style Attributes

Double leading underscores name mangling trigger karte hain.

```python
class Student:

    def __init__(self):

        self.__marks = 90
```

Direct access:

```python
student = Student()

print(student.__marks)
```

Raises `AttributeError`.

Why?

Because Python name mangling apply karta hai.

---

# 🔍 13. Understanding Name Mangling

Name mangling Python mechanism hai jo class ke andar double-leading-underscore attribute names ko transform karta hai.

Example:

```python
class Student:

    def __init__(self):

        self.__marks = 90
```

Internally attribute name approximately:

```text
_Student__marks
```

Inspect:

```python
student = Student()

print(student._Student__marks)
```

Output:

```text
90
```

### Important

Name mangling true security-based privacy nahi hai.

It mainly helps avoid accidental name clashes, especially in inheritance.

Python mein private-style attributes convention and language mechanics ke through manage hote hain, not strict access control.

---

# 🛡️ 14. Controlled Attribute Access with Properties

Python properties provide a powerful way to manage attribute access.

Suppose balance directly expose nahi karna.

Controlled getter and setter behaviour implement kar sakte hain.

## 14.1 Using @property

```python
class BankAccount:

    def __init__(self, balance):

        self._balance = balance

    @property
    def balance(self):

        return self._balance
```

Usage:

```python
account = BankAccount(5000)

print(account.balance)
```

Output:

```text
5000
```

Notice:

We accessed `balance` like an attribute, but internally a property getter executed.

## 14.2 Adding a Setter

```python
class BankAccount:

    def __init__(self, balance):

        self._balance = balance

    @property
    def balance(self):

        return self._balance

    @balance.setter
    def balance(self, value):

        if value < 0:

            raise ValueError("Balance cannot be negative")

        self._balance = value
```

Usage:

```python
account = BankAccount(5000)

account.balance = 7000

print(account.balance)
```

Output:

```text
7000
```

Invalid update:

```python
account.balance = -1000
```

Raises:

```text
ValueError: Balance cannot be negative
```

## 14.3 Why Properties Are Useful

- Input validation.
- Controlled state updates.
- Computed attributes.
- Backward-compatible API design.
- Read-only attribute interfaces.

### Engineering Insight

Properties allow a class to expose a clean interface without exposing every internal implementation detail.

---

# 🏢 15. Industry Reality Check — Payment Processing System

Now imagine karo ek hypothetical payment application develop ho rahi hai.

Requirements:

- Different payment methods.
- Common payment operation.
- Amount validation.
- Different payment implementations.
- Controlled transaction state.

## Step 1 — Identify Common Behaviour

All payment methods need a common operation:

```python
pay(amount)
```

Possible implementations:

- Card payment.
- UPI payment.
- Wallet payment.

## Step 2 — Design Base Class

```python
class PaymentMethod:

    def pay(self, amount):

        raise NotImplementedError
```

## Step 3 — Implement Specialised Classes

```python
class CardPayment(PaymentMethod):

    def pay(self, amount):

        print("Processing card payment:", amount)


class UPIPayment(PaymentMethod):

    def pay(self, amount):

        print("Processing UPI payment:", amount)


class WalletPayment(PaymentMethod):

    def pay(self, amount):

        print("Processing wallet payment:", amount)
```

## Step 4 — Use Polymorphism

```python
def process_payment(payment_method, amount):

    if amount <= 0:

        raise ValueError("Invalid payment amount")

    payment_method.pay(amount)


methods = [
    CardPayment(),
    UPIPayment(),
    WalletPayment()
]


for method in methods:

    process_payment(method, 500)
```

Output:

```text
Processing card payment: 500
Processing UPI payment: 500
Processing wallet payment: 500
```

## Step 5 — Engineering Analysis

| Engineering Concern | Possible Solution |
|---|---|
| Different payment implementations | Polymorphism |
| Common operation contract | Base class or protocol |
| Invalid amount | Validation |
| Sensitive payment details | Secure data handling |
| Duplicate transactions | Idempotency |
| Failed payment | Error handling and recovery |
| Transaction history | Persistent storage |
| Concurrent updates | Transaction management |

### Important Production Reality

This is only a simplified educational model.

A real payment system requires authentication, authorization, secure credential handling, transaction integrity, idempotency, audit logging, regulatory compliance and integration with payment providers.

Inheritance alone does not provide payment security.

---

# ⚖️ 16. Inheritance vs Composition

Ab ek important engineering design decision!

Suppose ek Car hai.

Car Engine se related hai.

Should `Car` inherit from `Engine`?

No!

Car is not an Engine.

Car has an Engine.

This relationship is better represented through composition.

## 16.1 Inheritance — IS-A Relationship

```text
Dog IS-A Animal
Car IS-A Vehicle
Manager IS-A Employee
```

## 16.2 Composition — HAS-A Relationship

```text
Car HAS-A Engine
Computer HAS-A Processor
Smartphone HAS-A Camera
```

## 16.3 Composition Example

```python
class Engine:

    def start(self):

        print("Engine started")


class Car:

    def __init__(self):

        self.engine = Engine()

    def start(self):

        self.engine.start()

        print("Car is ready")
```

Usage:

```python
car = Car()

car.start()
```

Output:

```text
Engine started
Car is ready
```

### Engineering Rule

Use inheritance when a genuine specialisation relationship exists.

Use composition when one object contains or collaborates with another object.

**Prefer composition when it produces simpler and more flexible designs.**

---

# 🧪 17. Practical Programming Laboratory

Now hands-on time! 💻🔥

## Lab 1 — Single Inheritance

Create:

- Animal parent class.
- Dog child class.

Implement common and specialised methods.

## Lab 2 — Multiple Inheritance

Create:

- Camera.
- MusicPlayer.
- Smartphone.

Combine both capabilities in Smartphone.

## Lab 3 — Multilevel Inheritance

Create:

- Person.
- Employee.
- Manager.

Demonstrate inherited attributes and methods.

## Lab 4 — Hierarchical Inheritance

Create:

- Vehicle.
- Car.
- Bike.
- Truck.

## Lab 5 — Method Overriding

Create a Shape parent class.

Override `area()` in Rectangle and Circle.

## Lab 6 — super()

Create a Person class and Student child class.

Initialise parent and child attributes using `super()`.

## Lab 7 — MRO

Create a diamond inheritance structure.

Inspect:

```python
ClassName.mro()
```

## Lab 8 — Polymorphism

Create multiple notification classes:

- EmailNotification.
- SMSNotification.
- PushNotification.

Implement a common `send()` method.

## Lab 9 — Duck Typing

Create unrelated classes that support a common operation.

Pass them to one function.

## Lab 10 — Encapsulation

Create a BankAccount class.

Implement controlled balance updates using properties.

---

# ⚠️ 18. Common Mistakes and Debugging

## Mistake 1 — Forgetting Parent Initialisation

Incorrect:

```python
class Person:

    def __init__(self, name):

        self.name = name


class Student(Person):

    def __init__(self, roll):

        self.roll = roll
```

Here parent `__init__()` never executes.

Correct:

```python
class Student(Person):

    def __init__(self, name, roll):

        super().__init__(name)

        self.roll = roll
```

## Mistake 2 — Incorrect Multiple Inheritance Assumptions

Don't assume Python always searches the class written first in every possible context.

Understand MRO.

## Mistake 3 — Confusing Overriding and Overloading

Method overriding replaces inherited method behaviour in a subclass.

Python does not support traditional signature-based method overloading in the same way as languages such as Java or C++.

## Mistake 4 — Assuming _attribute Is Private

A single underscore is a convention, not an access restriction.

## Mistake 5 — Assuming __attribute Is Fully Secure

Double underscore triggers name mangling, not security-based privacy.

## Mistake 6 — Overusing Inheritance

A deep inheritance hierarchy can become difficult to maintain.

## Mistake 7 — Ignoring Duck Typing Errors

A function expecting `start()` will fail if the supplied object doesn't support that operation.

## Mistake 8 — Incorrect Use of super()

Remember that `super()` follows MRO.

It is not merely a hardcoded direct-parent call.

---

# 🎓 19. AKTU Examination Preparation

Exam preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define inheritance.
2. What is a parent class?
3. What is a child class?
4. Define single inheritance.
5. Define multiple inheritance.
6. What is multilevel inheritance?
7. What is hierarchical inheritance?
8. What is hybrid inheritance?
9. Define method overriding.
10. What is `super()`?
11. Define polymorphism.
12. What is duck typing?
13. Define encapsulation.
14. What is name mangling?
15. Differentiate public and private-style attributes.
16. What is MRO?
17. What is composition?
18. What is the difference between IS-A and HAS-A?

## Important Long Answer Questions

1. Explain inheritance with suitable Python programs.
2. Explain different types of inheritance.
3. Explain method overriding with an example.
4. Explain the use of `super()`.
5. Explain Method Resolution Order in Python.
6. Explain polymorphism with examples.
7. Explain duck typing in Python.
8. Explain encapsulation and its implementation.
9. Differentiate public, protected-style and private-style attributes.
10. Explain properties and controlled attribute access.
11. Differentiate inheritance and composition.
12. Develop a payment system using polymorphism.

## Important Programming Questions

1. Implement single inheritance.
2. Implement multiple inheritance.
3. Implement multilevel inheritance.
4. Implement hierarchical inheritance.
5. Demonstrate method overriding.
6. Demonstrate `super()`.
7. Demonstrate MRO.
8. Implement polymorphism using different classes.
9. Implement duck typing.
10. Create a BankAccount class with encapsulation.

---

# 🎤 20. Interview Preparation

### Q1. What is inheritance?

Inheritance allows one class to derive attributes and methods from another class.

### Q2. What is method overriding?

When a child class defines a method with the same name as an inherited method and provides its own implementation.

### Q3. What is super()?

It provides access to the next implementation in the class's MRO.

### Q4. Does Python support multiple inheritance?

Yes. A class can inherit from multiple base classes.

### Q5. What is MRO?

Method Resolution Order defines the order in which Python searches classes for attributes and methods.

### Q6. What algorithm does Python use for MRO?

Python uses C3 linearization.

### Q7. What is polymorphism?

It allows different object types to be used through a common interface with different implementations.

### Q8. What is duck typing?

It focuses on supported object behaviour rather than requiring a specific inheritance relationship.

### Q9. What is encapsulation?

It organises data and behaviour while providing controlled access to internal object state.

### Q10. Does Python support private variables?

Python supports double-leading-underscore name mangling, but it does not enforce strict private access control.

### Q11. What is name mangling?

A mechanism that transforms double-leading-underscore attribute names inside a class to reduce accidental naming conflicts.

### Q12. What is the difference between inheritance and composition?

Inheritance models an IS-A relationship, whereas composition models a HAS-A relationship.

### Q13. What is method overloading?

Traditional signature-based method overloading is not directly supported in the same way as Java or C++; Python commonly uses default arguments, variable arguments or other dispatch mechanisms.

### Q14. Why is composition often preferred?

It can reduce tight coupling and make systems more flexible than deep inheritance hierarchies.

---

# 🧩 21. Knowledge Check — MCQs

**Q1. Which concept allows a child class to reuse parent functionality?**

A. Encapsulation  
B. Inheritance  
C. Iteration  
D. Recursion

**Q2. Which inheritance allows a class to inherit from multiple parents?**

A. Single  
B. Multilevel  
C. Multiple  
D. Hierarchical

**Q3. What is method overriding?**

A. Deleting a method  
B. Redefining an inherited method in a child class  
C. Creating a variable  
D. Calling a static method

**Q4. Which function helps access the next implementation in MRO?**

A. `parent()`  
B. `super()`  
C. `base()`  
D. `inherit()`

**Q5. Which algorithm is used for Python MRO?**

A. Dijkstra  
B. C3 linearization  
C. Binary search  
D. Merge sort

**Q6. What does polymorphism mean?**

A. One object only  
B. Many forms  
C. Data deletion  
D. Memory allocation

**Q7. Which concept focuses on supported behaviour rather than explicit type relationships?**

A. Duck typing  
B. Recursion  
C. Encapsulation  
D. Compilation

**Q8. What does a single leading underscore indicate by convention?**

A. Public-only access  
B. Internal-use intent  
C. Syntax error  
D. Constant value

**Q9. What does double-leading-underscore naming trigger?**

A. Inheritance  
B. Name mangling  
C. Recursion  
D. Compilation

**Q10. Which relationship is represented by composition?**

A. IS-A  
B. HAS-A  
C. IS-NOT  
D. NONE

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | B |
| Q4 | B |
| Q5 | B |
| Q6 | B |
| Q7 | A |
| Q8 | B |
| Q9 | B |
| Q10 | B |

---

# 🚀 22. Engineering Challenges

Ab actual engineering thinking test karte hain! 🧠🔥

## Challenge 1 — University Management System

Create:

- Person.
- Student.
- Teacher.
- Professor.

Identify common and specialised behaviour.

## Challenge 2 — Notification Architecture

Implement:

- EmailNotification.
- SMSNotification.
- PushNotification.

Use a common interface.

## Challenge 3 — Device Architecture

Implement:

- Device.
- Smartphone.
- Laptop.
- Tablet.

Use inheritance where appropriate and composition for device components.

## Challenge 4 — Payment Processing

Implement:

- CardPayment.
- UPIPayment.
- WalletPayment.

Use polymorphism.

## Challenge 5 — Secure Bank Account Model

Implement:

- Controlled balance access.
- Deposit.
- Withdrawal.
- Validation.
- Read-only account identifier.

## Challenge 6 — MRO Explorer

Create a diamond inheritance structure.

Print the MRO and explain method execution order.

## Challenge 7 — Companion OS Domain Design

Design simple classes:

- User.
- Device.
- Session.
- Message.
- Notification.

Decide:

- Which relationships are inheritance?
- Which relationships are composition?
- Which methods should be polymorphic?
- Which state should be controlled?

Document your design decisions.

---

# 🏁 23. Chapter Mastery Checklist

Before moving to Chapter 23, confirm:

- [ ] I can define inheritance.
- [ ] I can create parent and child classes.
- [ ] I understand single inheritance.
- [ ] I understand multiple inheritance.
- [ ] I understand multilevel inheritance.
- [ ] I understand hierarchical inheritance.
- [ ] I understand hybrid inheritance.
- [ ] I can implement method overriding.
- [ ] I can use `super()`.
- [ ] I understand MRO.
- [ ] I understand C3 linearization.
- [ ] I can explain polymorphism.
- [ ] I can implement duck typing.
- [ ] I understand encapsulation.
- [ ] I understand public attributes.
- [ ] I understand protected-style naming.
- [ ] I understand private-style naming.
- [ ] I understand name mangling.
- [ ] I can implement properties.
- [ ] I can distinguish inheritance and composition.

---

# 🔗 24. References & Further Learning

1. [Python Official Documentation — Inheritance](https://docs.python.org/3/tutorial/classes.html#inheritance)
2. [Python Official Documentation — Multiple Inheritance](https://docs.python.org/3/tutorial/classes.html#multiple-inheritance)
3. [Python Official Documentation — super()](https://docs.python.org/3/library/functions.html#super)
4. [Python Official Documentation — Method Resolution Order](https://docs.python.org/3/howto/mro.html)
5. [Python Official Documentation — Properties](https://docs.python.org/3/library/functions.html#property)
6. [Python Official Documentation — Data Model](https://docs.python.org/3/reference/datamodel.html)

---

# 🎉 Chapter 22 Complete!

AREYYYY BHAIIII! 😂🔥

Aaj tumne OOP ke three major concepts explore kar liye.

Quick revision:

| Concept | Meaning |
|---|---|
| Inheritance | Existing class functionality derive karna |
| Parent Class | Base class |
| Child Class | Derived class |
| Overriding | Inherited method ki implementation redefine karna |
| `super()` | Next implementation in MRO access karna |
| MRO | Method lookup order |
| Polymorphism | Common interface, different implementations |
| Duck Typing | Behaviour-based compatibility |
| Encapsulation | Controlled access to object state |
| Name Mangling | Double-leading-underscore name transformation |
| Composition | HAS-A relationship |

## 🧠 Today's Engineering Takeaway

Inheritance helps reuse and specialise behaviour.

Polymorphism allows different implementations to work through a common interface.

Encapsulation helps maintain valid object state through controlled interfaces.

But remember:

**More inheritance does not automatically mean better architecture.**

Use composition when relationships are HAS-A, keep interfaces clear and avoid unnecessary class hierarchies.

---

# ⏭️ Coming Next: Chapter 23 — Abstraction, Composition & Special Methods

Next chapter mein hum explore karenge:

- Abstraction.
- Abstract Base Classes.
- `abc` module.
- `@abstractmethod`.
- Interfaces and contracts.
- Composition.
- Aggregation.
- Special methods.
- Operator overloading.
- `__str__()`.
- `__repr__()`.
- `__len__()`.
- `__eq__()`.
- Context manager special methods.
- Practical software architecture.

Abhi tumne inheritance aur polymorphism seekha.

Next chapter mein professional class design aur Python's object model ko aur deeply samjhenge! 🚀❤️
