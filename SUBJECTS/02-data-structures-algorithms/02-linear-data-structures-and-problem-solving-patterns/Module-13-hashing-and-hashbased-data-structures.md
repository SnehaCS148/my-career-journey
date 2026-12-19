# 📘 Module 13 — Hashing & Hash-Based Data Structures

> **Stage II — Linear Data Structures & Problem-Solving Patterns** 🚀  
> **Module Number:** 13  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand hashing, hash functions, hash tables, collision resolution, hash-based containers and their applications in algorithm design and systems engineering.

---

# 🧠 1. Welcome to the World of Hashing

Imagine your college has 5,000 students. 🎓

Every student has:

- A unique roll number.
- A name.
- A department.
- A semester.
- Academic records.

Now suppose someone asks:

**"Find the student whose roll number is 1042."**

One approach is to check every student's record until we find roll number 1042.

This is called linear searching.

In the worst case:

\[
O(n)
\]

That means the number of comparisons can grow with the number of students.

But what if we could calculate where the record should be stored using the roll number itself?

For example:

\[
index=1042\bmod 10
\]

\[
index=2
\]

We could use the calculated index to access a storage location.

This is the fundamental intuition behind hashing.

## 1.1 What Is Hashing?

Hashing is a technique that transforms a key into a value, commonly called a hash value, using a mathematical or computational function called a **Hash Function**.

The hash value can be used to determine where an element should be stored or searched for in a hash-based data structure.

The general process is:

```text
          KEY
           |
           v
     +-------------+
     | Hash        |
     | Function    |
     +-------------+
           |
           v
       Hash Value
           |
           v
     Storage Location
           |
           v
       Hash Table
```

Mathematically:

\[
\boxed{h(key)=index}
\]

Where:

- \(h\) = hash function.
- `key` = input value.
- `index` = calculated storage position.

**Important:** A hash function does not necessarily produce a unique index for every key. 🧩

Different keys can produce the same index, which creates a collision.

We'll understand that properly later.

---

# 🎯 2. Why Do We Need Hashing?

Before learning how hashing works, understand the problem it solves.

Suppose we have:

```text
Roll Numbers:

101
102
103
104
105
106
107
```

We want to find roll number 106.

## 2.1 Linear Search

We check:

```text
101 → Not Found
102 → Not Found
103 → Not Found
104 → Not Found
105 → Not Found
106 → Found
```

The algorithm checks elements one by one.

Time complexity:

\[
O(n)
\]

## 2.2 Hash-Based Lookup

Suppose we have a hash function:

\[
h(key)=key\bmod 10
\]

For roll number 106:

\[
h(106)=106\bmod 10=6
\]

We calculate the index directly.

This can provide average-case lookup complexity of:

\[
\boxed{O(1)}
\]

That means average lookup time can remain approximately constant as the number of stored elements increases, under suitable assumptions about the hash function and table behaviour.

## 2.3 Hashing Is Not Always O(1)

This is important for examinations and interviews.

Hash-based operations are commonly:

| Operation | Average Case | Worst Case |
|---|---:|---:|
| Insert | O(1) | O(n) |
| Search | O(1) | O(n) |
| Delete | O(1) | O(n) |

The worst case can occur when many keys collide and must be handled together.

Never blindly write that hashing always takes O(1).

---

# 🗺️ 3. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Hashing and Hash-Based Data Organisation

**Objective:** Understand the fundamental purpose of hashing.

Topics:

1. Introduction to searching and data retrieval.
2. Problems with linear searching.
3. Introduction to hashing.
4. What is a key?
5. What is a value?
6. Key-value relationships.
7. Hash functions.
8. Hash values.
9. Hash table.
10. Hash indices.
11. Hash-based lookup.
12. Direct addressing versus hashing.
13. Hashing versus searching.
14. Hashing applications.
15. Advantages and limitations.
16. Hashing terminology.

**Conceptual milestone:** Explain why hashing is useful and how keys are mapped to storage locations.

## 📖 Chapter 02 — Mathematical Foundations of Hashing

**Objective:** Develop the mathematical understanding required for hash functions.

Topics:

1. Integer arithmetic.
2. Division and remainder.
3. Modulo operator.
4. Positive and negative modulo considerations.
5. Number distribution.
6. Prime numbers.
7. Modular arithmetic.
8. Mapping large values to smaller ranges.
9. Index generation.
10. Hash-value ranges.
11. Mathematical properties of hash functions.
12. Distribution analysis.
13. Basic numerical exercises.
14. Hash-function examples.

Important relationship:

\[
0\le h(key)<m
\]

Where \(m\) is the hash-table capacity.

**Conceptual milestone:** Understand how mathematical functions map keys into a limited range of indices.

## 📖 Chapter 03 — Hash Functions and Their Design

**Objective:** Understand how hash functions are constructed.

Topics:

1. What makes a hash function?
2. Division method.
3. Multiplication method.
4. Mid-square method.
5. Folding method.
6. Digit extraction.
7. Polynomial string hashing.
8. Integer hash functions.
9. String hash functions.
10. Distribution quality.
11. Deterministic behaviour.
12. Uniform distribution.
13. Hash-function evaluation.
14. Poor hash-function examples.
15. Designing simple hash functions.
16. Limitations of basic hash functions.

**Conceptual milestone:** Design and evaluate simple hash functions.

## 📖 Chapter 04 — Hash Tables and Internal Memory Representation

**Objective:** Understand how hash tables organise data in memory.

Topics:

1. Hash-table structure.
2. Bucket representation.
3. Key-value storage.
4. Table capacity.
5. Hash-index calculation.
6. Element insertion.
7. Element retrieval.
8. Element deletion.
9. Empty buckets.
10. Occupied buckets.
11. Hash-table state.
12. Memory representation.
13. Array-based implementation.
14. Table initialisation.
15. Hash-table traversal.
16. Basic implementation.

**Conceptual milestone:** Explain how a hash table uses a hash function to organise stored elements.

## 📖 Chapter 05 — Hash Collisions and Collision Analysis

**Objective:** Understand one of the most important problems in hashing.

A collision occurs when two different keys produce the same hash-table index.

Suppose:

\[
h(key)=key\bmod 10
\]

For key 12:

\[
h(12)=2
\]

For key 22:

\[
h(22)=2
\]

For key 32:

\[
h(32)=2
\]

All three keys map to index 2.

This is called a collision.

Topics:

1. What is a collision?
2. Why collisions occur.
3. Collision examples.
4. Collision probability.
5. Birthday paradox intuition.
6. Load factor.
7. Collision frequency.
8. Hash-table clustering.
9. Poor hash-function behaviour.
10. Collision handling requirements.
11. Performance impact.
12. Collision analysis.
13. Mathematical examples.
14. Engineering implications.

**Conceptual milestone:** Explain why collisions are unavoidable in many practical hash tables and why collision handling is necessary.

## 📖 Chapter 06 — Collision Resolution Using Separate Chaining

**Objective:** Understand how multiple keys can share the same hash-table bucket.

Separate chaining stores collided elements in a collection associated with the same bucket.

A common implementation uses linked lists.

Example:

```text
Index       Bucket

  0         NULL

  1         NULL

  2         [12] → [22] → [32] → NULL

  3         NULL

  4         [14] → [24] → NULL
```

Topics:

1. Introduction to separate chaining.
2. Bucket-based storage.
3. Linked-list chaining.
4. Collision insertion.
5. Collision searching.
6. Collision deletion.
7. Bucket traversal.
8. Empty bucket handling.
9. Duplicate-key handling.
10. Load factor.
11. Average chain length.
12. Complexity analysis.
13. Advantages and disadvantages.
14. C++ implementation.

**Conceptual milestone:** Implement a hash table using separate chaining.

## 📖 Chapter 07 — Collision Resolution Using Open Addressing

**Objective:** Understand collision handling without external linked-list buckets.

Open addressing stores all entries directly inside the hash-table array.

When a collision occurs, another available position is searched.

Topics:

1. Introduction to open addressing.
2. Probe sequences.
3. Linear probing.
4. Quadratic probing.
5. Double hashing.
6. Probe calculation.
7. Insertion.
8. Searching.
9. Deletion.
10. Tombstones.
11. Empty-slot conditions.
12. Full-table conditions.
13. Primary clustering.
14. Secondary clustering.
15. Load-factor limitations.
16. Complexity analysis.

**Conceptual milestone:** Understand how open addressing searches for alternative storage positions.

## 📖 Chapter 08 — Linear Probing

**Objective:** Master the simplest open-addressing technique.

When a collision occurs, inspect the next position.

Formula:

\[
\boxed{h_i(key)=(h(key)+i)\bmod m}
\]

Where:

- \(i\) = probe number.
- \(m\) = table capacity.

Example:

\[
h(key)=key\bmod 10
\]

Insert:

```text
12, 22, 32
```

All initially map to index 2.

The resulting table:

```text
Index      Value

  0         -
  1         -
  2         12
  3         22
  4         32
  5         -
  6         -
  7         -
  8         -
  9         -
```

Topics:

1. Linear probing principle.
2. Probe sequence.
3. Insertion algorithm.
4. Search algorithm.
5. Deletion algorithm.
6. Tombstone markers.
7. Primary clustering.
8. Load factor.
9. Dry-run analysis.
10. Complexity.
11. Implementation.
12. Common mistakes.

**Conceptual milestone:** Calculate and trace linear-probing operations independently.

## 📖 Chapter 09 — Quadratic Probing

**Objective:** Understand how quadratic probing reduces primary clustering.

Instead of moving one position at a time, quadratic probing uses a quadratic expression.

A common form is:

\[
\boxed{h_i(key)=(h(key)+c_1i+c_2i^2)\bmod m}
\]

Where:

- \(c_1\) and \(c_2\) are constants.
- \(i\) is the probe number.
- \(m\) is the table capacity.

Topics:

1. Quadratic probing principle.
2. Mathematical derivation.
3. Probe sequence.
4. Collision handling.
5. Insertion.
6. Searching.
7. Deletion.
8. Primary clustering comparison.
9. Secondary clustering.
10. Table-capacity considerations.
11. Probe-cycle limitations.
12. Complexity analysis.
13. Numerical exercises.
14. C++ implementation.

**Conceptual milestone:** Generate quadratic probe sequences and understand their limitations.

## 📖 Chapter 10 — Double Hashing

**Objective:** Understand a more flexible open-addressing strategy.

Double hashing uses two hash functions.

A common formula is:

\[
\boxed{h_i(key)=(h_1(key)+i\cdot h_2(key))\bmod m}
\]

The second hash function determines the step size.

Topics:

1. Double-hashing principle.
2. Primary hash function.
3. Secondary hash function.
4. Probe sequence.
5. Step-size calculation.
6. Coprime requirements.
7. Insertion.
8. Searching.
9. Deletion.
10. Collision distribution.
11. Clustering comparison.
12. Capacity selection.
13. Complexity.
14. Implementation.

**Conceptual milestone:** Understand why double hashing can produce more varied probe sequences than linear probing.

## 📖 Chapter 11 — Load Factor, Rehashing and Dynamic Hash Tables

**Objective:** Understand how hash tables maintain performance as data grows.

Load factor:

\[
\boxed{\alpha=\frac{n}{m}}
\]

Where:

- \(n\) = number of stored elements.
- \(m\) = number of buckets or slots, according to the table representation.

For example:

\[
n=50,\quad m=100
\]

\[
\alpha=\frac{50}{100}=0.5
\]

Topics:

1. Definition of load factor.
2. Load factor in chaining.
3. Load factor in open addressing.
4. Performance relationship.
5. Table capacity.
6. Dynamic resizing.
7. Rehashing.
8. New-table allocation.
9. Reinsertion of existing elements.
10. Hash-index recalculation.
11. Amortised insertion complexity.
12. Memory overhead.
13. Rehashing costs.
14. Threshold selection.
15. Practical hash-table behaviour.

**Conceptual milestone:** Explain why hash tables resize and why rehashing requires recalculating indices.

## 📖 Chapter 12 — Hash Maps and Key-Value Data Structures

**Objective:** Understand dictionary-style data storage.

A hash map stores relationships between keys and values.

Example:

```text
Roll Number → Student Name

101 → Aman
102 → Rahul
103 → Sneha
104 → Priya
```

Topics:

1. Introduction to maps.
2. Key-value pairs.
3. Unique keys.
4. Value retrieval.
5. Insertion.
6. Updating values.
7. Searching by key.
8. Deletion.
9. Iteration.
10. Duplicate-key behaviour.
11. Hash-map applications.
12. C++ `unordered_map`.
13. Python dictionaries.
14. Complexity analysis.
15. Practical examples.

**Conceptual milestone:** Use hash maps to solve key-value lookup problems.

## 📖 Chapter 13 — Hash Sets and Unique Element Management

**Objective:** Understand hash-based storage of unique values.

A hash set stores distinct elements without requiring an associated value.

Example:

```text
Input:

10, 20, 10, 30, 20, 40

Hash Set:

10, 20, 30, 40
```

Topics:

1. Introduction to sets.
2. Unique-element storage.
3. Duplicate detection.
4. Insertion.
5. Searching.
6. Deletion.
7. Membership checking.
8. C++ `unordered_set`.
9. Python `set`.
10. Hash-set applications.
11. Complexity analysis.
12. Set versus map.
13. Hash set versus ordered set.

**Conceptual milestone:** Use hash sets for membership testing and duplicate elimination.

## 📖 Chapter 14 — Hashing for Strings and Custom Data Types

**Objective:** Understand how hashing works beyond integers.

Topics:

1. String keys.
2. Character-based hashing.
3. Polynomial rolling hash.
4. String hash collisions.
5. Prefix-based string hashing.
6. Hashing pairs.
7. Hashing tuples.
8. Custom hash functions.
9. Custom equality comparisons.
10. Hashing structures.
11. C++ custom hash functors.
12. Hashing user-defined classes.
13. Hash consistency.
14. Collision analysis.
15. Practical applications.

**Conceptual milestone:** Understand how complex objects and strings can be used as hash-table keys.

**Important distinction:** Rolling hashes are useful for string-processing algorithms, while hash tables use hash functions to organise keys into buckets.

## 📖 Chapter 15 — Hash-Based Algorithmic Problem-Solving Patterns

**Objective:** Recognise when hashing can reduce algorithmic complexity.

Topics:

1. Frequency counting.
2. Duplicate detection.
3. Membership testing.
4. Complement lookup.
5. Pair-sum problems.
6. Grouping elements.
7. Frequency maps.
8. First non-repeating element.
9. Subarray sum counting.
10. Prefix-sum hashing.
11. Anagram grouping.
12. Longest consecutive sequence.
13. Distinct-element counting.
14. Hash-based optimisation.
15. Brute-force versus hash-based approaches.
16. Complexity analysis.

**Conceptual milestone:** Select appropriate hash-based techniques when solving unfamiliar programming problems.

## 📖 Chapter 16 — Hashing in Real-World Systems Engineering

**Objective:** Connect hashing with practical computer systems.

Topics:

1. Symbol tables.
2. Compiler identifier lookup.
3. Database indexing concepts.
4. Caching systems.
5. File metadata lookup.
6. Content-addressed storage.
7. Distributed hash tables.
8. Hash-based routing.
9. Load balancing.
10. Deduplication.
11. Software package management.
12. Fast lookup structures.
13. Hash-table memory management.
14. Performance trade-offs.
15. Systems-level applications.

**Conceptual milestone:** Understand how hashing supports efficient lookup and organisation in large software systems.

## 📖 Chapter 17 — Hashing Correctness, Complexity and Security

**Objective:** Develop mathematical and engineering confidence.

Topics:

1. Hash-function correctness.
2. Equality and hashing contracts.
3. Collision handling correctness.
4. Hash-table invariants.
5. Average-case analysis.
6. Worst-case analysis.
7. Load-factor analysis.
8. Expected complexity.
9. Amortised complexity.
10. Collision attacks.
11. Hash-flooding attacks.
12. Cryptographic versus non-cryptographic hashing.
13. Hash-table security considerations.
14. Randomised hash functions.
15. Hash-function quality.
16. Debugging.
17. Testing.
18. Memory safety.

**Conceptual milestone:** Understand the difference between efficient hashing, collision resistance and cryptographic security.

## 📖 Chapter 18 — Hashing Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent understanding and implementation ability.

Activities:

1. Implement a basic hash function.
2. Build an array-based hash table.
3. Implement separate chaining.
4. Implement linear probing.
5. Implement quadratic probing.
6. Implement double hashing.
7. Implement rehashing.
8. Implement a hash map.
9. Implement a hash set.
10. Solve frequency-counting problems.
11. Solve duplicate-detection problems.
12. Solve prefix-sum hashing problems.
13. Analyse collisions.
14. Compare hash functions.
15. Write correctness explanations.
16. Solve AKTU-style questions.
17. Solve GATE-style questions.
18. Complete an engineering project.

**Conceptual milestone:** Independently design, implement, test and analyse hash-based data structures.

---

# 🧩 4. Fundamental Concepts You Must Understand

## 4.1 Key and Value

A key identifies a record.

A value contains the information associated with that key.

Example:

```text
Key                 Value

101                 Aman
102                 Rahul
103                 Sneha
```

Here:

- `101` is a key.
- `Aman` is its associated value.

A hash map stores key-value relationships.

A hash set stores unique keys without requiring separate associated values.

## 4.2 Hash Function

A hash function transforms a key into a hash value.

Example:

\[
h(key)=key\bmod 10
\]

For key 123:

\[
h(123)=123\bmod 10
\]

\[
h(123)=3
\]

The resulting index is 3.

For a table of capacity \(m\), a simple modulo-based hash function can be written as:

\[
h(key)=key\bmod m
\]

For non-negative integer keys, this produces an index in the valid range:

\[
0\le h(key)<m
\]

## 4.3 Hash Table

A hash table is a data structure that uses hashing to organise and retrieve elements.

A simplified representation:

```text
Index       Stored Value

  0             45
  1             21
  2             72
  3             13
  4             84
  5             36
```

The table uses a hash function to determine where each key belongs.

---

# ⚠️ 5. Hash Collisions

A collision occurs when different keys produce the same hash-table index.

Suppose:

\[
h(key)=key\bmod 10
\]

Then:

\[
h(15)=5
\]

\[
h(25)=5
\]

\[
h(35)=5
\]

All three keys map to index 5.

```text
Index 5

+----+
| 15 |
+----+
```

What about 25 and 35?

We need a collision-resolution strategy.

The two major approaches are:

1. Separate chaining.
2. Open addressing.

## 5.1 Separate Chaining

Store multiple elements in the same bucket.

```text
Index 5

[15] → [25] → [35] → NULL
```

## 5.2 Open Addressing

Find another available slot in the hash-table array.

Example using linear probing:

```text
Index       Value

  0          -
  1          -
  2          -
  3          -
  4          -
  5          15
  6          25
  7          35
  8          -
  9          -
```

The elements are stored directly inside the array.

---

# 📐 6. Load Factor

Load factor describes how full a hash table is.

\[
\boxed{\alpha=\frac{n}{m}}
\]

Where:

- \(n\) = number of stored entries.
- \(m\) = number of buckets or slots.

Example:

```text
Stored elements = 40
Table capacity  = 100
```

\[
\alpha=\frac{40}{100}=0.4
\]

A load factor of 0.4 means the table contains 40% as many entries as its capacity, under the chosen definition.

For separate chaining, load factor can exceed 1 because a bucket can contain multiple entries.

For conventional open addressing, the load factor must remain below 1 because every stored element occupies a table slot.

---

# 🔁 7. Rehashing

Suppose a hash table becomes crowded.

Its lookup and insertion performance may deteriorate.

The table can be resized.

This process is called rehashing.

```text
OLD TABLE

Capacity = 5

[10] [20] [30] [40] [50]


       RESIZE


NEW TABLE

Capacity = 10

[ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ] [ ]
```

The existing elements must be inserted into the new table using the new capacity.

Why?

Because the hash index may depend on table capacity.

For example:

\[
h(key)=key\bmod 5
\]

and:

\[
h(key)=key\bmod 10
\]

can produce different indices.

Therefore, simply copying old positions is generally incorrect.

---

# 💻 8. C++20 Hash-Based Containers

C++ provides hash-based containers through the standard library.

Important headers:

```cpp
#include <unordered_map>
#include <unordered_set>
```

## 8.1 unordered_map

An `unordered_map` stores key-value pairs.

```cpp
#include <iostream>
#include <unordered_map>
#include <string>
using namespace std;

int main() {
    unordered_map<int, string> students;

    students[101] = "Aman";
    students[102] = "Rahul";
    students[103] = "Sneha";

    cout << students[101] << "\n";

    return 0;
}
```

Output:

```text
Aman
```

## 8.2 unordered_set

An `unordered_set` stores unique values.

```cpp
#include <iostream>
#include <unordered_set>
using namespace std;

int main() {
    unordered_set<int> numbers;

    numbers.insert(10);
    numbers.insert(20);
    numbers.insert(10);
    numbers.insert(30);

    cout << numbers.size() << "\n";

    return 0;
}
```

Output:

```text
3
```

The duplicate value 10 is not stored as another distinct set element.

## 8.3 Important C++ Containers

| Container | Purpose | Typical Average Lookup |
|---|---|---:|
| `unordered_map` | Key-value storage | O(1) |
| `unordered_set` | Unique-value storage | O(1) |
| `map` | Ordered key-value storage | O(log n) |
| `set` | Ordered unique values | O(log n) |

`map` and `set` are generally tree-based ordered containers, not hash tables.

---

# 🧠 9. Hashing Problem-Solving Patterns

Hashing is extremely useful in algorithmic problem solving.

## Pattern 1 — Frequency Counting

Count how many times each value appears.

Example:

```text
Input:

[1, 2, 2, 3, 3, 3]
```

Frequency:

```text
1 → 1
2 → 2
3 → 3
```

C++:

```cpp
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;

int main() {
    vector<int> arr = {1, 2, 2, 3, 3, 3};

    unordered_map<int, int> freq;

    for (int x : arr) {
        freq[x]++;
    }

    for (const auto& [value, count] : freq) {
        cout << value << " -> " << count << "\n";
    }
}
```

## Pattern 2 — Duplicate Detection

Use a hash set to check whether an element has appeared before.

```cpp
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;

bool containsDuplicate(const vector<int>& arr) {
    unordered_set<int> seen;

    for (int x : arr) {
        if (seen.count(x)) {
            return true;
        }

        seen.insert(x);
    }

    return false;
}
```

## Pattern 3 — Complement Lookup

Consider the Two Sum problem.

Given:

```text
Array = [2, 7, 11, 15]
Target = 9
```

We need:

\[
a+b=9
\]

For every current number:

\[
complement=target-current
\]

For 2:

\[
9-2=7
\]

We search for 7 in the hash map.

C++:

```cpp
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;

vector<int> twoSum(
    const vector<int>& nums,
    int target
) {
    unordered_map<int, int> seen;

    for (int i = 0; i < static_cast<int>(nums.size()); i++) {
        int complement = target - nums[i];

        auto it = seen.find(complement);

        if (it != seen.end()) {
            return {it->second, i};
        }

        seen[nums[i]] = i;
    }

    return {};
}
```

Expected average time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(n)
\]

This is a classic example of replacing repeated searching with hash-based lookup.

---

# 🔐 10. Hashing Versus Cryptographic Hashing

This distinction is extremely important.

Ordinary hash-table hashing and cryptographic hashing serve different purposes.

| Feature | Hash-Table Hashing | Cryptographic Hashing |
|---|---|---|
| Primary objective | Efficient lookup | Security properties |
| Main application | Hash maps and sets | Integrity and authentication systems |
| Speed | Usually prioritised | Depends on algorithm and security requirements |
| Collision handling | Required by the table | Collision resistance is a security goal |
| Examples | Integer/string hash functions | SHA-256, SHA-3 |

A hash-table hash function does not automatically provide cryptographic security.

Similarly, cryptographic hashes are not automatically the best choice for ordinary hash-table indexing.

## Important Security Concepts

1. Collision resistance.
2. Preimage resistance.
3. Second-preimage resistance.
4. Hash-flooding attacks.
5. Randomised hashing.
6. Input validation.
7. Denial-of-service considerations.

Cryptographic hashing belongs to a broader security discipline and is introduced here only to establish the distinction.

---

# ⚙️ 11. Hashing in Real-World Systems Engineering

Hashing appears throughout computer science.

## 11.1 Compilers

Compilers use symbol tables to track identifiers such as:

```cpp
int age;
float salary;
string name;
```

A symbol table can store information about variable names, types and scopes.

Hash-based lookup is one possible implementation.

## 11.2 Databases

Databases use several indexing strategies.

Hash indexes can support equality-based lookup.

However, range queries generally need an ordered structure or another suitable indexing strategy.

## 11.3 Caching

A cache can use a key to locate stored data.

Example:

```text
URL → Cached Response
```

A hash-based lookup can help retrieve an entry efficiently.

## 11.4 Deduplication

Hash values can help identify candidate duplicate files or data blocks.

For correctness, systems must account for the possibility of hash collisions.

A hash match alone does not mathematically prove that two arbitrary inputs are identical.

## 11.5 Android and Systems Engineering

Hash-based structures are useful in:

- Native C++ applications.
- Metadata lookup.
- Resource management.
- Caching.
- Package-management systems.
- Configuration lookup.
- Runtime data structures.
- Symbol and identifier management.

---

# 📊 12. Complexity Analysis

Let:

\[
n=\text{number of stored elements}
\]

| Operation | Average Case | Worst Case |
|---|---:|---:|
| Insert | O(1) | O(n) |
| Search | O(1) | O(n) |
| Delete | O(1) | O(n) |
| Frequency update | O(1) | O(n) |
| Duplicate detection over n elements | O(n) expected | O(n²) |
| Two Sum using hashing | O(n) expected | O(n²) |

These are general expected and worst-case bounds for common hash-table implementations, not guarantees that every operation has identical behaviour across all implementations.

For a hash table using separate chaining, expected lookup cost is often described in terms of load factor and hash distribution.

For open addressing, performance becomes increasingly sensitive to occupancy as the table fills.

---

# 🐍 13. Python Reference Implementations

Python provides dictionaries and sets.

## Dictionary

```python
students = {
    101: "Aman",
    102: "Rahul",
    103: "Sneha"
}

print(students[101])
```

Output:

```text
Aman
```

## Set

```python
numbers = {10, 20, 10, 30}

print(numbers)
print(len(numbers))
```

The set contains only distinct values.

Python dictionaries and sets use hash-based implementations.

---

# 🎓 14. Four Integrated Learning Perspectives

## 14.1 AKTU Examination Preparation

Prepare:

- Define hashing.
- Explain hash functions.
- Explain hash tables.
- Define collisions.
- Explain collision-resolution techniques.
- Explain separate chaining.
- Explain linear probing.
- Explain quadratic probing.
- Explain double hashing.
- Define load factor.
- Explain rehashing.
- Analyse average and worst-case complexity.

Practise numerical problems involving hash-table insertion and probing sequences.

## 14.2 GATE Preparation

Develop analytical skills through:

- Hash-index calculations.
- Collision identification.
- Linear probing.
- Quadratic probing.
- Double hashing.
- Load-factor calculations.
- Probe-sequence tracing.
- Clustering analysis.
- Average and worst-case complexity.
- Hash-table state reconstruction.

Practise MCQ, MSQ and NAT questions.

## 14.3 Industry and LeetCode Preparation

Practise:

- Two Sum.
- Contains Duplicate.
- Valid Anagram.
- Group Anagrams.
- Top K Frequent Elements.
- Longest Consecutive Sequence.
- Subarray Sum Equals K.
- First Unique Character in a String.
- Isomorphic Strings.
- Happy Number.
- Intersection of Two Arrays.
- Longest Substring Without Repeating Characters.

Progress through Easy, Medium and Hard problems.

## 14.4 Systems Engineering and Open Source

Understand:

- Hash-table implementation.
- Memory allocation.
- Hash-function quality.
- Cache lookup.
- Symbol tables.
- Metadata storage.
- String hashing.
- Collision handling.
- Rehashing.
- Security considerations.
- Custom hash functions.
- Performance benchmarking.

---

# 🧪 15. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Hashing fundamentals.
- Keys and values.
- Hash functions.
- Hash tables.
- Collisions.
- Collision resolution.

## A2 — Mathematical Test

Evaluate:

- Modulo calculations.
- Hash-index generation.
- Probe sequences.
- Load-factor calculations.
- Collision analysis.
- Complexity reasoning.

## A3 — Implementation Test

Evaluate:

- Basic hash table.
- Separate chaining.
- Linear probing.
- Quadratic probing.
- Double hashing.
- Hash map.
- Hash set.

## A4 — Problem-Solving Test

Evaluate:

- Frequency counting.
- Duplicate detection.
- Complement lookup.
- Prefix-sum hashing.
- Grouping.
- Membership testing.
- Unfamiliar problem solving.

## A5 — Engineering Challenge

Evaluate:

- Correctness.
- Memory safety.
- Collision handling.
- Rehashing.
- Testing.
- Performance.
- Design decisions.
- Engineering documentation.

---

# 📊 16. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied the concept |
| L1 | Concepts Understood | Can explain hashing and collisions |
| L2 | Implementation Completed | Can implement basic hash tables |
| L3 | Standard Problems Solved | Can solve common hash-based problems |
| L4 | Unfamiliar Problems Solved | Can combine hashing with other algorithmic patterns |
| L5 | Advanced Mastery Demonstrated | Can design and evaluate hash-based systems |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 17. Problem Bank and Practice Requirements

Target approximately 90 curated exercises.

| Category | Target |
|---|---:|
| Conceptual questions | 15 |
| Easy programming problems | 15 |
| Medium programming problems | 20 |
| Hard programming problems | 10 |
| GATE-style questions | 10 |
| AKTU-style questions | 15 |
| Independent thinking challenges | 5 |
| **Total** | **90** |

Every significant coding problem should include:

1. Problem identification.
2. Concept and pattern.
3. Problem statement.
4. Constraints.
5. Brute-force intuition.
6. Brute-force C++ implementation.
7. Complexity analysis.
8. Bottleneck identification.
9. Optimised approach.
10. Optimised C++ implementation.
11. Detailed dry run.
12. Correctness explanation.
13. Edge cases.
14. Common mistakes.
15. Related variations.
16. Independent challenge.

Avoid adding duplicate problems simply to increase the count.

---

# 🏗️ 18. Engineering Challenge — Build a Custom Hash Table

**Project Name:** HashCore — Custom Hash Table and Lookup Engine

## Objective

Build a hash-table implementation in C++20 without relying on `std::unordered_map` for the internal implementation.

The goal is to understand how a real hash-based data structure works.

## Required Features

1. Implement a basic hash function.
2. Create an array-based hash table.
3. Support key-value pairs.
4. Implement insertion.
5. Implement searching.
6. Implement deletion.
7. Handle collisions.
8. Implement separate chaining.
9. Implement linear probing.
10. Implement load-factor calculation.
11. Implement resizing.
12. Implement rehashing.
13. Handle duplicate keys.
14. Handle empty buckets.
15. Add automated tests.

## Advanced Features

1. Implement quadratic probing.
2. Implement double hashing.
3. Support string keys.
4. Implement a custom hash function.
5. Add frequency-counting functionality.
6. Add a duplicate-detection utility.
7. Benchmark against `std::unordered_map`.
8. Analyse collision distribution.
9. Compare different table capacities.
10. Document performance trade-offs.

## Engineering Questions

After completing the project, answer:

- Why are collisions unavoidable in many hash-table designs?
- Why does a hash function need good distribution?
- What happens when every key maps to the same bucket?
- Why does linear probing suffer from primary clustering?
- How does quadratic probing change the probe sequence?
- Why does double hashing require careful step-size selection?
- Why does rehashing recalculate the indices?
- Why can a hash-table operation become O(n)?
- Why is a hash-table hash function not necessarily cryptographically secure?
- How do memory layout and cache behaviour influence practical performance?

The project should demonstrate implementation quality, mathematical understanding and independent engineering reasoning.

---

# 📁 19. Suggested Repository Organisation

```text
13-hashing-and-hash-based-data-structures/
│
├── README.md
│
├── concepts/
│   ├── hashing-fundamentals.md
│   ├── mathematical-foundations.md
│   ├── hash-functions.md
│   ├── hash-table-representation.md
│   ├── collision-analysis.md
│   ├── separate-chaining.md
│   ├── open-addressing.md
│   ├── linear-probing.md
│   ├── quadratic-probing.md
│   ├── double-hashing.md
│   ├── load-factor-and-rehashing.md
│   ├── hash-maps.md
│   ├── hash-sets.md
│   ├── string-and-custom-hashing.md
│   ├── hashing-problem-patterns.md
│   ├── systems-engineering-applications.md
│   └── correctness-complexity-and-security.md
│
├── implementations/
│   ├── README.md
│   └── cpp/
│
├── practice/
│   ├── README.md
│   └── problem-solutions/
│
├── assessments/
│   ├── README.md
│   ├── A1-concept-test/
│   ├── A2-mathematical-test/
│   ├── A3-implementation-test/
│   ├── A4-problem-solving-test/
│   └── A5-engineering-challenge/
│
└── engineering-challenge/
    └── README.md
```

This is a suggested organisation, not a requirement to create every file immediately.

Create documentation as the corresponding concepts are taught.

---

# 🧠 20. Independent Learning Rules

Follow these rules throughout the module.

1. Understand keys and values before hash functions.
2. Understand modulo arithmetic before calculating hash indices.
3. Never assume different keys produce different indices.
4. Understand collisions before implementing hash tables.
5. Master separate chaining.
6. Understand open addressing.
7. Trace linear probing manually.
8. Understand quadratic probing and its limitations.
9. Understand double hashing and coprime step sizes.
10. Calculate load factors independently.
11. Understand rehashing.
12. Distinguish hash maps from hash sets.
13. Understand ordered and unordered containers.
14. Understand string hashing.
15. Distinguish rolling hashes from hash-table hashing.
16. Develop brute-force solutions before hash-based optimisation.
17. Analyse average and worst-case complexity separately.
18. Test duplicate keys.
19. Test collision-heavy inputs.
20. Never assume a hash match proves data equality.
21. Understand memory and performance trade-offs.
22. Distinguish ordinary hashing from cryptographic hashing.

---

# 🏁 21. Module Completion Criteria

You can consider Module 13 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain hashing.
- [ ] Explain keys and values.
- [ ] Explain hash functions.
- [ ] Explain hash tables.
- [ ] Explain collisions.
- [ ] Understand separate chaining.
- [ ] Understand open addressing.
- [ ] Explain linear probing.
- [ ] Explain quadratic probing.
- [ ] Explain double hashing.
- [ ] Understand load factor.
- [ ] Explain rehashing.
- [ ] Understand hash maps and hash sets.
- [ ] Distinguish ordinary and cryptographic hashing.

## Programming Ability

- [ ] Implement a basic hash table.
- [ ] Implement separate chaining.
- [ ] Implement linear probing.
- [ ] Implement quadratic probing.
- [ ] Implement double hashing.
- [ ] Implement rehashing.
- [ ] Use `unordered_map`.
- [ ] Use `unordered_set`.
- [ ] Implement frequency counting.
- [ ] Solve Two Sum using hashing.
- [ ] Implement a custom hash function.

## Algorithmic Understanding

- [ ] Calculate hash indices.
- [ ] Trace collision-resolution sequences.
- [ ] Calculate load factors.
- [ ] Understand clustering.
- [ ] Analyse average-case complexity.
- [ ] Analyse worst-case complexity.
- [ ] Recognise hashing patterns.
- [ ] Combine hashing with prefix sums.
- [ ] Solve unfamiliar hash-based problems.

## Engineering Ability

- [ ] Implement safe data structures.
- [ ] Handle collisions correctly.
- [ ] Handle deletion correctly.
- [ ] Understand tombstones.
- [ ] Implement dynamic resizing.
- [ ] Test collision-heavy cases.
- [ ] Compare implementations.
- [ ] Understand security considerations.
- [ ] Complete HashCore.
- [ ] Demonstrate mastery through A1–A5 assessments.

---

# 🚀 22. Final Mission

Hashing is one of the most important techniques for efficient data retrieval.

A beginner knows that a hash function calculates an index.

A programmer knows how to use hash maps and hash sets.

A computer scientist understands collisions, distribution, probing and complexity.

A systems engineer understands memory, rehashing, performance, security and real-world lookup systems.

Your mission is to develop all four levels.

Remember:

- A key identifies an element.
- A hash function calculates a hash value.
- A hash table organises stored data.
- A collision occurs when keys map to the same location.
- Separate chaining stores collided elements in a bucket collection.
- Open addressing searches for alternative slots.
- Load factor measures table occupancy.
- Rehashing rebuilds the table.
- Hash maps store key-value pairs.
- Hash sets store unique elements.

**Think in keys. Understand collisions. Design efficient lookup systems. Become the engineer.** 🚀
