# 🐍 Chapter 21 — Constructors, Instance & Class Members

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 21 of 42  
> **Level:** Intermediate  
> **Focus:** Object Creation, `__new__()`, `__init__()`, Instance Variables, Class Variables, Instance Methods, Class Methods, Static Methods & Object Lifecycle

---

# 🎯 1. Learning Objectives

Welcome back, Python engineers! 😂🔥

Chapter 20 mein humne classes, objects, attributes, methods aur `self` ka foundation build kiya.

Ab imagine karo tum ek banking application develop kar rahe ho.

Application mein thousands of accounts hain.

Har account ka:

- Account holder.
- Account number.
- Balance.
- Account type.

Aur operations:

- Deposit.
- Withdrawal.
- Balance inquiry.
- Account creation.

Ab question hai:

**Object create hote waqt initial values kaise assign hoti hain? Shared information kaise manage hoti hai? Aur class-level operations kaise define karte hain?**

Yahi chapter 21 ka mission hai! 🚀

## By the End of This Chapter

You will understand:

- Object creation and initialisation.
- Constructors in Python.
- `__new__()` and `__init__()`.
- Default initialisation.
- Parameterised initialisation.
- Constructor arguments.
- Instance variables.
- Class variables.
- Instance methods.
- Class methods.
- Static methods.
- `@classmethod`.
- `@staticmethod`.
- Method binding.
- Object lifecycle.
- Attribute lookup.
- Class and instance namespaces.
- Practical OOP design.
- Industry applications.

---

# 🏗️ 2. Understanding Object Creation and Initialisation

Sabse pehle ek confusion clear karte hain.

Python mein object create karna aur object initialise karna exactly same operation nahi hain.

Ye two related but distinct steps hain.

## 2.1 Object Creation

Object creation means a new object instance ko allocate aur construct karna.

Python mein `__new__()` method is process ka important part hai.

## 2.2 Object Initialisation

Object initialisation means newly created object ko initial state dena.

Python mein `__init__()` method ye responsibility perform karta hai.

### Example

```python
class Student:

    def __init__(self, name):

        self.name = name


student1 = Student("Aman")

print(student1.name)
```

Output:

```text
Aman
```

Yahan `Student("Aman")` object creation expression hai.

Internally Python object creation process perform karta hai, phir initialisation ke liye `__init__()` invoke karta hai.

## 2.3 Object Creation Flow

```text
       Student("Aman")
              |
              v
        __new__() Called
              |
              v
        Object Created
              |
              v
        __init__() Called
              |
              v
        Attributes Initialised
              |
              v
        Object Returned
```

### Important Distinction

| Method | Responsibility |
|---|---|
| `__new__()` | Creates and returns an instance |
| `__init__()` | Initialises the instance |

Python beginners commonly `__init__()` ko constructor bolte hain.

Introductory programming mein ye terminology common hai, lekin technically `__new__()` object creation aur `__init__()` initialisation perform karta hai.

---

# 🧬 3. Understanding __new__()

Ab thoda advanced concept!

`__new__()` Python ka special method hai jo new object instance create karne ke process mein involved hota hai.

## 3.1 Syntax

```python
class ClassName:

    def __new__(cls, *args, **kwargs):

        instance = super().__new__(cls)

        return instance
```

Important:

- `cls` current class ko refer karta hai.
- `super().__new__(cls)` parent implementation se object create karwata hai.
- `return` created instance return karta hai.

## 3.2 Example

```python
class Student:

    def __new__(cls):

        print("Creating object")

        instance = super().__new__(cls)

        return instance

    def __init__(self):

        print("Initialising object")


student1 = Student()
```

Output:

```text
Creating object
Initialising object
```

Observe execution order:

1. `__new__()` execute hua.
2. Object create hua.
3. `__init__()` execute hua.

## 3.3 Why Does __new__() Receive cls?

Because object creation ke time class identify karni hoti hai.

`__new__()` class method-like special behaviour follow karta hai.

Isliye first argument conventionally `cls` hota hai, not `self`.

Compare:

```python
def __new__(cls):
    pass
```

```python
def __init__(self):
    pass
```

- `cls` represents the class.
- `self` represents the instance.

## 3.4 When Is __new__() Useful?

Normal Python applications mein mostly `__init__()` sufficient hota hai.

`__new__()` useful ho sakta hai:

- Immutable types subclass karte waqt.
- Special object creation control ke liye.
- Certain object caching patterns.
- Advanced metaprogramming.
- Custom instance allocation behaviour.

### Example: Immutable Type Subclass

```python
class PositiveInteger(int):

    def __new__(cls, value):

        if value < 0:

            raise ValueError("Value cannot be negative")

        return super().__new__(cls, value)


number = PositiveInteger(10)

print(number)
```

Output:

```text
10
```

Invalid input:

```python
number = PositiveInteger(-5)
```

Raises:

```text
ValueError: Value cannot be negative
```

Why `__new__()`?

Because integers are immutable. Their value is established during object creation rather than through normal attribute assignment afterward.

---

# 🎯 4. Understanding __init__()

Ab practical programming ka most frequently used initialisation method.

## 4.1 What Is __init__()?

`__init__()` is a special instance method that initialises an object's attributes after the instance has been created.

Example:

```python
class Student:

    def __init__(self):

        self.name = "Unknown"
        self.roll_number = 0
        self.marks = 0


student1 = Student()
```

Now:

```python
print(student1.name)
print(student1.roll_number)
print(student1.marks)
```

Output:

```text
Unknown
0
0
```

## 4.2 Parameterised Initialisation

```python
class Student:

    def __init__(self, name, roll_number, marks):

        self.name = name
        self.roll_number = roll_number
        self.marks = marks


student1 = Student(
    "Aman",
    101,
    90
)
```

Here:

- `name` receives `"Aman"`.
- `roll_number` receives `101`.
- `marks` receives `90`.

## 4.3 Default Arguments

Python initialisation methods default arguments bhi support karte hain.

```python
class Student:

    def __init__(
        self,
        name="Unknown",
        roll_number=0,
        marks=0
    ):

        self.name = name
        self.roll_number = roll_number
        self.marks = marks


student1 = Student()

student2 = Student("Aman", 101, 90)
```

Both objects successfully initialise honge.

## 4.4 Keyword Arguments

```python
student1 = Student(
    name="Aman",
    marks=90,
    roll_number=101
)
```

Keyword arguments readable object creation provide karte hain.

Especially jab class ke constructor mein multiple parameters hon.

## 4.5 Validating Initialisation

Production-style classes mein initial values validate karna important hai.

```python
class Student:

    def __init__(self, name, marks):

        if not name.strip():

            raise ValueError("Name cannot be empty")

        if not 0 <= marks <= 100:

            raise ValueError("Invalid marks")

        self.name = name
        self.marks = marks


student1 = Student("Aman", 90)
```

Invalid values reject ho jayengi.

### Engineering Insight

Object initialisation ke time valid state establish karna useful design practice hai.

Agar object invalid state mein create ho gaya, toh later methods unexpected behaviour produce kar sakte hain.

---

# 📦 5. Understanding Instance Variables

Instance variables individual objects ka data represent karte hain.

Example:

```python
class Employee:

    def __init__(self, name, salary):

        self.name = name
        self.salary = salary


employee1 = Employee("Aman", 40000)

employee2 = Employee("Rahul", 50000)
```

Each object has independent values.

## 5.1 Instance Variable Creation

Instance variables commonly two ways se create hote hain.

### Inside __init__()

```python
class Student:

    def __init__(self, name):

        self.name = name
```

### Through an Instance

```python
student1 = Student("Aman")

student1.roll_number = 101
```

Both approaches instance attributes create kar sakte hain.

## 5.2 Accessing Instance Variables

```python
print(student1.name)

print(student1.roll_number)
```

## 5.3 Modifying Instance Variables

```python
student1.name = "Aman Singh"
```

Now:

```python
print(student1.name)
```

Output:

```text
Aman Singh
```

## 5.4 Instance Variables in Different Objects

```python
class Laptop:

    def __init__(self, brand, ram):

        self.brand = brand
        self.ram = ram


laptop1 = Laptop("Lenovo", 8)

laptop2 = Laptop("Dell", 16)
```

| Object | Brand | RAM |
|---|---|---:|
| `laptop1` | Lenovo | 8 |
| `laptop2` | Dell | 16 |

Instance variables object-specific state maintain karte hain.

---

# 🏷️ 6. Understanding Class Variables

Ab suppose ek university management application hai.

Har student ka name aur roll number different hai.

Lekin university name sabke liye same hai.

Class variable use kar sakte hain.

## 6.1 What Is a Class Variable?

A class variable is an attribute defined in the class namespace and shared through class-level attribute lookup.

Example:

```python
class Student:

    university = "AKTU"

    def __init__(self, name):

        self.name = name


student1 = Student("Aman")

student2 = Student("Rahul")
```

Access:

```python
print(Student.university)

print(student1.university)

print(student2.university)
```

Output:

```text
AKTU
AKTU
AKTU
```

## 6.2 Class Variable vs Instance Variable

```python
class Employee:

    company = "Tech Solutions"

    def __init__(self, name, salary):

        self.name = name
        self.salary = salary
```

| Variable | Type |
|---|---|
| `company` | Class variable |
| `name` | Instance variable |
| `salary` | Instance variable |

## 6.3 Modifying Class Variables

```python
class Student:

    university = "AKTU"


student1 = Student()

student2 = Student()

Student.university = "New University"
```

Now:

```python
print(student1.university)

print(student2.university)
```

Output:

```text
New University
New University
```

Because class-level value modify hui.

## 6.4 Instance Shadowing

```python
student1.university = "Private University"
```

Now:

```python
print(student1.university)

print(student2.university)

print(Student.university)
```

Output:

```text
Private University
New University
New University
```

Why?

`student1` par instance attribute create hua jo class attribute ko shadow karta hai.

### Important

Class attributes are not automatically synchronised across all possible instance overrides.

---

# ⚠️ 7. Mutable Class Variables — A Common Bug

Ye concept bahut important hai!

Consider:

```python
class Team:

    members = []

    def add_member(self, name):

        self.members.append(name)
```

Create two objects:

```python
team1 = Team()

team2 = Team()
```

Add members:

```python
team1.add_member("Aman")

team2.add_member("Rahul")
```

Now:

```python
print(team1.members)

print(team2.members)
```

Output:

```text
['Aman', 'Rahul']
['Aman', 'Rahul']
```

Why?

Because both instances access the same class-level list.

## Correct Approach

```python
class Team:

    def __init__(self):

        self.members = []

    def add_member(self, name):

        self.members.append(name)
```

Now:

```python
team1 = Team()

team2 = Team()

team1.add_member("Aman")

team2.add_member("Rahul")
```

Output:

```text
['Aman']
['Rahul']
```

### Golden Rule 🏆

Use class variables for genuinely shared class-level information.

Use instance variables for state that belongs independently to each object.

---

# ⚙️ 8. Understanding Instance Methods

Instance methods objects ke state par operate karte hain.

Example:

```python
class BankAccount:

    def __init__(self, owner, balance):

        self.owner = owner
        self.balance = balance

    def deposit(self, amount):

        self.balance += amount

    def display_balance(self):

        print(self.balance)
```

Usage:

```python
account = BankAccount("Aman", 1000)

account.deposit(500)

account.display_balance()
```

Output:

```text
1500
```

## 8.1 How Instance Methods Work

When calling:

```python
account.deposit(500)
```

Python automatically supplies the instance to the bound method.

Conceptually similar to:

```python
BankAccount.deposit(account, 500)
```

This is why the first parameter is conventionally named `self`.

## 8.2 Accessing Instance and Class Attributes

Instance methods can access both instance and class attributes through normal attribute lookup.

```python
class Student:

    university = "AKTU"

    def __init__(self, name):

        self.name = name

    def display(self):

        print(self.name)

        print(self.university)
```

---

# 🏛️ 9. Understanding Class Methods

Ab ek interesting requirement.

Suppose ek class hai:

```python
class Student:

    university = "AKTU"
```

Tumhe class-level university information modify karni hai.

Instance method use karna possible hai, but conceptually class method more appropriate ho sakta hai.

## 9.1 What Is a Class Method?

A class method is a method that receives the class as its first argument.

Conventionally first parameter `cls` hota hai.

Class method define karne ke liye `@classmethod` decorator use hota hai.

## 9.2 Syntax

```python
class ClassName:

    @classmethod
    def method_name(cls):

        pass
```

## 9.3 Example

```python
class Student:

    university = "AKTU"

    @classmethod
    def change_university(cls, new_name):

        cls.university = new_name
```

Usage:

```python
Student.change_university("New University")

print(Student.university)
```

Output:

```text
New University
```

## 9.4 Understanding cls

Just as `self` refers to an instance, `cls` conventionally refers to the class.

Compare:

| Parameter | Refers To |
|---|---|
| `self` | Instance |
| `cls` | Class |

Neither is a Python keyword.

They are conventional parameter names.

## 9.5 Calling Class Method Through an Instance

```python
class Student:

    university = "AKTU"

    @classmethod
    def show_university(cls):

        print(cls.university)


student1 = Student()

student1.show_university()
```

Output:

```text
AKTU
```

Class methods can be called through the class or an instance.

---

# 🏭 10. Class Methods as Alternative Constructors

Ab ek powerful real-world use case!

Suppose tumhare paas employee data string format mein hai:

```text
Aman,101,50000
```

Tum is string se Employee object create karna chahte ho.

Normal constructor ko values separately chahiye.

Class method ek alternative creation interface provide kar sakta hai.

## 10.1 Example

```python
class Employee:

    def __init__(self, name, employee_id, salary):

        self.name = name
        self.employee_id = employee_id
        self.salary = salary

    @classmethod
    def from_string(cls, data):

        name, employee_id, salary = data.split(",")

        return cls(
            name,
            int(employee_id),
            float(salary)
        )


employee = Employee.from_string(
    "Aman,101,50000"
)

print(employee.name)

print(employee.employee_id)

print(employee.salary)
```

Output:

```text
Aman
101
50000.0
```

## 10.2 Why Use cls Instead of Employee?

Notice:

```python
return cls(...)
```

This uses the class received by the method.

It is especially useful when subclasses inherit the class method, because `cls` can refer to the subclass.

### Industry Uses

Alternative constructors useful hain:

- JSON data conversion.
- Database records.
- CSV records.
- Configuration parsing.
- API response conversion.
- Different input formats.

---

# 🧰 11. Understanding Static Methods

Ab third method category!

Suppose tumhare class mein ek utility operation hai.

Usse:

- Instance state access nahi karna.
- Class state access nahi karna.

But logically class ke domain se related hai.

A static method useful ho sakta hai.

## 11.1 What Is a Static Method?

A static method is a function defined inside a class that does not automatically receive an instance or class as its first argument.

It is declared using `@staticmethod`.

## 11.2 Syntax

```python
class ClassName:

    @staticmethod
    def method_name():

        pass
```

## 11.3 Example

```python
class Calculator:

    @staticmethod
    def add(a, b):

        return a + b


result = Calculator.add(10, 20)

print(result)
```

Output:

```text
30
```

No `self` or `cls` parameter is automatically supplied.

## 11.4 Static Method Through Instance

```python
calculator = Calculator()

print(calculator.add(5, 10))
```

Output:

```text
15
```

Static methods can also be accessed through instances.

## 11.5 Practical Validation Example

```python
class Student:

    @staticmethod
    def is_valid_marks(marks):

        return 0 <= marks <= 100
```

Usage:

```python
print(Student.is_valid_marks(90))

print(Student.is_valid_marks(120))
```

Output:

```text
True
False
```

---

# ⚖️ 12. Instance Method vs Class Method vs Static Method

BHAI! Ye comparison exam aur interview dono ke liye important hai. 😂🔥

| Feature | Instance Method | Class Method | Static Method |
|---|---|---|---|
| Decorator | None required | `@classmethod` | `@staticmethod` |
| First parameter | `self` | `cls` | No automatic parameter |
| Receives instance | Yes | No | No |
| Receives class | Through normal access | Yes | No |
| Access instance state | Yes | Not directly | Not directly |
| Access class state | Yes | Yes | Only if explicitly accessed |
| Common use | Object operations | Class-level operations | Utility operations |

## 12.1 Combined Example

```python
class Employee:

    company = "Tech Solutions"

    def __init__(self, name, salary):

        self.name = name
        self.salary = salary

    # Instance method
    def display(self):

        print(self.name, self.salary)

    # Class method
    @classmethod
    def change_company(cls, name):

        cls.company = name

    # Static method
    @staticmethod
    def is_valid_salary(salary):

        return salary >= 0


employee = Employee("Aman", 50000)

employee.display()

Employee.change_company("Open Systems")

print(Employee.company)

print(Employee.is_valid_salary(50000))
```

Output:

```text
Aman 50000
Open Systems
True
```

### Decision Rule

Ask three questions:

1. Does the method need the current object's state? Use an instance method.
2. Does it need the class itself? Use a class method.
3. Does it need neither automatically? A static method may be suitable.

---

# 🔬 13. Understanding Method Binding

Ab thoda Python internals!

When an instance method is accessed through an object, Python creates a bound method.

Example:

```python
class Student:

    def display(self):

        print("Student details")


student1 = Student()

method = student1.display

print(method)
```

Conceptually, `method` carries information about:

- The underlying function.
- The instance to which it is bound.

## 13.1 Bound Method

```python
student1.display()
```

Similar to:

```python
Student.display(student1)
```

## 13.2 Inspecting Bound Method

```python
print(method.__self__)
```

This refers to the bound instance.

```python
print(method.__func__)
```

This refers to the underlying function.

These attributes help understand Python's method-binding behaviour.

---

# 🔍 14. Attribute Lookup and Namespaces

Python objects aur classes apne attributes ko different namespaces mein maintain karte hain.

## 14.1 Instance Namespace

```python
class Student:

    university = "AKTU"

    def __init__(self, name):

        self.name = name


student1 = Student("Aman")

print(student1.__dict__)
```

Output:

```python
{'name': 'Aman'}
```

Instance dictionary mein instance attributes appear karte hain in this example.

## 14.2 Class Namespace

```python
print(Student.__dict__)
```

Class namespace mein class-defined attributes aur methods milte hain, along with Python's class metadata.

## 14.3 Attribute Lookup

When accessing:

```python
student1.university
```

Python normal attribute lookup process perform karta hai.

In a simple class without custom attribute access:

1. Instance attribute lookup.
2. Class attribute lookup.
3. Inherited attribute lookup through the method resolution order.

Real lookup behaviour descriptors and special methods se more complex ho sakta hai. We'll explore more advanced details in later chapters.

---

# 🔄 15. Understanding Object Lifecycle

Object lifecycle means object creation se lekar object destruction tak ka lifetime.

## 15.1 Object Creation

```python
student = Student("Aman")
```

Object create aur initialise hota hai.

## 15.2 Object Usage

```python
print(student.name)
```

Object methods aur attributes access kiye ja sakte hain.

## 15.3 Object Reference Removal

```python
del student
```

This removes the name `student` from the current namespace.

Important:

`del student` necessarily object ko immediately destroy nahi karta.

Agar another reference object ko refer kar raha hai, object remains reachable.

## 15.4 Reference Example

```python
class Student:

    pass


student1 = Student()

student2 = student1

del student1
```

Now `student2` still refers to the object.

## 15.5 Garbage Collection

Python memory management reference counting aur garbage collection mechanisms use karta hai.

Unreachable objects ki memory eventually reclaim ho sakti hai.

However, exact cleanup timing guarantee nahi hoti.

## 15.6 __del__() Method

Python `__del__()` finalizer method support karta hai.

Example:

```python
class Demo:

    def __del__(self):

        print("Finalizer called")


obj = Demo()

del obj
```

Output in common CPython situations:

```text
Finalizer called
```

But important:

`__del__()` ko reliable resource cleanup mechanism mat samajhna.

Object destruction timing implementation-dependent ho sakti hai, reference cycles aur interpreter shutdown behaviour complications create kar sakte hain.

Files, network connections aur other resources ke liye context managers prefer karo.

---

# 🏢 16. Industry Reality Check — Employee Management System

Ab practical engineering simulation! 😂🔥

**Scenario: Hypothetical Employee Management Application**

Requirements:

- Employees create karna.
- Employee details maintain karna.
- Company name shared rakhna.
- Salary validation.
- Alternative employee creation from CSV-like strings.

## Step 1 — Design

```text
Employee
   |
   ├── Class Attribute
   |      company
   |
   ├── Instance Attributes
   |      name
   |      employee_id
   |      salary
   |
   ├── Instance Methods
   |      display()
   |      update_salary()
   |
   ├── Class Methods
   |      change_company()
   |      from_string()
   |
   └── Static Methods
          validate_salary()
```

## Step 2 — Implementation

```python
class Employee:

    company = "Open Systems"

    def __init__(self, name, employee_id, salary):

        if not name.strip():

            raise ValueError("Name is required")

        if employee_id <= 0:

            raise ValueError("Invalid employee ID")

        if not self.is_valid_salary(salary):

            raise ValueError("Invalid salary")

        self.name = name
        self.employee_id = employee_id
        self.salary = salary

    def display(self):

        print("Name:", self.name)

        print("Employee ID:", self.employee_id)

        print("Salary:", self.salary)

        print("Company:", self.company)

    def update_salary(self, new_salary):

        if not self.is_valid_salary(new_salary):

            raise ValueError("Invalid salary")

        self.salary = new_salary

    @classmethod
    def change_company(cls, new_company):

        if not new_company.strip():

            raise ValueError("Company name required")

        cls.company = new_company

    @classmethod
    def from_string(cls, data):

        name, employee_id, salary = data.split(",")

        return cls(
            name,
            int(employee_id),
            float(salary)
        )

    @staticmethod
    def is_valid_salary(salary):

        return salary >= 0
```

## Step 3 — Create Objects

```python
employee1 = Employee(
    "Aman",
    101,
    50000
)

employee2 = Employee.from_string(
    "Rahul,102,60000"
)
```

## Step 4 — Perform Operations

```python
employee1.update_salary(55000)

Employee.change_company("Engineering Systems")

employee1.display()

print()

employee2.display()
```

## Step 5 — Testing

| Test | Expected Result |
|---|---|
| Valid employee creation | Success |
| Empty employee name | ValueError |
| Negative employee ID | ValueError |
| Negative salary | ValueError |
| Salary update | Updated instance state |
| Company change | Class-level value updated |
| `from_string()` | New employee object |

## Step 6 — Engineering Review

Questions an engineer should ask:

- Can two employees share the same ID?
- Should salary be stored as `float` or `Decimal`?
- Can users directly modify salary?
- Is company name globally shared or should it belong to an organisation object?
- How are employee records persisted?
- How will concurrent updates be handled?

### Industry Lesson

Good OOP design is not just about writing more methods.

It is about choosing the correct responsibility for each class and each method.

---

# 🧪 17. Practical Programming Laboratory

Time for hands-on implementation! 💻🔥

## Lab 1 — Student Constructor

Create a `Student` class with:

- Name.
- Roll number.
- Marks.

Use parameterised initialisation.

## Lab 2 — Default Initialisation

Create an `Employee` class with default values.

Allow objects to be created with or without arguments.

## Lab 3 — Instance Variables

Create multiple laptop objects.

Each should maintain independent:

- Brand.
- Model.
- RAM.
- Storage.

## Lab 4 — Class Variables

Create a `University` class.

Maintain a shared university name.

Change it using the class itself.

## Lab 5 — Class Method

Implement a class method that changes shared configuration.

## Lab 6 — Alternative Constructor

Create an `Employee.from_string()` class method.

Input:

```text
Aman,101,50000
```

Return an Employee object.

## Lab 7 — Static Method

Create a `Calculator` class with static methods:

- Addition.
- Subtraction.
- Multiplication.
- Division.

## Lab 8 — Object Lifecycle

Create objects and experiment with:

- Multiple references.
- `del`.
- `id()`.
- Object reachability.

## Lab 9 — Custom __new__()

Create a class that prints messages during object creation and initialisation.

Observe execution order.

## Lab 10 — Complete Banking Model

Implement:

- Account creation.
- Deposit.
- Withdrawal.
- Balance display.
- Class-level bank name.
- Static amount validation.
- Class method for changing bank name.

---

# ⚠️ 18. Common Mistakes and Debugging

## Mistake 1 — Confusing __new__() and __init__()

Remember:

- `__new__()` creates and returns an instance.
- `__init__()` initialises an instance.

## Mistake 2 — Using self in a Class Method

Incorrect:

```python
@classmethod
def display(self):
    pass
```

Conventionally use:

```python
@classmethod
def display(cls):
    pass
```

## Mistake 3 — Using cls in an Instance Method

Incorrect convention:

```python
def display(cls):
    pass
```

Prefer:

```python
def display(self):
    pass
```

## Mistake 4 — Mutable Class Variables

Avoid shared lists or dictionaries when each object should have independent state.

## Mistake 5 — Treating Static Methods Like Instance Methods

A static method does not automatically receive `self`.

## Mistake 6 — Calling __init__() Manually

Use normal object creation rather than manually calling initialisation methods.

## Mistake 7 — Assuming del Immediately Destroys an Object

`del` removes a reference or binding, not necessarily the object itself.

## Mistake 8 — Using __del__() for Critical Cleanup

Prefer context managers for reliable resource management.

---

# 🎓 19. AKTU Examination Preparation

Exam mode ON! 📚🔥

## Important Short Answer Questions

1. Define constructor.
2. What is `__init__()`?
3. What is `__new__()`?
4. Differentiate `__new__()` and `__init__()`.
5. Define instance variables.
6. Define class variables.
7. What is an instance method?
8. What is a class method?
9. What is a static method?
10. Explain `self`.
11. Explain `cls`.
12. What is `@classmethod`?
13. What is `@staticmethod`?
14. What is object lifecycle?
15. What is garbage collection?
16. What is `__del__()`?
17. What is method binding?

## Important Long Answer Questions

1. Explain object creation and initialisation in Python.
2. Differentiate `__new__()` and `__init__()` with examples.
3. Explain instance variables and class variables.
4. Explain instance methods, class methods and static methods.
5. Explain the use of `@classmethod` and `@staticmethod`.
6. Explain alternative constructors.
7. Explain object lifecycle and garbage collection.
8. Explain method binding in Python.
9. Explain class and instance namespaces.
10. Develop an Employee Management System using OOP.

## Important Programming Questions

1. Create a class with a parameterised initializer.
2. Demonstrate default arguments in `__init__()`.
3. Demonstrate class and instance variables.
4. Implement a class method.
5. Implement a static method.
6. Create an alternative constructor.
7. Demonstrate `__new__()` and `__init__()` execution.
8. Create a BankAccount class.
9. Create an Employee class with salary validation.
10. Demonstrate object references and lifecycle.

---

# 🎤 20. Interview Preparation

### Q1. What is the difference between __new__() and __init__()?

`__new__()` creates and returns an object instance, whereas `__init__()` initialises the created instance.

### Q2. What is a class variable?

An attribute defined in the class namespace and accessed through class-level attribute lookup.

### Q3. What is an instance variable?

An attribute associated with a particular object instance.

### Q4. What is a class method?

A method that receives the class as its first argument and is defined using `@classmethod`.

### Q5. What is a static method?

A method defined using `@staticmethod` that receives neither an instance nor class automatically.

### Q6. What is the purpose of cls?

It conventionally represents the class passed to a class method.

### Q7. Can class methods create objects?

Yes. They can act as alternative constructors using `return cls(...)`.

### Q8. Can static methods access class variables?

They can access them explicitly through the class name, but no class is automatically supplied.

### Q9. What is method binding?

It is the process by which accessing an instance method through an object produces a bound method associated with that instance.

### Q10. Does del destroy an object immediately?

No. It removes a reference or binding. The object may remain alive if other references exist.

### Q11. Why should __del__() not be used for critical resource cleanup?

Its execution timing and behaviour are not reliable enough for deterministic resource management.

### Q12. What is an alternative constructor?

A class method that provides another way to create and initialise instances from a different input representation.

---

# 🧩 21. Knowledge Check — MCQs

**Q1. Which method is responsible for creating an object instance?**

A. `__init__()`  
B. `__new__()`  
C. `__start__()`  
D. `__create__()`

**Q2. Which method initialises an object?**

A. `__new__()`  
B. `__init__()`  
C. `__main__()`  
D. `__del__()`

**Q3. Which parameter conventionally represents the class?**

A. `self`  
B. `object`  
C. `cls`  
D. `class`

**Q4. Which decorator defines a class method?**

A. `@staticmethod`  
B. `@classmethod`  
C. `@property`  
D. `@method`

**Q5. Which decorator defines a static method?**

A. `@classmethod`  
B. `@staticmethod`  
C. `@instance`  
D. `@object`

**Q6. Which variable belongs to an individual instance?**

A. Class variable  
B. Instance variable  
C. Global variable only  
D. Module variable

**Q7. Which method receives an instance automatically?**

A. Normal instance method  
B. Static method  
C. Class method  
D. None

**Q8. What does `del obj` do?**

A. Always destroys the object immediately  
B. Removes the reference binding  
C. Deletes the class  
D. Clears all class variables

**Q9. Which is commonly used for alternative constructors?**

A. Static method  
B. Class method  
C. Instance method only  
D. `__del__()`

**Q10. Which method should be preferred for deterministic resource cleanup?**

A. `__del__()`  
B. `with` context manager  
C. `id()`  
D. `del`

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | C |
| Q4 | B |
| Q5 | B |
| Q6 | B |
| Q7 | A |
| Q8 | B |
| Q9 | B |
| Q10 | B |

---

# 🚀 22. Engineering Challenges

Ab independent engineering practice! 😎🔥

## Challenge 1 — University Management

Create:

- Student class.
- Teacher class.
- Course class.

Implement appropriate constructors and methods.

## Challenge 2 — Banking Application

Implement:

- Account creation.
- Deposit.
- Withdrawal.
- Class-level bank information.
- Static validation.
- Alternative account creation.

## Challenge 3 — Device Registry

Create a device class with:

- Device ID.
- Name.
- Platform.
- Status.

Add class-level device count.

## Challenge 4 — Employee Factory

Create an Employee class that supports multiple input formats through alternative constructors.

## Challenge 5 — Object Lifecycle Explorer

Create a program that demonstrates:

- Object creation.
- Multiple references.
- Reference deletion.
- Garbage collection concepts.

## Challenge 6 — OOP Design Review

Take your previous procedural programs and identify:

- Which data belongs together?
- Which functions operate on that data?
- Which attributes should be instance-level?
- Which attributes should be class-level?
- Which operations should be class methods?
- Which operations should be static methods?

---

# 🏁 23. Chapter Mastery Checklist

Before moving to Chapter 22:

- [ ] Explain object creation and initialisation.
- [ ] Understand `__new__()`.
- [ ] Understand `__init__()`.
- [ ] Implement default initialisation.
- [ ] Implement parameterised initialisation.
- [ ] Use keyword arguments.
- [ ] Create instance variables.
- [ ] Create class variables.
- [ ] Understand mutable class attribute problems.
- [ ] Implement instance methods.
- [ ] Implement class methods.
- [ ] Implement static methods.
- [ ] Understand `self`.
- [ ] Understand `cls`.
- [ ] Create alternative constructors.
- [ ] Understand method binding.
- [ ] Inspect object namespaces.
- [ ] Understand object references.
- [ ] Understand object lifecycle.
- [ ] Explain garbage collection.
- [ ] Understand why context managers are preferred for resource cleanup.

---

# 🔗 24. References & Further Learning

1. [Python Official Documentation — Classes](https://docs.python.org/3/tutorial/classes.html)
2. [Python Official Documentation — Data Model](https://docs.python.org/3/reference/datamodel.html)
3. [Python Official Documentation — object.__new__() and object.__init__()](https://docs.python.org/3/reference/datamodel.html#object.__new__)
4. [Python Official Documentation — classmethod()](https://docs.python.org/3/library/functions.html#classmethod)
5. [Python Official Documentation — staticmethod()](https://docs.python.org/3/library/functions.html#staticmethod)
6. [Python Official Documentation — Garbage Collector](https://docs.python.org/3/library/gc.html)

---

# 🎉 Chapter 21 Complete!

BHAIIII! 😂🔥

Aaj humne OOP ke internal mechanics ko samjha.

Quick revision:

| Concept | Purpose |
|---|---|
| `__new__()` | Object creation |
| `__init__()` | Object initialisation |
| Instance variable | Individual object state |
| Class variable | Class-level shared information |
| Instance method | Operates on instance |
| Class method | Receives class |
| Static method | No automatic instance/class argument |
| `self` | Current instance |
| `cls` | Current class |
| `@classmethod` | Defines class method |
| `@staticmethod` | Defines static method |
| `__del__()` | Finalizer hook |
| `del` | Removes a reference/binding |

## 🧠 Today's Engineering Takeaway

A well-designed class should have a clear initialisation strategy, meaningful state and methods that operate on the correct level.

Object creation, state management and resource cleanup are separate responsibilities.

**The better you understand object lifecycle, the better you can design reliable Python applications.** ❤️

---

# ⏭️ Coming Next: Chapter 22 — Inheritance, Polymorphism & Encapsulation

Bhai, ab OOP ka next major level unlock hone wala hai! 🔓🔥

Next chapter mein:

- Inheritance.
- Parent and child classes.
- Single inheritance.
- Multiple inheritance.
- Multilevel inheritance.
- Hierarchical inheritance.
- Method overriding.
- Polymorphism.
- Duck typing.
- Encapsulation.
- Name mangling.
- `super()`.
- Method Resolution Order (MRO).

Abhi tak tumne individual objects aur classes design kiye.

Next chapter mein seekhoge ki classes ek doosre ke saath relationships kaise establish karti hain aur common interfaces ke through different objects ko kaise use karte hain.

**OOP ka real power ab shuru hone wala hai!** 😂🚀
