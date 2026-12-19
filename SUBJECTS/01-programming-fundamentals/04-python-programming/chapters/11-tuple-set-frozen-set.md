# 🐍 Chapter 11 — Tuples, Sets and Frozen Sets

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 11 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Tuples, Sets, Frozen Sets, Immutability, Set Operations & Practical Data Organisation

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎

Pichhle chapter mein humne Lists padhi thi.

Lists ordered hoti hain, mutable hoti hain aur duplicate elements allow karti hain.

Lekin ab ek interesting engineering question:

**Kya har situation mein List hi use karni chahiye?**

Bilkul nahi!

Imagine karo:

1. Application mein GPS coordinates store karne hain.
2. Student ke unique roll numbers maintain karne hain.
3. System mein duplicate email addresses identify karne hain.
4. Kisi configuration ko accidentally modify hone se protect karna hai.

Kya in sab ke liye List best choice hai?

Not necessarily!

Python humein three useful collection types provide karta hai:

| Collection | Main Property |
|---|---|
| Tuple | Ordered and immutable |
| Set | Unique elements, unordered |
| Frozen Set | Immutable set |

Is chapter ke end tak tum:

- Tuples create aur access kar paoge.
- Tuple packing and unpacking samjhoge.
- Sets create aur manipulate karoge.
- Union, intersection, difference perform karoge.
- Frozen sets use karoge.
- Mutable aur immutable collections differentiate karoge.
- Correct collection select karne ki engineering judgement develop karoge.

Chalo shuru karte hain! 🚀

---

# 📦 2. Introduction to Tuples

## 2.1 What Is a Tuple?

Python mein **Tuple ek ordered, immutable collection of elements hoti hai.**

Simple language mein:

Tuple ek collection hai jisme multiple values store kar sakte hain, lekin tuple create hone ke baad uske elements ko directly modify, add ya remove nahi kar sakte.

Example:

```python
coordinates = (10, 20)

print(coordinates)
```

Output:

```text
(10, 20)
```

Yahan two elements hain:

- First element: 10
- Second element: 20

Tuple indexing support karti hai, lekin item assignment allow nahi karti.

## 2.2 Characteristics of Tuples

| Property | Explanation |
|---|---|
| Ordered | Element sequence maintain hota hai. |
| Immutable | Elements ko directly modify nahi kar sakte. |
| Indexed | Elements index se access hote hain. |
| Duplicates | Duplicate values allowed hain. |
| Heterogeneous | Different data types store kar sakti hai. |
| Iterable | Loops se traverse kar sakte hain. |
| Hashability | Suitable conditions mein tuple hashable ho sakti hai. |

Example:

```python
student = ("Aman", 101, 85.5, True)

print(student)
```

Output:

```text
('Aman', 101, 85.5, True)
```

Ek tuple mein different data types store ho sakte hain.

---

# 🏗️ 3. Creating Tuples

Tuples create karne ke multiple methods hain.

## 3.1 Using Parentheses

```python
numbers = (10, 20, 30, 40)

print(numbers)
```

Output:

```text
(10, 20, 30, 40)
```

## 3.2 Without Parentheses

Python mein commas tuple packing perform karte hain.

```python
numbers = 10, 20, 30, 40

print(numbers)
print(type(numbers))
```

Output:

```text
(10, 20, 30, 40)
<class 'tuple'>
```

Notice karo, parentheses compulsory nahi hain.

## 3.3 Empty Tuple

```python
empty_tuple = ()

print(empty_tuple)
print(type(empty_tuple))
```

Output:

```text
()
<class 'tuple'>
```

## 3.4 Single-Element Tuple

Yahan beginners ka ek common trap hai! 😂

```python
a = (10)

print(type(a))
```

Output:

```text
<class 'int'>
```

Arre bhai! Tuple banayi thi, integer kaise ban gaya? 💀

Reason: Parentheses grouping ke liye bhi use hote hain. Single-element tuple create karne ke liye comma necessary hai.

Correct:

```python
a = (10,)

print(a)
print(type(a))
```

Output:

```text
(10,)
<class 'tuple'>
```

**Exam Tip:** Single-element tuple mein trailing comma important hai.

## 3.5 Using tuple() Constructor

```python
numbers = tuple([10, 20, 30])

print(numbers)
```

Output:

```text
(10, 20, 30)
```

String se tuple:

```python
characters = tuple("PYTHON")

print(characters)
```

Output:

```text
('P', 'Y', 'T', 'H', 'O', 'N')
```

`tuple()` kisi iterable ke elements se tuple create karta hai.

---

# 🔢 4. Tuple Indexing and Slicing

Tuple ordered hoti hai, isliye indexing aur slicing support karti hai.

## 4.1 Positive Indexing

```python
languages = ("C", "Python", "Java", "C++")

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

Indexing zero se start hoti hai.

## 4.2 Negative Indexing

```python
languages = ("C", "Python", "Java", "C++")

print(languages[-1])
print(languages[-2])
```

Output:

```text
C++
Java
```

## 4.3 Tuple Slicing

Syntax:

```python
tuple_name[start:stop:step]
```

Example:

```python
numbers = (10, 20, 30, 40, 50, 60)

print(numbers[1:4])
print(numbers[:3])
print(numbers[2:])
print(numbers[::-1])
```

Output:

```text
(20, 30, 40)
(10, 20, 30)
(30, 40, 50, 60)
(60, 50, 40, 30, 20, 10)
```

Slicing original tuple ko modify nahi karti.

---

# 🔒 5. Tuple Immutability

Ab aata hai Tuple ka sabse important feature!

**Tuple immutable hoti hai.**

Matlab tuple ke existing elements ko directly replace nahi kar sakte.

Example:

```python
numbers = (10, 20, 30)

numbers[0] = 100
```

Output:

```text
TypeError: 'tuple' object does not support item assignment
```

Python modification allow nahi karta.

## 5.1 Why Immutability Matters?

Imagine karo application mein geographical coordinates store hain:

```python
location = (28.6139, 77.2090)
```

Coordinates ko accidentally modify nahi hona chahiye.

Tuple is type ke fixed records represent karne ke liye useful ho sakti hai.

Lekin ek important distinction:

**Immutability ka matlab deep immutability nahi hota.**

Example:

```python
data = ([10, 20], 30)

data[0][0] = 999

print(data)
```

Output:

```text
([999, 20], 30)
```

Surprised? 😄

Tuple ka structure immutable hai, lekin uske andar stored list mutable hai.

Tum:

```python
data[0] = [1, 2]
```

nahi kar sakte.

Lekin inner list modify kar sakte ho.

### Memory Concept

```text
Tuple
  |
  |----> List [999, 20]
  |
  |----> Integer 30
```

Tuple ke element references change nahi hue. Referenced list ka content change hua.

---

# 🔄 6. Tuple Packing and Unpacking

Python mein multiple values ko tuple mein combine karna **Tuple Packing** kehlata hai.

Tuple ke elements ko separate variables mein assign karna **Tuple Unpacking** kehlata hai.

## 6.1 Tuple Packing

```python
student = "Aman", 101, 85.5

print(student)
```

Output:

```text
('Aman', 101, 85.5)
```

Multiple values ek tuple mein pack ho gayi.

## 6.2 Tuple Unpacking

```python
student = ("Aman", 101, 85.5)

name, roll_number, marks = student

print(name)
print(roll_number)
print(marks)
```

Output:

```text
Aman
101
85.5
```

Python corresponding values variables mein assign karta hai.

## 6.3 Unpacking with Asterisk

Suppose:

```python
numbers = (10, 20, 30, 40, 50)

first, *middle, last = numbers

print(first)
print(middle)
print(last)
```

Output:

```text
10
[20, 30, 40]
50
```

Notice karo:

- `first` first value leta hai.
- `last` last value leta hai.
- `middle` remaining values ki list receive karta hai.

## 6.4 Swapping Variables

Tuple unpacking ka ek interesting application:

```python
a = 10
b = 20

a, b = b, a

print(a)
print(b)
```

Output:

```text
20
10
```

Python mein temporary variable create kiye bina swapping possible hai.

---

# 🛠️ 7. Tuple Methods and Operations

Tuples immutable hoti hain, lekin iska matlab ye nahi ki unke saath operations nahi kar sakte.

## 7.1 count()

`count()` kisi element ki occurrences count karta hai.

```python
numbers = (10, 20, 10, 30, 10, 40)

print(numbers.count(10))
```

Output:

```text
3
```

## 7.2 index()

`index()` first matching element ka index return karta hai.

```python
numbers = (10, 20, 30, 40)

print(numbers.index(30))
```

Output:

```text
2
```

Value absent hone par `ValueError` aata hai.

## 7.3 Concatenation

```python
a = (10, 20)
b = (30, 40)

result = a + b

print(result)
```

Output:

```text
(10, 20, 30, 40)
```

Ye original tuples modify nahi karta. New tuple create hoti hai.

## 7.4 Repetition

```python
numbers = (1, 2)

result = numbers * 3

print(result)
```

Output:

```text
(1, 2, 1, 2, 1, 2)
```

## 7.5 Membership

```python
languages = ("C", "Python", "Java")

print("Python" in languages)
print("Ruby" not in languages)
```

Output:

```text
True
True
```

## 7.6 Iteration

```python
languages = ("C", "Python", "Java")

for language in languages:
    print(language)
```

Output:

```text
C
Python
Java
```

---

# ⚖️ 8. List vs Tuple

Ab examiner ka favourite comparison! 📚

| Feature | List | Tuple |
|---|---|---|
| Syntax | `[ ]` | `( )` |
| Ordered | Yes | Yes |
| Mutable | Yes | No |
| Duplicates | Allowed | Allowed |
| Indexing | Supported | Supported |
| Slicing | Supported | Supported |
| append() | Available | Not available |
| remove() | Available | Not available |
| count() | Available | Available |
| index() | Available | Available |
| Hashable | No | Sometimes |

## When Should You Use a List?

- Collection frequently change hoti ho.
- Elements add/remove karne hon.
- Dynamic task management.
- Shopping cart.
- Student marks collection.

## When Should You Use a Tuple?

- Fixed record represent karna ho.
- Coordinates store karne hon.
- Function se multiple values return karni hon.
- Data structure immutable rakhna ho.
- Hashable composite key ki requirement ho, provided all elements are hashable.

**Important:** Tuple automatically every situation mein list se faster ya memory-efficient hogi, aisa universal guarantee nahi hai. Performance actual workload aur Python implementation par depend karti hai.

---

# 🧩 9. Introduction to Sets

Ab entry hoti hai Python Set ki! 😎

Suppose tumhare paas data hai:

```python
numbers = [10, 20, 10, 30, 20, 40, 10]
```

Tumhe sirf unique values chahiye.

List mein duplicates hain.

Manually duplicate remove karna possible hai, lekin Python ek dedicated collection provide karta hai: **Set**.

## 9.1 What Is a Set?

Python mein **Set ek mutable collection hai jo unique, hashable elements store karti hai.**

Example:

```python
numbers = {10, 20, 30, 40}

print(numbers)
```

Output:

```text
{40, 10, 20, 30}
```

Displayed order different ho sakta hai.

Set duplicate elements allow nahi karti.

```python
numbers = {10, 20, 10, 30, 20}

print(numbers)
```

Output:

```text
{10, 20, 30}
```

Duplicates automatically eliminate ho gaye.

## 9.2 Characteristics of Sets

| Property | Explanation |
|---|---|
| Unique elements | Duplicate values store nahi hoti. |
| Unordered | Positional indexing available nahi hoti. |
| Mutable | Elements add/remove kar sakte hain. |
| Hash-based | Membership checking generally efficient hoti hai. |
| Hashable elements | Elements hashable hone chahiye. |
| No indexing | `set[0]` allowed nahi hai. |

Set order ko rely karke program design mat karna.

---

# 🏗️ 10. Creating Sets

## 10.1 Using Curly Braces

```python
numbers = {10, 20, 30, 40}

print(numbers)
```

## 10.2 Using set() Constructor

```python
numbers = set([10, 20, 30, 20])

print(numbers)
```

Output:

```text
{10, 20, 30}
```

## 10.3 Empty Set

Yahan ek important trap hai!

```python
data = {}

print(type(data))
```

Output:

```text
<class 'dict'>
```

Empty curly braces dictionary create karte hain, set nahi!

Correct:

```python
data = set()

print(type(data))
```

Output:

```text
<class 'set'>
```

**Exam Tip:** Empty set create karne ke liye `set()` use karo.

## 10.4 Set from String

```python
characters = set("PROGRAMMING")

print(characters)
```

Output mein unique characters honge.

Order guaranteed nahi hai.

---

# ➕ 11. Adding Elements to Sets

Set mein elements add karne ke two important methods hain.

## 11.1 add()

Single element add karta hai.

```python
numbers = {10, 20, 30}

numbers.add(40)

print(numbers)
```

Output:

```text
{10, 20, 30, 40}
```

Existing element add karne par duplicate create nahi hota.

```python
numbers = {10, 20, 30}

numbers.add(20)

print(numbers)
```

Output:

```text
{10, 20, 30}
```

## 11.2 update()

Multiple elements add karta hai.

```python
numbers = {10, 20}

numbers.update([30, 40, 50])

print(numbers)
```

Output:

```text
{10, 20, 30, 40, 50}
```

Multiple iterables bhi provide kar sakte hain:

```python
numbers = {1, 2}

numbers.update([3, 4], (5, 6))

print(numbers)
```

Output mein 1 se 6 tak unique values hongi.

### add() vs update()

| add() | update() |
|---|---|
| One element add karta hai | Iterable ke elements add karta hai |
| `add(10)` | `update([10, 20])` |

---

# ➖ 12. Removing Elements from Sets

Python sets mein multiple removal methods hain.

## 12.1 remove()

```python
numbers = {10, 20, 30}

numbers.remove(20)

print(numbers)
```

Output:

```text
{10, 30}
```

Agar element absent hai, toh `KeyError` raise hota hai.

## 12.2 discard()

```python
numbers = {10, 20, 30}

numbers.discard(100)

print(numbers)
```

Output:

```text
{10, 20, 30}
```

Missing element par error nahi aata.

## 12.3 pop()

```python
numbers = {10, 20, 30}

removed = numbers.pop()

print("Removed:", removed)
print("Remaining:", numbers)
```

`pop()` set se ek arbitrary element remove karke return karta hai.

**Important:** Set ka `pop()` list ke `pop()` jaisa last element remove nahi karta.

Empty set par `pop()` karne se `KeyError` aata hai.

## 12.4 clear()

```python
numbers = {10, 20, 30}

numbers.clear()

print(numbers)
```

Output:

```text
set()
```

### Comparison

| Method | Missing Element Behaviour |
|---|---|
| `remove(x)` | KeyError |
| `discard(x)` | No error |
| `pop()` | Empty set par KeyError |
| `clear()` | All elements remove |

---

# 🔍 13. Membership Testing in Sets

Set ka major advantage membership testing hai.

```python
languages = {"Python", "Java", "C++"}

print("Python" in languages)
print("Ruby" in languages)
```

Output:

```text
True
False
```

Hash-based implementation ke kaaran membership testing average case mein O(1) hoti hai.

Worst-case behaviour collisions aur implementation details par depend karta hai.

### Practical Example: Unique User IDs

```python
registered_users = {101, 102, 103, 104}

user_id = 103

if user_id in registered_users:
    print("User already registered")
else:
    print("New user")
```

Output:

```text
User already registered
```

---

# 🧮 14. Mathematical Set Operations

Ab aata hai Python Sets ka most powerful part! 🔥

Mathematics mein sets ke beech different operations perform karte hain.

Python bhi same operations support karta hai.

Consider:

```python
A = {1, 2, 3, 4, 5}
B = {4, 5, 6, 7, 8}
```

## 14.1 Union

Union dono sets ke all unique elements return karta hai.

Mathematical notation:

\[
A \cup B
\]

Python:

```python
A = {1, 2, 3, 4, 5}
B = {4, 5, 6, 7, 8}

result = A.union(B)

print(result)
```

Output:

```text
{1, 2, 3, 4, 5, 6, 7, 8}
```

Operator alternative:

```python
result = A | B
```

## 14.2 Intersection

Intersection common elements return karta hai.

Mathematical notation:

\[
A \cap B
\]

Python:

```python
result = A.intersection(B)

print(result)
```

Output:

```text
{4, 5}
```

Operator:

```python
result = A & B
```

## 14.3 Difference

Difference first set ke woh elements return karta hai jo second set mein present nahi hain.

Mathematical notation:

\[
A - B
\]

Python:

```python
print(A.difference(B))
```

Output:

```text
{1, 2, 3}
```

Reverse:

```python
print(B.difference(A))
```

Output:

```text
{6, 7, 8}
```

Notice karo:

\[
A-B \neq B-A
\]

Difference operation directional hai.

## 14.4 Symmetric Difference

Symmetric difference un elements ko return karta hai jo exactly ek set mein present hain, dono mein common nahi.

Mathematical notation:

\[
A \triangle B
\]

Python:

```python
result = A.symmetric_difference(B)

print(result)
```

Output:

```text
{1, 2, 3, 6, 7, 8}
```

Operator:

```python
result = A ^ B
```

## Quick Comparison

| Operation | Mathematical Symbol | Python Operator |
|---|---|---|
| Union | ∪ | `\|` |
| Intersection | ∩ | `&` |
| Difference | − | `-` |
| Symmetric Difference | △ | `^` |

---

# 🔗 15. Set Relationships

Sets ke beech relationship bhi check kar sakte hain.

## 15.1 Subset

Agar set A ka every element set B mein present hai, toh A, B ka subset hai.

\[
A \subseteq B
\]

Python:

```python
A = {1, 2}
B = {1, 2, 3, 4}

print(A.issubset(B))
```

Output:

```text
True
```

Operator:

```python
print(A <= B)
```

## 15.2 Proper Subset

A proper subset mein A, B ka subset hota hai aur A aur B equal nahi hote.

```python
A = {1, 2}
B = {1, 2, 3}

print(A < B)
```

Output:

```text
True
```

## 15.3 Superset

Agar B ke saare elements A mein present hain, toh A, B ka superset hai.

```python
A = {1, 2, 3, 4}
B = {1, 2}

print(A.issuperset(B))
```

Output:

```text
True
```

Operator:

```python
print(A >= B)
```

## 15.4 Disjoint Sets

Do sets disjoint hain agar unmein koi common element nahi hai.

```python
A = {1, 2, 3}
B = {4, 5, 6}

print(A.isdisjoint(B))
```

Output:

```text
True
```

---

# 🧊 16. Introduction to Frozen Sets

Ab third collection type!

**Frozen Set = Immutable Set.**

Normal set mutable hoti hai.

Frozen set immutable hoti hai.

Example:

```python
numbers = frozenset([10, 20, 30])

print(numbers)
```

Output:

```text
frozenset({10, 20, 30})
```

Frozen set:

- Unique elements store karti hai.
- Unordered hoti hai.
- Indexing support nahi karti.
- Elements add/remove nahi kar sakte.
- Hashable hoti hai, provided its elements are hashable.
- Dictionary key ke roop mein use ho sakti hai.

## 16.1 Creating Frozen Sets

```python
numbers = frozenset([1, 2, 3, 4])

print(numbers)
```

Empty frozen set:

```python
empty = frozenset()

print(empty)
```

## 16.2 Immutability

```python
numbers = frozenset([10, 20, 30])

numbers.add(40)
```

Output:

```text
AttributeError
```

Frozen set mein `add()` method available nahi hota.

Similarly:

```python
numbers.remove(20)
```

Allowed nahi hai.

## 16.3 Supported Operations

Frozen sets immutable hain, lekin set operations support karti hain.

```python
A = frozenset([1, 2, 3])
B = frozenset([3, 4, 5])

print(A.union(B))
print(A.intersection(B))
print(A.difference(B))
print(A.symmetric_difference(B))
```

Output:

```text
frozenset({1, 2, 3, 4, 5})
frozenset({3})
frozenset({1, 2})
frozenset({1, 2, 4, 5})
```

Operations original frozen sets ko modify nahi karte.

## 16.4 Frozen Set as Dictionary Key

Normal mutable set hashable nahi hoti.

Frozen set hashable hoti hai, so it can be used as a dictionary key.

```python
permissions = {
    frozenset(["read", "write"]): "Editor",
    frozenset(["read"]): "Viewer"
}

print(permissions[frozenset(["read"])])
```

Output:

```text
Viewer
```

Interesting, right? 😎

---

# ⚖️ 17. Set vs Frozen Set

| Feature | Set | Frozen Set |
|---|---|---|
| Mutable | Yes | No |
| Unique elements | Yes | Yes |
| Ordered | No | No |
| Indexing | No | No |
| add() | Yes | No |
| remove() | Yes | No |
| Union | Yes | Yes |
| Intersection | Yes | Yes |
| Hashable | No | Yes, if elements are hashable |
| Dictionary key | No | Yes, if hashable |

### When to Use Set?

- Duplicate removal.
- Fast membership checking.
- Unique identifiers.
- Mathematical set operations.
- Dynamic collection management.

### When to Use Frozen Set?

- Immutable collection of unique values.
- Dictionary keys.
- Set elements.
- Data ko modification se protect karna.

---

# 🧠 18. Hashability — An Important Concept

Ab ek technical concept samajhte hain.

Python sets aur dictionaries hash-based data structures hain.

Inmein elements ko identify karne ke liye hash value use hoti hai.

**Hashable object** generally woh object hota hai jiska hash value uski lifetime ke dauraan stable rehta hai aur jo equality comparison support karta hai.

Python mein common hashable types:

- Integer
- Float
- String
- Boolean
- Suitable tuples
- Frozen sets

Common unhashable types:

- List
- Dictionary
- Set

Example:

```python
numbers = {10, 20, 30}

numbers.add([40, 50])
```

Output:

```text
TypeError: unhashable type: 'list'
```

Reason: List mutable hoti hai aur unhashable hai.

Tuple ka case:

```python
data = {(10, 20), (30, 40)}

print(data)
```

Valid hai, kyunki integers hashable hain aur tuple ke saare elements hashable hain.

But:

```python
data = {(10, [20, 30])}
```

Invalid hai, kyunki tuple ke andar list present hai.

**Important Rule:** Tuple tabhi hashable hoti hai jab uske saare elements hashable hon.

---

# ⚡ 19. Time Complexity of Sets and Tuples

Ab complexity comparison karte hain.

## Tuple Complexity

| Operation | Typical Time Complexity |
|---|---:|
| Index access | O(1) |
| Iteration | O(n) |
| Membership | O(n) |
| count() | O(n) |
| index() | O(n) |
| Concatenation | O(n + m) |
| Slicing | O(k) |

Here:

- n = first tuple length
- m = second tuple length
- k = resulting slice length

## Set Complexity

| Operation | Average Time Complexity |
|---|---:|
| Add element | O(1) |
| Remove element | O(1) |
| Membership | O(1) |
| Discard | O(1) |
| Union | O(n + m) |
| Intersection | Generally proportional to the smaller set's size |
| Difference | Generally proportional to the first set's size |

Set operations ke worst-case complexities collisions aur implementation behaviour ki wajah se different ho sakte hain.

### Engineering Insight

Agar tumhe repeatedly check karna hai ki user ID already registered hai ya nahi, toh list ke comparison mein set better choice ho sakti hai.

Example:

```python
registered_ids = {101, 102, 103, 104, 105}

if 103 in registered_ids:
    print("Already registered")
```

Average membership complexity: O(1).

---

# 🏢 20. Industry Reality Check — User Access Management

Ab ek practical engineering scenario! 🚀

**Scenario: Hypothetical Software Application**

Imagine karo tum ek application ka access management module bana rahe ho.

Application mein users ke different permissions hain:

- Read
- Write
- Delete
- Execute

Tumhe user permissions manage karni hain.

## Step 1 — Store Permissions

```python
user_permissions = {"read", "write"}

print(user_permissions)
```

Set useful hai because duplicate permissions ki requirement nahi hai.

## Step 2 — Add Permission

```python
user_permissions.add("execute")

print(user_permissions)
```

## Step 3 — Check Permission

```python
if "write" in user_permissions:
    print("Write access granted")
else:
    print("Access denied")
```

## Step 4 — Compare Permissions

Suppose required permissions:

```python
required_permissions = {"read", "write"}
```

Check karo user ke paas saari required permissions hain ya nahi:

```python
if required_permissions.issubset(user_permissions):
    print("All required permissions available")
else:
    print("Missing permissions")
```

## Step 5 — Protect a Permission Configuration

Agar kisi configuration ko immutable representation mein rakhna hai:

```python
default_permissions = frozenset({
    "read",
    "write"
})
```

Frozen set accidental modification prevent karti hai.

## 🔴 Possible Production Problems

1. Duplicate permissions accidentally store ho rahe hain.
2. Access check inefficient hai.
3. Permissions unexpectedly modify ho rahi hain.
4. Required aur granted permissions correctly compare nahi ho rahi hain.
5. Application ke different modules inconsistent permission formats use kar rahe hain.

## 🛠️ Engineering Solution

- Unique permissions ke liye set use karo.
- Immutable permission configuration ke liye frozen set consider karo.
- Membership checks use karo.
- Input validation implement karo.
- Authorization decisions ke liye proper security tests likho.

### Important Security Warning

Sirf Python set ya frozen set use karne se application secure nahi ho jaati.

Real authorization systems mein server-side identity verification, role policies, permission checks, audit logging aur access-control testing bhi necessary hain.

**Data structure ek tool hai, complete security architecture nahi.** 🔐

---

# 🧪 21. Practical Programming Laboratory

Ab coding practice ka time! 💻

## Lab 1 — Remove Duplicates Using Set

```python
numbers = [10, 20, 10, 30, 20, 40]

unique_numbers = set(numbers)

print(unique_numbers)
```

Note: Set original order preserve karne ki guarantee nahi deti.

## Lab 2 — Find Common Elements

```python
students_python = {"Aman", "Rahul", "Sneha", "Priya"}

students_java = {"Rahul", "Priya", "Rohan"}

common = students_python.intersection(students_java)

print(common)
```

Output:

```text
{'Rahul', 'Priya'}
```

## Lab 3 — Union of Two Sets

```python
A = {1, 2, 3}
B = {3, 4, 5}

print(A | B)
```

Output:

```text
{1, 2, 3, 4, 5}
```

## Lab 4 — Find Unique Characters

```python
text = "programming"

unique_characters = set(text)

print(unique_characters)
```

Output order guaranteed nahi hai.

## Lab 5 — Tuple Unpacking

```python
student = ("Aman", 101, 89.5)

name, roll_number, marks = student

print("Name:", name)
print("Roll Number:", roll_number)
print("Marks:", marks)
```

## Lab 6 — Frozen Set as Dictionary Key

```python
role_permissions = {
    frozenset({"read"}): "Viewer",
    frozenset({"read", "write"}): "Editor"
}

role = role_permissions[frozenset({"read", "write"})]

print(role)
```

Output:

```text
Editor
```

---

# 🎓 22. AKTU Examination Preparation

Exam hall mein definitions, differences aur programs properly present karna. 📚

## Important Short Questions

1. Define Tuple.
2. What is Tuple immutability?
3. Explain Tuple packing and unpacking.
4. What is a Set?
5. Why does a Set not allow duplicate elements?
6. What is an empty set?
7. Differentiate between `remove()` and `discard()`.
8. Define Frozen Set.
9. What is hashability?
10. What is a subset?
11. What is a superset?
12. What are disjoint sets?

## Important Long Questions

1. Explain Tuples with their characteristics and operations.
2. Explain Tuple packing and unpacking with examples.
3. Explain Sets and their operations with suitable Python programs.
4. Explain Union, Intersection, Difference and Symmetric Difference.
5. Differentiate between List, Tuple and Set.
6. Explain Frozen Sets and their applications.
7. Explain the concept of hashability in Python.
8. Compare Set and Frozen Set.

## Important Programming Questions

1. Write a Python program to create and display a tuple.
2. Write a program to count occurrences of an element in a tuple.
3. Write a program to demonstrate tuple unpacking.
4. Write a program to remove duplicate elements from a list using a set.
5. Write a program to find union and intersection of two sets.
6. Write a program to find difference between two sets.
7. Write a program to check whether one set is a subset of another.
8. Write a program to create a frozen set.
9. Write a program to find common students enrolled in two courses.
10. Write a program to identify unique characters in a string.

---

# 🎤 23. Interview Preparation

### Q1. What is the difference between a List and Tuple?

**Answer:** Both are ordered collections. Lists are mutable, whereas tuples are immutable.

### Q2. Why is a Tuple immutable?

**Answer:** Tuple elements cannot be reassigned, added or removed after creation. This makes tuples suitable for representing fixed collections of references.

### Q3. How do you create a single-element tuple?

**Answer:**

```python
value = (10,)
```

Trailing comma is necessary.

### Q4. What is tuple unpacking?

**Answer:** Tuple unpacking assigns tuple elements to separate variables.

### Q5. What is a Set?

**Answer:** A set is a mutable collection of unique hashable elements.

### Q6. Does a Set maintain insertion order?

**Answer:** No. Python sets are unordered collections. Their iteration order should not be relied upon.

### Q7. Why can't we store a List inside a Set?

**Answer:** Lists are unhashable because they are mutable. Set elements must be hashable.

### Q8. What is the difference between remove() and discard()?

**Answer:** `remove()` raises `KeyError` if the element is absent, whereas `discard()` does not raise an error.

### Q9. What is a Frozen Set?

**Answer:** A frozen set is an immutable set of unique hashable elements. It supports set operations and is hashable.

### Q10. Can a Tuple contain a List?

**Answer:** Yes. However, the inner list remains mutable even though the tuple structure is immutable.

### Q11. Can a Frozen Set be used as a Dictionary key?

**Answer:** Yes, because a frozen set is hashable when its elements are hashable.

### Q12. Which is better for membership testing: List or Set?

**Answer:** Sets generally provide average O(1) membership testing, whereas lists require O(n) linear searching.

---

# 🧩 24. Knowledge Check — MCQs

**Q1. Which collection is immutable and ordered?**

A. List  
B. Set  
C. Tuple  
D. Dictionary

**Q2. How do you create a single-element tuple?**

A. `(10)`  
B. `(10,)`  
C. `[10]`  
D. `{10}`

**Q3. Which method creates an empty set?**

A. `{}`  
B. `[]`  
C. `()`  
D. `set()`

**Q4. Which collection removes duplicate elements automatically?**

A. List  
B. Tuple  
C. Set  
D. String

**Q5. Which method adds one element to a set?**

A. `append()`  
B. `add()`  
C. `insert()`  
D. `extend()`

**Q6. Which operation finds common elements?**

A. Union  
B. Difference  
C. Intersection  
D. Symmetric Difference

**Q7. Which collection is immutable and hashable when its elements are hashable?**

A. List  
B. Set  
C. Frozen Set  
D. Dictionary

**Q8. What happens when `remove()` is used for a missing set element?**

A. Nothing  
B. KeyError  
C. IndexError  
D. TypeError

**Q9. Which data type cannot be directly stored as a set element?**

A. Integer  
B. String  
C. Tuple of hashable elements  
D. List

**Q10. Which method checks whether one set is a subset of another?**

A. `issubset()`  
B. `issuperset()`  
C. `isdisjoint()`  
D. `intersection()`

## Answer Key

| Question | Answer |
|---|---|
| Q1 | C |
| Q2 | B |
| Q3 | D |
| Q4 | C |
| Q5 | B |
| Q6 | C |
| Q7 | C |
| Q8 | B |
| Q9 | D |
| Q10 | A |

---

# 🚀 25. Engineering Challenges

Ab actual problem-solving! 😎

In challenges ko independently solve karna.

## Challenge 1 — Unique Student Registration

Given:

```python
registered_students = [101, 102, 103, 101, 104, 102]
```

Tasks:

- Convert into a set.
- Count unique students.
- Check whether student 103 exists.
- Add student 105.

## Challenge 2 — Course Enrollment Analysis

Given:

```python
python_students = {101, 102, 103, 104}
java_students = {103, 104, 105, 106}
```

Find:

1. Students enrolled in either course.
2. Students enrolled in both courses.
3. Students enrolled only in Python.
4. Students enrolled in exactly one course.

## Challenge 3 — Tuple-Based Student Record

Create a tuple containing:

- Student name
- Roll number
- Course
- Marks

Unpack the tuple and display the information.

## Challenge 4 — Duplicate Character Detection

Given:

```python
text = "engineering"
```

Find:

- Unique characters.
- Duplicate characters.
- Number of unique characters.

## Challenge 5 — Permission Comparison

Given:

```python
required = {"read", "write"}

available = {"read", "write", "execute"}
```

Check:

- Whether all required permissions exist.
- Which extra permissions are available.
- Whether the sets are equal.

## Challenge 6 — Immutable Configuration

Create a frozen set of allowed application modes.

Attempt to modify it and observe the result.

Then use it as a dictionary key.

---

# 🏁 26. Chapter Mastery Checklist

Before moving to Chapter 12, confirm that you can:

- [ ] Define a Tuple.
- [ ] Create empty and single-element tuples.
- [ ] Perform indexing and slicing.
- [ ] Explain tuple immutability.
- [ ] Perform tuple packing and unpacking.
- [ ] Use `count()` and `index()`.
- [ ] Differentiate List and Tuple.
- [ ] Define a Set.
- [ ] Create empty and populated sets.
- [ ] Add elements using `add()` and `update()`.
- [ ] Remove elements using `remove()`, `discard()` and `pop()`.
- [ ] Perform Union and Intersection.
- [ ] Perform Difference and Symmetric Difference.
- [ ] Check subset and superset relationships.
- [ ] Explain disjoint sets.
- [ ] Define Frozen Set.
- [ ] Explain hashability.
- [ ] Understand Set and Frozen Set complexity.
- [ ] Choose the correct collection for a practical problem.

---

# 🔗 27. References & Further Learning

1. [Python Official Documentation — Tuples and Sequences](https://docs.python.org/3/tutorial/datastructures.html#tuples-and-sequences)
2. [Python Official Documentation — Sets](https://docs.python.org/3/tutorial/datastructures.html#sets)
3. [Python Official Documentation — Built-in Types](https://docs.python.org/3/library/stdtypes.html)
4. [Python Official Documentation — Hashing](https://docs.python.org/3/glossary.html#term-hashable)

---

# 🎉 Chapter 11 Complete!

Bhaiiiii! 🔥

Aaj tumne teen important collection types master kiye:

- Tuple — Fixed ordered collection.
- Set — Unique elements ka collection.
- Frozen Set — Immutable unique collection.

Lekin sabse important learning ye hai:

**A good engineer doesn't select a data structure just because it is available. A good engineer selects it according to the problem's requirements.** 🧠

Remember:

- Data modify karna hai? List ya Set consider karo.
- Fixed ordered data chahiye? Tuple consider karo.
- Unique elements aur fast membership checking chahiye? Set consider karo.
- Immutable unique collection chahiye? Frozen Set consider karo.

## ⏭️ Coming Next: Chapter 12 — Dictionaries and Data Organisation

Next chapter mein hum explore karenge:

- Key-value pairs.
- Dictionary creation.
- Accessing and updating values.
- Adding and deleting entries.
- Dictionary methods.
- Nested dictionaries.
- Dictionary traversal.
- Real-world data modelling.

Aur haan, Dictionary Python backend development, APIs, configuration systems aur JSON data handling mein extremely important hai.

**Abhi ke liye, code likho, experiments karo aur collections ko sirf yaad nahi — samajh kar use karo!** 🐍💻❤️
