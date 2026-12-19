# 🐍 Chapter 20 — Introduction to Object-Oriented Programming

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 20 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** OOP Fundamentals, Procedural vs Object-Oriented Programming, Classes, Objects, Attributes, Methods, `self` & Real-World Modelling

---

# 🎯 1. Learning Objectives

Welcome back, Python engineers! 😂🔥

Aaj hum Python programming ka ek important paradigm explore karenge: **Object-Oriented Programming (OOP)**.

Chapter 19 mein humne filesystem management, context managers aur resource management seekha.

Ab hum apne programs ko objects aur classes ke through structure karna seekhenge.

## By the End of This Chapter

You will understand:

- What is Object-Oriented Programming?
- Why OOP exists.
- Programming paradigms.
- Procedural vs Object-Oriented Programming.
- Real-world modelling.
- What is a class?
- What is an object?
- Attributes and methods.
- Instance attributes.
- Class attributes.
- Object creation.
- The `self` parameter.
- Instance methods.
- Class-level concepts.
- Object state and behaviour.
- Multiple objects.
- Object identity.
- Object references.
- Mutable object behaviour.
- Basic OOP design principles.
- Industry applications of OOP.

---

# 🧠 2. What Is Object-Oriented Programming?

Let's start with a simple real-world example.

Tumhare paas ek smartphone hai. 📱

Smartphone ki kuch properties hoti hain:

- Brand.
- Model.
- Storage.
- Battery percentage.
- Operating system.

Aur kuch behaviours hote hain:

- Make a call.
- Send a message.
- Capture a photo.
- Play music.
- Connect to Wi-Fi.

Notice something?

Ek real-world entity ke paas **data bhi hota hai aur behaviour bhi**.

Programming mein isi idea ko model karne ke liye Object-Oriented Programming use hoti hai.

## 2.1 Definition

**Object-Oriented Programming is a programming paradigm that organises software around objects, which combine data and related behaviour.**

Simple language mein:

- Data ko attributes ke through represent karte hain.
- Behaviour ko methods ke through represent karte hain.
- Objects ko classes ke basis par create karte hain.

## 2.2 Real-World Example

Consider a smartphone:

```text
             SMARTPHONE
                 |
       ┌─────────┴─────────┐
       |                   |
       v                   v
     DATA              BEHAVIOUR
       |                   |
   Brand               Make Call
   Model               Send Message
   Battery             Capture Photo
   Storage             Play Music
```

Python mein is concept ko implement kar sakte hain.

```python
class Smartphone:

    def make_call(self):
        print("Calling...")

    def send_message(self):
        print("Sending message...")
```

Yahan `Smartphone` ek class hai.

Iske andar methods define kiye gaye hain.

Abhi actual smartphone object create nahi hua. Wo aage samjhenge.

---

# 🏢 3. Why Does OOP Exist?

Ab ek important question.

Python mein functions already available hain.

Toh classes aur objects ki zaroorat hi kya hai? 🤔

Let's understand the problem.

## 3.1 Problem Without OOP

Suppose tum student management application bana rahe ho.

Har student ke liye:

```python
student1_name = "Aman"
student1_roll = 101
student1_marks = 90

student2_name = "Rahul"
student2_roll = 102
student2_marks = 85

student3_name = "Sneha"
student3_roll = 103
student3_marks = 95
```

Ab total 1,000 students ho gaye.

Kya har student ke liye separate variables create karoge? 😂

Technically possible hai, but maintain karna difficult ho jayega.

Functions add karne par bhi data organisation ka issue remain kar sakta hai.

Example:

```python
def display_student(name, roll, marks):

    print("Name:", name)
    print("Roll:", roll)
    print("Marks:", marks)
```

Call:

```python
display_student(
    student1_name,
    student1_roll,
    student1_marks
)
```

Ye small programs ke liye fine hai.

Lekin large applications mein related data aur behaviour ko organise karna useful hota hai.

## 3.2 OOP-Based Solution

```python
class Student:

    def display(self):

        print("Student details")
```

Ab har student ka independent object create kar sakte hain.

```python
student1 = Student()
student2 = Student()
student3 = Student()
```

Each object can maintain its own state.

## 3.3 Why OOP Is Useful

| Benefit | Explanation |
|---|---|
| Organisation | Related data and behaviour together |
| Reusability | Classes can be reused |
| Modularity | Software can be divided into components |
| Maintainability | Related logic stays organised |
| Modelling | Real-world entities can be represented |
| Extensibility | New behaviour can be added systematically |

### Important Engineering Insight

OOP automatically code ko better nahi banata.

Poorly designed classes complex software create kar sakti hain.

OOP tab useful hai jab objects aur their relationships problem domain ko naturally represent karte hain.

---

# 🧩 4. Understanding Programming Paradigms

OOP samajhne se pehle programming paradigm ka concept clear karte hain.

## 4.1 What Is a Programming Paradigm?

A programming paradigm is a general approach or style of organising and writing programs.

Different paradigms different ways of thinking provide karte hain.

Common paradigms:

1. Procedural Programming.
2. Object-Oriented Programming.
3. Functional Programming.
4. Logic Programming.

Python multiple programming paradigms support karta hai.

## 4.2 Procedural Programming

Procedural programming mein program procedures ya functions ke around organise hota hai.

Example:

```python
def add(a, b):

    return a + b


def subtract(a, b):

    return a - b


result = add(10, 20)

print(result)
```

Yahan focus functions aur execution steps par hai.

## 4.3 Object-Oriented Programming

OOP mein related data aur behaviour objects ke through organise hote hain.

```python
class Calculator:

    def add(self, a, b):

        return a + b

    def subtract(self, a, b):

        return a - b


calculator = Calculator()

print(calculator.add(10, 20))
```

Yahan calculator functionality ek class ke andar organised hai.

## 4.4 Functional Programming

Functional programming functions, expressions aur transformations par focus karti hai.

Example:

```python
numbers = [1, 2, 3, 4, 5]

squares = list(
    map(lambda number: number ** 2, numbers)
)

print(squares)
```

Output:

```text
[1, 4, 9, 16, 25]
```

Python functional programming concepts bhi support karta hai.

## 4.5 Comparison

| Feature | Procedural | OOP | Functional |
|---|---|---|---|
| Main focus | Procedures/functions | Objects | Functions and expressions |
| Data organisation | Separate variables/data structures | Object state | Values and transformations |
| Reusability | Functions | Classes and composition | Function composition |
| State management | Explicit variables | Object state | Often minimised |
| Common use | Scripts and algorithms | Large domain-oriented systems | Data transformations |

### Important

Real-world software often paradigms combine karta hai.

Professional Python applications purely OOP ya purely procedural hona necessary nahi hai.

**Choose the programming style that makes the problem easiest to understand and maintain.**

---

# 🏗️ 5. Understanding Classes

Ab actual OOP implementation start karte hain! 🔥

## 5.1 What Is a Class?

A class is a blueprint or definition that describes the attributes and behaviour associated with objects.

Simple example:

Suppose ek house design hai.

Us design mein define hai:

- Number of rooms.
- Number of doors.
- Number of windows.
- Paint colour.

Ye design class ke similar hai.

Actual houses us design se construct kiye ja sakte hain.

```text
             CLASS
          House Design
               |
       ┌───────┼───────┐
       |       |       |
       v       v       v
     House1  House2  House3
     Object  Object  Object
```

## 5.2 Python Class Syntax

```python
class ClassName:

    # Attributes

    # Methods

    pass
```

Example:

```python
class Student:

    pass
```

Yahan `Student` naam ki class define hui hai.

`pass` empty block ke liye placeholder hai.

## 5.3 Naming Convention

Python mein class names ke liye generally CapWords convention use hoti hai.

Correct:

```python
class Student:
    pass


class BankAccount:
    pass


class Smartphone:
    pass
```

Avoid:

```python
class student:
    pass
```

Lowercase class names syntactically valid hain, lekin standard convention CapWords hai.

---

# 🎯 6. Understanding Objects

Class define karna aur object create karna different operations hain.

Class ek definition hai.

Object us class ka concrete instance hai.

## 6.1 What Is an Object?

**An object is an instance of a class that has identity, state and behaviour.**

Three important concepts:

| Concept | Meaning |
|---|---|
| Identity | Object ki unique identity |
| State | Object ke current data |
| Behaviour | Object ke available operations |

## 6.2 Creating an Object

Example:

```python
class Student:

    pass


student1 = Student()
```

Yahan:

- `Student` class hai.
- `Student()` object creation expression hai.
- `student1` ek reference name hai jo created object ko refer karta hai.

## 6.3 Creating Multiple Objects

```python
class Student:

    pass


student1 = Student()

student2 = Student()

student3 = Student()
```

Ab three separate objects create hue.

```text
             Student Class
                   |
        ┌──────────┼──────────┐
        |          |          |
        v          v          v
     Object 1   Object 2   Object 3
     student1   student2   student3
```

Each object ki independent identity hoti hai.

## 6.4 Checking Object Type

```python
class Student:
    pass


student1 = Student()

print(type(student1))
```

Output:

```text
<class '__main__.Student'>
```

`__main__` indicate karta hai ki class current main module mein defined hai.

## 6.5 Checking Object Identity

```python
class Student:
    pass


student1 = Student()

student2 = Student()

print(id(student1))
print(id(student2))
```

Different objects ki identities different hoti hain during their overlapping lifetimes.

`id()` object identity ka integer representation return karta hai. Is value ko universally memory address assume nahi karna chahiye.

---

# 📦 7. Understanding Attributes

Ab class ke andar data store karna seekhenge.

Attributes object ya class se associated data values hote hain.

Two important categories:

1. Instance Attributes.
2. Class Attributes.

## 7.1 Instance Attributes

Instance attributes particular object ka state represent karte hain.

Example:

```python
class Student:

    def display(self):

        print(self.name)


student1 = Student()

student1.name = "Aman"

student1.display()
```

Output:

```text
Aman
```

Yahan:

```python
student1.name = "Aman"
```

Instance attribute create karta hai.

## 7.2 Multiple Instance Attributes

```python
class Student:

    pass


student1 = Student()

student1.name = "Aman"
student1.roll_number = 101
student1.marks = 90


student2 = Student()

student2.name = "Rahul"
student2.roll_number = 102
student2.marks = 85
```

Now:

```python
print(student1.name)
print(student2.name)
```

Output:

```text
Aman
Rahul
```

Each object maintains its own attributes.

## 7.3 Instance Attributes Diagram

```text
             Student Class
                   |
          ┌────────┴────────┐
          |                 |
          v                 v
       Student1          Student2
          |                 |
      name=Aman          name=Rahul
      roll=101           roll=102
      marks=90           marks=85
```

---

# 🏗️ 8. The __init__() Method

Ab ek important problem.

Har object create karne ke baad manually attributes assign karna tedious hai.

Example:

```python
student1 = Student()

student1.name = "Aman"
student1.roll = 101
student1.marks = 90
```

Suppose 1,000 objects create karne hain.

Better approach?

Object creation ke time initial values assign kar do.

Yahin `__init__()` method useful hota hai.

## 8.1 What Is __init__()?

`__init__()` is a special method that initialises an object's state after the object has been created.

Example:

```python
class Student:

    def __init__(self):

        self.name = "Unknown"
        self.roll = 0
        self.marks = 0
```

Object:

```python
student1 = Student()

print(student1.name)
print(student1.roll)
print(student1.marks)
```

Output:

```text
Unknown
0
0
```

## 8.2 Constructor vs Initializer

Important technical distinction:

Python object creation generally involves:

- `__new__()` — Creates and returns the object.
- `__init__()` — Initialises the created object.

Students commonly call `__init__()` a constructor, especially in introductory courses.

Strictly speaking, `__new__()` is responsible for object creation, while `__init__()` performs initialisation.

## 8.3 Parameterised __init__()

```python
class Student:

    def __init__(self, name, roll, marks):

        self.name = name
        self.roll = roll
        self.marks = marks
```

Object creation:

```python
student1 = Student("Aman", 101, 90)

student2 = Student("Rahul", 102, 85)
```

Display:

```python
print(student1.name)
print(student2.name)
```

Output:

```text
Aman
Rahul
```

## 8.4 Understanding self

BHAI, ye OOP ka most important beginner concept hai! 😂🔥

`self` current instance ko refer karne wala conventional parameter name hai.

Example:

```python
class Student:

    def __init__(self, name):

        self.name = name
```

Here:

- `self` current object ko refer karta hai.
- `name` incoming parameter hai.
- `self.name` object ka attribute hai.

Object:

```python
student1 = Student("Aman")
```

Conceptually Python instance method ko object ke through call karte waqt instance argument automatically pass karta hai.

```python
student1.__init__("Aman")
```

Ye sirf conceptual illustration hai. Normal object initialisation ke liye `Student("Aman")` use karo, manually `__init__()` call nahi.

## 8.5 Why Is self Required?

Suppose:

```python
class Student:

    def display(self):

        print(self.name)
```

Two objects:

```python
student1 = Student()
student2 = Student()

student1.name = "Aman"
student2.name = "Rahul"

student1.display()
student2.display()
```

Output:

```text
Aman
Rahul
```

`self` ki wajah se method ko pata chalta hai ki kis object ka data access karna hai.

### Important

`self` Python keyword nahi hai.

Ye conventionally use kiya jane wala parameter name hai.

Technically another name possible hai, but `self` use karna standard practice hai.

---

# ⚙️ 9. Understanding Methods

Attributes data represent karte hain.

Methods object-associated behaviour represent karte hain.

## 9.1 What Is a Method?

A method is a function defined inside a class and generally called through a class instance or class itself, depending on its type.

Example:

```python
class Student:

    def study(self):

        print("Student is studying")
```

Object:

```python
student1 = Student()

student1.study()
```

Output:

```text
Student is studying
```

## 9.2 Instance Methods

Instance methods object ke state ke saath operate karte hain.

Example:

```python
class Student:

    def __init__(self, name, marks):

        self.name = name
        self.marks = marks

    def display(self):

        print("Name:", self.name)

        print("Marks:", self.marks)
```

Usage:

```python
student1 = Student("Aman", 90)

student1.display()
```

Output:

```text
Name: Aman
Marks: 90
```

## 9.3 Methods That Modify State

```python
class BankAccount:

    def __init__(self, balance):

        self.balance = balance

    def deposit(self, amount):

        self.balance += amount

    def display_balance(self):

        print("Balance:", self.balance)
```

Usage:

```python
account = BankAccount(1000)

account.deposit(500)

account.display_balance()
```

Output:

```text
Balance: 1500
```

Yahan `deposit()` method object ka state modify karta hai.

---

# 🧮 10. Complete Class and Object Example

Ab ek complete student management example build karte hain.

```python
class Student:

    def __init__(self, name, roll_number, marks):

        self.name = name
        self.roll_number = roll_number
        self.marks = marks

    def display_details(self):

        print("Name:", self.name)

        print("Roll Number:", self.roll_number)

        print("Marks:", self.marks)

    def is_passed(self):

        return self.marks >= 40


student1 = Student(
    "Aman",
    101,
    90
)

student2 = Student(
    "Rahul",
    102,
    35
)


student1.display_details()

print("Passed:", student1.is_passed())

print()

student2.display_details()

print("Passed:", student2.is_passed())
```

Output:

```text
Name: Aman
Roll Number: 101
Marks: 90
Passed: True

Name: Rahul
Roll Number: 102
Marks: 35
Passed: False
```

## Understanding the Structure

| Component | Purpose |
|---|---|
| `Student` | Class |
| `student1` | Object reference |
| `student2` | Object reference |
| `name` | Instance attribute |
| `roll_number` | Instance attribute |
| `marks` | Instance attribute |
| `display_details()` | Instance method |
| `is_passed()` | Instance method |
| `__init__()` | Initialisation method |

---

# 🏷️ 11. Class Attributes vs Instance Attributes

Ab ek important distinction.

Suppose university mein 1,000 students hain.

Har student ka:

- Name different.
- Roll number different.
- Marks different.

Lekin university name same hai.

Kya har student object mein university name separately store karna necessary hai?

Not necessarily.

Yahan class attributes useful hain.

## 11.1 What Is a Class Attribute?

A class attribute is an attribute defined on a class and shared through the class's attribute lookup by its instances, unless an instance overrides it.

Example:

```python
class Student:

    university = "AKTU"

    def __init__(self, name):

        self.name = name
```

Objects:

```python
student1 = Student("Aman")

student2 = Student("Rahul")

print(student1.university)
print(student2.university)
```

Output:

```text
AKTU
AKTU
```

## 11.2 Instance vs Class Attributes

```python
class Student:

    university = "AKTU"

    def __init__(self, name, roll):

        self.name = name
        self.roll = roll
```

```python
student1 = Student("Aman", 101)

student2 = Student("Rahul", 102)
```

| Attribute | Type |
|---|---|
| `university` | Class attribute |
| `name` | Instance attribute |
| `roll` | Instance attribute |

## 11.3 Accessing Class Attributes

```python
print(Student.university)
```

Output:

```text
AKTU
```

Class attributes can be accessed using the class itself.

## 11.4 Instance Override

```python
class Student:

    university = "AKTU"


student1 = Student()

student2 = Student()

student1.university = "Other University"
```

Now:

```python
print(student1.university)

print(student2.university)

print(Student.university)
```

Output:

```text
Other University
AKTU
AKTU
```

Why?

`student1.university = ...` created an instance attribute that shadows the class attribute during instance attribute lookup.

Original class attribute remains unchanged.

## 11.5 Mutable Class Attribute Trap

Bhai, ye bahut common bug hai! 😂

Consider:

```python
class Student:

    subjects = []

    def add_subject(self, subject):

        self.subjects.append(subject)
```

Objects:

```python
student1 = Student()

student2 = Student()

student1.add_subject("Python")

student2.add_subject("C")
```

Now:

```python
print(student1.subjects)

print(student2.subjects)
```

Output:

```text
['Python', 'C']
['Python', 'C']
```

Dono objects same class-level list access kar rahe hain.

Agar independent lists chahiye:

```python
class Student:

    def __init__(self):

        self.subjects = []
```

Now each object gets its own list.

### Golden Rule

Mutable data that belongs independently to each object should generally be initialised as an instance attribute.

---

# 🔁 12. Multiple Objects and Independent State

Ab ek important concept reinforce karte hain.

```python
class BankAccount:

    def __init__(self, owner, balance):

        self.owner = owner
        self.balance = balance

    def deposit(self, amount):

        self.balance += amount

    def withdraw(self, amount):

        if amount <= self.balance:

            self.balance -= amount

        else:

            print("Insufficient balance")
```

Create objects:

```python
account1 = BankAccount("Aman", 5000)

account2 = BankAccount("Rahul", 3000)
```

Operations:

```python
account1.deposit(1000)

account2.withdraw(500)
```

Display:

```python
print(account1.balance)

print(account2.balance)
```

Output:

```text
6000
2500
```

Each object maintains independent state.

### Engineering Connection

Banking software, user management systems aur inventory applications mein independent entity state important hota hai.

Real financial applications mein transaction handling, concurrency, precision, authentication aur persistence jaise additional concerns bhi required hote hain.

---

# 🧬 13. Objects, References and Identity

Ab thoda deeper Python behaviour samjhenge.

Python mein variable names objects ko reference karte hain.

Example:

```python
class Student:

    pass


student1 = Student()

student2 = student1
```

Kya two objects create hue?

No!

Only one object create hua.

Both names same object ko reference kar rahe hain.

```text
       student1 ─────┐
                     |
                     v
                  Object
                     ^
                     |
       student2 ─────┘
```

Check:

```python
print(student1 is student2)
```

Output:

```text
True
```

## 13.1 Creating Independent Objects

```python
student1 = Student()

student2 = Student()

print(student1 is student2)
```

Output:

```text
False
```

## 13.2 Modifying Through Another Reference

```python
class Student:

    def __init__(self, name):

        self.name = name


student1 = Student("Aman")

student2 = student1

student2.name = "Rahul"

print(student1.name)
```

Output:

```text
Rahul
```

Why?

Because both names refer to the same object.

This is an important Python concept.

---

# 🧱 14. Object State and Behaviour

Every object can be understood through two major aspects:

1. State.
2. Behaviour.

Example:

```python
class Laptop:

    def __init__(self, brand, battery):

        self.brand = brand
        self.battery = battery

    def charge(self, amount):

        self.battery += amount

    def display(self):

        print(self.brand)

        print(self.battery)
```

Object:

```python
laptop = Laptop("Lenovo", 40)
```

Initial state:

```text
Brand: Lenovo
Battery: 40
```

Operation:

```python
laptop.charge(30)
```

New state:

```text
Brand: Lenovo
Battery: 70
```

The object's state changed through its behaviour.

### Important Design Idea

Methods should represent meaningful operations associated with the object.

Avoid creating classes that merely group unrelated functions without a clear responsibility.

---

# 🏛️ 15. Real-World Modelling with OOP

Ab ek practical design exercise!

Suppose tum Companion OS jaisa application build kar rahe ho.

System mein different entities hain:

- User.
- Device.
- Message.
- Notification.
- Session.

In entities ko classes ke through model kar sakte hain.

## 15.1 User Class

```python
class User:

    def __init__(self, username, email):

        self.username = username
        self.email = email

    def display_profile(self):

        print("Username:", self.username)

        print("Email:", self.email)
```

## 15.2 Device Class

```python
class Device:

    def __init__(self, device_name, platform):

        self.device_name = device_name
        self.platform = platform

    def display_device(self):

        print("Device:", self.device_name)

        print("Platform:", self.platform)
```

## 15.3 Message Class

```python
class Message:

    def __init__(self, sender, content):

        self.sender = sender
        self.content = content

    def display_message(self):

        print(self.sender, ":", self.content)
```

## 15.4 Creating Objects

```python
user = User(
    "Aman",
    "aman@example.com"
)

device = Device(
    "Android Phone",
    "Android"
)

message = Message(
    "Aman",
    "Hello from Companion OS"
)


user.display_profile()

device.display_device()

message.display_message()
```

### Engineering Observation

Real applications mein classes aur objects domain entities ko represent kar sakte hain.

However, production systems mein validation, database mapping, authentication, encryption aur API boundaries separately design karne padte hain.

A class alone secure system nahi banati.

---

# 🏢 16. Industry Reality Check — Device Management System

Ab ek hypothetical engineering simulation! 😂🔥

Imagine karo ek company device management software develop kar rahi hai.

Requirements:

- Multiple devices register karna.
- Device name store karna.
- Operating system store karna.
- Battery percentage maintain karna.
- Device status display karna.

## Step 1 — Understand the Domain

Device entity:

```text
Device
  |
  ├── Name
  ├── Platform
  ├── Battery
  └── Status
```

## Step 2 — Design the Class

```python
class Device:

    def __init__(self, name, platform, battery):

        self.name = name
        self.platform = platform
        self.battery = battery

    def charge(self, amount):

        self.battery = min(
            100,
            self.battery + amount
        )

    def display_status(self):

        print("Device:", self.name)

        print("Platform:", self.platform)

        print("Battery:", self.battery, "%")
```

## Step 3 — Create Devices

```python
phone = Device(
    "Redmi Note 14 Pro",
    "Android",
    45
)

laptop = Device(
    "Lenovo Laptop",
    "Windows",
    30
)
```

## Step 4 — Perform Operations

```python
phone.charge(25)

laptop.charge(40)

phone.display_status()

print()

laptop.display_status()
```

Output:

```text
Device: Redmi Note 14 Pro
Platform: Android
Battery: 70 %

Device: Lenovo Laptop
Platform: Windows
Battery: 70 %
```

## Step 5 — Identify Engineering Problems

Current implementation simple hai.

Production system mein possible problems:

| Problem | Engineering Consideration |
|---|---|
| Battery exceeds 100% | Validation |
| Negative charge amount | Input constraints |
| Invalid platform | Domain validation |
| Duplicate device registration | Identity management |
| Device state lost after restart | Persistent storage |
| Multiple updates | Concurrency control |
| Fake device information | Authentication and verification |

## Step 6 — Improved Validation

```python
class Device:

    def __init__(self, name, platform, battery):

        if not name.strip():

            raise ValueError("Device name required")

        if not 0 <= battery <= 100:

            raise ValueError("Invalid battery percentage")

        self.name = name
        self.platform = platform
        self.battery = battery

    def charge(self, amount):

        if amount < 0:

            raise ValueError("Charge amount cannot be negative")

        self.battery = min(
            100,
            self.battery + amount
        )
```

### Industry Lesson

OOP helps organise software around domain concepts.

But good object design requires:

- Clear responsibilities.
- Valid state.
- Meaningful methods.
- Defined relationships.
- Proper testing.
- Error handling.

**A class should model a meaningful concept, not merely act as a container for random variables.**

---

# ⚖️ 17. Advantages and Limitations of OOP

## Advantages

1. **Modularity:** Code can be organised into independent components.
2. **Reusability:** Existing class definitions can be reused.
3. **Maintainability:** Related behaviour stays organised.
4. **Extensibility:** New capabilities can be added.
5. **Modelling:** Domain entities can be represented naturally.
6. **Encapsulation:** Internal state and operations can be organised behind an interface.

## Limitations

1. Poorly designed classes create unnecessary complexity.
2. Excessive inheritance can make code difficult to understand.
3. Object creation and indirection can introduce overhead.
4. Simple scripts may not need OOP.
5. Large object hierarchies can become difficult to maintain.
6. OOP does not automatically guarantee security or correctness.

### Engineering Perspective

Use OOP when it improves the design.

Do not force every small calculation into a class.

---

# 🧪 18. Practical Programming Laboratory

Now coding time! 💻🔥

## Lab 1 — Create a Student Class

Attributes:

- Name.
- Roll number.
- Marks.

Method:

- Display student details.

## Lab 2 — Employee Management

Create an `Employee` class.

Attributes:

- Name.
- Employee ID.
- Salary.

Methods:

- Display details.
- Update salary.

## Lab 3 — Bank Account

Create a `BankAccount` class.

Methods:

- Deposit.
- Withdraw.
- Display balance.

Handle invalid amounts.

## Lab 4 — Mobile Phone

Create a `MobilePhone` class.

Attributes:

- Brand.
- Model.
- Battery.

Methods:

- Charge.
- Display information.

## Lab 5 — Rectangle

Create a `Rectangle` class.

Attributes:

- Length.
- Width.

Methods:

- Calculate area.
- Calculate perimeter.

## Lab 6 — Library Book

Create a `Book` class.

Attributes:

- Title.
- Author.
- Availability.

Methods:

- Borrow.
- Return.
- Display information.

## Lab 7 — Multiple Objects

Create five student objects.

Each student must maintain independent marks.

## Lab 8 — Class vs Instance Attributes

Create a class with:

- Shared university name.
- Individual student names.
- Individual roll numbers.

Observe attribute lookup.

## Lab 9 — Device Manager

Create multiple device objects.

Implement battery updates and validation.

## Lab 10 — Mini Project: Student Management System

Features:

- Create students.
- Store individual records.
- Display all students.
- Calculate average marks.
- Identify passed students.

---

# ⚠️ 19. Common Mistakes and Debugging

## Mistake 1 — Confusing Class and Object

```python
class Student:
    pass
```

This defines a class.

```python
student = Student()
```

This creates an object.

## Mistake 2 — Forgetting self

Incorrect:

```python
class Student:

    def display():

        print("Hello")
```

Calling:

```python
student = Student()

student.display()
```

Will produce an argument mismatch error because Python supplies the instance automatically.

Correct:

```python
class Student:

    def display(self):

        print("Hello")
```

## Mistake 3 — Confusing self.name and name

```python
class Student:

    def __init__(self, name):

        self.name = name
```

- `name` is the parameter.
- `self.name` is the instance attribute.

## Mistake 4 — Shared Mutable Class Attributes

Avoid:

```python
class Student:

    subjects = []
```

when each student should have independent subjects.

Prefer:

```python
class Student:

    def __init__(self):

        self.subjects = []
```

## Mistake 5 — Calling __init__ Manually

Avoid:

```python
student.__init__("Aman")
```

Normal object initialisation should happen through:

```python
student = Student("Aman")
```

## Mistake 6 — Assuming Two Names Mean Two Objects

```python
student2 = student1
```

This creates another reference to the same object, not a new independent object.

## Mistake 7 — Overusing Classes

A simple function does not always need a class.

Use the simplest design that adequately represents the problem.

---

# 🎓 20. AKTU Examination Preparation

Exam preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define Object-Oriented Programming.
2. What is a programming paradigm?
3. Define a class.
4. Define an object.
5. What are attributes?
6. What are methods?
7. What is `self`?
8. Explain `__init__()`.
9. Differentiate class attributes and instance attributes.
10. What is object identity?
11. What is object state?
12. What is object behaviour?
13. Explain procedural programming.
14. Differentiate procedural and object-oriented programming.
15. What is an instance method?

## Important Long Answer Questions

1. Explain OOP and its advantages with suitable examples.
2. Explain classes and objects in Python.
3. Differentiate procedural and object-oriented programming.
4. Explain the `self` parameter with an example.
5. Explain the role of `__init__()` in Python.
6. Differentiate class attributes and instance attributes.
7. Explain object state and behaviour.
8. Explain object creation and multiple instances.
9. Explain real-world modelling using OOP.
10. Discuss advantages and limitations of OOP.

## Important Programming Questions

1. Create a `Student` class with attributes and methods.
2. Create an `Employee` class.
3. Create a `BankAccount` class.
4. Create a `Rectangle` class.
5. Demonstrate class and instance attributes.
6. Demonstrate multiple objects.
7. Demonstrate object identity.
8. Implement a device management class.
9. Create a library book management class.
10. Create a simple student management application.

---

# 🎤 21. Interview Preparation

### Q1. What is OOP?

OOP is a programming paradigm that organises software around objects containing state and behaviour.

### Q2. What is a class?

A class defines the structure and behaviour that its instances can have.

### Q3. What is an object?

An object is an instance of a class with its own identity and state.

### Q4. What is self?

`self` is the conventional first parameter of an instance method and refers to the instance on which the method is called.

### Q5. Is self a Python keyword?

No. It is a naming convention.

### Q6. What is __init__()?

It is an initialisation method called after an instance has been created.

### Q7. What is the difference between class and instance attributes?

Class attributes belong to the class and are shared through attribute lookup, whereas instance attributes belong to individual instances.

### Q8. Can two variables refer to the same object?

Yes.

Example:

```python
a = Student()

b = a
```

Both names refer to the same object.

### Q9. What is an instance method?

A method that receives the instance as its first argument and generally operates on instance state.

### Q10. What is object state?

The current data associated with an object.

### Q11. What is object behaviour?

The operations an object can perform through its methods.

### Q12. Does Python support multiple programming paradigms?

Yes. Python supports procedural, object-oriented and functional programming styles.

### Q13. Is every Python value an object?

Python's data model represents values as objects, including integers, strings, functions and classes.

---

# 🧩 22. Knowledge Check — MCQs

**Q1. What does OOP stand for?**

A. Object Operating Program  
B. Object-Oriented Programming  
C. Operational Object Programming  
D. Ordered Object Processing

**Q2. Which keyword defines a class in Python?**

A. `object`  
B. `define`  
C. `class`  
D. `struct`

**Q3. What is an object?**

A. A loop  
B. An instance of a class  
C. A keyword  
D. An operator

**Q4. Which method commonly initialises object attributes?**

A. `__start__()`  
B. `__main__()`  
C. `__init__()`  
D. `__create__()`

**Q5. What does self refer to?**

A. The class only  
B. The current instance  
C. The parent module  
D. The Python interpreter

**Q6. Which one is a class attribute?**

A. An attribute defined on the class  
B. A local variable  
C. A loop variable  
D. A function argument only

**Q7. Which method generally operates on instance state?**

A. Instance method  
B. Import method  
C. Loop method  
D. Package method

**Q8. What happens here?**

```python
a = Student()

b = a
```

A. Two independent objects are created  
B. No object is created  
C. Both variables refer to the same object  
D. A syntax error occurs

**Q9. Which programming paradigm organises code around objects?**

A. Procedural  
B. Object-oriented  
C. Assembly  
D. None

**Q10. Which function can inspect an object's type?**

A. `size()`  
B. `type()`  
C. `class()`  
D. `object()`

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | B |
| Q4 | C |
| Q5 | B |
| Q6 | A |
| Q7 | A |
| Q8 | C |
| Q9 | B |
| Q10 | B |

---

# 🚀 23. Engineering Challenges

Ab actual engineering thinking develop karte hain! 🧠🔥

## Challenge 1 — University Management Model

Create classes for:

- Student.
- Teacher.
- Course.
- Department.

Define meaningful attributes and methods.

## Challenge 2 — Smart Device Manager

Create classes representing:

- Smartphone.
- Laptop.
- Tablet.

Maintain device state and operations.

## Challenge 3 — Banking Application

Implement:

- Account creation.
- Deposit.
- Withdrawal.
- Balance display.
- Input validation.

## Challenge 4 — Library Management

Implement:

- Book creation.
- Borrowing.
- Returning.
- Availability tracking.

## Challenge 5 — Inventory Management

Create a product class.

Track:

- Product name.
- Product ID.
- Quantity.
- Price.

Implement stock updates.

## Challenge 6 — Companion OS Domain Model

Design simple classes for:

- User.
- Device.
- Message.
- Notification.

Think about which information belongs to which entity.

Do not mix unrelated responsibilities.

## Challenge 7 — OOP Design Review

Take a procedural program you previously wrote.

Identify:

- Related data.
- Related functions.
- Possible objects.
- Class responsibilities.

Then compare both designs.

---

# 🏁 24. Chapter Mastery Checklist

Before moving to Chapter 21, confirm that you can:

- [ ] Define Object-Oriented Programming.
- [ ] Explain programming paradigms.
- [ ] Differentiate procedural and OOP.
- [ ] Define a class.
- [ ] Create objects.
- [ ] Understand object identity.
- [ ] Understand object state.
- [ ] Understand object behaviour.
- [ ] Define instance attributes.
- [ ] Define class attributes.
- [ ] Use `__init__()`.
- [ ] Understand `self`.
- [ ] Create instance methods.
- [ ] Modify object state.
- [ ] Create multiple independent objects.
- [ ] Understand object references.
- [ ] Identify shared mutable class attributes.
- [ ] Model real-world entities.
- [ ] Explain OOP advantages and limitations.

---

# 🔗 25. References & Further Learning

1. [Python Official Documentation — Classes](https://docs.python.org/3/tutorial/classes.html)
2. [Python Official Documentation — Data Model](https://docs.python.org/3/reference/datamodel.html)
3. [Python Official Documentation — Class Definitions](https://docs.python.org/3/reference/compound_stmts.html#class-definitions)
4. [Python Official Documentation — Built-in Functions](https://docs.python.org/3/library/functions.html)
5. [Python Official Documentation — Object-Oriented Programming](https://docs.python.org/3/tutorial/classes.html)

---

# 🎉 Chapter 20 Complete!

BHAIIIIII! 😂🔥

Aaj humne Python ka OOP foundation build kar liya!

Ab tum samajhte ho:

| Concept | Meaning |
|---|---|
| Class | Object definition / blueprint |
| Object | Class instance |
| Attribute | Object-associated data |
| Method | Class-associated behaviour |
| `self` | Current instance reference |
| `__init__()` | Object initialisation |
| Instance attribute | Individual object data |
| Class attribute | Class-level shared data |
| Object identity | Object ki identity |
| Object state | Current object data |
| Object behaviour | Object operations |

## 🧠 Today's Engineering Takeaway

Procedural programming asks:

**What steps should the program execute?**

Object-Oriented Programming additionally asks:

**Which entities exist in this system, what state do they maintain, and what operations should they support?**

Dono approaches useful hain.

Ek good engineer problem ke according appropriate design choose karta hai.

Aur yaad rakhna...

Class blueprint hai, object actual instance hai. Blueprint dekhkar ghar mein nahi reh sakte! 😂🏠

---

# ⏭️ Coming Next: Chapter 21 — Constructors, Instance & Class Members

Next chapter mein hum OOP ko aur deeply explore karenge.

Topics:

- Constructor and object initialisation.
- `__new__()` and `__init__()`.
- Default and parameterised initialisation.
- Constructor arguments.
- Instance variables.
- Class variables.
- Instance methods.
- Class methods.
- Static methods.
- `@classmethod`.
- `@staticmethod`.
- Object lifecycle.
- Practical class design.
- Industry simulation.

Abhi humne classes aur objects introduce kiye.

Next chapter mein unke members aur lifecycle ko professionally samjhenge! 🚀

**Keep building. Keep testing. Keep thinking like an engineer.** ❤️🐍
