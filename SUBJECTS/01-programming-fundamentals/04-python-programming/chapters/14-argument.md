# 🐍 Chapter 14 — Function Arguments and Advanced Function Design

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 14 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Positional Arguments, Keyword Arguments, Default Arguments, Variable-Length Arguments, `*args`, `**kwargs` & Argument Unpacking

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎🔥

Chapter 13 mein humne functions create karna, call karna, parameters define karna aur return statements use karna seekha.

Ab ek function ko flexible banane ka time hai!

Suppose tum ek employee registration function bana rahe ho:

```python
def register_employee(name, age, department):
    print(name, age, department)
```

Call:

```python
register_employee("Aman", 20, "Engineering")
```

Perfect! Lekin agar department optional ho toh?

Agar function ko 5 employees ke names ek saath pass karne hon toh?

Agar user arbitrary number of configuration options pass kare toh?

Har situation ke liye alag function banana sensible approach nahi hai.

Isliye Python multiple argument-passing mechanisms provide karta hai.

## By the End of This Chapter

You will understand:

- Positional arguments.
- Keyword arguments.
- Default arguments.
- Positional-only parameters.
- Keyword-only parameters.
- Variable-length positional arguments.
- `*args`.
- Variable-length keyword arguments.
- `**kwargs`.
- Argument unpacking.
- Mutable default argument problems.
- Function parameter design.
- Practical function architecture.

---

# 📥 2. Understanding Function Arguments

Sabse pehle ek basic distinction revise karte hain.

```python
def greet(name):
    print("Hello", name)


greet("Aman")
```

Yahan:

- `name` = Parameter
- `"Aman"` = Argument

Parameter function definition mein declare hota hai.

Argument function call ke time supply kiya jata hai.

Lekin Python mein arguments pass karne ke multiple ways hain.

Aaj hum ek-ek karke explore karenge. 🚀

---

# 📌 3. Positional Arguments

## 3.1 What Are Positional Arguments?

Jab function call ke time arguments ko unki position ke according parameters se match kiya jata hai, toh unhe **Positional Arguments** kehte hain.

Example:

```python
def student_details(name, age, branch):
    print("Name:", name)
    print("Age:", age)
    print("Branch:", branch)


student_details("Aman", 20, "CSE")
```

Output:

```text
Name: Aman
Age: 20
Branch: CSE
```

Mapping:

| Parameter | Argument |
|---|---|
| name | Aman |
| age | 20 |
| branch | CSE |

Python arguments ko order ke according assign karta hai.

## 3.2 Why Are They Called Positional?

Example:

```python
def calculate(a, b):
    return a - b


print(calculate(20, 5))
```

Output:

```text
15
```

Mapping:

```text
a = 20
b = 5
```

Lekin:

```python
print(calculate(5, 20))
```

Output:

```text
-15
```

Dekha? Position change hui aur result bhi change ho gaya.

## 3.3 Missing Positional Arguments

```python
def calculate(a, b):
    return a + b


calculate(10)
```

Output:

```text
TypeError
```

Reason: Function ko two required arguments chahiye the, lekin sirf one provide hua.

## 3.4 Extra Positional Arguments

```python
def calculate(a, b):
    return a + b


calculate(10, 20, 30)
```

Output:

```text
TypeError
```

Reason: Function two positional arguments expect karta hai, lekin three receive hue.

### Engineering Insight 🧠

Positional arguments concise hote hain, lekin long function calls mein readability reduce ho sakti hai.

Example:

```python
create_user("Aman", 20, "CSE", True, "India")
```

Is call mein values ka meaning immediately obvious nahi hai.

Aage hum keyword arguments se is problem ko solve karenge.

---

# 🏷️ 4. Keyword Arguments

## 4.1 What Are Keyword Arguments?

Jab function call ke time argument ko parameter ke naam ke saath provide kiya jata hai, toh use **Keyword Argument** kehte hain.

Example:

```python
def student_details(name, age, branch):
    print("Name:", name)
    print("Age:", age)
    print("Branch:", branch)


student_details(
    name="Aman",
    age=20,
    branch="CSE"
)
```

Output:

```text
Name: Aman
Age: 20
Branch: CSE
```

Yahan arguments explicitly parameter names ke saath pass hue.

## 4.2 Changing Argument Order

Keyword arguments ka major advantage:

```python
student_details(
    branch="CSE",
    name="Aman",
    age=20
)
```

Same output!

Kyun?

Python parameter names ke basis par values map karta hai.

Position par depend nahi karta.

## 4.3 Mixing Positional and Keyword Arguments

Python positional aur keyword arguments ko combine karne deta hai.

```python
def employee(name, age, department):
    print(name, age, department)


employee("Aman", age=20, department="Engineering")
```

Valid!

Lekin positional arguments, keyword arguments se pehle aane chahiye.

Invalid:

```python
employee(name="Aman", 20, "Engineering")
```

Ye `SyntaxError` produce karega.

## 4.4 Duplicate Argument Assignment

```python
def greet(name):
    print(name)


greet("Aman", name="Rahul")
```

Output:

```text
TypeError
```

Reason: `name` parameter ko do different arguments assign karne ki attempt hui.

### Positional vs Keyword Arguments

| Positional | Keyword |
|---|---|
| Position ke according mapping | Parameter name ke according mapping |
| Order important | Order flexible |
| Concise | More readable |
| Long calls mein ambiguous ho sakta hai | Explicit intent show karta hai |

---

# ⚙️ 5. Default Arguments

Ab maan lo ek function mein department mostly `"Engineering"` hota hai.

Har baar explicitly department pass karna unnecessary hai.

Python mein **Default Arguments** use kar sakte hain.

## 5.1 What Are Default Arguments?

Function definition mein parameter ko default value assign karna default argument configuration kehlata hai.

Example:

```python
def greet(name, message="Welcome"):
    print(message, name)


greet("Aman")
greet("Rahul", "Hello")
```

Output:

```text
Welcome Aman
Hello Rahul
```

Explanation:

First call:

```python
greet("Aman")
```

`message` ki value automatically `"Welcome"` ho gayi.

Second call:

```python
greet("Rahul", "Hello")
```

Provided argument ne default value override kar di.

## 5.2 Multiple Default Arguments

```python
def student_details(name, branch="CSE", country="India"):
    print("Name:", name)
    print("Branch:", branch)
    print("Country:", country)


student_details("Aman")
```

Output:

```text
Name: Aman
Branch: CSE
Country: India
```

Custom values:

```python
student_details("Rahul", "ECE", "India")
```

## 5.3 Default Arguments Must Follow Non-Default Parameters

Correct:

```python
def calculate(a, b=10):
    return a + b
```

Incorrect:

```python
def calculate(a=10, b):
    return a + b
```

Output:

```text
SyntaxError
```

Python mein required positional parameters ko default-valued positional parameters se pehle declare karna hota hai.

Correct ordering:

```python
def function(required, optional=default):
    pass
```

## 5.4 Practical Example — Shipping Calculator

```python
def calculate_shipping(weight, rate=50):
    return weight * rate


print(calculate_shipping(2))
print(calculate_shipping(2, 80))
```

Output:

```text
100
160
```

Default rate `50` hai, lekin custom rate bhi provide kar sakte hain.

---

# ⚠️ 6. Mutable Default Argument Trap

Ab ek bahut important Python gotcha! 💀

Is concept ko carefully samajhna.

Consider:

```python
def add_item(item, items=[]):
    items.append(item)
    return items


print(add_item("Python"))
print(add_item("Java"))
print(add_item("C++"))
```

Output:

```text
['Python']
['Python', 'Java']
['Python', 'Java', 'C++']
```

Tum expect kar rahe hoge:

```text
['Python']
['Java']
['C++']
```

Lekin aisa nahi hua!

## 6.1 Why Does This Happen?

Python default argument expressions ko function definition ke time evaluate karta hai, har function call ke time nahi.

Is example mein default list ek baar create hui aur repeated calls mein wahi list reuse hoti rahi.

Conceptually:

```text
Function Definition
       |
       v
Create Default List
       |
       v
Function Calls
       |
       v
Reuse Same List
```

## 6.2 Correct Solution

`None` ko default value banao.

```python
def add_item(item, items=None):

    if items is None:
        items = []

    items.append(item)

    return items


print(add_item("Python"))
print(add_item("Java"))
print(add_item("C++"))
```

Output:

```text
['Python']
['Java']
['C++']
```

Ab har call mein new list create hoti hai, jab tak caller explicitly existing list provide na kare.

## 6.3 When Shared Mutable Defaults Are Useful?

Rare situations mein shared mutable state intentionally use ho sakti hai, lekin generally function defaults mein mutable objects avoid karna safer hai.

### Golden Rule 🏆

**Mutable objects ko direct default arguments ke roop mein use karne se bacho, unless shared state explicitly intended ho.**

---

# ⭐ 7. Variable-Length Positional Arguments — *args

Ab maan lo tumhe addition function banana hai.

Lekin tumhe nahi pata ki user kitne numbers pass karega.

Two numbers? Five numbers? Twenty numbers?

Aise situation mein kya karoge?

Har possible argument count ke liye separate function? 😂

No!

Python provide karta hai:

`*args`

## 7.1 What Is *args?

`*args` function ko arbitrary number of positional arguments accept karne deta hai.

Example:

```python
def add_numbers(*args):
    print(args)


add_numbers(10, 20, 30)
```

Output:

```text
(10, 20, 30)
```

Important:

`args` tuple hota hai.

Asterisk (`*`) positional arguments ko collect karke tuple mein pack karta hai.

## 7.2 Using *args for Addition

```python
def add_numbers(*args):

    total = 0

    for number in args:
        total += number

    return total


print(add_numbers(10, 20))
print(add_numbers(10, 20, 30))
print(add_numbers(1, 2, 3, 4, 5))
```

Output:

```text
30
60
15
```

Same function different argument counts handle kar raha hai! 🔥

## 7.3 *args with Normal Parameters

```python
def student_marks(name, *marks):

    print("Student:", name)
    print("Marks:", marks)


student_marks("Aman", 85, 90, 95)
```

Output:

```text
Student: Aman
Marks: (85, 90, 95)
```

Mapping:

- `name` receives `"Aman"`.
- `marks` receives remaining positional arguments as a tuple.

## 7.4 Iterating Through *args

```python
def display_items(*items):

    for item in items:
        print(item)


display_items("Laptop", "Mouse", "Keyboard")
```

Output:

```text
Laptop
Mouse
Keyboard
```

## 7.5 Important: args Is Not a Special Keyword

Technically, `args` sirf conventional parameter name hai.

Ye bhi valid hai:

```python
def display(*values):
    print(values)
```

Asterisk important hai, variable ka naam nahi.

But Python community convention ke according `*args` commonly use hota hai.

---

# 🔑 8. Variable-Length Keyword Arguments — **kwargs

Ab positional arguments samajh gaye.

Lekin arbitrary number of keyword arguments accept karne hon toh?

Suppose user registration function hai:

```python
register_user(
    name="Aman",
    age=20,
    branch="CSE",
    city="Kanpur"
)
```

Future mein extra fields aa sakte hain:

- Phone
- Country
- Skills
- GitHub
- College

Har field ke liye function signature modify karna practical nahi ho sakta.

Solution:

`**kwargs`

## 8.1 What Is **kwargs?

`**kwargs` arbitrary number of keyword arguments accept karta hai aur unhe dictionary mein collect karta hai.

Example:

```python
def display_details(**kwargs):
    print(kwargs)


display_details(
    name="Aman",
    age=20,
    branch="CSE"
)
```

Output:

```text
{
    'name': 'Aman',
    'age': 20,
    'branch': 'CSE'
}
```

Important:

`kwargs` dictionary hota hai.

## 8.2 Iterating Through kwargs

```python
def display_details(**kwargs):

    for key, value in kwargs.items():
        print(key, ":", value)


display_details(
    name="Aman",
    age=20,
    branch="CSE"
)
```

Output:

```text
name : Aman
age : 20
branch : CSE
```

## 8.3 Practical Configuration Function

```python
def configure_application(**settings):

    for key, value in settings.items():
        print(f"{key} = {value}")


configure_application(
    theme="dark",
    language="English",
    notifications=True,
    autosave=True
)
```

Output:

```text
theme = dark
language = English
notifications = True
autosave = True
```

## 8.4 Important: kwargs Is Not a Special Keyword

`kwargs` bhi conventional name hai.

Ye valid hai:

```python
def configure(**options):
    print(options)
```

Asterisk pair (`**`) keyword arguments collect karta hai.

---

# ⚖️ 9. *args vs **kwargs

Ab dono ka comparison!

| Feature | *args | **kwargs |
|---|---|---|
| Purpose | Variable positional arguments | Variable keyword arguments |
| Internal collection | Tuple | Dictionary |
| Argument style | Positional | Named |
| Syntax | `*args` | `**kwargs` |
| Example | `func(10, 20)` | `func(a=10, b=20)` |

Example:

```python
def demo(*args, **kwargs):

    print("Positional:", args)
    print("Keyword:", kwargs)


demo(10, 20, name="Aman", age=20)
```

Output:

```text
Positional: (10, 20)
Keyword: {'name': 'Aman', 'age': 20}
```

### Visual Understanding

```text
Function Call
     |
     |---- Positional Arguments
     |          |
     |          v
     |        *args
     |          |
     |          v
     |        Tuple
     |
     |---- Keyword Arguments
                |
                v
             **kwargs
                |
                v
             Dictionary
```

---

# 🔓 10. Argument Unpacking

Ab tak humne arguments ko function mein pass kiya.

Lekin agar values already list ya dictionary mein stored hon toh?

Kya unhe directly function mein pass kar sakte hain?

Yes!

Is process ko **Argument Unpacking** kehte hain.

## 10.1 Unpacking a List or Tuple Using *

Example:

```python
def add(a, b, c):
    return a + b + c


numbers = [10, 20, 30]

print(add(*numbers))
```

Output:

```text
60
```

Yahan:

```python
add(*numbers)
```

equivalent hai:

```python
add(10, 20, 30)
```

Asterisk iterable elements ko positional arguments ke roop mein unpack karta hai.

Tuple ke saath bhi:

```python
numbers = (10, 20, 30)

print(add(*numbers))
```

## 10.2 Unpacking a Dictionary Using **

```python
def student_details(name, age, branch):
    print(name, age, branch)


student = {
    "name": "Aman",
    "age": 20,
    "branch": "CSE"
}

student_details(**student)
```

Output:

```text
Aman 20 CSE
```

Dictionary keys parameter names se match honi chahiye.

Conceptually:

```python
student_details(
    name="Aman",
    age=20,
    branch="CSE"
)
```

### Important

Agar dictionary mein extra keys hain jo function accept nahi karta, toh `TypeError` aa sakta hai.

---

# 🧭 11. Positional-Only and Keyword-Only Parameters

Ab thoda advanced Python syntax! 🔥

Python function definitions mein parameters ko restrict bhi kar sakte hain.

Do important separators:

- `/` — Positional-only parameters.
- `*` — Keyword-only parameters.

## 11.1 Positional-Only Parameters

Slash (`/`) se pehle declared parameters positional-only hote hain.

Example:

```python
def calculate(a, b, /):
    return a + b


print(calculate(10, 20))
```

Valid.

But:

```python
calculate(a=10, b=20)
```

Invalid — `TypeError`.

Reason: `a` aur `b` positional-only hain.

## 11.2 Keyword-Only Parameters

Standalone `*` ke baad declared parameters keyword-only hote hain.

Example:

```python
def create_user(name, *, active):
    print(name, active)


create_user("Aman", active=True)
```

Valid.

But:

```python
create_user("Aman", True)
```

Invalid.

Reason: `active` keyword-only hai.

## 11.3 Combined Example

```python
def configure(a, b, /, c, *, d):
    print(a, b, c, d)


configure(10, 20, 30, d=40)
```

Output:

```text
10 20 30 40
```

Breakdown:

| Parameter | Restriction |
|---|---|
| a | Positional-only |
| b | Positional-only |
| c | Positional or keyword |
| d | Keyword-only |

### Why Are These Useful?

API design mein useful hote hain.

Function ke calling conventions clear aur controlled ban jaate hain.

Public interfaces mein parameter names ko implementation detail rakhna ho toh positional-only parameters useful ho sakte hain.

Keyword-only parameters optional configuration ko readable banate hain.

---

# 🧩 12. Complete Function Parameter Ordering

Python function definition mein parameter categories ka order important hota hai.

General structure:

```python
def function(
    positional_only,
    /,
    positional_or_keyword,
    *,
    keyword_only
):
    pass
```

`*args` aur `**kwargs` ke saath:

```python
def function(
    positional_only,
    /,
    regular,
    *args,
    keyword_only,
    **kwargs
):
    pass
```

Example:

```python
def demo(a, /, b, *args, c, **kwargs):

    print("a:", a)
    print("b:", b)
    print("args:", args)
    print("c:", c)
    print("kwargs:", kwargs)


demo(10, 20, 30, 40, c=50, name="Aman")
```

Output:

```text
a: 10
b: 20
args: (30, 40)
c: 50
kwargs: {'name': 'Aman'}
```

Is example mein:

- `a` positional-only hai.
- `b` positional-or-keyword hai.
- Extra positional arguments `args` mein collect hue.
- `c` keyword-only hai.
- Remaining keyword arguments `kwargs` mein collect hue.

**Note:** Har function mein itne complex parameters ki zaroorat nahi hoti. Simple design prefer karo. 😄

---

# 🔄 13. Combining Different Argument Types

Ab ek complete example dekhte hain.

```python
def employee_details(name, department="Engineering", *skills, active=True, **extra):

    print("Name:", name)
    print("Department:", department)
    print("Skills:", skills)
    print("Active:", active)
    print("Extra Details:", extra)


employee_details(
    "Aman",
    "Development",
    "Python",
    "Linux",
    "Git",
    active=True,
    city="Kanpur",
    experience=1
)
```

Output:

```text
Name: Aman
Department: Development
Skills: ('Python', 'Linux', 'Git')
Active: True
Extra Details: {'city': 'Kanpur', 'experience': 1}
```

Is example se samjho:

- Required positional parameter.
- Default parameter.
- Variable positional arguments.
- Keyword-only parameter.
- Variable keyword arguments.

Sab ek function mein combine ho sakte hain.

---

# 🏢 14. Industry Reality Check — Flexible API Configuration

Ab ek realistic engineering simulation! 🚀

**Scenario: Hypothetical Application Configuration System**

Imagine karo tum ek Python application develop kar rahe ho jise different environments mein run karna hai.

Development environment:

```python
configure(
    environment="development",
    debug=True,
    logging=True
)
```

Production environment:

```python
configure(
    environment="production",
    debug=False,
    logging=True,
    cache=True,
    retries=3
)
```

Requirements:

- Environment mandatory ho.
- Debug ka default value `False` ho.
- Extra configuration options accept hon.
- Invalid configuration values reject hon.

## Step 1 — Function Design

```python
def configure(environment, debug=False, **options):

    print("Environment:", environment)
    print("Debug:", debug)

    for key, value in options.items():
        print(key, ":", value)


configure(
    "production",
    debug=False,
    cache=True,
    retries=3
)
```

## Step 2 — Add Validation

```python
def configure(environment, debug=False, **options):

    allowed_environments = {
        "development",
        "testing",
        "production"
    }

    if environment not in allowed_environments:
        raise ValueError("Invalid environment")

    if not isinstance(debug, bool):
        raise TypeError("Debug must be boolean")

    print("Configuration accepted")
```

## Step 3 — Test Different Inputs

```python
configure("development", debug=True)
configure("production", debug=False)
```

Invalid:

```python
configure("unknown")
```

Raises `ValueError`.

## 🔴 Production Risks

1. Arbitrary configuration values accepted ho sakte hain.
2. Unexpected keyword arguments silently ignore ho sakte hain.
3. Mutable default arguments shared state create kar sakte hain.
4. Wrong positional argument order incorrect configuration generate kar sakta hai.
5. Validation missing hone par runtime failures ho sakte hain.

## 🛠️ Engineering Solutions

- Required parameters clearly define karo.
- Optional settings ke liye defaults use karo.
- Keyword-only arguments se readability improve karo.
- `**kwargs` use karte waqt validation implement karo.
- Invalid values par meaningful exceptions raise karo.
- Unit tests likho.

### Important Industry Lesson

`**kwargs` ka matlab ye nahi ki har unknown option blindly accept kar lo.

Flexible interface aur uncontrolled interface mein difference hota hai.

**Professional API design flexibility ke saath validation bhi demand karta hai.** 🔐

---

# 🧪 15. Practical Programming Laboratory

Ab concepts ko programs mein convert karte hain! 💻🔥

## Lab 1 — Flexible Addition Function

```python
def add_numbers(*numbers):

    total = 0

    for number in numbers:
        total += number

    return total


print(add_numbers(10, 20))
print(add_numbers(10, 20, 30))
print(add_numbers(1, 2, 3, 4, 5, 6))
```

## Lab 2 — Employee Registration

```python
def register_employee(name, department="Engineering", **details):

    employee = {
        "name": name,
        "department": department
    }

    employee.update(details)

    return employee


employee = register_employee(
    "Aman",
    "Development",
    city="Kanpur",
    active=True,
    experience=1
)

print(employee)
```

## Lab 3 — Find Average Using *args

```python
def calculate_average(*marks):

    if not marks:
        return None

    return sum(marks) / len(marks)


print(calculate_average(80, 90, 85))
print(calculate_average(70, 75, 80, 95))
```

## Lab 4 — Dictionary Argument Unpacking

```python
def create_profile(name, age, branch):
    return {
        "name": name,
        "age": age,
        "branch": branch
    }


profile_data = {
    "name": "Aman",
    "age": 20,
    "branch": "CSE"
}

profile = create_profile(**profile_data)

print(profile)
```

## Lab 5 — List Argument Unpacking

```python
def calculate_total(a, b, c):
    return a + b + c


values = [10, 20, 30]

print(calculate_total(*values))
```

## Lab 6 — Configurable Discount Calculator

```python
def calculate_price(price, discount=0, *, tax=0):

    if price < 0:
        raise ValueError("Price cannot be negative")

    if not 0 <= discount <= 100:
        raise ValueError("Discount must be between 0 and 100")

    discounted_price = price - (price * discount / 100)

    final_price = discounted_price + (
        discounted_price * tax / 100
    )

    return final_price


print(calculate_price(1000))
print(calculate_price(1000, 10))
print(calculate_price(1000, 10, tax=18))
```

## Lab 7 — Flexible Logger

```python
def log_message(level, message, **metadata):

    print(f"[{level}] {message}")

    for key, value in metadata.items():
        print(f"{key}: {value}")


log_message(
    "INFO",
    "Application started",
    module="Authentication",
    environment="Development"
)
```

---

# 🧠 16. Common Mistakes and Debugging

Beginners frequently kuch mistakes karte hain.

Unhe samajhna important hai.

## Mistake 1 — Positional Argument After Keyword Argument

Incorrect:

```python
def greet(name, age):
    print(name, age)


greet(name="Aman", 20)
```

Reason: Positional argument keyword argument ke baad place nahi kar sakte.

Correct:

```python
greet("Aman", 20)
```

Or:

```python
greet(name="Aman", age=20)
```

## Mistake 2 — Wrong Argument Count

```python
def add(a, b):
    return a + b


add(10)
```

Missing required argument.

## Mistake 3 — Incorrect Dictionary Unpacking

```python
def greet(name):
    print(name)


data = {
    "name": "Aman",
    "age": 20
}

greet(**data)
```

Error!

Reason: Function `age` keyword argument accept nahi karta.

Correct:

```python
greet(name=data["name"])
```

## Mistake 4 — Mutable Default Arguments

Incorrect:

```python
def add_item(item, items=[]):
    items.append(item)
    return items
```

Correct:

```python
def add_item(item, items=None):

    if items is None:
        items = []

    items.append(item)

    return items
```

## Mistake 5 — Confusing *args with a List

```python
def show(*args):
    print(type(args))


show(10, 20, 30)
```

Output:

```text
<class 'tuple'>
```

`*args` tuple create karta hai, list nahi.

---

# ⚡ 17. Function Argument Design — Engineering Guidelines

Professional software development mein function signatures carefully design ki jaati hain.

## 17.1 Use Positional Arguments for Simple Required Inputs

```python
def calculate_area(length, width):
    return length * width
```

Simple and readable.

## 17.2 Use Keyword Arguments for Configuration

```python
def connect_database(host, *, timeout=30, retries=3):
    pass
```

Call:

```python
connect_database(
    "localhost",
    timeout=60,
    retries=5
)
```

Configuration clear hai.

## 17.3 Use Default Values for Optional Behaviour

```python
def greet(name, message="Hello"):
    print(message, name)
```

## 17.4 Use *args When the Number of Positional Inputs Is Variable

```python
def calculate_total(*prices):
    return sum(prices)
```

## 17.5 Use **kwargs for Flexible Named Options

```python
def create_settings(**options):
    return options
```

Lekin unknown options validate karna mat bhoolna.

## 17.6 Avoid Overcomplicated Signatures

Bad:

```python
def process(a, b=10, *args, flag=True, **kwargs):
    pass
```

Agar function ka interface samajhna difficult ho raha hai, toh consider karo:

- Function split karna.
- Configuration object use karna.
- Parameters ko meaningful names dena.
- Unnecessary flexibility remove karna.

**Flexible code ka matlab confusing code nahi hona chahiye.** 😄

---

# 🎓 18. AKTU Examination Preparation

Exam preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define positional arguments.
2. What are keyword arguments?
3. Define default arguments.
4. What is the difference between parameters and arguments?
5. What are variable-length arguments?
6. Explain `*args`.
7. Explain `**kwargs`.
8. What is argument unpacking?
9. What is the mutable default argument problem?
10. What are positional-only parameters?
11. What are keyword-only parameters?
12. Differentiate between `*args` and `**kwargs`.

## Important Long Answer Questions

1. Explain different types of function arguments in Python with examples.
2. Explain positional and keyword arguments.
3. Explain default arguments with suitable programs.
4. Explain variable-length arguments using `*args` and `**kwargs`.
5. Explain argument unpacking using lists, tuples and dictionaries.
6. Explain positional-only and keyword-only parameters.
7. Explain mutable default argument problems and their solutions.
8. Design a Python function using different argument types.

## Important Programming Questions

1. Write a function to calculate the sum of arbitrary numbers using `*args`.
2. Write a function that accepts employee details using `**kwargs`.
3. Write a function using default arguments to calculate interest.
4. Write a program to unpack a list into function arguments.
5. Write a program to unpack a dictionary into keyword arguments.
6. Write a function to calculate average marks using `*args`.
7. Write a configurable calculator using keyword-only parameters.
8. Write a program demonstrating the mutable default argument problem.

---

# 🎤 19. Interview Preparation

### Q1. What are positional arguments?

**Answer:** Positional arguments are assigned to function parameters according to their position in the function call.

### Q2. What are keyword arguments?

**Answer:** Keyword arguments explicitly specify parameter names during function calls.

### Q3. What are default arguments?

**Answer:** Default arguments are parameters assigned predefined values in a function definition.

### Q4. What is *args?

**Answer:** `*args` collects arbitrary positional arguments into a tuple.

### Q5. What is **kwargs?

**Answer:** `**kwargs` collects arbitrary keyword arguments into a dictionary.

### Q6. What is the difference between *args and **kwargs?

**Answer:** `*args` collects positional arguments as a tuple, whereas `**kwargs` collects keyword arguments as a dictionary.

### Q7. What is argument unpacking?

**Answer:** Argument unpacking distributes elements from an iterable or mapping into function arguments using `*` or `**`.

### Q8. Why should mutable default arguments be avoided?

**Answer:** Default argument objects are created when the function is defined and reused across calls. A mutable default can therefore retain state unexpectedly.

### Q9. What is a keyword-only parameter?

**Answer:** A parameter that must be supplied using its parameter name during a function call.

### Q10. What is a positional-only parameter?

**Answer:** A parameter that can only be supplied positionally, with `/` used to mark the boundary in the function definition.

### Q11. Can a function accept both *args and **kwargs?

**Answer:** Yes. A function can collect variable positional and keyword arguments together.

### Q12. What does `*` do in a function definition?

**Answer:** A standalone `*` marks subsequent parameters as keyword-only.

---

# 🧩 20. Knowledge Check — MCQs

**Q1. Which type of argument is assigned according to position?**

A. Keyword  
B. Default  
C. Positional  
D. Variable

**Q2. Which syntax collects arbitrary positional arguments?**

A. `**args`  
B. `*args`  
C. `&args`  
D. `args[]`

**Q3. What is the data type of args inside a function?**

A. List  
B. Dictionary  
C. Tuple  
D. Set

**Q4. What is the data type of kwargs inside a function?**

A. Tuple  
B. List  
C. Set  
D. Dictionary

**Q5. When are default argument expressions evaluated?**

A. Every time function is called  
B. When function is defined  
C. When program ends  
D. When return executes

**Q6. Which symbol marks positional-only parameters?**

A. `*`  
B. `**`  
C. `/`  
D. `#`

**Q7. Which symbol marks keyword-only parameters?**

A. Standalone `*`  
B. `/`  
C. `//`  
D. `&`

**Q8. Which syntax unpacks a dictionary into keyword arguments?**

A. `*data`  
B. `**data`  
C. `&data`  
D. `data[]`

**Q9. What is a common solution to mutable default argument problems?**

A. Use `0`  
B. Use `None` and create a new object inside  
C. Use `global`  
D. Use `break`

**Q10. Which function call is valid?**

```python
def greet(name, age):
    print(name, age)
```

A. `greet(age=20, "Aman")`  
B. `greet("Aman", age=20)`  
C. `greet(name="Aman", 20)`  
D. `greet()`

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | C |
| Q2 | B |
| Q3 | C |
| Q4 | D |
| Q5 | B |
| Q6 | C |
| Q7 | A |
| Q8 | B |
| Q9 | B |
| Q10 | B |

---

# 🚀 21. Engineering Challenges

Ab independent problem-solving ka time! 🧠

## Challenge 1 — Flexible Calculator

Create a calculator function that accepts:

- Operation name.
- Any number of values.
- Optional precision.

Example interface:

```python
calculate("add", 10, 20, 30, precision=2)
```

Operations:

- Add
- Multiply
- Average

## Challenge 2 — Employee Profile Builder

Create a function:

```python
create_employee(name, department="Engineering", **details)
```

It should return a complete employee dictionary.

## Challenge 3 — Shopping Cart Total

Create a function that:

- Accepts arbitrary product prices using `*args`.
- Accepts discount as a keyword-only argument.
- Returns the final amount.

## Challenge 4 — Configuration Manager

Create a function that accepts:

- Application name.
- Environment.
- Debug flag.
- Arbitrary configuration options.

Validate allowed environments.

## Challenge 5 — List Unpacking

Create a function accepting five parameters.

Pass values using a list and `*` unpacking.

## Challenge 6 — Dictionary Unpacking

Create a function accepting student details.

Store details in a dictionary and pass them using `**` unpacking.

---

# 🏁 22. Chapter Mastery Checklist

Before moving to Chapter 15, confirm that you can:

- [ ] Explain positional arguments.
- [ ] Explain keyword arguments.
- [ ] Combine positional and keyword arguments correctly.
- [ ] Create default arguments.
- [ ] Understand default argument evaluation.
- [ ] Avoid mutable default argument pitfalls.
- [ ] Use `*args`.
- [ ] Understand that `args` is a tuple.
- [ ] Use `**kwargs`.
- [ ] Understand that `kwargs` is a dictionary.
- [ ] Combine different argument types.
- [ ] Unpack lists and tuples using `*`.
- [ ] Unpack dictionaries using `**`.
- [ ] Define positional-only parameters.
- [ ] Define keyword-only parameters.
- [ ] Design flexible function signatures.
- [ ] Validate function inputs.

---

# 🔗 23. References & Further Learning

1. [Python Official Documentation — Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#defining-functions)
2. [Python Official Documentation — More on Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#more-on-defining-functions)
3. [Python Official Documentation — Function Definitions](https://docs.python.org/3/reference/compound_stmts.html#function-definitions)
4. [Python Official Documentation — Expressions and Calls](https://docs.python.org/3/reference/expressions.html#calls)
5. [Python Official Documentation — Argument Clinic and Function APIs](https://docs.python.org/3/c-api/arg.html)

---

# 🎉 Chapter 14 Complete!

BHAIIII! 😂🔥

Aaj humne functions ko flexible banana seekh liya.

Quick revision:

| Concept | Purpose |
|---|---|
| Positional Arguments | Position-based values |
| Keyword Arguments | Name-based values |
| Default Arguments | Predefined optional values |
| `*args` | Variable positional arguments |
| `**kwargs` | Variable keyword arguments |
| `*` | Keyword-only parameter boundary |
| `/` | Positional-only parameter boundary |
| `*list` | Iterable unpacking |
| `**dict` | Mapping unpacking |

## 🧠 Today's Engineering Takeaway

**A well-designed function should make correct usage easy and incorrect usage difficult.**

Sirf function ko flexible banana goal nahi hai. Function ka interface understandable, predictable aur maintainable bhi hona chahiye.

## ⏭️ Coming Next: Chapter 15 — Scope, Lifetime, Recursion & Functional Concepts

Next chapter mein hum explore karenge:

- Local scope.
- Global scope.
- Enclosing scope.
- Built-in scope.
- LEGB rule.
- Variable lifetime.
- Recursion.
- Base cases and recursive cases.
- Lambda expressions.
- Functional programming fundamentals.

Aur recursion mein toh Python function khud ko call karega! 😂🔁

**Abhi ke liye, `*args` aur `**kwargs` ke saath experiments karo. In dono ko samajh liya toh Python function signatures ka confidence next level par pahunch jayega!** 🐍❤️
