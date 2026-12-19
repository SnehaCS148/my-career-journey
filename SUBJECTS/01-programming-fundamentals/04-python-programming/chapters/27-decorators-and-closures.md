# 🐍 Chapter 27 — Decorators and Closures

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Advanced Python Foundations  
> **Chapter:** 27 of 42  
> **Level:** Beginner → Intermediate → Advanced  
> **Focus:** First-Class Functions, Closures, Decorators, Function Wrapping and Practical Engineering

---

# 🎯 1. Chapter Mission — Aaj Functions Ko Superpower Denge!

Yaar, ab tak hum functions create karna, arguments pass karna, return values, scope aur higher-order functions seekh chuke hain. 🧠

Chapter 15 mein humne functional programming aur higher-order functions ka introduction dekha tha.  
Aaj unhi concepts ko combine karke **Closures aur Decorators** build karenge. 🔥

### Imagine This Situation 🏢

Tum ek software company mein developer ho.

Ek function already perfectly kaam kar raha hai:

```python
def calculate_salary(basic_salary):
    return basic_salary + 5000
```

Ab management ki requirements aa gayi:

- Har function call ka execution time record karo. ⏱️
- Function call hone se pehle logging karo. 📝
- Unauthorized users ko function execute karne se roko. 🔐
- Function execution ke baad result log karo. 📊

Kya har function ke andar manually ye code add karoge?

```python
def calculate_salary(basic_salary):
    print("Function started")

    result = basic_salary + 5000

    print("Function completed")

    return result
```

Aur agar 100 functions hain toh? 😭

100 functions mein same code repeat karna maintainability ka dushman hai.

**Solution: Decorators!** 🚀

### Learning Outcomes

Chapter complete hone ke baad tum:

- First-class functions explain kar paoge.
- Functions ko variables mein store aur arguments ke roop mein pass kar paoge.
- Nested functions implement kar paoge.
- Closures aur lexical scope understand kar paoge.
- Decorators create aur apply kar paoge.
- `@decorator` syntax explain kar paoge.
- Functions ko arguments ke saath decorate kar paoge.
- Multiple decorators combine kar paoge.
- `functools.wraps` use kar paoge.
- Real-world logging, timing aur authentication decorators implement kar paoge. 🔥

---

# 🧠 2. First-Class Functions — Decorators Ki Foundation

Sabse pehle ek fundamental concept samjho.

Python mein functions **First-Class Objects** hote hain.

Iska meaning hai ki functions ko bhi normal objects ki tarah treat kiya ja sakta hai. 🐍

Tum:

1. Function ko variable mein store kar sakte ho.
2. Function ko doosre function ke argument ke roop mein pass kar sakte ho.
3. Function ke andar function return kar sakte ho.
4. Functions ko data structures mein store kar sakte ho.

### Example 1 — Function Ko Variable Mein Store Karna

```python
def greet():
    print("Hello, Python Developer!")


message = greet

message()
```

**Output:**

```text
Hello, Python Developer!
```

Notice karo:

```python
message = greet
```

Humne `greet()` execute nahi kiya.

Humne function object ka reference `message` variable mein store kiya. 😎

### Example 2 — Function Ko Argument Banana

```python
def greet():
    print("Hello!")


def execute_function(function):
    function()


execute_function(greet)
```

**Output:**

```text
Hello!
```

Yahan `greet` function ko `execute_function()` ke argument ke roop mein pass kiya gaya.

Aise function ko jo doosre function ko argument ke roop mein accept kare ya function return kare, **Higher-Order Function** kehte hain. ⚡

### Example 3 — Function Return Karna

```python
def outer():
    def inner():
        print("Inside inner function")

    return inner


result = outer()

result()
```

**Output:**

```text
Inside inner function
```

Yahan `outer()` ne `inner` function object return kiya.

Ab hum nested functions ki duniya mein enter kar chuke hain. 🚀

---

# 🪆 3. Nested Functions

Jab ek function ke andar doosra function define kiya jata hai, use Nested Function kehte hain.

### Example

```python
def outer_function():

    print("Outer function started")

    def inner_function():
        print("Inner function executed")

    inner_function()

    print("Outer function completed")


outer_function()
```

**Output:**

```text
Outer function started
Inner function executed
Outer function completed
```

### Visual Understanding

```text
outer_function()
      |
      v
  Outer Execution
      |
      v
  inner_function()
      |
      v
  Inner Execution
      |
      v
  Outer Continues
```

Nested functions ka use:

- Code organisation.
- Encapsulation.
- Closures.
- Decorator implementation.
- Internal helper functions.

**Important:** Inner function normally enclosing function ke local scope mein accessible hota hai, jab tak uska reference return ya otherwise expose na kiya jaye. 🧠

---

# 🔐 4. Closures — Function Apna Environment Yaad Rakhta Hai!

Ab aata hai chapter ka ek extremely interesting concept. 😎

**Closure ek function hota hai jo apne enclosing scope ke variables ko retain karta hai, even after the enclosing function has finished executing.**

Simple language mein:

Ek inner function apne outer function ke variables ko remember kar sakta hai.

Aur outer function execute hokar finish bhi ho jaye, tab bhi inner function un values ko access kar sakta hai. 🔥

### Example 1 — Basic Closure

```python
def outer_function():

    message = "Hello from outer function"

    def inner_function():
        print(message)

    return inner_function


result = outer_function()

result()
```

**Output:**

```text
Hello from outer function
```

Ab interesting question:

`outer_function()` toh execute hokar finish ho gaya tha.

Phir `inner_function()` ko `message` kaise mila? 🤔

Answer: **Closure!**

Inner function ne apne enclosing scope ke required variable ko retain kiya.

### Execution Understanding

```text
outer_function()
       |
       v
 message = "Hello from outer function"
       |
       v
 inner_function defined
       |
       v
 inner_function returned
       |
       v
 outer_function finishes
       |
       v
 result()
       |
       v
 message still accessible
```

### Example 2 — Closure With Parameters

```python
def multiplier(factor):

    def multiply(number):
        return number * factor

    return multiply


double = multiplier(2)
triple = multiplier(3)

print(double(10))
print(triple(10))
```

**Output:**

```text
20
30
```

Dekha? 😲

`multiplier(2)` ne ek function create kiya jo `factor = 2` remember karta hai.

`multiplier(3)` ne alag function create kiya jo `factor = 3` remember karta hai.

Dono functions independent environments retain karte hain.

### Example 3 — Closure as a Counter

```python
def create_counter():

    count = 0

    def increment():

        nonlocal count

        count += 1

        return count

    return increment


counter = create_counter()

print(counter())
print(counter())
print(counter())
```

**Output:**

```text
1
2
3
```

### `nonlocal` Kya Karta Hai?

Normally inner function outer function ke variable ko read kar sakta hai.

Lekin agar inner function us variable ko reassign karna chahe, toh `nonlocal` use karna pad sakta hai.

```python
nonlocal count
```

Iska meaning hai ki `count` nearest enclosing function scope ke variable ko refer karega. 🧠

### Closures Ke Practical Uses

| Use Case | Example |
|---|---|
| State management | Counters |
| Configuration | Configurable functions |
| Function factories | Multiplier generator |
| Encapsulation | Internal state hide karna |
| Decorators | Function wrapping |
| Callbacks | Retained execution context |

---

# 🎭 5. Decorators Kya Hote Hain?

Ab tak humne functions ko arguments ki tarah pass karna aur functions return karna seekha.

Ab in dono concepts ko combine karte hain. 🔥

**A decorator is a callable that takes another callable and returns a callable, commonly to extend or modify its behaviour without directly changing its original implementation.**

Simple language:

Decorator ek function hota hai jo doosre function ko wrap karke usmein additional behaviour add karta hai. 🐍

### Real-Life Analogy 🎁

Socho tumne ek gift box banaya.

Gift already complete hai.

Ab tum us gift ko wrapping paper, ribbon aur decoration ke saath present karte ho.

Gift ke andar ka original item same hai, lekin presentation aur surrounding experience improve ho gaya. 🎁

Decorator bhi original function ko wrapper ke through additional functionality provide karta hai.

### Without Decorator

```python
def greet():
    print("Hello, Developer!")


greet()
```

### With a Simple Decorator

```python
def my_decorator(function):

    def wrapper():

        print("Before function execution")

        function()

        print("After function execution")

    return wrapper


def greet():
    print("Hello, Developer!")


greet = my_decorator(greet)

greet()
```

**Output:**

```text
Before function execution
Hello, Developer!
After function execution
```

### Code Ko Samjho

```python
def my_decorator(function):
```

Yahan decorator original function receive karta hai.

```python
def wrapper():
```

Wrapper ek new function hai jo additional behaviour provide karega.

```python
function()
```

Yeh original function execute karta hai.

```python
return wrapper
```

Decorator wrapped function return karta hai.

Aur finally:

```python
greet = my_decorator(greet)
```

Original `greet` reference ko decorated function se replace kar diya gaya. 🚀

---

# ✨ 6. The `@decorator` Syntax

Python decorators ko apply karne ke liye special syntax provide karta hai.

Is syntax ko **Decorator Syntax** kehte hain.

Previous example:

```python
def greet():
    print("Hello, Developer!")


greet = my_decorator(greet)
```

Isko concise form mein likh sakte hain:

```python
@my_decorator
def greet():
    print("Hello, Developer!")


greet()
```

**Output:**

```text
Before function execution
Hello, Developer!
After function execution
```

### Internally Kya Hota Hai?

Python:

```python
@my_decorator
def greet():
    print("Hello, Developer!")
```

Conceptually isko interpret karta hai:

```python
def greet():
    print("Hello, Developer!")


greet = my_decorator(greet)
```

Yaani `@decorator` syntax function definition ke immediately baad decorator application ka convenient mechanism hai. 🧠

---

# ⚙️ 7. Decorators With Function Arguments

Ab ek common problem solve karte hain.

Previous decorator sirf aise functions handle kar raha tha jisme zero arguments the.

Lekin production applications mein functions different arguments accept karte hain.

Example:

```python
def add(a, b):
    return a + b


def multiply(a, b):
    return a * b
```

Kya har function ke liye separate decorator banana padega?

Bilkul nahi! 😂

Hum `*args` aur `**kwargs` use karenge.

### Universal Function Wrapper

```python
def my_decorator(function):

    def wrapper(*args, **kwargs):

        print("Function is starting")

        result = function(*args, **kwargs)

        print("Function is completed")

        return result

    return wrapper
```

### Application

```python
@my_decorator
def add(a, b):
    return a + b


@my_decorator
def multiply(a, b):
    return a * b


print(add(10, 20))
print(multiply(5, 4))
```

**Output:**

```text
Function is starting
Function is completed
30

Function is starting
Function is completed
20
```

### Why `*args` and `**kwargs`?

| Syntax | Purpose |
|---|---|
| `*args` | Positional arguments collect karta hai |
| `**kwargs` | Keyword arguments collect karta hai |
| `function(*args, **kwargs)` | Arguments original function ko forward karta hai |

Ab decorator different function signatures ke saath work kar sakta hai, provided wrapper un calls ko appropriately forward kare. 🔥

---

# 🏷️ 8. `functools.wraps` — Professional Decorator Design

Yeh section important hai, yaar! 😎

Jab hum function ko decorate karte hain, toh decorated function ka naam aur documentation wrapper function se associated ho sakta hai.

### Problem

```python
def decorator(function):

    def wrapper(*args, **kwargs):
        return function(*args, **kwargs)

    return wrapper


@decorator
def calculate_total(price, quantity):
    """Calculate total product price."""
    return price * quantity


print(calculate_total.__name__)
print(calculate_total.__doc__)
```

**Possible Output:**

```text
wrapper
None
```

Original function ka metadata preserve nahi hua.

Production code mein yeh debugging aur documentation tools ke liye problem create kar sakta hai. ⚠️

### Solution — `functools.wraps`

```python
from functools import wraps


def decorator(function):

    @wraps(function)
    def wrapper(*args, **kwargs):

        return function(*args, **kwargs)

    return wrapper


@decorator
def calculate_total(price, quantity):
    """Calculate total product price."""
    return price * quantity


print(calculate_total.__name__)
print(calculate_total.__doc__)
```

**Output:**

```text
calculate_total
Calculate total product price.
```

### `@wraps(function)` Kya Karta Hai?

`functools.wraps` wrapper function mein original function ka important metadata preserve karne mein help karta hai.

Commonly preserved attributes:

- `__name__`
- `__doc__`
- `__module__`
- `__annotations__`

Yeh wrapper ke `__wrapped__` attribute ko bhi original callable se associate karta hai.

**Professional Rule:** Reusable decorators likhte waqt `functools.wraps` generally use karo. 🏆

---

# ⏱️ 9. Practical Decorator — Execution Time Calculator

Ab ek real engineering utility implement karte hain.

Suppose tumhe different functions ka execution time measure karna hai.

Har function ke andar timing code repeat karne ke bajaye ek decorator use karenge. 🚀

```python
import time
from functools import wraps


def measure_time(function):

    @wraps(function)
    def wrapper(*args, **kwargs):

        start = time.perf_counter()

        result = function(*args, **kwargs)

        end = time.perf_counter()

        print(
            f"{function.__name__} took "
            f"{end - start:.6f} seconds"
        )

        return result

    return wrapper


@measure_time
def calculate_sum(limit):

    total = 0

    for number in range(limit):
        total += number

    return total


result = calculate_sum(1000000)

print("Result:", result)
```

**Possible Output:**

```text
calculate_sum took 0.045000 seconds
Result: 499999500000
```

Actual execution time system ke according different hoga.

### Important Technical Detail

`time.perf_counter()` short-duration performance measurements ke liye suitable high-resolution timer provide karta hai.

Lekin single measurement ko production performance conclusion mat samajhna.

Benchmarking ke liye repeated measurements, representative workloads aur controlled conditions important hain. 🧪

---

# 📝 10. Practical Decorator — Logging

Production applications mein function calls ka record maintain karna useful hota hai.

Is purpose ke liye logging decorator bana sakte hain.

```python
from functools import wraps


def log_function(function):

    @wraps(function)
    def wrapper(*args, **kwargs):

        print(f"Calling: {function.__name__}")

        result = function(*args, **kwargs)

        print(f"Completed: {function.__name__}")

        return result

    return wrapper


@log_function
def create_user(username):

    return {
        "username": username,
        "status": "created"
    }


print(create_user("aman"))
```

**Output:**

```text
Calling: create_user
Completed: create_user
{'username': 'aman', 'status': 'created'}
```

### Production Improvement

Real applications mein `print()` ke bajaye Python ka `logging` module use karna better hota hai.

```python
import logging
from functools import wraps


logging.basicConfig(level=logging.INFO)


def log_function(function):

    @wraps(function)
    def wrapper(*args, **kwargs):

        logging.info("Calling %s", function.__name__)

        try:
            return function(*args, **kwargs)

        except Exception:
            logging.exception(
                "Function %s failed",
                function.__name__
            )
            raise

    return wrapper
```

Yeh implementation failure par exception ko log karke re-raise karti hai.

**Engineering Insight:** Observability features ko reusable decorators ke through centralise kiya ja sakta hai. 📊

---

# 🔐 11. Practical Decorator — Authentication Check

Ab ek hypothetical application ka example dekhte hain.

Suppose ek admin-only function hai.

Sirf authorized user ko access milna chahiye.

```python
from functools import wraps


def require_admin(function):

    @wraps(function)
    def wrapper(user, *args, **kwargs):

        if not user.get("is_admin", False):
            raise PermissionError("Admin access required")

        return function(user, *args, **kwargs)

    return wrapper


@require_admin
def delete_database(user):

    return "Database deletion requested"


admin = {
    "username": "aman",
    "is_admin": True
}

print(delete_database(admin))
```

**Output:**

```text
Database deletion requested
```

Unauthorized user:

```python
normal_user = {
    "username": "student",
    "is_admin": False
}

print(delete_database(normal_user))
```

**Result:**

```text
PermissionError: Admin access required
```

### ⚠️ Security Reality Check

Yeh sirf decorator ka educational demonstration hai.

Real production authentication mein client-provided dictionary ko trust nahi karna chahiye.

Identity verification, server-side authorization, secure sessions or tokens, permission checks aur audit logging required ho sakte hain.

Decorator authorization logic ko reusable bana sakta hai, lekin security architecture ka replacement nahi hai. 🔐

---

# 🧩 12. Decorators With Their Own Arguments

Ab ek level aur advance! 🚀

Suppose tum ek decorator banana chahte ho jisme configurable parameter ho.

Example:

```python
@repeat(3)
def greet():
    print("Hello!")
```

Yahan `repeat(3)` decorator configuration provide karega.

### Implementation

```python
from functools import wraps


def repeat(times):

    def decorator(function):

        @wraps(function)
        def wrapper(*args, **kwargs):

            for _ in range(times):
                result = function(*args, **kwargs)

            return result

        return wrapper

    return decorator


@repeat(3)
def greet():
    print("Hello!")


greet()
```

**Output:**

```text
Hello!
Hello!
Hello!
```

### Three-Level Structure

```text
repeat(times)
      |
      v
  decorator(function)
      |
      v
  wrapper(*args, **kwargs)
      |
      v
  Original Function
```

### Execution Breakdown

**Level 1:** `repeat(3)` execute hota hai aur configured decorator return karta hai.

**Level 2:** Decorator original function receive karta hai.

**Level 3:** Wrapper function original function ko three times execute karta hai.

Yahi parameterized decorator ka fundamental structure hai. 🧠

---

# 🔗 13. Multiple Decorators

Python mein ek function par multiple decorators apply kiye ja sakte hain.

### Example

```python
from functools import wraps


def decorator_one(function):

    @wraps(function)
    def wrapper():

        print("Decorator One: Before")

        function()

        print("Decorator One: After")

    return wrapper


def decorator_two(function):

    @wraps(function)
    def wrapper():

        print("Decorator Two: Before")

        function()

        print("Decorator Two: After")

    return wrapper


@decorator_one
@decorator_two
def greet():

    print("Hello Developer!")


greet()
```

**Output:**

```text
Decorator One: Before
Decorator Two: Before
Hello Developer!
Decorator Two: After
Decorator One: After
```

### Important Rule

```python
@decorator_one
@decorator_two
def greet():
    pass
```

Conceptually equivalent hai:

```python
greet = decorator_one(decorator_two(greet))
```

Decorators bottom-to-top apply hote hain.

Lekin wrapper execution nested hota hai, isliye output mein outer decorator ka before message pehle aur after message last aata hai. 🎯

---

# 🏭 14. Industry Reality Check — Production API Monitoring

Ab ek hypothetical backend application imagine karo.

Application mein hundreds of API-related functions hain.

Engineering team ko har function ke liye:

- Execution timing.
- Logging.
- Error reporting.
- Monitoring metadata.

maintain karna hai.

### 🔴 Initial Problem

Developer har function mein same monitoring code repeat karta hai.

```python
def get_user(user_id):

    print("Request started")

    # Database query simulation
    result = {"id": user_id}

    print("Request completed")

    return result
```

Yeh approach maintain karna difficult ho sakta hai.

### 🟢 Improved Architecture

```python
from functools import wraps
import logging
import time


logging.basicConfig(level=logging.INFO)


def monitor(function):

    @wraps(function)
    def wrapper(*args, **kwargs):

        start = time.perf_counter()

        logging.info(
            "Executing %s",
            function.__name__
        )

        try:
            return function(*args, **kwargs)

        except Exception:
            logging.exception(
                "Failure in %s",
                function.__name__
            )
            raise

        finally:
            duration = time.perf_counter() - start

            logging.info(
                "%s completed in %.6f seconds",
                function.__name__,
                duration
            )

    return wrapper


@monitor
def get_user(user_id):

    return {"id": user_id}


print(get_user(101))
```

### Root-Cause Analysis

| Area | Observation |
|---|---|
| Problem | Repeated monitoring code |
| Root cause | Cross-cutting concerns mixed with business logic |
| Solution | Reusable decorator |
| Benefit | Centralised monitoring behaviour |
| Testing | Success and failure paths |
| Limitation | Wrapper complexity and hidden call behaviour |

### Cross-Cutting Concerns Kya Hain?

Aise features jo multiple parts of an application mein required hote hain, unhe cross-cutting concerns kaha jata hai.

Examples:

- Logging.
- Authentication.
- Authorization.
- Timing.
- Caching.
- Retry handling.
- Metrics collection.

Decorators in concerns ko reusable banane mein help karte hain. ⚙️

### Production Caveats

- Function signatures ko preserve karne ke liye `functools.wraps` use karo.
- Exceptions ko accidentally swallow mat karo.
- Sensitive arguments ko blindly log mat karo.
- Async functions ke liye appropriate async decorator design karo.
- Performance overhead measure karo.
- Authentication decorator ko actual security architecture ke saath integrate karo.

**Engineering Lesson:** Good abstractions repeated code reduce karte hain, lekin unnecessary abstraction debugging aur maintenance difficult bhi bana sakti hai. ⚖️

---

# ⚡ 15. Decorators and Asynchronous Functions

Modern Python applications mein asynchronous functions bhi common hain.

Normal decorator ko directly async function par apply karne se wrapper coroutine ko await nahi karega, agar wrapper synchronous hai.

Isliye async-aware decorator use karna chahiye. 🚀

### Example

```python
import asyncio
from functools import wraps


def async_logger(function):

    @wraps(function)
    async def wrapper(*args, **kwargs):

        print("Async function started")

        result = await function(*args, **kwargs)

        print("Async function completed")

        return result

    return wrapper


@async_logger
async def fetch_data():

    await asyncio.sleep(1)

    return "Data received"


async def main():

    result = await fetch_data()

    print(result)


asyncio.run(main())
```

**Output:**

```text
Async function started
Async function completed
Data received
```

### Key Difference

Normal function decorator:

```python
def wrapper(*args, **kwargs):
```

Async function decorator:

```python
async def wrapper(*args, **kwargs):
```

Async wrapper ke andar awaited function ko `await` karna hota hai.

**Important:** Async decorators ko synchronous decorators ki tarah blindly implement mat karo. Function type aur execution model samajhna zaroori hai. 🧠

---

# 🧪 16. Practical Laboratory

Ab coding practice ka time! 💻🔥

## Lab 1 — Welcome Decorator

Ek decorator create karo jo function execute hone se pehle welcome message print kare.

## Lab 2 — Execution Timer

Ek decorator create karo jo function ka execution time calculate kare.

## Lab 3 — Logging Decorator

Function call aur completion ko log karo.

## Lab 4 — Repeat Decorator

Parameterized decorator banao jo function ko given number of times execute kare.

## Lab 5 — Authentication Decorator

User role verify karke admin-only function execute karo.

## Lab 6 — Closure Counter

Closure implement karo jo function calls count kare.

## Lab 7 — Multiple Decorators

Ek function par timing aur logging decorators apply karo.

## Lab 8 — Async Decorator

Ek asynchronous function ke execution ko monitor karne wala decorator implement karo.

---

# 🎓 17. AKTU Semester Examination Preparation

Ab exam-oriented preparation karte hain. 📚

## Important Definitions

**Q1. What is a first-class function?**

A first-class function is a function that can be assigned to variables, passed as an argument and returned from another function.

**Q2. What is a nested function?**

A nested function is a function defined inside another function.

**Q3. What is a closure?**

A closure is a function that retains access to variables from its enclosing scope even after the enclosing function has completed execution.

**Q4. What is a decorator?**

A decorator is a callable that takes another callable and returns a callable, commonly to extend its behaviour without modifying its original implementation.

**Q5. What is the purpose of `@` syntax?**

It provides a concise syntax for applying decorators to functions or classes.

**Q6. What is the purpose of `functools.wraps`?**

It helps preserve important metadata of the original function when creating a wrapper.

## Important Long Questions

1. Explain first-class functions with examples.
2. Explain nested functions and closures in Python.
3. Explain decorators with suitable examples.
4. Differentiate between closures and decorators.
5. Explain the `@decorator` syntax.
6. Write a decorator to calculate function execution time.
7. Explain parameterized decorators.
8. Explain multiple decorators with an example.
9. Explain the role of `functools.wraps`.

## Important Programming Questions

- Create a logging decorator.
- Create a timing decorator.
- Create a decorator that repeats function execution.
- Implement a closure-based counter.
- Create a decorator that checks user permissions.

---

# 🎤 18. Interview Questions and Answers

### Q1. Are functions first-class objects in Python?

Yes. Functions can be assigned, passed as arguments and returned from other functions.

### Q2. What is a closure?

A closure retains access to variables from its enclosing lexical scope.

### Q3. Is every nested function a closure?

Not necessarily. A nested function becomes a closure when it retains references to variables from its enclosing scope.

### Q4. What is a decorator?

A decorator is a callable that receives another callable and returns a callable, often wrapping the original behaviour.

### Q5. What does `@decorator` mean?

It is syntactic sugar for assigning the decorated result back to the function name.

### Q6. Why use `functools.wraps`?

To preserve important metadata of the original function in its wrapper.

### Q7. What are parameterized decorators?

Decorators that accept configuration arguments before receiving the function to decorate.

### Q8. Can decorators modify function behaviour?

Yes. They can add functionality before, after or around the original function execution.

### Q9. Can decorators be stacked?

Yes. Multiple decorators can be applied to the same function.

### Q10. Are decorators limited to functions?

No. Python decorators can also be used with classes and other suitable callables.

---

# 🧠 19. Multiple Choice Questions

**Q1. Python functions are:**  

A. Second-class objects  
B. First-class objects  
C. Primitive objects only  
D. Immutable keywords  

**Answer:** B — First-class objects ✅

**Q2. Which keyword refers to a variable in an enclosing function scope?**

A. `global`  
B. `static`  
C. `nonlocal`  
D. `outer`

**Answer:** C — `nonlocal` ✅

**Q3. Which module provides `wraps`?**

A. `os`  
B. `functools`  
C. `sys`  
D. `time`

**Answer:** B — `functools` ✅

**Q4. What does a decorator commonly return?**

A. Only an integer  
B. A callable  
C. Only a string  
D. A module

**Answer:** B — A callable ✅

**Q5. Which syntax applies a decorator?**

A. `#decorator`  
B. `$decorator`  
C. `@decorator`  
D. `&decorator`

**Answer:** C — `@decorator` ✅

**Q6. What is the purpose of a closure?**

A. Delete a function  
B. Preserve access to enclosing variables  
C. Stop recursion  
D. Import modules

**Answer:** B — Preserve access to enclosing variables ✅

**Q7. What does `*args` collect?**

A. Keyword arguments  
B. Positional arguments  
C. Exceptions  
D. Return values

**Answer:** B — Positional arguments ✅

**Q8. What does `functools.wraps` help preserve?**

A. Original function metadata  
B. Database records  
C. Operating system state  
D. File permissions

**Answer:** A — Original function metadata ✅

---

# 🏗️ 20. Engineering Challenges

Ab thoda serious engineering work! 😎

### Challenge 1 — Retry Decorator

A decorator implement karo jo failed function ko limited number of attempts tak retry kare.

Requirements:

- Configurable retry count.
- Specific exceptions handle karo.
- Final failure propagate karo.
- Retry attempts log karo.

### Challenge 2 — Caching Decorator

Ek decorator implement karo jo previously calculated results cache kare.

Hint: `functools.lru_cache` aur `functools.cache` ki documentation study karo.

### Challenge 3 — Permission Decorator

Role-based access control ka simplified educational implementation banao.

Requirements:

- Admin role.
- Normal user role.
- Permission denied handling.
- Tests for authorised and unauthorised access.

### Challenge 4 — Performance Monitoring

Aisa decorator implement karo jo:

- Function name record kare.
- Execution duration measure kare.
- Successful calls count kare.
- Failed calls count kare.

### Challenge 5 — Decorator Toolkit

Ek mini Python module create karo jisme reusable decorators hon:

```text
decorator_toolkit/
    __init__.py
    logging.py
    timing.py
    retry.py
    permissions.py
    caching.py
```

Is project ko GitHub par document karo. 🚀

---

# 📋 21. Chapter Summary

Aaj humne Python functions ko advanced level par understand kiya. 🔥

| Concept | Key Learning |
|---|---|
| First-Class Functions | Functions are objects |
| Higher-Order Functions | Functions accept/return functions |
| Nested Functions | Functions inside functions |
| Closures | Retained enclosing-scope access |
| `nonlocal` | Modify enclosing function variable |
| Decorators | Extend callable behaviour |
| `@` Syntax | Apply decorators conveniently |
| `*args`, `**kwargs` | Flexible argument forwarding |
| `functools.wraps` | Preserve function metadata |
| Parameterized Decorators | Configurable decorators |
| Multiple Decorators | Stack decorators |
| Async Decorators | Wrap asynchronous functions |

### Final Checklist

- [ ] First-class functions explain kar sakta hoon.
- [ ] Higher-order functions implement kar sakta hoon.
- [ ] Nested functions create kar sakta hoon.
- [ ] Closures explain kar sakta hoon.
- [ ] `nonlocal` use kar sakta hoon.
- [ ] Basic decorator create kar sakta hoon.
- [ ] `@` syntax explain kar sakta hoon.
- [ ] Arguments handle karne wala decorator likh sakta hoon.
- [ ] `functools.wraps` use kar sakta hoon.
- [ ] Parameterized decorator implement kar sakta hoon.
- [ ] Multiple decorators combine kar sakta hoon.
- [ ] Async decorator ka basic structure implement kar sakta hoon.

---

# 🌍 22. Career Connection — Where Will You Use This?

Decorators aur closures Python ecosystem ke bahut important building blocks hain. 🐍

### Frameworks and Libraries

**Django:** Views, permissions aur framework behaviour ke around decorators ka use hota hai.

**Flask:** Route registration ke liye `@app.route()` syntax commonly use hota hai.

**FastAPI:** Endpoint definitions, dependencies aur metadata ke liye decorator-based patterns milte hain.

**Testing:** Python testing ecosystems mein decorators test configuration aur behaviour ko organise karne mein help karte hain.

### Systems and Backend Engineering

- Logging and monitoring.
- Authentication and authorization.
- Caching.
- Retry mechanisms.
- Function instrumentation.
- Performance measurement.

### Open-Source Engineering Connection

Jab tum existing Python codebase read karoge, tumhe bahut jagah `@` syntax dikhega.

Agar closures aur decorators clear hain, toh framework code, library internals aur reusable abstractions samajhna significantly easier ho jayega. 🚀

**Career takeaway:** Decorators tumhe code repeat karne ke bajaye reusable behaviour design karna sikhate hain. Yeh software engineering maturity ka important step hai. 🧠

---

# 📚 23. Official References

- Python Documentation — Function Definitions: https://docs.python.org/3/reference/compound_stmts.html#function-definitions
- Python Documentation — `functools`: https://docs.python.org/3/library/functools.html
- Python Documentation — Programming FAQ: https://docs.python.org/3/faq/programming.html
- Python Documentation — Data Model: https://docs.python.org/3/reference/datamodel.html
- Python Documentation — `inspect`: https://docs.python.org/3/library/inspect.html

---

# 🎉 Chapter 27 Completed!

Yaar, ab tum functions ko sirf execute karna nahi jaante. 😎

Ab tum functions ke around reusable behaviour create kar sakte ho — logging, timing, caching, permissions aur monitoring jaise features ke liye. 🔥

Aur ek baat yaad rakhna:

**Good programmers write functions. Better engineers design reusable behaviour around those functions.** 🚀

## ⏭️ Next Chapter 28 — Type Hints, Dataclasses & Modern Python Features

Agli meeting mein hum Python ko aur professional banayenge. 😂

Type hints se code ke expected data types communicate karenge, dataclasses se boilerplate reduce karenge aur modern Python features explore karenge. 🐍💻

**Keep Coding. Keep Debugging. Keep Building!** ❤️🔥
