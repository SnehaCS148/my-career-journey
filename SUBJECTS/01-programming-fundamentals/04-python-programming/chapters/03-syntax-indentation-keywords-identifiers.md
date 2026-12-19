<div align="center">

# 🐍 CHAPTER 03
# PYTHON SYNTAX, INDENTATION, KEYWORDS & IDENTIFIERS 💻

### 🧠 Learn the Language Rules. Write Clean Code. Think Like a Python Engineer! 🚀

![Python](https://img.shields.io/badge/Python-Programming-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Module](https://img.shields.io/badge/MODULE-04-9b7ede?style=for-the-badge)
![Chapter](https://img.shields.io/badge/CHAPTER-03-83b9a5?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-Beginner-2563eb?style=for-the-badge)

**Welcome back, Future Engineer!** 💜

*Last chapter, we prepared your development environment. Today, we learn how to speak Python correctly!* 🐍

</div>

---

# 👋 01. LET'S GET STARTED!

Oyeee! 😂

Ek minute, laptop kholo. VS Code open karo. Terminal side mein rehne do.

Aaj hum ek interesting problem solve karenge.

Imagine tum ek software company mein junior Python developer ho. 💼

Team lead tumhe ek simple task deta hai:

> "Write a Python program that calculates the total price of products in a shopping cart."

Tum excited hokar code likhte ho:

```python
total price = 100 + 200
print(total price)
```

Aur Python response deta hai:

```text
SyntaxError: invalid syntax
```

😭😭😭

Tum sochte ho:

"Arre bhai! Calculation toh bilkul correct hai!"

Lekin Python ko problem calculation se nahi hai.

Problem hai **code likhne ke rules** se.

Python mein variable name ke andar space allowed nahi hota.

Correct version:

```python
total_price = 100 + 200
print(total_price)
```

Output:

```text
300
```

Dekha? 😎

Logic same hai. Lekin syntax correct karte hi program execute ho gaya.

### 💡 Aaj ka Core Idea

Programming language bhi human language ki tarah rules follow karti hai.

English mein grammar hoti hai.

Python mein syntax hota hai.

Agar tum Python ke rules follow nahi karoge, interpreter tumhare instructions ko correctly process nahi kar payega.

**So today, we're not just learning syntax. We're learning how to communicate instructions to a computer.** 🧠🔥

---

# 🎯 02. WHAT WILL YOU LEARN?

Chapter complete karne ke baad tum:

- 🐍 Python syntax explain kar paoge.
- 🧱 Statements aur expressions identify kar paoge.
- 📏 Indentation aur code blocks understand kar paoge.
- 🔤 Identifiers create kar paoge.
- 🚫 Invalid variable names identify kar paoge.
- 🔐 Python keywords understand kar paoge.
- 💬 Comments aur documentation likh paoge.
- 🔠 Case sensitivity explain kar paoge.
- 🧩 Literals aur basic tokens identify kar paoge.
- ⚠️ Common syntax errors diagnose kar paoge.
- 🏗️ Clean, readable Python code write kar paoge.

### 🏆 Our Engineering Mission

Hum aisa code likhna seekhenge jo:

1. Python interpreter accept kare.
2. Humans easily understand kar sakein.
3. Maintain karna easy ho.
4. Team development mein readable rahe.
5. Future modifications ke liye manageable ho.

Because professional programming is not just about making code work.

**It's about making code understandable, reliable and maintainable.** 💜

---

# 🧠 PART 01 — UNDERSTANDING PYTHON SYNTAX

## 🐍 1.1 What Is Syntax?

Syntax refers to the set of rules that defines how instructions must be written in a programming language.

Simple language mein:

**Syntax = Programming language ki grammar!** 📚

Jaise English mein:

```text
I am learning Python.
```

Grammatically understandable sentence hai.

Lekin:

```text
Python learning am I.
```

Normal English sentence structure follow nahi karta.

Similarly, Python mein:

```python
print("Hello World")
```

Valid syntax hai.

But:

```python
print("Hello World"
```

Invalid syntax hai because closing parenthesis missing hai.

### 🔍 More Examples

| Valid Python | Invalid Python |
|---|---|
| `x = 10` | `10 = x` |
| `print("Hello")` | `print("Hello"` |
| `total_price = 500` | `total price = 500` |
| `if x > 5:` | `if x > 5` followed by an indented body without the required colon |

### 💡 Remember This!

Python interpreter tumhare intentions read nahi karta.

Tumhare code mein jo instructions hain, interpreter unhi ko process karta hai.

Tum soch rahe ho ki kya likhna tha, usse zyada important hai ki actually kya likha hai. 😂

---

## ⚙️ 1.2 Basic Structure of a Python Program

Let's write a small Python program.

```python
# Student information program

student_name = "Aman"
student_age = 20

print("Student Name:", student_name)
print("Student Age:", student_age)
```

Output:

```text
Student Name: Aman
Student Age: 20
```

Ab program ko observe karo.

| Code Component | Purpose |
|---|---|
| `# Student information program` | Comment |
| `student_name` | Identifier |
| `"Aman"` | String literal |
| `=` | Assignment operator |
| `20` | Integer literal |
| `print()` | Function call |

Ek small program mein hi multiple language elements use ho rahe hain.

Aage hum inhe individually understand karenge.

---

## 🧩 1.3 Python Tokens

Ab ek technical term introduce karte hain.

**Token** is a basic lexical unit recognised during source-code analysis.

Python source code multiple tokens se construct hota hai.

Common token categories:

1. Keywords 🔐
2. Identifiers 🔤
3. Literals 🔢
4. Operators ⚙️
5. Delimiters / Punctuation 📌

Example:

```python
total = price + 50
```

Is statement mein:

| Token | Category |
|---|---|
| `total` | Identifier |
| `=` | Operator |
| `price` | Identifier |
| `+` | Operator |
| `50` | Integer literal |

### 🎨 Visual Understanding

```mermaid
flowchart TD
    A["🐍 Python Source Code"]
    A --> B["Lexical Analysis"]
    B --> C["🔐 Keywords"]
    B --> D["🔤 Identifiers"]
    B --> E["🔢 Literals"]
    B --> F["⚙️ Operators"]
    B --> G["📌 Delimiters"]
    C --> H["Python Program Structure"]
    D --> H
    E --> H
    F --> H
    G --> H
```

### 🧠 Why Are Tokens Important?

Programming language implementation mein lexical analysis source code ko meaningful tokens mein organise karta hai.

Ye compiler/interpreter pipeline ka important part hai.

Later, jab hum compiler design padhenge, lexical analysis ka deeper implementation explore karenge.

For now, bas itna yaad rakho:

**Tokens are the building blocks of Python source code.** 🧱

---

# 🧱 PART 02 — PYTHON STATEMENTS AND EXPRESSIONS

## 📌 2.1 What Is a Statement?

A statement is an instruction that Python can execute.

Example:

```python
name = "Aman"
```

Ye assignment statement hai.

Another example:

```python
print("Hello")
```

Ye expression statement hai because function call expression ko statement ke roop mein use kiya gaya hai.

### Common Python Statements

| Statement | Purpose |
|---|---|
| Assignment | Assigns values |
| `if` | Conditional execution |
| `for` | Iteration |
| `while` | Repeated execution |
| `def` | Function definition |
| `class` | Class definition |
| `return` | Returns a value from a function |
| `import` | Imports modules |
| `pass` | Does nothing; acts as a placeholder |

Example:

```python
age = 20
print(age)
```

Dono lines executable statements hain.

---

## ⚡ 2.2 What Is an Expression?

An expression is a combination of values, names, operators and function calls that Python evaluates to produce a value.

Example:

```python
10 + 20
```

Result:

```text
30
```

Another example:

```python
price * quantity
```

Agar:

```python
price = 100
quantity = 5
```

Then:

```python
price * quantity
```

Evaluates to:

```text
500
```

### 🔥 Statement vs Expression

| Statement | Expression |
|---|---|
| Represents an instruction | Produces a value |
| Can contain expressions | Can be part of statements |
| Example: `x = 10` | Example: `10 + 20` |

Consider:

```python
result = 10 + 20
```

Yahan:

- `result = 10 + 20` → Assignment statement.
- `10 + 20` → Expression.

### 💡 Engineering Connection

Large applications mein expressions calculations perform karte hain, while statements control program operations.

Ye distinction code reading, debugging aur compiler understanding mein useful hai.

---

## 📏 2.3 Python Does Not Require Semicolons After Every Statement

C aur Java jaise languages mein statements commonly semicolon se terminate hote hain.

Example in C:

```c
int age = 20;
printf("%d", age);
```

Python mein:

```python
age = 20
print(age)
```

Normal Python code mein newline statement separator ka kaam karti hai.

Semicolon technically multiple simple statements ko ek physical line par separate karne ke liye allowed hai:

```python
x = 10; y = 20
```

Lekin professional Python code mein generally separate lines prefer ki jaati hain.

```python
x = 10
y = 20
```

**Readable code wins!** 💜

---

# 📏 PART 03 — INDENTATION: PYTHON'S MOST IMPORTANT VISUAL RULE

Ab aa gaya chapter ka superstar! 😂🔥

# 📏 INDENTATION!

Agar tum C, C++ ya Java se Python mein aaye ho, toh indentation ko seriously samajhna.

Python mein indentation sirf decoration nahi hai.

**Indentation defines code blocks.**

## 🧠 3.1 What Is Indentation?

Indentation means spaces or tabs placed at the beginning of a line to define its structural level.

Example:

```python
if True:
    print("Inside the block")

print("Outside the block")
```

Observe:

```python
if True:
    print("Inside the block")
```

`print()` statement indented hai.

Isliye woh `if` block ka part hai.

But:

```python
print("Outside the block")
```

Unindented hai.

Therefore, it is outside the `if` block.

### 🎨 Visualisation

```text
if True:                         ← Block begins
│
├──     print("Inside")          ← Inside the block
│
└── print("Outside")             ← Outside the block
```

### 💡 Important Rule

Python conventionally four spaces per indentation level use karta hai.

Example:

```python
if True:
    print("Level 1")

    if True:
        print("Level 2")
```

Yahan:

- First `print()` → 4 spaces.
- Second `print()` → 8 spaces.

---

## 🔍 3.2 Why Does Python Use Indentation?

Let's compare Python with C.

### C Language

```c
if (age >= 18) {
    printf("Eligible");
}
```

C mein braces `{}` block define karte hain.

### Python

```python
if age >= 18:
    print("Eligible")
```

Python mein colon ke baad indented suite block define karti hai.

Python indentation ko structural meaning deta hai.

Isse code visually organised aur readable hota hai.

### ⚖️ Comparison

| C / C++ | Python |
|---|---|
| Uses `{}` for blocks | Uses indentation |
| Semicolons commonly terminate statements | Newlines commonly separate statements |
| Braces determine block boundaries | Indentation determines block boundaries |

---

## 🚨 3.3 IndentationError

Let's intentionally write incorrect code.

```python
if True:
print("Hello")
```

Output:

```text
IndentationError: expected an indented block
```

Reason?

Python expected an indented statement after the `if` condition.

Correct version:

```python
if True:
    print("Hello")
```

### Another Example

```python
if True:
    print("Hello")
        print("World")
```

Possible output:

```text
IndentationError: unexpected indent
```

Reason?

Second statement ki indentation current block structure ke according valid nahi hai.

Correct:

```python
if True:
    print("Hello")
    print("World")
```

### 😂 Developer Moment

Tum code likhte ho:

```python
if marks >= 40:
print("Pass")
```

Python:

```text
IndentationError
```

Tum:

"Arre yaar, ek space hi toh kam hai!" 😭

Python:

"Rules are rules." 🗿

---

## 📌 3.4 Spaces vs Tabs

Python indentation spaces ya tabs se represent ho sakti hai.

However, Python style convention recommends using spaces.

**PEP 8 recommends four spaces per indentation level.**

Avoid mixing tabs and spaces inconsistently.

Example of recommended formatting:

```python
def calculate_total():
    price = 100
    quantity = 5

    total = price * quantity

    return total
```

### ⚠️ TabError

Inconsistent use of tabs and spaces can produce:

```text
TabError: inconsistent use of tabs and spaces in indentation
```

Modern editors indentation settings provide karte hain.

VS Code mein:

- Indentation settings inspect karo.
- Spaces prefer karo.
- Four-space indentation configure karo.

### 🏢 Industry Insight

Team projects mein inconsistent indentation code reviews ko difficult bana sakti hai.

Consistent formatting helps:

- Code readability.
- Collaboration.
- Maintenance.
- Diff inspection.
- Automated formatting.

---

## 🧱 3.5 Nested Indentation

Nested blocks tab create hote hain jab ek block ke andar another block present ho.

Example:

```python
age = 20
has_id = True

if age >= 18:
    if has_id:
        print("Entry allowed")
    else:
        print("ID required")
else:
    print("Not eligible")
```

### Indentation Levels

```text
Level 0:
age = 20

Level 0:
if age >= 18:

    Level 1:
    if has_id:

        Level 2:
        print("Entry allowed")

    Level 1:
    else:

        Level 2:
        print("ID required")

Level 0:
else:
```

### 🧠 Understand the Structure

- Outer `if` checks age.
- Inner `if` checks identification.
- Inner `else` handles missing identification.
- Outer `else` handles age ineligibility.

### Practice Question

Agar `age = 16` hai aur `has_id = True`, kaunsa output aayega?

Khud predict karo! 😎

---

## 🧩 3.6 The pass Statement

Kabhi-kabhi tum block structure create karna chahte ho, lekin implementation abhi ready nahi hoti.

Python empty compound statement suite allow nahi karta.

Is situation mein `pass` useful hai.

Example:

```python
if True:
    pass
```

`pass` is a null operation.

It does nothing when executed.

### Practical Example

```python
def process_payment():
    pass
```

Tum function structure create kar sakte ho aur implementation baad mein add kar sakte ho.

### ⚠️ Important

`pass` ka matlab program execution stop karna nahi hai.

It simply does nothing.

Compare:

| Keyword | Purpose |
|---|---|
| `pass` | Does nothing |
| `break` | Terminates the nearest loop |
| `continue` | Skips to the next loop iteration |
| `return` | Exits a function |

Inka detailed behaviour later relevant chapters mein explore karenge.

---

# 🔤 PART 04 — IDENTIFIERS: NAMING THINGS IN PYTHON

Ab ek interesting question.

Tumhare program mein variables, functions aur classes ke names kaise decide hote hain?

Example:

```python
student_name = "Aman"
student_age = 20
```

Yahan `student_name` aur `student_age` identifiers hain.

## 🔤 4.1 What Is an Identifier?

An identifier is a name used to identify a program element such as a variable, function, class or module.

Examples:

```python
name = "Aman"

def calculate_total():
    pass

class Student:
    pass
```

| Identifier | Represents |
|---|---|
| `name` | Variable |
| `calculate_total` | Function |
| `Student` | Class |

Identifiers help programmers refer to different elements in a program.

---

## 📏 4.2 Rules for Naming Identifiers

Python identifiers must follow specific rules.

### Rule 1️⃣ — Must Start with a Letter or Underscore

Valid:

```python
name = "Aman"
_age = 20
student1 = "Rahul"
```

Invalid:

```python
1student = "Aman"
```

Reason?

Identifier cannot start with a digit.

### Rule 2️⃣ — Can Contain Letters, Digits and Underscores

Valid:

```python
student_name = "Aman"
student1 = "Rahul"
total_marks = 450
```

Invalid:

```python
student-name = "Aman"
student@name = "Aman"
student name = "Aman"
```

Hyphens, spaces and `@` cannot be used in ordinary Python identifiers.

### Rule 3️⃣ — Cannot Be a Reserved Keyword

Invalid:

```python
if = 10
class = "Python"
return = 20
```

Reason?

`if`, `class` and `return` are Python keywords.

### Rule 4️⃣ — Identifiers Are Case-Sensitive

```python
name = "Aman"
Name = "Rahul"
NAME = "Sneha"
```

These are three different identifiers.

Output:

```python
print(name)
print(Name)
print(NAME)
```

```text
Aman
Rahul
Sneha
```

### 🧠 Quick Summary

| Identifier | Valid? | Reason |
|---|---|---|
| `student` | ✅ | Valid name |
| `_student` | ✅ | Starts with underscore |
| `student1` | ✅ | Contains digit |
| `1student` | ❌ | Starts with digit |
| `student_name` | ✅ | Contains underscore |
| `student-name` | ❌ | Hyphen not allowed |
| `class` | ❌ | Reserved keyword |
| `StudentName` | ✅ | Valid identifier |

---

## 🏷️ 4.3 Naming Conventions

Ab ek professional-level concept.

Technically valid identifier aur good identifier same cheez nahi hain.

Example:

```python
x = 450
```

Valid hai.

Lekin agar `x` student ke marks represent karta hai, toh:

```python
student_marks = 450
```

More understandable hai.

### Common Python Naming Conventions

| Element | Convention | Example |
|---|---|---|
| Variables | snake_case | `student_name` |
| Functions | snake_case | `calculate_total()` |
| Classes | PascalCase | `StudentRecord` |
| Constants | UPPER_SNAKE_CASE | `MAX_LIMIT` |
| Internal implementation names | Leading underscore | `_internal_value` |

### 🏗️ Professional Example

```python
MAX_ATTEMPTS = 3

student_name = "Aman"
student_marks = 450


def calculate_percentage():
    pass


class StudentRecord:
    pass
```

### 💡 Why Does Naming Matter?

Imagine tum ek company mein 50,000 lines ka Python code maintain kar rahe ho.

Ek developer ne variables name kiye:

```python
a = 100
b = 200
c = a + b
```

Another developer wrote:

```python
product_price = 100
delivery_charge = 200
total_amount = product_price + delivery_charge
```

Second version ko samajhne ke liye less mental effort chahiye.

**Good naming reduces the cognitive load of understanding code.** 🧠

---

## 🔒 4.4 Underscore in Identifiers

Python mein underscore `_` multiple conventions mein use hota hai.

Let's understand the important ones.

### 1. Single Leading Underscore

```python
_internal_value = 100
```

Conventionally indicates that a name is intended for internal use.

It does not make the name truly private.

### 2. Double Leading Underscore in Classes

```python
class Student:
    def __init__(self):
        self.__marks = 450
```

Double leading underscore triggers name mangling in class contexts.

It is not absolute privacy.

### 3. Double Leading and Trailing Underscores

```python
class Student:
    def __init__(self):
        self.name = "Aman"

    def __str__(self):
        return self.name
```

Names such as `__init__` and `__str__` are special method names, often called dunder methods.

### 4. Single Underscore in Interactive Contexts

The interactive interpreter commonly uses `_` to refer to the most recent result.

Example:

```python
>>> 10 + 20
30
>>> _ + 5
35
```

This behaviour is associated with the standard interactive interpreter.

---

# 🔐 PART 05 — PYTHON KEYWORDS

Ab milo Python ke reserved words se! 😂

## 🔑 5.1 What Are Keywords?

Keywords are reserved words that have predefined meanings in Python's syntax.

They cannot be used as ordinary identifiers.

Examples:

```python
if
else
for
while
class
def
return
import
```

Agar tum try karoge:

```python
if = 10
```

Python syntax error produce karega.

Reason?

`if` already has a predefined syntactic meaning.

### 🧠 Why Do Keywords Exist?

Imagine programming language mein `if` ka predefined meaning hi na ho.

Toh conditional execution ka syntax define kaise karoge?

Keywords programming language ke grammatical structure ko establish karne mein help karte hain.

---

## 📚 5.2 Important Python Keywords

Python keywords ko categories mein samajhna easier hai.

> ⚠️ Keyword availability Python version ke according change ho sakti hai. Neeche common Python 3 keyword categories explain ki gayi hain.

### 🔀 Conditional Keywords

| Keyword | Purpose |
|---|---|
| `if` | Executes a conditional block |
| `elif` | Checks another condition |
| `else` | Executes an alternative block |

Example:

```python
marks = 75

if marks >= 90:
    print("Excellent")
elif marks >= 40:
    print("Pass")
else:
    print("Fail")
```

### 🔁 Loop Keywords

| Keyword | Purpose |
|---|---|
| `for` | Iterates over an iterable |
| `while` | Repeats while a condition is true |
| `break` | Exits a loop |
| `continue` | Skips the current iteration |
| `pass` | Does nothing |

### 🧩 Function Keywords

| Keyword | Purpose |
|---|---|
| `def` | Defines a function |
| `return` | Returns a value |
| `lambda` | Creates an anonymous function |
| `yield` | Produces a generator value |

### 🏗️ Object-Oriented Keywords

| Keyword | Purpose |
|---|---|
| `class` | Defines a class |
| `self` | Not a keyword; conventional instance parameter name |
| `super` | Built-in function, not a keyword |
| `is` | Identity comparison |
| `in` | Membership test |

**Important:** `self` and `super` are not Python keywords.

Don't confuse commonly used names with reserved words.

### 🔐 Logical and Comparison-Related Keywords

| Keyword | Purpose |
|---|---|
| `and` | Logical AND |
| `or` | Logical OR |
| `not` | Logical NOT |
| `is` | Identity comparison |
| `in` | Membership test |

### 📦 Module-Related Keywords

| Keyword | Purpose |
|---|---|
| `import` | Imports a module |
| `from` | Imports selected module components |
| `as` | Defines an alias |

### ⚠️ Exception Handling Keywords

| Keyword | Purpose |
|---|---|
| `try` | Starts exception-handling structure |
| `except` | Handles exceptions |
| `finally` | Executes cleanup code |
| `raise` | Raises an exception |
| `assert` | Performs a debugging assertion |

### 🔧 Other Important Keywords

| Keyword | Purpose |
|---|---|
| `True` | Boolean true value |
| `False` | Boolean false value |
| `None` | Represents absence of a value |
| `global` | Refers to a global variable |
| `nonlocal` | Refers to a variable in an enclosing scope |
| `del` | Deletes a reference or item |
| `with` | Uses a context manager |
| `async` | Defines asynchronous constructs |
| `await` | Awaits an asynchronous operation |

---

## 🔍 5.3 How to Find Python Keywords Programmatically

Ab ek developer trick! 😎

Python ka `keyword` module keywords inspect karne ke liye useful hai.

Example:

```python
import keyword

print(keyword.kwlist)
```

This displays the hard keywords recognised by the running Python version.

### Check Whether a Name Is a Keyword

```python
import keyword

print(keyword.iskeyword("if"))
print(keyword.iskeyword("student"))
```

Output:

```text
True
False
```

### Check Soft Keywords

Modern Python mein some words context-dependent syntactic meaning rakhte hain.

Inhe **soft keywords** kehte hain.

Example:

```python
import keyword

print(keyword.softkwlist)
```

Soft keywords ka exact set Python version ke according change ho sakta hai.

Examples include:

- `match`
- `case`
- `_` in the relevant pattern-matching context
- `type` in the relevant type-statement context in modern Python

### 🔥 Hard Keyword vs Soft Keyword

| Hard Keyword | Soft Keyword |
|---|---|
| Reserved throughout relevant Python syntax contexts | Reserved only in specific syntactic contexts |
| Cannot be used as an ordinary identifier | Can be used as an identifier outside its special context |
| Example: `if` | Example: `match` |

### 💡 Practical Insight

Python versions ke across keyword lists change ho sakti hain.

Isliye online copied keyword lists par blindly depend mat karna.

Use:

```python
keyword.kwlist
```

Aur:

```python
keyword.softkwlist
```

**Let the interpreter tell you which keywords belong to your installed Python version.** 🐍

---

# 💬 PART 06 — COMMENTS IN PYTHON

Chalo ab ek aisi cheez seekhte hain jo tumhare future teammates tumhe thank you bolne par majboor kar degi. 😂

**Comments!**

## 💬 6.1 What Is a Comment?

A comment is explanatory text in source code that is not executed as a Python statement.

Example:

```python
# Calculate the total price

price = 100
quantity = 5

total = price * quantity

print(total)
```

Python `#` ke baad same physical line par remaining text ko comment ke roop mein treat karta hai, except where `#` occurs inside a string literal.

### 🎯 Why Use Comments?

- Code explain karne ke liye.
- Complex logic ka purpose clarify karne ke liye.
- Important assumptions document karne ke liye.
- Future maintenance easier banane ke liye.

---

## 📝 6.2 Single-Line Comments

Python mein `#` single-line comment introduce karta hai.

Example:

```python
# Student marks

marks = 450
```

Another example:

```python
age = 20  # Student age
```

Both are valid.

---

## 📚 6.3 Multi-Line Comments

Python mein dedicated multi-line comment syntax nahi hai.

Multiple single-line comments use kar sakte ho:

```python
# This program calculates
# the total price of products
# in a shopping cart

price = 100
quantity = 5
```

Ye common and clear approach hai.

### What About Triple Quotes?

Example:

```python
"""
This is a string literal
written across multiple lines.
"""
```

Technically, ye string literal hai—not a dedicated comment syntax.

Triple-quoted strings functions, classes aur modules ke beginning mein use hon toh docstrings ho sakte hain.

---

## 📖 6.4 What Is a Docstring?

A docstring is a string literal used to document a module, class or function.

Example:

```python
def calculate_total(price, quantity):
    """
    Calculate the total price.

    Args:
        price: Price of one product.
        quantity: Number of products.

    Returns:
        Total product price.
    """
    return price * quantity
```

Docstring ko access kar sakte ho:

```python
print(calculate_total.__doc__)
```

### 💡 Comments vs Docstrings

| Comments | Docstrings |
|---|---|
| Explain source code | Document modules, classes and functions |
| Begin with `#` | Usually written using string literals |
| Not attached as documentation metadata | Available through `__doc__` when recognised as a docstring |

### 🏢 Industry Insight

Professional codebases mein comments ka purpose code ko explain karna hai.

Bad comment:

```python
# Add 10 to x
x = x + 10
```

Good comment:

```python
# Apply the fixed processing fee before calculating the final amount.
total_amount = total_amount + processing_fee
```

Lekin ek rule yaad rakhna:

**Comments should explain why something is done, especially when the reason is not obvious.**

Code already kya kar raha hai, woh har line mein repeat mat karo. 💜

---

# 🔠 PART 07 — CASE SENSITIVITY IN PYTHON

Ek chhota sa concept, lekin beginners frequently mistake karte hain.

## 🔤 7.1 What Is Case Sensitivity?

Python is case-sensitive.

It means uppercase and lowercase letters are treated differently in identifiers.

Example:

```python
name = "Aman"
Name = "Rahul"

print(name)
print(Name)
```

Output:

```text
Aman
Rahul
```

Dono different identifiers hain.

### ❌ Common Mistake

```python
student_name = "Aman"

print(Student_Name)
```

Possible output:

```text
NameError
```

Reason?

`student_name` aur `Student_Name` different names hain.

### 🔍 Case Sensitivity Also Applies to Keywords

Correct:

```python
if True:
    print("Correct")
```

Incorrect:

```python
IF True:
    print("Incorrect")
```

`IF` is not the Python keyword `if`.

Similarly:

```python
true
```

and:

```python
True
```

Same nahi hain.

### 🧠 Remember

| Correct | Incorrect as Python keyword |
|---|---|
| `True` | `true` |
| `False` | `false` |
| `None` | `none` |
| `if` | `IF` |
| `while` | `WHILE` |

---

# 🔢 PART 08 — LITERALS IN PYTHON

Ab ek aur important token category.

## 🔢 8.1 What Is a Literal?

A literal is a notation used to represent a fixed value directly in source code.

Example:

```python
age = 20
```

Here `20` is an integer literal.

```python
name = "Aman"
```

Here `"Aman"` is a string literal.

### Common Literal Types

| Literal Type | Example |
|---|---|
| Integer | `100` |
| Floating-point | `10.5` |
| Complex | `2 + 3j` |
| String | `"Python"` |
| Boolean | `True` |
| None | `None` |
| List | `[10, 20, 30]` |
| Tuple | `(10, 20, 30)` |
| Dictionary | `{"name": "Aman"}` |
| Set | `{10, 20, 30}` |

### Example Program

```python
student_name = "Aman"
student_age = 20
student_marks = 89.5
is_passed = True
student_address = None

print(student_name)
print(student_age)
print(student_marks)
print(is_passed)
print(student_address)
```

### 💡 Why Learn Literals Now?

Aage hum variables aur data types detail mein padhenge.

Lekin syntax samajhne ke liye ye identify karna important hai ki source code mein actual values kaise represent hoti hain.

---

# 📐 PART 09 — LINE STRUCTURE AND CONTINUATION

Python statements generally newline-separated hote hain.

But kabhi-kabhi long expressions ko multiple physical lines par format karna useful hota hai.

## ➡️ 9.1 Explicit Line Continuation

Backslash `\` use karke statement ko next physical line par continue kar sakte ho.

Example:

```python
total = 100 + 200 + \
        300 + 400

print(total)
```

Output:

```text
1000
```

However, backslash-based continuation carefully use karni chahiye.

---

## 🧩 9.2 Implicit Line Continuation

Parentheses, brackets aur braces ke andar expressions automatically multiple lines mein continue ho sakte hain.

Example:

```python
total = (
    100
    + 200
    + 300
    + 400
)

print(total)
```

Another example:

```python
student_names = [
    "Aman",
    "Rahul",
    "Sneha",
    "Priya"
]
```

Another:

```python
student = {
    "name": "Aman",
    "age": 20,
    "course": "CSE"
}
```

### 💡 Professional Recommendation

Long expressions ke liye implicit continuation generally cleaner aur easier to maintain hoti hai.

---

# ⚠️ PART 10 — UNDERSTANDING PYTHON ERRORS

Ab debugging ka foundation build karte hain.

Programming mein errors normal hain.

Even experienced engineers mistakes karte hain.

Difference bas itna hai ki experienced engineers errors ko systematically investigate karte hain. 😎

## 🚨 10.1 SyntaxError

SyntaxError occurs when Python encounters source code that violates the language's syntax rules.

Example:

```python
print("Hello"
```

Output:

```text
SyntaxError: '(' was never closed
```

Reason:

Closing parenthesis missing hai.

---

## 📏 10.2 IndentationError

IndentationError is a specialised kind of SyntaxError associated with invalid indentation.

Example:

```python
if True:
print("Hello")
```

Python expected an indented block.

---

## 🔍 10.3 NameError

NameError occurs when a name cannot be found in the relevant scope.

Example:

```python
print(student_name)
```

Agar `student_name` defined nahi hai, toh Python NameError raise karega.

---

## ⚙️ 10.4 Runtime Errors

Runtime errors occur during program execution.

Example:

```python
result = 10 / 0
```

Output:

```text
ZeroDivisionError
```

Syntax valid tha.

Lekin execution ke time illegal arithmetic operation perform hua.

---

## 🧠 10.5 Logical Errors

Logical errors occur when a program executes but produces an incorrect result because the implemented logic is wrong.

Example:

```python
length = 10
width = 5

area = length + width

print(area)
```

Output:

```text
15
```

Program execute ho gaya.

No syntax error.

No runtime exception.

Lekin rectangle area ka formula:

```text
length × width
```

hota hai, addition nahi.

Correct:

```python
area = length * width
```

### 🔥 Comparison

| Error | Meaning |
|---|---|
| SyntaxError | Language syntax violated |
| IndentationError | Invalid indentation |
| NameError | Name not found |
| Runtime Error | Failure during execution |
| Logical Error | Program produces incorrect result |

### 🏢 Engineering Insight

Error category identify karna debugging ka first step hai.

Randomly code modify karne ke bajaye:

1. Error message read karo.
2. Relevant line inspect karo.
3. Expected behaviour understand karo.
4. Actual behaviour reproduce karo.
5. Root cause identify karo.
6. Fix apply karo.
7. Test again.

**Debugging is a process of investigation, not guessing.** 🔍

---

# 🏗️ PART 11 — CLEAN CODE AND PEP 8

Ab ek professional engineering habit develop karte hain.

Python code technically execute ho sakta hai, even when it is poorly formatted.

Lekin readable code maintain karna difficult ho jata hai.

This is where PEP 8 becomes important.

## 📚 11.1 What Is PEP 8?

PEP stands for Python Enhancement Proposal.

PEP 8 is the official Python style guide.

It provides conventions for writing readable and consistent Python code.

Official reference:

https://peps.python.org/pep-0008/

### Common PEP 8 Practices

| Practice | Recommendation |
|---|---|
| Indentation | Four spaces |
| Variable names | `snake_case` |
| Function names | `snake_case` |
| Class names | `PascalCase` |
| Constants | `UPPER_SNAKE_CASE` |
| Line length | Generally 79 characters for code |
| Blank lines | Separate logical sections appropriately |

### Example: Poorly Styled Code

```python
def CalculateTotal(price,quantity):
 total=price*quantity
 return total
```

### Improved Version

```python
def calculate_total(price, quantity):
    total = price * quantity
    return total
```

Both versions may work.

But the second version is more consistent and readable.

### 💡 Important

PEP 8 is a style guide.

It does not mean every deviation automatically makes a program syntactically invalid.

**Syntax determines whether Python can parse your code. Style determines how consistently and clearly humans can work with it.**

---

# 🏢 PART 12 — INDUSTRY REALITY CHECK

## 🔥 Engineering Simulation: THE MYSTERY OF THE MISSING INDENTATION

Imagine tum ek software team mein ho.

Team ek student-management application develop kar rahi hai.

Tumhe attendance verification ka task assign hota hai.

Requirement:

> Students with attendance of at least 75% should be marked eligible.

Tum implementation likhte ho:

```python
attendance = 82

if attendance >= 75:
print("Eligible")

print("Attendance verification complete")
```

Program fail ho jaata hai.

Team test report:

```text
❌ Syntax validation failed
```

> ⚠️ This is a hypothetical engineering simulation, not a documented incident from a specific company.

### 🔍 STEP 1 — Understand the Requirement

Expected behaviour:

- Attendance >= 75 → Eligible.
- Attendance < 75 → Not eligible.

### 🧠 STEP 2 — Identify the Failure

Error:

```text
IndentationError
```

Problem `if` statement ke body mein hai.

Python requires an indented suite.

### 🏗️ STEP 3 — Correct the Implementation

```python
attendance = 82

if attendance >= 75:
    print("Eligible")

print("Attendance verification complete")
```

### 🧪 STEP 4 — Test the Solution

Test Case 1:

```python
attendance = 82
```

Expected:

```text
Eligible
Attendance verification complete
```

Test Case 2:

```python
attendance = 60
```

Expected:

```text
Attendance verification complete
```

### ⚠️ WAIT! THERE IS ANOTHER PROBLEM!

Requirement says students below 75% should be marked ineligible.

Current code doesn't print that status.

So we need another branch:

```python
attendance = 60

if attendance >= 75:
    print("Eligible")
else:
    print("Not eligible")

print("Attendance verification complete")
```

Now both cases are handled.

### ⚖️ STEP 5 — Engineering Review

| Review Point | Result |
|---|---|
| Syntax valid | ✅ |
| Indentation correct | ✅ |
| Eligible case handled | ✅ |
| Ineligible case handled | ✅ |
| Completion message displayed | ✅ |

### 💡 What Did We Learn?

First, syntax correctness is necessary.

Second, syntax correctness alone does not guarantee that business requirements are satisfied.

Third, testing multiple cases helps identify missing behaviour.

**A program must be syntactically valid, logically correct and aligned with its requirements.** 🚀

---

# 🧪 PART 13 — PRACTICAL LABORATORY

Enough theory, mere sher! 😂🔥

Ab keyboard tumhare haath mein.

## 🧪 LAB 01 — IDENTIFY THE TOKENS

Given:

```python
student_name = "Aman"
student_marks = 450

print(student_name)
```

Identify:

- Keywords.
- Identifiers.
- Operators.
- Literals.
- Function calls.

Write your answer in your notes.

---

## 🧪 LAB 02 — FIX THE SYNTAX ERRORS

Correct the following programs.

### Problem A

```python
student name = "Aman"
print(student name)
```

### Problem B

```python
if True
    print("Hello")
```

### Problem C

```python
if True:
print("Python")
```

### Problem D

```python
class = "CSE"
print(class)
```

### Problem E

```python
age = 20

if age >= 18:
    print("Adult")
        print("Eligible")
```

**Challenge:** Har error ka reason bhi explain karna. Sirf corrected code submit karna enough nahi hai.

---

## 🧪 LAB 03 — IDENTIFIER VALIDATION

For each identifier, decide whether it is valid.

| Identifier | Your Answer |
|---|---|
| `student_name` | ? |
| `2student` | ? |
| `_total` | ? |
| `total-price` | ? |
| `class` | ? |
| `StudentAge` | ? |
| `student123` | ? |
| `student name` | ? |

Then verify your understanding using Python.

---

## 🧪 LAB 04 — EXPLORE PYTHON KEYWORDS

Create a file:

```text
keyword_explorer.py
```

Write:

```python
import keyword

print("Python Keywords:")

for word in keyword.kwlist:
    print(word)

print("Is 'if' a keyword?")
print(keyword.iskeyword("if"))

print("Is 'student' a keyword?")
print(keyword.iskeyword("student"))

print("Soft Keywords:")
print(keyword.softkwlist)
```

Run the program.

Observe how Python identifies keywords.

---

## 🧪 LAB 05 — INDENTATION PRACTICE

Create a program that checks whether a person is eligible to vote.

Requirements:

- Store age in a variable.
- If age is 18 or above, display eligible.
- Otherwise, display not eligible.
- Display a completion message outside the conditional block.

Write the program using correct indentation.

---

## 🧪 LAB 06 — COMMENT AND DOCSTRING PRACTICE

Create:

```python
def calculate_percentage(obtained_marks, total_marks):
    """
    Calculate percentage from obtained and total marks.
    """
    percentage = (obtained_marks / total_marks) * 100
    return percentage
```

Add appropriate comments where they genuinely improve understanding.

Execute:

```python
print(calculate_percentage(450, 500))
```

Expected:

```text
90.0
```

---

# 🎯 PART 14 — AKTU EXAMINATION PREPARATION

Now let's prepare for university examinations! 📚💜

## 📝 Important Short-Answer Questions

### Q1. Define Python syntax.

Python syntax is the set of grammatical rules that determines how Python instructions must be written to form valid programs.

### Q2. What is indentation?

Indentation is the use of leading spaces or tabs to define code-block structure in Python.

### Q3. What is an identifier?

An identifier is a name used to identify program elements such as variables, functions, classes and modules.

### Q4. What are Python keywords?

Keywords are reserved words with predefined syntactic meanings in Python.

### Q5. What is a comment?

A comment is explanatory text in source code that is not executed as a Python statement.

### Q6. Is Python case-sensitive?

Yes. Python treats uppercase and lowercase identifiers as different names.

### Q7. What is the purpose of pass?

`pass` is a null statement that performs no operation and can be used as a placeholder where a statement is syntactically required.

---

## 📖 Important Long-Answer Questions

1. Explain Python syntax with suitable examples.
2. Explain indentation in Python. Why is it important?
3. Define identifiers and explain the rules for naming identifiers.
4. What are Python keywords? Explain their categories with examples.
5. Explain comments and docstrings in Python.
6. Differentiate between statements and expressions.
7. Explain the different types of errors encountered in Python programming.
8. Explain Python naming conventions and PEP 8.

### 🎯 AKTU Answer-Writing Strategy

For a question on identifiers:

1. Start with a precise definition.
2. Explain naming rules.
3. Provide valid and invalid examples.
4. Explain case sensitivity.
5. Add a small code example.

For a question on indentation:

1. Define indentation.
2. Explain block structure.
3. Compare with braces in C/C++.
4. Explain four-space convention.
5. Show an incorrect example.
6. Show the corrected program.

**Structured answers make technical concepts easier to evaluate.** 💯

---

# 🧠 PART 15 — GATE & TECHNICAL INTERVIEW PREPARATION

Let's move beyond definitions.

### Q1. Why does Python use indentation?

Python uses indentation to define code blocks. This makes the structure of compound statements explicit and improves readability.

### Q2. Can a Python identifier start with a number?

No. A normal Python identifier cannot begin with a digit.

### Q3. Is `self` a Python keyword?

No. `self` is a conventional parameter name used for the current instance in instance methods.

### Q4. Is `None` a keyword?

Yes. `None` is a reserved constant keyword representing the absence of a value.

### Q5. Can a keyword be used as a variable name?

No. Hard keywords cannot be used as ordinary identifiers.

### Q6. What is the difference between a comment and a docstring?

Comments provide source-code explanations, while docstrings document modules, classes and functions and can be accessed through their `__doc__` attribute.

### Q7. What is the difference between SyntaxError and Logical Error?

SyntaxError occurs when code violates language grammar. A logical error occurs when a program executes but produces an incorrect result because its logic is wrong.

### Q8. What is a soft keyword?

A soft keyword has a special syntactic meaning only in a particular context and can be used as an ordinary identifier in other contexts.

---

# 🏆 PART 16 — CHAPTER ASSESSMENT

Ab dekhte hain kitna samajh aaya! 😂

## 📝 SECTION A — MULTIPLE CHOICE QUESTIONS

**1. Which of the following is a valid Python identifier?**

A. `2name`

B. `student_name`

C. `student-name`

D. `class`

**2. What is the recommended indentation level in Python?**

A. 2 spaces

B. 3 spaces

C. 4 spaces

D. 8 spaces

**3. Which symbol introduces a single-line comment in Python?**

A. `//`

B. `/*`

C. `#`

D. `--`

**4. Which of the following is not a Python keyword?**

A. `if`

B. `class`

C. `return`

D. `self`

**5. Python is:**

A. Case-insensitive

B. Case-sensitive

C. Only uppercase-sensitive

D. Only lowercase-sensitive

**6. Which statement performs no operation?**

A. `break`

B. `return`

C. `pass`

D. `continue`

**7. What is the output of the following code?**

```python
name = "Aman"
Name = "Rahul"

print(name)
```

A. Rahul

B. Aman

C. NameError

D. SyntaxError

**8. Which module helps inspect Python keywords?**

A. `math`

B. `keyword`

C. `random`

D. `os`

---

## 🧠 SECTION B — CONCEPTUAL QUESTIONS

1. Explain why Python requires indentation.
2. Differentiate between identifiers and keywords.
3. Explain the difference between statements and expressions.
4. Why are meaningful identifiers important in software engineering?
5. Differentiate between comments and docstrings.
6. Explain hard keywords and soft keywords.
7. Differentiate between syntax errors and logical errors.

---

## 💻 SECTION C — CODING CHALLENGES

### Challenge 01 — Student Information

Create variables for:

- Student name.
- Roll number.
- Course.
- Semester.

Display all values using `print()`.

### Challenge 02 — Identifier Validator

Create a program that checks whether given strings are valid Python identifiers.

Hint:

```python
name = "student_name"

print(name.isidentifier())
```

Also investigate how keywords differ from ordinary valid identifiers.

### Challenge 03 — Nested Conditions

Write a program that checks:

- Whether a student has passed.
- Whether the student has scored distinction marks.
- Whether the student needs improvement.

Use proper indentation.

### Challenge 04 — Keyword Explorer

Display all hard keywords and soft keywords available in your Python installation.

### Challenge 05 — Debugging Challenge

Given an incorrectly indented program, identify the error, fix it and explain why your solution works.

---

# 📋 PART 17 — CHAPTER MASTERY CHECKLIST

Before moving ahead, verify your understanding.

| Skill | Completion |
|---|---|
| 🐍 Understand Python syntax | ☐ |
| 🧩 Identify Python tokens | ☐ |
| 📌 Differentiate statements and expressions | ☐ |
| 📏 Understand indentation | ☐ |
| 🧱 Write nested code blocks | ☐ |
| 🔤 Create valid identifiers | ☐ |
| 🔐 Identify Python keywords | ☐ |
| 🧠 Understand soft keywords | ☐ |
| 💬 Write comments | ☐ |
| 📖 Write docstrings | ☐ |
| 🔠 Understand case sensitivity | ☐ |
| 🔢 Identify literals | ☐ |
| ⚠️ Diagnose syntax errors | ☐ |
| 🏗️ Follow basic PEP 8 conventions | ☐ |
| 🧪 Complete practical laboratories | ☐ |

### 🏆 Completion Standard

Chapter complete tab mark karna jab tum independently:

- Valid Python code write kar sako.
- Indentation errors identify kar sako.
- Identifiers aur keywords distinguish kar sako.
- Comments aur docstrings use kar sako.
- Syntax errors debug kar sako.
- Clean and readable code write kar sako.

---

# 🔗 PART 18 — OFFICIAL LEARNING RESOURCES

| Resource | Link |
|---|---|
| 🐍 Python Language Reference | https://docs.python.org/3/reference/ |
| 📚 Python Lexical Analysis | https://docs.python.org/3/reference/lexical_analysis.html |
| 🔐 Python Keywords | https://docs.python.org/3/reference/lexical_analysis.html#keywords |
| 📏 Python Compound Statements | https://docs.python.org/3/reference/compound_stmts.html |
| 💬 Python Comments Tutorial | https://docs.python.org/3/tutorial/introduction.html |
| 📐 PEP 8 Style Guide | https://peps.python.org/pep-0008/ |
| 🧩 Python Keyword Module | https://docs.python.org/3/library/keyword.html |

---

# 💜 FINAL THOUGHTS — NOW YOU CAN SPEAK PYTHON!

Oyyyy! 😂🔥

Chapter ke beginning mein tumhare paas ek simple problem thi:

```python
total price = 100 + 200
```

Python ne error de diya.

Ab tum jaante ho ki problem sirf ek variable name ki nahi thi.

Uske peeche language syntax, identifier rules aur interpreter behaviour involved tha.

Aaj humne seekha:

- 🐍 Python syntax kya hai.
- 🧩 Source code tokens se kaise construct hota hai.
- 📌 Statements aur expressions ka difference.
- 📏 Indentation Python mein itni important kyun hai.
- 🔤 Identifiers kaise name karte hain.
- 🔐 Keywords kaise work karte hain.
- 💬 Comments aur docstrings kaise likhte hain.
- 🔠 Case sensitivity kya hoti hai.
- ⚠️ Errors ko systematically kaise understand karte hain.
- 🏗️ PEP 8 ke through readable code kaise likhte hain.

Aur sabse important baat:

**Code likhna aur code ko professionally likhna—dono different skills hain.**

Aaj se jab bhi Python code dekho, sirf ye mat sochna:

"Ye program kya output dega?"

Ye bhi sochna:

- Iska structure kya hai?
- Iski indentation correct hai?
- Names meaningful hain?
- Code readable hai?
- Kya koi syntax issue ho sakta hai?

Yahi habits tumhe stronger programmer banayengi. 💜

---

# 🚀 YOUR NEXT MISSION

Before moving to Chapter 04:

1. 🧪 Saare syntax-error examples correct karo.
2. 🔤 15 valid aur 10 invalid identifiers create karo.
3. 🔐 Python keyword explorer run karo.
4. 📏 Nested indentation ka program likho.
5. 💬 Ek properly documented Python function create karo.
6. 🏗️ Apne code ko PEP 8 conventions ke according improve karo.

Aur haan...

Galtiyan hongi. Errors aayenge. Kabhi indentation, kabhi syntax, kabhi logic. 😂

Lekin error dekhkar ghabrana nahi hai.

**Error is not the end of programming. It is part of the engineering process.** 🔥

---

<div align="center">

# 🐍 NEXT CHAPTER — CHAPTER 04

# VARIABLES, CONSTANTS, DATA TYPES & TYPE CONVERSION 🔢

### From Naming Things to Understanding What They Store! 🧠

**Ab hum seekhenge ki Python mein data store kaise hota hai, values represent kaise hoti hain aur different data types ke saath work kaise karte hain.** 🚀

💜 Keep Learning. Keep Building. Keep Debugging. 💜

**WE ARE BUILDING ENGINEERS, NOT JUST CODE WRITERS!** 🔥

</div>
