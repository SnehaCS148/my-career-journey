# 🐍 Module 27 — OOP in Python: Dynamic Objects, MRO and Protocols

> **Stage V — Multi-Language Engineering**  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering**

---

## 🎯 1. Module Introduction

Welcome to Python's object-oriented world! 🐍

In Module 25, we explored C++ and its object model, and in Module 26, we explored Java, the JVM, interfaces, and enterprise classes. 🔗

Now we enter Python, a language that approaches object-oriented programming differently. 🧠

Python is particularly interesting because:

- Almost everything in Python is an object. 🧩
- Classes themselves are objects. 🏗️
- Functions can be stored in variables and passed around. 🔄
- Objects can be modified dynamically in many situations. ⚡
- Inheritance follows a method-resolution algorithm called MRO. 🧭
- Interfaces can be expressed through abstract classes or structural protocols. 🤝
- Memory management combines reference counting in CPython with cyclic garbage collection. ♻️

Python does not force every program into a traditional class hierarchy. 🐍

Instead, it provides multiple ways to organise software, including object-oriented, procedural, functional, and data-oriented approaches. 🧰

### 🎓 What you will learn

By completing this module, you should be able to:

1. Explain Python's object model and dynamic typing. 🧠
2. Understand objects, references, identity, state, and behaviour. 🧩
3. Design Python classes using constructors, attributes, and methods. 🏗️
4. Implement encapsulation and properties. 🔐
5. Understand instance methods, class methods, and static methods. ⚙️
6. Understand inheritance, overriding, and multiple inheritance. 🧬
7. Explain Python's Method Resolution Order (MRO) and C3 linearisation. 🧭
8. Use `super()` correctly in cooperative inheritance. 🤝
9. Design abstract classes using `abc`. 📐
10. Understand structural typing and `Protocol`. 🧩
11. Use dataclasses, special methods, and Python's data model. 🛠️
12. Understand copying, mutability, object lifetime, and garbage collection. ♻️
13. Build modular, tested, documented Python applications. 🚀

### 🧠 The central idea

**Python OOP is not simply about creating classes; it is about understanding how objects behave, how different objects cooperate, and how software can be extended without becoming difficult to maintain.**

---

# 🧭 2. Prerequisites and Knowledge Connections

Before beginning, you should understand these basic Python concepts. 📚

| Concept | What you should know |
|---|---|
| Variables | Names that refer to objects |
| Data types | Integers, strings, lists, dictionaries, etc. |
| Conditions | `if`, `elif`, `else` |
| Loops | `for`, `while` |
| Functions | Parameters, return values, scope |
| Collections | Lists, tuples, sets, dictionaries |
| Modules | Importing and organising Python code |
| Exceptions | `try`, `except`, `finally` |

### 🔗 Connection with previous modules

| Previous module | Connection with Python |
|---|---|
| Module 07 | Classes and objects |
| Module 08 | Attributes, methods, encapsulation |
| Module 09 | Object creation and initialisation |
| Module 10 | Object lifetime and finalisation |
| Module 11 | Class and instance members |
| Module 12 | ADTs and invariants |
| Module 14 | Copying and assignment |
| Module 15 | Shallow copy, deep copy, ownership |
| Module 16 | Resource management |
| Module 17 | References and ownership models |
| Module 18 | Memory safety |
| Module 19 | Inheritance |
| Module 20 | Multiple inheritance and interfaces |
| Module 21 | Composition and aggregation |
| Module 22 | Polymorphism |
| Module 23 | Method resolution |
| Module 24 | Abstraction and interface-based design |

---

# 🏗️ 3. What Is Python?

Python is a high-level, general-purpose, dynamically typed programming language. 🐍

It supports several programming paradigms, including:

- Object-oriented programming. 🏗️
- Procedural programming. ⚙️
- Functional programming. 🧠
- Imperative programming. 🔧
- Event-driven programming. 🎮

Python is commonly used in:

- Artificial intelligence and machine learning. 🤖
- Data science and analytics. 📊
- Web development. 🌐
- Automation and scripting. ⚡
- Cybersecurity tooling. 🛡️
- Scientific computing. 🔬
- Backend services. 🖥️
- Desktop applications. 🪟

### 🧩 Why Python is different

Consider these two statements:

```python
age = 20
name = "Aman"
```

A beginner might think that `age` is an integer container and `name` is a string container. 📦

A more accurate Python mental model is that the names `age` and `name` refer to objects. 🧠

```text
       Python namespace

       age ───────────► Integer object: 20

       name ──────────► String object: "Aman"
```

The variable name is not the object itself. 🔍

This distinction becomes extremely important when working with mutable objects, references, copying, and memory management. ♻️

---

# ⚙️ 4. Python Execution Model

Python source code is not simply translated directly into ordinary machine instructions in the same way as a traditional ahead-of-time compiled C++ program. 🧠

For the commonly used CPython implementation, execution involves several stages. 🐍

## 4.1 The execution pipeline

```text
       ┌──────────────────────┐
       │   Python Source      │
       │      main.py         │
       └──────────┬───────────┘
                  │
                  ▼
       ┌──────────────────────┐
       │    Parsing           │
       │  Syntax Validation   │
       └──────────┬───────────┘
                  │
                  ▼
       ┌──────────────────────┐
       │   Abstract Syntax    │
       │       Tree           │
       └──────────┬───────────┘
                  │
                  ▼
       ┌──────────────────────┐
       │   Code Generation    │
       │   Bytecode           │
       └──────────┬───────────┘
                  │
                  ▼
       ┌──────────────────────┐
       │  Python Virtual      │
       │  Machine (CPython)   │
       └──────────┬───────────┘
                  │
                  ▼
       ┌──────────────────────┐
       │  Program Execution   │
       └──────────────────────┘
```

### 4.2 Important components

| Component | Responsibility |
|---|---|
| Parser | Checks source syntax and builds a syntax representation |
| AST | Represents the program's structure |
| Bytecode compiler | Generates Python bytecode |
| Virtual machine | Executes bytecode |
| Runtime | Provides objects, memory management, exceptions, and other services |

### 🧠 What is bytecode?

Bytecode is an intermediate instruction representation used by Python implementations such as CPython. 🔍

Example:

```python
x = 10
y = 20

print(x + y)
```

You can inspect CPython bytecode with:

```python
import dis

def add_numbers():
    x = 10
    y = 20
    return x + y

dis.dis(add_numbers)
```

The `dis` module displays bytecode instructions for a Python code object. 🔬

**Important:** CPython is an implementation of Python, not the language specification itself. ⚠️

Other implementations, such as PyPy, may execute programs differently. 🧩

---

# 🧠 5. Python's Object Model

This is one of the most important sections of the entire module. 🔥

In Python, almost everything you work with is an object. 🧩

Examples:

```python
number = 100
text = "Hello"
items = [10, 20, 30]
coordinates = (4, 8)

def greet():
    return "Hello!"

class Student:
    pass
```

All of these are objects:

- `number` refers to an integer object. 🔢
- `text` refers to a string object. 🔤
- `items` refers to a list object. 📋
- `coordinates` refers to a tuple object. 📍
- `greet` refers to a function object. ⚙️
- `Student` refers to a class object. 🏗️

You can investigate an object's type:

```python
print(type(number))
print(type(text))
print(type(items))
print(type(greet))
print(type(Student))
```

You can also inspect its identity:

```python
print(id(number))
print(id(text))
```

The `id()` function returns an identity value that remains constant during an object's lifetime. 🧠

In CPython, it is commonly associated with the object's memory address, but Python does not require every implementation to use memory addresses as identity values. ⚠️

## 5.1 Everything is an object — even classes

Consider:

```python
class Student:
    pass

student = Student()

print(type(student))
print(type(Student))
```

Conceptually:

```text
             type
              │
              ▼
       ┌─────────────┐
       │   Student   │
       │ Class Object│
       └──────┬──────┘
              │ creates
              ▼
       ┌─────────────┐
       │   student   │
       │Instance Obj.│
       └─────────────┘
```

In Python, classes are objects too. 🧠

The class object is normally an instance of `type`, which is Python's default metaclass. 🏗️

```python
class Student:
    pass

print(type(Student))  # <class 'type'>
```

This is an important difference from how beginners often imagine classes in traditional class-based languages. 🔍

## 5.2 Object identity, type, and value

Every Python object has three important conceptual properties:

| Property | Meaning |
|---|---|
| Identity | Which particular object is this? |
| Type | What kind of object is this? |
| Value | What information does it represent? |

Example:

```python
a = [10, 20, 30]
b = a
c = [10, 20, 30]

print(a == b)
print(a is b)

print(a == c)
print(a is c)
```

Output:

```text
True
True
True
False
```

Why? 🤔

Because:

- `a` and `b` refer to the same list object. 🔗
- `c` is a separate list with the same contents. 📋
- `==` checks equality according to the object's equality implementation. ⚖️
- `is` checks object identity. 🧠

### Visualisation

```text
a ───────┐
         │
         ▼
    ┌───────────┐
    │ [10,20,30]│
    └───────────┘
         ▲
         │
b ───────┘


c ─────────────► ┌───────────┐
                 │ [10,20,30]│
                 └───────────┘
```

### Golden rule

Use `==` to compare values and `is` to compare identity. 🏆

A common special case is:

```python
if result is None:
    print("No result available")
```

---

# 🔄 6. Dynamic Typing and Dynamic Objects

Python is dynamically typed. 🐍

This means the type is associated with the object, while a variable name can be rebound to refer to objects of different types. 🔄

Example:

```python
value = 100
print(type(value))

value = "Hello"
print(type(value))

value = [10, 20, 30]
print(type(value))
```

Output:

```text
<class 'int'>
<class 'str'>
<class 'list'>
```

### 🧠 Visualisation: One name, multiple objects over time

```text
TIME 1
value ─────► Integer object: 100

       ↓ Reassignment

TIME 2
value ─────► String object: "Hello"

       ↓ Reassignment

TIME 3
value ─────► List object: [10, 20, 30]
```

The name `value` has not become an integer, string, or list. 🔍

It has been rebound to different objects. 🧩

## 6.1 Dynamic typing vs static typing

| Feature | Python | Java | C++ |
|---|---|---|---|
| Typing model | Dynamic | Static | Static |
| Variable declarations | No mandatory type declaration | Explicit or inferred local type | Explicit or inferred type |
| Type checking | Many checks at runtime | Primarily compile-time | Primarily compile-time |
| Runtime type information | Available | Available | Available |
| Type flexibility | High | More restricted | More restricted |

### Example comparison

Python:

```python
value = 10
value = "Python"
```

Java:

```java
int value = 10;

// value = "Python"; // Compilation error
```

C++:

```cpp
int value = 10;

// value = "Python"; // Invalid assignment
```

Dynamic typing provides flexibility, but it does not eliminate the need for correct types. ⚠️

A dynamically typed program can still fail when an operation is incompatible with the actual object. 🧯

## 6.2 Duck typing

Python frequently follows a philosophy called duck typing. 🦆

The famous idea is:

> If it walks like a duck and quacks like a duck, treat it like a duck.

In programming terms, an object can be used based on the operations it supports rather than its declared class name. 🧠

Example:

```python
class Dog:
    def speak(self):
        return "Woof!"

class Person:
    def speak(self):
        return "Hello!"

def make_sound(entity):
    print(entity.speak())

make_sound(Dog())
make_sound(Person())
```

Output:

```text
Woof!
Hello!
```

The function does not require `Dog` or `Person` inheritance. 🤝

It only requires the object to provide a compatible `speak()` operation. 🧩

### Why this matters

Duck typing makes it easier to build flexible systems that work with unrelated object types. 🚀

However, it also means that unsupported operations may fail at runtime if the contract is not checked or documented. ⚠️

---

# 🏗️ 7. Classes and Objects in Python

A class is a blueprint or definition describing how instances should behave and what attributes they may have. 🏗️

An object is an individual instance created from that class. 🧩

### Everyday analogy

Imagine a university designing a student registration form. 🎓

The form is the class definition, while each completed student record represents an individual object. 📝

```text
            STUDENT CLASS
          ┌─────────────────┐
          │ name            │
          │ roll_number     │
          │ branch          │
          │                 │
          │ attend_class()  │
          │ submit_exam()   │
          └────────┬────────┘
                   │
          ┌────────┼────────┐
          ▼        ▼        ▼
       Student  Student  Student
         A        B        C
```

## 7.1 Creating a class

```python
class Student:
    pass
```

Here:

- `class` is a Python keyword. 🔑
- `Student` is the class name. 🏗️
- `pass` indicates an intentionally empty body. 📦

## 7.2 Creating objects

```python
class Student:
    pass

student1 = Student()
student2 = Student()

print(type(student1))
print(type(student2))
```

Both objects belong to the `Student` class, but they are separate instances. 🧩

## 7.3 Adding attributes and methods

```python
class Student:

    def introduce(self):
        print("Hello, I am a student.")

student = Student()

student.name = "Aman"
student.roll_number = 101

student.introduce()

print(student.name)
print(student.roll_number)
```

Python permits instance attributes to be assigned dynamically in many ordinary classes. ⚡

However, allowing arbitrary attributes is not always desirable in production software. 🛠️

We will later explore controlled attributes and `__slots__`. 🔐

---

# 🧩 8. Understanding `self`

This is a fundamental Python OOP concept. 🔥

In Python, `self` is the conventional name for the first parameter of an instance method. 🧠

It refers to the instance on which the method is being called. 🔗

Example:

```python
class Student:

    def introduce(self):
        print("I am a student.")

student = Student()

student.introduce()
```

You might wonder:

**Where did the `self` argument come from?** 🤔

Python supplies the instance automatically when an instance method is accessed through an object. ⚙️

Conceptually:

```python
student.introduce()
```

Behaves approximately like:

```python
Student.introduce(student)
```

This is a useful mental model for understanding bound methods. 🧠

## 8.1 Why do we need `self`?

Consider:

```python
class Student:

    def set_details(self, name, age):
        self.name = name
        self.age = age

    def display(self):
        print(self.name, self.age)


student1 = Student()
student2 = Student()

student1.set_details("Aman", 20)
student2.set_details("Rahul", 21)

student1.display()
student2.display()
```

Output:

```text
Aman 20
Rahul 21
```

`self.name` and `self.age` belong to the particular instance. 🧩

### Visualisation

```text
student1 ─────► Student Object 1
                 name = Aman
                 age  = 20

student2 ─────► Student Object 2
                 name = Rahul
                 age  = 21
```

Each instance method receives the relevant object as its first argument. 🔗

### Important distinction

`self` is not a reserved Python keyword. ⚠️

You could technically write:

```python
class Example:

    def show(this):
        print("Hello")
```

But using `self` is the universally recognised convention. 🐍

---

# 🏗️ 9. Constructors and Object Initialisation

A constructor-like mechanism is used when an object is created and initialised. 🏗️

Python commonly uses `__init__()` for instance initialisation. ⚙️

Example:

```python
class Student:

    def __init__(self, name, age):
        self.name = name
        self.age = age

    def display(self):
        print(self.name, self.age)


student = Student("Aman", 20)

student.display()
```

Output:

```text
Aman 20
```

## 9.1 What is `__init__()`?

`__init__()` is a special method that initialises an instance after it has been created. 🧠

It is often called the initializer rather than the object-creation constructor itself. 🔍

## 9.2 What happens internally?

When this statement executes:

```python
student = Student("Aman", 20)
```

Python conceptually performs these operations:

```text
        Student("Aman", 20)
                  │
                  ▼
        ┌──────────────────┐
        │ Object Creation  │
        │    __new__()     │
        └────────┬─────────┘
                 │
                 ▼
        ┌──────────────────┐
        │ Initialisation   │
        │    __init__()    │
        └────────┬─────────┘
                 │
                 ▼
        ┌──────────────────┐
        │ Initialised      │
        │ Student Object   │
        └──────────────────┘
```

The precise protocol is controlled by `type.__call__` and the class's creation and initialisation methods. 🧠

## 9.3 `__new__()` vs `__init__()`

| Feature | `__new__()` | `__init__()` |
|---|---|---|
| Main responsibility | Creates or returns an instance | Initialises an existing instance |
| First argument | Usually `cls` | Usually `self` |
| Return value | Returns an instance | Must return `None` |
| Common use | Advanced object creation | Normal object initialisation |

Example:

```python
class Student:

    def __new__(cls, *args, **kwargs):
        print("Creating object")
        return super().__new__(cls)

    def __init__(self, name):
        print("Initialising object")
        self.name = name


student = Student("Aman")
```

Output:

```text
Creating object
Initialising object
```

### When is `__new__()` useful?

It is useful in advanced situations such as:

- Custom object creation. 🏗️
- Subclassing immutable types. 🔒
- Metaprogramming. 🧠
- Special object construction policies. ⚙️

For ordinary application development, you will usually write `__init__()` rather than override `__new__()`. ✅

---

# 🔐 10. Encapsulation and Access Control

Encapsulation means combining data and related operations while controlling how internal state is accessed and modified. 🔐

Consider a bank account. 🏦

A bank account should not allow an arbitrary negative deposit amount or an invalid balance update. ⚠️

Example of a weak design:

```python
class BankAccount:

    def __init__(self, balance):
        self.balance = balance


account = BankAccount(1000)
account.balance = -50000
```

This design permits invalid state. ❌

## 10.1 Python's attribute visibility conventions

Python does not use Java-style enforced `private`, `protected`, and `public` access modifiers. 🐍

Instead, it uses naming conventions and language mechanisms. 🧠

| Naming style | Meaning |
|---|---|
| `name` | Public attribute |
| `_name` | Non-public implementation detail by convention |
| `__name` | Name-mangled attribute in most ordinary class contexts |

### Public attribute

```python
class Student:

    def __init__(self):
        self.name = "Aman"
```

The attribute can be accessed directly:

```python
student = Student()
print(student.name)
```

### Single underscore

```python
class Student:

    def __init__(self):
        self._internal_id = 101
```

A single underscore communicates that the attribute is intended for internal use. ⚠️

It does not prevent access. 🔍

### Double underscore

```python
class Student:

    def __init__(self):
        self.__password = "secret"
```

Python applies name mangling to many double-underscore attribute names. 🧠

The internal name becomes similar to:

```text
_Student__password
```

This primarily helps avoid accidental name collisions in inheritance. 🔧

It is not a security mechanism. 🛡️

## 10.2 Encapsulation using methods

```python
class BankAccount:

    def __init__(self, balance):
        if balance < 0:
            raise ValueError("Initial balance cannot be negative")

        self._balance = balance

    def deposit(self, amount):
        if amount <= 0:
            raise ValueError("Deposit must be positive")

        self._balance += amount

    def get_balance(self):
        return self._balance


account = BankAccount(1000)

account.deposit(500)

print(account.get_balance())
```

The class controls how its state changes. 🔐

## 10.3 Properties

Python properties allow controlled attribute access using normal attribute syntax. 🧩

```python
class Student:

    def __init__(self, age):
        self.age = age

    @property
    def age(self):
        return self._age

    @age.setter
    def age(self, value):
        if value < 0:
            raise ValueError("Age cannot be negative")

        self._age = value


student = Student(20)

print(student.age)

student.age = 21
```

The property provides an interface that looks like ordinary attribute access while executing controlled logic. ⚙️

### Visualisation

```text
       External Code
             │
             ▼
       student.age = 21
             │
             ▼
        Property Setter
             │
             ▼
       Validation Logic
             │
        ┌────┴────┐
        │         │
      Valid    Invalid
        │         │
        ▼         ▼
    Update     Exception
     State
```

### Professional rule

Do not create getters and setters automatically for every attribute. ⚠️

Use properties when they provide validation, computed access, compatibility, or another meaningful abstraction. 🧠

---

# ⚙️ 11. Instance Methods, Class Methods and Static Methods

Python provides three commonly used method categories. 🧰

## 11.1 Instance methods

An instance method receives the current object through `self`. 🔗

```python
class Student:

    def display(self):
        print("Student details")
```

Use instance methods when behaviour depends on individual object state. 🧩

## 11.2 Class methods

A class method receives the class through `cls`. 🏗️

It is defined using `@classmethod`. ⚙️

```python
class Student:

    university = "Example University"

    @classmethod
    def change_university(cls, name):
        cls.university = name


Student.change_university("AKTU")

print(Student.university)
```

Class methods are useful for class-level operations and alternative constructors. 🧠

Example of an alternative constructor:

```python
class Student:

    def __init__(self, name, age):
        self.name = name
        self.age = age

    @classmethod
    def from_string(cls, data):
        name, age = data.split(",")
        return cls(name, int(age))


student = Student.from_string("Aman,20")

print(student.name)
print(student.age)
```

## 11.3 Static methods

A static method does not automatically receive `self` or `cls`. ⚙️

It is defined using `@staticmethod`. 🧩

```python
class Calculator:

    @staticmethod
    def add(a, b):
        return a + b


print(Calculator.add(10, 20))
```

Use a static method when a function logically belongs to a class's namespace but does not need instance or class state. 🧠

## 11.4 Comparison

| Feature | Instance Method | Class Method | Static Method |
|---|---|---|---|
| Decorator | None | `@classmethod` | `@staticmethod` |
| First parameter | `self` | `cls` | No automatic parameter |
| Access instance state | Yes | No automatic instance | No automatic instance |
| Access class state | Yes | Yes | Not automatically |
| Common use | Object behaviour | Class operations/factories | Related utility |

### Quick memory trick

- `self` = This object. 👤
- `cls` = This class. 🏛️
- Static = No automatic object or class argument. ⚙️

---

# 🧬 12. Inheritance in Python

Inheritance allows a class to reuse or specialise behaviour defined by another class. 🧬

Consider a university system with different types of users. 🎓

Students and faculty members share some characteristics, but they also have different responsibilities. 🧩

```text
                User
                 │
          ┌──────┴──────┐
          ▼             ▼
       Student        Faculty
          │             │
          ▼             ▼
     submit_exam()   assign_marks()
```

## 12.1 Basic inheritance

```python
class User:

    def __init__(self, name):
        self.name = name

    def introduce(self):
        print(f"My name is {self.name}")


class Student(User):

    def study(self):
        print("I am studying.")


student = Student("Aman")

student.introduce()
student.study()
```

`Student` inherits the accessible behaviour of `User`. 🔗

## 12.2 Method overriding

A subclass can provide its own implementation of an inherited method. 🔄

```python
class User:

    def introduce(self):
        print("I am a university user.")


class Student(User):

    def introduce(self):
        print("I am a student.")


student = Student()

student.introduce()
```

Output:

```text
I am a student.
```

This is method overriding. 🧠

## 12.3 Calling parent behaviour with `super()`

```python
class User:

    def __init__(self, name):
        self.name = name


class Student(User):

    def __init__(self, name, roll_number):
        super().__init__(name)
        self.roll_number = roll_number
```

`super()` provides access to the next implementation in the method resolution order. 🧭

It is not simply a universal synonym for "call my immediate parent." ⚠️

That distinction becomes critical with multiple inheritance. 🔥

---

# 🧭 13. Method Resolution Order (MRO)

MRO is one of the most important advanced concepts in Python OOP. 🔥

It determines the order in which Python searches classes for an attribute or method. 🔍

## 13.1 Why do we need MRO?

Imagine a class inherits from multiple classes. 🧬

```text
        A
       / \
      B   C
       \ /
        D
```

Suppose both `B` and `C` define a method named `show()`. 🤔

When an object of `D` calls `show()`, which implementation should Python select? 🧠

This is a method-resolution problem. ⚙️

## 13.2 Inspecting MRO

Python provides:

```python
ClassName.mro()
```

and:

```python
ClassName.__mro__
```

Example:

```python
class A:
    def show(self):
        print("A")


class B(A):
    pass


class C(A):
    pass


class D(B, C):
    pass


print(D.mro())
```

The MRO is:

```text
D → B → C → A → object
```

The `object` class is the common root of ordinary new-style Python classes. 🌳

## 13.3 C3 linearisation

Python uses the C3 linearisation algorithm to construct a consistent MRO for multiple inheritance. 🧠

C3 aims to preserve:

1. Local precedence order. 🥇
2. Monotonicity. 📈
3. A consistent ordering of inherited classes. 🔗

The formal merge rule is:

```text
L[C] = [C] + merge(
    L[B1],
    L[B2],
    ...,
    [B1, B2, ...]
)
```

Here:

- `L[C]` is the linearisation of class `C`. 🧩
- `B1`, `B2`, etc. are its direct bases. 🏗️
- `merge()` combines the parent linearisations while preserving ordering constraints. ⚙️

### A worked example

```python
class A:
    pass


class B(A):
    pass


class C(A):
    pass


class D(B, C):
    pass
```

The linearisation is:

```text
L(A) = [A, object]

L(B) = [B, A, object]

L(C) = [C, A, object]

L(D) = [D] + merge(
    [B, A, object],
    [C, A, object],
    [B, C]
)
```

The result is:

```text
L(D) = [D, B, C, A, object]
```

Therefore:

```python
print([cls.__name__ for cls in D.mro()])
```

Output:

```text
['D', 'B', 'C', 'A', 'object']
```

### 🧠 Why C3 matters

It prevents inconsistent method lookup orders and supports cooperative multiple inheritance. 🤝

If a class hierarchy imposes incompatible ordering constraints, Python may reject the class definition with a `TypeError`. ⚠️

---

# 🤝 14. Multiple Inheritance and Cooperative `super()`

Python supports multiple inheritance. 🧬

This means a class can inherit from more than one base class. 🧩

Example:

```python
class Camera:

    def take_photo(self):
        print("Photo captured")


class Phone:

    def make_call(self):
        print("Calling...")


class SmartPhone(Camera, Phone):
    pass


device = SmartPhone()

device.take_photo()
device.make_call()
```

The `SmartPhone` class inherits both capabilities. 📱

## 14.1 The diamond problem

Consider:

```text
          A
         / \
        B   C
         \ /
          D
```

Both `B` and `C` inherit from `A`. 🔺

The challenge is how methods and shared initialisation should be resolved. 🧠

Python's MRO defines the lookup order, while cooperative `super()` calls allow participating classes to work together. 🤝

## 14.2 Cooperative multiple inheritance

```python
class A:

    def process(self):
        print("A")
        super().process()


class B(A):

    def process(self):
        print("B")
        super().process()


class C(A):

    def process(self):
        print("C")
        super().process()


class D(B, C):

    def process(self):
        print("D")
        super().process()
```

The preceding example reaches `object`, which does not provide a `process()` method, so it is not a complete runnable cooperative chain. ⚠️

A practical version uses a terminating base class:

```python
class Root:

    def process(self):
        print("Root")


class A(Root):

    def process(self):
        print("A")
        super().process()


class B(Root):

    def process(self):
        print("B")
        super().process()


class C(A, B):

    def process(self):
        print("C")
        super().process()


obj = C()
obj.process()
```

The MRO is:

```text
C → A → B → Root → object
```

The output is:

```text
C
A
B
Root
```

### Important rules for cooperative inheritance

- Use `super()` consistently across participating classes. 🤝
- Keep method signatures compatible. 🧩
- Understand the complete MRO. 🧭
- Ensure the chain terminates. 🛑
- Avoid assuming `super()` always means the immediate parent. ⚠️

---

# 🧱 15. Composition in Python

Inheritance is not the only way to reuse behaviour. 🧠

Composition builds a complex object by combining other objects. 🧩

Consider a university student who has an address and a department. 🎓

```python
class Address:

    def __init__(self, city):
        self.city = city


class Department:

    def __init__(self, name):
        self.name = name


class Student:

    def __init__(self, name, address, department):
        self.name = name
        self.address = address
        self.department = department
```

Usage:

```python
address = Address("Lucknow")
department = Department("Computer Science")

student = Student(
    "Aman",
    address,
    department
)

print(student.address.city)
print(student.department.name)
```

### Visualisation

```text
          Student
             │
       ┌─────┴─────┐
       ▼           ▼
    Address     Department
       │           │
       ▼           ▼
     City       Name
```

The student object collaborates with other objects. 🤝

The code itself does not establish strict ownership or destruction rules merely because one object stores a reference to another. ⚠️

### Inheritance vs composition

| Inheritance | Composition |
|---|---|
| Represents an IS-A relationship | Represents a HAS-A relationship |
| Defines a class hierarchy | Combines collaborating objects |
| Can reuse inherited behaviour | Reuses delegated behaviour |
| Can increase coupling | Often provides more flexible relationships |
| Useful for genuine substitutability | Useful for assembling capabilities |

### Engineering principle

Prefer composition when a class merely needs another object's functionality rather than being a specialised form of that object. 🏆

---

# 📐 16. Abstract Classes with Python's `abc`

An abstract class defines a common contract or shared foundation that subclasses are expected to complete. 📐

Python provides the `abc` module for abstract base classes. 🧰

## 16.1 Basic abstract class

```python
from abc import ABC, abstractmethod


class Payment(ABC):

    @abstractmethod
    def process_payment(self, amount):
        pass
```

A concrete subclass implements the abstract operation. 🧩

```python
class UpiPayment(Payment):

    def process_payment(self, amount):
        print(f"Processing UPI payment: {amount}")


payment = UpiPayment()
payment.process_payment(500)
```

Trying to instantiate the incomplete abstract class directly raises `TypeError`. ⚠️

```python
# payment = Payment()
```

## 16.2 Abstract class with shared implementation

```python
from abc import ABC, abstractmethod


class Notification(ABC):

    def __init__(self, recipient):
        self.recipient = recipient

    def log(self, message):
        print(f"Notification log: {message}")

    @abstractmethod
    def send(self, message):
        pass


class EmailNotification(Notification):

    def send(self, message):
        self.log(message)
        print(f"Email sent to {self.recipient}: {message}")


email = EmailNotification("user@example.com")
email.send("Welcome!")
```

An abstract class can contain:

- Instance attributes. 🧩
- Constructors. 🏗️
- Concrete methods. ⚙️
- Abstract methods. 📐
- Class methods and static methods. 🔧

### When should you use an ABC?

Use an abstract base class when you need a defined base abstraction, enforced abstract operations, or shared implementation. 🧠

---

# 🤝 17. Structural Typing and Protocols

This is one of Python's most powerful interface-related concepts. 🔥

In traditional nominal typing, a type is recognised through its declared relationship to another type. 🧩

For example, a Java class explicitly declares that it implements an interface. ☕

Python also supports structural typing, where compatibility is based on the operations an object provides. 🧠

## 17.1 What is a Protocol?

A `Protocol` describes a set of operations that compatible objects should support. 🤝

It is provided by the `typing` module. 🧰

Example:

```python
from typing import Protocol


class Printable(Protocol):

    def print_data(self) -> None:
        ...


class Student:

    def print_data(self) -> None:
        print("Student data")


class Report:

    def print_data(self) -> None:
        print("Report data")


def print_item(item: Printable) -> None:
    item.print_data()


print_item(Student())
print_item(Report())
```

Neither `Student` nor `Report` explicitly inherits from `Printable`. 🧠

They are structurally compatible because they provide the required operation. 🤝

## 17.2 ABC vs Protocol

| Feature | ABC | Protocol |
|---|---|---|
| Main idea | Shared abstraction and nominal inheritance | Structural compatibility |
| Explicit inheritance | Usually required for ABC behaviour | Not required for structural compatibility |
| Abstract methods | Supported | Describes required members |
| Shared implementation | Supported | Can provide default method bodies |
| Runtime enforcement | Abstract instantiation rules | Usually static checking; optional runtime checks |
| Main use | Framework base classes | Flexible typing contracts |

## 17.3 Runtime-checkable Protocol

A protocol can be decorated with `@runtime_checkable`. ⚙️

```python
from typing import Protocol, runtime_checkable


@runtime_checkable
class Closable(Protocol):

    def close(self) -> None:
        ...


class FileResource:

    def close(self) -> None:
        print("Closed")


resource = FileResource()

print(isinstance(resource, Closable))
```

Runtime-checkable protocols provide limited runtime structural checks. ⚠️

They do not perform full static signature or type compatibility verification at runtime. 🔍

### Professional rule

Use `Protocol` to describe the capabilities required by a function or component without forcing unrelated classes into a common inheritance hierarchy. 🏆

---

# 🧰 18. Python Special Methods and the Data Model

Python provides special methods that allow objects to participate in built-in language operations. 🧠

They are commonly called dunder methods because their names begin and end with double underscores. 🐍

Examples:

| Method | Purpose |
|---|---|
| `__init__` | Initialise an instance |
| `__new__` | Create or return an instance |
| `__str__` | Human-readable string representation |
| `__repr__` | Developer-oriented representation |
| `__len__` | Length |
| `__eq__` | Equality |
| `__lt__` | Less-than comparison |
| `__add__` | Addition |
| `__iter__` | Iteration |
| `__next__` | Next iterator item |
| `__contains__` | Membership testing |
| `__call__` | Callable object behaviour |
| `__enter__` | Context manager entry |
| `__exit__` | Context manager exit |

## 18.1 `__str__()` and `__repr__()`

```python
class Student:

    def __init__(self, name):
        self.name = name

    def __str__(self):
        return f"Student: {self.name}"

    def __repr__(self):
        return f"Student(name={self.name!r})"


student = Student("Aman")

print(str(student))
print(repr(student))
```

`__str__()` is intended for a readable representation. 💬

`__repr__()` is intended to provide a useful developer-oriented representation. 🔍

## 18.2 Operator overloading

Python allows a class to define how supported operators behave for its objects. ⚙️

```python
class Vector:

    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __add__(self, other):
        return Vector(
            self.x + other.x,
            self.y + other.y
        )

    def __repr__(self):
        return f"Vector({self.x}, {self.y})"


v1 = Vector(2, 3)
v2 = Vector(4, 5)

print(v1 + v2)
```

Output:

```text
Vector(6, 8)
```

The `+` operator invokes the appropriate addition protocol. 🧠

### Important engineering rule

Operator overloading should preserve intuitive semantics. ⚠️

Do not overload an operator merely because Python allows you to do so. 🛠️

---

# 🧩 19. Dataclasses

Python's `dataclasses` module reduces repetitive code for classes that primarily store data. 📦

Example without dataclass:

```python
class Student:

    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __repr__(self):
        return f"Student({self.name!r}, {self.age!r})"
```

A dataclass can generate several common methods automatically. ⚙️

```python
from dataclasses import dataclass


@dataclass
class Student:
    name: str
    age: int


student = Student("Aman", 20)

print(student)
```

Common generated features include:

- `__init__()`. 🏗️
- `__repr__()`. 🔍
- `__eq__()`. ⚖️

The exact generated behaviour depends on the decorator options and class definition. 🧠

## 19.1 Default values and mutable fields

Avoid using a mutable list or dictionary directly as a shared default field value. ⚠️

Use `default_factory`. 🧰

```python
from dataclasses import dataclass, field


@dataclass
class Student:

    name: str
    subjects: list[str] = field(default_factory=list)


student1 = Student("Aman")
student2 = Student("Rahul")

student1.subjects.append("Python")

print(student1.subjects)
print(student2.subjects)
```

Output:

```text
['Python']
[]
```

Each instance receives its own list. 🧩

## 19.2 Frozen dataclasses

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Coordinates:

    x: int
    y: int
```

A frozen dataclass prevents normal field reassignment after initialisation. 🔒

However, this does not automatically make every referenced object deeply immutable. ⚠️

## 19.3 Dataclass options

| Option | Purpose |
|---|---|
| `init` | Controls generated initializer |
| `repr` | Controls generated representation |
| `eq` | Controls equality generation |
| `order` | Generates ordering methods |
| `frozen` | Prevents ordinary field reassignment |
| `slots` | Requests slot-based instances |
| `kw_only` | Makes fields keyword-only |

### When should you use dataclasses?

They are useful for:

- Domain records. 🗂️
- Configuration objects. ⚙️
- Data-transfer objects. 📦
- Structured application state. 🧩

Do not use a dataclass automatically for every class. 🧠

---

# 🧠 20. Python's Attribute Lookup and Descriptors

Python attribute access is more sophisticated than simply looking up a variable in an object's dictionary. 🔍

The descriptor protocol is a fundamental part of Python's object model. 🧠

A descriptor is an object that defines one or more of these methods:

- `__get__()`. 🔍
- `__set__()`. ✏️
- `__delete__()`. 🗑️

Descriptors can control attribute access. ⚙️

## 20.1 A simple descriptor

```python
class PositiveNumber:

    def __set_name__(self, owner, name):
        self.private_name = "_" + name

    def __get__(self, instance, owner):
        if instance is None:
            return self

        return getattr(instance, self.private_name)

    def __set__(self, instance, value):
        if value <= 0:
            raise ValueError("Value must be positive")

        setattr(instance, self.private_name, value)


class Product:

    price = PositiveNumber()

    def __init__(self, price):
        self.price = price


product = Product(100)

print(product.price)

product.price = 200

# product.price = -10  # Raises ValueError
```

The descriptor manages the behaviour of `price`. 🔐

## 20.2 Why descriptors matter

Python uses descriptors in many built-in mechanisms, including:

- Properties. 🔐
- Instance methods. ⚙️
- Class methods. 🏛️
- Static methods. 🧰

Descriptors are especially useful in frameworks, ORMs, validation systems, and reusable attribute-management tools. 🚀

---

# 🧬 21. `__slots__` and Object Attribute Storage

Ordinary Python instances commonly maintain instance attributes using an instance dictionary. 📦

You can inspect it:

```python
class Student:

    def __init__(self, name):
        self.name = name


student = Student("Aman")

print(student.__dict__)
```

Output:

```text
{'name': 'Aman'}
```

## 21.1 Using `__slots__`

`__slots__` declares a fixed set of instance attributes for a class. 🔐

```python
class Student:

    __slots__ = ("name", "age")

    def __init__(self, name, age):
        self.name = name
        self.age = age
```

This can reduce per-instance memory overhead in appropriate workloads and restrict arbitrary attribute creation. ⚡

```python
student = Student("Aman", 20)

# student.branch = "CSE"
# AttributeError in this basic example
```

### Important considerations

- `__slots__` changes instance storage behaviour. 🧠
- It can reduce memory use for large numbers of instances. 📉
- It can restrict dynamic attribute assignment. 🔐
- Inheritance requires careful slot design. 🧬
- Weak-reference support may require an explicit weak-reference slot. 🔗
- It does not automatically make an object immutable. ⚠️

Use it after measuring a real memory or design requirement. 📊

---

# ♻️ 22. Python Mutability, Copying and References

This section connects Python with Modules 14, 15, and 17. 🔗

Python names refer to objects, and assignment binds names to objects rather than automatically copying them. 🧠

Example:

```python
a = [10, 20, 30]
b = a

b.append(40)

print(a)
print(b)
```

Output:

```text
[10, 20, 30, 40]
[10, 20, 30, 40]
```

Both names refer to the same mutable list. 🔗

## 22.1 Mutable vs immutable objects

| Mutable examples | Immutable examples |
|---|---|
| `list` | `int` |
| `dict` | `float` |
| `set` | `bool` |
| `bytearray` | `str` |
| Many custom instances | `tuple` with immutable contents |

A tuple is immutable as a container, but it can contain references to mutable objects. ⚠️

Example:

```python
data = ([10, 20], "Python")

data[0].append(30)

print(data)
```

Output:

```text
([10, 20, 30], 'Python')
```

The tuple's element references cannot be reassigned, but the referenced list can still be modified. 🧠

## 22.2 Shallow copy

A shallow copy creates a new outer container while retaining references to nested objects. 🔗

```python
import copy

original = [[1, 2], [3, 4]]

shallow = copy.copy(original)

shallow[0].append(99)

print(original)
print(shallow)
```

The nested list is shared. ⚠️

## 22.3 Deep copy

A deep copy recursively copies supported nested objects according to the copying protocol. ♻️

```python
import copy

original = [[1, 2], [3, 4]]

deep = copy.deepcopy(original)

deep[0].append(99)

print(original)
print(deep)
```

Output:

```text
[[1, 2], [3, 4]]
[[1, 2, 99], [3, 4]]
```

Deep copying is not always appropriate. ⚠️

Some objects represent files, sockets, database connections, locks, or other resources that should not be duplicated. 🔒

## 22.4 Python compared with C++

| Concept | Python | C++ |
|---|---|---|
| Assignment | Binds another name/reference | Depends on type; may copy or move |
| Reference sharing | Common | Explicit references/pointers and value semantics |
| Copying | `copy` / `deepcopy` protocols | Copy constructors and assignment |
| Ownership | Primarily runtime-managed references | Often explicitly modelled |
| Memory cleanup | Garbage collection and finalisation mechanisms | RAII and deterministic destruction |

Python does not provide C++-style move constructors as a normal object lifecycle mechanism. ⚠️

---

# ♻️ 23. Python Memory Management

Python abstracts much of the low-level memory management from the developer. 🧠

However, understanding the runtime's behaviour is important for writing reliable applications. 🔍

## 23.1 Reference counting in CPython

CPython primarily uses reference counting for many objects. ♻️

A reference count conceptually tracks how many references keep an object alive. 🔗

Example:

```python
import sys

items = []

print(sys.getrefcount(items))
```

`sys.getrefcount()` itself temporarily adds a reference while obtaining the count, so its displayed value includes that extra reference. ⚠️

### Visualisation

```text
          name_a ──────┐
                       │
          name_b ──────┼────► List Object
                       │
          name_c ──────┘

          Several references
          point to one object.
```

When references are removed, the object's reference count may decrease. 📉

When the count reaches zero, CPython can reclaim the object immediately in ordinary cases. ♻️

## 23.2 Circular references

Reference counting alone cannot reclaim unreachable cycles. 🔄

Consider:

```python
class Node:
    pass


a = Node()
b = Node()

a.other = b
b.other = a

del a
del b
```

The objects refer to each other. 🔗

Even though the external names are deleted, the objects may still have references within the cycle. ⚠️

CPython includes cyclic garbage collection to identify and reclaim certain unreachable reference cycles. ♻️

## 23.3 Garbage collection

You can inspect the garbage collector through the `gc` module. 🧰

```python
import gc

print(gc.isenabled())

gc.collect()
```

`gc.collect()` requests a collection cycle. ⚙️

It does not mean every resource is automatically closed or released in the way an application requires. ⚠️

## 23.4 Memory leaks in Python

Python applications can still experience memory leaks or memory growth. 📈

Examples include:

- Unintentionally retaining objects in global collections. 📦
- Unbounded caches. 🗃️
- Event listeners that are never removed. 🔔
- Circular references involving finalisation complexities. 🔄
- Long-lived references to large datasets. 📊
- Native extension allocations. ⚙️

### Professional memory tools

| Tool | Purpose |
|---|---|
| `tracemalloc` | Trace Python memory allocations |
| `gc` | Inspect and control cyclic garbage collection |
| `sys.getsizeof()` | Report shallow object size |
| `memory_profiler` | External memory profiling tool |
| `objgraph` | Inspect object relationships |
| `cProfile` | Profile execution time, not memory directly |

Important: `sys.getsizeof()` generally reports an object's shallow size, not the total memory consumed by all objects it references. ⚠️

---

# 🧯 24. Resource Management and Context Managers

Garbage collection manages memory, but it does not replace deterministic cleanup of external resources. ⚠️

Examples:

- Files. 📄
- Database connections. 🗄️
- Network sockets. 🌐
- Locks. 🔒
- Temporary resources. 🧰

Python provides context managers to manage resource lifetimes. 🤝

## 24.1 Using `with`

```python
with open("example.txt", "w", encoding="utf-8") as file:
    file.write("Hello Python")
```

The context manager handles resource cleanup when control leaves the `with` block. 🔐

## 24.2 Creating a custom context manager

```python
class Resource:

    def __enter__(self):
        print("Resource acquired")
        return self

    def __exit__(self, exc_type, exc_value, traceback):
        print("Resource released")
        return False


with Resource() as resource:
    print("Using resource")
```

Output:

```text
Resource acquired
Using resource
Resource released
```

Returning `False` means an exception is not suppressed by this context manager. ⚠️

## 24.3 Using `contextlib`

Python also provides tools such as `contextmanager`. 🧰

```python
from contextlib import contextmanager


@contextmanager
def managed_resource():
    print("Acquire")
    try:
        yield
    finally:
        print("Release")


with managed_resource():
    print("Working")
```

The `finally` block ensures cleanup logic executes when the managed scope exits. 🔐

---

# 🧠 25. Type Hints and Static Type Checking

Python is dynamically typed, but it supports optional type annotations. 🧩

Type hints help developers communicate intended types and allow static analysis tools to detect certain errors. 🔍

Example:

```python
def add(a: int, b: int) -> int:
    return a + b
```

The annotations do not automatically enforce these types during ordinary Python execution. ⚠️

## 25.1 Basic annotations

```python
name: str = "Aman"
age: int = 20
marks: float = 89.5
is_student: bool = True
```

## 25.2 Collections

```python
students: list[str] = [
    "Aman",
    "Rahul",
    "Priya"
]

marks: dict[str, int] = {
    "Aman": 90,
    "Rahul": 85
}
```

## 25.3 Optional values

```python
def find_student(roll_number: int) -> str | None:
    if roll_number == 101:
        return "Aman"

    return None
```

The return type indicates that the function may return a string or `None`. 🧠

## 25.4 Generic types

Generics allow reusable components to work with multiple types while preserving useful type information. 🧩

```python
from typing import TypeVar

T = TypeVar("T")


def first_item(items: list[T]) -> T:
    return items[0]
```

## 25.5 Generic classes

```python
from typing import Generic, TypeVar

T = TypeVar("T")


class Storage(Generic[T]):

    def __init__(self):
        self._items: list[T] = []

    def add(self, item: T) -> None:
        self._items.append(item)

    def get_all(self) -> list[T]:
        return self._items


numbers = Storage[int]()
numbers.add(10)
numbers.add(20)

print(numbers.get_all())
```

## 25.6 Static type checking tools

| Tool | Purpose |
|---|---|
| mypy | Static type checking |
| Pyright | Static type analysis |
| Ruff | Linting and code-quality checks |
| Pylint | Static analysis and linting |
| BasedPyright | Enhanced Pyright-based analysis |

### Professional principle

Use type hints to make interfaces clearer and reduce avoidable mistakes, especially in larger codebases. 🏆

---

# 🧩 26. Python Modules and Packages

A professional Python application should not place every class and function inside one enormous file. ⚠️

Modules and packages help organise code into maintainable components. 🗂️

## 26.1 Module

A Python file is commonly used as a module. 📄

Example:

```text
calculator.py
```

```python
def add(a, b):
    return a + b
```

Import it:

```python
import calculator

print(calculator.add(10, 20))
```

## 26.2 Package

A package organises related modules. 📦

Example:

```text
university/
│
├── __init__.py
├── students.py
├── faculty.py
├── courses.py
└── departments.py
```

Example import:

```python
from university.students import Student
```

Modern Python also supports namespace packages, which do not necessarily require an `__init__.py` file. 🔍

## 26.3 A layered project structure

```text
university_system/
│
├── pyproject.toml
├── README.md
├── src/
│   └── university_system/
│       ├── __init__.py
│       ├── domain/
│       │   ├── student.py
│       │   ├── faculty.py
│       │   └── course.py
│       │
│       ├── services/
│       │   ├── enrollment_service.py
│       │   └── notification_service.py
│       │
│       ├── repositories/
│       │   └── student_repository.py
│       │
│       └── infrastructure/
│           └── database.py
│
└── tests/
    ├── test_student.py
    └── test_enrollment.py
```

This structure separates domain logic, application services, persistence abstractions, and infrastructure. 🧠

It is an example architecture, not a mandatory structure for every Python project. ⚙️

---

# ⚙️ 27. Exceptions and Defensive Programming

Exceptions represent errors or exceptional conditions during program execution. 🧯

Python uses exception classes and exception handling mechanisms. 🧩

Example:

```python
class InsufficientBalanceError(Exception):
    pass


class BankAccount:

    def __init__(self, balance):
        self.balance = balance

    def withdraw(self, amount):
        if amount <= 0:
            raise ValueError("Amount must be positive")

        if amount > self.balance:
            raise InsufficientBalanceError(
                "Insufficient balance"
            )

        self.balance -= amount
```

Usage:

```python
account = BankAccount(1000)

try:
    account.withdraw(1500)

except InsufficientBalanceError as error:
    print(error)
```

### Professional exception rules

- Raise specific exception types. 🎯
- Do not silently ignore important failures. ⚠️
- Avoid using exceptions for ordinary control flow when a clearer alternative exists. 🧠
- Preserve useful error context. 📝
- Do not expose sensitive internal details to external users. 🔒
- Clean up resources using context managers or `finally`. ♻️

---

# ⚡ 28. Functional Programming Features in Python

Python supports functional programming techniques alongside OOP. 🧠

These techniques can make data transformations and business logic easier to express. 🔧

## 28.1 First-class functions

Functions can be stored in variables and passed to other functions. 🧩

```python
def greet():
    return "Hello"


message = greet

print(message())
```

## 28.2 Higher-order functions

A higher-order function accepts another function or returns one. ⚙️

```python
def apply_operation(a, b, operation):
    return operation(a, b)


def add(a, b):
    return a + b


print(apply_operation(10, 20, add))
```

## 28.3 Lambda expressions

```python
square = lambda x: x * x

print(square(5))
```

Lambdas are useful for small anonymous functions, not for hiding complicated logic. ⚠️

## 28.4 Map, filter and reduce

```python
numbers = [1, 2, 3, 4, 5]

squared = list(map(lambda x: x * x, numbers))

even = list(filter(lambda x: x % 2 == 0, numbers))
```

Using `reduce`:

```python
from functools import reduce

numbers = [1, 2, 3, 4]

total = reduce(
    lambda a, b: a + b,
    numbers
)

print(total)
```

## 28.5 Comprehensions

Python comprehensions provide concise collection construction. 🧩

```python
numbers = [1, 2, 3, 4, 5]

squares = [n * n for n in numbers]

even_numbers = [
    n for n in numbers
    if n % 2 == 0
]
```

### OOP and functional programming together

A well-designed application may use:

- Classes to model domain entities. 🏗️
- Functions to transform data. 🔄
- Protocols to define capabilities. 🤝
- Immutable values to reduce accidental mutation. 🔒
- Higher-order functions to customise behaviour. ⚙️

Choosing the right combination is more important than forcing every operation into a class. 🧠

---

# ⚡ 29. Iterators, Generators and Lazy Evaluation

Python's iteration model is a major part of its programming ecosystem. 🔄

An iterable is an object that can provide an iterator. 🧩

An iterator produces values one at a time. 📤

## 29.1 Iterators

```python
numbers = [10, 20, 30]

iterator = iter(numbers)

print(next(iterator))
print(next(iterator))
print(next(iterator))
```

Output:

```text
10
20
30
```

An iterator signals completion using `StopIteration`. 🛑

## 29.2 Custom iterator

```python
class NumberIterator:

    def __init__(self, limit):
        self.limit = limit
        self.current = 1

    def __iter__(self):
        return self

    def __next__(self):
        if self.current > self.limit:
            raise StopIteration

        value = self.current
        self.current += 1

        return value


for number in NumberIterator(5):
    print(number)
```

## 29.3 Generators

A generator function uses `yield` to produce values incrementally. 🌱

```python
def generate_numbers(limit):
    for number in range(1, limit + 1):
        yield number


for value in generate_numbers(5):
    print(value)
```

A generator can preserve execution state between yielded values. 🧠

## 29.4 Why generators matter

Imagine processing a file containing millions of records. 📄

Loading everything into memory may be unnecessary. ⚠️

A generator can process records incrementally:

```python
def read_numbers(file_path):
    with open(file_path, encoding="utf-8") as file:
        for line in file:
            yield int(line.strip())
```

Generators are useful for streaming, pipelines, large datasets, and memory-conscious processing. 🚀

---

# 🔄 30. Asynchronous Programming and OOP

Python supports asynchronous programming through `async` and `await`. ⚡

Asynchronous programming is useful when an application spends time waiting for operations such as network requests or asynchronous I/O. 🌐

Example:

```python
import asyncio


class NotificationService:

    async def send(self, message):
        print(f"Sending: {message}")
        await asyncio.sleep(1)
        print("Notification sent")


async def main():
    service = NotificationService()
    await service.send("Welcome!")


asyncio.run(main())
```

### Important distinction

Asynchronous programming does not automatically make CPU-heavy computation faster. ⚠️

It is especially useful for coordinating I/O-bound work without blocking the event loop. 🔄

## 30.1 Asynchronous methods in services

```python
class DataService:

    async def fetch_data(self):
        await asyncio.sleep(1)
        return {"status": "success"}
```

The method returns an awaitable coroutine object when called. 🧠

It must be awaited or scheduled appropriately. ⚙️

---

# 🏢 31. Python in Enterprise Software Engineering

Python is used in professional systems where maintainability, reliability, security, testing, and deployment matter. 🏢

Examples include:

- Django and Flask web applications. 🌐
- FastAPI backend services. 🚀
- Data engineering pipelines. 📊
- Machine learning platforms. 🤖
- Automation services. ⚙️
- Cloud infrastructure tooling. ☁️
- Scientific applications. 🔬

## 31.1 Layered architecture

A practical application may be organised into layers. 🧱

```text
           ┌────────────────────┐
           │   API / Interface  │
           └─────────┬──────────┘
                     │
                     ▼
           ┌────────────────────┐
           │ Application Layer  │
           │     Services       │
           └─────────┬──────────┘
                     │
                     ▼
           ┌────────────────────┐
           │    Domain Layer    │
           │ Entities / Rules   │
           └─────────┬──────────┘
                     │
                     ▼
           ┌────────────────────┐
           │ Infrastructure     │
           │ Database / APIs    │
           └────────────────────┘
```

The purpose is to keep business rules from becoming tightly coupled to infrastructure details. 🧠

## 31.2 Dependency injection with Python

Dependency injection means providing a component's dependencies from outside rather than constructing every dependency internally. 🤝

Example:

```python
from typing import Protocol


class NotificationSender(Protocol):

    def send(self, message: str) -> None:
        ...


class EmailSender:

    def send(self, message: str) -> None:
        print(f"Email: {message}")


class UserService:

    def __init__(self, sender: NotificationSender):
        self.sender = sender

    def register_user(self, name: str) -> None:
        print(f"Registering {name}")
        self.sender.send("Welcome!")


sender = EmailSender()

service = UserService(sender)

service.register_user("Aman")
```

The `UserService` depends on a capability rather than directly constructing a specific email implementation. 🧩

This makes testing and future extension easier. 🚀

## 31.3 Testing through dependency injection

```python
class FakeSender:

    def __init__(self):
        self.messages = []

    def send(self, message: str) -> None:
        self.messages.append(message)


fake = FakeSender()

service = UserService(fake)

service.register_user("Aman")

assert fake.messages == ["Welcome!"]
```

A fake dependency allows the test to verify behaviour without sending an actual email. 🧪

---

# 🧪 32. Testing Python OOP Applications

Professional software needs automated tests. 🧪

Testing should verify both individual class behaviour and interactions between components. 🔍

## 32.1 Unit testing with pytest

Install:

```bash
python -m pip install pytest
```

Project:

```text
project/
│
├── student.py
└── tests/
    └── test_student.py
```

`student.py`:

```python
class Student:

    def __init__(self, name, age):
        if age < 0:
            raise ValueError("Invalid age")

        self.name = name
        self.age = age

    def is_adult(self):
        return self.age >= 18
```

`tests/test_student.py`:

```python
import pytest

from student import Student


def test_student_creation():
    student = Student("Aman", 20)

    assert student.name == "Aman"
    assert student.age == 20


def test_adult_status():
    student = Student("Aman", 20)

    assert student.is_adult() is True


def test_invalid_age():
    with pytest.raises(ValueError):
        Student("Aman", -1)
```

Run:

```bash
python -m pytest -v
```

## 32.2 Testing categories

| Testing type | Purpose |
|---|---|
| Unit testing | Test individual methods or components |
| Integration testing | Test interactions between components |
| Functional testing | Validate required behaviour |
| Regression testing | Detect previously fixed defects |
| Performance testing | Measure runtime and resource behaviour |
| Security testing | Identify security weaknesses |

### Testing principle

A test should verify observable behaviour, not merely repeat the internal implementation. 🧠

---

# 🛠️ 33. Python Professional Tooling Ecosystem

A professional Python developer should know more than the Python interpreter. 🧰

| Tool | Purpose |
|---|---|
| Python | Language runtime |
| VS Code | Code editor |
| PyCharm | Python IDE |
| pip | Package installer |
| venv | Virtual environments |
| uv | Python project and package management |
| Poetry | Dependency and project management |
| pytest | Testing |
| Ruff | Linting and formatting |
| mypy | Static type checking |
| Pyright | Static type analysis |
| Black | Code formatting |
| coverage.py | Test coverage |
| pdb | Debugging |
| cProfile | Performance profiling |
| tracemalloc | Memory allocation tracing |
| Sphinx | Documentation |
| Git | Version control |
| GitHub Actions | CI/CD |

## 33.1 Virtual environments

A virtual environment isolates project dependencies. 🔒

Create one:

```bash
python -m venv .venv
```

Activate on Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

Activate on Linux:

```bash
source .venv/bin/activate
```

Install a dependency:

```bash
python -m pip install pytest
```

Deactivate:

```bash
deactivate
```

## 33.2 Dependency management

A professional project should record its dependencies and supported Python versions. 📝

Modern Python projects commonly use `pyproject.toml` for project metadata and tool configuration. 🧩

Example:

```toml
[project]
name = "university-system"
version = "0.1.0"
requires-python = ">=3.12"
dependencies = []

[project.optional-dependencies]
dev = [
    "pytest",
    "ruff",
    "mypy"
]
```

The exact dependency-management workflow depends on the package manager chosen for the project. ⚙️

## 33.3 Code quality

Run Ruff:

```bash
ruff check .
```

Format with Ruff:

```bash
ruff format .
```

Run type checking:

```bash
mypy src/
```

Run tests:

```bash
python -m pytest -v
```

---

# 🔬 34. Python Performance and Optimisation

Readable code is important, but professional engineering also requires understanding performance. ⚡

Optimisation should be based on measurement rather than guessing. 📊

## 34.1 Big-O complexity

| Operation | Typical complexity |
|---|---:|
| List indexing | O(1) |
| List append | Amortised O(1) |
| List search | O(n) |
| Dictionary lookup | Average O(1) |
| Set membership | Average O(1) |
| Sorting | O(n log n) |

These are typical complexity expectations, not guarantees for every possible input or implementation. ⚠️

## 34.2 Profiling

```python
import cProfile


def calculate():
    total = 0

    for number in range(1_000_000):
        total += number

    return total


cProfile.run("calculate()")
```

Profiling helps identify expensive functions and execution paths. 🔍

## 34.3 Common optimisation strategies

- Choose appropriate data structures. 🧩
- Avoid unnecessary repeated computation. 🔄
- Use generators for suitable streaming workloads. 🌱
- Reduce unnecessary object creation. 📦
- Profile before changing code. 📊
- Consider algorithmic complexity first. 🧠
- Use caching only when its correctness and memory costs are understood. 🗃️
- Consider native extensions or alternative implementations for measured bottlenecks. ⚙️

### Important principle

Do not sacrifice correctness or maintainability for an unmeasured performance improvement. 🏆

---

# 🌐 35. Python Compared with Other Languages

Python's object model becomes much easier to understand when compared with other languages. 🔍

| Feature | Python | C++ | Java | JavaScript / TypeScript |
|---|---|---|---|---|
| Typing | Dynamic | Static | Static | Dynamic at runtime; TS adds static checking |
| Class model | Class-based, highly dynamic | Class-based | Class-based | Prototype-based with class syntax |
| Object creation | Usually class call | Construction | `new` for classes | Constructor calls / `new` |
| Inheritance | Single and multiple | Single and multiple | Single class inheritance | Prototype chain |
| Interfaces | ABC / Protocol | Abstract classes and concepts | Interfaces | TS interfaces / structural typing |
| Memory management | Runtime-managed | Explicit ownership/RAII commonly used | Garbage collection | Garbage collection |
| Multiple inheritance | Supported | Supported | Multiple interfaces | Prototype delegation, not conventional multiple class inheritance |
| Method resolution | MRO | Static class rules and virtual dispatch | Class/interface method rules | Prototype chain |
| Generics | Type annotations and generics | Templates | Type erasure-based generics | TypeScript generics |

## 35.1 Python vs C++

Python:

```python
class Student:

    def __init__(self, name):
        self.name = name
```

C++:

```cpp
#include <string>

class Student {
private:
    std::string name;

public:
    explicit Student(std::string studentName)
        : name(std::move(studentName)) {}
};
```

The Python version uses dynamic object attributes and runtime-managed object references. 🐍

The C++ version exposes more explicit control over value semantics, object lifetime, and resource ownership. ⚙️

## 35.2 Python vs Java

Python:

```python
class Student:

    def introduce(self):
        print("Hello")
```

Java:

```java
class Student {

    void introduce() {
        System.out.println("Hello");
    }
}
```

Python's methods explicitly declare `self`, while Java instance methods use an implicit `this` reference. 🔗

## 35.3 Python vs Go

Go does not use conventional class inheritance. ⚠️

It uses structs, methods, interfaces, and composition. 🧩

Python supports class inheritance and multiple inheritance, while Go generally favours composition and implicit interface satisfaction. 🤝

## 35.4 Python vs Rust

Rust uses ownership, borrowing, lifetimes, structs, and traits. 🦀

Python relies on runtime-managed object references and garbage collection in common implementations. ♻️

The two languages solve memory-safety and object-lifecycle problems through significantly different models. 🧠

---

# 🧪 36. Practical Coding Laboratory

The following laboratories move from basic understanding to engineering-level implementation. 🧑‍💻

## Lab 01 — Create a Student Class

**Objective:** Understand classes, instances, attributes, and methods. 🎯

Tasks:

1. Create a `Student` class. 🏗️
2. Add `name`, `roll_number`, and `branch`. 📝
3. Add a method to display student information. 🖥️
4. Create at least three objects. 🧩
5. Demonstrate that their instance data is independent. 🔍

Expected concepts: classes, objects, `self`, attributes, methods. 🧠

## Lab 02 — Constructors and Initialisation

**Objective:** Understand object initialisation. 🏗️

Tasks:

1. Implement `__init__()`. ⚙️
2. Validate input data. 🔐
3. Add default values where appropriate. 📦
4. Experiment with `__new__()` in a separate example. 🔬

Expected concepts: object creation, initialisation, validation. 🧠

## Lab 03 — Encapsulation and Properties

**Objective:** Protect object invariants. 🔐

Tasks:

1. Create a `BankAccount`. 🏦
2. Store its balance as an internal attribute. 📦
3. Implement deposit and withdrawal. 💰
4. Reject invalid amounts. 🚫
5. Expose the balance through a property. 🔍

Expected concepts: encapsulation, properties, invariants, exceptions. 🧠

## Lab 04 — Class and Static Methods

**Objective:** Distinguish method types. ⚙️

Tasks:

1. Implement an instance method. 👤
2. Implement a class method. 🏛️
3. Implement a static method. 🧰
4. Build an alternative constructor. 🏗️

Expected concepts: `self`, `cls`, decorators. 🧠

## Lab 05 — Inheritance and Overriding

**Objective:** Implement an inheritance hierarchy. 🧬

Tasks:

1. Create a `User` base class. 👤
2. Create `Student` and `Faculty` subclasses. 🎓
3. Override a shared method. 🔄
4. Reuse base initialisation with `super()`. 🤝

Expected concepts: inheritance, overriding, polymorphism. 🧠

## Lab 06 — MRO Investigation

**Objective:** Understand multiple inheritance. 🧭

Tasks:

1. Create a diamond inheritance hierarchy. 🔺
2. Inspect `ClassName.mro()`. 🔍
3. Override the same method in different classes. 🧩
4. Predict and verify the selected method. 🧠
5. Explain the result using C3 linearisation. 📐

Expected concepts: MRO, C3, method resolution. 🧠

## Lab 07 — Cooperative Multiple Inheritance

**Objective:** Build a cooperative method chain. 🤝

Tasks:

1. Create three participating classes. 🧩
2. Implement compatible method signatures. ⚙️
3. Use `super()` consistently. 🔗
4. Add a terminating root implementation. 🛑
5. Verify the method-call sequence. 🔍

Expected concepts: cooperative inheritance, MRO. 🧠

## Lab 08 — Composition

**Objective:** Build a system using collaborating objects. 🧱

Tasks:

1. Create `Address`. 🏠
2. Create `Department`. 🏛️
3. Create `Student`. 🎓
4. Pass collaborating objects into `Student`. 🤝
5. Explain why composition is suitable. 📝

Expected concepts: composition, association, delegation. 🧠

## Lab 09 — ABC and Protocol

**Objective:** Compare nominal and structural abstractions. 📐

Tasks:

1. Create a `Notification` ABC. 🔔
2. Implement email and SMS notifications. 📩
3. Define a `NotificationSender` Protocol. 🤝
4. Create an unrelated compatible class. 🧩
5. Use static type checking to validate the design. 🔍

Expected concepts: ABC, Protocol, duck typing, interfaces. 🧠

## Lab 10 — Dataclasses

**Objective:** Model structured application data. 📦

Tasks:

1. Create a `Course` dataclass. 📚
2. Add type annotations. 📝
3. Use `default_factory`. 🧰
4. Explore frozen dataclasses. 🔒
5. Compare with a manually implemented class. ⚖️

Expected concepts: dataclasses, immutability, generated methods. 🧠

## Lab 11 — Special Methods

**Objective:** Implement Python's data model. ⚙️

Tasks:

1. Create a `Vector` class. 📐
2. Implement `__repr__()`. 🔍
3. Implement `__add__()`. ➕
4. Implement `__eq__()`. ⚖️
5. Add an appropriate comparison test. 🧪

Expected concepts: dunder methods, operator overloading. 🧠

## Lab 12 — Copying and Mutability

**Objective:** Understand reference sharing and copying. 🔗

Tasks:

1. Create nested mutable objects. 📦
2. Demonstrate aliasing. 🔗
3. Use `copy.copy()`. 🧩
4. Use `copy.deepcopy()`. ♻️
5. Explain which objects are shared. 📝

Expected concepts: identity, mutability, shallow copy, deep copy. 🧠

## Lab 13 — Context Managers

**Objective:** Manage resources safely. 🔐

Tasks:

1. Create a custom context manager. 🧰
2. Implement `__enter__()`. ⚙️
3. Implement `__exit__()`. 🔒
4. Test normal and exceptional execution. 🧪
5. Compare with `contextlib`. 🔍

Expected concepts: resource lifecycle, deterministic cleanup. 🧠

## Lab 14 — Iterators and Generators

**Objective:** Implement lazy data processing. 🌱

Tasks:

1. Create a custom iterator. 🔄
2. Implement `__iter__()`. ⚙️
3. Implement `__next__()`. 📤
4. Create a generator function. 🌱
5. Compare memory behaviour conceptually. 📊

Expected concepts: iteration protocol, generators, lazy evaluation. 🧠

## Lab 15 — Type Hints and Protocols

**Objective:** Build clearer component contracts. 🤝

Tasks:

1. Annotate a service class. 📝
2. Define a Protocol. 📐
3. Implement two compatible providers. 🧩
4. Use a static type checker. 🔍
5. Document the contract. 📚

Expected concepts: type hints, generics, structural typing. 🧠

## Lab 16 — Modular Application

**Objective:** Organise a small application professionally. 🏗️

Tasks:

1. Create separate modules. 📂
2. Define domain classes. 🧩
3. Add a service layer. ⚙️
4. Add tests. 🧪
5. Document setup instructions. 📝

Expected concepts: packages, architecture, testing. 🧠

## Lab 17 — Asynchronous Service

**Objective:** Understand asynchronous object behaviour. ⚡

Tasks:

1. Create an asynchronous service. 🌐
2. Implement an `async` method. ⚙️
3. Use `await`. ⏳
4. Run multiple independent I/O tasks. 🔄
5. Explain why asynchronous execution is not automatically parallel CPU execution. 🧠

Expected concepts: coroutines, event loop, asynchronous I/O. 🧠

## Lab 18 — Memory Investigation

**Objective:** Understand Python object memory behaviour. ♻️

Tasks:

1. Inspect object identities. 🔍
2. Experiment with reference sharing. 🔗
3. Create a circular reference. 🔄
4. Inspect garbage collector behaviour. 🧰
5. Use `tracemalloc` for an allocation experiment. 📊

Expected concepts: reference counting, cyclic GC, memory profiling. 🧠

---

# 🏢 37. Professional Engineering Assignment

## Assignment ID: `STAGE-V-M27-A01`

### Project: Python University Management and Service System

**Difficulty:** Intermediate → Advanced. 🚀

**Training level:** L2 — Independent Feature Development. 🧑‍💻

### Objective

Build a modular university management system using Python's object model, dynamic capabilities, inheritance, composition, protocols, and professional development practices. 🎓

### Functional requirements

The system must support:

1. Student registration. 🎓
2. Faculty registration. 👨‍🏫
3. Department management. 🏛️
4. Course management. 📚
5. Student-course enrolment. 📝
6. Notification delivery through interchangeable providers. 🔔
7. Validation of domain rules. 🔐
8. Structured error handling. 🧯
9. Automated testing. 🧪
10. Documented public interfaces. 📖

### Technical requirements

Use:

- Python 3.12 or later. 🐍
- Classes and objects. 🏗️
- Encapsulation and properties. 🔐
- Dataclasses where appropriate. 📦
- Composition. 🧱
- Inheritance where justified. 🧬
- ABC or Protocol abstractions. 🤝
- Type annotations. 📝
- Custom exceptions. 🧯
- Context managers where resource management requires them. 🔒
- pytest. 🧪

### Architectural requirements

```text
           UNIVERSITY SYSTEM
                   │
          ┌────────┴────────┐
          ▼                 ▼
      Domain Layer      Application Layer
          │                 │
          ▼                 ▼
      Entities          Services
          │                 │
          └────────┬────────┘
                   │
                   ▼
             Abstractions
                   │
          ┌────────┼─────────┐
          ▼        ▼         ▼
       Storage  Notification  External APIs
```

### Expected repository structure

```text
university-management-python/
│
├── README.md
├── pyproject.toml
├── .gitignore
│
├── src/
│   └── university/
│       ├── __init__.py
│       │
│       ├── domain/
│       │   ├── student.py
│       │   ├── faculty.py
│       │   ├── course.py
│       │   └── department.py
│       │
│       ├── services/
│       │   ├── enrollment.py
│       │   └── notification.py
│       │
│       ├── protocols/
│       │   └── notification_sender.py
│       │
│       ├── repositories/
│       │   └── student_repository.py
│       │
│       └── exceptions/
│           └── domain_errors.py
│
├── tests/
│   ├── test_student.py
│   ├── test_course.py
│   ├── test_enrollment.py
│   └── test_notification.py
│
└── docs/
    ├── REQUIREMENTS.md
    ├── ARCHITECTURE.md
    ├── CLASS_DIAGRAM.md
    ├── API_DESIGN.md
    ├── TEST_PLAN.md
    └── DESIGN_DECISIONS.md
```

This is the expected target structure; create the directories and files as you implement the assignment. 🛠️

### Expected deliverables

| Deliverable | Description |
|---|---|
| `README.md` | Project overview and setup |
| `REQUIREMENTS.md` | Functional and nonfunctional requirements |
| `ARCHITECTURE.md` | System architecture |
| `CLASS_DIAGRAM.md` | Class relationships |
| `API_DESIGN.md` | Public component interfaces |
| `TEST_PLAN.md` | Testing strategy |
| `DESIGN_DECISIONS.md` | Important technical decisions |
| Source code | Working Python application |
| Automated tests | Repeatable verification |

### Acceptance criteria

- [ ] The application runs successfully. 🟢
- [ ] Domain objects enforce their invariants. 🔐
- [ ] Responsibilities are separated appropriately. 🧩
- [ ] Unrelated providers can satisfy required Protocols. 🤝
- [ ] Inheritance is used only where justified. 🧬
- [ ] Exceptions are handled deliberately. 🧯
- [ ] Automated tests cover important behaviour. 🧪
- [ ] Type annotations are meaningful. 📝
- [ ] The repository has clear documentation. 📚
- [ ] Git history demonstrates incremental development. 🔗

---

# 🚀 38. Advanced Engineering Challenge

## Challenge ID: `STAGE-V-M27-C01`

### Project: Extensible Python Companion Service Framework

This challenge introduces a modular service framework inspired by real AI operating systems and backend platforms. 🤖

The framework should support interchangeable services such as:

- AI model providers. 🤖
- Memory providers. 🧠
- Storage providers. 🗄️
- Notification providers. 🔔
- Authentication providers. 🔐
- Voice providers. 🎙️
- Search providers. 🔎

### Required architecture

```text
              COMPANION APPLICATION
                       │
                       ▼
               SERVICE REGISTRY
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
       AI Service   Memory Service  Storage
          │            │            │
          ▼            ▼            ▼
       Provider A   Provider A    Provider A
       Provider B   Provider B    Provider B
```

### Technical objectives

1. Define service contracts using Protocols. 🤝
2. Implement providers without forced inheritance. 🧩
3. Use dependency injection. 🔗
4. Implement provider registration. 📦
5. Validate provider capabilities. 🔍
6. Add configuration-driven selection. ⚙️
7. Write automated contract tests. 🧪
8. Document extension procedures. 📚

### Professional objective

A developer should be able to introduce a new provider without rewriting unrelated application components. 🚀

This challenge connects Python OOP with modular architecture, plugin systems, dependency inversion, and extensible AI software. 🧠

---

# 🧪 39. Technical Assessment

The following questions test conceptual understanding, implementation ability, and engineering reasoning. 📝

## Level 1 — Fundamentals

1. What is Python? 🐍
2. What is an object? 🧩
3. What is a class? 🏗️
4. Explain identity, type, and value. 🧠
5. What is dynamic typing? 🔄
6. What is `self`? 👤
7. What is `__init__()`? ⚙️
8. What is encapsulation? 🔐

## Level 2 — Intermediate

9. Explain instance, class, and static methods. ⚙️
10. Differentiate `==` and `is`. ⚖️
11. Explain inheritance and overriding. 🧬
12. What is composition? 🧱
13. Explain ABC and abstract methods. 📐
14. What is duck typing? 🦆
15. What is a Protocol? 🤝
16. Explain shallow and deep copying. ♻️

## Level 3 — Advanced

17. Explain Python's MRO. 🧭
18. What is C3 linearisation? 📐
19. Explain cooperative multiple inheritance. 🤝
20. What does `super()` actually do? 🔍
21. Explain descriptors. ⚙️
22. What is the purpose of `__slots__`? 🔐
23. Explain reference counting and cyclic GC. ♻️
24. Differentiate ABC and Protocol. 🧩
25. Explain Python's iteration protocol. 🔄
26. Explain generators and lazy evaluation. 🌱

## Level 4 — Engineering

27. Design a provider architecture using Protocols. 🏗️
28. Explain how dependency injection improves testing. 🧪
29. Design a resource-safe service using a context manager. 🔒
30. Explain how you would investigate memory growth. 📊
31. How would you structure a modular Python backend? 🧱
32. How would you test an interchangeable service provider? 🤝
33. Explain when composition is preferable to inheritance. 🧠
34. How would you introduce a new provider without breaking existing clients? 🚀

---

# 🏆 40. Professional Assessment

Technical knowledge alone is not enough for professional software development. 🧑‍💻

You must also demonstrate engineering discipline. 🧠

| Assessment | Expected evidence |
|---|---|
| Requirements analysis | Clear functional and nonfunctional requirements |
| Design | Domain model and architecture |
| Implementation | Readable, modular Python code |
| Version control | Meaningful Git commits |
| Testing | Automated tests and reproducible results |
| Debugging | Evidence-based defect investigation |
| Documentation | Clear setup and API documentation |
| Review | Ability to explain and improve design decisions |
| Delivery | Working, verifiable project |

### Simulated internship workflow

```text
        RECEIVE TASK
             │
             ▼
      UNDERSTAND REQUIREMENTS
             │
             ▼
        DESIGN SOLUTION
             │
             ▼
       CREATE GIT BRANCH
             │
             ▼
        IMPLEMENT FEATURE
             │
             ▼
         WRITE TESTS
             │
             ▼
       RUN QUALITY CHECKS
             │
             ▼
       SUBMIT PULL REQUEST
             │
             ▼
       REVIEW AND IMPROVE
             │
             ▼
       MERGE AND DOCUMENT
```

### Suggested Git workflow

```bash
git switch -c feature/python-university-system

git add .

git commit -m "feat: implement student domain model"

git push -u origin feature/python-university-system
```

Create a pull request with:

- Problem statement. 📝
- Implementation summary. 🛠️
- Test evidence. 🧪
- Design decisions. 🧠
- Known limitations. ⚠️

---

# 📊 41. Mastery and Progress Tracker

Track technical and professional mastery separately. 🎯

| Level | Meaning | Evidence |
|---|---|---|
| L0 | Not Started | No implementation |
| L1 | Concepts Understood | Can explain concepts |
| L2 | Implementation Completed | Can implement examples |
| L3 | Standard Problems Solved | Can solve normal exercises |
| L4 | Unfamiliar Problems Solved | Can handle new scenarios |
| L5 | Advanced Mastery Demonstrated | Can design and defend engineering solutions |

### Technical mastery

- [ ] Python object model. 🧠
- [ ] Dynamic typing and duck typing. 🦆
- [ ] Classes, objects, and initialisation. 🏗️
- [ ] Encapsulation and properties. 🔐
- [ ] Method categories. ⚙️
- [ ] Inheritance and composition. 🧬
- [ ] MRO and C3 linearisation. 🧭
- [ ] ABC and Protocol. 🤝
- [ ] Special methods and descriptors. 🛠️
- [ ] Dataclasses and type hints. 📦
- [ ] Copying and memory management. ♻️
- [ ] Context managers and resource safety. 🔒
- [ ] Iterators, generators, and asynchronous programming. 🔄
- [ ] Modular architecture and testing. 🧪

### Professional mastery

- [ ] Requirements analysis. 📝
- [ ] Architecture documentation. 🧱
- [ ] Git branching and commits. 🔗
- [ ] Automated testing. 🧪
- [ ] Type checking and linting. 🔍
- [ ] Debugging and profiling. 🛠️
- [ ] Pull request preparation. 🤝
- [ ] Code review. 👀
- [ ] Project delivery. 🚀

---

# 🎓 42. Completion Criteria

Module 27 is complete when you can demonstrate all of the following. 🏆

### Conceptual completion

You can explain Python's dynamic object model, inheritance, MRO, C3 linearisation, ABC, Protocol, descriptors, dataclasses, and memory management without relying entirely on memorised definitions. 🧠

### Implementation completion

You can implement classes, properties, abstract contracts, composition, multiple inheritance, type annotations, generators, and context managers correctly. 🛠️

### Engineering completion

You can build a modular Python application with automated tests, clear interfaces, documented architecture, and reproducible setup instructions. 🧪

### Professional completion

You can receive a feature requirement, design an appropriate solution, implement it, test it, submit a pull request, and explain your design decisions. 🚀

### Evidence requirement

Your mastery must be demonstrated through code, tests, documentation, and project review rather than simply marking this module as read. 📚

---

# 📚 43. Official Learning References

Use official documentation as the primary technical reference. 🔍

1. **Python Documentation:** https://docs.python.org/3/
2. **Python Tutorial:** https://docs.python.org/3/tutorial/
3. **Python Data Model:** https://docs.python.org/3/reference/datamodel.html
4. **Python Classes:** https://docs.python.org/3/tutorial/classes.html
5. **Python `abc` Module:** https://docs.python.org/3/library/abc.html
6. **Python `typing` Module:** https://docs.python.org/3/library/typing.html
7. **Python `dataclasses`:** https://docs.python.org/3/library/dataclasses.html
8. **Python `copy` Module:** https://docs.python.org/3/library/copy.html
9. **Python `gc` Module:** https://docs.python.org/3/library/gc.html
10. **Python `contextlib`:** https://docs.python.org/3/library/contextlib.html
11. **Python `dis` Module:** https://docs.python.org/3/library/dis.html
12. **pytest Documentation:** https://docs.pytest.org/
13. **mypy Documentation:** https://mypy.readthedocs.io/
14. **Ruff Documentation:** https://docs.astral.sh/ruff/

---

# 🧠 44. The Final Mental Model

Let's compress the entire module into one mental picture. 🧩

```text
                 PYTHON OOP
                     │
        ┌────────────┼────────────┐
        ▼            ▼            ▼
      OBJECTS      CLASSES      FUNCTIONS
        │            │            │
        ▼            ▼            ▼
     Identity     Instances    Behaviour
     Type         Methods      Composition
     Value        Attributes   Higher-order
        │            │            │
        └────────────┼────────────┘
                     │
                     ▼
              OBJECT RELATIONS
                     │
        ┌────────────┼────────────┐
        ▼            ▼            ▼
    Inheritance  Composition  Protocols
        │            │            │
        ▼            ▼            ▼
       MRO        Delegation   Structural
       C3         Collaboration Typing
        │            │            │
        └────────────┼────────────┘
                     │
                     ▼
              RUNTIME BEHAVIOUR
                     │
        ┌────────────┼────────────┐
        ▼            ▼            ▼
      Memory      Exceptions    Iteration
      References  Context       Async
      GC          Managers      Generators
                     │
                     ▼
             PROFESSIONAL SOFTWARE
                     │
        ┌────────────┼────────────┐
        ▼            ▼            ▼
    Architecture  Testing      Delivery
    Type Safety   Debugging    Documentation
    Modularity    CI/CD        Maintenance
```

### 🏆 Five rules to remember

1. Python variables are names bound to objects, not typed storage containers. 🧠
2. Python's flexibility comes with a responsibility to define clear contracts and validate important state. 🔐
3. MRO and C3 linearisation determine consistent method lookup in multiple inheritance. 🧭
4. Protocols allow unrelated objects to cooperate through shared capabilities. 🤝
5. Professional Python engineering requires testing, documentation, maintainability, and deliberate resource management. 🚀

---

# 📍 45. Module Status

| Component | Status |
|---|---|
| Conceptual documentation | Complete |
| Python object model | Covered |
| Dynamic typing and duck typing | Covered |
| Classes and object construction | Covered |
| Encapsulation and properties | Covered |
| Inheritance and MRO | Covered |
| C3 linearisation | Covered |
| ABC and Protocol | Covered |
| Descriptors and dataclasses | Covered |
| Memory management | Covered |
| Type hints and generics | Covered |
| Iterators and generators | Covered |
| Asynchronous programming | Covered |
| Professional engineering | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

**Next module:** 🧭

## Module 28 — OOP in C#: .NET Object Model and Interfaces

We will move from Python's dynamic object model to C# and the .NET ecosystem, exploring static typing, CLR, properties, interfaces, delegates, events, generics, LINQ, and enterprise application architecture. 🚀
