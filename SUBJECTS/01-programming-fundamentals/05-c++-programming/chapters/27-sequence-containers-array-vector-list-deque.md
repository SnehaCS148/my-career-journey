# 🚀 Chapter 27 — Sequence Containers: Array, Vector, List & Deque

> **Engineering mindset:** Choosing a data structure is not just a coding decision. It is a decision about memory layout, access patterns, performance and maintainability. 🧠

---

# 🎯 1. Chapter Mission — Aaj Kya Seekhne Wale Hain?

Pichhle chapter mein humne STL containers introduce kiye the.

Aaj focus hoga four important sequence containers par:

1. `std::array`
2. `std::vector`
3. `std::list`
4. `std::deque`

Ye containers elements ko sequence mein organise karte hain, lekin unka internal storage model aur performance characteristics different hain.

### Learning Outcomes

Is chapter ke baad tum:

- Fixed-size aur dynamic-size containers distinguish kar paoge.
- Contiguous memory ka concept samajh paoge.
- Vector ki capacity aur reallocation explain kar paoge.
- Doubly linked list ka internal structure samajh paoge.
- Deque ka storage model understand kar paoge.
- Insertion, deletion aur access complexity compare kar paoge.
- Iterator invalidation ke basic rules identify kar paoge.
- Cache locality ka performance par impact samajh paoge.
- Real-world requirements ke basis par suitable container choose kar paoge.

---

# 🧩 PART A — SEQUENCE CONTAINERS KI FOUNDATION

## 2. Sequence Container Kya Hai?

Sequence container ek data structure hai jo elements ko linear order mein maintain karta hai.

Example:

```text
10 → 20 → 30 → 40 → 50
```

Yahan elements ek sequence mein arranged hain.

Sequence containers ka main purpose elements ko ordered collection ke form mein store karna hai.

### Four Important Containers

| Container | Storage Model | Size Behaviour |
|---|---|---|
| `std::array` | Contiguous | Fixed |
| `std::vector` | Contiguous | Dynamic |
| `std::list` | Linked nodes | Dynamic |
| `std::deque` | Multiple storage blocks | Dynamic |

### Real Engineering Question

Suppose tumhare paas 10,000 sensor readings hain.

Tumhe:

- Frequently elements access karne hain.
- End par new readings add karni hain.
- Kabhi-kabhi old readings remove karni hain.

Kaunsa container choose karoge?

Iska answer requirements aur workload par depend karega.

Agar contiguous storage aur random access important hain, `vector` strong starting choice hai.

Lekin agar fixed-size data chahiye, `array` consider kar sakte ho.

Ab ek-ek container deeply samajhte hain. 🔥

---

# 📦 PART B — STD::ARRAY

## 3. `std::array` Kya Hai?

`std::array` ek fixed-size sequence container hai.

Iska size compile time par specify hota hai.

Header:

```cpp
#include <array>
```

### Basic Syntax

```cpp
std::array<int, 5> numbers;
```

Breakdown:

| Component | Meaning |
|---|---|
| `std::array` | Container type |
| `int` | Element type |
| `5` | Fixed number of elements |
| `numbers` | Object name |

### First Program

```cpp
#include <array>
#include <iostream>

int main() {
    std::array<int, 5> marks = {
        80, 90, 75, 85, 95
    };

    for (int mark : marks) {
        std::cout << mark << " ";
    }

    return 0;
}
```

Output:

```text
80 90 75 85 95
```

### Important Operations

| Operation | Purpose |
|---|---|
| `size()` | Number of elements |
| `at(index)` | Bounds-checked access |
| `operator[]` | Direct element access |
| `front()` | First element |
| `back()` | Last element |
| `fill(value)` | Fill all elements |
| `data()` | Pointer to first element |

### Example — `fill()`

```cpp
#include <array>
#include <iostream>

int main() {
    std::array<int, 5> numbers;

    numbers.fill(10);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 10 10 10 10
```

### `at()` vs `operator[]`

```cpp
numbers.at(10);
```

Invalid index par `std::out_of_range` throw hota hai.

Lekin:

```cpp
numbers[10];
```

Out-of-range access undefined behaviour produce kar sakta hai.

### When Should You Use `std::array`?

Jab:

- Number of elements fixed ho.
- Contiguous storage chahiye.
- Dynamic resizing unnecessary ho.
- Small fixed-size collections manage karni hon.

Examples:

- Fixed RGB colour components.
- 3D coordinates.
- Fixed-size lookup tables.
- Small configuration records.

**Engineering takeaway:** Fixed-size requirement ho toh `std::array` simple aur type-safe option hai. 😎

---

# ⚡ PART C — STD::VECTOR

## 4. `std::vector` Kya Hai?

`std::vector` ek dynamic array container hai.

Ismein elements contiguous memory mein stored hote hain.

Iska size runtime par change ho sakta hai.

Header:

```cpp
#include <vector>
```

### Basic Example

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers;

    numbers.push_back(10);
    numbers.push_back(20);
    numbers.push_back(30);

    for (int number : numbers) {
        std::cout << number << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30
```

### Internal Memory Model

Conceptually vector kuch is tarah behave karta hai:

```text
Vector
  |
  v
+------+------+------+------+
|  10  |  20  |  30  | Free |
+------+------+------+------+
```

Ye contiguous storage ka simplified illustration hai.

Actual vector object apne implementation mein storage-related information maintain karta hai.

### Important Properties

1. Elements contiguous memory mein stored hote hain.
2. Random access O(1) hota hai.
3. End par insertion amortized O(1) hota hai.
4. Middle insertion aur deletion O(n) ho sakte hain.
5. Reallocation par existing elements move ya copy ho sakte hain.

---

## 5. Vector Size vs Capacity

Yaar, ye topic bahut important hai! 🔥

Suppose:

```cpp
std::vector<int> numbers;

numbers.push_back(10);
numbers.push_back(20);
numbers.push_back(30);
```

Ab:

```cpp
std::cout << numbers.size();
std::cout << numbers.capacity();
```

### Size

Currently stored elements ki count.

### Capacity

Currently allocated storage mein kitne elements tak store kiye ja sakte hain without reallocation.

Example:

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers;

    numbers.reserve(10);

    std::cout << "Size: "
              << numbers.size() << '\n';

    std::cout << "Capacity: "
              << numbers.capacity() << '\n';

    return 0;
}
```

Typical output:

```text
Size: 0
Capacity: 10
```

`reserve(10)` ne vector ke elements create nahi kiye.

It requested capacity for at least 10 elements.

### `reserve()` vs `resize()`

| Function | Behaviour |
|---|---|
| `reserve(n)` | Capacity at least n tak request karta hai |
| `resize(n)` | Size n set karta hai |

Example:

```cpp
std::vector<int> numbers;

numbers.reserve(5);
```

Size remains zero.

Whereas:

```cpp
numbers.resize(5);
```

Now vector contains five elements.

### Practical Example

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers;

    numbers.resize(5);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
0 0 0 0 0
```

Integer elements value-initialised hue hain.

---

## 6. Vector Reallocation

Ab ek important internal behaviour samajhte hain.

Suppose vector ki current capacity full ho gayi aur tum ek additional element insert karte ho.

Vector ko larger storage allocate karni pad sakti hai.

Is process ko **Reallocation** kehte hain.

Conceptually:

```text
Before Reallocation

+----+----+----+
| 10 | 20 | 30 |
+----+----+----+
 Capacity = 3


After Reallocation

+----+----+----+----+----+----+
| 10 | 20 | 30 | 40 |    |    |
+----+----+----+----+----+----+
       Larger Storage
```

Ye diagram conceptual hai; actual capacity growth factor implementation-dependent hai.

### Reallocation Ke Consequences

- New storage allocate hoti hai.
- Existing elements new storage mein transfer hote hain.
- Old storage release hoti hai.
- Existing pointers, references aur iterators invalidate ho sakte hain.

### Practical Demonstration

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers;

    numbers.reserve(3);

    numbers.push_back(10);
    numbers.push_back(20);
    numbers.push_back(30);

    std::cout << "Size: "
              << numbers.size() << '\n';

    std::cout << "Capacity: "
              << numbers.capacity() << '\n';

    numbers.push_back(40);

    std::cout << "After insertion:\n";

    std::cout << "Size: "
              << numbers.size() << '\n';

    std::cout << "Capacity: "
              << numbers.capacity() << '\n';

    return 0;
}
```

Likely output:

```text
Size: 3
Capacity: 3
After insertion:
Size: 4
Capacity: 6
```

Actual resulting capacity implementation-dependent hai.

### `reserve()` Ka Practical Benefit

Agar tumhe approximate element count pehle se pata hai:

```cpp
std::vector<int> readings;

readings.reserve(10000);
```

Isse repeated reallocations reduce ho sakti hain.

**Important:** `reserve()` performance improve kar sakta hai, lekin har application mein blindly use karna necessary nahi.

---

## 7. Vector Insertion and Deletion

Vector elements ko end, beginning ya middle mein insert kiya ja sakta hai.

### A. `push_back()`

```cpp
numbers.push_back(50);
```

Element end mein add hota hai.

Amortized complexity: O(1).

### B. `pop_back()`

```cpp
numbers.pop_back();
```

Last element remove hota hai.

Complexity: O(1).

### C. `insert()`

```cpp
numbers.insert(numbers.begin() + 1, 99);
```

Second position par element insert hoga.

### D. `erase()`

```cpp
numbers.erase(numbers.begin() + 1);
```

Second element remove hoga.

### Example

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers = {
        10, 20, 30, 40
    };

    numbers.insert(numbers.begin() + 2, 99);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    std::cout << '\n';

    numbers.erase(numbers.begin() + 1);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20 99 30 40
10 99 30 40
```

### Why Is Middle Insertion Expensive?

Because subsequent elements ko shift karna pad sakta hai.

For example:

```text
Before:

10 20 30 40

Insert 99 at index 1:

10 99 20 30 40
```

Existing elements reposition hote hain.

Isliye insertion at arbitrary position O(n) ho sakti hai.

---

# 🔗 PART D — STD::LIST

## 8. `std::list` Kya Hai?

`std::list` ek doubly linked list container hai.

Har element logically ek node mein stored hota hai.

Node previous aur next node ko connect karti hai.

Header:

```cpp
#include <list>
```

### Internal Structure

```text
        Doubly Linked List

        +------------------+
        |                  |
        v                  |
+------+------+    +------+------+    +------+------+
| Prev | 10   |--->| Prev | 20   |--->| Prev | 30   |
|      | Next |<---|      | Next |<---|      | Next |
+------+------+    +------+------+    +------+------+
```

Diagram conceptual hai. Real implementation node pointers aur element storage manage karti hai.

### Basic Example

```cpp
#include <iostream>
#include <list>

int main() {
    std::list<int> numbers = {
        10, 20, 30
    };

    numbers.push_front(5);
    numbers.push_back(40);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
5 10 20 30 40
```

---

## 9. List Insertion and Deletion

List ke paas kuch useful operations hain:

```cpp
push_front()
push_back()
pop_front()
pop_back()
insert()
erase()
```

### Example

```cpp
#include <iostream>
#include <list>

int main() {
    std::list<int> numbers = {
        10, 20, 30, 40
    };

    auto it = numbers.begin();

    ++it;

    numbers.insert(it, 99);

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 99 20 30 40
```

### Important Difference

List insertion at a known valid iterator position O(1) hoti hai.

Lekin agar tumhe position search karni pade, traversal O(n) ho sakta hai.

Yaani:

```text
Insertion itself: O(1)
Finding the position: potentially O(n)
```

Ye distinction interview aur practical engineering dono ke liye important hai.

### List Random Access Support Nahi Karti

Vector mein:

```cpp
numbers[2];
```

Valid hai.

Lekin list mein:

```cpp
numbers[2];
```

Available nahi hai.

List ko traverse karna padta hai.

Example:

```cpp
auto it = numbers.begin();

std::advance(it, 2);
```

Ab `it` third element ko refer karega.

`std::advance()` list iterator ke liye linear traversal perform karta hai.

---

## 10. List Iterator Stability

List ka ek important advantage iterator stability hai.

Insertion generally existing iterators aur references ko invalidate nahi karti.

Erasure se sirf erased element ke iterators aur references invalidate hote hain.

Example:

```cpp
#include <iostream>
#include <list>

int main() {
    std::list<int> numbers = {
        10, 20, 30
    };

    auto it = numbers.begin();

    ++it;

    numbers.insert(it, 99);

    std::cout << *it << '\n';

    return 0;
}
```

Output:

```text
20
```

Insertion ke baad `it` valid rehta hai aur same original element ko refer karta hai.

**Engineering insight:** Iterator stability ek important consideration hai jab tum complex data structures aur long-lived references use karte ho.

---

# ↔️ PART E — STD::DEQUE

## 11. `std::deque` Kya Hai?

`deque` ka full form hai:

**Double-Ended Queue.**

Ye sequence container hai jo dono ends par efficient insertion aur deletion support karta hai.

Header:

```cpp
#include <deque>
```

### Basic Example

```cpp
#include <deque>
#include <iostream>

int main() {
    std::deque<int> numbers;

    numbers.push_back(20);
    numbers.push_back(30);

    numbers.push_front(10);

    numbers.pop_back();

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20
```

### Important Operations

| Operation | Purpose |
|---|---|
| `push_back()` | Add at end |
| `push_front()` | Add at beginning |
| `pop_back()` | Remove last |
| `pop_front()` | Remove first |
| `front()` | Access first |
| `back()` | Access last |
| `at()` | Bounds-checked access |
| `size()` | Number of elements |

---

## 12. Deque Internal Storage Model

Vector ke unlike, deque elements ko ek single contiguous memory block mein store nahi karta.

Typical implementations multiple fixed-size storage blocks manage karti hain.

Conceptual view:

```text
Deque Storage

+----------+  +----------+  +----------+
| 10 | 20  |  | 30 | 40  |  | 50 | 60  |
+----------+  +----------+  +----------+
      \            |             /
       \           |            /
        +------ Storage Map ---+
```

Actual internal representation implementation-dependent hai.

### Why Is This Useful?

Deque efficiently dono ends par elements add aur remove kar sakta hai.

It also supports constant-time random access.

### Deque vs Vector

| Feature | Vector | Deque |
|---|---|---|
| Random Access | O(1) | O(1) |
| Push Back | Amortized O(1) | O(1) |
| Push Front | O(n) | O(1) |
| Pop Back | O(1) | O(1) |
| Pop Front | O(n) | O(1) |
| Contiguous Storage | Yes | No |

### Important Memory Difference

Vector ke elements contiguous hote hain.

Deque ke elements globally contiguous hone ki guarantee nahi hoti.

Isliye deque ka `data()` member function nahi hota.

---

# ⚖️ PART F — CONTAINER COMPARISON

## 13. Complete Comparison Table

Ab chaaron containers ko ek jagah compare karte hain.

| Feature | `array` | `vector` | `list` | `deque` |
|---|---|---|---|---|
| Size | Fixed | Dynamic | Dynamic | Dynamic |
| Storage | Contiguous | Contiguous | Linked nodes | Multiple blocks |
| Random Access | O(1) | O(1) | O(n) | O(1) |
| Insert at Front | O(n) | O(n) | O(1) | O(1) |
| Insert at Back | N/A as a resize operation | Amortized O(1) | O(1) | O(1) |
| Remove at Front | N/A as a resize operation | O(n) | O(1) | O(1) |
| Remove at Back | N/A as a resize operation | O(1) | O(1) | O(1) |
| Contiguous | Yes | Yes | No | No |

### Important Complexity Note

- `array` fixed-size hai. Ismein standard container ke roop mein elements insert/delete karke size change nahi kar sakte.
- Vector insertion at arbitrary position O(n) ho sakti hai.
- List insertion/erasure at a known iterator position O(1) hai.
- Deque end operations efficient hain.
- Actual runtime performance memory allocation, cache locality aur workload par depend karti hai.

---

## 14. Container Selection Decision Tree

Ab maan lo tumhe ek new application develop karni hai.

Kaunsa container choose karoge?

### Case 1 — Fixed Number of Elements

Example: RGB values.

```cpp
std::array<int, 3> rgb = {
    255, 120, 80
};
```

Choose: `std::array`.

### Case 2 — Dynamic Collection With Frequent Access

Example: Student marks.

```cpp
std::vector<int> marks;
```

Choose: `std::vector`.

### Case 3 — Frequent Insert/Delete at Known Positions

Example: Certain linked-node workloads.

```cpp
std::list<int> values;
```

Consider: `std::list`.

Lekin performance measure karna important hai; linked list har insertion-heavy workload mein best nahi hoti.

### Case 4 — Frequent Operations at Both Ends

Example: A sliding task window.

```cpp
std::deque<int> tasks;
```

Choose: `std::deque`.

### Engineering Recommendation

Agar special requirement nahi hai, `std::vector` ek strong default choice hai for many sequence workloads.

Reason:

- Random access.
- Contiguous storage.
- Good cache locality.
- Simple interface.
- Efficient iteration.

Lekin final decision workload aur measurement ke basis par lena chahiye.

---

# 🧠 PART G — ITERATOR INVALIDATION

## 15. Iterator Invalidation Kya Hai?

Ye concept ignore mat karna! ⚠️

Iterator invalidation tab hoti hai jab container modification ke baad existing iterator, pointer ya reference valid nahi rehta.

Example:

```cpp
std::vector<int> numbers = {
    10, 20, 30
};

auto it = numbers.begin();

numbers.push_back(40);
```

Agar `push_back()` reallocation trigger karta hai, toh existing iterator invalid ho sakta hai.

Uske baad:

```cpp
std::cout << *it;
```

Invalid iterator use karna undefined behaviour cause kar sakta hai.

### Container-Wise Important Rules

| Container | Operation | Iterator Behaviour |
|---|---|---|
| Vector | Reallocation | All element iterators, pointers and references invalidated |
| Vector | Insert without reallocation | At/after insertion point invalidated |
| Vector | Erase | At/after erased position invalidated |
| List | Insert | Existing iterators remain valid |
| List | Erase | Erased element's iterator invalid |
| Deque | Insert at ends | Iterator invalidation rules differ from references |
| Deque | Insert in middle | Iterators and references invalidated |

Deque ke invalidation rules more nuanced hain. Production code mein relevant standard guarantees check karna important hai.

### Practical Rule

Container modify karne se pehle socho:

- Kya iterator still valid hai?
- Kya reference invalidate ho sakta hai?
- Kya pointer still same element ko refer kar raha hai?

**Never assume that an iterator remains valid after modifying a container.**

---

# 🏢 PART H — INDUSTRY REALITY CHECK

## 16. Hypothetical Engineering Scenario: Sensor Data Buffer

Imagine karo tum ek native sensor-processing component develop kar rahe ho.

Application continuous sensor readings receive karti hai.

Requirements:

1. New readings store karni hain.
2. Latest readings quickly access karni hain.
3. Old readings remove karni hain.
4. Memory usage controlled rakhna hai.
5. Data processing efficient honi chahiye.

### Design Option A — Vector

```cpp
std::vector<float> readings;
```

Advantages:

- Contiguous storage.
- Excellent random access.
- Good cache locality.
- Efficient iteration.

Limitations:

- Front deletion O(n) ho sakti hai.
- Reallocation references aur iterators invalidate kar sakti hai.

### Design Option B — Deque

```cpp
std::deque<float> readings;
```

Advantages:

- Efficient insertion at both ends.
- Random access.
- Useful for sliding-window workloads.

Limitations:

- Non-contiguous storage.
- Different memory organisation.

### Design Option C — List

```cpp
std::list<float> readings;
```

Advantages:

- Efficient insertion/erasure at known positions.
- Stable iterators for unaffected elements.

Limitations:

- No random access.
- Per-node memory overhead.
- Often weaker cache locality.

### Root-Cause Thinking

Agar application slow hai, toh immediately container change mat karo.

Investigate:

1. Bottleneck insertion mein hai?
2. Random access expensive hai?
3. Memory allocations frequent hain?
4. Cache misses high hain?
5. Iterators unnecessarily invalid ho rahe hain?
6. Data structure workload ke according selected hai?

### Testing Strategy

Benchmark different containers using:

- Same input size.
- Same insertion workload.
- Same lookup workload.
- Same traversal workload.
- Multiple runs.
- Representative hardware.

### Engineering Takeaway

Big-O complexity important hai, lekin real hardware performance mein cache locality, allocation overhead aur memory layout bhi major role play karte hain.

Yehi systems engineering ki thinking hai. 🔥

---

# 🧪 PART I — HANDS-ON CODING LAB

## 17. Level 1 — Foundation Problems

### Problem 1: Fixed Marks Array

Use `std::array<int, 5>`.

Requirements:

- Store five subject marks.
- Display marks.
- Calculate total.
- Calculate average.
- Find maximum.

### Problem 2: Dynamic Student Marks

Use `std::vector<int>`.

Requirements:

- Accept marks from user.
- Add marks dynamically.
- Display all marks.
- Remove last mark.
- Print size and capacity.

### Problem 3: Task List

Use `std::list<std::string>`.

Requirements:

- Add task at front.
- Add task at back.
- Insert task at an iterator position.
- Remove a task.
- Traverse the list.

### Problem 4: Double-Ended Queue

Use `std::deque<int>`.

Requirements:

- Insert at front.
- Insert at back.
- Remove at front.
- Remove at back.
- Display elements.

---

## 18. Level 2 — Application Problems

### Problem 5: Sliding Window Simulation

Use `std::deque<int>`.

Requirements:

- Maintain the latest five sensor readings.
- When a new reading arrives, add it at the back.
- Remove the oldest reading from the front.
- Display current readings.

Example:

```text
Initial: 10 20 30 40 50

New Reading: 60

Updated: 20 30 40 50 60
```

### Problem 6: Dynamic Result Manager

Use `std::vector<double>`.

Requirements:

- Store student percentages.
- Calculate average.
- Find highest percentage.
- Remove invalid records.
- Reserve storage if approximate record count is known.

### Problem 7: Linked List Editor

Use `std::list<std::string>`.

Requirements:

- Add entries.
- Insert at a known iterator position.
- Delete selected entry.
- Demonstrate iterator stability after insertion.

---

## 19. Level 3 — Engineering Challenge 🔥

### Challenge: Real-Time Reading Buffer Simulator

Create a program that simulates incoming sensor data.

Requirements:

1. Maintain the latest 100 readings.
2. Accept new readings.
3. Remove oldest readings when limit is reached.
4. Calculate average reading.
5. Find minimum and maximum.
6. Display current readings.
7. Compare vector and deque implementations.

### Version A

Use:

```cpp
std::vector<double>
```

### Version B

Use:

```cpp
std::deque<double>
```

### Compare

| Metric | Vector | Deque |
|---|---|---|
| Insert at Back | Measure | Measure |
| Remove at Front | Measure | Measure |
| Random Access | Measure | Measure |
| Traversal | Measure | Measure |
| Memory Behaviour | Observe | Observe |

Don't assume deque will always win just because front removal is cheaper asymptotically.

Measure actual performance.

### Bonus Challenge

Implement a fixed-size rolling buffer using `std::array<double, 100>` and a circular index.

Compare all three approaches.

---

# 📝 PART J — AKTU EXAM PREPARATION

## 20. Important Definitions

### Sequence Container

A sequence container stores elements in a linear sequence and provides operations for accessing and modifying that sequence.

### `std::array`

A fixed-size container that stores elements contiguously.

### `std::vector`

A dynamic sequence container that stores elements contiguously and supports efficient random access.

### `std::list`

A doubly linked sequence container that supports efficient insertion and deletion at known positions.

### `std::deque`

A double-ended sequence container that supports efficient insertion and deletion at both ends and constant-time random access.

### Iterator Invalidation

Iterator invalidation occurs when a container operation makes previously obtained iterators, pointers or references no longer valid.

---

## 21. Important AKTU-Style Questions

### Short Answer Questions

1. What are sequence containers?
2. Define `std::array`.
3. What is the difference between size and capacity?
4. What is vector reallocation?
5. What is a doubly linked list?
6. Define deque.
7. What is iterator invalidation?
8. What is cache locality?
9. Differentiate between `reserve()` and `resize()`.
10. Why does `std::list` not support random access?

### Long Answer Questions

1. Explain `std::array` and `std::vector` with suitable examples.
2. Explain vector memory allocation and reallocation.
3. Explain `std::list` with its internal structure and operations.
4. Explain deque and its advantages.
5. Compare vector, list and deque.
6. Explain iterator invalidation in sequence containers.
7. Discuss sequence container selection based on performance requirements.

### Programming Questions

1. Implement dynamic storage using `std::vector`.
2. Implement insertion and deletion using `std::list`.
3. Demonstrate double-ended operations using `std::deque`.
4. Write a program using `std::array`.
5. Implement a sliding-window buffer using deque.

---

# 🎯 PART K — INTERVIEW & GATE CONCEPTS

## 22. Interview Questions

**Q1. Why is vector called a dynamic array?**

Because it supports runtime size changes while maintaining contiguous element storage.

**Q2. What is the difference between vector size and capacity?**

Size represents the number of elements. Capacity represents the storage available for elements before reallocation is required.

**Q3. What happens during vector reallocation?**

New storage is allocated, existing elements are transferred, and old storage is released.

**Q4. Why is vector random access O(1)?**

Because elements are stored contiguously and their addresses can be calculated directly using the index.

**Q5. Why does list not support random access?**

Because its elements are stored in linked nodes rather than contiguous indexed storage.

**Q6. Why is list insertion at a known position O(1)?**

Because only a constant number of links need updating, assuming a valid iterator to the position is already available.

**Q7. Why is deque useful?**

It supports efficient insertion and removal at both ends while also providing constant-time random access.

**Q8. Is deque contiguous?**

No. Its elements are not guaranteed to occupy one contiguous memory block.

**Q9. What is cache locality?**

It refers to how effectively a program accesses data located close together in memory, which can improve hardware cache utilisation.

**Q10. Which sequence container should be preferred by default?**

`std::vector` is a strong default for many workloads, but actual selection should depend on requirements and measured performance.

---

# 📌 23. Chapter Summary — What Must Stay in Your Mind?

| Container | Main Strength | Main Limitation |
|---|---|---|
| `std::array` | Fixed-size contiguous storage | Cannot resize |
| `std::vector` | Random access and cache locality | Middle insertion/deletion can be expensive |
| `std::list` | Efficient insertion/erasure at known positions | No random access |
| `std::deque` | Efficient operations at both ends | Non-contiguous storage |

### Important Complexity Revision

| Operation | Array | Vector | List | Deque |
|---|---:|---:|---:|---:|
| Random Access | O(1) | O(1) | O(n) | O(1) |
| Insert Front | O(n) | O(n) | O(1) | O(1) |
| Insert Back | N/A | Amortized O(1) | O(1) | O(1) |
| Remove Front | N/A | O(n) | O(1) | O(1) |
| Remove Back | N/A | O(1) | O(1) | O(1) |

---

# 🧠 24. Final Engineering Mindset

Yaar, aaj tumne ek important skill build ki hai. ❤️

Ab tum sirf ye nahi sochoge:

"Kaunsa container use karna hai?"

Tum ye questions bhi poochoge:

- Data fixed-size hai ya dynamic?
- Random access kitna important hai?
- Front insertion frequent hai?
- Memory contiguous honi chahiye?
- Iterator stability important hai?
- Cache locality performance affect karegi?
- Kya benchmark se better choice identify kar sakte hain?

Ye questions tumhe data structures ko engineer ki tarah select karna sikhate hain. 🚀

### Chapter Completion Checklist

- [ ] `std::array` implement kiya.
- [ ] `std::vector` implement kiya.
- [ ] Size vs capacity samjha.
- [ ] Vector reallocation samjhi.
- [ ] `reserve()` vs `resize()` samjha.
- [ ] `std::list` implement ki.
- [ ] List iterator stability samjhi.
- [ ] `std::deque` implement ki.
- [ ] Container complexity compare ki.
- [ ] Iterator invalidation samjha.
- [ ] Cache locality ka importance samjha.
- [ ] At least three practical problems solve kiye.

### 🏆 Final Challenge

Without looking at this chapter, answer this engineering problem:

**Tum ek application develop kar rahe ho jo continuously incoming sensor readings process karti hai. Latest 100 readings maintain karni hain, oldest reading remove karni hai aur random position se readings access bhi karni hain.**

Which container would you choose?

There is no universally correct answer without understanding the workload.

Tumhe access frequency, insertion frequency, removal frequency aur memory requirements evaluate karni hongi.

Apni choice ko complexity aur memory layout ke basis par justify karo.

**Yahi actual data structure thinking hai!** 😎💻

---

## ⏭️ NEXT CHAPTER 28 — ASSOCIATIVE CONTAINERS: SET, MAP & MULTIMAP

Next chapter mein hum key-based data organisation ko deeply explore karenge.

- Unique keys
- Duplicate keys
- Ordered storage
- Search and insertion complexity
- `set`, `map`, `multiset`, `multimap`
- Real-world indexing and lookup problems

Ab hum sequential data se key-based data organisation ki taraf move karenge. 🔥
