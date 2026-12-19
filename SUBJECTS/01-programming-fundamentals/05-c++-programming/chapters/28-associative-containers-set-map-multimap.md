# 🚀 Chapter 28 — Associative Containers: Set, Map & Multimap

> **Engineering mindset:** Efficient data organisation can turn a slow search operation into a fast lookup operation. 🧠

---

# 🎯 1. Chapter Mission — What Are We Building?

C++ STL provides associative containers for storing and accessing elements using keys.

In this chapter, we will study:

1. `std::set`
2. `std::multiset`
3. `std::map`
4. `std::multimap`

These containers organise data according to keys.

Unlike sequence containers, where elements are primarily accessed through positions or iterators, associative containers provide key-based operations.

### Learning Outcomes

By the end of this chapter, you should be able to:

- Explain associative containers.
- Understand keys and mapped values.
- Differentiate unique and duplicate keys.
- Implement `set` and `multiset`.
- Implement `map` and `multimap`.
- Perform insertion, deletion and searching.
- Understand ordered storage.
- Analyse time complexity.
- Choose appropriate containers for practical applications.

---

# 🧩 PART A — ASSOCIATIVE CONTAINERS FOUNDATION

## 2. What Is an Associative Container?

An associative container stores elements in an organised structure that allows efficient access using keys.

Consider this student database:

| Roll Number | Student Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Priya |
| 104 | Neha |

Suppose we want to find the student whose roll number is `103`.

One approach is to traverse the entire collection and compare each roll number.

Another approach is to organise records using their roll numbers as keys.

This is the basic idea behind associative containers.

### Key and Value

In associative containers, two important terms are used:

**Key:** The identifier used to organise or locate an element.

**Value:** The information associated with a key, where the container stores key-value pairs.

For example:

```text
101 → Aman
102 → Rahul
103 → Priya
104 → Neha
```

Here:

- `101`, `102`, `103`, `104` are keys.
- Student names are mapped values.

### Four Important Associative Containers

| Container | Stores | Duplicate Keys? |
|---|---|---|
| `set` | Keys | No |
| `multiset` | Keys | Yes |
| `map` | Key-value pairs | No |
| `multimap` | Key-value pairs | Yes |

All four are ordered associative containers.

They maintain elements according to their key ordering.

---

## 3. How Are Associative Containers Implemented?

Standard C++ does not mandate one specific internal data structure for these containers.

However, ordered associative containers are commonly implemented using balanced binary search trees, often Red-Black Trees.

### Conceptual Binary Search Tree

Consider these values:

```text
        30
       /  \
     20    40
    /        \
   10         50
```

A Binary Search Tree maintains an ordering relationship:

- Smaller values go to the left.
- Larger values go to the right.

Balanced trees maintain their height efficiently so searching, insertion and deletion can achieve logarithmic complexity.

### Why Does Balancing Matter?

Imagine an unbalanced tree:

```text
10
  \
   20
     \
      30
        \
         40
```

Searching for an element may require traversing many nodes.

A balanced tree keeps its height proportional to the logarithm of the number of elements.

Therefore, ordered associative containers provide logarithmic search, insertion and deletion complexity.

**Important:** The C++ Standard guarantees the relevant complexity, not a particular tree implementation.

---

# 🔵 PART B — STD::SET

## 4. What Is `std::set`?

`std::set` is an ordered associative container that stores unique keys.

Header:

```cpp
#include <set>
```

### Important Properties

1. Stores unique elements.
2. Maintains sorted order according to its comparison object.
3. Supports efficient searching.
4. Supports insertion and deletion.
5. Does not provide direct indexing like a vector.

### Basic Syntax

```cpp
std::set<int> numbers;
```

### First Program

```cpp
#include <iostream>
#include <set>

int main() {
    std::set<int> numbers;

    numbers.insert(30);
    numbers.insert(10);
    numbers.insert(20);
    numbers.insert(40);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30 40
```

Notice something interesting! 😎

Insertion order was:

```text
30, 10, 20, 40
```

But output was:

```text
10, 20, 30, 40
```

Why?

Because `set` maintains sorted order.

### Duplicate Elements

```cpp
std::set<int> numbers;

numbers.insert(10);
numbers.insert(20);
numbers.insert(10);
numbers.insert(30);
```

Output:

```text
10 20 30
```

The duplicate `10` is not inserted as a second element.

### Understanding `insert()`

An important feature of associative container insertion is that it returns a result.

For a unique-key `set`, the result contains:

- An iterator to the element.
- A Boolean indicating whether insertion happened.

Example:

```cpp
#include <iostream>
#include <set>

int main() {
    std::set<int> numbers;

    auto result1 = numbers.insert(10);
    auto result2 = numbers.insert(10);

    std::cout << result1.second << '\n';
    std::cout << result2.second << '\n';

    return 0;
}
```

Output:

```text
1
0
```

Explanation:

- First insertion succeeded.
- Second insertion failed because the key already existed.

This is useful when building systems that must reject duplicate identifiers.

---

## 5. Important Operations of `std::set`

| Operation | Purpose |
|---|---|
| `insert(value)` | Insert a unique key |
| `erase(value)` | Remove a key |
| `find(value)` | Search for a key |
| `count(value)` | Count matching keys |
| `contains(value)` | Check existence (C++20) |
| `size()` | Number of elements |
| `empty()` | Check whether container is empty |
| `clear()` | Remove all elements |
| `begin()` | Iterator to first element |
| `end()` | Past-the-end iterator |

### A. Searching with `find()`

```cpp
#include <iostream>
#include <set>

int main() {
    std::set<int> numbers = {
        10, 20, 30, 40
    };

    auto it = numbers.find(30);

    if (it != numbers.end()) {
        std::cout << "Element found: " << *it;
    } else {
        std::cout << "Element not found";
    }

    return 0;
}
```

Output:

```text
Element found: 30
```

If an element does not exist, `find()` returns `end()`.

### B. Deleting Elements

```cpp
numbers.erase(20);
```

This removes the element with key `20`.

### C. Checking Existence

C++20 introduced:

```cpp
numbers.contains(30);
```

It returns `true` if the key exists.

For earlier standards:

```cpp
numbers.find(30) != numbers.end();
```

Both approaches are useful.

---

## 6. Understanding Ordered Searching

Suppose a set contains:

```text
10, 20, 30, 40, 50, 60, 70
```

We want to search for `60`.

A balanced search tree can eliminate large portions of the search space at each step.

Conceptual search:

```text
        40
       /  \
     20    60
           / \
          50  70
```

Search path:

```text
60 → 40 → 60
```

The actual tree shape is implementation-dependent.

### Complexity

| Operation | Complexity |
|---|---|
| Search | O(log n) |
| Insert | O(log n) |
| Delete | O(log n) |
| Traversal | O(n) |

These are the important standard complexity guarantees for ordered associative containers.

---

# 🟣 PART C — STD::MULTISET

## 7. What Is `std::multiset`?

`std::multiset` is similar to `set`, but it allows duplicate keys.

Header:

```cpp
#include <set>
```

### Example

```cpp
#include <iostream>
#include <set>

int main() {
    std::multiset<int> numbers;

    numbers.insert(10);
    numbers.insert(20);
    numbers.insert(10);
    numbers.insert(30);
    numbers.insert(20);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 10 20 20 30
```

### Difference Between Set and Multiset

| Feature | Set | Multiset |
|---|---|---|
| Duplicate keys | Not allowed | Allowed |
| Sorted order | Yes | Yes |
| Search | O(log n) | O(log n) |
| Insertion | O(log n) | O(log n) |
| `count(key)` | 0 or 1 | Number of occurrences |

### Important: `count()`

```cpp
std::multiset<int> numbers = {
    10, 10, 20, 20, 20, 30
};

std::cout << numbers.count(20);
```

Output:

```text
3
```

### Important: Erasing Duplicates

Consider:

```cpp
numbers.erase(20);
```

In a multiset, this removes all elements matching the key `20`.

If you want to remove only one occurrence:

```cpp
auto it = numbers.find(20);

if (it != numbers.end()) {
    numbers.erase(it);
}
```

This distinction is important in practical programming.

### Where Is Multiset Useful?

- Maintaining scores where duplicate values are possible.
- Storing repeated measurements.
- Frequency-oriented sorted collections.
- Maintaining multiple events with equal priority values.

---

# 🟢 PART D — STD::MAP

## 8. What Is `std::map`?

`std::map` is an ordered associative container that stores key-value pairs.

Each key is unique.

Header:

```cpp
#include <map>
```

### Basic Syntax

```cpp
std::map<int, std::string> students;
```

Breakdown:

| Component | Meaning |
|---|---|
| `std::map` | Ordered key-value container |
| `int` | Key type |
| `std::string` | Mapped value type |
| `students` | Container object |

### First Program

```cpp
#include <iostream>
#include <map>
#include <string>

int main() {
    std::map<int, std::string> students;

    students[101] = "Aman";
    students[102] = "Rahul";
    students[103] = "Priya";

    for (const auto& student : students) {
        std::cout << student.first
                  << " : "
                  << student.second
                  << '\n';
    }

    return 0;
}
```

Output:

```text
101 : Aman
102 : Rahul
103 : Priya
```

### Understanding Key-Value Pairs

Internally, each map element behaves like a pair.

```text
Key       Mapped Value

101   →   Aman
102   →   Rahul
103   →   Priya
```

For an element:

```cpp
student.first
```

Accesses the key.

And:

```cpp
student.second
```

Accesses the mapped value.

### Important Concept

In a map, keys are unique.

You cannot store two separate entries with the same key.

However, mapped values may be duplicated.

Example:

```cpp
std::map<int, std::string> students;

students[101] = "Aman";
students[102] = "Aman";
```

This is valid because the keys are different.

---

## 9. Understanding `map::operator[]`

One of the most useful features of `map` is its subscript operator.

Example:

```cpp
students[101] = "Aman";
```

This inserts a new key-value pair if key `101` does not exist.

If the key already exists, its mapped value is updated.

### Important Behaviour

Consider:

```cpp
std::map<int, std::string> students;

std::cout << students[105];
```

If key `105` does not exist, `operator[]` inserts it with a default-constructed mapped value.

For `std::string`, that is an empty string.

This behaviour can create unintended entries if used only for checking existence.

### Better Alternative: `find()`

```cpp
auto it = students.find(105);

if (it != students.end()) {
    std::cout << it->second;
} else {
    std::cout << "Student not found";
}
```

### Alternative: `at()`

```cpp
students.at(101);
```

Unlike `operator[]`, `at()` does not insert a missing key.

It throws `std::out_of_range` if the key does not exist.

### Alternative: `insert()`

```cpp
students.insert({
    104, "Neha"
});
```

For an existing key, ordinary unique-key insertion does not overwrite its mapped value.

---

## 10. Important Map Operations

| Operation | Purpose |
|---|---|
| `insert()` | Insert key-value pair |
| `emplace()` | Construct element in place |
| `operator[]` | Access or insert mapped value |
| `at()` | Bounds-checked mapped access |
| `find()` | Search by key |
| `count()` | Check matching key count |
| `contains()` | Check existence (C++20) |
| `erase()` | Delete key or element |
| `size()` | Number of entries |
| `empty()` | Check whether empty |

### Example — Search and Update

```cpp
#include <iostream>
#include <map>
#include <string>

int main() {
    std::map<int, std::string> students;

    students.insert({
        101, "Aman"
    });

    auto it = students.find(101);

    if (it != students.end()) {
        it->second = "Aman Singh";
    }

    std::cout << students.at(101);

    return 0;
}
```

Output:

```text
Aman Singh
```

---

## 11. Map Traversal

Map automatically maintains key order according to its comparison object.

Example:

```cpp
std::map<int, std::string> students;

students[103] = "Priya";
students[101] = "Aman";
students[102] = "Rahul";
```

Traversal:

```cpp
for (const auto& [roll, name] : students) {
    std::cout << roll << " " << name << '\n';
}
```

Output:

```text
101 Aman
102 Rahul
103 Priya
```

This structured binding syntax requires C++17.

For C++11/C++14:

```cpp
for (const auto& student : students) {
    std::cout << student.first
              << " "
              << student.second
              << '\n';
}
```

### Why Is This Useful?

Suppose you need to display student records in roll-number order.

A map automatically maintains ordered keys.

You don't need to sort the collection separately after every insertion.

---

# 🟠 PART E — STD::MULTIMAP

## 12. What Is `std::multimap`?

`std::multimap` stores key-value pairs but allows duplicate keys.

Header:

```cpp
#include <map>
```

### Example

```cpp
#include <iostream>
#include <map>
#include <string>

int main() {
    std::multimap<int, std::string> students;

    students.insert({
        101, "Aman"
    });

    students.insert({
        101, "Rahul"
    });

    students.insert({
        102, "Priya"
    });

    for (const auto& student : students) {
        std::cout << student.first
                  << " : "
                  << student.second
                  << '\n';
    }

    return 0;
}
```

Output:

```text
101 : Aman
101 : Rahul
102 : Priya
```

### Difference Between Map and Multimap

| Feature | Map | Multimap |
|---|---|---|
| Stores key-value pairs | Yes | Yes |
| Duplicate keys | No | Yes |
| Sorted keys | Yes | Yes |
| Search | O(log n) | O(log n) |
| Insertion | O(log n) | O(log n) |
| `operator[]` | Available | Not available |

### Why Does Multimap Not Have `operator[]`?

Because multiple elements can have the same key.

Suppose:

```text
101 → Aman
101 → Rahul
101 → Priya
```

Which mapped value should `students[101]` return?

The operation would be ambiguous as a single-value access mechanism.

Therefore, `multimap` does not provide the subscript operator.

### Finding All Matching Keys

Use `equal_range()`.

```cpp
#include <iostream>
#include <map>
#include <string>

int main() {
    std::multimap<int, std::string> students;

    students.insert({
        101, "Aman"
    });

    students.insert({
        101, "Rahul"
    });

    students.insert({
        102, "Priya"
    });

    auto range = students.equal_range(101);

    for (auto it = range.first;
         it != range.second;
         ++it) {

        std::cout << it->second << '\n';
    }

    return 0;
}
```

Output:

```text
Aman
Rahul
```

### Understanding `equal_range()`

It returns a pair of iterators:

- First iterator: beginning of matching keys.
- Second iterator: one position after the matching range.

This is especially useful when multiple entries share the same key.

---

# ⚖️ PART F — COMPLETE COMPARISON

## 13. Set vs Multiset vs Map vs Multimap

| Feature | Set | Multiset | Map | Multimap |
|---|---|---|---|---|
| Stores keys | Yes | Yes | Yes | Yes |
| Stores mapped values | No | No | Yes | Yes |
| Duplicate keys | No | Yes | No | Yes |
| Ordered | Yes | Yes | Yes | Yes |
| `operator[]` | No | No | Yes | No |
| `equal_range()` | Yes | Yes | Yes | Yes |
| Search | O(log n) | O(log n) | O(log n) | O(log n) |
| Insertion | O(log n) | O(log n) | O(log n) | O(log n) |

### Quick Memory Trick 🧠

- `set` = Unique keys.
- `multiset` = Multiple occurrences of keys.
- `map` = Unique keys + mapped values.
- `multimap` = Multiple entries for the same key + mapped values.

---

# 🔍 PART G — ADVANCED ORDERED LOOKUP

## 14. `lower_bound()` and `upper_bound()`

Ordered associative containers provide powerful lookup operations.

### `lower_bound(key)`

Returns an iterator to the first element that is not less than the given key.

### `upper_bound(key)`

Returns an iterator to the first element that is greater than the given key.

Example:

```cpp
#include <iostream>
#include <set>

int main() {
    std::set<int> numbers = {
        10, 20, 30, 40, 50
    };

    auto lower = numbers.lower_bound(25);
    auto upper = numbers.upper_bound(30);

    std::cout << *lower << '\n';
    std::cout << *upper << '\n';

    return 0;
}
```

Output:

```text
30
40
```

### Why Are These Useful?

Suppose you want all scores between 50 and 80.

Ordered lookup can help identify the range efficiently.

Example:

```cpp
std::set<int> scores = {
    20, 40, 50, 60, 70, 80, 90
};

auto first = scores.lower_bound(50);
auto last = scores.upper_bound(80);

for (auto it = first; it != last; ++it) {
    std::cout << *it << " ";
}
```

Output:

```text
50 60 70 80
```

This technique is useful for range queries.

---

# 🏢 PART H — INDUSTRY REALITY CHECK

## 15. Hypothetical Engineering Scenario: Student Record Management System

Imagine karo tum ek student management application develop kar rahe ho.

The application must:

1. Store student roll numbers.
2. Prevent duplicate roll numbers.
3. Find a student by roll number.
4. Maintain records in sorted order.
5. Support multiple students associated with a department code.

Let's design the data structures.

### Requirement 1 — Unique Roll Numbers

Use:

```cpp
std::set<int> rollNumbers;
```

Why?

Because duplicate roll numbers should not be accepted.

### Requirement 2 — Roll Number to Student Name

Use:

```cpp
std::map<int, std::string> students;
```

Why?

Because each roll number maps to one student name.

### Requirement 3 — Department to Multiple Students

Use:

```cpp
std::multimap<int, std::string> departments;
```

Why?

Because one department code can be associated with multiple students.

### Requirement 4 — Repeated Marks

Use:

```cpp
std::multiset<int> marks;
```

Why?

Because different students may obtain the same marks.

### Complete Design

| Requirement | Container |
|---|---|
| Unique roll numbers | `set` |
| Roll number → student name | `map` |
| Multiple students per department | `multimap` |
| Repeated marks | `multiset` |

### Root-Cause Analysis: Duplicate Record Bug

Imagine an application accidentally accepts the same roll number twice.

Possible cause:

The developer used a vector and performed no duplicate validation.

A better design could use a map:

```cpp
auto result = students.insert({
    101, "Aman"
});

if (result.second) {
    std::cout << "Student registered";
} else {
    std::cout << "Duplicate roll number";
}
```

The container itself helps enforce the unique-key requirement.

### Testing Strategy

Test:

- Inserting a new roll number.
- Inserting an existing roll number.
- Searching for a valid record.
- Searching for a missing record.
- Updating a mapped value.
- Deleting a record.
- Handling multiple values for one key.

### Engineering Takeaway

Data structures can enforce application-level rules.

A suitable container can reduce the amount of custom validation logic required.

---

# 🧪 PART I — HANDS-ON CODING LAB

## 16. Level 1 — Beginner Problems

### Problem 1: Unique Number Manager

Use `std::set<int>`.

Requirements:

- Insert five integers.
- Display sorted values.
- Attempt duplicate insertion.
- Search for a particular number.
- Delete an element.

### Problem 2: Marks Frequency Collection

Use `std::multiset<int>`.

Requirements:

- Store marks of multiple students.
- Allow duplicate marks.
- Count occurrences of a particular score.
- Remove only one occurrence.
- Display all marks in sorted order.

### Problem 3: Student Record Manager

Use:

```cpp
std::map<int, std::string>
```

Requirements:

- Insert student records.
- Search by roll number.
- Update student name.
- Delete student record.
- Display all records.

---

## 17. Level 2 — Intermediate Problems

### Problem 4: Word Frequency Counter

Use:

```cpp
std::map<std::string, int>
```

Input:

```text
cpp is powerful and cpp is fast
```

Expected logical result:

```text
and       1
cpp       2
fast      1
is        2
powerful  1
```

Implementation:

```cpp
#include <iostream>
#include <map>
#include <sstream>
#include <string>

int main() {
    std::string sentence =
        "cpp is powerful and cpp is fast";

    std::stringstream ss(sentence);

    std::map<std::string, int> frequency;

    std::string word;

    while (ss >> word) {
        frequency[word]++;
    }

    for (const auto& entry : frequency) {
        std::cout << entry.first
                  << " : "
                  << entry.second
                  << '\n';
    }

    return 0;
}
```

### Understand the Logic

```cpp
frequency[word]++;
```

What happens here?

1. The word is used as a map key.
2. If the key does not exist, `operator[]` inserts it.
3. Its mapped integer is value-initialised to zero.
4. The frequency is incremented.

This is a common pattern in frequency counting.

### Problem 5: Department Directory

Use:

```cpp
std::multimap<int, std::string>
```

Requirements:

- Store department codes and student names.
- Allow multiple students per department.
- Display all students in a department.
- Use `equal_range()`.

---

## 18. Level 3 — Advanced Engineering Challenge 🔥

### Challenge: Mini Search Index

Build a simple search index using:

```cpp
std::map<std::string, int>
```

Requirements:

1. Accept a paragraph.
2. Extract individual words.
3. Count word frequency.
4. Display words alphabetically.
5. Search for a specific word.
6. Display its frequency.
7. Report if the word does not exist.

### Bonus Challenge

Extend the project using:

```cpp
std::multimap<int, std::string>
```

Store:

```text
Frequency → Word
```

Then display words grouped by frequency.

### What You Will Learn

- Key-value modelling.
- Ordered lookup.
- Frequency analysis.
- Associative data structures.
- Practical STL implementation.

These are useful foundations for search systems, indexing and text-processing applications.

---

# 📝 PART J — AKTU EXAM PREPARATION

## 19. Important Definitions

### Associative Container

An associative container stores and organises elements using keys, allowing efficient key-based operations.

### Set

An ordered associative container that stores unique keys.

### Multiset

An ordered associative container that permits duplicate keys.

### Map

An ordered associative container that stores unique keys associated with mapped values.

### Multimap

An ordered associative container that permits multiple key-value entries with equivalent keys.

### Key

A value used to identify and organise an element in an associative container.

### Mapped Value

The value associated with a key in a map or multimap.

---

## 20. Important AKTU-Style Questions

### Short Answer Questions

1. What are associative containers?
2. Define set and multiset.
3. Differentiate between map and multimap.
4. What is a key-value pair?
5. What is the purpose of `find()`?
6. What is `equal_range()`?
7. Explain `lower_bound()` and `upper_bound()`.
8. Why does map maintain sorted keys?
9. What is the time complexity of searching in a set?
10. Why does multimap not support `operator[]`?

### Long Answer Questions

1. Explain associative containers in STL.
2. Explain set and multiset with suitable examples.
3. Explain map and multimap with suitable programs.
4. Differentiate between set, multiset, map and multimap.
5. Explain insertion, deletion and searching operations in map.
6. Explain ordered searching using `lower_bound()` and `upper_bound()`.
7. Discuss the advantages of associative containers.

### Programming Questions

1. Write a C++ program to demonstrate set operations.
2. Write a program to count repeated elements using multiset.
3. Implement a student database using map.
4. Demonstrate duplicate keys using multimap.
5. Write a word-frequency counter using map.

---

# 🎯 PART K — INTERVIEW & GATE CONCEPTS

## 21. Important Interview Questions

**Q1. What is the difference between sequence and associative containers?**

Sequence containers organise elements in a linear sequence, whereas associative containers organise elements using keys.

**Q2. Why does set not allow duplicates?**

Because each key must be unique in a set.

**Q3. What is the difference between set and multiset?**

Set stores unique keys, whereas multiset permits duplicate keys.

**Q4. What is the difference between map and multimap?**

Map allows one entry per unique key, whereas multimap allows multiple entries with equivalent keys.

**Q5. What is the time complexity of map searching?**

O(log n).

**Q6. Why are ordered associative containers useful?**

They support sorted traversal and efficient logarithmic lookup, insertion and deletion.

**Q7. Does the C++ Standard require map to use a Red-Black Tree?**

No. It specifies behaviour and complexity requirements, not a mandatory internal implementation.

**Q8. What happens when an existing key is inserted into a map using `insert()`?**

The existing mapped value is not overwritten. The insertion reports that no new element was inserted.

**Q9. What happens when a missing key is accessed using map's `operator[]`?**

A new element is inserted with a default-constructed mapped value.

**Q10. What is the difference between `find()` and `equal_range()`?**

`find()` locates an element with a matching key. `equal_range()` returns the iterator range containing all elements with equivalent keys.

---

# 📌 22. Chapter Summary — The Big Picture

| Container | Unique Keys | Duplicate Keys | Key-Value Pair |
|---|---|---|---|
| `set` | Yes | No | No |
| `multiset` | No | Yes | No |
| `map` | Yes | No | Yes |
| `multimap` | No | Yes | Yes |

### Complexity Revision

| Operation | Ordered Associative Containers |
|---|---|
| Search | O(log n) |
| Insert | O(log n) |
| Delete | O(log n) |
| Full Traversal | O(n) |
| `lower_bound()` | O(log n) |
| `upper_bound()` | O(log n) |

### Important Concepts to Remember

- Ordered associative containers maintain sorted key order.
- Keys determine how elements are organised.
- Map stores key-value pairs.
- Set stores only keys.
- Multiset and multimap allow duplicate keys.
- `map::operator[]` may insert a missing key.
- `multimap` supports `equal_range()` for duplicate-key lookup.
- Common implementations use balanced search trees.

---

# 🧠 23. Final Engineering Mindset

Yaar, ab ek important shift notice karo. ❤️

Chapter 27 mein hum position-based data organisation seekh rahe the.

Chapter 28 mein hum key-based organisation seekh rahe hain.

Ye difference samajhna bahut important hai.

Suppose tumhe:

- A list of sensor readings maintain karni hai → Sequence container.
- Unique device IDs maintain karne hain → Set.
- Device ID se device information retrieve karni hai → Map.
- Ek device category ke multiple records maintain karne hain → Multimap.
- Repeated measurements sorted form mein maintain karni hain → Multiset.

Ab tum sirf syntax yaad nahi kar rahe.

Tum application requirements ko data structures mein translate karna seekh rahe ho.

**That is the foundation of software engineering.** 🚀

### Chapter Completion Checklist

- [ ] Associative containers ka purpose samjha.
- [ ] `set` implement kiya.
- [ ] `multiset` implement kiya.
- [ ] `map` implement kiya.
- [ ] `multimap` implement kiya.
- [ ] Unique vs duplicate keys samjhe.
- [ ] `find()` aur `count()` use kiya.
- [ ] `lower_bound()` aur `upper_bound()` use kiya.
- [ ] `equal_range()` implement kiya.
- [ ] Word frequency counter banaya.
- [ ] Student Record Manager implement kiya.

---

# ⏭️ NEXT CHAPTER 29 — UNORDERED CONTAINERS: UNORDERED_SET & UNORDERED_MAP

Next chapter mein hum ek interesting performance concept explore karenge:

**Hashing!** ⚡

Hum seekhenge:

- Hash functions.
- Hash tables.
- Buckets.
- Collisions.
- Collision handling.
- `unordered_set`.
- `unordered_map`.
- Average O(1) vs worst-case O(n).
- Real-world lookup systems.

Aur sabse interesting question:

**Agar map searching O(log n) karta hai, toh kya unordered_map O(1) searching kar sakta hai?**

Iska answer next chapter mein practically samjhenge. 🔥
