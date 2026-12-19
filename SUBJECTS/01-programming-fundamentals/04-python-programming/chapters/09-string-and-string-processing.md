<div align="center">

# 🐍 CHAPTER 09
# STRINGS AND STRING PROCESSING 🔤

### Teach Python to Understand and Process Text! 💬⚡

![Python](https://img.shields.io/badge/Python-Programming-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Module](https://img.shields.io/badge/MODULE-04-9b7ede?style=for-the-badge)
![Chapter](https://img.shields.io/badge/CHAPTER-09-83b9a5?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-Beginner_to_Intermediate-2563eb?style=for-the-badge)

**Welcome back, Future Engineer!** 💜

*From simple characters to real-world text processing — today, Python learns to work with language.*

</div>

---

# 👋 01. WELCOME TO THE WORLD OF STRINGS!

OYYYY! 😂

Ek chhota sa question.

Suppose tum ek application bana rahe ho jahan user apna naam enter karta hai:

```python
name = "Aman"
```

Application ko kya karna pad sakta hai?

- Name display karna.
- Name ki length calculate karna.
- Name ke individual characters access karna.
- Name ko uppercase mein convert karna.
- Name mein kisi character ko search karna.
- Name ke unwanted spaces remove karna.

Ye saare operations Python mein **String Processing** ke through perform hote hain.

### 🎯 Our First String

```python
message = "Hello Python!"

print(message)
```

Output:

```text
Hello Python!
```

Simple!

Lekin strings ke andar kaafi interesting concepts chhupe hue hain. Aaj unhe unlock karenge. 🔓

---

# 🎯 02. WHAT WILL YOU LEARN?

Chapter complete hone ke baad tum:

- 🔤 Strings ko understand aur create kar paoge.
- 📦 String indexing perform kar paoge.
- ✂️ String slicing use kar paoge.
- 🧠 String immutability understand kar paoge.
- 🔄 String concatenation aur repetition kar paoge.
- 🔍 Characters aur substrings search kar paoge.
- 🛠️ Important string methods use kar paoge.
- 🔡 Case conversion perform kar paoge.
- 🧹 Whitespace aur unwanted characters handle kar paoge.
- 🎨 String formatting use kar paoge.
- 🔐 Basic input validation implement kar paoge.
- 🏢 Practical text-processing systems develop kar paoge.

### 🏆 Engineering Mission

Hum Python ko text data efficiently process karna sikhayenge.

---

# 🧠 PART 01 — WHAT IS A STRING?

## 🔍 1.1 Definition of String

A string is an immutable sequence of Unicode code points used to represent text.

Simple language:

**String characters ka ek sequence hota hai.**

Examples:

```python
name = "Aman"
city = "Kanpur"
language = "Python"
message = "Welcome to programming!"
```

All these values are strings.

### 🧠 Important Properties

| Property | Explanation |
|---|---|
| Sequence | Characters maintain an order |
| Immutable | Existing string objects cannot be modified in place |
| Unicode | Supports text from many writing systems |
| Iterable | Can be processed using loops |
| Indexable | Individual positions can be accessed |
| Sliceable | Substrings can be extracted |

### Examples of Strings

```python
a = "Hello"
b = 'Python'
c = """This is
a multiline
string."""

print(a)
print(b)
print(c)
```

Output:

```text
Hello
Python
This is
a multiline
string.
```

---

# 🔤 PART 02 — CREATING STRINGS

Python provides multiple ways to create strings.

## 2.1 Single Quotes

```python
name = 'Aman'

print(name)
```

Output:

```text
Aman
```

## 2.2 Double Quotes

```python
name = "Aman"

print(name)
```

Output:

```text
Aman
```

Both forms are valid.

Use whichever makes the string easier to read.

Example:

```python
message = "It's a beautiful day!"

print(message)
```

Using double quotes allows the apostrophe to appear without escaping it.

## 2.3 Triple Quotes

Triple quotes are useful for multiline strings.

```python
message = """Hello!
Welcome to Python.
Let's learn programming."""

print(message)
```

Output:

```text
Hello!
Welcome to Python.
Let's learn programming.
```

Triple-quoted strings are also commonly used for documentation strings called **docstrings**.

Example:

```python
def greet():
    """Display a welcome message."""
    print("Welcome!")
```

## 2.4 Empty Strings

An empty string contains zero characters.

```python
name = ""

print(len(name))
```

Output:

```text
0
```

An empty string is falsy in Python.

```python
name = ""

if name:
    print("Name provided")
else:
    print("Name is empty")
```

Output:

```text
Name is empty
```

---

# 🔐 PART 03 — ESCAPE CHARACTERS

Kabhi-kabhi humein strings ke andar special characters represent karne hote hain.

For example:

- New line.
- Tab.
- Quotation marks.
- Backslash.

Python provides escape sequences for these situations.

## 3.1 Common Escape Sequences

| Escape Sequence | Meaning |
|---|---|
| `\n` | New line |
| `\t` | Horizontal tab |
| `\\` | Backslash |
| `\'` | Single quotation mark |
| `\"` | Double quotation mark |
| `\r` | Carriage return |
| `\b` | Backspace |
| `\0` | Null character |

### Example 1 — New Line

```python
message = "Hello\nPython"

print(message)
```

Output:

```text
Hello
Python
```

### Example 2 — Tab

```python
message = "Name:\tAman"

print(message)
```

Output:

```text
Name:   Aman
```

Exact spacing depends on terminal tab settings.

### Example 3 — Quotation Marks

```python
message = "He said, \"Python is awesome!\""

print(message)
```

Output:

```text
He said, "Python is awesome!"
```

### Example 4 — Backslash

```python
path = "C:\\Users\\Aman\\Documents"

print(path)
```

Output:

```text
C:\Users\Aman\Documents
```

---

# 🧵 PART 04 — RAW STRINGS

Now a very useful feature!

Suppose tum Windows file paths represent karna chahte ho.

```python
path = "C:\new\test"
```

Problem?

`\n` and `\t` are interpreted as escape sequences.

This can change the actual string.

### Solution: Raw String

```python
path = r"C:\new\test"

print(path)
```

Output:

```text
C:\new\test
```

The `r` prefix creates a raw string literal, where backslashes are generally treated literally rather than introducing escape sequences.

### Important Limitation

A raw string literal cannot end with an odd number of consecutive backslashes.

For example, this is invalid:

```python
# Invalid raw string:
# path = r"C:\Users\Aman\"
```

Use an appropriate alternative:

```python
path = "C:\\Users\\Aman\\"
```

### 🏢 Industry Applications

Raw strings are useful when working with:

- Windows file paths.
- Regular expressions.
- Text patterns.
- Configuration strings.

---

# 🔢 PART 05 — STRING INDEXING

Ab aate hain ek extremely important concept par!

Imagine:

```python
language = "PYTHON"
```

String ke har character ka ek position number hota hai.

This position is called an **index**.

## 5.1 Positive Indexing

Python uses zero-based indexing.

That means the first character has index 0.

```text
String:   P   Y   T   H   O   N
Index:    0   1   2   3   4   5
```

Example:

```python
language = "PYTHON"

print(language[0])
print(language[1])
print(language[2])
```

Output:

```text
P
Y
T
```

### Indexing Syntax

```python
string[index]
```

## 5.2 Negative Indexing

Python also supports negative indexing.

Negative indexing starts from the end of the string.

```text
String:       P    Y    T    H    O    N
Positive:     0    1    2    3    4    5
Negative:    -6   -5   -4   -3   -2   -1
```

Example:

```python
language = "PYTHON"

print(language[-1])
print(language[-2])
print(language[-3])
```

Output:

```text
N
O
H
```

### 🧠 Important Observation

```python
language = "PYTHON"

print(language[0])
print(language[-6])
```

Both produce:

```text
P
P
```

Positive and negative indexing can refer to the same character.

## 5.3 Index Out of Range

Consider:

```python
language = "PYTHON"

print(language[10])
```

This raises:

```text
IndexError: string index out of range
```

Why?

Because valid positive indexes are:

```text
0, 1, 2, 3, 4, 5
```

### Safe Access

```python
language = "PYTHON"
index = 10

if 0 <= index < len(language):
    print(language[index])
else:
    print("Invalid index")
```

Output:

```text
Invalid index
```

---

# ✂️ PART 06 — STRING SLICING

Now indexing ka advanced version!

Indexing extracts one character.

Slicing extracts a portion of a string.

## 6.1 What Is String Slicing?

String slicing is the process of extracting a substring using a range of indexes.

### Syntax

```python
string[start:stop:step]
```

| Parameter | Meaning |
|---|---|
| `start` | Starting index |
| `stop` | Ending boundary, excluded |
| `step` | Increment or movement between indexes |

All three parameters are optional.

## 6.2 Basic Slicing

```python
language = "PYTHON"

print(language[0:3])
```

Output:

```text
PYT
```

Why?

It includes indexes 0, 1 and 2.

Index 3 is excluded.

### Visualisation

```text
P   Y   T   H   O   N
0   1   2   3   4   5

[0:3] = PYT
```

## 6.3 Omitting Start

```python
language = "PYTHON"

print(language[:3])
```

Output:

```text
PYT
```

When start is omitted, Python uses the beginning of the string.

## 6.4 Omitting Stop

```python
language = "PYTHON"

print(language[2:])
```

Output:

```text
THON
```

When stop is omitted, slicing continues to the end.

## 6.5 Negative Slicing

```python
language = "PYTHON"

print(language[-3:])
```

Output:

```text
HON
```

## 6.6 Using Step

```python
language = "PYTHON"

print(language[::2])
```

Output:

```text
PTO
```

It selects every second character.

## 6.7 Reverse a String

One of Python's most useful slicing techniques!

```python
language = "PYTHON"

print(language[::-1])
```

Output:

```text
NOHTYP
```

The negative step moves backwards through the string.

### More Examples

```python
text = "PROGRAMMING"

print(text[0:7])
print(text[2:8])
print(text[:5])
print(text[5:])
print(text[::2])
print(text[::-1])
```

Output:

```text
PROGRAM
OGRMMI
PROGR
AMMING
PORMIG
GNIMMARGORP
```

### ⚠️ Important

Slicing behaves differently from direct indexing.

An out-of-range slice boundary is generally clipped rather than raising `IndexError`.

Example:

```python
text = "PYTHON"

print(text[0:100])
```

Output:

```text
PYTHON
```

---

# 🔒 PART 07 — STRING IMMUTABILITY

Yeh topic bahut important hai.

Dhyan se samajhna! 🧠

## 7.1 What Is Immutability?

Immutability means that an object cannot be modified after it has been created.

Python strings are immutable.

Example:

```python
name = "Aman"

name[0] = "R"
```

This raises:

```text
TypeError: 'str' object does not support item assignment
```

Why?

Because strings do not allow direct modification of individual characters.

## 7.2 How to Modify String Content

Although strings are immutable, we can create a new string.

```python
name = "Aman"

new_name = "R" + name[1:]

print(new_name)
```

Output:

```text
Rman
```

The original string remains unchanged.

```python
name = "Aman"
new_name = "R" + name[1:]

print(name)
print(new_name)
```

Output:

```text
Aman
Rman
```

### 🧠 Important Concept

```python
name = "Aman"
name = "Rahul"
```

This does not modify the original string object.

It reassigns the variable `name` to refer to another string object.

### Why Is Immutability Useful?

- Predictable values.
- Safer sharing between parts of a program.
- Reliable hashing.
- Useful dictionary keys.
- Avoids accidental in-place modification.

### 🏢 Industry Connection

Immutable strings are useful in:

- Configuration management.
- Logging.
- Text processing.
- Dictionary keys.
- Caching.
- Security-sensitive application design.

---

# 🔗 PART 08 — STRING CONCATENATION

Concatenation means joining strings together.

## 8.1 Using the + Operator

```python
first_name = "Aman"
last_name = "Singh"

full_name = first_name + " " + last_name

print(full_name)
```

Output:

```text
Aman Singh
```

## 8.2 Using +=

```python
message = "Hello"

message += " Python"

print(message)
```

Output:

```text
Hello Python
```

Remember: strings are immutable, so `+=` creates or assigns a new string value rather than modifying the existing string in place.

## 8.3 Concatenation Error

```python
age = 20

# This raises TypeError:
# message = "Age: " + age
```

Why?

Because Python does not directly concatenate a string and an integer using `+`.

### Solution

```python
age = 20

message = "Age: " + str(age)

print(message)
```

Output:

```text
Age: 20
```

---

# 🔁 PART 09 — STRING REPETITION

Python supports repeating strings using `*`.

Example:

```python
symbol = "*"

print(symbol * 5)
```

Output:

```text
*****
```

Another example:

```python
message = "Hello "

print(message * 3)
```

Output:

```text
Hello Hello Hello
```

### Practical Use

```python
print("=" * 30)
print("PYTHON PROGRAMMING")
print("=" * 30)
```

Output:

```text
==============================
PYTHON PROGRAMMING
==============================
```

Simple, clean and useful for console formatting! 😎

---

# 🔍 PART 10 — STRING MEMBERSHIP

Remember Chapter 05 ka `in` operator?

It can check whether a substring exists inside another string.

## 10.1 Using in

```python
message = "Python is awesome"

print("Python" in message)
print("Java" in message)
```

Output:

```text
True
False
```

## 10.2 Using not in

```python
message = "Python is awesome"

print("Java" not in message)
```

Output:

```text
True
```

### Practical Example

```python
email = "aman@example.com"

if "@" in email:
    print("Contains @ symbol")
else:
    print("Missing @ symbol")
```

Output:

```text
Contains @ symbol
```

⚠️ This checks only whether `@` exists. It does not prove that the email address is valid.

---

# 🛠️ PART 11 — IMPORTANT STRING METHODS

Ab Python ka string-method toolbox open karte hain! 🧰

Python provides many built-in string methods for transforming and analysing text.

## 11.1 Case Conversion Methods

| Method | Purpose |
|---|---|
| `upper()` | Convert to uppercase |
| `lower()` | Convert to lowercase |
| `capitalize()` | Capitalize the first character |
| `title()` | Convert words to title case |
| `swapcase()` | Swap uppercase and lowercase |

### upper()

```python
text = "python programming"

print(text.upper())
```

Output:

```text
PYTHON PROGRAMMING
```

### lower()

```python
text = "PYTHON PROGRAMMING"

print(text.lower())
```

Output:

```text
python programming
```

### capitalize()

```python
text = "hello python"

print(text.capitalize())
```

Output:

```text
Hello python
```

### title()

```python
text = "welcome to python programming"

print(text.title())
```

Output:

```text
Welcome To Python Programming
```

### swapcase()

```python
text = "PyThOn"

print(text.swapcase())
```

Output:

```text
pYtHoN
```

⚠️ These methods return new strings. They do not modify the original string.

---

## 11.2 Whitespace Removal Methods

Imagine user enters:

```python
name = "   Aman   "
```

Unwanted spaces can create problems.

Python provides:

| Method | Purpose |
|---|---|
| `strip()` | Removes leading and trailing whitespace |
| `lstrip()` | Removes leading whitespace |
| `rstrip()` | Removes trailing whitespace |

### strip()

```python
name = "   Aman   "

print(name.strip())
```

Output:

```text
Aman
```

### lstrip()

```python
name = "   Aman   "

print(name.lstrip())
```

Output:

```text
Aman
```

The trailing spaces remain.

### rstrip()

```python
name = "   Aman   "

print(name.rstrip())
```

Output:

```text
   Aman
```

### Practical Example

```python
username = input("Enter username: ")

username = username.strip()

print("Username:", username)
```

This removes surrounding whitespace before processing the username.

---

## 11.3 Searching Methods

| Method | Purpose |
|---|---|
| `find()` | Returns the first matching index or -1 |
| `rfind()` | Searches from the right |
| `index()` | Returns index or raises ValueError |
| `count()` | Counts non-overlapping occurrences |

### find()

```python
text = "Python Programming"

print(text.find("Program"))
```

Output:

```text
7
```

If not found:

```python
print(text.find("Java"))
```

Output:

```text
-1
```

### index()

```python
text = "Python Programming"

print(text.index("Python"))
```

Output:

```text
0
```

If the substring is missing, `index()` raises `ValueError`.

### count()

```python
text = "banana"

print(text.count("a"))
```

Output:

```text
3
```

### Difference Between find() and index()

| find() | index() |
|---|---|
| Returns position if found | Returns position if found |
| Returns -1 if missing | Raises ValueError if missing |

---

## 11.4 Replacement Methods

### replace()

The `replace()` method returns a new string with matching occurrences replaced.

```python
text = "I love Java"

new_text = text.replace("Java", "Python")

print(new_text)
```

Output:

```text
I love Python
```

### Limited Replacement

```python
text = "apple apple apple"

print(text.replace("apple", "mango", 2))
```

Output:

```text
mango mango apple
```

The third argument specifies the maximum number of replacements.

---

## 11.5 String Testing Methods

Python provides methods that check whether strings satisfy particular character conditions.

| Method | Purpose |
|---|---|
| `isalpha()` | Checks whether all characters are alphabetic |
| `isdigit()` | Checks whether all characters are digits |
| `isalnum()` | Checks whether all characters are alphanumeric |
| `isspace()` | Checks whether all characters are whitespace |
| `islower()` | Checks whether cased characters are lowercase |
| `isupper()` | Checks whether cased characters are uppercase |
| `istitle()` | Checks title-case formatting |

### isalpha()

```python
text = "Python"

print(text.isalpha())
```

Output:

```text
True
```

### isdigit()

```python
text = "12345"

print(text.isdigit())
```

Output:

```text
True
```

### isalnum()

```python
text = "Python123"

print(text.isalnum())
```

Output:

```text
True
```

### Important Distinction

```python
print("123".isalpha())
print("123".isdigit())
print("123".isalnum())
```

Output:

```text
False
True
True
```

`isalnum()` accepts alphabetic and numeric characters.

### ⚠️ Important

`isdigit()` is not exactly equivalent to checking whether a string can be converted into an integer.

For example, some Unicode digit characters satisfy `isdigit()` but may not be accepted by `int()`.

For ordinary ASCII integer input, a validation strategy can use:

```python
text = input("Enter a positive integer: ")

if text.isdecimal():
    number = int(text)
    print(number)
else:
    print("Invalid input")
```

If signed numbers are required, handle the optional leading sign separately.

---

# 🔗 PART 12 — SPLITTING AND JOINING STRINGS

This is one of the most useful text-processing concepts!

## 12.1 What Is split()?

`split()` divides a string into a list of substrings.

Example:

```python
text = "Python is an awesome language"

words = text.split()

print(words)
```

Output:

```text
['Python', 'is', 'an', 'awesome', 'language']
```

By default, `split()` separates text using whitespace and handles consecutive whitespace appropriately.

### Splitting Using a Separator

```python
data = "Aman,Rahul,Sneha"

names = data.split(",")

print(names)
```

Output:

```text
['Aman', 'Rahul', 'Sneha']
```

### Limiting Splits

```python
text = "A-B-C-D"

print(text.split("-", 2))
```

Output:

```text
['A', 'B', 'C-D']
```

---

## 12.2 What Is join()?

`join()` combines strings from an iterable into one string, using the calling string as a separator.

Example:

```python
names = ["Aman", "Rahul", "Sneha"]

result = ", ".join(names)

print(result)
```

Output:

```text
Aman, Rahul, Sneha
```

### More Examples

```python
words = ["Python", "is", "powerful"]

print(" ".join(words))
print("-".join(words))
print("".join(words))
```

Output:

```text
Python is powerful
Python-is-powerful
Pythonispowerful
```

### ⚠️ Important

The elements passed to `join()` must be strings.

This raises `TypeError`:

```python
# Invalid:
# "-".join(["10", 20, "30"])
```

Correct version:

```python
numbers = [10, 20, 30]

result = "-".join(str(number) for number in numbers)

print(result)
```

Output:

```text
10-20-30
```

---

# ✂️ PART 13 — PARTITION AND PREFIX/SUFFIX CHECKING

Let's explore a few more useful methods.

## 13.1 partition()

`partition()` splits a string into three parts:

1. Text before the first separator.
2. The separator itself.
3. Text after the separator.

Example:

```python
email = "aman@example.com"

result = email.partition("@")

print(result)
```

Output:

```text
('aman', '@', 'example.com')
```

If the separator is not found, the second and third elements are empty strings.

## 13.2 startswith()

```python
filename = "report.pdf"

print(filename.startswith("report"))
```

Output:

```text
True
```

## 13.3 endswith()

```python
filename = "report.pdf"

print(filename.endswith(".pdf"))
```

Output:

```text
True
```

### Practical Example

```python
filename = "notes.md"

if filename.endswith(".md"):
    print("Markdown file")
else:
    print("Different file type")
```

Output:

```text
Markdown file
```

---

# 🎨 PART 14 — STRING FORMATTING

Ab aate hain ek professional Python skill par!

Suppose:

```python
name = "Aman"
age = 20
```

Tumhe output chahiye:

```text
My name is Aman and I am 20 years old.
```

There are several ways to achieve this.

## 14.1 Using String Concatenation

```python
name = "Aman"
age = 20

message = "My name is " + name + " and I am " + str(age) + " years old."

print(message)
```

It works, but becomes difficult to read as the expression grows.

## 14.2 Using str.format()

```python
name = "Aman"
age = 20

message = "My name is {} and I am {} years old.".format(name, age)

print(message)
```

Output:

```text
My name is Aman and I am 20 years old.
```

### Positional Placeholders

```python
message = "{1} is learning {0}".format("Python", "Aman")

print(message)
```

Output:

```text
Aman is learning Python
```

## 14.3 Using f-Strings

Now meet one of the most readable string-formatting techniques!

An f-string allows expressions to be embedded directly inside a string literal.

```python
name = "Aman"
age = 20

message = f"My name is {name} and I am {age} years old."

print(message)
```

Output:

```text
My name is Aman and I am 20 years old.
```

### Expressions Inside f-Strings

```python
a = 10
b = 20

print(f"Sum = {a + b}")
```

Output:

```text
Sum = 30
```

### Formatting Decimal Values

```python
price = 99.98765

print(f"Price: {price:.2f}")
```

Output:

```text
Price: 99.99
```

### Thousands Separator

```python
amount = 1000000

print(f"Amount: {amount:,}")
```

Output:

```text
Amount: 1,000,000
```

### Percentage Formatting

```python
rate = 0.875

print(f"Success rate: {rate:.1%}")
```

Output:

```text
Success rate: 87.5%
```

### Width and Alignment

```python
name = "Python"

print(f"{name:<15}")
print(f"{name:>15}")
print(f"{name:^15}")
```

These specify left, right and centre alignment respectively.

### 🏢 Industry Applications

String formatting is used in:

- Reports.
- Logs.
- User interfaces.
- Financial summaries.
- Notifications.
- API response messages.

---

# 🌐 PART 15 — UNICODE AND CHARACTER ENCODING

Ab ek important systems-level concept!

Python strings are Unicode-based.

But what exactly does that mean?

## 15.1 What Is Unicode?

Unicode is a standard that assigns code points to characters used by many writing systems.

Examples:

```python
text = "Hello"
hindi = "नमस्ते"
emoji = "🚀"

print(text)
print(hindi)
print(emoji)
```

Output:

```text
Hello
नमस्ते
🚀
```

Python can represent text from multiple languages within strings.

## 15.2 What Is a Unicode Code Point?

A Unicode code point is a numerical value assigned to a character.

Python provides `ord()` to obtain a code point.

```python
character = "A"

print(ord(character))
```

Output:

```text
65
```

`chr()` performs the reverse operation for a valid code point.

```python
print(chr(65))
```

Output:

```text
A
```

## 15.3 UTF-8 Encoding

Encoding converts text into a sequence of bytes.

Example:

```python
text = "Python"

encoded = text.encode("utf-8")

print(encoded)
```

Output:

```text
b'Python'
```

Decode bytes back into text:

```python
decoded = encoded.decode("utf-8")

print(decoded)
```

Output:

```text
Python
```

### Important Difference

| Concept | Meaning |
|---|---|
| String | Sequence of Unicode code points |
| Character | A Unicode code point in the basic Python model |
| Encoding | Converts text into bytes |
| Decoding | Converts bytes into text |

### ⚠️ A Deeper Technical Detail

A user-perceived character is not always represented by one Unicode code point.

For example, some emojis and combined characters consist of multiple code points.

Therefore:

```python
text = "🚀"

print(len(text))
```

Usually outputs:

```text
1
```

But a visually single emoji formed from multiple Unicode code points may have a length greater than one.

Similarly, a displayed character can consist of a base character and combining marks.

This matters when developing:

- Text editors.
- Messaging applications.
- Search systems.
- Unicode-aware validation.
- Character counters.

---

# 🧹 PART 16 — BASIC TEXT NORMALISATION

Imagine users enter the same word in different ways:

```text
Python
PYTHON
python
PyThOn
```

For many search operations, you may want these forms to be treated equivalently.

## 16.1 Case Normalisation

```python
text = "PyThOn"

normalised = text.lower()

print(normalised)
```

Output:

```text
python
```

For Unicode-aware caseless comparisons, Python also provides `casefold()`.

```python
first = "Python"
second = "PYTHON"

print(first.casefold() == second.casefold())
```

Output:

```text
True
```

## 16.2 Unicode Normalisation

Visually identical text can sometimes have different underlying Unicode representations.

Python provides the `unicodedata` module.

```python
import unicodedata

text = "café"

normalised = unicodedata.normalize("NFC", text)

print(normalised)
```

Unicode normalisation can make text comparisons more consistent.

### Important

Normalisation choices depend on the application.

Do not blindly remove characters or transform user input if the original representation must be preserved.

---

# 🏢 PART 17 — INDUSTRY REALITY CHECK

## 🔥 ENGINEERING SIMULATION: THE BROKEN USERNAME SEARCH

Imagine tum ek application ke backend developer ho.

Users complain:

> "I registered my username, but searching with different capitalisation doesn't find my account!"

Example:

Stored username:

```text
AmanSingh
```

Search query:

```text
amansingh
```

A simple case-sensitive comparison may fail.

### STEP 1 — Incorrect Implementation

```python
stored_username = "AmanSingh"
search_query = "amansingh"

if stored_username == search_query:
    print("User found")
else:
    print("User not found")
```

Output:

```text
User not found
```

### STEP 2 — Root-Cause Analysis

The comparison is case-sensitive.

The two strings contain the same letters but different uppercase/lowercase forms.

### STEP 3 — Correct the Comparison

```python
stored_username = "AmanSingh"
search_query = "amansingh"

if stored_username.casefold() == search_query.casefold():
    print("User found")
else:
    print("User not found")
```

Output:

```text
User found
```

### STEP 4 — Add Whitespace Handling

```python
stored_username = " AmanSingh "
search_query = " amansingh "

stored_username = stored_username.strip().casefold()
search_query = search_query.strip().casefold()

if stored_username == search_query:
    print("User found")
else:
    print("User not found")
```

### STEP 5 — Think Like a Production Engineer

Real identity systems need more than string normalisation.

Consider:

- Username uniqueness.
- Unicode confusable characters.
- Case-sensitivity policy.
- Database collation.
- Input validation.
- Authentication security.
- Preservation of the original display name.

### ⚖️ Engineering Trade-Offs

| Approach | Benefit | Limitation |
|---|---|---|
| Direct comparison | Simple | Case-sensitive |
| `lower()` | Easy normalisation | Not as comprehensive for Unicode caseless matching |
| `casefold()` | Better Unicode caseless comparison | Does not solve every identity problem |
| Database-level normalisation | Centralised lookup behaviour | Requires consistent schema and policy design |

### 🏆 ENGINEERING LESSON

Text processing is not simply about changing characters.

It is about defining how text should be interpreted in the context of the application.

> ⚠️ This is a hypothetical engineering simulation, not a documented incident from a specific company.

---

# 🔐 PART 18 — PRACTICAL STRING VALIDATION

Let's combine our knowledge into useful validation programs.

## 18.1 Basic Username Validation

```python
username = input("Enter username: ")

username = username.strip()

if not username:
    print("Username cannot be empty")

elif len(username) < 3:
    print("Username must contain at least 3 characters")

else:
    print("Username accepted")
```

This is a basic educational validation example.

A production system should also define allowed characters, maximum length, uniqueness and other requirements.

## 18.2 Basic Email Structure Check

```python
email = input("Enter email: ").strip()

if "@" in email and "." in email:
    print("Basic structure check passed")
else:
    print("Invalid basic structure")
```

⚠️ This is not a complete email validation algorithm.

Real email validation has more complex syntax rules and often involves a verification process.

## 18.3 Password Length Check

```python
password = input("Enter password: ")

if len(password) >= 8:
    print("Minimum length requirement satisfied")
else:
    print("Password is too short")
```

This checks only length.

It does not establish password security.

For real applications, use established password hashing and authentication libraries rather than inventing your own password-security system.

---

# 🧪 PART 19 — PRACTICAL LABORATORY

OYYYY! Theory bahut ho gayi.

Ab actual programming karte hain! 😂🔥

## LAB 01 — CHARACTER COUNTER

Accept a string and calculate its length.

Example:

```text
Input: Python
Output: 6
```

## LAB 02 — VOWEL COUNTER

Count vowels in a given string.

Example:

```text
Input: programming
Output: 3
```

Decide whether uppercase vowels should also be counted.

## LAB 03 — STRING REVERSER

Reverse a string using slicing.

Then implement another solution using a loop.

## LAB 04 — PALINDROME STRING CHECKER

Check whether a string reads the same forward and backward.

Examples:

```text
madam → Palindrome
python → Not Palindrome
```

Decide how spaces and letter case should be handled.

## LAB 05 — WORD COUNTER

Accept a sentence and count its words using `split()`.

## LAB 06 — CHARACTER FREQUENCY ANALYSER

Count how many times each character occurs.

Example:

```text
Input: banana

b: 1
a: 3
n: 2
```

## LAB 07 — REMOVE WHITESPACE

Remove leading and trailing whitespace.

Then create a second version that removes all whitespace characters.

Be careful: these are different operations.

## LAB 08 — WORD REPLACEMENT TOOL

Replace a specified word in a sentence.

## LAB 09 — EMAIL BASIC CHECKER

Implement a basic structural check and explain why it is not full email validation.

## LAB 10 — CASE CONVERTER

Convert text into:

- Uppercase.
- Lowercase.
- Title case.
- Swap case.

## LAB 11 — WORD FREQUENCY COUNTER

Count the frequency of every word in a sentence.

Hint: `split()` and dictionaries will be useful.

## LAB 12 — TEXT REPORT GENERATOR

Given a paragraph, calculate:

- Character count.
- Word count.
- Number of spaces.
- Number of vowels.
- Number of digits.
- Number of uppercase characters.
- Number of lowercase characters.

## LAB 13 — SIMPLE LOG ANALYSER

Given a collection of log lines, count occurrences of:

- `ERROR`
- `WARNING`
- `INFO`

Use string searching and iteration.

## LAB 14 — BASIC FILE EXTENSION CHECKER

Accept a filename and identify whether it ends with:

- `.py`
- `.txt`
- `.md`
- `.json`

Use `endswith()`.

## LAB 15 — UNICODE EXPERIMENT

Create strings containing:

- English.
- Hindi.
- Emoji.
- Combined Unicode characters.

Compare their lengths and encoded representations.

---

# 🎓 PART 20 — AKTU EXAMINATION PREPARATION

Ab university exam mode ON! 📚🔥

## Important Short-Answer Questions

### Q1. What is a string?

A string is an immutable sequence of Unicode code points used to represent text.

### Q2. What is string indexing?

String indexing is the process of accessing an individual character using its position.

### Q3. What is string slicing?

String slicing extracts a substring using start, stop and step parameters.

### Q4. What is string immutability?

String immutability means that an existing string object cannot be modified in place.

### Q5. What is concatenation?

Concatenation is the process of joining strings.

### Q6. What is the purpose of len()?

It returns the number of items in an object. For strings, it returns the number of Unicode code points.

### Q7. What is the purpose of strip()?

It removes leading and trailing whitespace by default.

### Q8. What is the difference between find() and index()?

`find()` returns -1 when a substring is missing, whereas `index()` raises `ValueError`.

### Q9. What is split()?

It divides a string into a list of substrings.

### Q10. What is join()?

It combines an iterable of strings into one string using a separator.

### Q11. What is an f-string?

An f-string is a formatted string literal that allows expressions to be embedded inside string literals.

### Q12. What is Unicode?

Unicode is a standard for representing characters from many writing systems.

---

## Important Long-Answer Questions

1. Explain string creation and different quotation methods.
2. Explain positive and negative string indexing with examples.
3. Explain string slicing with syntax and examples.
4. Explain string immutability.
5. Explain string concatenation and repetition.
6. Explain important Python string methods.
7. Differentiate between `find()` and `index()`.
8. Explain `split()` and `join()` with examples.
9. Explain string formatting using f-strings.
10. Explain Unicode and UTF-8 encoding.
11. Write a Python program to check a palindrome string.
12. Write a Python program to count vowels.
13. Write a program to calculate character frequency.
14. Write a program to count words in a sentence.

### 🎯 AKTU Answer-Writing Strategy

For a string-method question:

1. Define the method.
2. Write its syntax.
3. Explain its parameters.
4. Provide a small example.
5. Show the output.

For indexing and slicing questions, draw a character-index table.

---

# 🧠 PART 21 — TECHNICAL INTERVIEW PREPARATION

Let's test your understanding! 😎

### Q1. Are Python strings mutable?

No. Python strings are immutable.

### Q2. What is the difference between indexing and slicing?

Indexing accesses one character, whereas slicing extracts a sequence of characters.

### Q3. What does `text[::-1]` do?

It creates a reversed string using slicing with a negative step.

### Q4. What happens when an invalid index is accessed?

Python raises `IndexError`.

### Q5. Does slicing raise an error when its stop boundary exceeds string length?

Generally, no. The boundary is clipped.

### Q6. What is the difference between strip() and replace()?

`strip()` removes leading and trailing characters matching its argument, while `replace()` replaces matching occurrences throughout the string.

### Q7. What is the difference between split() and join()?

`split()` divides a string into parts. `join()` combines strings into one string.

### Q8. What does casefold() do?

It performs Unicode-aware case folding for caseless comparisons.

### Q9. Does len() always equal the number of visible characters?

No. It counts Unicode code points, which may differ from user-perceived characters.

### Q10. What is UTF-8?

UTF-8 is a variable-width Unicode encoding that represents text as bytes.

---

# 🧠 PART 22 — CHAPTER ASSESSMENT

Time to test your String Processing mastery! 😂🔥

## SECTION A — MULTIPLE CHOICE QUESTIONS

**1. Which data type represents text in Python?**

A. `int`

B. `str`

C. `float`

D. `bool`

**2. What is the index of the first character?**

A. 1

B. -1

C. 0

D. 2

**3. What does `text[-1]` access?**

A. First character

B. Last character

C. Second character

D. Invalid character

**4. Which method converts text into uppercase?**

A. `upper()`

B. `lower()`

C. `capitalize()`

D. `title()`

**5. Are strings mutable in Python?**

A. Yes

B. No

C. Only numbers

D. Depends on length

**6. What does `find()` return when the substring is missing?**

A. None

B. 0

C. -1

D. Error

**7. Which method divides a string into a list?**

A. `join()`

B. `split()`

C. `replace()`

D. `strip()`

**8. Which operator joins strings?**

A. `+`

B. `//`

C. `%`

D. `**`

**9. What does `[::-1]` do?**

A. Sorts a string

B. Reverses a string

C. Removes spaces

D. Converts to uppercase

**10. Which method is suitable for Unicode caseless comparison?**

A. `casefold()`

B. `isdigit()`

C. `rstrip()`

D. `partition()`

---

## SECTION B — CONCEPTUAL QUESTIONS

1. Define strings.
2. Explain positive and negative indexing.
3. Explain slicing.
4. Explain immutability.
5. Explain escape sequences.
6. Differentiate between find() and index().
7. Explain split() and join().
8. Explain f-strings.
9. Explain Unicode and UTF-8.
10. Explain the difference between code points and visible characters.

## SECTION C — CODING CHALLENGES

1. Reverse a string.
2. Check whether a string is a palindrome.
3. Count vowels and consonants.
4. Count words in a paragraph.
5. Calculate character frequency.
6. Find the most frequent character.
7. Remove duplicate characters while preserving order.
8. Replace a specified word.
9. Check whether a string contains only digits.
10. Generate a text analysis report.
11. Create a simple log analyser.
12. Build a username normalisation utility.

---

# 🏆 PART 23 — CHAPTER MASTERY CHECKLIST

| Skill | Completion |
|---|---|
| 🔤 String creation | ☐ |
| 🔐 Escape sequences | ☐ |
| 🧵 Raw strings | ☐ |
| 🔢 Positive indexing | ☐ |
| 🔢 Negative indexing | ☐ |
| ✂️ String slicing | ☐ |
| 🔒 String immutability | ☐ |
| 🔗 Concatenation | ☐ |
| 🔁 String repetition | ☐ |
| 🔍 Membership testing | ☐ |
| 🛠️ String methods | ☐ |
| ✂️ Split and join | ☐ |
| 🎨 f-String formatting | ☐ |
| 🌐 Unicode fundamentals | ☐ |
| 🧹 Text normalisation | ☐ |
| 🏢 Practical text processing | ☐ |

### Completion Standard

Chapter complete tab mark karna jab tum:

- String indexing and slicing confidently perform kar sako.
- Immutability explain kar sako.
- Important string methods use kar sako.
- Text formatting implement kar sako.
- String input validate kar sako.
- Unicode fundamentals understand kar sako.
- Practical text-processing tools develop kar sako.

---

# 🔗 PART 24 — OFFICIAL LEARNING RESOURCES

| Resource | Link |
|---|---|
| 🐍 Python Strings | https://docs.python.org/3/tutorial/introduction.html#text-sequence-type-str |
| 🔤 String Methods | https://docs.python.org/3/library/stdtypes.html#string-methods |
| 🎨 Format String Syntax | https://docs.python.org/3/library/string.html#format-string-syntax |
| 🌐 Unicode HOWTO | https://docs.python.org/3/howto/unicode.html |
| 🔐 Unicode Database | https://docs.python.org/3/library/unicodedata.html |

---

# 💜 FINAL THOUGHTS — TEXT IS DATA TOO!

OYYYY MERE BHAI! 😂🔥

Aaj humne Python ko text processing sikhayi.

Beginning mein humne ek simple string dekhi:

```python
name = "Aman"
```

Ab hum:

- Individual characters access kar sakte hain.
- Substrings extract kar sakte hain.
- Text reverse kar sakte hain.
- Text search aur replace kar sakte hain.
- Words split aur join kar sakte hain.
- Formatting perform kar sakte hain.
- Unicode text understand kar sakte hain.
- Realistic validation systems develop kar sakte hain.

Lekin ek important engineering principle:

**Text is not just a collection of letters. It is structured data with encoding, representation and interpretation rules.**

Real applications mein incorrect text handling se:

- Search failures.
- Validation bugs.
- Encoding errors.
- Data inconsistency.
- Incorrect user identification.

jaise problems ho sakti hain.

Isliye text process karte waqt correctness, normalisation, encoding aur input validation ko samajhna zaroori hai.

**Understand the text. Define the rules. Process it correctly. Test the edge cases.** 💜

---

# 🚀 YOUR NEXT MISSION

Chapter 10 se pehle ye practical tasks complete karo:

1. 🔄 String Reverser.
2. 🔍 Palindrome Checker.
3. 🔤 Vowel Counter.
4. 📊 Character Frequency Analyser.
5. 🧹 Whitespace Cleaner.
6. 🎨 Text Formatter.
7. 🌐 Unicode Experiment.
8. 🏢 Basic Log Analyser.

Aur haan, string slicing ko achhe se practise karna. `start:stop:step` samajh aa gaya toh text-processing problems kaafi easy ho jayengi. 😂

---

<div align="center">

# 🐍 NEXT CHAPTER — CHAPTER 10

# LISTS AND LIST OPERATIONS 📦

### Store, Organise and Manipulate Multiple Values! 🚀

Next chapter mein hum explore karenge:

- List Creation.
- Indexing and Slicing.
- Mutable Collections.
- List Methods.
- Adding and Removing Elements.
- Sorting and Reversing.
- Nested Lists.
- List Copying.
- Practical Data Organisation.

**Ab Python text process kar sakta hai. Next, hum usse multiple values efficiently manage karna sikhaayenge!** 🔥

💜 KEEP LEARNING. KEEP BUILDING. KEEP DEBUGGING. 💜

**WE ARE BUILDING ENGINEERS, NOT JUST CODE WRITERS!** 🚀

</div>
