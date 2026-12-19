# 🐍 Chapter 13 — Introduction to Functions

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 13 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Functions, Function Definition, Function Calling, Parameters, Arguments, Return Values & Code Reusability

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎🔥

Aaj hum programming ka ek fundamental concept seekhne wale hain.

**Functions!**

Ek situation imagine karo.

Tumhe 10 students ke marks ka percentage calculate karna hai.

Without functions:

```python
student1_total = 450
student1_percentage = student1_total / 500 * 100

student2_total = 420
student2_percentage = student2_total / 500 * 100

student3_total = 390
student3_percentage = student3_total / 500 * 100
```

Ab socho 500 students ho gaye. 😵

Same logic repeatedly likhna padega.

Problems:

- Code repetition.
- Maintenance difficult.
- Bugs introduce hone ka chance.
- Code readability decrease.
- Changes karna time-consuming.

Solution?

**Write the logic once and reuse it whenever required.**

```python
def calculate_percentage(total, maximum):
    percentage = (total / maximum) * 100
    return percentage


print(calculate_percentage(450, 500))
print(calculate_percentage(420, 500))
print(calculate_percentage(390, 500))
```

Output:

```text
90.0
84.0
78.0
```

Ek function, multiple executions! 🚀

## By the End of This Chapter

You will understand:

- Function kya hota hai.
- Functions ki need aur advantages.
- Built-in aur user-defined functions.
- Function definition and calling.
- Parameters and arguments.
- Return statements.
- Difference between `print()` and `return`.
- Function documentation.
- Local and global variables ka introduction.
- Practical function design.
- Function-based program organisation.

---

# 🧠 2. What Is a Function?

Python mein **Function reusable block of code hota hai jo ek specific task perform karta hai.**

Simple language mein:

Function code ka ek organised block hai jise hum ek naam dete hain aur jab zaroorat ho tab execute kar sakte hain.

Example:

```python
def greet():
    print("Hello, Python!")
```

Yahan humne function define kiya hai.

Lekin abhi function execute nahi hua.

Execute karne ke liye call karna padega:

```python
greet()
```

Output:

```text
Hello, Python!
```

Bas! Ye hai function ka basic concept. 😎

## 2.1 Real-Life Analogy

Imagine karo office mein ek employee ko salary calculate karni hai.

Har baar salary calculate karne ke liye employee ko poora process manually repeat nahi karna padta.

Ek predefined procedure hota hai:

1. Basic salary receive karo.
2. Allowances calculate karo.
3. Deductions subtract karo.
4. Final salary return karo.

Programming mein function bhi similar role play karta hai.

Ek task ke instructions define karo aur zaroorat padne par execute karao.

## 2.2 Why Do We Need Functions?

Functions multiple programming problems solve karte hain.

| Problem | Function-Based Solution |
|---|---|
| Repeated code | Reuse function |
| Difficult maintenance | Centralised logic |
| Large program | Divide into smaller units |
| Poor readability | Meaningful function names |
| Testing difficulty | Test individual functions |
| Code duplication | Common logic reuse |

### Advantages of Functions

1. **Code Reusability:** Same function multiple times use kar sakte hain.
2. **Modularity:** Large program ko smaller components mein divide kar sakte hain.
3. **Readability:** Program easy to understand hota hai.
4. **Maintainability:** Changes ek central location par kar sakte hain.
5. **Testing:** Individual functions independently test ho sakte hain.
6. **Abstraction:** Function ke internal implementation details hide karke interface expose kar sakte hain.

---

# 🏗️ 3. Types of Functions in Python

Python mein functions ko broadly different categories mein understand kar sakte hain.

## 3.1 Built-in Functions

Python language already multiple functions provide karti hai.

Inhe **Built-in Functions** kehte hain.

Examples:

```python
print("Hello")
```

```python
len("Python")
```

```python
max(10, 20, 30)
```

```python
min(10, 20, 30)
```

```python
sum([10, 20, 30])
```

```python
type(100)
```

Output:

```text
30
10
60
<class 'int'>
```

Built-in functions ka use karne ke liye generally manually define karne ki zaroorat nahi hoti.

Some useful built-in functions:

| Function | Purpose |
|---|---|
| `print()` | Output display |
| `input()` | User input |
| `len()` | Length |
| `type()` | Object type |
| `sum()` | Sum of iterable elements |
| `max()` | Maximum value |
| `min()` | Minimum value |
| `sorted()` | Sorted list return |
| `abs()` | Absolute value |
| `round()` | Rounding |
| `range()` | Integer sequence generator |
| `enumerate()` | Index-value iteration |

## 3.2 User-Defined Functions

Programmer khud function create karta hai.

Example:

```python
def welcome():
    print("Welcome to Python Programming")


welcome()
```

Output:

```text
Welcome to Python Programming
```

Yahan `welcome()` user-defined function hai.

## 3.3 Lambda Functions — A Small Preview

Python mein anonymous functions bhi available hain, jinhe `lambda` expressions se create karte hain.

```python
square = lambda x: x * x

print(square(5))
```

Output:

```text
25
```

Lambda functions ko hum advanced function design ke chapter mein detail se explore karenge.

---

# 🧩 4. Function Definition

Python mein function define karne ke liye `def` keyword use hota hai.

Syntax:

```python
def function_name():
    statements
```

Example:

```python
def greet():
    print("Hello!")
    print("Welcome to Python.")
```

Let's break it down:

| Component | Meaning |
|---|---|
| `def` | Function definition keyword |
| `greet` | Function name |
| `()` | Parameter list |
| `:` | Function body starts |
| Indented statements | Function body |

## Important Rules

1. Function name meaningful hona chahiye.
2. Function name Python identifier rules follow kare.
3. Function definition `def` se start hoti hai.
4. Function body indented hoti hai.
5. Function define karne se automatically execute nahi hota.

### Example

```python
def show_message():
    print("Learning Python is fun!")
```

Ye function define hua hai, execute nahi.

Execution:

```python
show_message()
```

---

# 📞 5. Function Calling

Function calling ka meaning hai defined function ko execute karna.

Example:

```python
def greet():
    print("Hello, Aman!")


greet()
```

Output:

```text
Hello, Aman!
```

## 5.1 Calling Multiple Times

```python
def greet():
    print("Hello!")


greet()
greet()
greet()
```

Output:

```text
Hello!
Hello!
Hello!
```

Ek function ko multiple times call kar sakte hain.

## 5.2 Execution Flow

Consider:

```python
def first():
    print("Inside first function")


def second():
    print("Inside second function")


print("Program started")

first()

print("Between functions")

second()

print("Program ended")
```

Output:

```text
Program started
Inside first function
Between functions
Inside second function
Program ended
```

### Execution Flow Samjho

```text
Program Starts
      |
      v
Function Definitions
      |
      v
print("Program started")
      |
      v
Call first()
      |
      v
Execute first()
      |
      v
Return to Caller
      |
      v
Call second()
      |
      v
Execute second()
      |
      v
Return to Caller
      |
      v
Program Ends
```

Important:

Python function definitions execute when control reaches them, creating function objects. Function bodies execute only when called.

---

# 📥 6. Parameters and Arguments

Ab function ko useful banate hain!

Suppose tumhe different students ko greet karna hai.

Without parameters:

```python
def greet():
    print("Hello, Aman!")


greet()
```

Lekin Rahul ko greet karna ho toh?

Function modify karna padega.

Better approach: Parameter use karo.

```python
def greet(name):
    print("Hello,", name)


greet("Aman")
greet("Rahul")
greet("Sneha")
```

Output:

```text
Hello, Aman
Hello, Rahul
Hello, Sneha
```

Beautiful! ❤️

## 6.1 What Is a Parameter?

Function definition mein parentheses ke andar declared variable ko **Parameter** kehte hain.

```python
def greet(name):
    print("Hello,", name)
```

Yahan `name` parameter hai.

## 6.2 What Is an Argument?

Function call ke time parameter ko provide ki gayi actual value ko **Argument** kehte hain.

```python
greet("Aman")
```

Yahan `"Aman"` argument hai.

### Difference

| Parameter | Argument |
|---|---|
| Function definition mein declared | Function call mein passed |
| Variable hota hai | Actual value/object reference |
| Formal parameter | Actual argument |

## 6.3 Multiple Parameters

```python
def add(a, b):
    print(a + b)


add(10, 20)
```

Output:

```text
30
```

Here:

- `a` = parameter
- `b` = parameter
- `10` = argument
- `20` = argument

## 6.4 More Practical Example

```python
def calculate_area(length, width):
    area = length * width
    print("Area:", area)


calculate_area(10, 5)
calculate_area(20, 8)
```

Output:

```text
Area: 50
Area: 160
```

Ek function, multiple inputs, different results! 🚀

---

# 🔄 7. Return Statement

Ab tak humne `print()` use karke output display kiya.

Lekin professional programming mein often function ko result calculate karke caller ko dena hota hai.

Iske liye `return` keyword use hota hai.

Example:

```python
def add(a, b):
    result = a + b
    return result


answer = add(10, 20)

print(answer)
```

Output:

```text
30
```

Yahan function calculated result caller ko return karta hai.

## 7.1 How return Works

```python
def square(number):
    return number * number


result = square(5)

print(result)
```

Execution:

1. `square(5)` call hota hai.
2. `number` ko `5` assign hota hai.
3. `number * number` calculate hota hai.
4. `25` return hota hai.
5. `result` mein `25` store hota hai.

## 7.2 Function Returning Multiple Values

Python multiple values return kar sakta hai.

```python
def calculate(a, b):
    total = a + b
    difference = a - b
    product = a * b

    return total, difference, product


result = calculate(20, 10)

print(result)
```

Output:

```text
(30, 10, 200)
```

Technically Python yahan tuple return karta hai.

Unpacking:

```python
total, difference, product = calculate(20, 10)

print(total)
print(difference)
print(product)
```

Output:

```text
30
10
200
```

## 7.3 Function Without Explicit Return

```python
def greet():
    print("Hello!")


result = greet()

print(result)
```

Output:

```text
Hello!
None
```

Important!

Agar function explicit return statement execute nahi karta, toh Python implicitly `None` return karta hai.

## 7.4 Early Return

`return` function execution immediately terminate kar deta hai.

```python
def check_number(number):

    if number < 0:
        return "Negative number"

    return "Zero or positive"


print(check_number(-5))
print(check_number(10))
```

Output:

```text
Negative number
Zero or positive
```

---

# 🖨️ 8. Difference Between print() and return

Bhai, ye interview aur practical programming dono ke liye bahut important hai! 🔥

Beginners frequently `print()` aur `return` ko same samajh lete hain.

But they are different.

## Using print()

```python
def add(a, b):
    print(a + b)


result = add(10, 20)

print("Result variable:", result)
```

Output:

```text
30
Result variable: None
```

Function ne result display kiya, lekin caller ko return nahi kiya.

## Using return

```python
def add(a, b):
    return a + b


result = add(10, 20)

print("Result variable:", result)
```

Output:

```text
Result variable: 30
```

Now result reusable hai.

## Comparison

| print() | return |
|---|---|
| Output display karta hai | Value caller ko deta hai |
| Function terminate nahi karta by itself | Function execution terminate karta hai |
| Value return nahi karta; returns None | Specified value return karta hai |
| Human-readable output ke liye useful | Reusable computation ke liye useful |

### Engineering Recommendation

Calculations aur reusable business logic ke liye generally `return` use karo.

Presentation layer ya command-line output ke liye `print()` use karo.

Example:

```python
def calculate_total(price, quantity):
    return price * quantity


total = calculate_total(500, 3)

print("Total Amount:", total)
```

Ab same function GUI, API, tests ya command-line application mein reuse ho sakta hai.

---

# 🧮 9. Functions with Different Return Types

Python function different types ki values return kar sakta hai.

## 9.1 Integer Return

```python
def get_age():
    return 20


print(get_age())
```

## 9.2 String Return

```python
def get_name():
    return "Aman"


print(get_name())
```

## 9.3 Boolean Return

```python
def is_even(number):
    return number % 2 == 0


print(is_even(10))
print(is_even(7))
```

Output:

```text
True
False
```

## 9.4 List Return

```python
def get_numbers():
    return [10, 20, 30]


numbers = get_numbers()

print(numbers)
```

## 9.5 Dictionary Return

```python
def get_student():
    return {
        "name": "Aman",
        "roll": 101,
        "branch": "CSE"
    }


student = get_student()

print(student)
```

Function return value ka type automatically Python object ke type par depend karta hai.

---

# 🧱 10. Function Documentation — Docstrings

Professional code sirf execute nahi hona chahiye, understandable bhi hona chahiye.

Suppose kisi ne tumhara function 6 months baad open kiya.

Usse kaise pata chalega function kya karta hai?

Documentation!

Python mein function documentation ke liye **Docstring** use karte hain.

Example:

```python
def calculate_area(length, width):
    """Calculate the area of a rectangle."""
    return length * width
```

Docstring function body ke start mein triple quotes ke andar likhi jaati hai.

Access:

```python
print(calculate_area.__doc__)
```

Output:

```text
Calculate the area of a rectangle.
```

## 10.1 Better Docstring Example

```python
def calculate_percentage(total_marks, maximum_marks):
    """
    Calculate percentage from obtained and maximum marks.

    Args:
        total_marks: Marks obtained by the student.
        maximum_marks: Maximum possible marks.

    Returns:
        Percentage as a float.
    """
    return (total_marks / maximum_marks) * 100
```

Docstrings mein generally explain karna chahiye:

- Function kya karta hai.
- Inputs kya hain.
- Output kya hai.
- Important exceptions ya constraints kya hain.

### Engineering Tip

Meaningful function names + useful docstrings = maintainable code.

---

# 🔍 11. Function Naming and Best Practices

Function naming random nahi honi chahiye.

Bad example:

```python
def x(a, b):
    return a * b
```

Ye technically valid hai, but readability weak hai.

Better:

```python
def calculate_product(price, quantity):
    return price * quantity
```

Python convention ke according function names generally `snake_case` mein likhe jaate hain.

Examples:

```python
calculate_total()
get_student_details()
validate_email()
process_payment()
```

## Best Practices

1. Function name meaningful rakho.
2. Function ideally one clear responsibility perform kare.
3. Unnecessary code duplication avoid karo.
4. Inputs validate karo where required.
5. Return values clearly define karo.
6. Useful docstrings likho.
7. Functions ko testable rakho.
8. Unnecessarily long functions avoid karo.

Remember:

**A function should do one job clearly, rather than trying to do everything.**

---

# 🏢 12. Industry Reality Check — Building a Billing Module

Ab ek practical software engineering scenario! 🚀

**Scenario: Hypothetical E-commerce Billing System**

Imagine karo tum ek shopping application ka billing module develop kar rahe ho.

Application ko:

- Product price calculate karni hai.
- Quantity multiply karni hai.
- Discount apply karna hai.
- Final amount return karna hai.

Without functions:

```python
price1 = 500
quantity1 = 2
total1 = price1 * quantity1

price2 = 1000
quantity2 = 3
total2 = price2 * quantity2
```

Same calculation repeatedly likhni pad rahi hai.

## Step 1 — Design Reusable Functions

```python
def calculate_subtotal(price, quantity):
    return price * quantity


def apply_discount(amount, discount_percentage):
    discount = amount * discount_percentage / 100
    return amount - discount
```

## Step 2 — Use Functions

```python
subtotal = calculate_subtotal(500, 2)

final_amount = apply_discount(subtotal, 10)

print("Subtotal:", subtotal)
print("Final Amount:", final_amount)
```

Output:

```text
Subtotal: 1000
Final Amount: 900.0
```

## Step 3 — Validate Inputs

Production-style code mein invalid inputs handle karna important hai.

```python
def calculate_subtotal(price, quantity):

    if price < 0:
        raise ValueError("Price cannot be negative")

    if quantity < 0:
        raise ValueError("Quantity cannot be negative")

    return price * quantity
```

## Step 4 — Test the Function

```python
def test_calculate_subtotal():

    assert calculate_subtotal(100, 2) == 200
    assert calculate_subtotal(50, 3) == 150
    assert calculate_subtotal(0, 5) == 0

    print("All tests passed!")


test_calculate_subtotal()
```

Output:

```text
All tests passed!
```

## Step 5 — Identify Engineering Risks

Potential issues:

- Negative price accepted.
- Invalid quantity.
- Incorrect discount percentage.
- Floating-point precision issues.
- Duplicate billing calculations.
- Missing error handling.

Financial applications mein decimal arithmetic ke liye Python ka `decimal.Decimal` consider karna chahiye instead of relying blindly on binary floating-point arithmetic.

### Engineering Lessons

- Reusable business logic functions mein rakho.
- Validation separate aur clear rakho.
- Functions ko independently test karo.
- Meaningful names use karo.
- Financial calculations mein appropriate numeric representation choose karo.

**Industry Reality Check complete!** 🫡

---

# 🧪 13. Practical Programming Laboratory

Ab coding practice karte hain! 💻🔥

## Lab 1 — Greeting Function

```python
def greet(name):
    return f"Hello, {name}! Welcome to Python."


message = greet("Aman")

print(message)
```

## Lab 2 — Addition Function

```python
def add(a, b):
    return a + b


print(add(10, 20))
print(add(50, 100))
```

## Lab 3 — Even or Odd

```python
def check_even_odd(number):

    if number % 2 == 0:
        return "Even"

    return "Odd"


print(check_even_odd(10))
print(check_even_odd(7))
```

## Lab 4 — Factorial Function

```python
def factorial(number):

    if number < 0:
        raise ValueError("Factorial is not defined for negative integers")

    result = 1

    for i in range(1, number + 1):
        result *= i

    return result


print(factorial(5))
```

Output:

```text
120
```

## Lab 5 — Largest of Three Numbers

```python
def find_largest(a, b, c):

    if a >= b and a >= c:
        return a

    if b >= a and b >= c:
        return b

    return c


print(find_largest(10, 25, 15))
```

Output:

```text
25
```

## Lab 6 — Student Percentage

```python
def calculate_percentage(marks, maximum_marks):

    if maximum_marks <= 0:
        raise ValueError("Maximum marks must be positive")

    return sum(marks) / maximum_marks * 100


marks = [85, 90, 78, 92, 88]

percentage = calculate_percentage(marks, 500)

print("Percentage:", percentage)
```

Output:

```text
Percentage: 86.6
```

## Lab 7 — Temperature Converter

```python
def celsius_to_fahrenheit(celsius):
    return (celsius * 9 / 5) + 32


def fahrenheit_to_celsius(fahrenheit):
    return (fahrenheit - 32) * 5 / 9


print(celsius_to_fahrenheit(25))
print(fahrenheit_to_celsius(77))
```

Output:

```text
77.0
25.0
```

## Lab 8 — Simple Calculator

```python
def add(a, b):
    return a + b


def subtract(a, b):
    return a - b


def multiply(a, b):
    return a * b


def divide(a, b):

    if b == 0:
        raise ZeroDivisionError("Cannot divide by zero")

    return a / b


print(add(10, 5))
print(subtract(10, 5))
print(multiply(10, 5))
print(divide(10, 5))
```

---

# 🧠 14. Function Execution and Call Stack

Ab thoda computer science perspective! 🔥

Jab function call hota hai, Python execution context manage karta hai.

Example:

```python
def first():
    print("Inside first")
    second()


def second():
    print("Inside second")


first()
```

Output:

```text
Inside first
Inside second
```

Conceptually function calls call stack mein manage hote hain.

```text
       CALL STACK

    ┌───────────────┐
    │ second()      │
    ├───────────────┤
    │ first()       │
    └───────────────┘
          |
          v
       Caller
```

Jab `second()` complete hota hai, control `first()` mein return hota hai.

Jab `first()` complete hota hai, control original caller ko return hota hai.

### Important Concepts

- Function call creates an execution frame.
- Local variables function execution se associated hote hain.
- Return ke baad control caller ko wapas milta hai.
- Nested function calls call stack use karte hain.

Ye concept future mein recursion aur stack-based execution samajhne mein helpful hoga.

---

# 🔬 15. Variables Inside Functions — Introduction

Functions ke andar declared variables ka scope samajhna important hai.

## 15.1 Local Variable

Function ke andar create kiya gaya variable generally local variable hota hai.

```python
def greet():
    message = "Hello Python"
    print(message)


greet()
```

Output:

```text
Hello Python
```

Function ke bahar:

```python
print(message)
```

Output:

```text
NameError
```

Reason: `message` local scope mein defined hai.

## 15.2 Global Variable

Function ke bahar defined variable global scope mein hota hai.

```python
name = "Aman"


def greet():
    print(name)


greet()
```

Output:

```text
Aman
```

Function global variable read kar sakta hai.

## 15.3 Local Variable with Same Name

```python
name = "Aman"


def greet():
    name = "Rahul"
    print("Inside:", name)


greet()

print("Outside:", name)
```

Output:

```text
Inside: Rahul
Outside: Aman
```

Function ke andar local `name` create hua.

Global variable unchanged raha.

## 15.4 global Keyword — Preview

Global variable ko function ke andar reassign karne ke liye `global` keyword use kar sakte hain.

```python
counter = 0


def increment():
    global counter
    counter += 1


increment()

print(counter)
```

Output:

```text
1
```

However, unnecessary global state avoid karna generally better design hota hai.

Functions ko inputs receive karke outputs return karne ke liye design karna often cleaner approach hoti hai.

Scope aur lifetime ko Chapter 15 mein detail se study karenge.

---

# ⚡ 16. Function Complexity and Performance

Function call khud bhi kuch execution overhead introduce karta hai.

Example:

```python
def add(a, b):
    return a + b
```

Function call ka overhead hota hai, lekin function use karne ka main purpose performance optimise karna nahi, balki code organisation, reusability aur maintainability improve karna hai.

### Important Distinction

Agar function ke andar loop hai:

```python
def calculate_sum(numbers):

    total = 0

    for number in numbers:
        total += number

    return total
```

Agar list mein `n` elements hain, toh function ki time complexity O(n) hai.

Function definition ya function call karna automatically algorithm ki complexity change nahi karta.

**Complexity actual operations par depend karti hai.**

---

# 🎓 17. AKTU Examination Preparation

Exam hall preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define a function.
2. Why are functions used in Python?
3. What is a built-in function?
4. What is a user-defined function?
5. Explain the `def` keyword.
6. What is function calling?
7. Differentiate between parameters and arguments.
8. What is the purpose of the return statement?
9. Differentiate between `print()` and `return`.
10. What is a docstring?
11. What is a local variable?
12. What is a global variable?

## Important Long Answer Questions

1. Define functions and explain their advantages.
2. Explain function definition and calling with examples.
3. Explain parameters and arguments with suitable programs.
4. Explain the return statement with examples.
5. Differentiate between built-in and user-defined functions.
6. Explain the difference between `print()` and `return`.
7. Explain local and global variables with examples.
8. Write a Python program using functions to implement a calculator.

## Important Programming Questions

1. Write a function to calculate the sum of two numbers.
2. Write a function to find the factorial of a number.
3. Write a function to check even or odd.
4. Write a function to find the largest of three numbers.
5. Write a function to calculate the area of a rectangle.
6. Write a function to convert Celsius into Fahrenheit.
7. Write a function to calculate student percentage.
8. Write a function to reverse a string.
9. Write a function to check palindrome.
10. Write a function-based calculator.

---

# 🎤 18. Interview Preparation

### Q1. What is a function?

**Answer:** A function is a reusable block of code designed to perform a specific task.

### Q2. Why do we use functions?

**Answer:** Functions improve code reusability, modularity, readability, maintainability and testability.

### Q3. What is the difference between parameters and arguments?

**Answer:** Parameters are variables declared in a function definition. Arguments are actual values or objects supplied during a function call.

### Q4. What is the difference between print() and return?

**Answer:** `print()` displays information, whereas `return` sends a value back to the caller.

### Q5. What happens if a function has no return statement?

**Answer:** It implicitly returns `None` if execution completes without an explicit return value.

### Q6. Can a Python function return multiple values?

**Answer:** Yes. Python can return multiple values through tuple packing.

### Q7. What is a docstring?

**Answer:** A docstring is a string literal used to document a module, class or function.

### Q8. What is a local variable?

**Answer:** A variable defined inside a function whose scope is local to that function, subject to Python's scope rules.

### Q9. Can a function call another function?

**Answer:** Yes. Functions can call other functions.

### Q10. What is a built-in function?

**Answer:** A function provided by Python, such as `len()`, `print()` and `sum()`.

### Q11. What is a user-defined function?

**Answer:** A function created by the programmer using the `def` statement.

### Q12. Does defining a function execute its body?

**Answer:** No. The function body executes when the function is called.

---

# 🧩 19. Knowledge Check — MCQs

**Q1. Which keyword is used to define a function?**

A. `function`  
B. `def`  
C. `define`  
D. `fun`

**Q2. Which statement sends a value back to the caller?**

A. `print`  
B. `input`  
C. `return`  
D. `break`

**Q3. What happens if a function has no explicit return statement?**

A. Returns 0  
B. Returns False  
C. Returns None  
D. Syntax Error

**Q4. What is the actual value passed during a function call called?**

A. Parameter  
B. Argument  
C. Identifier  
D. Operator

**Q5. Which of these is a built-in function?**

A. `calculate_total()`  
B. `greet()`  
C. `len()`  
D. `my_function()`

**Q6. What is the purpose of a docstring?**

A. Execute a loop  
B. Document code  
C. Delete variables  
D. Import modules

**Q7. Which keyword modifies a global variable inside a function?**

A. `local`  
B. `global`  
C. `return`  
D. `static`

**Q8. Does defining a function automatically execute it?**

A. Yes  
B. No  
C. Only if it has print()  
D. Only if it has return

**Q9. What does this function return?**

```python
def add(a, b):
    print(a + b)
```

A. Sum  
B. None  
C. True  
D. Integer 0

**Q10. What is the recommended function naming convention in Python?**

A. PascalCase  
B. snake_case  
C. UPPERCASE  
D. camelCase

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | C |
| Q4 | B |
| Q5 | C |
| Q6 | B |
| Q7 | B |
| Q8 | B |
| Q9 | B |
| Q10 | B |

---

# 🚀 20. Engineering Challenges

Ab thoda independent coding! 😎

In questions ko khud solve karna.

## Challenge 1 — Student Result Calculator

Create a function that:

- Accepts a list of marks.
- Calculates total.
- Calculates average.
- Returns the result.

## Challenge 2 — Password Validator

Create a function that checks:

- Minimum length 8.
- At least one uppercase letter.
- At least one lowercase letter.
- At least one digit.

Return whether the password satisfies all conditions.

Note: Ye learning exercise hai, complete production authentication policy nahi.

## Challenge 3 — Number Statistics

Create a function that accepts a list and returns:

- Minimum value.
- Maximum value.
- Sum.
- Average.

## Challenge 4 — String Analyzer

Create a function that counts:

- Vowels.
- Consonants.
- Digits.
- Spaces.

## Challenge 5 — Calculator Module

Create separate functions for:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Modulus.

Handle division by zero appropriately.

## Challenge 6 — Inventory Calculator

Create a function that accepts product price and quantity and returns total cost.

Add validation for invalid inputs.

---

# 🏁 21. Chapter Mastery Checklist

Before moving to Chapter 14, confirm that you can:

- [ ] Define a Python function.
- [ ] Explain why functions are necessary.
- [ ] Differentiate built-in and user-defined functions.
- [ ] Define functions using `def`.
- [ ] Call functions correctly.
- [ ] Understand parameters and arguments.
- [ ] Use multiple parameters.
- [ ] Use return statements.
- [ ] Differentiate `print()` and `return`.
- [ ] Return different Python data types.
- [ ] Return multiple values.
- [ ] Write function docstrings.
- [ ] Follow function naming conventions.
- [ ] Understand function execution flow.
- [ ] Identify local and global variables.
- [ ] Build small applications using functions.

---

# 🔗 22. References & Further Learning

1. [Python Official Documentation — Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#defining-functions)
2. [Python Official Documentation — Functions](https://docs.python.org/3/library/functions.html)
3. [Python Official Documentation — More on Defining Functions](https://docs.python.org/3/tutorial/controlflow.html#more-on-defining-functions)
4. [Python Official Documentation — Compound Statements](https://docs.python.org/3/reference/compound_stmts.html#function-definitions)

---

# 🎉 Chapter 13 Complete!

Bhaiiiii! 🥳🔥

Aaj tumne Python programming ka ek major milestone complete kiya.

Ab tum sirf statements execute karna nahi seekh rahe. Tum code ko reusable units mein organise karna bhi seekh rahe ho.

Remember:

| Concept | Purpose |
|---|---|
| Function | Reusable code block |
| `def` | Function definition |
| Function call | Function execution |
| Parameter | Input variable |
| Argument | Actual input |
| `return` | Result caller ko dena |
| Docstring | Function documentation |

Aur ek baat hamesha yaad rakhna:

**Good code is not just code that works. Good code is code that can be understood, reused, tested and maintained.** ❤️

## ⏭️ Coming Next: Chapter 14 — Function Arguments and Advanced Function Design

Next chapter mein hum explore karenge:

- Positional arguments.
- Keyword arguments.
- Default arguments.
- Variable-length arguments.
- `*args`.
- `**kwargs`.
- Argument unpacking.
- Function design patterns.
- Mutable default argument pitfalls.

Ab functions ka advanced level unlock hone wala hai! 🔥🐍
