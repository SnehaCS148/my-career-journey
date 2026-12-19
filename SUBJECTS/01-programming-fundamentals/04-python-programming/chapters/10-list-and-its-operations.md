# 🐍 Chapter 10 — Lists and List Operations

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 10 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Python Lists, Mutable Sequences, List Operations, Nested Lists & Practical Engineering

---

# 🎯 1. Learning Objectives

Hello mere Python warriors! 😎

Imagine karo tum ek shopping application bana rahe ho. User cart mein products add karta hai, quantity update karta hai, kisi product ko remove karta hai aur checkout ke time total calculate hota hai.

Ab ek important question:

**Tum har product ke liye alag variable banaoge?** 😂

```python
product1 = "Laptop"
product2 = "Mouse"
product3 = "Keyboard"
product4 = "Monitor"
```

Aur agar 500 products ho gaye toh? Har product ke liye variable? Bhai, programming kar rahe hain ya attendance register maintain kar rahe hain? 💀

Yahin entry hoti hai Python Lists ki!

By the end of this chapter, you will understand:

- Lists kya hoti hain aur kyun use hoti hain.
- Lists create aur access kaise karte hain.
- Indexing aur slicing.
- Mutable objects ka behaviour.
- Elements add, update aur remove kaise karte hain.
- Searching, sorting aur reversing.
- List traversal using loops.
- Shallow copy vs deep copy.
- Nested lists and matrix representation.
- List operations ki time complexity.
- Real-world applications of lists.

---

# 🧠 2. What Is a List?

Python mein **List ek ordered, mutable collection of elements hoti hai.**

Simple language mein:

List ek container hai jisme hum multiple values ko ek single variable ke andar store kar sakte hain.

```python
students = ["Aman", "Rahul", "Sneha", "Priya"]

print(students)
```

Output:

```text
['Aman', 'Rahul', 'Sneha', 'Priya']
```

Ek list mein multiple elements store ho gaye. Simple! 🎉

## 🔍 Important Characteristics

| Property | Explanation |
|---|---|
| Ordered | Elements ka sequence maintain hota hai. |
| Mutable | Existing elements change kar sakte hain. |
| Indexed | Elements ko index se access kar sakte hain. |
| Allows duplicates | Same value multiple times aa sakti hai. |
| Heterogeneous | Different data types store kar sakti hai. |
| Dynamic | List ka size grow ya shrink ho sakta hai. |

Example:

```python
data = [10, "Python", 3.14, True, None]

print(data)
```

Output:

```text
[10, 'Python', 3.14, True, None]
```

Python allows different data types in one list.

Lekin ek engineering recommendation yaad rakhna:

> Technically heterogeneous lists possible hain, lekin production code mein generally related aur consistent data types rakhna readability aur maintainability ke liye better hota hai.

---

# 🏗️ 3. Creating Lists

Lists create karne ke multiple methods hain.

## 3.1 Using Square Brackets

Sabse common method:

```python
numbers = [10, 20, 30, 40, 50]

names = ["Aman", "Rahul", "Sneha"]

print(numbers)
print(names)
```

## 3.2 Empty List

```python
items = []

print(items)
```

Output:

```text
[]
```

Empty list ka use tab hota hai jab initially collection empty ho aur baad mein elements add karne hon.

```python
tasks = []

tasks.append("Study Python")
tasks.append("Practice DSA")
tasks.append("Push code to GitHub")

print(tasks)
```

Output:

```text
['Study Python', 'Practice DSA', 'Push code to GitHub']
```

## 3.3 Using list() Constructor

```python
numbers = list((10, 20, 30))

print(numbers)
```

Output:

```text
[10, 20, 30]
```

String se list:

```python
characters = list("PYTHON")

print(characters)
```

Output:

```text
['P', 'Y', 'T', 'H', 'O', 'N']
```

`list()` kisi iterable ke elements se new list create karta hai.

## 3.4 Nested Lists

Ek list ke andar doosri list bhi store kar sakte hain.

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

print(matrix)
```

Output:

```text
[[1, 2, 3], [4, 5, 6], [7, 8, 9]]
```

Is concept ko hum later detail mein explore karenge. 🔥

---

# 🔢 4. List Indexing

Python lists zero-based indexing follow karti hain.

Matlab first element ka index `0` hota hai.

```python
languages = ["C", "Python", "Java", "C++", "JavaScript"]
```

| Element | Positive Index | Negative Index |
|---|---:|---:|
| C | 0 | -5 |
| Python | 1 | -4 |
| Java | 2 | -3 |
| C++ | 3 | -2 |
| JavaScript | 4 | -1 |

## 4.1 Positive Indexing

```python
languages = ["C", "Python", "Java", "C++"]

print(languages[0])
print(languages[1])
print(languages[2])
```

Output:

```text
C
Python
Java
```

## 4.2 Negative Indexing

Negative indexing last element se start hoti hai.

```python
languages = ["C", "Python", "Java", "C++"]

print(languages[-1])
print(languages[-2])
```

Output:

```text
C++
Java
```

💡 **Exam Tip:** `list[-1]` last element return karta hai.

## 4.3 Index Out of Range

```python
numbers = [10, 20, 30]

print(numbers[5])
```

Output:

```text
IndexError: list index out of range
```

Reason?

List mein valid indexes `0`, `1`, `2` hain. Index `5` exist nahi karta.

Safe access:

```python
numbers = [10, 20, 30]

index = 5

if 0 <= index < len(numbers):
    print(numbers[index])
else:
    print("Invalid index")
```

---

# ✂️ 5. List Slicing

Slicing ka use list ke ek portion ko retrieve karne ke liye hota hai.

Syntax:

```python
list_name[start : stop : step]
```

| Parameter | Meaning |
|---|---|
| start | Starting index |
| stop | Ending boundary, excluded |
| step | Kitne positions skip karne hain |

Example:

```python
numbers = [10, 20, 30, 40, 50, 60]

print(numbers[1:4])
```

Output:

```text
[20, 30, 40]
```

Notice karo: index `4` include nahi hua.

## 5.1 Different Slicing Operations

```python
numbers = [10, 20, 30, 40, 50, 60]

print(numbers[:3])
print(numbers[2:])
print(numbers[:])
print(numbers[::2])
print(numbers[::-1])
```

Output:

```text
[10, 20, 30]
[30, 40, 50, 60]
[10, 20, 30, 40, 50, 60]
[10, 30, 50]
[60, 50, 40, 30, 20, 10]
```

### 🔥 Important Concept

```python
numbers = [10, 20, 30, 40]

new_numbers = numbers[:]

print(new_numbers)
```

Slicing se ek new list object create hota hai.

However, nested objects ke case mein ye shallow copy hoti hai. Uska detailed explanation copy section mein milega.

---

# 🔄 6. Lists Are Mutable

Ab ek bahut important concept!

Chapter 09 mein humne Strings padhi thi.

Strings immutable hoti hain.

Lists mutable hoti hain.

**Mutable ka meaning:** Object create hone ke baad uske contents change kar sakte hain.

Example:

```python
languages = ["C", "Python", "Java"]

languages[1] = "C++"

print(languages)
```

Output:

```text
['C', 'C++', 'Java']
```

Existing list modify ho gayi.

String ke saath same operation allowed nahi:

```python
language = "Python"

language[0] = "J"
```

Output:

```text
TypeError: 'str' object does not support item assignment
```

## 🧠 Memory-Level Understanding

```python
numbers = [10, 20, 30]

print(id(numbers))

numbers[0] = 100

print(id(numbers))
print(numbers)
```

List ka object same rehta hai; uske andar stored element reference update hota hai.

`id()` object identity observe karne ka tool hai. Iska numerical output implementation-specific hota hai.

---

# ➕ 7. Adding Elements to Lists

Python list mein elements add karne ke three important methods hain:

1. `append()`
2. `extend()`
3. `insert()`

## 7.1 append()

`append()` list ke end mein exactly one element add karta hai.

```python
numbers = [10, 20, 30]

numbers.append(40)

print(numbers)
```

Output:

```text
[10, 20, 30, 40]
```

### Important: append() vs Nested List

```python
numbers = [10, 20, 30]

numbers.append([40, 50])

print(numbers)
```

Output:

```text
[10, 20, 30, [40, 50]]
```

Notice karo, `[40, 50]` ek single nested element ban gaya.

## 7.2 extend()

`extend()` iterable ke individual elements ko existing list mein add karta hai.

```python
numbers = [10, 20, 30]

numbers.extend([40, 50])

print(numbers)
```

Output:

```text
[10, 20, 30, 40, 50]
```

### append() vs extend()

| append() | extend() |
|---|---|
| One object add karta hai. | Iterable ke elements add karta hai. |
| Nested list create kar sakta hai. | Elements ko individually add karta hai. |
| `append([4,5])` | `extend([4,5])` |

Example:

```python
a = [1, 2]
b = [1, 2]

a.append([3, 4])
b.extend([3, 4])

print(a)
print(b)
```

Output:

```text
[1, 2, [3, 4]]
[1, 2, 3, 4]
```

## 7.3 insert()

`insert()` specified index par element add karta hai.

Syntax:

```python
list_name.insert(index, element)
```

Example:

```python
students = ["Aman", "Rahul", "Priya"]

students.insert(1, "Sneha")

print(students)
```

Output:

```text
['Aman', 'Sneha', 'Rahul', 'Priya']
```

### Practical Example

```python
tasks = ["Study", "Exercise"]

tasks.insert(0, "Wake Up")

print(tasks)
```

Output:

```text
['Wake Up', 'Study', 'Exercise']
```

---

# ➖ 8. Removing Elements from Lists

List se elements remove karne ke different methods hain.

## 8.1 remove()

`remove()` specified value ki first matching occurrence remove karta hai.

```python
numbers = [10, 20, 30, 20, 40]

numbers.remove(20)

print(numbers)
```

Output:

```text
[10, 30, 20, 40]
```

Only first matching `20` remove hua.

Agar value exist nahi karti:

```python
numbers = [10, 20, 30]

numbers.remove(100)
```

Output:

```text
ValueError: list.remove(x): x not in list
```

## 8.2 pop()

`pop()` specified index ka element remove karta hai aur removed element return bhi karta hai.

```python
numbers = [10, 20, 30, 40]

removed = numbers.pop()

print(removed)
print(numbers)
```

Output:

```text
40
[10, 20, 30]
```

By default, `pop()` last element remove karta hai.

Specific index:

```python
numbers = [10, 20, 30, 40]

removed = numbers.pop(1)

print(removed)
print(numbers)
```

Output:

```text
20
[10, 30, 40]
```

Empty list se `pop()` ya invalid index par `pop()` karne se `IndexError` aata hai.

## 8.3 del Statement

`del` specified index ya slice ko delete karta hai.

```python
numbers = [10, 20, 30, 40, 50]

del numbers[1]

print(numbers)
```

Output:

```text
[10, 30, 40, 50]
```

Multiple elements:

```python
numbers = [10, 20, 30, 40, 50]

del numbers[1:4]

print(numbers)
```

Output:

```text
[10, 50]
```

## 8.4 clear()

`clear()` list ke saare elements remove karta hai.

```python
numbers = [10, 20, 30]

numbers.clear()

print(numbers)
```

Output:

```text
[]
```

List object exist karta hai, lekin uske elements remove ho gaye.

## 🧾 Quick Comparison

| Method | Operation | Return |
|---|---|---|
| `remove(x)` | First matching value remove | `None` |
| `pop(i)` | Index se element remove | Removed element |
| `del` | Index/slice delete | No returned value |
| `clear()` | All elements remove | `None` |

---

# 🔍 9. Searching and Counting

Ab maan lo tumhe list mein check karna hai ki koi value exist karti hai ya nahi.

Python mein useful operations available hain.

## 9.1 Membership Operator

```python
languages = ["C", "Python", "Java", "C++"]

print("Python" in languages)
print("Ruby" in languages)
```

Output:

```text
True
False
```

`not in`:

```python
print("Ruby" not in languages)
```

Output:

```text
True
```

## 9.2 index()

`index()` first matching element ka index return karta hai.

```python
numbers = [10, 20, 30, 20, 40]

print(numbers.index(20))
```

Output:

```text
1
```

Value missing hone par `ValueError` aata hai.

## 9.3 count()

`count()` kisi element ki total occurrences count karta hai.

```python
numbers = [10, 20, 30, 20, 20, 40]

print(numbers.count(20))
```

Output:

```text
3
```

### Practical Example: Attendance

```python
attendance = [
    "Present",
    "Absent",
    "Present",
    "Present",
    "Absent"
]

present_count = attendance.count("Present")

print("Present Students:", present_count)
```

Output:

```text
Present Students: 3
```

---

# 🔃 10. Sorting and Reversing Lists

Sorting ka meaning elements ko particular order mein arrange karna.

Generally:

- Ascending order
- Descending order

## 10.1 sort()

`sort()` original list ko in-place sort karta hai.

```python
numbers = [50, 10, 40, 20, 30]

numbers.sort()

print(numbers)
```

Output:

```text
[10, 20, 30, 40, 50]
```

Descending order:

```python
numbers = [50, 10, 40, 20, 30]

numbers.sort(reverse=True)

print(numbers)
```

Output:

```text
[50, 40, 30, 20, 10]
```

## 10.2 sorted()

`sorted()` ek new sorted list return karta hai.

Original list unchanged rehti hai.

```python
numbers = [50, 10, 40, 20, 30]

new_numbers = sorted(numbers)

print("Original:", numbers)
print("Sorted:", new_numbers)
```

Output:

```text
Original: [50, 10, 40, 20, 30]
Sorted: [10, 20, 30, 40, 50]
```

### sort() vs sorted()

| sort() | sorted() |
|---|---|
| List method | Built-in function |
| Original list modify karta hai | New sorted list return karta hai |
| Return value `None` | Sorted list |
| Lists ke liye available | Multiple iterable inputs accept kar sakta hai |

⚠️ Common mistake:

```python
numbers = [30, 10, 20]

result = numbers.sort()

print(result)
```

Output:

```text
None
```

Reason: `sort()` list ko modify karta hai, sorted list return nahi karta.

## 10.3 Sorting with key

Suppose students ke names ko length ke according sort karna hai.

```python
names = ["Aman", "Christopher", "Raj", "Sneha"]

names.sort(key=len)

print(names)
```

Output:

```text
['Raj', 'Aman', 'Sneha', 'Christopher']
```

## 10.4 reverse()

`reverse()` existing list ka order reverse karta hai.

```python
numbers = [10, 20, 30, 40]

numbers.reverse()

print(numbers)
```

Output:

```text
[40, 30, 20, 10]
```

Important distinction:

- `reverse()` current order reverse karta hai.
- `sort(reverse=True)` descending order mein sort karta hai.

Dono same operation nahi hain! 🧠

---

# 🔁 11. Iterating Through Lists

Iteration ka meaning collection ke elements ko one-by-one access karna.

Python mein multiple ways hain.

## 11.1 Using for Loop

```python
languages = ["C", "Python", "Java", "C++"]

for language in languages:
    print(language)
```

Output:

```text
C
Python
Java
C++
```

## 11.2 Using Index and range()

```python
numbers = [10, 20, 30, 40]

for i in range(len(numbers)):
    print(numbers[i])
```

Yahan:

- `len(numbers)` list ki length deta hai.
- `range()` indexes generate karta hai.
- `numbers[i]` element access karta hai.

## 11.3 Using enumerate()

`enumerate()` element ke saath index bhi provide karta hai.

```python
languages = ["C", "Python", "Java"]

for index, language in enumerate(languages):
    print(index, language)
```

Output:

```text
0 C
1 Python
2 Java
```

Starting index change karna:

```python
languages = ["C", "Python", "Java"]

for index, language in enumerate(languages, start=1):
    print(index, language)
```

Output:

```text
1 C
2 Python
3 Java
```

💡 Engineering Tip:

Agar index aur value dono chahiye, toh `enumerate()` usually cleaner approach hai.

## 11.4 Using while Loop

```python
numbers = [10, 20, 30]

i = 0

while i < len(numbers):
    print(numbers[i])
    i += 1
```

---

# 📦 12. Copying Lists

Ab aata hai ek concept jo beginners ko frequently confuse karta hai.

**Assignment karna aur copy karna same nahi hai.**

Let's understand.

## 12.1 Reference Assignment

```python
original = [10, 20, 30]

copied = original

copied[0] = 100

print(original)
print(copied)
```

Output:

```text
[100, 20, 30]
[100, 20, 30]
```

Kyun?

Because `copied = original` ne new list create nahi ki.

Dono variables same list object ko refer kar rahe hain.

Conceptually:

```text
original ─────┐
              ├────> [100, 20, 30]
copied ───────┘
```

## 12.2 Shallow Copy Using copy()

```python
original = [10, 20, 30]

copied = original.copy()

copied[0] = 100

print(original)
print(copied)
```

Output:

```text
[10, 20, 30]
[100, 20, 30]
```

Ab dono independent outer lists hain.

Other shallow-copy methods:

```python
copied = original[:]
```

```python
copied = list(original)
```

## 12.3 Shallow Copy Limitation

Yahan thoda dhyaan dena! 👀

```python
original = [
    [1, 2],
    [3, 4]
]

copied = original.copy()

copied[0][0] = 999

print(original)
print(copied)
```

Output:

```text
[[999, 2], [3, 4]]
[[999, 2], [3, 4]]
```

Outer list copy hui, lekin inner lists shared hain.

Conceptually:

```text
original ─────> Outer List A ───┐
                                ├──> Inner List [999, 2]
copied ───────> Outer List B ───┘
```

Isko **Shallow Copy** kehte hain.

## 12.4 Deep Copy

Agar nested objects bhi independently copy karne hain, toh `copy.deepcopy()` use kar sakte hain.

```python
import copy

original = [
    [1, 2],
    [3, 4]
]

copied = copy.deepcopy(original)

copied[0][0] = 999

print(original)
print(copied)
```

Output:

```text
[[1, 2], [3, 4]]
[[999, 2], [3, 4]]
```

Now nested lists bhi independently copied hain.

### Comparison

| Assignment | Shallow Copy | Deep Copy |
|---|---|---|
| New outer list? | No | Yes | Yes |
| Nested objects copied? | No | No | Recursively copied |
| Shared references? | Yes | Nested objects may be shared | Normally independent copied objects |

Note: Deep copy complex objects ke liye expensive ho sakti hai. Har situation mein deep copy necessary nahi hoti.

---

# 🧮 13. Nested Lists and Matrix Representation

Nested list ka meaning:

**A list containing other lists as elements.**

Example:

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]
```

Isko matrix representation ke liye use kar sakte hain.

Mathematically:

\[
A =
\begin{bmatrix}
1 & 2 & 3 \\
4 & 5 & 6 \\
7 & 8 & 9
\end{bmatrix}
\]

## 13.1 Accessing Nested Elements

Syntax:

```python
matrix[row][column]
```

Example:

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

print(matrix[0][0])
print(matrix[1][2])
print(matrix[2][1])
```

Output:

```text
1
6
8
```

## 13.2 Traversing a Matrix

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

for row in matrix:
    for element in row:
        print(element, end=" ")

    print()
```

Output:

```text
1 2 3
4 5 6
7 8 9
```

## 13.3 Calculating Row Sum

```python
matrix = [
    [10, 20, 30],
    [40, 50, 60],
    [70, 80, 90]
]

for row in matrix:
    print("Row Sum:", sum(row))
```

Output:

```text
Row Sum: 60
Row Sum: 150
Row Sum: 240
```

## ⚠️ Dangerous Nested List Initialization

Ye code dekho:

```python
matrix = [[0] * 3] * 3
```

Beginner ko lag sakta hai ki 3×3 matrix ban gayi.

Lekin problem hai!

All three rows same inner list ko reference karti hain.

```python
matrix[0][0] = 99

print(matrix)
```

Output:

```text
[[99, 0, 0], [99, 0, 0], [99, 0, 0]]
```

😵‍💫 Arre! Ek row change ki aur teeno change ho gayi!

### Correct Approach

```python
matrix = [[0 for _ in range(3)] for _ in range(3)]

matrix[0][0] = 99

print(matrix)
```

Output:

```text
[[99, 0, 0], [0, 0, 0], [0, 0, 0]]
```

Har row ek separate list hai.

**Production code mein nested mutable collections initialize karte waqt references ka behaviour samajhna extremely important hai.**

---

# ⚡ 14. List Comprehension — A Small Preview

List comprehension ek concise way hai new lists create karne ka.

Iska detailed chapter 24 mein aayega. Abhi sirf introduction!

Traditional approach:

```python
squares = []

for number in range(1, 6):
    squares.append(number ** 2)

print(squares)
```

Output:

```text
[1, 4, 9, 16, 25]
```

List comprehension:

```python
squares = [number ** 2 for number in range(1, 6)]

print(squares)
```

Same output!

Syntax:

```python
[expression for item in iterable]
```

Abhi concept identify kar lo. Advanced usage Chapter 24 mein explore karenge. 🚀

---

# ⏱️ 15. Time Complexity of List Operations

Ab engineering mindset activate karo! 🧠

Programming sirf code execute karwana nahi hai. Efficient code likhna bhi important hai.

Python lists dynamic arrays ke roop mein implement hoti hain in CPython.

Common operation complexities:

| Operation | Typical Time Complexity |
|---|---:|
| Index access `a[i]` | O(1) |
| Update `a[i] = x` | O(1) |
| Append `a.append(x)` | Amortized O(1) |
| Pop last element | O(1) |
| Insert at beginning | O(n) |
| Insert in middle | O(n) |
| Delete from beginning | O(n) |
| Membership `x in a` | O(n) |
| `index(x)` | O(n) |
| `count(x)` | O(n) |
| Copy a list | O(n) |
| Sorting | O(n log n) worst case |

### Why is insertion at the beginning O(n)?

Suppose:

```python
numbers = [10, 20, 30, 40, 50]
```

Now:

```python
numbers.insert(0, 5)
```

Existing elements ko shift karna pad sakta hai.

Conceptually:

```text
Before:
[10, 20, 30, 40, 50]

After:
[5, 10, 20, 30, 40, 50]
```

Isi wajah se front insertion O(n) hota hai.

### Why is append amortized O(1)?

Python list internally extra capacity reserve kar sakti hai.

Har append par memory reallocate nahi hoti.

Lekin jab capacity full ho jaati hai, toh larger storage allocate karke existing references copy karne pad sakte hain.

Isliye:

- Individual append kabhi O(n) ho sakta hai.
- Long sequence of appends ka amortized cost O(1) per append hota hai.

### Engineering Insight

Agar application mein frequent insertions/deletions beginning se ho rahi hain, toh list best data structure nahi bhi ho sakti.

Alternative data structures jaise `collections.deque` specific workloads mein better perform kar sakti hain.

---

# 🏢 16. Industry Reality Check — Building a Shopping Cart

Ab textbook se real engineering world mein aate hain! 😎

**Scenario: Hypothetical E-commerce Application**

Imagine karo tum ek shopping application ka cart module develop kar rahe ho.

User products add karta hai:

```python
cart = ["Laptop", "Mouse", "Keyboard"]
```

User ek aur product add karta hai:

```python
cart.append("Monitor")
```

Output:

```text
['Laptop', 'Mouse', 'Keyboard', 'Monitor']
```

User Mouse remove karta hai:

```python
cart.remove("Mouse")
```

Output:

```text
['Laptop', 'Keyboard', 'Monitor']
```

## 🔴 Production Problem

Suppose application repeatedly cart items add aur remove kar rahi hai.

Ek bug report aati hai:

> "I removed one product, but sometimes another product also disappears."

Ab engineer ko kya karna chahiye?

Random code changes? Bilkul nahi! 😂

### Step 1 — Reproduce the Problem

```python
cart = ["Laptop", "Mouse", "Keyboard", "Monitor"]

cart.remove("Mouse")

print(cart)
```

Check karo actual output expected behaviour se match karta hai ya nahi.

### Step 2 — Inspect the Logic

Possible problem:

- Incorrect value removal.
- Duplicate products.
- Shared references.
- Incorrect index handling.
- Mutation during iteration.

Example of a dangerous pattern:

```python
cart = ["Laptop", "Mouse", "Keyboard", "Mouse"]

for item in cart:
    if item == "Mouse":
        cart.remove(item)

print(cart)
```

Output:

```text
['Laptop', 'Keyboard', 'Mouse']
```

Ek Mouse remove hua, doosra reh gaya!

Reason: Iteration ke dauraan list modify ho rahi hai. Elements shift hone se next matching item skip ho sakta hai.

### Step 3 — Design a Safer Solution

Agar all matching elements remove karne hain, toh new filtered list create kar sakte hain:

```python
cart = ["Laptop", "Mouse", "Keyboard", "Mouse"]

cart = [item for item in cart if item != "Mouse"]

print(cart)
```

Output:

```text
['Laptop', 'Keyboard']
```

### Step 4 — Test Edge Cases

Test cases:

| Test Case | Expected Result |
|---|---|
| Remove existing product | Product removed |
| Remove missing product | Defined error handling |
| Remove duplicate products | Correct duplicate policy |
| Empty cart | No unexpected crash |
| Add new product | Product added |
| Add duplicate product | Defined cart behaviour |

### Step 5 — Think Beyond Lists

Real e-commerce cart mein sirf product names store karna enough nahi hai.

Generally cart item ke andar information hoti hai:

- Product ID
- Quantity
- Price
- Variant
- Availability

A list of dictionaries could represent a simple cart:

```python
cart = [
    {
        "product_id": 101,
        "name": "Laptop",
        "quantity": 1,
        "price": 55000
    },
    {
        "product_id": 102,
        "name": "Mouse",
        "quantity": 2,
        "price": 500
    }
]

total = sum(
    item["quantity"] * item["price"]
    for item in cart
)

print("Cart Total:", total)
```

Output:

```text
Cart Total: 56000
```

Production systems mein pricing, currency precision, inventory consistency, concurrency aur database transactions bhi handle karne padte hain.

### 🎯 Industry Lessons

1. Correct data structure choose karna important hai.
2. Mutable objects carefully handle karo.
3. Collection modify karte waqt iteration behaviour samjho.
4. Edge cases test karo.
5. Data model ko real requirements ke according design karo.

**Industry Reality Check complete!** 🫡

---

# 🧪 17. Practical Programming Laboratory

Ab theory ko code mein convert karte hain!

## Lab 1 — Student Marks Analyzer

**Problem:** Student ke marks ki list create karo aur total, average, maximum aur minimum calculate karo.

```python
marks = [85, 90, 78, 92, 88]

total = sum(marks)
average = total / len(marks)

highest = max(marks)
lowest = min(marks)

print("Total:", total)
print("Average:", average)
print("Highest:", highest)
print("Lowest:", lowest)
```

Expected Output:

```text
Total: 433
Average: 86.6
Highest: 92
Lowest: 78
```

## Lab 2 — Remove Duplicates

**Problem:** List se duplicate values remove karo while preserving original order.

```python
numbers = [10, 20, 10, 30, 20, 40, 50, 30]

unique_numbers = []

for number in numbers:
    if number not in unique_numbers:
        unique_numbers.append(number)

print(unique_numbers)
```

Output:

```text
[10, 20, 30, 40, 50]
```

Note: Ye beginner-friendly solution hai. Membership checking ki wajah se worst-case time complexity O(n²) ho sakti hai.

## Lab 3 — Shopping Cart

```python
cart = []

cart.append("Laptop")
cart.append("Mouse")
cart.append("Keyboard")

print("Cart:", cart)

cart.remove("Mouse")

print("Updated Cart:", cart)
```

## Lab 4 — Find Second Largest Distinct Number

```python
numbers = [10, 50, 30, 50, 20, 40]

unique_numbers = sorted(set(numbers))

if len(unique_numbers) >= 2:
    print("Second Largest:", unique_numbers[-2])
else:
    print("Second largest does not exist")
```

Output:

```text
Second Largest: 40
```

Is lab mein `set()` use hua hai, jo next chapter mein detail se study karenge.

## Lab 5 — Matrix Row Sum

```python
matrix = [
    [10, 20, 30],
    [40, 50, 60],
    [70, 80, 90]
]

for index, row in enumerate(matrix):
    print(f"Row {index + 1} Sum:", sum(row))
```

## Lab 6 — Reverse a List Without reverse()

```python
numbers = [10, 20, 30, 40, 50]

reversed_numbers = []

for i in range(len(numbers) - 1, -1, -1):
    reversed_numbers.append(numbers[i])

print(reversed_numbers)
```

Output:

```text
[50, 40, 30, 20, 10]
```

---

# 🎓 18. AKTU Examination Preparation

Exam hall mein examiner ko answer structured aur technically accurate chahiye. Let's prepare! 📚

## Important Theory Questions

### Short Answer Questions

1. Define a Python list.
2. Explain the characteristics of lists.
3. What is mutable data type?
4. Explain positive and negative indexing.
5. What is list slicing?
6. Differentiate between `append()` and `extend()`.
7. Differentiate between `remove()` and `pop()`.
8. Explain `sort()` and `sorted()`.
9. What is a nested list?
10. Explain shallow copy and deep copy.

### Long Answer Questions

1. Explain Python lists with their characteristics and operations.
2. Explain different methods of adding and removing list elements with examples.
3. Explain list indexing and slicing with suitable programs.
4. Explain sorting and searching operations on lists.
5. Explain nested lists and matrix representation with a Python program.
6. Differentiate between assignment, shallow copy and deep copy.

## Important Programming Questions

1. Write a program to find the largest and smallest element in a list.
2. Write a program to calculate the sum and average of list elements.
3. Write a program to reverse a list without using built-in reverse methods.
4. Write a program to remove duplicate elements.
5. Write a program to sort a list in ascending and descending order.
6. Write a program to find the second-largest distinct element.
7. Write a program to merge two lists.
8. Write a program to calculate row-wise sums of a matrix.
9. Write a program to count the occurrences of a particular element.
10. Write a program to find common elements between two lists.

---

# 🧠 19. Interview Preparation

### Q1. Are Python lists mutable?

**Answer:** Yes. Python lists are mutable sequences. Their elements can be added, removed or modified after creation.

### Q2. What is the difference between append() and extend()?

**Answer:** `append()` adds one object as a single element, whereas `extend()` adds elements from an iterable individually.

### Q3. What is the difference between sort() and sorted()?

**Answer:** `sort()` modifies the original list in-place and returns `None`. `sorted()` returns a new sorted list without modifying the original iterable.

### Q4. What is the time complexity of accessing a list element by index?

**Answer:** O(1), because Python lists support direct indexed access.

### Q5. Why is insertion at the beginning O(n)?

**Answer:** Existing elements generally need to be shifted to make room for the new element.

### Q6. What is a shallow copy?

**Answer:** A shallow copy creates a new outer collection but retains references to nested objects.

### Q7. How do you create a deep copy?

**Answer:**

```python
import copy

new_list = copy.deepcopy(original_list)
```

### Q8. Why should we avoid modifying a list during iteration?

**Answer:** Modifying the collection can shift elements and cause elements to be skipped or processed unexpectedly.

### Q9. What is the difference between pop() and remove()?

**Answer:** `pop()` removes an element using its index and returns that element. `remove()` removes the first matching value.

### Q10. Are Python lists implemented as linked lists?

**Answer:** No. In CPython, lists are implemented as dynamic arrays of object references.

---

# 🧩 20. Knowledge Check — MCQs

**Q1. Which symbol is used to create a Python list?**

A. `{}`  
B. `[]`  
C. `()`  
D. `<>`

**Q2. Which method adds one element at the end of a list?**

A. `insert()`  
B. `extend()`  
C. `append()`  
D. `remove()`

**Q3. What is the output?**

```python
a = [10, 20, 30]
a.append([40, 50])

print(len(a))
```

A. 3  
B. 4  
C. 5  
D. 2

**Q4. Which operation returns a new sorted list?**

A. `sort()`  
B. `sorted()`  
C. `reverse()`  
D. `append()`

**Q5. What does `pop()` return?**

A. Always None  
B. Removed element  
C. List length  
D. List index

**Q6. What is the time complexity of indexed list access?**

A. O(n)  
B. O(log n)  
C. O(1)  
D. O(n²)

**Q7. Which method removes all list elements?**

A. `remove()`  
B. `pop()`  
C. `clear()`  
D. `index()`

**Q8. What is the output?**

```python
a = [1, 2, 3]
b = a

b[0] = 100

print(a)
```

A. `[1, 2, 3]`  
B. `[100, 2, 3]`  
C. `[100]`  
D. Error

**Q9. Which method provides index and value together during iteration?**

A. `range()`  
B. `len()`  
C. `enumerate()`  
D. `count()`

**Q10. Which module provides deepcopy()?**

A. `math`  
B. `copy`  
C. `os`  
D. `sys`

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | B |
| Q4 | B |
| Q5 | B |
| Q6 | C |
| Q7 | C |
| Q8 | B |
| Q9 | C |
| Q10 | B |

---

# 🚀 21. Engineering Challenges

Ab thoda serious coding! 😎

Try these without looking at solutions.

### Challenge 1 — Marks Ranking

Given a list of student marks:

```python
marks = [78, 95, 62, 88, 95, 73]
```

Tasks:

- Sort marks in descending order.
- Find highest marks.
- Find lowest marks.
- Calculate average.
- Count how many students scored above 80.

### Challenge 2 — Task Management System

Create a simple task manager using a list.

Features:

- Add a task.
- Remove a task.
- Display all tasks.
- Search for a task.
- Display total pending tasks.

### Challenge 3 — Matrix Transpose

Given:

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6]
]
```

Expected output:

```text
[
    [1, 4],
    [2, 5],
    [3, 6]
]
```

### Challenge 4 — List Rotation

Given:

```python
numbers = [1, 2, 3, 4, 5]
```

Rotate the list right by two positions.

Expected output:

```text
[4, 5, 1, 2, 3]
```

### Challenge 5 — Frequency Analyzer

Given:

```python
numbers = [1, 2, 2, 3, 3, 3, 4, 4, 4, 4]
```

Find the frequency of each distinct element.

Expected result:

```text
1 -> 1
2 -> 2
3 -> 3
4 -> 4
```

---

# 🏁 22. Chapter Mastery Checklist

Before moving to Chapter 11, make sure you can:

- [ ] Explain Python lists.
- [ ] Create empty and populated lists.
- [ ] Access elements using positive and negative indexing.
- [ ] Perform list slicing.
- [ ] Explain list mutability.
- [ ] Use `append()`, `extend()` and `insert()`.
- [ ] Use `remove()`, `pop()`, `del` and `clear()`.
- [ ] Search using `in`, `index()` and `count()`.
- [ ] Sort lists using `sort()` and `sorted()`.
- [ ] Reverse lists correctly.
- [ ] Traverse lists using loops and `enumerate()`.
- [ ] Explain reference assignment.
- [ ] Differentiate shallow and deep copying.
- [ ] Create and traverse nested lists.
- [ ] Represent matrices using nested lists.
- [ ] Explain common list operation complexities.
- [ ] Build a small application using lists.

---

# 🔗 23. References & Further Learning

1. [Python Official Documentation — Data Structures](https://docs.python.org/3/tutorial/datastructures.html)
2. [Python Official Documentation — Built-in Types](https://docs.python.org/3/library/stdtypes.html)
3. [Python Official Documentation — copy Module](https://docs.python.org/3/library/copy.html)
4. [Python Official Documentation — Time Complexity Wiki](https://wiki.python.org/moin/TimeComplexity)

---

# 🎉 Chapter 10 Complete!

Bhai, ab tum sirf variables mein data store nahi kar rahe. Tum collections ko manage karna seekh rahe ho. 🔥

Lists programming ke bahut saare important areas ka foundation hain:

- Data Structures
- Algorithms
- Web Development
- Automation
- Data Processing
- Application Development
- Backend Engineering

Aur ek important baat:

**Good programmer woh nahi jo sirf list ke methods yaad kar le. Good programmer woh hai jo samajhta hai ki kis situation mein list use karni chahiye, kaise use karni chahiye aur kab koi doosra data structure better hoga.** 🧠

## ⏭️ Coming Next: Chapter 11 — Tuples, Sets and Frozen Sets

Next chapter mein hum explore karenge:

- Immutable sequences — Tuples
- Unique collections — Sets
- Immutable sets — Frozen Sets
- Set operations: Union, Intersection, Difference
- Real-world data deduplication and membership checking

**Abhi ke liye: Lists mastered? Toh next chapter mein data collections ka agla level unlock karenge!** 🐍🚀
