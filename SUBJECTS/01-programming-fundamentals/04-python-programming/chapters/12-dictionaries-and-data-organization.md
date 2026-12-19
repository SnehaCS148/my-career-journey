# 🐍 Chapter 12 — Dictionaries and Data Organisation

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 12 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Dictionaries, Key-Value Pairs, Dictionary Operations, Nested Dictionaries & Data Modelling

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎🔥

Aaj hum ek aisa data structure padhne wale hain jo Python programming, backend development, APIs, databases, configuration systems aur automation mein frequently use hota hai.

**Python Dictionary.**

Pehle ek situation samjho.

Suppose tumhe student ka record store karna hai:

```python
name = "Aman"
roll_number = 101
branch = "CSE"
marks = 89.5
```

Alag-alag variables mein data store kar diya.

Lekin agar 100 students ho gaye toh? Har student ke liye four-five variables? 😂

Thoda professional approach use karte hain:

```python
student = {
    "name": "Aman",
    "roll_number": 101,
    "branch": "CSE",
    "marks": 89.5
}
```

Ab saara related data ek structured collection mein hai!

Aur sabse interesting part?

Tum data ko position se nahi, **key** se access kar sakte ho.

```python
print(student["name"])
print(student["marks"])
```

Output:

```text
Aman
89.5
```

Beautiful! ❤️

## By the End of This Chapter

You will understand:

- Dictionary kya hoti hai.
- Key-value pair ka concept.
- Dictionary creation.
- Keys aur values access karna.
- Elements add, update aur delete karna.
- Dictionary methods.
- Dictionary traversal.
- Nested dictionaries.
- Dictionary comprehension.
- Shallow copying and references.
- Dictionary time complexity.
- Real-world data modelling.

---

# 📦 2. What Is a Dictionary?

Python mein **Dictionary ek mutable mapping data structure hai jo keys ko corresponding values ke saath associate karti hai.**

Simple language mein:

Dictionary ek collection hai jahan har value ko ek unique key ke through identify karte hain.

Example:

```python
student = {
    "name": "Aman",
    "age": 20,
    "course": "B.Tech CSE"
}

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'course': 'B.Tech CSE'}
```

Yahan:

| Key | Value |
|---|---|
| name | Aman |
| age | 20 |
| course | B.Tech CSE |

Dictionary ke andar data key-value pairs mein store hota hai.

## 2.1 Characteristics of Dictionaries

| Property | Explanation |
|---|---|
| Mutable | Elements add, update aur delete kar sakte hain. |
| Key-value mapping | Har entry mein key aur value hoti hai. |
| Unique keys | Duplicate keys independently exist nahi karti. |
| Ordered | Python 3.7+ mein insertion order guaranteed hai. |
| Indexed by keys | Values ko keys se access karte hain. |
| Dynamic | Dictionary ka size change ho sakta hai. |
| Hash-based | Keys hashable honi chahiye. |
| Heterogeneous | Keys aur values different data types ke ho sakte hain. |

### Important: Keys Must Be Unique

```python
student = {
    "name": "Aman",
    "age": 20,
    "name": "Rahul"
}

print(student)
```

Output:

```text
{'name': 'Rahul', 'age': 20}
```

Same key multiple times define karne par later value previous value ko replace kar deti hai.

Dictionary mein `"name"` ki do independent entries nahi bani.

---

# 🏗️ 3. Creating Dictionaries

Python dictionaries create karne ke multiple methods provide karta hai.

## 3.1 Using Curly Braces

Most common method:

```python
student = {
    "name": "Aman",
    "roll": 101,
    "marks": 90
}

print(student)
```

## 3.2 Empty Dictionary

```python
student = {}

print(student)
print(type(student))
```

Output:

```text
{}
<class 'dict'>
```

Empty dictionary create karne ka another method:

```python
student = dict()
```

## 3.3 Using dict() Constructor

```python
student = dict(name="Aman", age=20, branch="CSE")

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'branch': 'CSE'}
```

Notice karo: Is syntax mein keys valid keyword identifiers honi chahiye.

## 3.4 Using a List of Tuples

```python
student = dict([
    ("name", "Aman"),
    ("age", 20),
    ("branch", "CSE")
])

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'branch': 'CSE'}
```

## 3.5 Different Data Types

```python
data = {
    "name": "Aman",
    "age": 20,
    "marks": 89.5,
    "active": True,
    "subjects": ["Python", "DSA", "COA"]
}

print(data)
```

Dictionary values different data types ki ho sakti hain.

---

# 🔑 4. Understanding Keys and Values

Dictionary ka core concept hai:

**Key → Value**

Example:

```python
employee = {
    "id": 501,
    "name": "Rahul",
    "department": "Engineering",
    "salary": 45000
}
```

Yahan:

- `"id"` key hai.
- `501` value hai.
- `"department"` key hai.
- `"Engineering"` value hai.

## 4.1 What Makes a Valid Key?

Dictionary keys hashable objects honi chahiye.

Common examples:

- Integer
- String
- Float
- Boolean
- Tuple containing hashable elements
- Frozen Set

Example:

```python
data = {
    "name": "Aman",
    101: "Student ID",
    (10, 20): "Coordinates"
}

print(data)
```

Valid dictionary hai.

### Invalid Key Example

```python
data = {
    [1, 2]: "Numbers"
}
```

Output:

```text
TypeError: unhashable type: 'list'
```

Reason: List mutable aur unhashable hoti hai.

### Important Rule

Dictionary values mutable ya immutable dono ho sakti hain.

Lekin keys hashable honi chahiye.

---

# 🔍 5. Accessing Dictionary Values

Ab maan lo dictionary mein data store ho chuka hai.

Use retrieve kaise karenge?

Python mein two common approaches hain.

## 5.1 Using Square Brackets

```python
student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

print(student["name"])
print(student["age"])
```

Output:

```text
Aman
20
```

Syntax:

```python
dictionary[key]
```

### What If the Key Does Not Exist?

```python
student = {
    "name": "Aman",
    "age": 20
}

print(student["marks"])
```

Output:

```text
KeyError: 'marks'
```

Python `KeyError` raise karta hai.

## 5.2 Using get()

`get()` method safer access provide karta hai.

```python
student = {
    "name": "Aman",
    "age": 20
}

print(student.get("name"))
print(student.get("marks"))
```

Output:

```text
Aman
None
```

Missing key par default value provide kar sakte hain:

```python
print(student.get("marks", 0))
```

Output:

```text
0
```

### Difference Between [] and get()

| Square Brackets | get() |
|---|---|
| Existing key ki value return karta hai | Existing key ki value return karta hai |
| Missing key par KeyError | Missing key par default return |
| Direct access | Safer optional access |

Example:

```python
student = {
    "name": "Aman",
    "marks": None
}

print(student.get("marks", 0))
```

Output:

```text
None
```

Why?

Key `"marks"` exist karti hai, even though its value is `None`.

`get()` default tabhi return karta hai jab key missing ho.

---

# ➕ 6. Adding Elements to Dictionaries

Dictionary mutable hoti hai, so new key-value pairs add kar sakte hain.

```python
student = {
    "name": "Aman",
    "age": 20
}

student["branch"] = "CSE"

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'branch': 'CSE'}
```

New key assignment se new entry create ho gayi.

## 6.1 Adding Multiple Entries Using update()

```python
student = {
    "name": "Aman",
    "age": 20
}

student.update({
    "branch": "CSE",
    "marks": 90
})

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'branch': 'CSE', 'marks': 90}
```

`update()` multiple key-value pairs add ya existing values update kar sakta hai.

---

# ✏️ 7. Updating Dictionary Elements

Suppose student ke marks update karne hain.

```python
student = {
    "name": "Aman",
    "marks": 80
}

student["marks"] = 95

print(student)
```

Output:

```text
{'name': 'Aman', 'marks': 95}
```

Existing key assign karne se uski value replace ho jaati hai.

## 7.1 Using update()

```python
student = {
    "name": "Aman",
    "marks": 80
}

student.update({"marks": 95})

print(student)
```

Output:

```text
{'name': 'Aman', 'marks': 95}
```

## 7.2 Updating Multiple Values

```python
employee = {
    "name": "Rahul",
    "department": "Support",
    "salary": 30000
}

employee.update({
    "department": "Engineering",
    "salary": 45000
})

print(employee)
```

Output:

```text
{'name': 'Rahul', 'department': 'Engineering', 'salary': 45000}
```

---

# ➖ 8. Removing Dictionary Elements

Python multiple methods provide karta hai.

## 8.1 pop()

`pop()` specified key ko remove karta hai aur uski value return karta hai.

```python
student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

removed = student.pop("age")

print("Removed:", removed)
print(student)
```

Output:

```text
Removed: 20
{'name': 'Aman', 'marks': 90}
```

Missing key par default provide nahi kiya aur key exist nahi karti, toh `KeyError` raise hota hai.

Default value:

```python
student = {"name": "Aman"}

removed = student.pop("age", 0)

print(removed)
```

Output:

```text
0
```

## 8.2 popitem()

`popitem()` most recently inserted key-value pair remove karke return karta hai.

Python 3.7+ mein ye LIFO order follow karta hai.

```python
student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

removed = student.popitem()

print(removed)
print(student)
```

Output:

```text
('marks', 90)
{'name': 'Aman', 'age': 20}
```

## 8.3 del Statement

```python
student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

del student["age"]

print(student)
```

Output:

```text
{'name': 'Aman', 'marks': 90}
```

Missing key par `KeyError` aata hai.

## 8.4 clear()

Dictionary ke all entries remove kar deta hai.

```python
student = {
    "name": "Aman",
    "age": 20
}

student.clear()

print(student)
```

Output:

```text
{}
```

## Quick Comparison

| Method | Operation | Return |
|---|---|---|
| `pop(key)` | Specified key remove | Removed value |
| `popitem()` | Last inserted pair remove | Key-value tuple |
| `del` | Specified key delete | No returned value |
| `clear()` | All entries remove | `None` |

---

# 🧰 9. Important Dictionary Methods

Ab dictionary methods ka toolbox dekhte hain! 🧰

## 9.1 keys()

All keys ka dynamic view return karta hai.

```python
student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

print(student.keys())
```

Output:

```text
dict_keys(['name', 'age', 'marks'])
```

## 9.2 values()

All values ka dynamic view return karta hai.

```python
print(student.values())
```

Output:

```text
dict_values(['Aman', 20, 90])
```

## 9.3 items()

Key-value pairs ka dynamic view return karta hai.

```python
print(student.items())
```

Output:

```text
dict_items([('name', 'Aman'), ('age', 20), ('marks', 90)])
```

## 9.4 copy()

Dictionary ki shallow copy create karta hai.

```python
original = {
    "name": "Aman",
    "marks": 90
}

copied = original.copy()

copied["marks"] = 100

print(original)
print(copied)
```

Output:

```text
{'name': 'Aman', 'marks': 90}
{'name': 'Aman', 'marks': 100}
```

Outer dictionaries independent hain.

Nested objects ke case mein shallow-copy behaviour yaad rakhna.

## 9.5 setdefault()

`setdefault()` key exist karti hai toh existing value return karta hai.

Agar key missing hai, toh specified default value insert karke return karta hai.

```python
student = {
    "name": "Aman"
}

result = student.setdefault("marks", 0)

print(result)
print(student)
```

Output:

```text
0
{'name': 'Aman', 'marks': 0}
```

Existing key:

```python
student = {"name": "Aman"}

result = student.setdefault("name", "Rahul")

print(result)
print(student)
```

Output:

```text
Aman
{'name': 'Aman'}
```

Existing value overwrite nahi hui.

## 9.6 fromkeys()

Specified keys ke saath new dictionary create karta hai.

```python
keys = ["name", "age", "branch"]

student = dict.fromkeys(keys, None)

print(student)
```

Output:

```text
{'name': None, 'age': None, 'branch': None}
```

⚠️ Important mutable-default trap:

```python
keys = ["A", "B", "C"]

data = dict.fromkeys(keys, [])

data["A"].append(10)

print(data)
```

Output:

```text
{'A': [10], 'B': [10], 'C': [10]}
```

Kyun?

All keys same list object ko reference kar rahi hain.

Safer approach:

```python
data = {key: [] for key in keys}
```

Ab har key ke liye separate list create hogi.

---

# 🔁 10. Iterating Through Dictionaries

Dictionary traversal ka matlab keys, values ya complete key-value pairs ko one-by-one access karna.

## 10.1 Iterating Through Keys

```python
student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

for key in student:
    print(key)
```

Output:

```text
name
age
marks
```

By default, dictionary iteration keys par hoti hai.

## 10.2 Using keys()

```python
for key in student.keys():
    print(key)
```

Same result.

## 10.3 Iterating Through Values

```python
for value in student.values():
    print(value)
```

Output:

```text
Aman
20
90
```

## 10.4 Iterating Through Items

Most useful approach:

```python
for key, value in student.items():
    print(key, ":", value)
```

Output:

```text
name : Aman
age : 20
marks : 90
```

`items()` key-value pairs provide karta hai.

## 10.5 Using enumerate()

```python
for index, (key, value) in enumerate(student.items()):
    print(index, key, value)
```

Output:

```text
0 name Aman
1 age 20
2 marks 90
```

Yahan `enumerate()` dictionary ka insertion-order traversal enumerate karta hai.

---

# 🪆 11. Nested Dictionaries

Ab maan lo tumhe multiple students ka record maintain karna hai.

Ek dictionary mein multiple student records store kar sakte hain.

Isko nested dictionary structure kehte hain.

Example:

```python
students = {
    101: {
        "name": "Aman",
        "branch": "CSE",
        "marks": 90
    },

    102: {
        "name": "Rahul",
        "branch": "ECE",
        "marks": 85
    },

    103: {
        "name": "Sneha",
        "branch": "IT",
        "marks": 95
    }
}

print(students)
```

## 11.1 Accessing Nested Values

```python
print(students[101]["name"])
print(students[102]["marks"])
```

Output:

```text
Aman
85
```

Structure:

```text
students
   |
   |---- 101
   |       |---- name: Aman
   |       |---- branch: CSE
   |       |---- marks: 90
   |
   |---- 102
   |       |---- name: Rahul
   |       |---- branch: ECE
   |       |---- marks: 85
   |
   |---- 103
           |---- name: Sneha
           |---- branch: IT
           |---- marks: 95
```

## 11.2 Adding a New Student

```python
students[104] = {
    "name": "Priya",
    "branch": "CSE",
    "marks": 88
}
```

## 11.3 Updating Nested Values

```python
students[101]["marks"] = 96
```

## 11.4 Traversing Nested Dictionaries

```python
for roll_number, details in students.items():

    print("Roll Number:", roll_number)

    for key, value in details.items():
        print(key, ":", value)

    print()
```

Nested structures real-world applications mein frequently use hote hain.

---

# ⚡ 12. Dictionary Comprehension

Ab ek powerful Python feature!

Dictionary comprehension ek concise syntax hai jisse new dictionary create kar sakte hain.

Syntax:

```python
{key_expression: value_expression for item in iterable}
```

## 12.1 Basic Example

Traditional approach:

```python
squares = {}

for number in range(1, 6):
    squares[number] = number ** 2

print(squares)
```

Output:

```text
{1: 1, 2: 4, 3: 9, 4: 16, 5: 25}
```

Dictionary comprehension:

```python
squares = {
    number: number ** 2
    for number in range(1, 6)
}

print(squares)
```

Same output!

## 12.2 Conditional Dictionary Comprehension

Suppose sirf even numbers ke squares chahiye:

```python
squares = {
    number: number ** 2
    for number in range(1, 11)
    if number % 2 == 0
}

print(squares)
```

Output:

```text
{2: 4, 4: 16, 6: 36, 8: 64, 10: 100}
```

## 12.3 Convert Two Lists into a Dictionary

```python
keys = ["name", "age", "branch"]

values = ["Aman", 20, "CSE"]

student = {
    key: value
    for key, value in zip(keys, values)
}

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'branch': 'CSE'}
```

`zip()` corresponding elements ko combine karta hai.

---

# 🔄 13. Dictionary Copying and References

Chapter 10 mein humne Lists ki copying study ki thi.

Same concept Dictionaries par bhi apply hota hai.

## 13.1 Reference Assignment

```python
original = {
    "name": "Aman",
    "marks": 90
}

copied = original

copied["marks"] = 100

print(original)
print(copied)
```

Output:

```text
{'name': 'Aman', 'marks': 100}
{'name': 'Aman', 'marks': 100}
```

Dono variables same dictionary object ko refer karte hain.

## 13.2 Shallow Copy

```python
original = {
    "name": "Aman",
    "marks": 90
}

copied = original.copy()

copied["marks"] = 100

print(original)
print(copied)
```

Output:

```text
{'name': 'Aman', 'marks': 90}
{'name': 'Aman', 'marks': 100}
```

Outer dictionary independent hai.

### Nested Object Problem

```python
original = {
    "name": "Aman",
    "subjects": ["Python", "DSA"]
}

copied = original.copy()

copied["subjects"].append("COA")

print(original)
print(copied)
```

Output:

```text
{'name': 'Aman', 'subjects': ['Python', 'DSA', 'COA']}
{'name': 'Aman', 'subjects': ['Python', 'DSA', 'COA']}
```

Nested list shared hai!

## 13.3 Deep Copy

```python
import copy

original = {
    "name": "Aman",
    "subjects": ["Python", "DSA"]
}

copied = copy.deepcopy(original)

copied["subjects"].append("COA")

print(original)
print(copied)
```

Output:

```text
{'name': 'Aman', 'subjects': ['Python', 'DSA']}
{'name': 'Aman', 'subjects': ['Python', 'DSA', 'COA']}
```

Deep copy nested objects ko recursively copy karti hai.

---

# 🧠 14. Dictionary Ordering

Ek important language feature!

Python 3.7+ mein dictionaries insertion order preserve karti hain as a language guarantee.

Example:

```python
student = {}

student["name"] = "Aman"
student["age"] = 20
student["branch"] = "CSE"

print(student)
```

Output:

```text
{'name': 'Aman', 'age': 20, 'branch': 'CSE'}
```

Iteration bhi insertion order follow karegi.

```python
for key in student:
    print(key)
```

Output:

```text
name
age
branch
```

Existing key ki value update karne se normally uski position change nahi hoti.

Agar key delete karke dobara insert karte ho, toh woh new insertion ke position par appear hoti hai.

**Remember:** Dictionary ordered hai, lekin list ki tarah integer-indexed sequence nahi hai.

---

# 🔐 15. Dictionary Keys and Hashing

Ab thoda systems-level concept! 🧠

Python dictionaries internally hash table-based mapping provide karti hain.

Jab tum likhte ho:

```python
student = {
    "name": "Aman"
}
```

Python key `"name"` ki hash value calculate karke corresponding entry locate karne mein use karta hai.

Conceptually:

```text
Key
 |
 v
Hash Function
 |
 v
Hash Value
 |
 v
Dictionary Lookup
 |
 v
Corresponding Value
```

## Why Hashing?

Hashing efficient lookup support karta hai.

Average case mein dictionary lookup, insertion aur deletion O(1) hote hain.

Worst case mein collisions aur implementation behaviour ki wajah se operation O(n) tak pahunch sakta hai.

## Key Requirements

Keys:

- Hashable honi chahiye.
- Equality comparison support karni chahiye.
- Hash value stable honi chahiye while stored as a key.

Example:

```python
data = {
    "name": "Aman",
    101: "Roll Number",
    (10, 20): "Coordinates"
}

print(data)
```

Valid!

Invalid:

```python
data = {
    [1, 2]: "Invalid"
}
```

`TypeError` raise hoga.

---

# ⏱️ 16. Dictionary Time Complexity

Engineering mein performance samajhna zaroori hai.

| Operation | Average Complexity |
|---|---:|
| Access by key | O(1) |
| Insert key-value pair | O(1) |
| Update value | O(1) |
| Delete by key | O(1) |
| Membership using `in` | O(1) |
| Iteration | O(n) |
| Copy | O(n) |
| Get all keys/values/items view | O(1) to create view |

These are average-case expectations for typical hash-table operations. Worst-case behaviour can be O(n).

### Example: Membership Checking

```python
users = {
    101: "Aman",
    102: "Rahul",
    103: "Sneha"
}

if 102 in users:
    print("User exists")
```

Output:

```text
User exists
```

Dictionary membership by default keys check karti hai.

Important:

```python
print("Aman" in users)
```

Output:

```text
False
```

Why?

Because `"Aman"` value hai, key nahi.

Value search:

```python
print("Aman" in users.values())
```

Output:

```text
True
```

---

# 🏢 17. Industry Reality Check — Building a User Profile Service

Ab real engineering scenario! 🚀

**Scenario: Hypothetical User Profile Management System**

Imagine karo tum ek backend service develop kar rahe ho jo application users ke profiles manage karti hai.

User profile ka data:

- User ID
- Name
- Email
- Branch
- Skills
- Account Status

## Step 1 — Design the Data Model

```python
user = {
    "user_id": 101,
    "name": "Aman",
    "email": "aman@example.com",
    "branch": "CSE",
    "skills": ["Python", "C", "Linux"],
    "active": True
}
```

Dictionary yahan useful hai because fields meaningful keys se identify ho rahe hain.

## Step 2 — Read User Information

```python
print("Name:", user["name"])
print("Email:", user["email"])
print("Skills:", user["skills"])
```

## Step 3 — Update User Profile

```python
user["branch"] = "Computer Science"

user["skills"].append("Git")
```

## Step 4 — Validate Optional Fields

Suppose user profile mein phone number optional hai.

```python
phone = user.get("phone")

if phone is None:
    print("Phone number not provided")
else:
    print(phone)
```

## 🔴 Production Problem

Imagine karo application mein user profile update karne ke baad old skills accidentally disappear ho jaati hain.

Possible root causes:

- Existing nested data overwrite kar diya.
- Incorrect update logic.
- Shallow-copy references.
- Missing validation.
- Concurrent updates overwrite each other.

## 🛠️ Engineering Investigation

### 1. Reproduce the Issue

```python
user = {
    "name": "Aman",
    "skills": ["Python", "Linux"]
}

user["skills"] = ["Java"]

print(user)
```

Output:

```text
{'name': 'Aman', 'skills': ['Java']}
```

Old skills replace ho gayi.

### 2. Understand Expected Behaviour

Agar requirement new skill add karne ki thi, toh existing list modify karni chahiye:

```python
user["skills"].append("Java")
```

Output:

```text
{'name': 'Aman', 'skills': ['Python', 'Linux', 'Java']}
```

### 3. Validate Input

Production system mein incoming values blindly accept nahi karni chahiye.

Example:

```python
def add_skill(user, skill):

    if not isinstance(skill, str):
        raise TypeError("Skill must be a string")

    skill = skill.strip()

    if not skill:
        raise ValueError("Skill cannot be empty")

    if skill not in user["skills"]:
        user["skills"].append(skill)


user = {
    "name": "Aman",
    "skills": ["Python", "Linux"]
}

add_skill(user, "Java")

print(user)
```

### 4. Write Tests

Test cases:

| Test Case | Expected Behaviour |
|---|---|
| Add valid skill | Skill added |
| Add duplicate skill | No duplicate |
| Add empty skill | Validation error |
| Add non-string skill | Type error |
| User has no skills field | Handle according to defined schema |

### 5. Think Beyond Dictionaries

Real production applications mein Python dictionary commonly API payloads, in-memory records aur JSON data represent karne ke liye use hoti hai.

Lekin dictionary automatically:

- Persistent storage provide nahi karti.
- Database transactions provide nahi karti.
- Data validation guarantee nahi karti.
- Concurrent update protection provide nahi karti.
- Authentication ya authorization implement nahi karti.

Large production systems mein database, schema validation, transaction handling aur API contracts bhi important hote hain.

**Engineering lesson:** Dictionary data organise karne ka powerful tool hai, complete backend architecture nahi. ❤️

---

# 🧪 18. Practical Programming Laboratory

Ab concepts ko actual programs mein convert karte hain! 💻

## Lab 1 — Student Record Management

```python
student = {
    "name": "Aman",
    "roll": 101,
    "branch": "CSE",
    "marks": 90
}

print("Student Name:", student["name"])
print("Roll Number:", student["roll"])
print("Branch:", student["branch"])
print("Marks:", student["marks"])
```

## Lab 2 — Word Frequency Counter

**Problem:** Sentence mein each word ki frequency calculate karo.

```python
sentence = "python is easy and python is powerful"

words = sentence.split()

frequency = {}

for word in words:
    frequency[word] = frequency.get(word, 0) + 1

print(frequency)
```

Output:

```text
{
    'python': 2,
    'is': 2,
    'easy': 1,
    'and': 1,
    'powerful': 1
}
```

### How Does It Work?

```python
frequency.get(word, 0)
```

Agar word already exist karta hai, toh existing count return hoga.

Agar missing hai, toh `0` return hoga.

Then:

```python
+ 1
```

Count increment kar deta hai.

## Lab 3 — Marks Management

```python
students = {
    "Aman": 90,
    "Rahul": 85,
    "Sneha": 95,
    "Priya": 88
}

for name, marks in students.items():
    print(name, ":", marks)

average = sum(students.values()) / len(students)

print("Average Marks:", average)
```

## Lab 4 — Find Highest Scorer

```python
students = {
    "Aman": 90,
    "Rahul": 85,
    "Sneha": 95,
    "Priya": 88
}

topper = max(students, key=students.get)

print("Topper:", topper)
print("Marks:", students[topper])
```

Output:

```text
Topper: Sneha
Marks: 95
```

## Lab 5 — Merge Two Dictionaries

```python
student_info = {
    "name": "Aman",
    "roll": 101
}

academic_info = {
    "branch": "CSE",
    "marks": 90
}

student = student_info | academic_info

print(student)
```

Output:

```text
{
    'name': 'Aman',
    'roll': 101,
    'branch': 'CSE',
    'marks': 90
}
```

Dictionary merge operator `|` Python 3.9+ mein available hai.

Alternative:

```python
student = student_info.copy()

student.update(academic_info)
```

## Lab 6 — Nested Dictionary

```python
employees = {
    101: {
        "name": "Aman",
        "department": "Engineering"
    },

    102: {
        "name": "Rahul",
        "department": "Testing"
    }
}

for employee_id, details in employees.items():

    print("Employee ID:", employee_id)
    print("Name:", details["name"])
    print("Department:", details["department"])
```

---

# 🎓 19. AKTU Examination Preparation

Exam preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define Python Dictionary.
2. What is a key-value pair?
3. Explain the characteristics of dictionaries.
4. What types of objects can be dictionary keys?
5. Differentiate between `get()` and square-bracket access.
6. Explain `keys()`, `values()` and `items()`.
7. What is `setdefault()`?
8. Explain `pop()` and `popitem()`.
9. What is a nested dictionary?
10. What is dictionary comprehension?
11. Explain dictionary ordering.
12. What is hashability?

## Important Long Answer Questions

1. Explain Python dictionaries with their characteristics and operations.
2. Explain different methods of creating and accessing dictionaries.
3. Explain adding, updating and deleting dictionary elements with programs.
4. Explain important dictionary methods with examples.
5. Explain nested dictionaries and dictionary traversal.
6. Explain dictionary comprehension with suitable examples.
7. Explain dictionary copying and reference behaviour.
8. Explain hashing and dictionary time complexity.

## Important Programming Questions

1. Write a Python program to create and display a dictionary.
2. Write a program to add and update dictionary entries.
3. Write a program to remove a key from a dictionary.
4. Write a program to count word frequency in a sentence.
5. Write a program to find the highest-scoring student.
6. Write a program to merge two dictionaries.
7. Write a program to traverse a nested dictionary.
8. Write a program to create a dictionary using dictionary comprehension.
9. Write a program to count character frequency in a string.
10. Write a program to store employee records using a nested dictionary.

---

# 🎤 20. Interview Preparation

### Q1. What is a Dictionary in Python?

**Answer:** A dictionary is a mutable mapping that stores data as key-value pairs. Keys must be hashable and unique.

### Q2. Are dictionaries ordered?

**Answer:** Yes. Python 3.7+ guarantees insertion order preservation.

### Q3. Can a dictionary contain duplicate keys?

**Answer:** No. Assigning the same key again replaces its previous value.

### Q4. Can a List be used as a dictionary key?

**Answer:** No. Lists are mutable and unhashable.

### Q5. What is the difference between get() and []?

**Answer:** Square-bracket access raises `KeyError` for missing keys. `get()` returns `None` or a specified default value.

### Q6. What is the difference between keys(), values() and items()?

**Answer:**

- `keys()` returns a dynamic view of keys.
- `values()` returns a dynamic view of values.
- `items()` returns a dynamic view of key-value pairs.

### Q7. What is dictionary comprehension?

**Answer:** It is a concise syntax for creating dictionaries from iterables.

### Q8. What is the average time complexity of dictionary lookup?

**Answer:** O(1).

### Q9. What is a nested dictionary?

**Answer:** A dictionary containing other dictionaries as values.

### Q10. What does popitem() do?

**Answer:** It removes and returns the most recently inserted key-value pair in modern Python.

### Q11. Does `in` check keys or values?

**Answer:** By default, it checks dictionary keys.

### Q12. What is the difference between shallow copy and deep copy?

**Answer:** Shallow copy creates a new outer dictionary but may share nested objects. Deep copy recursively copies nested objects.

---

# 🧩 21. Knowledge Check — MCQs

**Q1. Which symbol is commonly used to create a dictionary?**

A. `[]`  
B. `()`  
C. `{}`  
D. `<>`

**Q2. Which data type must dictionary keys be?**

A. Mutable  
B. Hashable  
C. Iterable only  
D. Numeric only

**Q3. What happens if the same key is inserted twice?**

A. Both entries are preserved  
B. Error always occurs  
C. Later value replaces earlier value  
D. Dictionary becomes a list

**Q4. Which method safely accesses a possibly missing key?**

A. `remove()`  
B. `get()`  
C. `append()`  
D. `sort()`

**Q5. What does `items()` return?**

A. Only keys  
B. Only values  
C. Key-value pairs  
D. Dictionary length

**Q6. Which method removes the last inserted pair?**

A. `pop()`  
B. `popitem()`  
C. `clear()`  
D. `get()`

**Q7. What does `101 in student` check?**

A. Whether 101 is a value  
B. Whether 101 is a key  
C. Whether dictionary has 101 elements  
D. Whether 101 is a string

**Q8. What is the average lookup complexity?**

A. O(n)  
B. O(n²)  
C. O(1)  
D. O(log n)

**Q9. Which method creates a shallow copy?**

A. `deepcopy()`  
B. `copy()`  
C. `clear()`  
D. `pop()`

**Q10. Which feature allows concise dictionary creation?**

A. Tuple packing  
B. Dictionary comprehension  
C. List slicing  
D. Set intersection

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | C |
| Q2 | B |
| Q3 | C |
| Q4 | B |
| Q5 | C |
| Q6 | B |
| Q7 | B |
| Q8 | C |
| Q9 | B |
| Q10 | B |

---

# 🚀 22. Engineering Challenges

Ab thoda real problem-solving karte hain! 😎

## Challenge 1 — Student Result System

Given:

```python
students = {
    "Aman": 85,
    "Rahul": 92,
    "Sneha": 96,
    "Priya": 88
}
```

Tasks:

- Display all students and marks.
- Calculate average marks.
- Find highest scorer.
- Find lowest scorer.
- Count students scoring above 90.

## Challenge 2 — Word Frequency Analyzer

Given:

```python
text = "python java python c java python"
```

Find the frequency of every word using a dictionary.

Expected result:

```text
python: 3
java: 2
c: 1
```

## Challenge 3 — Inventory Management

Create a dictionary containing product names and quantities.

Features:

- Add a product.
- Update quantity.
- Remove a product.
- Check whether a product exists.
- Display all products.

## Challenge 4 — Nested Employee Database

Create a nested dictionary for three employees.

Each employee should contain:

- Employee ID
- Name
- Department
- Salary
- Skills

Display all employee records.

## Challenge 5 — Character Frequency

Given:

```python
text = "programming"
```

Create a dictionary showing the frequency of every character.

Expected format:

```text
p: 1
r: 2
o: 1
g: 2
a: 1
m: 2
i: 1
n: 1
```

## Challenge 6 — Dictionary Inversion

Given:

```python
data = {
    "A": 1,
    "B": 2,
    "C": 3
}
```

Create a new dictionary:

```python
{
    1: "A",
    2: "B",
    3: "C"
}
```

Think about what happens if multiple keys have the same value!

---

# 🏁 23. Chapter Mastery Checklist

Before moving to Chapter 13, make sure you can:

- [ ] Define a Python dictionary.
- [ ] Explain key-value pairs.
- [ ] Create empty and populated dictionaries.
- [ ] Identify valid and invalid dictionary keys.
- [ ] Access values using `[]` and `get()`.
- [ ] Add new dictionary entries.
- [ ] Update existing values.
- [ ] Delete entries using `pop()`, `popitem()` and `del`.
- [ ] Use `clear()`.
- [ ] Explain `keys()`, `values()` and `items()`.
- [ ] Use `setdefault()` and `fromkeys()`.
- [ ] Traverse dictionaries using loops.
- [ ] Create and access nested dictionaries.
- [ ] Write dictionary comprehensions.
- [ ] Explain shallow and deep copying.
- [ ] Understand dictionary ordering.
- [ ] Explain hashing and dictionary complexity.
- [ ] Build a simple data management application.

---

# 🔗 24. References & Further Learning

1. [Python Official Documentation — Dictionaries](https://docs.python.org/3/tutorial/datastructures.html#dictionaries)
2. [Python Official Documentation — Mapping Types](https://docs.python.org/3/library/stdtypes.html#mapping-types-dict)
3. [Python Official Documentation — Dictionary Views](https://docs.python.org/3/library/stdtypes.html#dictionary-view-objects)
4. [Python Official Documentation — copy Module](https://docs.python.org/3/library/copy.html)
5. [Python Official Documentation — Hashable Objects](https://docs.python.org/3/glossary.html#term-hashable)

---

# 🎉 Chapter 12 Complete!

Bhaiiiii! 🥳🔥

Ab tum Python ke four important collection types samajh chuke ho:

| Collection | Main Purpose |
|---|---|
| List | Ordered, mutable collection |
| Tuple | Ordered, immutable collection |
| Set | Unique elements |
| Dictionary | Key-value mapping |

Aur Dictionary ka importance real software engineering mein bahut zyada hai.

Tum ise use karoge:

- API request and response data mein.
- JSON processing mein.
- Configuration files mein.
- User profiles mein.
- Data transformation mein.
- Backend applications mein.
- Automation scripts mein.

**Aaj ki biggest learning: Data ko sirf store karna enough nahi hai. Data ko meaningful structure mein organise karna bhi engineering ka important part hai.** 🧠❤️

## ⏭️ Coming Next: Chapter 13 — Introduction to Functions

Next chapter mein hum programming ka ek powerful concept master karenge:

- Functions kya hain?
- Function definition and calling.
- Parameters and arguments.
- Return statements.
- Built-in vs user-defined functions.
- Code reusability.
- Modular programming foundations.
- Practical engineering applications.

Ab tak hum data organise kar rahe the. Next chapter se hum reusable behaviour aur program architecture design karna shuru karenge! 🚀🐍
