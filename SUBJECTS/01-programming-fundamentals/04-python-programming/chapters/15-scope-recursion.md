# 🐍 Chapter 15 — Scope, Lifetime, Recursion & Functional Concepts

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 15 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Variable Scope, LEGB Rule, Lifetime, Recursion, Lambda Expressions & Functional Programming Fundamentals

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎🔥

Chapter 13 mein humne functions create karna seekha.

Chapter 14 mein function arguments ko flexible banana seekha.

Ab ek important question:

**Agar tum kisi function ke andar variable create karte ho, toh kya us variable ko function ke bahar access kar sakte ho?**

Example:

```python
def greet():
    message = "Hello Python!"
    print(message)


greet()

print(message)
```

Kya second `print()` successfully execute hoga?

Nahi! ❌

Python `NameError` raise karega.

Lekin kyun?

Iska answer hai **Variable Scope**.

Aur isi chapter mein hum recursion bhi seekhenge, jahan function khud ko call karta hai.

## By the End of This Chapter

You will understand:

- What is variable scope?
- Local scope.
- Enclosing scope.
- Global scope.
- Built-in scope.
- LEGB resolution rule.
- `global` keyword.
- `nonlocal` keyword.
- Variable lifetime.
- Stack frames and function calls.
- Recursion and its working.
- Base cases and recursive cases.
- Direct and indirect recursion.
- Recursion vs iteration.
- Lambda expressions.
- `map()`, `filter()` and `reduce()`.
- Functional programming fundamentals.

---

# 🧠 2. Understanding Variable Scope

## 2.1 What Is Scope?

**Scope defines the region of a program where a variable or name can be accessed.**

Simple language mein:

Scope batata hai ki kisi variable ko program ke kis part mein use kar sakte ho.

Example:

```python
def calculate():
    result = 100
    print(result)


calculate()
```

Output:

```text
100
```

Yahan `result` function ke andar create hua hai.

Isliye iska scope local hai.

Ab:

```python
def calculate():
    result = 100


calculate()

print(result)
```

Output:

```text
NameError: name 'result' is not defined
```

Reason:

`result` function ke local scope mein available hai, global scope mein nahi.

### Real-Life Analogy 🏢

Imagine karo ek office hai.

- CEO ka office = Global area.
- Department manager ka cabin = Enclosing area.
- Employee ka personal workstation = Local area.
- Company-wide standard rules = Built-in resources.

Har person ko har room ka direct access nahi hota.

Similarly, Python variables ke access ko scope rules control karte hain.

---

# 📍 3. Types of Variable Scope

Python mein commonly four important scopes discuss kiye jaate hain:

1. Local Scope.
2. Enclosing Scope.
3. Global Scope.
4. Built-in Scope.

Inhe collectively **LEGB Rule** ke through samjha jata hai.

Pehle individual scopes samajhte hain.

## 3.1 Local Scope

Function ke andar define kiya gaya variable generally local variable hota hai.

Example:

```python
def student():
    name = "Aman"
    age = 20

    print(name)
    print(age)


student()
```

Output:

```text
Aman
20
```

Yahan `name` aur `age` local variables hain.

Inhe function ke bahar directly access nahi kar sakte.

```python
def student():
    name = "Aman"


student()

print(name)
```

Output:

```text
NameError
```

### Important Points

- Local variables function ke local namespace mein available hote hain.
- Function ke andar define hue variables automatically global nahi ban jaate.
- Different function calls ke local variables generally separate bindings rakhte hain.

Example:

```python
def first():
    value = 10
    print(value)


def second():
    value = 20
    print(value)


first()
second()
```

Output:

```text
10
20
```

Dono functions ke `value` names independent local variables hain.

---

## 3.2 Enclosing Scope

Ab maan lo ek function ke andar doosra function define kiya.

Isse nested function kehte hain.

Example:

```python
def outer():

    message = "Hello from outer"

    def inner():
        print(message)

    inner()


outer()
```

Output:

```text
Hello from outer
```

Yahan:

- `message` outer function mein define hua.
- `inner()` ne `message` ko access kiya.
- `message` inner function ke liye enclosing scope mein hai.

### Visual Understanding

```text
outer()
│
├── message = "Hello from outer"
│
└── inner()
      │
      └── Accesses message
```

Nested function enclosing function ke variables access kar sakta hai.

Lekin assignment karte waqt ek important rule hai.

Example:

```python
def outer():

    count = 10

    def inner():
        count = 20
        print("Inner:", count)

    inner()

    print("Outer:", count)


outer()
```

Output:

```text
Inner: 20
Outer: 10
```

Kyun?

Inner function ne apna local `count` create kiya.

Usne outer function ka `count` modify nahi kiya.

Outer variable ko modify karne ke liye `nonlocal` keyword use hota hai, jise hum aage samjhenge.

---

## 3.3 Global Scope

Function ke bahar define kiya gaya variable module-level global variable hota hai.

Example:

```python
college = "ABC Engineering College"


def display():
    print(college)


display()
print(college)
```

Output:

```text
ABC Engineering College
ABC Engineering College
```

Yahan `college` global scope mein define hua hai.

Function use read kar sakta hai.

### Global Variable Modification

Consider:

```python
count = 10


def update():
    count = 20
    print("Inside:", count)


update()

print("Outside:", count)
```

Output:

```text
Inside: 20
Outside: 10
```

Surprise? 😂

Function ke andar `count = 20` ne local variable create kiya.

Global variable unchanged raha.

### Using the global Keyword

Agar function ke andar module-level global name ko rebind karna ho, toh `global` keyword use karte hain.

```python
count = 10


def update():
    global count
    count = 20


update()

print(count)
```

Output:

```text
20
```

Now global variable update ho gaya.

### Important Warning ⚠️

Har jagah `global` use karna good programming practice nahi hai.

Excessive global state:

- Debugging difficult banati hai.
- Testing difficult banati hai.
- Functions ke behaviour ko unpredictable bana sakti hai.
- Code coupling increase kar sakti hai.

Prefer explicit arguments and return values.

Example:

```python
def update_count(count):
    return count + 10


count = 10
count = update_count(count)

print(count)
```

Ye approach generally easier to test and maintain hai.

---

## 3.4 Built-in Scope

Python kuch predefined names provide karta hai.

Examples:

```python
print()
len()
sum()
max()
min()
range()
type()
```

Ye built-in namespace mein available hote hain.

Example:

```python
numbers = [10, 20, 30]

print(len(numbers))
print(sum(numbers))
print(max(numbers))
```

Output:

```text
3
60
30
```

Tumhe in functions ko manually define karne ki zaroorat nahi.

### Important Mistake

Consider:

```python
list = [10, 20, 30]

numbers = list((1, 2, 3))
```

Ye error de sakta hai.

Kyun?

Tumne built-in `list` name ko apne variable se shadow kar diya.

Ab `list` function ki jagah ek list object ko refer kar raha hai.

### Golden Rule 🏆

Built-in function names ko unnecessary variable names ke roop mein use mat karo.

Avoid:

```python
list = []
str = "Hello"
sum = 100
```

Prefer:

```python
items = []
message = "Hello"
total = 100
```

---

# 🔍 4. The LEGB Rule

Ab saare scopes ko combine karte hain.

**LEGB is Python's name-resolution rule.**

Python kisi name ko resolve karne ke liye generally following order follow karta hai:

| Letter | Scope | Meaning |
|---|---|---|
| L | Local | Current function |
| E | Enclosing | Outer function |
| G | Global | Current module |
| B | Built-in | Python built-in namespace |

Order:

```text
L → E → G → B
```

## 4.1 LEGB Example

```python
name = "Global"


def outer():

    name = "Enclosing"

    def inner():

        name = "Local"

        print(name)

    inner()


outer()
```

Output:

```text
Local
```

Kyun?

Python ko `inner()` ke local scope mein `name` mil gaya.

Search wahi stop ho gayi.

## 4.2 Removing Local Variable

```python
name = "Global"


def outer():

    name = "Enclosing"

    def inner():
        print(name)

    inner()


outer()
```

Output:

```text
Enclosing
```

Local scope mein `name` nahi mila.

Python enclosing scope mein gaya.

Wahan variable mil gaya.

## 4.3 Removing Enclosing Variable

```python
name = "Global"


def outer():

    def inner():
        print(name)

    inner()


outer()
```

Output:

```text
Global
```

Ab Python global scope mein search karta hai.

## 4.4 Built-in Scope Example

```python
numbers = [10, 20, 30]

print(len(numbers))
```

Python `len` ko local, enclosing aur global scopes mein nahi paata.

Phir built-in namespace mein search karta hai.

Wahan `len()` available hai.

### LEGB Dry Run

```python
value = "Global"


def outer():

    value = "Enclosing"

    def inner():

        print(value)

    inner()


outer()
```

Resolution:

1. Local scope: `inner()` mein `value` nahi mila.
2. Enclosing scope: `outer()` mein `value` mil gaya.
3. Search stops.
4. Output: `Enclosing`.

### Remember This! 🧠

Python names ko LEGB order mein resolve karta hai.

Ye Python scope understanding ka foundation hai.

---

# 🔐 5. The nonlocal Keyword

Ab ek interesting problem!

Outer function ka variable nested function ke andar modify karna hai.

Example without `nonlocal`:

```python
def outer():

    count = 10

    def inner():
        count = 20

    inner()

    print(count)


outer()
```

Output:

```text
10
```

Inner function ne local `count` create kiya.

Outer variable unchanged raha.

## 5.1 Using nonlocal

`nonlocal` keyword nearest enclosing function scope ke existing variable ko refer karta hai.

Example:

```python
def outer():

    count = 10

    def inner():

        nonlocal count
        count = 20

    inner()

    print(count)


outer()
```

Output:

```text
20
```

Now inner function ne enclosing variable modify kar diya.

## 5.2 Practical Counter Example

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

Output:

```text
1
2
3
```

Interesting! 😎

`create_counter()` execute hone ke baad bhi `count` ki value maintain ho rahi hai.

Kyun?

Returned inner function enclosing variable ko closure ke through retain karta hai.

Closures ko advanced detail mein Chapter 27 mein study karenge.

### global vs nonlocal

| global | nonlocal |
|---|---|
| Module-level name refer karta hai | Enclosing function ka name refer karta hai |
| Global scope modify kar sakta hai | Nearest enclosing function scope modify karta hai |
| Nested function ke liye bhi use ho sakta hai | Nested function context mein use hota hai |
| Module-level binding zaroori hai | Enclosing function binding zaroori hai |

---

# ⏳ 6. Variable Lifetime

Scope batata hai variable kahan accessible hai.

Lifetime batata hai variable ya object kitni der tak exist karta hai.

Dono related concepts hain, lekin same nahi.

## 6.1 What Is Variable Lifetime?

**Lifetime refers to the period during which an object exists in memory.**

Example:

```python
def greet():
    message = "Hello"
    print(message)


greet()
```

Function call ke during `message` name local namespace mein available hota hai.

Function return hone ke baad local binding normally accessible nahi rehti.

Lekin ek important distinction:

Python mein variable name aur object same cheez nahi hain.

Names objects ko reference karte hain.

Agar kisi object ka reference kahin aur available hai, toh function return hone ke baad bhi object exist kar sakta hai.

## 6.2 Local Variable Lifetime

```python
def calculate():
    result = 100
    return result


value = calculate()

print(value)
```

Output:

```text
100
```

Function ke local name `result` ki binding function execution ke context se associated thi.

Returned integer object ko caller ne `value` ke through reference kar liya.

## 6.3 Object Lifetime

```python
def create_data():
    data = [10, 20, 30]
    return data


result = create_data()

print(result)
```

Output:

```text
[10, 20, 30]
```

Function complete ho gaya.

Lekin list object exist karta hai kyunki `result` usse reference kar raha hai.

### Important Distinction

| Concept | Meaning |
|---|---|
| Scope | Name kahan accessible hai |
| Lifetime | Object kitni der exist karta hai |
| Namespace | Names aur objects ke beech mapping |
| Reference | Kisi object tak pahunchne ka connection |

---

# 🧱 7. Python Function Calls and Stack Frames

Ab programming language internals ki taraf badhte hain! 🔥

Jab Python function call hota hai, execution ke liye ek execution frame create hota hai.

Is frame mein function execution ka relevant context maintain hota hai.

Example:

```python
def first():
    print("Inside first")


def second():
    first()
    print("Inside second")


second()
```

Output:

```text
Inside first
Inside second
```

Execution flow:

```text
second()
   |
   v
first()
   |
   v
Print: Inside first
   |
   v
Return to second()
   |
   v
Print: Inside second
```

Python execution stack function calls ko track karta hai.

Conceptually:

```text
        ┌────────────────┐
        │ first() frame  │
        ├────────────────┤
        │ second() frame │
        ├────────────────┤
        │ Main execution │
        └────────────────┘
```

Function return hone par uska execution frame unwind ho jata hai.

**Note:** Python implementation details vary kar sakti hain. CPython mein execution frames aur interpreter internals ka implementation specific hota hai. Diagram conceptual representation hai.

Ye concept recursion samajhne ke liye bahut important hai.

---

# 🔁 8. Introduction to Recursion

Ab chapter ka most interesting section! 😂🔥

Imagine karo tumhe 5 se 1 tak numbers print karne hain.

Normal loop:

```python
for number in range(5, 0, -1):
    print(number)
```

Output:

```text
5
4
3
2
1
```

Easy.

Lekin agar hum function se hi usi function ko repeatedly call karwa dein toh?

That's recursion!

## 8.1 What Is Recursion?

**Recursion is a programming technique in which a function calls itself directly or indirectly to solve a problem.**

Example:

```python
def countdown(n):

    if n == 0:
        return

    print(n)

    countdown(n - 1)


countdown(5)
```

Output:

```text
5
4
3
2
1
```

Yahan `countdown()` function khud ko call kar raha hai.

Isliye ye recursive function hai.

## 8.2 Two Essential Components of Recursion

Har correctly designed recursive solution mein generally two important components hote hain:

### 1. Base Case

Base case recursion ko stop karta hai.

Example:

```python
if n == 0:
    return
```

Jab `n` zero ho jayega, function further recursive calls nahi karega.

### 2. Recursive Case

Recursive case problem ko smaller version mein reduce karta hai.

```python
countdown(n - 1)
```

Har call mein `n` reduce ho raha hai.

### Visual Flow

```text
countdown(5)
     |
     v
countdown(4)
     |
     v
countdown(3)
     |
     v
countdown(2)
     |
     v
countdown(1)
     |
     v
countdown(0)
     |
     v
  Base Case
     |
     v
   Return
```

### Golden Rule 🏆

**Every recursive solution must have a reachable base case, and recursive calls must make progress toward it.**

Warna recursion indefinitely continue ho sakti hai, jab tak Python recursion limit encounter na kare.

---

# 🧮 9. Understanding Recursion Through Factorial

Ab ek classic problem solve karte hain.

Factorial:

```text
5! = 5 × 4 × 3 × 2 × 1
```

Mathematical definition:

```text
n! = n × (n - 1)!
```

Base case:

```text
0! = 1
```

## 9.1 Recursive Factorial Program

```python
def factorial(n):

    if n < 0:
        raise ValueError("Factorial is not defined for negative integers")

    if n == 0 or n == 1:
        return 1

    return n * factorial(n - 1)


print(factorial(5))
```

Output:

```text
120
```

## 9.2 Dry Run

Call:

```python
factorial(5)
```

Expansion:

```text
factorial(5)
= 5 × factorial(4)

= 5 × 4 × factorial(3)

= 5 × 4 × 3 × factorial(2)

= 5 × 4 × 3 × 2 × factorial(1)

= 5 × 4 × 3 × 2 × 1

= 120
```

### Recursion Unwinding

Pehle function calls depth mein jaate hain.

Base case reach hone ke baad results return hote hain.

```text
factorial(1) = 1
factorial(2) = 2 × 1 = 2
factorial(3) = 3 × 2 = 6
factorial(4) = 4 × 6 = 24
factorial(5) = 5 × 24 = 120
```

This is called **unwinding the recursion**.

---

# 🧠 10. Recursion Through Fibonacci Series

Fibonacci series:

```text
0, 1, 1, 2, 3, 5, 8, 13, 21...
```

Mathematical relationship:

```text
F(0) = 0
F(1) = 1

F(n) = F(n-1) + F(n-2)
```

## 10.1 Recursive Implementation

```python
def fibonacci(n):

    if n < 0:
        raise ValueError("n must be non-negative")

    if n == 0:
        return 0

    if n == 1:
        return 1

    return fibonacci(n - 1) + fibonacci(n - 2)


for i in range(8):
    print(fibonacci(i), end=" ")
```

Output:

```text
0 1 1 2 3 5 8 13
```

## 10.2 Recursion Tree

For:

```python
fibonacci(4)
```

Conceptually:

```text
                fib(4)
               /      \
          fib(3)      fib(2)
          /   \        /   \
      fib(2) fib(1) fib(1) fib(0)
       /  \
   fib(1) fib(0)
```

Problem?

Same values repeatedly calculate ho rahi hain.

For example:

- `fib(2)` multiple times.
- `fib(1)` multiple times.
- `fib(0)` multiple times.

Ye inefficient ho sakta hai.

## 10.3 Time Complexity

Simple recursive Fibonacci implementation ki time complexity exponential hoti hai, approximately:

```text
O(2^n)
```

Exact recurrence:

```text
T(n) = T(n-1) + T(n-2) + O(1)
```

Isliye large inputs ke liye naive recursive Fibonacci inefficient hai.

### Better Approach — Iteration

```python
def fibonacci(n):

    if n < 0:
        raise ValueError("n must be non-negative")

    a, b = 0, 1

    for _ in range(n):
        a, b = b, a + b

    return a


for i in range(8):
    print(fibonacci(i), end=" ")
```

Output:

```text
0 1 1 2 3 5 8 13
```

Is implementation mein:

- Time complexity: O(n).
- Auxiliary space complexity: O(1).

### Engineering Lesson

Recursive solution mathematically elegant ho sakta hai, lekin always efficient nahi hota.

**Correctness + Performance + Maintainability = Good Engineering.**

---

# 🔄 11. Types of Recursion

## 11.1 Direct Recursion

Jab function directly khud ko call karta hai.

```python
def show(n):

    if n == 0:
        return

    print(n)

    show(n - 1)


show(3)
```

Ye direct recursion hai.

## 11.2 Indirect Recursion

Jab ek function doosre function ko call karta hai aur doosra function original function ko call karta hai.

Example:

```python
def function_a(n):

    if n <= 0:
        return

    print("A:", n)

    function_b(n - 1)


def function_b(n):

    if n <= 0:
        return

    print("B:", n)

    function_a(n - 1)


function_a(4)
```

Output:

```text
A: 4
B: 3
A: 2
B: 1
```

Yahan:

```text
function_a()
     |
     v
function_b()
     |
     v
function_a()
```

This is indirect recursion.

---

# ⚖️ 12. Recursion vs Iteration

Recursion aur iteration dono repeated computation perform kar sakte hain.

Lekin unka execution mechanism different hota hai.

| Feature | Recursion | Iteration |
|---|---|---|
| Mechanism | Function calls itself | Loops |
| Termination | Base case | Loop condition |
| Memory | Function call frames | Usually less auxiliary memory |
| Readability | Recursive problems mein elegant | Repetitive tasks mein simple |
| Performance | Function-call overhead | Often lower overhead |
| Risk | Recursion depth limit | Infinite loop |

## Example — Factorial Using Recursion

```python
def factorial_recursive(n):

    if n == 0 or n == 1:
        return 1

    return n * factorial_recursive(n - 1)
```

## Example — Factorial Using Iteration

```python
def factorial_iterative(n):

    result = 1

    for number in range(2, n + 1):
        result *= number

    return result
```

Both produce the same result for valid non-negative inputs.

### When Should You Use Recursion?

Useful for:

- Tree traversal.
- Graph traversal.
- Divide-and-conquer algorithms.
- Backtracking.
- Nested structures.
- Mathematical recursive definitions.

### When Should You Prefer Iteration?

Useful when:

- Problem naturally involves repetition.
- Recursive depth can become large.
- Performance and memory usage matter.
- A simple loop provides clearer implementation.

---

# ⚠️ 13. Recursion Limit and RecursionError

Python recursion ki unlimited depth guarantee nahi karta.

Example:

```python
def infinite_recursion():
    return infinite_recursion()


infinite_recursion()
```

Output eventually:

```text
RecursionError: maximum recursion depth exceeded
```

Kyun?

Function repeatedly calls itself without reaching a base case.

Python recursion depth limit ke through excessive recursion ko restrict karta hai.

Current recursion limit inspect karne ke liye:

```python
import sys

print(sys.getrecursionlimit())
```

Limit set karne ke liye:

```python
import sys

sys.setrecursionlimit(2000)
```

**Warning:** Recursion limit increase karna normal solution nahi hai. Excessive recursion process crash ya interpreter instability ka risk create kar sakti hai.

Better approach:

- Base case verify karo.
- Recursive progress check karo.
- Large-depth problems mein iteration consider karo.
- Memoization ya algorithmic optimisation use karo.

---

# ⚡ 14. Lambda Expressions

Ab functions ka ek compact version dekhte hain.

Python mein anonymous functions create karne ke liye `lambda` keyword available hai.

## 14.1 What Is a Lambda Function?

**A lambda function is a small anonymous function defined using the `lambda` keyword.**

Syntax:

```python
lambda arguments: expression
```

Example:

```python
square = lambda x: x * x

print(square(5))
```

Output:

```text
25
```

Equivalent normal function:

```python
def square(x):
    return x * x
```

## 14.2 Lambda with Multiple Arguments

```python
add = lambda a, b: a + b

print(add(10, 20))
```

Output:

```text
30
```

## 14.3 Lambda with Conditional Expression

```python
check = lambda number: "Even" if number % 2 == 0 else "Odd"

print(check(10))
print(check(7))
```

Output:

```text
Even
Odd
```

## 14.4 Lambda Limitations

Lambda functions:

- Single expression contain karte hain.
- Normal statements ka full block support nahi karte.
- Complex logic ke liye suitable nahi hote.
- Named `def` functions ke comparison mein debugging less convenient ho sakti hai.

### Engineering Recommendation

Simple transformations ke liye lambda useful hai.

Complex business logic ke liye normal `def` function prefer karo.

---

# 🗺️ 15. map() Function

Python ka `map()` function iterable ke har element par supplied function apply karta hai.

Syntax:

```python
map(function, iterable)
```

Example:

```python
numbers = [1, 2, 3, 4, 5]

result = map(lambda x: x * 2, numbers)

print(list(result))
```

Output:

```text
[2, 4, 6, 8, 10]
```

Explanation:

| Input | Operation | Output |
|---|---|---|
| 1 | 1 × 2 | 2 |
| 2 | 2 × 2 | 4 |
| 3 | 3 × 2 | 6 |
| 4 | 4 × 2 | 8 |
| 5 | 5 × 2 | 10 |

`map()` iterator return karta hai, isliye example mein `list()` use hua.

## Practical Example

```python
prices = [100, 200, 300]

discounted = map(
    lambda price: price * 0.9,
    prices
)

print(list(discounted))
```

Output:

```text
[90.0, 180.0, 270.0]
```

---

# 🔎 16. filter() Function

`filter()` iterable ke elements mein se un elements ko select karta hai jo supplied function ke condition ko satisfy karte hain.

Syntax:

```python
filter(function, iterable)
```

Example:

```python
numbers = [1, 2, 3, 4, 5, 6, 7, 8]

result = filter(
    lambda x: x % 2 == 0,
    numbers
)

print(list(result))
```

Output:

```text
[2, 4, 6, 8]
```

Explanation:

- 1 → False
- 2 → True
- 3 → False
- 4 → True
- 5 → False
- 6 → True
- 7 → False
- 8 → True

Only truthy results wale elements retained hote hain.

## Practical Example — Passing Students

```python
marks = [35, 80, 42, 25, 90, 60]

passed = filter(
    lambda mark: mark >= 40,
    marks
)

print(list(passed))
```

Output:

```text
[80, 42, 90, 60]
```

---

# ➗ 17. reduce() Function

`reduce()` multiple iterable elements ko repeatedly combine karke single result generate karta hai.

Ye `functools` module mein available hai.

Example:

```python
from functools import reduce

numbers = [1, 2, 3, 4, 5]

result = reduce(
    lambda a, b: a + b,
    numbers
)

print(result)
```

Output:

```text
15
```

## 17.1 How reduce Works

Conceptually:

```text
1 + 2 = 3

3 + 3 = 6

6 + 4 = 10

10 + 5 = 15
```

Final result:

```text
15
```

## 17.2 Multiplication Example

```python
from functools import reduce

numbers = [1, 2, 3, 4, 5]

product = reduce(
    lambda a, b: a * b,
    numbers
)

print(product)
```

Output:

```text
120
```

## 17.3 Using Initial Value

```python
from functools import reduce

numbers = [1, 2, 3]

result = reduce(
    lambda a, b: a + b,
    numbers,
    10
)

print(result)
```

Output:

```text
16
```

Calculation:

```text
10 + 1 + 2 + 3 = 16
```

### map vs filter vs reduce

| Function | Purpose | Result |
|---|---|---|
| `map()` | Transform elements | Iterator |
| `filter()` | Select elements | Iterator |
| `reduce()` | Combine elements | Single accumulated result |

---

# 🧬 18. Functional Programming Fundamentals

Ab ek broader programming concept samajhte hain.

**Functional Programming is a programming paradigm that emphasizes computation using functions.**

Is approach mein functions ko first-class values ki tarah treat kiya jata hai.

Python multi-paradigm language hai.

Isliye tum procedural, object-oriented aur functional programming styles combine kar sakte ho.

## 18.1 First-Class Functions

Python mein functions:

- Variables mein assign ho sakte hain.
- Arguments ke roop mein pass ho sakte hain.
- Return kiye ja sakte hain.
- Data structures mein store ho sakte hain.

Example:

```python
def greet():
    return "Hello Python"


message_function = greet

print(message_function())
```

Output:

```text
Hello Python
```

Yahan function ko variable ke through access kiya gaya.

## 18.2 Higher-Order Functions

A function that accepts another function as an argument or returns a function is called a higher-order function.

Example:

```python
def apply_operation(function, value):
    return function(value)


def square(number):
    return number * number


print(apply_operation(square, 5))
```

Output:

```text
25
```

Yahan `apply_operation()` ek function ko argument ke roop mein receive kar raha hai.

## 18.3 Pure Functions

Pure function ke do important properties hote hain:

1. Same input par same output.
2. No observable side effects.

Example:

```python
def add(a, b):
    return a + b
```

Same inputs always same result produce karenge.

Side-effect example:

```python
total = 0


def add_to_total(value):
    global total
    total += value
    return total
```

Ye function external state modify karta hai.

Isliye ye pure function nahi hai.

## 18.4 Immutability

Immutability ka matlab existing object ko modify karne ke bajay new value/object produce karna.

Example:

```python
numbers = (10, 20, 30)

new_numbers = numbers + (40,)

print(numbers)
print(new_numbers)
```

Output:

```text
(10, 20, 30)
(10, 20, 30, 40)
```

Original tuple unchanged raha.

### Functional Programming Benefits

- Predictable behaviour.
- Easier unit testing.
- Reduced shared-state problems.
- Better composability.
- Easier reasoning about transformations.

### Important Reality Check

Functional programming ka matlab har situation mein loops aur mutable objects completely eliminate karna nahi hai.

Python mein practical engineering ke according paradigm select karte hain.

---

# 🏢 19. Industry Reality Check — Recursive File Structure Scanner

Ab ek practical engineering simulation! 🔥

**Scenario: Hypothetical Project Analysis Tool**

Imagine karo tum ek developer tool bana rahe ho jo directory structure scan karta hai.

Example structure:

```text
project/
│
├── main.py
├── README.md
│
├── src/
│   ├── app.py
│   └── utils/
│       └── helper.py
│
└── tests/
    └── test_app.py
```

Problem:

Directories ke andar directories ho sakti hain.

Fixed number of nested loops likhna scalable solution nahi hai.

Yahan recursion naturally useful ho sakti hai.

## Step 1 — Recursive Directory Scanner

```python
from pathlib import Path


def scan_directory(directory):

    for item in directory.iterdir():

        print(item)

        if item.is_dir():
            scan_directory(item)


root = Path("project")

scan_directory(root)
```

Function:

1. Current directory ke items inspect karta hai.
2. Har item display karta hai.
3. Agar item directory hai, toh uske andar recursively enter karta hai.

## Step 2 — Count Files

```python
from pathlib import Path


def count_files(directory):

    total = 0

    for item in directory.iterdir():

        if item.is_file():
            total += 1

        elif item.is_dir():
            total += count_files(item)

    return total
```

## Step 3 — Engineering Risks

Production-grade directory scanners mein:

- Permission errors aa sakte hain.
- Symbolic links circular traversal create kar sakte hain.
- Huge directory trees performance issues create kar sakte hain.
- Filesystem change during scanning unexpected results de sakta hai.
- Deep nesting recursion limits encounter kar sakti hai.

## Step 4 — Better Engineering

- Exceptions handle karo.
- Symbolic links ke behaviour ko explicitly define karo.
- Large trees ke liye iterative traversal consider karo.
- Filesystem operations ko test karo.
- Permission boundaries respect karo.

### Industry Lesson

Recursion tree-like structures ke liye powerful technique hai.

Lekin production code mein edge cases, memory usage aur failure handling equally important hain.

---

# 🧪 20. Practical Programming Laboratory

Ab theory ko code mein convert karte hain! 💻🔥

## Lab 1 — Local and Global Scope

Create a program that demonstrates:

- Global variable.
- Local variable.
- Variable shadowing.

## Lab 2 — LEGB Demonstration

```python
value = "Global"


def outer():

    value = "Enclosing"

    def inner():
        print(value)

    inner()


outer()
```

Modify this program to demonstrate all four LEGB levels.

## Lab 3 — global Keyword

Create a counter using a global variable.

Implement:

- Increment.
- Decrement.
- Display.

Then rewrite it using function arguments and return values.

Compare both designs.

## Lab 4 — nonlocal Counter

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

Understand why the counter maintains state.

## Lab 5 — Recursive Countdown

Write a recursive function that prints numbers from `n` to `1`.

## Lab 6 — Recursive Factorial

Calculate factorial using recursion.

Test:

- `0`
- `1`
- `5`
- Negative input

## Lab 7 — Recursive Sum

Write a recursive function that calculates the sum of numbers from `1` to `n`.

Expected:

```text
sum(5) = 15
```

## Lab 8 — Fibonacci

Implement Fibonacci using:

1. Recursion.
2. Iteration.

Compare performance.

## Lab 9 — Lambda and map

Square every number in a list using `map()` and `lambda`.

## Lab 10 — filter

Filter all even numbers from a list.

## Lab 11 — reduce

Calculate the product of all numbers using `reduce()`.

---

# ⚠️ 21. Common Mistakes and Debugging

## Mistake 1 — Accessing Local Variables Outside Functions

Incorrect:

```python
def show():
    message = "Hello"


show()

print(message)
```

Error:

```text
NameError
```

Reason: Local variable outside its scope access kiya gaya.

## Mistake 2 — Forgetting global

Incorrect:

```python
count = 10


def update():
    count += 1
```

Error:

```text
UnboundLocalError
```

Reason: Assignment ki wajah se Python `count` ko local name treat karta hai, lekin local value read karne se pehle assign nahi hui.

Correct:

```python
count = 10


def update():
    global count
    count += 1


update()

print(count)
```

## Mistake 3 — Missing Recursion Base Case

Incorrect:

```python
def countdown(n):
    print(n)
    countdown(n - 1)
```

Eventually `RecursionError`.

## Mistake 4 — Recursive Call Not Making Progress

Incorrect:

```python
def calculate(n):

    if n == 0:
        return 0

    return n + calculate(n)
```

`n` kabhi change nahi ho raha.

Base case unreachable ho sakta hai.

Correct:

```python
def calculate(n):

    if n == 0:
        return 0

    return n + calculate(n - 1)
```

## Mistake 5 — Confusing Lambda with Normal Function

Lambda complex multi-statement function ka replacement nahi hai.

Simple expressions ke liye use karo.

## Mistake 6 — Forgetting reduce Import

Incorrect:

```python
result = reduce(lambda a, b: a + b, [1, 2, 3])
```

Without import, `NameError` aayega.

Correct:

```python
from functools import reduce
```

---

# 🎓 22. AKTU Examination Preparation

Exam mode ON! 📚🔥

## Important Short Answer Questions

1. Define variable scope.
2. What is local scope?
3. What is global scope?
4. Explain enclosing scope.
5. What is built-in scope?
6. Define LEGB rule.
7. What is the purpose of the `global` keyword?
8. What is the purpose of the `nonlocal` keyword?
9. Define variable lifetime.
10. What is recursion?
11. What is a base case?
12. Differentiate direct and indirect recursion.
13. What is a lambda function?
14. Explain `map()`.
15. Explain `filter()`.
16. Explain `reduce()`.

## Important Long Answer Questions

1. Explain different types of variable scopes in Python with examples.
2. Explain the LEGB rule with a suitable program.
3. Differentiate between `global` and `nonlocal`.
4. Explain variable lifetime and function execution frames.
5. Define recursion and explain its working with a factorial program.
6. Explain Fibonacci series using recursion.
7. Differentiate recursion and iteration.
8. Explain lambda expressions with examples.
9. Explain `map()`, `filter()` and `reduce()` with suitable programs.
10. Discuss the advantages and limitations of recursion.

## Important Programming Questions

1. Write a recursive function to calculate factorial.
2. Write a recursive function to calculate Fibonacci numbers.
3. Write a recursive function to calculate the sum of first `n` natural numbers.
4. Write a program to demonstrate local and global variables.
5. Write a program to demonstrate the LEGB rule.
6. Write a program using `nonlocal`.
7. Write a lambda function to calculate square.
8. Use `map()` to double all elements.
9. Use `filter()` to select even numbers.
10. Use `reduce()` to calculate the product of a list.

---

# 🎤 23. Interview Preparation

### Q1. What is variable scope?

Variable scope defines the region in which a name can be accessed.

### Q2. What is the LEGB rule?

LEGB stands for Local, Enclosing, Global and Built-in. It describes the general order Python uses to resolve names.

### Q3. What is the difference between local and global variables?

Local variables belong to a local function scope, while global variables are defined at module level.

### Q4. What does the global keyword do?

It declares that a name inside a function refers to a module-level global name.

### Q5. What does the nonlocal keyword do?

It allows a nested function to rebind a name in its nearest enclosing function scope.

### Q6. What is recursion?

Recursion is a technique in which a function calls itself directly or indirectly.

### Q7. What are the two important components of recursion?

Base case and recursive case.

### Q8. What happens if recursion has no base case?

It may continue until Python raises `RecursionError`, assuming no other termination occurs.

### Q9. What is the difference between direct and indirect recursion?

Direct recursion occurs when a function calls itself. Indirect recursion occurs when functions call one another in a cycle.

### Q10. What is a lambda function?

A lambda function is a small anonymous function containing a single expression.

### Q11. What is a higher-order function?

A function that accepts another function as an argument or returns a function.

### Q12. What is the difference between map and filter?

`map()` transforms iterable elements, whereas `filter()` selects elements based on a condition.

### Q13. What does reduce do?

It combines iterable elements into an accumulated result.

### Q14. What is a pure function?

A pure function produces the same output for the same inputs and has no observable side effects.

---

# 🧩 24. Knowledge Check — MCQs

**Q1. Which scope is checked first in LEGB?**

A. Global  
B. Built-in  
C. Local  
D. Enclosing

**Q2. Which keyword modifies a module-level global name inside a function?**

A. `local`  
B. `global`  
C. `nonlocal`  
D. `static`

**Q3. Which keyword allows rebinding a variable in an enclosing function scope?**

A. `global`  
B. `local`  
C. `nonlocal`  
D. `outer`

**Q4. What is recursion?**

A. A loop inside a loop  
B. A function calling itself  
C. A variable declaration  
D. A module import

**Q5. What stops a recursive function?**

A. Keyword argument  
B. Base case  
C. Lambda  
D. Global variable

**Q6. Which error may occur when recursion becomes too deep?**

A. IndexError  
B. KeyError  
C. RecursionError  
D. ImportError

**Q7. Which keyword creates an anonymous function?**

A. `def`  
B. `function`  
C. `lambda`  
D. `return`

**Q8. What does map() return in Python 3?**

A. List  
B. Tuple  
C. Iterator  
D. Dictionary

**Q9. Which module provides reduce()?**

A. math  
B. functools  
C. random  
D. os

**Q10. Which function selects elements based on a condition?**

A. map()  
B. filter()  
C. reduce()  
D. print()

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | C |
| Q2 | B |
| Q3 | C |
| Q4 | B |
| Q5 | B |
| Q6 | C |
| Q7 | C |
| Q8 | C |
| Q9 | B |
| Q10 | B |

---

# 🚀 25. Engineering Challenges

Ab real problem-solving! 🧠🔥

## Challenge 1 — Recursive Digit Sum

Write a recursive function that calculates the sum of digits.

Example:

```text
Input: 1234
Output: 10
```

## Challenge 2 — Recursive String Reversal

Reverse a string using recursion.

Example:

```text
Input: Python
Output: nohtyP
```

## Challenge 3 — Recursive Palindrome Checker

Check whether a string is a palindrome using recursion.

Example:

```text
Input: madam
Output: True
```

## Challenge 4 — Recursive Power Function

Calculate:

```text
power(2, 5) = 32
```

Handle non-negative integer exponents initially.

## Challenge 5 — Recursive List Sum

Calculate the sum of all elements in a list recursively.

## Challenge 6 — LEGB Experiment

Create a nested function with the same variable name in local, enclosing and global scopes.

Observe the output.

## Challenge 7 — Functional Data Processing

Given a list of marks:

```python
marks = [35, 80, 42, 25, 90, 60, 75]
```

Perform:

1. Filter passing marks.
2. Increase passing marks by 5.
3. Calculate their total using `reduce()`.

## Challenge 8 — Directory Scanner

Build a recursive directory scanner using `pathlib`.

Add:

- File counting.
- Directory counting.
- Permission error handling.
- Symbolic link policy.

---

# 🏁 26. Chapter Mastery Checklist

Before moving to Chapter 16, confirm that you can:

- [ ] Explain variable scope.
- [ ] Identify local variables.
- [ ] Identify enclosing variables.
- [ ] Identify global variables.
- [ ] Understand built-in scope.
- [ ] Explain the LEGB rule.
- [ ] Use `global` correctly.
- [ ] Use `nonlocal` correctly.
- [ ] Differentiate scope and lifetime.
- [ ] Understand function execution frames.
- [ ] Explain recursion.
- [ ] Identify base and recursive cases.
- [ ] Write recursive factorial.
- [ ] Write recursive Fibonacci.
- [ ] Explain recursion vs iteration.
- [ ] Understand recursion limits.
- [ ] Create lambda functions.
- [ ] Use `map()`.
- [ ] Use `filter()`.
- [ ] Use `reduce()`.
- [ ] Explain pure functions.
- [ ] Understand higher-order functions.

---

# 🔗 27. References & Further Learning

1. [Python Official Documentation — Execution Model](https://docs.python.org/3/reference/executionmodel.html)
2. [Python Official Documentation — Function Definitions](https://docs.python.org/3/reference/compound_stmts.html#function-definitions)
3. [Python Official Documentation — Expressions and Lambda](https://docs.python.org/3/reference/expressions.html#lambda)
4. [Python Official Documentation — Built-in Functions](https://docs.python.org/3/library/functions.html)
5. [Python Official Documentation — functools](https://docs.python.org/3/library/functools.html)
6. [Python Official Documentation — Recursion Limit](https://docs.python.org/3/library/sys.html#sys.getrecursionlimit)

---

# 🎉 Chapter 15 Complete!

BHAIIII! 😂🔥

Aaj humne Python ke kuch genuinely important concepts explore kiye.

Quick revision:

| Concept | Main Idea |
|---|---|
| Local Scope | Current function ke variables |
| Enclosing Scope | Outer function ke variables |
| Global Scope | Module-level variables |
| Built-in Scope | Python predefined names |
| LEGB | Name resolution order |
| `global` | Module-level name ko rebind karna |
| `nonlocal` | Enclosing function name ko rebind karna |
| Lifetime | Object kitni der exist karta hai |
| Recursion | Function ka khud ko call karna |
| Base Case | Recursion termination condition |
| Lambda | Small anonymous function |
| map() | Transform elements |
| filter() | Select elements |
| reduce() | Combine elements |

## 🧠 Today's Engineering Takeaway

**A good programmer understands not only what a function does, but also how its variables are resolved, how its execution progresses, and how its resource usage behaves.**

Recursion powerful hai, lekin blindly use nahi karni.

Global variables convenient hain, lekin uncontrolled shared state dangerous ho sakti hai.

Functional programming predictable code design karne mein help kar sakti hai.

Yahi difference hai sirf syntax likhne aur engineering mindset develop karne mein! 🚀

---

# ⏭️ Coming Next: Chapter 16 — Modules, Packages & Modular Programming

Next chapter mein hum Python projects ko professionally organise karna seekhenge:

- Modules.
- Creating custom modules.
- Import statements.
- `from ... import`.
- Import aliases.
- Packages.
- `__init__.py`.
- Python module search path.
- `__name__ == "__main__"`.
- Standard library.
- Third-party packages.
- Modular project architecture.

Aur haan, ab tak hum single Python files mein kaam kar rahe the.

Chapter 16 mein hum multiple files ko connect karke proper software project banana shuru karenge! 😂🐍

**Keep coding, keep debugging, and never trust code just because it ran once!** ❤️🔥
