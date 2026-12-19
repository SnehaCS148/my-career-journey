# 🐍 Chapter 28 — Type Hints, Dataclasses & Modern Python Features

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Advanced Python Foundations  
> **Chapter:** 28 of 42  
> **Level:** Beginner → Intermediate → Advanced  
> **Focus:** Type Annotations, Static Type Checking, Dataclasses, Enums, Modern Python Syntax and Professional Code Design

---

# 🎯 1. Chapter Mission — Python Ko Professional Banate Hain!

Yaar, ek situation imagine karo. 😎

Tum ek software engineering team mein kaam kar rahe ho. Tumhare teammate ne ek function likha:

```python
def calculate_total(price, quantity):
    return price * quantity
```

Function perfectly kaam kar raha hai. Lekin ek problem hai. 🤔

- `price` integer hona chahiye ya float?
- `quantity` string ho sakta hai?
- Function ka output integer hoga ya float?
- Kya `None` pass kar sakte hain?
- Kya function invalid input handle karta hai?

Code dekhkar kuch answers obvious nahi hain. 😵

Ab isi function ko improve karte hain:

```python
def calculate_total(price: float, quantity: int) -> float:
    return price * quantity
```

Ab function ka expected input aur output clearer hai. 🎯

Yahi Type Hints ka basic purpose hai.

Lekin ek important baat: Python type hints by default runtime par arguments ko automatically enforce nahi karte. Ye primarily developers, IDEs aur static type checkers ke liye information provide karte hain. ⚠️

## 📌 Learning Outcomes

Chapter complete karne ke baad tum:

- Type hints aur type annotations understand kar paoge.
- Function parameters aur return types annotate kar paoge.
- `list`, `dict`, `tuple`, `set` aur generic types annotate kar paoge.
- `Optional`, `Union`, `Literal` aur `Any` understand kar paoge.
- `TypedDict` aur `Protocol` ka introduction samajh paoge.
- Static type checking ka purpose identify kar paoge.
- Dataclasses create aur customise kar paoge.
- `field()`, `default_factory` aur frozen dataclasses use kar paoge.
- Enums aur modern Python syntax explore kar paoge.
- Professional Python project mein in features ko apply kar paoge. 🚀

---

# 🧠 2. Type Hints Kya Hote Hain?

Python dynamically typed language hai.

Iska matlab variable ka type declare karna mandatory nahi hota. Python runtime par object ka type determine karta hai. 🐍

### Without Type Hints

```python
def greet(name):
    return "Hello " + name


print(greet("Aman"))
```

**Output:**

```text
Hello Aman
```

Code simple hai, lekin function ka expected input explicitly documented nahi hai.

### With Type Hints

```python
def greet(name: str) -> str:
    return "Hello " + name


print(greet("Aman"))
```

**Output:**

```text
Hello Aman
```

Ab:

- `name: str` indicates expected string input.
- `-> str` indicates expected string return value.

### Syntax

```python
def function_name(parameter: type) -> return_type:
    pass
```

| Component | Meaning |
|---|---|
| `parameter: type` | Parameter annotation |
| `-> return_type` | Return annotation |
| `:` | Annotation separator |
| `->` | Return annotation indicator |

### Important: Python Runtime Behaviour

```python
def add(a: int, b: int) -> int:
    return a + b


print(add("Hello ", "World"))
```

**Output:**

```text
Hello World
```

Surprise! 😂

Python ne automatically type error raise nahi kiya.

Reason: Type annotations by themselves runtime enforcement provide nahi karte.

Agar actual runtime validation chahiye, toh explicit validation, suitable libraries ya application-level checks implement karne padenge. 🔐

---

# 🏷️ 3. Variable Annotations

Python variables ko bhi annotate kiya ja sakta hai.

### Example

```python
name: str = "Aman"

age: int = 20

percentage: float = 85.5

is_student: bool = True
```

Yahan annotations variable ke expected types communicate karte hain.

### Without Initial Value

```python
marks: float
```

Yeh variable annotation hai, lekin is statement se `marks` ko value assign nahi hui.

```python
marks: float = 92.5
```

Ab value assign ho gayi. 🎯

### Multiple Variables

```python
name: str = "Aman"
city: str = "Kanpur"
country: str = "India"
```

### Why Is This Useful?

- Code readability improve hoti hai. 📖
- IDE autocomplete better ho sakta hai.
- Static analysis possible hoti hai.
- Large projects mein interfaces clearer hote hain.
- Team members expected data types understand kar sakte hain.

---

# 🔢 4. Function Parameters and Return Type Annotations

Functions mein type hints ka sabse common use hota hai.

### Example 1 — Integer Function

```python
def square(number: int) -> int:
    return number * number


print(square(5))
```

**Output:**

```text
25
```

### Example 2 — String Function

```python
def format_name(first_name: str, last_name: str) -> str:
    return first_name + " " + last_name


print(format_name("Aman", "Singh"))
```

**Output:**

```text
Aman Singh
```

### Example 3 — Function Returning Nothing

```python
def display_message(message: str) -> None:
    print(message)


display_message("Welcome!")
```

**Output:**

```text
Welcome!
```

`None` return annotation ka meaning hai ki function ka intended return value `None` hai.

### Example 4 — Default Arguments

```python
def greet(name: str, greeting: str = "Hello") -> str:
    return f"{greeting}, {name}!"


print(greet("Aman"))
print(greet("Aman", "Welcome"))
```

**Output:**

```text
Hello, Aman!
Welcome, Aman!
```

### Engineering Rule

Type hints function ka contract communicate karte hain.

Lekin input validation aur business rules ko separately implement karna hota hai. ⚙️

---

# 📦 5. Collection Type Hints

Real applications mein functions sirf integers aur strings handle nahi karte.

They work with lists, dictionaries, tuples, sets aur nested data structures. 🧠

Modern Python mein built-in collection types directly annotate kiye ja sakte hain.

## 5.1 List

```python
numbers: list[int] = [10, 20, 30, 40]

names: list[str] = ["Aman", "Rahul", "Sneha"]
```

Yahan `list[int]` ka meaning hai integer elements wali list.

## 5.2 Tuple

```python
student: tuple[str, int] = ("Aman", 20)
```

Is tuple mein first element string aur second element integer expected hai.

### Variable-Length Tuple

```python
marks: tuple[int, ...] = (80, 85, 90, 95)
```

`...` ka meaning hai ki tuple mein zero ya more integer elements ho sakte hain.

## 5.3 Dictionary

```python
student_marks: dict[str, int] = {
    "Math": 90,
    "Python": 95,
    "DSA": 88
}
```

Yahan:

- Keys: strings.
- Values: integers.

## 5.4 Set

```python
unique_ids: set[int] = {101, 102, 103}
```

## 5.5 Nested Collections

```python
students: dict[str, list[int]] = {
    "Aman": [85, 90, 95],
    "Rahul": [80, 88, 91]
}
```

Yahan dictionary ke har key ke against integer marks ki list stored hai.

### Quick Reference

| Type Hint | Meaning |
|---|---|
| `list[int]` | Integer list |
| `list[str]` | String list |
| `tuple[int, str]` | Fixed-position tuple |
| `tuple[int, ...]` | Variable-length integer tuple |
| `dict[str, int]` | String keys, integer values |
| `set[int]` | Integer set |
| `dict[str, list[int]]` | Nested dictionary and list |

**Version Note:** Built-in generic syntax such as `list[int]` and `dict[str, int]` is supported from Python 3.9. Older codebases may use `List` and `Dict` from `typing`. 🚀

---

# 🔀 6. Union Types and Optional Values

Kabhi-kabhi function multiple possible types accept karta hai.

Example: A user ID integer bhi ho sakta hai aur string bhi.

### Union Using `Union`

```python
from typing import Union


def display_id(user_id: Union[int, str]) -> str:
    return f"User ID: {user_id}"


print(display_id(101))
print(display_id("USR-101"))
```

**Output:**

```text
User ID: 101
User ID: USR-101
```

### Modern Union Syntax

Python 3.10+ mein `|` operator use kar sakte hain.

```python
def display_id(user_id: int | str) -> str:
    return f"User ID: {user_id}"
```

Yeh `Union[int, str]` ka modern alternative hai.

## Optional Type

Suppose function ko username mil bhi sakta hai aur missing bhi ho sakta hai.

```python
from typing import Optional


def greet(name: Optional[str]) -> str:
    if name is None:
        return "Hello, Guest!"

    return f"Hello, {name}!"


print(greet("Aman"))
print(greet(None))
```

**Output:**

```text
Hello, Aman!
Hello, Guest!
```

`Optional[str]` equivalent hai:

```python
str | None
```

### Important Concept

`Optional[str]` ka meaning optional argument nahi hai.

Iska meaning hai ki value `str` ya `None` ho sakti hai.

Agar parameter omit karna bhi allowed banana hai, toh default value define karni hogi:

```python
def greet(name: str | None = None) -> str:
    if name is None:
        return "Hello, Guest!"

    return f"Hello, {name}!"
```

---

# 🎯 7. Any, Literal and Final

Ab kuch useful typing constructs samajhte hain.

## 7.1 Any

`Any` kisi bhi type ki value represent kar sakta hai.

```python
from typing import Any


def process_data(data: Any) -> Any:
    return data
```

`Any` type checker ko type restrictions relax karne deta hai.

Lekin iska excessive use type safety ke benefits ko reduce kar sakta hai. ⚠️

## 7.2 Literal

`Literal` allowed values ko restrict karne ke liye use hota hai.

```python
from typing import Literal


def set_status(status: Literal["active", "inactive"]) -> str:
    return f"Status changed to {status}"


print(set_status("active"))
```

**Output:**

```text
Status changed to active
```

Static type checker unsupported literal values identify kar sakta hai.

## 7.3 Final

`Final` kisi variable ya attribute ko type checker ke perspective se reassign na karne ke intent ko communicate karta hai.

```python
from typing import Final


MAX_USERS: Final[int] = 100
```

Yeh Python runtime par automatic constant enforcement nahi karta.

Static type checker is rule ko verify karne mein help kar sakta hai.

---

# 🧩 8. Type Aliases

Suppose tumhare project mein repeatedly complicated type annotations use ho rahe hain.

Example:

```python
dict[str, list[tuple[int, str]]]
```

Har function mein itna complex annotation likhna annoying ho sakta hai. 😂

Isliye type aliases useful hote hain.

### Traditional Type Alias

```python
StudentRecord = dict[str, list[tuple[int, str]]]
```

Usage:

```python
def process_students(records: StudentRecord) -> None:
    print(records)
```

### Modern `type` Statement

Python 3.12+ mein:

```python
type StudentID = int | str
```

Usage:

```python
def find_student(student_id: StudentID) -> str:
    return f"Searching student: {student_id}"
```

Type aliases complex type expressions ko meaningful names dete hain.

**Engineering Benefit:** Type annotations readable aur maintainable bante hain. 📖

---

# 🧱 9. TypedDict — Structured Dictionaries

Python applications mein JSON-like dictionaries bahut common hain.

Lekin normal dictionary annotations sirf key aur value types describe karte hain.

Kabhi-kabhi humein exact keys aur unke corresponding value types define karne hote hain.

Iske liye `TypedDict` useful hai.

### Example

```python
from typing import TypedDict


class Student(TypedDict):
    name: str
    age: int
    is_active: bool


student: Student = {
    "name": "Aman",
    "age": 20,
    "is_active": True
}


print(student["name"])
```

**Output:**

```text
Aman
```

### Why TypedDict?

Yeh dictionary ke expected structure ko document karta hai.

Static type checkers missing keys aur incompatible value types detect karne mein help kar sakte hain.

### Important

`TypedDict` normal dictionary hi represent karta hai.

Yeh runtime par automatically schema validation perform nahi karta.

Agar external JSON data validate karna hai, toh actual validation logic ya dedicated validation library use karni hogi. 🔐

---

# 🔌 10. Protocol — Structural Typing

Yeh section thoda advanced hai, lekin bahut important! 🔥

Traditional object-oriented programming mein inheritance ke through interfaces-like behaviour organise kiya ja sakta hai.

Python typing system mein `Protocol` structural typing support karta hai.

### Example

```python
from typing import Protocol


class Drawable(Protocol):

    def draw(self) -> None:
        ...


class Circle:

    def draw(self) -> None:
        print("Drawing Circle")


class Square:

    def draw(self) -> None:
        print("Drawing Square")


def render(shape: Drawable) -> None:
    shape.draw()


render(Circle())
render(Square())
```

**Output:**

```text
Drawing Circle
Drawing Square
```

Notice karo:

`Circle` aur `Square` ne explicitly `Drawable` inherit nahi kiya.

Lekin dono ke paas required `draw()` method hai.

Static type checker structural compatibility identify kar sakta hai.

### Nominal vs Structural Typing

| Nominal Typing | Structural Typing |
|---|---|
| Declared inheritance/type relationship important | Required structure important |
| Explicit relationship | Compatible members matter |
| ABCs commonly used | Protocol commonly used |

**Real Engineering Use:** Plugin systems, reusable interfaces aur loosely coupled architecture mein Protocol useful ho sakta hai. ⚙️

---

# 🔍 11. Static Type Checking

Ab ek important question:

Agar Python runtime par type hints enforce nahi karta, toh unka practical benefit kya hai?

Answer: Static Type Checking! 🧠

Static type checker code execute kiye bina type-related inconsistencies identify karne mein help karta hai.

Popular tools:

- mypy
- Pyright
- IDE-integrated type analysis

### Example

```python
def calculate_age(age: int) -> int:
    return age + 1


result = calculate_age("twenty")
```

Normal Python execution mein function ke andar string aur integer addition `TypeError` raise karega.

Static type checker ise execution se pehle identify kar sakta hai.

### Mypy Example

Install:

```bash
python -m pip install mypy
```

File:

```python
# app.py

def add(a: int, b: int) -> int:
    return a + b


print(add(10, 20))
```

Check:

```bash
mypy app.py
```

### Pyright

Pyright bhi Python static type checker hai.

VS Code ke Python development ecosystem mein iska use common hai.

### Static vs Dynamic Type Checking

| Static Type Checking | Dynamic Type Checking |
|---|---|
| Code analysis before execution | Runtime behaviour |
| Type checker inspect karta hai | Python runtime objects inspect karta hai |
| Potential errors early identify | Actual execution par errors |
| Tool required ho sakta hai | Python runtime naturally performs dynamic operations |

### Important Engineering Note

Static type checker perfect proof system nahi hai.

Dynamic features, `Any`, incomplete annotations aur external data boundaries ki wajah se kuch problems undetected reh sakti hain.

Type hints, static analysis, tests aur runtime validation ko complementary tools ki tarah use karo. 🚀

---

# 🏗️ 12. Dataclasses Kya Hote Hain?

Ab chapter ka doosra major topic! 🎉

Suppose tumhe ek `Student` class create karni hai.

```python
class Student:

    def __init__(self, name, age, branch):
        self.name = name
        self.age = age
        self.branch = branch
```

Yeh code perfectly valid hai.

Lekin jab classes primarily data store karne ke liye use hoti hain, toh constructor aur repetitive methods ka boilerplate increase ho sakta hai.

Python ka `dataclasses` module is problem ko solve karne mein help karta hai.

**A dataclass is a class enhanced by a decorator that can automatically generate common methods based on its declared fields.**

### Basic Dataclass

```python
from dataclasses import dataclass


@dataclass
class Student:

    name: str
    age: int
    branch: str


student = Student("Aman", 20, "CSE")

print(student)
```

**Output:**

```text
Student(name='Aman', age=20, branch='CSE')
```

Dekha! 😲

Humne manually `__init__()` aur `__repr__()` implement nahi kiya.

`@dataclass` ne default configuration ke according ye methods generate kar diye.

### Dataclass Common Generated Methods

By default, `@dataclass` commonly generates:

- `__init__()`
- `__repr__()`
- `__eq__()`

Other behaviour configuration ke through control kiya ja sakta hai.

---

# ⚙️ 13. Dataclass Fields and Default Values

Dataclasses mein fields define karne ke multiple ways hain.

### Example

```python
from dataclasses import dataclass


@dataclass
class Product:

    name: str
    price: float
    quantity: int = 1


product = Product("Keyboard", 1500.0)

print(product)
```

**Output:**

```text
Product(name='Keyboard', price=1500.0, quantity=1)
```

Yahan `quantity` ki default value 1 hai.

### Important Rule

Required fields ko default-valued fields se pehle define karna chahiye.

Invalid ordering:

```python
@dataclass
class Product:

    quantity: int = 1
    name: str
```

Isse dataclass constructor generation mein error aayega because a non-default field follows a default field.

### Why Does This Matter?

Generated `__init__()` method ke parameters ki ordering valid honi chahiye.

Isliye dataclass field order carefully design karo. 🧠

---

# 🧺 14. `default_factory` — Mutable Default Trap

Yeh section bahut important hai! ⚠️

Normal Python classes mein mutable default arguments ka trap hum Chapter 14 mein already dekh chuke hain.

Dataclasses mein bhi mutable default values ko carefully handle karna hota hai.

### Incorrect Approach

```python
from dataclasses import dataclass


@dataclass
class Team:

    members: list[str] = []
```

Modern Python dataclasses mutable defaults ko reject karte hain when they are unhashable, instead of silently sharing such a default.

### Correct Approach

```python
from dataclasses import dataclass, field


@dataclass
class Team:

    members: list[str] = field(default_factory=list)


team_one = Team()
team_two = Team()

team_one.members.append("Aman")

print(team_one.members)
print(team_two.members)
```

**Output:**

```text
['Aman']
[]
```

### `default_factory` Kya Karta Hai?

Jab bhi new object create hota hai, `default_factory` ek fresh default value generate karta hai.

Is example mein har `Team` object ko independent list milti hai.

### Other Examples

```python
from dataclasses import dataclass, field


@dataclass
class Student:

    name: str
    subjects: list[str] = field(default_factory=list)
    metadata: dict[str, str] = field(default_factory=dict)
```

**Engineering Rule:** Mutable per-instance defaults ke liye `default_factory` use karo. 🔥

---

# 🧊 15. Frozen Dataclasses

Kabhi-kabhi tum chahte ho ki object creation ke baad uske fields reassign na kiye ja sakein.

Dataclasses `frozen=True` provide karte hain.

### Example

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Point:

    x: int
    y: int


point = Point(10, 20)

print(point)
```

**Output:**

```text
Point(x=10, y=20)
```

Ab:

```python
point.x = 50
```

**Result:**

```text
FrozenInstanceError
```

### Important Limitation

Frozen dataclass shallow immutability provide karta hai.

Agar uske andar mutable object stored hai, toh us object ke contents mutate ho sakte hain.

```python
from dataclasses import dataclass, field


@dataclass(frozen=True)
class Group:

    members: list[str] = field(default_factory=list)


group = Group()

group.members.append("Aman")

print(group.members)
```

**Output:**

```text
['Aman']
```

Field reference reassign nahi hua, lekin list mutate ho gayi.

Isliye `frozen=True` ko deep immutability mat samajhna. ⚠️

---

# 🧰 16. Dataclass Field Customisation

Dataclasses mein `field()` function additional field behaviour configure karne deta hai.

### Example

```python
from dataclasses import dataclass, field


@dataclass
class User:

    username: str

    password: str = field(repr=False)

    tags: list[str] = field(default_factory=list)


user = User(
    username="aman",
    password="secret123"
)

print(user)
```

**Output:**

```text
User(username='aman', tags=[])
```

`repr=False` ke karan password generated representation mein include nahi hua.

### Other Useful Field Options

| Option | Purpose |
|---|---|
| `default` | Default value |
| `default_factory` | Default value create karne wala callable |
| `repr=False` | Generated representation se field exclude |
| `compare=False` | Generated equality comparisons mein field ignore |
| `init=False` | Generated constructor mein field exclude |
| `metadata` | Additional field metadata |

### Important Security Note

`repr=False` password ko secure storage mechanism nahi banata.

Password hashing, secure handling aur proper authentication architecture separately implement karni hoti hai. 🔐

---

# 🧬 17. Dataclass Inheritance

Dataclasses inheritance support karte hain.

### Example

```python
from dataclasses import dataclass


@dataclass
class Person:

    name: str
    age: int


@dataclass
class Student(Person):

    roll_number: int
    branch: str


student = Student(
    "Aman",
    20,
    101,
    "CSE"
)

print(student)
```

**Output:**

```text
Student(name='Aman', age=20, roll_number=101, branch='CSE')
```

Child dataclass parent fields inherit karta hai.

Lekin field ordering aur default values ke rules inheritance mein bhi apply hote hain.

Advanced dataclass designs mein `kw_only=True` useful ho sakta hai, particularly constructor argument ordering ko manageable rakhne ke liye. ⚙️

---

# 🏷️ 18. Enums — Named Constants

Ab ek aur useful modern Python concept!

Suppose application mein order status maintain karna hai.

Without Enum:

```python
status = "pending"
```

Problem: Developer accidentally `"pendng"` ya `"Pending"` likh sakta hai.

Isse inconsistent values create ho sakti hain. 😵

### Enum Solution

```python
from enum import Enum


class OrderStatus(Enum):

    PENDING = "pending"
    SHIPPED = "shipped"
    DELIVERED = "delivered"
    CANCELLED = "cancelled"


status = OrderStatus.PENDING

print(status)
print(status.value)
```

**Output:**

```text
OrderStatus.PENDING
pending
```

### Usage

```python
from enum import Enum


class OrderStatus(Enum):

    PENDING = "pending"
    SHIPPED = "shipped"
    DELIVERED = "delivered"


def update_order(status: OrderStatus) -> None:

    if status == OrderStatus.PENDING:
        print("Order is waiting")

    elif status == OrderStatus.SHIPPED:
        print("Order is on the way")

    elif status == OrderStatus.DELIVERED:
        print("Order delivered")


update_order(OrderStatus.SHIPPED)
```

**Output:**

```text
Order is on the way
```

### Why Enums?

- Named constants.
- Restricted set of symbolic values.
- Readable application logic.
- Fewer accidental string mismatches.
- Better code organisation.

### `IntEnum`

`IntEnum` integer-compatible enum behaviour provide karta hai.

```python
from enum import IntEnum


class Priority(IntEnum):

    LOW = 1
    MEDIUM = 2
    HIGH = 3


print(Priority.HIGH > Priority.LOW)
```

**Output:**

```text
True
```

---

# 🆕 19. Modern Python Features

Ab kuch modern Python features explore karte hain jo professional codebases mein useful hain. 🚀

## 19.1 Structural Pattern Matching

Python 3.10 mein `match-case` introduce hua.

```python
def process_status(status: str) -> str:

    match status:

        case "success":
            return "Operation completed"

        case "pending":
            return "Waiting for processing"

        case "failed":
            return "Operation failed"

        case _:
            return "Unknown status"


print(process_status("success"))
```

**Output:**

```text
Operation completed
```

`match-case` sirf traditional switch statement ka replacement nahi hai.

Yeh structural pattern matching support karta hai, jisme complex data structures aur patterns match kiye ja sakte hain.

## 19.2 Walrus Operator `:=`

Python 3.8 mein assignment expression introduce hua.

```python
numbers = [10, 20, 30, 40]

if (count := len(numbers)) > 3:
    print(f"Total numbers: {count}")
```

**Output:**

```text
Total numbers: 4
```

Yahan expression ke andar variable assign bhi hua aur value evaluate bhi hui.

Iska use carefully karo; excessive use readability reduce kar sakta hai.

## 19.3 f-Strings

Formatted string literals readable string formatting provide karte hain.

```python
name = "Aman"
marks = 95

print(f"{name} scored {marks} marks.")
```

**Output:**

```text
Aman scored 95 marks.
```

Modern Python versions mein f-strings aur expressive hue hain.

For example, Python 3.8+ mein debugging-style `=` syntax:

```python
total = 100

print(f"{total=}")
```

**Output:**

```text
total=100
```

## 19.4 Dictionary Merge Operator

Python 3.9+ mein dictionary union operator available hai.

```python
default_config = {
    "theme": "light",
    "language": "English"
}

user_config = {
    "theme": "dark"
}

final_config = default_config | user_config

print(final_config)
```

**Output:**

```text
{'theme': 'dark', 'language': 'English'}
```

Right-side dictionary duplicate keys ke liye precedence rakhti hai.

## 19.5 `Self` Type

Python 3.11 mein standard library `typing.Self` available hai.

Yeh methods ke return type ko current class type se associate karne mein help karta hai.

```python
from typing import Self


class Builder:

    def configure(self, name: str) -> Self:
        self.name = name
        return self


builder = Builder().configure("Application")
```

`Self` fluent interfaces aur inheritance-friendly method annotations mein useful hai.

---

# 🏢 20. Industry Reality Check — Student Management System

Ab ek hypothetical engineering project design karte hain. 😎

Suppose university ke liye Student Management System build karna hai.

System mein student profiles, academic records aur enrollment statuses maintain honge.

### 🔴 Initial Design Problems

- Dictionary keys inconsistent hain.
- Functions ka expected data type unclear hai.
- Default list values accidentally shared ho sakti hain.
- Status strings mein spelling mistakes ho sakti hain.
- Data models repetitive hain.

### 🟢 Improved Design

```python
from dataclasses import dataclass, field
from enum import Enum


class EnrollmentStatus(Enum):

    ACTIVE = "active"
    INACTIVE = "inactive"
    GRADUATED = "graduated"


@dataclass
class Student:

    name: str
    roll_number: int
    branch: str
    marks: list[float] = field(default_factory=list)
    status: EnrollmentStatus = EnrollmentStatus.ACTIVE


def calculate_average(student: Student) -> float:

    if not student.marks:
        return 0.0

    return sum(student.marks) / len(student.marks)


def display_student(student: Student) -> None:

    print(f"Name: {student.name}")
    print(f"Roll Number: {student.roll_number}")
    print(f"Branch: {student.branch}")
    print(f"Average: {calculate_average(student):.2f}")
    print(f"Status: {student.status.value}")


student = Student(
    name="Aman",
    roll_number=101,
    branch="CSE",
    marks=[85, 90, 95]
)

display_student(student)
```

**Output:**

```text
Name: Aman
Roll Number: 101
Branch: CSE
Average: 90.00
Status: active
```

### Architecture Improvements

| Feature | Benefit |
|---|---|
| Type hints | Expected data types documented |
| Dataclass | Less repetitive model code |
| Enum | Consistent status representation |
| `default_factory` | Independent marks lists |
| Function annotations | Clear function contracts |
| Static type checker | Potential type errors detected early |

### Testing Strategy

1. Student object creation test karo. 🧪
2. Empty marks list test karo.
3. Average calculation verify karo.
4. Different enrollment statuses test karo.
5. Static type checking run karo.
6. Invalid external input ke liye runtime validation implement karo.

### Trade-Offs

- Type annotations maintain karni padti hain.
- Static type checking additional development step hai.
- Dataclasses every domain model ke liye suitable nahi hoti.
- Enum changes API compatibility affect kar sakte hain.
- Type hints runtime validation ka substitute nahi hain.

**Engineering Lesson:** Professional code ka objective sirf program ko run karwana nahi, balki uske data contracts aur structure ko understandable banana bhi hai. 🚀

---

# ⚖️ 21. Dataclass vs Normal Class vs NamedTuple

Interview aur architecture discussions ke liye yeh comparison important hai. 🎯

| Feature | Normal Class | Dataclass | NamedTuple |
|---|---|---|---|
| Boilerplate | Developer writes | Reduced automatically | Reduced automatically |
| Mutability | Configurable | Mutable by default | Immutable |
| Custom methods | Yes | Yes | Yes |
| Generated constructor | No, unless implemented | Yes | Yes |
| Field annotations | Optional | Important | Important |
| Typical use | Complex behaviour | Data-oriented models | Lightweight immutable records |

### When to Use What?

**Normal Class:** Jab complex custom behaviour aur lifecycle control required ho. ⚙️

**Dataclass:** Jab primarily structured data represent karna ho aur convenient generated methods chahiye hon. 📦

**NamedTuple:** Jab lightweight immutable record-like structure chahiye ho. 🧊

---

# 🧪 22. Practical Laboratory

Ab theory ko real code mein convert karte hain. 💻🔥

## Lab 1 — Typed Calculator

Calculator functions create karo:

- Addition.
- Subtraction.
- Multiplication.
- Division.

Har function mein input aur return annotations use karo.

## Lab 2 — Student Dataclass

Student dataclass create karo.

Fields:

- Name.
- Roll number.
- Branch.
- Marks.

Average calculation method implement karo.

## Lab 3 — Enum-Based Order System

Order status ke liye Enum create karo.

Possible states:

- Pending.
- Processing.
- Shipped.
- Delivered.
- Cancelled.

## Lab 4 — Typed API Response

`TypedDict` ke through API response structure define karo.

## Lab 5 — Protocol-Based Design

`PaymentProcessor` Protocol create karo.

Different payment processor classes implement karo.

## Lab 6 — Frozen Configuration

Frozen dataclass ke through application configuration model banao.

## Lab 7 — Static Type Checking

Apne project par mypy ya Pyright run karo.

Type errors identify karke fix karo.

---

# 🎓 23. AKTU Semester Examination Preparation

Exam point of view se definitions, syntax, comparisons aur short programs important hain. 📚

## Important Short Questions

**Q1. What are type hints in Python?**

Type hints are annotations that indicate the expected types of variables, function parameters and return values.

**Q2. Does Python enforce type hints automatically at runtime?**

No. Python does not automatically enforce ordinary type annotations at runtime.

**Q3. What is a dataclass?**

A dataclass is a class enhanced by the `@dataclass` decorator to automatically generate common methods based on its declared fields.

**Q4. What is the purpose of `default_factory`?**

It provides a callable that creates a default value when a dataclass instance is created.

**Q5. What is a frozen dataclass?**

A frozen dataclass prevents normal reassignment of its fields after object creation.

**Q6. What is an Enum?**

An Enum defines a collection of named symbolic constants.

**Q7. What is `TypedDict`?**

`TypedDict` describes the expected structure and value types of dictionary keys for static type checking.

**Q8. What is a Protocol?**

A Protocol defines a structural interface that compatible objects can satisfy without explicitly inheriting from it.

## Important Long Questions

1. Explain type hints in Python with examples.
2. Explain function annotations and variable annotations.
3. Differentiate between static and dynamic type checking.
4. Explain Union and Optional types.
5. Explain dataclasses with suitable examples.
6. Explain `default_factory` and frozen dataclasses.
7. Differentiate between normal classes and dataclasses.
8. Explain Enums and their applications.
9. Explain TypedDict and Protocol.
10. Explain modern Python features with examples.

---

# 🎤 24. Interview Questions and Answers

### Q1. Is Python statically typed or dynamically typed?

Python is dynamically typed. Variables can reference objects of different types during program execution.

### Q2. What is the difference between type hints and runtime validation?

Type hints communicate expected types and support static analysis. Runtime validation actively checks actual values during execution.

### Q3. What does `-> None` indicate?

It indicates that a function is expected to return `None`.

### Q4. What is the difference between `Any` and `object`?

`Any` largely disables static type restrictions for the annotated value. `object` represents the base object type, so operations generally require appropriate type narrowing or checks.

### Q5. What is the difference between `Optional[int]` and `int | None`?

They represent the same union of integer and `None` values. The `|` syntax is supported from Python 3.10.

### Q6. Why use dataclasses?

They reduce repetitive code for data-oriented classes by generating common methods.

### Q7. What is the purpose of `frozen=True`?

It prevents normal field reassignment after dataclass object creation.

### Q8. Is a frozen dataclass deeply immutable?

No. Mutable objects stored inside it may still be mutated.

### Q9. Why use Enum instead of strings?

Enums provide named symbolic values and help avoid inconsistent representations.

### Q10. What is structural typing?

Structural typing checks whether an object provides the required structure or behaviour rather than requiring a specific declared inheritance relationship.

---

# 🧠 25. Multiple Choice Questions

**Q1. Which symbol is used for return type annotations?**

A. `:`  
B. `->`  
C. `=>`  
D. `::`

**Answer:** B — `->` ✅

**Q2. Are ordinary Python type hints automatically enforced at runtime?**

A. Yes  
B. No  
C. Only for integers  
D. Only for strings

**Answer:** B — No ✅

**Q3. Which decorator is used to create dataclasses?**

A. `@class`  
B. `@model`  
C. `@dataclass`  
D. `@structure`

**Answer:** C — `@dataclass` ✅

**Q4. Which function provides a fresh mutable default for each dataclass instance?**

A. `default()`  
B. `factory()`  
C. `default_factory`  
D. `new_default()`

**Answer:** C — `default_factory` ✅

**Q5. Which option makes a dataclass frozen?**

A. `immutable=True`  
B. `frozen=True`  
C. `constant=True`  
D. `readonly=True`

**Answer:** B — `frozen=True` ✅

**Q6. Which module provides Enum?**

A. `enum`  
B. `typing`  
C. `dataclasses`  
D. `collections`

**Answer:** A — `enum` ✅

**Q7. Which typing construct describes dictionary key structure?**

A. `TypedDict`  
B. `TypeList`  
C. `KeyDict`  
D. `DataMap`

**Answer:** A — `TypedDict` ✅

**Q8. Which Python version introduced the `match-case` statement?**

A. Python 3.7  
B. Python 3.8  
C. Python 3.9  
D. Python 3.10

**Answer:** D — Python 3.10 ✅

---

# 🏗️ 26. Engineering Challenges

Ab thoda real software engineering work! 😎

### Challenge 1 — Typed Student Management Library

Build a student management module.

Requirements:

- Typed functions.
- Dataclass models.
- Enum-based status.
- Input validation.
- Automated tests.

### Challenge 2 — Application Configuration

Create a configuration system using frozen dataclasses.

Include:

- Application name.
- Debug mode.
- Database URL.
- API timeout.
- Maximum connections.

Sensitive configuration values ko logs aur representations mein expose mat karo. 🔐

### Challenge 3 — Payment Processor Protocol

Create a Protocol for payment processing.

Implement two compatible classes:

- CardPaymentProcessor.
- UpiPaymentProcessor.

Static type checker se compatibility verify karo.

### Challenge 4 — API Response Model

JSON-like API responses ke liye `TypedDict` define karo.

External input ke liye separate runtime validation implement karo.

### Challenge 5 — Professional Python Package

Ek mini package create karo:

```text
student_management/
│
├── __init__.py
├── models.py
├── services.py
├── enums.py
├── interfaces.py
├── validators.py
└── tests/
    └── test_students.py
```

Requirements:

- Type annotations.
- Dataclasses.
- Enums.
- Protocols.
- Static type checking.
- Unit tests.
- Documentation.

---

# 📋 27. Chapter Summary

Aaj humne professional Python development ke important tools explore kiye. 🔥

| Concept | Key Learning |
|---|---|
| Type Hints | Expected types communicate karna |
| Function Annotations | Parameters and return types |
| Collection Types | Typed lists, tuples, dictionaries |
| Union | Multiple possible types |
| Optional | Value or None |
| Any | Flexible typing |
| Literal | Restricted literal values |
| Final | Intended non-reassignment |
| Type Aliases | Complex types ko reusable names |
| TypedDict | Structured dictionaries |
| Protocol | Structural typing |
| Static Checking | Type issues early identify karna |
| Dataclasses | Reduced boilerplate |
| default_factory | Fresh default values |
| Frozen Dataclass | Field reassignment restrictions |
| Enum | Named symbolic constants |
| match-case | Structural pattern matching |
| Walrus Operator | Assignment expressions |

### Final Checklist

- [ ] Type hints explain kar sakta hoon.
- [ ] Function annotations likh sakta hoon.
- [ ] Collection types annotate kar sakta hoon.
- [ ] Union aur Optional use kar sakta hoon.
- [ ] TypedDict implement kar sakta hoon.
- [ ] Protocol explain kar sakta hoon.
- [ ] Static type checker run kar sakta hoon.
- [ ] Dataclasses create kar sakta hoon.
- [ ] default_factory use kar sakta hoon.
- [ ] Frozen dataclasses understand karta hoon.
- [ ] Enums implement kar sakta hoon.
- [ ] Modern Python features identify kar sakta hoon.

---

# 🌍 28. Career Connection — Professional Python Engineering

Yaar, ab ek important shift notice karo. 🧠

Beginning mein tumhara focus hota hai:

**"Code kaise likhna hai?"**

Professional engineering mein focus expand ho jata hai:

- Code ka contract kya hai?
- Data structure predictable hai?
- Team members interface understand kar sakte hain?
- Static analysis possible hai?
- Models maintainable hain?
- Invalid external input safely handle hota hai?
- Future changes kitne easily possible hain?

Type hints, dataclasses, enums aur protocols in questions ko address karne mein help karte hain. 🚀

### Industry Applications

| Domain | Application |
|---|---|
| Backend Engineering | API models and service contracts |
| Data Engineering | Structured data models |
| Automation | Typed configuration |
| Testing | Better test interfaces |
| Open Source | Maintainable public APIs |
| Systems Tools | Predictable data structures |
| Framework Development | Protocols and reusable interfaces |

### Android and Systems Engineering Connection

Python-based build scripts, automation utilities aur developer tools mein structured configuration aur type annotations useful ho sakte hain.

Jab tum Android/Linux ecosystem ke tooling repositories explore karoge, maintainable Python code likhne ki ability tumhare liye valuable hogi. 🐧

**Career takeaway:** Type hints aur structured data models tumhare code ko sirf executable nahi, balki understandable aur maintainable banate hain. ❤️

---

# 📚 29. Official References

- Python Documentation — `typing`: https://docs.python.org/3/library/typing.html
- Python Documentation — Dataclasses: https://docs.python.org/3/library/dataclasses.html
- Python Documentation — `enum`: https://docs.python.org/3/library/enum.html
- Python Documentation — Function Annotations: https://docs.python.org/3/reference/compound_stmts.html#function-definitions
- Python Documentation — Structural Pattern Matching: https://docs.python.org/3/reference/compound_stmts.html#the-match-statement
- Mypy Documentation: https://mypy.readthedocs.io/
- Pyright Documentation: https://github.com/microsoft/pyright

---

# 🎉 Chapter 28 Completed!

Yaarrrrr! 😂🔥

Ab tum Python mein functions aur classes likhne ke saath unke expected data contracts bhi communicate kar sakte ho.

Tumhe samajh aa gaya hai ki:

- Type hints readability improve karte hain. 🧠
- Static type checking potential issues early identify kar sakti hai. 🔍
- Dataclasses repetitive code reduce karti hain. 📦
- Enums consistent symbolic values provide karte hain. 🏷️
- Protocols loosely coupled interfaces design karne mein help karte hain. ⚙️

**Remember:** Python ki flexibility uski strength hai, aur good engineering practices us flexibility ko maintainable software mein convert karti hain. 🚀

## ⏭️ Next Chapter 29 — Python Development Environment & Virtual Environments

Agli meeting mein hum professional development environment setup karenge! 💻

Virtual environments, dependency isolation, project configuration aur reproducible development workflows samjhenge. Director sahab ka next order: *"Mere laptop par chal raha hai, production server par kyun nahi?"* 😂🔥

**Keep Coding. Keep Debugging. Keep Building!** ❤️🐍
