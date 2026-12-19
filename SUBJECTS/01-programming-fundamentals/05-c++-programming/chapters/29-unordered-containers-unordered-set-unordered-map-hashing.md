# ⚡ Chapter 29 — Unordered Containers: Unordered Set, Unordered Map & Hashing

> **Engineering mindset:** Instead of searching through an ordered structure, hashing attempts to calculate where an element should be stored or found. 🚀

---

# 🎯 1. Chapter Mission — What Are We Building?

Pichhle chapter mein humne ordered associative containers seekhe:

- `set`
- `multiset`
- `map`
- `multimap`

Ye containers keys ko sorted order mein maintain karte hain.

Aaj hum explore karenge:

1. Hashing
2. Hash Functions
3. Hash Tables
4. Buckets
5. Hash Collisions
6. Collision Handling
7. `std::unordered_set`
8. `std::unordered_map`
9. Performance and Complexity
10. Practical Engineering Applications

### Learning Outcomes

Chapter complete hone ke baad tum:

- Hashing ka purpose explain kar paoge.
- Hash function ka role samajh paoge.
- Hash table ka conceptual structure draw kar paoge.
- Collision kaise occur hota hai, samajh paoge.
- Collision handling ke common techniques identify kar paoge.
- `unordered_set` aur `unordered_map` implement kar paoge.
- Ordered aur unordered containers compare kar paoge.
- Average O(1) aur worst-case O(n) complexity distinguish kar paoge.
- Real applications mein hashing-based data structures select kar paoge.

---

# 🧩 PART A — HASHING KI FOUNDATION

## 2. Why Do We Need Hashing?

Ek practical problem se start karte hain.

Suppose tum ek application develop kar rahe ho jisme users ke records stored hain.

| User ID | Username |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Priya |
| 104 | Neha |
| 105 | Arjun |

Ab application ko user ID `104` ka record retrieve karna hai.

### Approach 1 — Linear Search

Hum ek-ek record check kar sakte hain.

```cpp
for (const auto& user : users) {
    if (user.id == 104) {
        // User found
    }
}
```

Worst-case complexity:

O(n)

Agar 10 lakh records hain, toh searching expensive ho sakti hai.

### Approach 2 — Ordered Map

```cpp
std::map<int, std::string> users;
```

Searching:

O(log n)

Ye efficient hai, lekin kya isse bhi faster average lookup possible hai?

### Approach 3 — Hashing

```cpp
std::unordered_map<int, std::string> users;
```

Average searching complexity:

**O(1)**

Iska matlab average case mein lookup time collection ke size ke saath linearly increase nahi karta.

Lekin ye guarantee nahi hai ki har search exactly same time legi.

Ab hashing ka internal concept samajhte hain. 🔥

---

## 3. What Is Hashing?

Hashing ek technique hai jisme ek key ko hash function ke through hash value mein convert kiya jata hai.

Conceptually:

```text
        KEY
         |
         v
    HASH FUNCTION
         |
         v
      HASH VALUE
         |
         v
    STORAGE LOCATION
```

Example:

```text
User ID = 104

Hash Function:

h(104) = 4

Data is stored in bucket 4.
```

Yahan `4` ek conceptual bucket index hai.

Actual implementation mein hash value aur bucket selection ka mechanism more sophisticated ho sakta hai.

### Formal Definition

A hash function maps a key to a hash value.

A hash table uses hash values to organise data into buckets so that insertion, searching and deletion can be performed efficiently on average.

### Important Terms

| Term | Meaning |
|---|---|
| Key | Input used to identify an element |
| Hash Function | Function that computes a hash value |
| Hash Value | Output produced by the hash function |
| Hash Table | Data structure organised using hashing |
| Bucket | Storage location or group of locations |
| Collision | Different keys mapping to the same bucket |

---

# ⚙️ PART B — HASH FUNCTIONS

## 4. What Is a Hash Function?

A hash function takes an input key and produces a hash value.

Example:

```text
h(key) = key % 10
```

Here `%` is the modulo operator.

Let's calculate:

| Key | Calculation | Hash Value |
|---|---|---|
| 101 | 101 % 10 | 1 |
| 102 | 102 % 10 | 2 |
| 103 | 103 % 10 | 3 |
| 104 | 104 % 10 | 4 |
| 105 | 105 % 10 | 5 |

Conceptual hash table:

```text
Bucket 0 → Empty
Bucket 1 → 101
Bucket 2 → 102
Bucket 3 → 103
Bucket 4 → 104
Bucket 5 → 105
Bucket 6 → Empty
Bucket 7 → Empty
Bucket 8 → Empty
Bucket 9 → Empty
```

Notice how the hash function maps each key to a bucket.

### Important Properties

A useful hash function should ideally:

1. Be deterministic for a given key during the relevant container operation.
2. Distribute keys effectively across buckets.
3. Be computationally efficient.
4. Produce hash values suitable for the container's bucket-selection mechanism.

### Deterministic Behaviour

A given key must produce a consistent hash value while it is stored in a hash-based container.

Otherwise, the container would not be able to reliably locate its elements.

### Distribution

Suppose most keys map to the same bucket.

Then that bucket becomes crowded, increasing collision handling work.

A good hash function attempts to distribute keys effectively for the expected key distribution.

---

## 5. Simple Hash Function Implementation

Let's implement a small educational hash function.

```cpp
#include <iostream>

int hashFunction(int key) {
    return key % 10;
}

int main() {
    int key = 104;

    int index = hashFunction(key);

    std::cout << "Hash Index: "
              << index;

    return 0;
}
```

Output:

```text
Hash Index: 4
```

### Understand the Logic

```cpp
return key % 10;
```

For key `104`:

```text
104 % 10 = 4
```

Therefore, the calculated index is `4`.

**Important:** This is a teaching example, not a complete production-grade hash table.

---

# 🗂️ PART C — HASH TABLE AND BUCKETS

## 6. What Is a Hash Table?

A hash table is a data structure that stores elements using hash-based organisation.

Its storage is divided conceptually into buckets.

Example:

```text
             HASH TABLE

       +------------------+
       | Bucket 0         |
       +------------------+
       | Bucket 1 → 101   |
       +------------------+
       | Bucket 2 → 102   |
       +------------------+
       | Bucket 3 → 103   |
       +------------------+
       | Bucket 4 → 104   |
       +------------------+
       | Bucket 5         |
       +------------------+
```

The hash function helps identify the bucket associated with a key.

### How Searching Works

Suppose we want key `104`.

Step 1:

```text
Key = 104
```

Step 2:

```text
Hash Function = key % 10
```

Step 3:

```text
104 % 10 = 4
```

Step 4:

```text
Check Bucket 4
```

Step 5:

```text
Element found.
```

Instead of searching every element, the hash table directs us towards a bucket.

This is the fundamental reason hashing can provide average O(1) lookup.

---

# 💥 PART D — HASH COLLISIONS

## 7. What Is a Hash Collision?

Yaar, ab hashing ka sabse important problem samajhte hain. ⚠️

A collision occurs when two or more different keys map to the same bucket.

Consider:

```cpp
h(key) = key % 10
```

Now:

| Key | Hash Calculation | Bucket |
|---|---|---|
| 101 | 101 % 10 | 1 |
| 111 | 111 % 10 | 1 |
| 121 | 121 % 10 | 1 |

All three keys map to bucket `1`.

```text
Bucket 1

101
111
121
```

This is called a collision.

### Why Do Collisions Occur?

Because:

- Number of possible keys can be extremely large.
- Number of available buckets is limited.
- Different keys can produce the same bucket index.

Even a well-designed hash function cannot eliminate every collision when the key space is larger than the available bucket space.

### Important Concept

A collision does not mean that data is lost.

Hash tables use collision-resolution techniques to store and retrieve colliding elements correctly.

---

## 8. Collision Resolution Techniques

There are two major families of collision handling techniques:

1. Separate Chaining.
2. Open Addressing.

Let's understand both.

### A. Separate Chaining

In separate chaining, each bucket maintains a collection of elements that map to that bucket.

A linked list is a common educational implementation.

Example:

```text
Bucket 0 → Empty

Bucket 1 → 101 → 111 → 121

Bucket 2 → 102

Bucket 3 → Empty

Bucket 4 → 104
```

All keys mapping to bucket `1` are stored in the same chain.

#### How Searching Works

Search for `111`.

1. Calculate its hash.
2. Find bucket `1`.
3. Traverse the bucket's chain.
4. Compare keys.
5. Return the matching element.

#### Advantages

- Simple collision handling.
- Multiple elements can occupy one bucket.
- Deletion is relatively straightforward.

#### Disadvantages

- Additional memory may be required for links or nodes.
- Long chains can increase lookup time.
- Poor hash distribution can reduce performance.

### B. Open Addressing

Open addressing stores all elements directly within the table's available slots.

When a collision occurs, another position is searched according to a probing strategy.

Three important methods:

1. Linear Probing.
2. Quadratic Probing.
3. Double Hashing.

These are important DSA concepts.

---

## 9. Linear Probing

Linear probing checks the next available position when a collision occurs.

Formula:

```text
h(key, i) = (h(key) + i) % table_size
```

Where:

- `h(key)` = original hash index.
- `i` = probing attempt.
- `table_size` = number of available slots.

### Example

Assume:

```text
Table Size = 10

h(key) = key % 10
```

Insert:

```text
101, 111, 121
```

For `101`:

```text
101 % 10 = 1
```

Bucket `1` is empty.

Store `101`.

For `111`:

```text
111 % 10 = 1
```

Bucket `1` is occupied.

Check next bucket:

```text
(1 + 1) % 10 = 2
```

Store `111` at bucket `2`.

For `121`:

```text
121 % 10 = 1
```

Bucket `1` occupied.

Bucket `2` occupied.

Check bucket `3`.

Store `121` at bucket `3`.

Final table:

```text
Bucket 0 → Empty
Bucket 1 → 101
Bucket 2 → 111
Bucket 3 → 121
Bucket 4 → Empty
...
```

### Disadvantage

Linear probing can produce primary clustering.

This means consecutive occupied slots may form long groups, increasing probing work.

---

## 10. Quadratic Probing

Quadratic probing uses quadratic increments to search for another available slot.

A common formula is:

```text
h(key, i) = (h(key) + c1*i + c2*i*i) % table_size
```

Where:

- `c1` and `c2` are constants.
- `i` is the probing attempt.

For a simplified example:

```text
h(key, i) = (h(key) + i*i) % table_size
```

If original bucket is `1`:

| Attempt | Calculation | Bucket |
|---|---|---|
| 0 | 1 + 0² | 1 |
| 1 | 1 + 1² | 2 |
| 2 | 1 + 2² | 5 |
| 3 | 1 + 3² | 0 |

All calculations are performed modulo table size.

### Advantage

It reduces primary clustering compared with linear probing.

### Limitation

Depending on table size and probing constants, it may not visit every available slot.

Correct implementation requires careful table-size and probing design.

---

## 11. Double Hashing

Double hashing uses two hash functions.

Formula:

```text
h(key, i) = (h1(key) + i * h2(key)) % table_size
```

Where:

- `h1(key)` determines the initial bucket.
- `h2(key)` determines the step size.

The second hash function helps determine how far to move during collision resolution.

### Example

Assume:

```text
h1(key) = key % 10

h2(key) = 7 - (key % 7)
```

For key `101`:

```text
h1(101) = 1
```

```text
h2(101) = 7 - 3 = 4
```

Initial position:

```text
1
```

Next probe:

```text
(1 + 4) % 10 = 5
```

Next:

```text
(1 + 2*4) % 10 = 9
```

Double hashing can reduce clustering, but the second hash function must be designed carefully.

### Collision Handling Comparison

| Technique | Main Idea | Limitation |
|---|---|---|
| Separate Chaining | Multiple elements per bucket | Chain traversal |
| Linear Probing | Check next slot | Primary clustering |
| Quadratic Probing | Quadratic jumps | May not visit all slots |
| Double Hashing | Second hash determines step | More complex design |

**AKTU exam tip:** Collision resolution techniques are important theoretical and programming topics. Understand their formulas and insertion dry runs. 📚

---

# 📊 PART E — LOAD FACTOR AND REHASHING

## 12. What Is Load Factor?

Load factor measures how full a hash table is.

Formula:

```text
Load Factor = Number of Elements / Number of Buckets
```

Represented by:

```text
α = N / B
```

Where:

- `N` = Number of elements.
- `B` = Number of buckets.
- `α` = Load factor.

### Example

Suppose:

```text
Elements = 50

Buckets = 100
```

Then:

```text
Load Factor = 50 / 100

             = 0.5
```

### Why Is Load Factor Important?

As the table becomes more populated, collisions may become more frequent.

The impact depends on:

- Hash function quality.
- Key distribution.
- Collision-resolution strategy.
- Container implementation.

---

## 13. What Is Rehashing?

Rehashing is the process of reorganising elements when a hash table changes its bucket arrangement.

It may involve allocating a larger bucket array and redistributing existing elements.

Conceptually:

```text
BEFORE REHASHING

10 Buckets

[Elements distributed among 10 buckets]


          |
          v

       REHASHING


          |
          v

AFTER REHASHING

20 Buckets

[Elements redistributed among 20 buckets]
```

### Why Is Rehashing Needed?

To maintain an appropriate load factor and support efficient average operations.

In C++ unordered containers, rehashing can happen when insertion causes the load factor to exceed the maximum load factor.

### Important C++ Functions

```cpp
bucket_count()
```

Returns the current number of buckets.

```cpp
load_factor()
```

Returns the current load factor.

```cpp
max_load_factor()
```

Returns the maximum load factor threshold.

```cpp
rehash(n)
```

Requests a bucket count of at least `n`.

```cpp
reserve(n)
```

Requests sufficient bucket capacity for at least `n` elements without exceeding the current maximum load-factor policy.

Example:

```cpp
#include <iostream>
#include <unordered_set>

int main() {
    std::unordered_set<int> numbers;

    numbers.reserve(100);

    numbers.insert(10);
    numbers.insert(20);
    numbers.insert(30);

    std::cout << "Size: "
              << numbers.size() << '\n';

    std::cout << "Buckets: "
              << numbers.bucket_count() << '\n';

    std::cout << "Load Factor: "
              << numbers.load_factor() << '\n';

    return 0;
}
```

Exact bucket count depends on the implementation.

---

# ⚡ PART F — STD::UNORDERED_SET

## 14. What Is `std::unordered_set`?

`std::unordered_set` is an associative container that stores unique keys using hash-based organisation.

Header:

```cpp
#include <unordered_set>
```

### Important Properties

1. Stores unique keys.
2. Does not maintain sorted order.
3. Uses hashing for lookup.
4. Average search complexity is O(1).
5. Worst-case search complexity is O(n).
6. Supports insertion and deletion.

### Basic Example

```cpp
#include <iostream>
#include <unordered_set>

int main() {
    std::unordered_set<int> numbers;

    numbers.insert(30);
    numbers.insert(10);
    numbers.insert(20);
    numbers.insert(10);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Possible output:

```text
20 10 30
```

Another implementation may produce a different order.

Why?

Because `unordered_set` does not guarantee sorted iteration order or any particular iteration order.

### Important Operations

| Operation | Purpose |
|---|---|
| `insert()` | Insert a unique key |
| `erase()` | Remove a key |
| `find()` | Search for a key |
| `count()` | Check occurrence count |
| `contains()` | Check existence (C++20) |
| `size()` | Number of elements |
| `empty()` | Check whether empty |
| `clear()` | Remove all elements |
| `bucket_count()` | Number of buckets |
| `load_factor()` | Current load factor |
| `reserve()` | Request capacity for elements |

### Example — Searching

```cpp
#include <iostream>
#include <unordered_set>

int main() {
    std::unordered_set<int> numbers = {
        10, 20, 30, 40
    };

    auto it = numbers.find(30);

    if (it != numbers.end()) {
        std::cout << "Found";
    } else {
        std::cout << "Not Found";
    }

    return 0;
}
```

Output:

```text
Found
```

---

# 🟢 PART G — STD::UNORDERED_MAP

## 15. What Is `std::unordered_map`?

`std::unordered_map` stores key-value pairs using hash-based organisation.

Each key is unique.

Header:

```cpp
#include <unordered_map>
```

### Basic Syntax

```cpp
std::unordered_map<int, std::string> users;
```

Here:

- `int` represents the key type.
- `std::string` represents the mapped value type.

### First Program

```cpp
#include <iostream>
#include <unordered_map>
#include <string>

int main() {
    std::unordered_map<int, std::string> users;

    users[101] = "Aman";
    users[102] = "Rahul";
    users[103] = "Priya";

    for (const auto& user : users) {
        std::cout << user.first
                  << " : "
                  << user.second
                  << '\n';
    }

    return 0;
}
```

Output order is unspecified.

For example:

```text
102 : Rahul
101 : Aman
103 : Priya
```

Another execution or implementation may produce a different order.

### Important Operations

| Operation | Purpose |
|---|---|
| `insert()` | Insert key-value pair |
| `emplace()` | Construct an element |
| `operator[]` | Access or insert mapped value |
| `at()` | Bounds-checked access |
| `find()` | Search by key |
| `erase()` | Remove entry |
| `contains()` | Check existence (C++20) |
| `size()` | Number of entries |
| `bucket_count()` | Number of buckets |
| `load_factor()` | Current load factor |
| `reserve()` | Request capacity for elements |

### Example — User Lookup System

```cpp
#include <iostream>
#include <unordered_map>
#include <string>

int main() {
    std::unordered_map<int, std::string> users;

    users[101] = "Aman";
    users[102] = "Rahul";
    users[103] = "Priya";

    int id = 102;

    auto it = users.find(id);

    if (it != users.end()) {
        std::cout << "User Found: "
                  << it->second;
    } else {
        std::cout << "User Not Found";
    }

    return 0;
}
```

Output:

```text
User Found: Rahul
```

### Why Is This Useful?

Applications frequently need to retrieve data using identifiers:

- User ID.
- Product ID.
- Device ID.
- Session ID.
- Configuration key.

`unordered_map` is useful when fast average lookup is more important than sorted iteration.

---

# ⚖️ PART H — MAP VS UNORDERED_MAP

## 16. Ordered vs Unordered Associative Containers

This comparison is extremely important.

| Feature | `std::map` | `std::unordered_map` |
|---|---|---|
| Organisation | Ordered | Hash-based |
| Typical implementation | Balanced search tree | Hash table |
| Key order | Sorted | No guaranteed order |
| Search | O(log n) | Average O(1), worst O(n) |
| Insert | O(log n) | Average O(1), worst O(n) |
| Delete | O(log n) | Average O(1), worst O(n) |
| Range queries | Efficient | Not naturally supported |
| Hash function | Not required | Required |
| Rehashing | No | Yes |

### When Should You Use `map`?

When:

- Sorted keys are required.
- Ordered traversal matters.
- Range queries are important.
- Predictable logarithmic complexity is preferred.

### When Should You Use `unordered_map`?

When:

- Fast average lookup is important.
- Sorted order is unnecessary.
- Keys have a suitable hash function.
- Hash table memory overhead is acceptable.

### Important Engineering Rule

Do not choose `unordered_map` simply because O(1) looks better than O(log n).

The correct choice depends on workload, memory requirements, key distribution and performance measurements.

---

# 🧠 PART I — HASHING IN C++ WITH CUSTOM TYPES

## 17. Custom Hash Functions

C++ standard library provides hash support for many standard types.

For example:

```cpp
std::unordered_map<int, std::string> users;
```

The standard library provides a suitable hash function for `int`.

But what if you want to use your own class as a key?

Consider:

```cpp
struct Device {
    int id;
};
```

A custom hashing strategy may be required.

### Custom Hash Example

```cpp
#include <iostream>
#include <unordered_set>

struct Device {
    int id;

    bool operator==(const Device& other) const {
        return id == other.id;
    }
};

struct DeviceHash {
    std::size_t operator()(const Device& device) const {
        return std::hash<int>{}(device.id);
    }
};

int main() {
    std::unordered_set<Device, DeviceHash> devices;

    devices.insert({101});
    devices.insert({102});
    devices.insert({101});

    std::cout << devices.size();

    return 0;
}
```

Output:

```text
2
```

### Understand the Design

Two important components are involved:

**Equality comparison**

```cpp
bool operator==(const Device& other) const
```

It determines whether two keys are equivalent.

**Hash function**

```cpp
std::size_t operator()(const Device& device) const
```

It computes a hash value.

### Critical Hashing Rule

If two keys are equivalent according to the equality comparison, their hash values must be equal.

The reverse is not required.

Two different keys may have the same hash value. That is a collision.

This rule is fundamental to correct unordered-container behaviour.

---

# 🏢 PART J — INDUSTRY REALITY CHECK

## 18. Hypothetical Engineering Scenario: Device Session Lookup

Imagine karo tum ek device-management service develop kar rahe ho.

Thousands of devices server ke saath connected hain.

Har device ka unique ID hai.

Requirements:

1. Device registration.
2. Fast device lookup.
3. Device information update.
4. Device removal.
5. Duplicate device ID prevention.

### Design

```cpp
std::unordered_map<int, DeviceInfo> devices;
```

Where `DeviceInfo` stores device information.

### Registration

```cpp
devices.emplace(
    101,
    DeviceInfo{/* device data */}
);
```

Insertion result can be checked to determine whether the key already existed.

### Lookup

```cpp
auto it = devices.find(101);

if (it != devices.end()) {
    // Process device information
}
```

### Removal

```cpp
devices.erase(101);
```

### Potential Production Problem

Imagine lookup latency suddenly increases.

Possible causes:

1. Poor hash distribution.
2. Excessive collisions.
3. Frequent rehashing.
4. Expensive custom hash computation.
5. Large memory footprint.
6. Unusually expensive equality comparisons.

### Root-Cause Investigation

An engineer may inspect:

```cpp
devices.size();
devices.bucket_count();
devices.load_factor();
devices.max_load_factor();
```

Additional investigation may include:

- Profiling lookup latency.
- Examining key distributions.
- Measuring allocation behaviour.
- Testing alternative hash functions.
- Comparing against an ordered map.

### Solution Design

Depending on findings:

- Improve the hash function.
- Reserve capacity when expected size is known.
- Avoid unnecessary insertions.
- Reduce expensive key comparisons.
- Reconsider whether an unordered container is appropriate.

### Testing Strategy

Test:

- Normal lookup.
- Missing keys.
- Duplicate insertions.
- Large collections.
- Different key distributions.
- Rehashing behaviour.
- Collision-heavy inputs.

### Engineering Takeaway

Hashing can provide excellent average performance, but poor distribution and collision-heavy workloads can degrade it.

**Understanding worst-case behaviour is just as important as knowing average-case complexity.** 🔥

---

# 🧪 PART K — HANDS-ON CODING LAB

## 19. Level 1 — Beginner Problems

### Problem 1: Unique ID Manager

Use:

```cpp
std::unordered_set<int>
```

Requirements:

- Insert IDs.
- Prevent duplicates.
- Search an ID.
- Delete an ID.
- Display all IDs.

### Problem 2: Student Lookup System

Use:

```cpp
std::unordered_map<int, std::string>
```

Requirements:

- Insert student records.
- Search by roll number.
- Update student names.
- Delete records.
- Handle missing records.

### Problem 3: Frequency Counter

Use:

```cpp
std::unordered_map<std::string, int>
```

Requirements:

- Accept words.
- Count word frequency.
- Search a particular word.
- Display frequencies.

---

## 20. Level 2 — Intermediate Problems

### Problem 4: Login Session Simulator

Use:

```cpp
std::unordered_map<std::string, int>
```

Requirements:

- Store session IDs.
- Associate session IDs with user IDs.
- Find user from session ID.
- Remove expired sessions.
- Prevent accidental duplicate session IDs.

### Problem 5: Product Inventory Lookup

Use:

```cpp
std::unordered_map<int, double>
```

Requirements:

- Store product IDs and prices.
- Search product price.
- Update product price.
- Remove products.
- Calculate total inventory value.

### Problem 6: Custom Device Registry

Create a `Device` class with:

- Device ID.
- Device name.
- Device type.

Use a custom hash function and equality comparison to store devices in an `unordered_set`.

---

## 21. Level 3 — Engineering Challenge 🔥

### Challenge: Mini In-Memory Database

Build a small database using:

```cpp
std::unordered_map<int, std::string>
```

Requirements:

1. Register a new record.
2. Search a record by ID.
3. Update a record.
4. Delete a record.
5. Display all records.
6. Reject duplicate IDs.
7. Reserve capacity for expected records.
8. Display bucket count and load factor.

### Bonus Challenge — Performance Comparison

Implement two versions:

Version A:

```cpp
std::map<int, std::string>
```

Version B:

```cpp
std::unordered_map<int, std::string>
```

Test:

- Insertion time.
- Lookup time.
- Deletion time.
- Memory usage if measurable.
- Behaviour with different key distributions.

Use the same dataset and multiple benchmark runs.

Do not conclude that one container is universally faster based on a single test.

---

# 📝 PART L — AKTU EXAM PREPARATION

## 22. Important Definitions

### Hashing

Hashing is a technique that converts a key into a hash value using a hash function to support efficient data storage and retrieval.

### Hash Function

A hash function maps an input key to a hash value.

### Hash Table

A hash table is a data structure that organises elements into buckets using hash-based indexing.

### Collision

A collision occurs when different keys map to the same bucket.

### Load Factor

Load factor is the ratio of the number of stored elements to the number of buckets.

Formula:

```text
α = n / m
```

### Rehashing

Rehashing is the process of redistributing elements when the hash table's bucket arrangement changes.

### Linear Probing

Linear probing resolves collisions by checking subsequent slots in a hash table.

### Separate Chaining

Separate chaining handles collisions by maintaining multiple elements in the same bucket, commonly using linked structures.

---

## 23. Important AKTU-Style Questions

### Short Answer Questions

1. Define hashing.
2. What is a hash function?
3. What is a hash table?
4. Define collision.
5. What is load factor?
6. What is rehashing?
7. Define linear probing.
8. What is separate chaining?
9. Differentiate between ordered and unordered containers.
10. What is the average searching complexity of unordered_map?

### Long Answer Questions

1. Explain hashing with a suitable example.
2. Explain collision resolution techniques.
3. Explain separate chaining and open addressing.
4. Explain linear, quadratic and double hashing.
5. Explain load factor and rehashing.
6. Differentiate between map and unordered_map.
7. Explain unordered_set and unordered_map with suitable C++ programs.
8. Discuss the advantages and limitations of hashing.

### Programming Questions

1. Implement a hash function using modulo operation.
2. Demonstrate linear probing.
3. Write a program using unordered_set.
4. Write a program using unordered_map.
5. Implement a word-frequency counter using unordered_map.

---

# 🎯 PART M — INTERVIEW & GATE CONCEPTS

## 24. Important Interview Questions

**Q1. What is hashing?**

Hashing converts keys into hash values to organise data for efficient retrieval.

**Q2. What is a collision?**

A collision occurs when different keys map to the same bucket.

**Q3. Can collisions be completely avoided?**

Not in general when a larger key space is mapped into a finite number of buckets.

**Q4. What is the average search complexity of unordered_map?**

O(1).

**Q5. What is its worst-case search complexity?**

O(n).

**Q6. What is the difference between map and unordered_map?**

Map maintains ordered keys and generally provides O(log n) operations. Unordered_map uses hash-based organisation and provides average O(1) operations, with worst-case O(n).

**Q7. What is load factor?**

The ratio of stored elements to the number of buckets.

**Q8. What is rehashing?**

Redistributing elements when the hash table's bucket arrangement changes.

**Q9. What is separate chaining?**

A collision-handling method where multiple elements are stored within a bucket's chain.

**Q10. What is linear probing?**

A collision-resolution method that checks successive slots for an available position.

**Q11. Why does unordered_map not maintain sorted order?**

Because elements are organised using hash-based bucket placement rather than key ordering.

**Q12. What happens when two different keys have the same hash?**

The hash table uses its collision-handling mechanism and key equality comparison to distinguish them.

---

# 📌 25. Chapter Summary — What Must Stay in Your Mind?

| Concept | Main Idea |
|---|---|
| Hashing | Key-to-hash-value mapping |
| Hash Function | Calculates hash values |
| Hash Table | Stores elements using buckets |
| Bucket | Storage grouping |
| Collision | Multiple keys map to same bucket |
| Separate Chaining | Multiple elements in one bucket |
| Linear Probing | Check next available slot |
| Quadratic Probing | Use quadratic increments |
| Double Hashing | Use a second hash function |
| Load Factor | Elements / Buckets |
| Rehashing | Redistribute elements |

### Container Comparison

| Container | Organisation | Search Complexity |
|---|---|---|
| `set` | Ordered | O(log n) |
| `map` | Ordered | O(log n) |
| `unordered_set` | Hash-based | Average O(1), worst O(n) |
| `unordered_map` | Hash-based | Average O(1), worst O(n) |

---

# 🧠 26. Final Engineering Mindset

Yaar, ek baar pichhle teen chapters ka progression dekho. ❤️

### Chapter 27 — Sequence Containers

We learned how to organise data in a sequence.

### Chapter 28 — Associative Containers

We learned how to organise data using ordered keys.

### Chapter 29 — Unordered Containers

We learned how hashing can organise data for fast average lookup.

Ye progression important hai because real software applications mein data ko store karna hi enough nahi hota.

Humein decide karna hota hai:

- Data ka structure kya hoga?
- Access pattern kya hoga?
- Searching kitni frequently hogi?
- Duplicate keys allowed honge?
- Sorted output required hai?
- Memory overhead acceptable hai?
- Worst-case performance kitni important hai?

Jab tum ye questions solve karna start kar dete ho, tab tum sirf C++ syntax nahi seekh rahe hote.

Tum software design aur engineering decisions lena seekh rahe hote ho. 🚀

### Chapter Completion Checklist

- [ ] Hashing ka concept samjha.
- [ ] Hash function implement kiya.
- [ ] Hash table aur buckets samjhe.
- [ ] Collision identify ki.
- [ ] Separate chaining samjhi.
- [ ] Linear probing implement ki.
- [ ] Quadratic probing samjhi.
- [ ] Double hashing samjhi.
- [ ] Load factor calculate kiya.
- [ ] Rehashing samjhi.
- [ ] `unordered_set` implement kiya.
- [ ] `unordered_map` implement kiya.
- [ ] `map` vs `unordered_map` compare kiya.
- [ ] At least three practical problems solve kiye.

---

# ⏭️ NEXT CHAPTER 30 — CONTAINER ADAPTERS: STACK, QUEUE & PRIORITY QUEUE

Next chapter mein hum three powerful abstractions explore karenge:

- Stack — LIFO
- Queue — FIFO
- Priority Queue — Priority-based access

Aur inke real applications:

- Function call management.
- Undo/Redo systems.
- Task scheduling.
- BFS and graph traversal.
- Priority-based job processing.

**Next chapter mein hum dekhenge ki data ko store karne ke saath-saath access order control karna bhi kitna important hai.** 🔥
