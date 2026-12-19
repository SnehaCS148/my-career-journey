# Module 30 — DSA Engineering Projects, Applications & Capstone 🚀💻

> **Stage:** VI — Professional Problem Solving  
> **Module:** 30 of 30  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty:** Beginner → Intermediate → Advanced → Engineering Level  
> **Primary Objective:** Transform Data Structures and Algorithms knowledge into practical, maintainable, tested and performance-oriented software systems. 🧠

---

# 🌟 0. Welcome to the Final Module!

Imagine you have studied:

- Arrays.
- Linked Lists.
- Stacks and Queues.
- Hash Tables.
- Trees.
- Graphs.
- Heaps.
- Searching and Sorting.
- Greedy Algorithms.
- Dynamic Programming.
- Backtracking.

You understand how these structures work, how to implement them and how to analyse their complexity.

But now imagine someone asks:

**Can you build a system that uses these concepts to solve an actual problem?** 🤔

For example:

- Can you build a cache that quickly retrieves recently used information?
- Can you build a search engine that finds relevant results?
- Can you create a task scheduler that processes high-priority tasks first?
- Can you build a dependency resolver that determines the correct execution order of tasks?
- Can you create a navigation engine that finds efficient routes?
- Can you simulate how memory allocation works?

These are engineering problems.

And this is exactly where Module 30 begins. 🔥

## 0.1 From Algorithm to Application

Let's understand the difference.

**Algorithm:**

An LRU Cache uses a Hash Map and Doubly Linked List.

**Application:**

A caching component uses that LRU Cache to store frequently accessed information and remove older entries when its capacity is reached.

The algorithm is a building block.

The application is the complete system that uses that building block to solve a real problem.

```text
        DSA KNOWLEDGE
              |
              v
       DATA STRUCTURES
              |
              v
          ALGORITHMS
              |
              v
       SOFTWARE COMPONENTS
              |
              v
       COMPLETE APPLICATION
              |
              v
       TESTING & BENCHMARKING
              |
              v
       ENGINEERING PROJECT
```

## 0.2 What Will You Become Capable Of?

By completing this module, you should be able to:

- Convert real-world requirements into computational problems.
- Select suitable data structures and algorithms.
- Design reusable software components.
- Build practical C++20 applications.
- Understand software architecture.
- Write automated tests.
- Debug complex implementations.
- Measure algorithmic performance.
- Identify bottlenecks.
- Improve memory and execution efficiency.
- Document technical decisions.
- Maintain projects using Git and GitHub.
- Build an integrated engineering capstone.

**The objective is to move from solving isolated programming questions to engineering complete software systems.** 🚀

---

# 🧭 1. Introduction to DSA Engineering

## 1.1 What Is DSA Engineering?

DSA Engineering means applying data structures and algorithms to design and implement software that solves practical problems.

Let's break the name into two parts.

**Data Structures:**

Methods of organising and storing information.

Examples:

- Array.
- Linked List.
- Stack.
- Queue.
- Hash Table.
- Tree.
- Graph.
- Heap.

**Algorithms:**

Step-by-step procedures for processing information.

Examples:

- Searching.
- Sorting.
- Traversal.
- Shortest Path.
- Scheduling.
- Optimisation.

**Engineering:**

Combining these components with software design, testing, performance analysis and maintainability.

### Visual Understanding

Imagine building a navigation application.

| System Requirement | DSA Component |
|---|---|
| Represent locations | Graph |
| Represent roads | Graph Edges |
| Find shortest route | Dijkstra or A* |
| Retrieve location information | Hash Map |
| Prioritise exploration | Priority Queue |
| Store previous results | Cache |
| Test route correctness | Automated Tests |

Notice something interesting.

One application can use several different data structures and algorithms together.

That is DSA Engineering. 🧠

## 1.2 Algorithm Versus Software System

| Algorithm | Software System |
|---|---|
| Solves a specific computational task | Solves a larger practical problem |
| Usually has defined input and output | May have multiple interacting components |
| Focuses on correctness and complexity | Also considers reliability and maintainability |
| Can be implemented independently | Integrates multiple components |
| Example: Binary Search | Example: Search Engine |

## 1.3 Engineering Mindset

A programmer might ask:

> How do I implement a Hash Map?

An engineer additionally asks:

- What problem will it solve?
- What operations must it support?
- What performance is required?
- What happens when the table becomes full?
- How are collisions handled?
- How will it be tested?
- How will it be maintained?

Both perspectives matter.

---

# 🧩 2. Translating Real-World Problems into Computational Models

Before writing code, we must understand the problem.

This is called problem modelling.

## 2.1 What Is Problem Modelling?

Problem modelling means converting a real-world situation into a simplified computational representation.

Imagine a university has several courses.

Some courses require other courses to be completed first.

For example:

```text
Programming Fundamentals
          |
          v
     Data Structures
          |
          v
     Algorithms
          |
          v
    Advanced Systems
```

This is a dependency relationship.

We can represent it using a Directed Graph.

The real-world situation becomes:

- Vertices = Courses.
- Directed Edges = Prerequisite Relationships.
- Topological Sorting = Valid Course Ordering.

This is computational modelling.

## 2.2 The Modelling Pipeline

```text
        REAL-WORLD PROBLEM
                 |
                 v
          UNDERSTAND NEEDS
                 |
                 v
          IDENTIFY ENTITIES
                 |
                 v
         IDENTIFY RELATIONSHIPS
                 |
                 v
          SELECT DATA MODEL
                 |
                 v
        SELECT ALGORITHMS
                 |
                 v
        IMPLEMENT SOLUTION
```

## 2.3 Identify the Main Components

When modelling a problem, identify:

### Entities

What objects exist?

Example:

- Students.
- Courses.
- Teachers.
- Classrooms.

### Relationships

How are those objects connected?

Example:

- Student enrols in course.
- Course requires prerequisite.
- Teacher teaches course.

### Operations

What should the system do?

Example:

- Add a student.
- Search for a course.
- Remove an enrolment.
- Find prerequisite dependencies.

### Constraints

What rules must the system follow?

Example:

- A student cannot enrol in a full course.
- A prerequisite must be completed first.
- A course cannot depend on itself.

## 2.4 Choosing a Computational Model

| Real-World Situation | Computational Model |
|---|---|
| List of students | Array or Vector |
| Unique student IDs | Hash Map |
| Course hierarchy | Tree |
| Course dependencies | Directed Graph |
| Emergency task priority | Priority Queue |
| Recent activity history | Stack |
| Processing requests in arrival order | Queue |
| Search suggestions | Trie |
| Network connectivity | Graph + DSU |

## 2.5 Engineering Exercise

**Problem:** Design a system for managing software build dependencies.

Example:

```text
Application
    |
    +------> Library A
    |
    +------> Library B
                  |
                  v
               Library C
```

Think about:

1. What represents a software package?
2. What represents a dependency?
3. How would you detect circular dependencies?
4. How would you determine the correct build order?

Suggested solution:

- Use a Directed Graph.
- Use adjacency lists.
- Use DFS or Kahn's algorithm for topological sorting.
- Detect cycles when no valid dependency ordering exists.

---

# 🏗️ 3. Requirements Analysis and Algorithm Selection

Before implementation, define what the software must do.

This process is called requirements analysis.

## 3.1 Functional Requirements

Functional requirements describe what a system should do.

Example: LRU Cache.

- Insert a key-value pair.
- Retrieve a value.
- Update an existing value.
- Evict the least recently used entry.
- Respect the maximum capacity.

## 3.2 Non-Functional Requirements

Non-functional requirements describe how the system should behave.

Examples:

- Performance.
- Reliability.
- Memory usage.
- Maintainability.
- Scalability.
- Security.

For an LRU Cache, we might require average O(1) lookup and update operations.

## 3.3 Requirements Table

| Requirement | Description | Possible Implementation |
|---|---|---|
| Fast lookup | Find stored information quickly | Hash Map |
| Ordered access | Track recent usage | Doubly Linked List |
| Automatic eviction | Remove least recently used item | LRU Policy |
| Capacity control | Limit stored entries | Fixed Capacity |
| Correctness | Maintain consistent state | Automated Tests |

## 3.4 Selecting an Algorithm

Do not choose a data structure simply because it is familiar.

Choose it because its properties match the requirements.

Example:

Suppose a system frequently needs:

- Fast lookup by ID.
- Insertion.
- Deletion.
- No need to maintain sorted order.

A Hash Map may be appropriate.

If sorted key traversal is required, an ordered structure such as `std::map` may be more suitable.

### Decision Process

```text
          REQUIREMENT
               |
               v
       IDENTIFY OPERATIONS
               |
               v
       ESTIMATE FREQUENCY
               |
               v
       ANALYSE CONSTRAINTS
               |
               v
        SELECT STRUCTURE
               |
               v
        VERIFY COMPLEXITY
```

---

# 🏛️ 4. Software Architecture for DSA Projects

Software architecture describes how the parts of a software system are organised and how they interact.

Think of architecture as the blueprint of a building.

Before constructing a building, engineers decide:

- Where rooms will be.
- How they connect.
- Where the electricity passes.
- How the plumbing works.

Software architecture does something similar.

## 4.1 Why Architecture Matters

Imagine writing an entire application inside one enormous `main()` function.

Initially, it may work.

But as the project grows:

- Finding bugs becomes difficult.
- Changing one feature may break another.
- Testing becomes complicated.
- Reusing components becomes harder.

Architecture helps organise responsibilities.

## 4.2 Basic Layered Architecture

```text
+----------------------------------+
|          USER INTERFACE          |
+----------------------------------+
                 |
                 v
+----------------------------------+
|         APPLICATION LOGIC        |
+----------------------------------+
                 |
                 v
+----------------------------------+
|       DSA / ALGORITHM LAYER      |
+----------------------------------+
                 |
                 v
+----------------------------------+
|       STORAGE / DATA LAYER       |
+----------------------------------+
```

### Layer 1 — User Interface

Accepts input and displays results.

Examples:

- Command-line interface.
- Desktop interface.
- Web interface.

### Layer 2 — Application Logic

Coordinates the system's operations.

Example:

- Receive a search request.
- Validate input.
- Call the search component.
- Return results.

### Layer 3 — DSA Layer

Contains data structures and algorithms.

Examples:

- Hash Map.
- Trie.
- Graph.
- Heap.
- Search Algorithms.

### Layer 4 — Data Layer

Manages information storage.

Examples:

- Files.
- Database.
- In-memory data.
- Persistent indexes.

## 4.3 Separation of Concerns

Each component should have a clearly defined responsibility.

For example:

A Search Engine might contain:

```text
SearchEngine
    |
    +-- DocumentStore
    |
    +-- InvertedIndex
    |
    +-- QueryProcessor
    |
    +-- RankingEngine
```

Each component performs a specific task.

This makes the system easier to understand and test.

## 4.4 Modular Design

A module should expose a clear interface while hiding unnecessary internal details.

Example:

```cpp
class SearchEngine {
public:
    void addDocument(const string& document);
    vector<string> search(const string& query) const;

private:
    // Internal data structures.
};
```

The user of the class does not need to understand every internal implementation detail.

This is an example of encapsulation.

---

# 🧰 5. Building Reusable Data Structure Libraries

A reusable component is designed so that multiple programs can use it.

Instead of writing the same Hash Map implementation repeatedly, we can build a reusable library.

## 5.1 Why Reusability Matters

Imagine implementing a Stack separately for:

- Expression Evaluation.
- Undo Functionality.
- Parentheses Matching.

The internal Stack implementation may be identical.

A reusable component reduces duplicated code.

## 5.2 Standard Library Versus Custom Implementation

C++ already provides many data structures:

| Structure | Standard C++ Container |
|---|---|
| Dynamic Array | `std::vector` |
| Linked List | `std::list` |
| Double-Ended Queue | `std::deque` |
| Stack | `std::stack` |
| Queue | `std::queue` |
| Priority Queue | `std::priority_queue` |
| Ordered Set | `std::set` |
| Ordered Map | `std::map` |
| Hash Set | `std::unordered_set` |
| Hash Map | `std::unordered_map` |

Use standard containers when they meet the requirements.

Custom implementations are valuable when:

- Learning internal mechanisms.
- Experimenting with alternative designs.
- Requiring specialised behaviour.
- Building an educational or research project.
- Exploring performance trade-offs.

## 5.3 Example — Reusable Stack

```cpp
#include <stdexcept>
#include <vector>
using namespace std;

template <typename T>
class CustomStack {
private:
    vector<T> data;

public:
    void push(const T& value) {
        data.push_back(value);
    }

    void pop() {
        if (empty()) {
            throw underflow_error("Stack is empty");
        }

        data.pop_back();
    }

    T& top() {
        if (empty()) {
            throw underflow_error("Stack is empty");
        }

        return data.back();
    }

    const T& top() const {
        if (empty()) {
            throw underflow_error("Stack is empty");
        }

        return data.back();
    }

    bool empty() const {
        return data.empty();
    }

    size_t size() const {
        return data.size();
    }
};
```

This Stack works with different data types because it uses templates.

Example:

```cpp
CustomStack<int> numbers;
numbers.push(10);
numbers.push(20);

CustomStack<string> names;
names.push("Aman");
```

## 5.4 Reusable Component Requirements

A good reusable component should have:

- Clear interfaces.
- Predictable behaviour.
- Well-defined complexity.
- Input validation where appropriate.
- Automated tests.
- Documentation.
- Appropriate memory management.

---

# 🧪 6. Testing and Benchmarking Algorithmic Components

Writing code is only part of engineering.

We must verify that the implementation works correctly.

## 6.1 What Is Software Testing?

Testing checks whether software behaves as expected.

Imagine building a Stack.

We should verify:

- Push inserts an element.
- Pop removes the top element.
- Top returns the correct element.
- Empty Stack behaviour is correct.
- Multiple operations work in the expected order.

## 6.2 Unit Testing

Unit Testing checks an individual component independently.

Example:

```cpp
#include <cassert>
#include <stdexcept>
#include "custom_stack.hpp"

int main() {
    CustomStack<int> stack;

    assert(stack.empty());

    stack.push(10);
    stack.push(20);

    assert(stack.size() == 2);
    assert(stack.top() == 20);

    stack.pop();

    assert(stack.top() == 10);

    stack.pop();

    assert(stack.empty());
}
```

This is a basic assertion-based test, not a complete testing framework.

## 6.3 Edge-Case Testing

For a Stack:

| Test | Expected Behaviour |
|---|---|
| Push one value | Size becomes 1 |
| Push multiple values | Size increases |
| Pop one value | Top changes |
| Pop empty Stack | Throws an exception |
| Read empty Stack | Throws an exception |
| Push duplicate values | All values remain valid |

## 6.4 Integration Testing

Unit tests check individual components.

Integration tests check whether multiple components work correctly together.

Example:

```text
Search Engine
     |
     +------> Document Store
     |
     +------> Inverted Index
     |
     +------> Query Processor
```

An integration test verifies that adding a document and then searching for its contents produces the expected results.

## 6.5 Benchmarking

Benchmarking measures the performance of software.

Suppose we have:

- Linear Search.
- Binary Search.

We want to compare their execution times under appropriate conditions.

A benchmark should specify:

- Input size.
- Input distribution.
- Compiler and optimisation settings.
- Hardware.
- Number of repetitions.
- Measurement method.

Do not compare algorithms using different input conditions.

## 6.6 Complexity Versus Actual Runtime

Big-O describes asymptotic growth.

Actual runtime also depends on:

- CPU architecture.
- Cache behaviour.
- Memory allocation.
- Compiler optimisation.
- Data distribution.
- Implementation quality.

An algorithm with a better asymptotic complexity may not always be faster for very small inputs.

---

# 🗂️ 7. Project 1 — Custom HashMap and Hash-Based Indexing

This is our first major engineering project.

## 7.1 What Are We Building?

We will create a key-value storage system.

Imagine a dictionary:

```text
"apple"  ->  10
"banana" ->  20
"mango"  ->  30
```

Each key is associated with a value.

This is the basic idea behind a Hash Map.

## 7.2 Real-World Applications

- Database indexes.
- Caching.
- User lookup systems.
- Configuration storage.
- Symbol tables.
- Frequency counting.

## 7.3 Internal Architecture

A Hash Map generally uses:

1. A hash function.
2. A bucket array.
3. A collision-resolution strategy.
4. Insertion logic.
5. Lookup logic.
6. Deletion logic.

### Visualisation

```text
            KEY
             |
             v
        HASH FUNCTION
             |
             v
       BUCKET INDEX
             |
             v
     +-------+-------+
     |       |       |
   [0]     [1]     [2]
     |       |       |
    ...    Entry    ...
```

Different keys can produce the same bucket index.

This is called a collision.

## 7.4 Collision Resolution

Two common strategies:

### Separate Chaining

Each bucket stores multiple entries, commonly using a linked structure or another container.

```text
Bucket 0 -> [Key A] -> [Key B]
Bucket 1 -> [Key C]
Bucket 2 -> Empty
```

### Open Addressing

If a bucket is occupied, search for another available position according to a probing strategy.

Examples:

- Linear Probing.
- Quadratic Probing.
- Double Hashing.

## 7.5 Implementation Strategy

Build the project in stages:

1. Define key and value types.
2. Implement a hash function.
3. Create the bucket structure.
4. Implement insertion.
5. Implement lookup.
6. Implement deletion.
7. Handle collisions.
8. Implement resizing.
9. Test duplicate keys.
10. Benchmark against `std::unordered_map`.

## 7.6 Complexity

Typical expected complexity with a good hash function and controlled load factor:

| Operation | Expected Average | Worst Case |
|---|---:|---:|
| Insert | O(1) | O(n) |
| Search | O(1) | O(n) |
| Delete | O(1) | O(n) |

These are representative bounds; the actual worst-case behaviour depends on the collision strategy.

## 7.7 Engineering Challenge

Build a reusable Hash Map supporting:

- Insert.
- Search.
- Update.
- Delete.
- Size.
- Empty.
- Clear.
- Rehash.

**Extension:** Add a benchmark comparing different collision-resolution strategies.

---

# ⚡ 8. Project 2 — LRU Cache and Cache Management

This project introduces a very important systems-engineering concept.

## 8.1 What Is a Cache?

A cache stores information that may be needed again soon.

Imagine you repeatedly open the same application.

Instead of recalculating or retrieving every piece of information from a slower source, the system may keep frequently used information in faster storage.

This can improve performance.

## 8.2 What Is LRU?

LRU means:

**Least Recently Used.**

When the cache becomes full, remove the item that has not been used for the longest time.

Imagine a desk with limited space.

You keep recently used books nearby.

When space runs out, remove the book you haven't touched for the longest time. 📚

## 8.3 Visualisation

Cache capacity = 3.

```text
Most Recently Used
       |
       v
+------+-------+------+
|  C   |   B   |  A   |
+------+-------+------+
                  |
                  v
          Least Recently Used
```

Now access A.

```text
Before:
[C] [B] [A]

After:
[A] [C] [B]
```

A becomes the most recently used item.

If D is inserted:

```text
Before:
[A] [C] [B]

Insert D:

After:
[D] [A] [C]

B is removed.
```

## 8.4 Why Use Two Data Structures?

We need:

1. Fast lookup by key.
2. Fast movement of an item to the most-recently-used position.
3. Fast removal of the least-recently-used item.

A Hash Map provides lookup.

A Doubly Linked List provides efficient movement and removal when a node is already known.

### Architecture

```text
              LRU CACHE
                  |
          +-------+-------+
          |               |
          v               v
       HASH MAP      DOUBLY LINKED
                          LIST
          |               |
          v               v
      KEY -> NODE     RECENCY ORDER
```

## 8.5 C++20 Implementation

```cpp
#include <cstddef>
#include <list>
#include <optional>
#include <unordered_map>
#include <utility>

template <typename Key, typename Value>
class LRUCache {
private:
    using Entry = std::pair<Key, Value>;

    std::size_t capacity;

    std::list<Entry> items;

    std::unordered_map<
        Key,
        typename std::list<Entry>::iterator
    > lookup;

public:
    explicit LRUCache(std::size_t cap)
        : capacity(cap) {}

    std::optional<Value> get(const Key& key) {
        auto it = lookup.find(key);

        if (it == lookup.end()) {
            return std::nullopt;
        }

        items.splice(items.begin(), items, it->second);

        return it->second->second;
    }

    void put(const Key& key, const Value& value) {
        if (capacity == 0) {
            return;
        }

        auto it = lookup.find(key);

        if (it != lookup.end()) {
            it->second->second = value;
            items.splice(items.begin(), items, it->second);
            return;
        }

        items.emplace_front(key, value);

        lookup[key] = items.begin();

        if (items.size() > capacity) {
            auto last = std::prev(items.end());

            lookup.erase(last->first);
            items.pop_back();
        }
    }

    std::size_t size() const {
        return items.size();
    }

    bool empty() const {
        return items.empty();
    }

    void clear() {
        lookup.clear();
        items.clear();
    }
};
```

This implementation uses `std::list` and `std::unordered_map`.

`std::list::splice` moves an existing node without copying the stored value.

## 8.6 Complexity

| Operation | Expected Complexity |
|---|---:|
| Get | O(1) |
| Put | O(1) |
| Update | O(1) |
| Eviction | O(1) |

The hash-map operations have expected average O(1) complexity.

## 8.7 Testing Challenges

Test:

- Capacity zero.
- Capacity one.
- Repeated access.
- Updating an existing key.
- Inserting beyond capacity.
- Retrieving missing keys.
- Duplicate insertion.

**Engineering Extension:** Build a configurable cache supporting different eviction policies, such as LRU and FIFO.

---

# 🔎 9. Project 3 — Search and Autocomplete Engine

Now let's build something that resembles a small search system.

## 9.1 What Is a Search Engine?

A search engine accepts a query and returns matching information.

Example:

```text
Stored Words:

apple
application
apply
banana
computer
```

User enters:

```text
app
```

Possible suggestions:

```text
apple
application
apply
```

This is autocomplete.

## 9.2 What Is a Trie?

A Trie is a tree-like data structure used to store strings by their prefixes.

Words that share prefixes can share the same path.

### Visualisation

```text
                  ROOT
                   |
                   a
                   |
                   p
                   |
                   p
                /  |  \
               l   l   l
               |   |   |
               e   i   y
                   |
                   c
                   |
                   a
                   |
                   t
                   |
                   i
                   |
                   o
                   |
                   n
```

The exact paths represent words such as:

- apple.
- application.
- apply.

## 9.3 Main Operations

- Insert a word.
- Search for a complete word.
- Check whether a prefix exists.
- Find autocomplete suggestions.
- Delete a word.

## 9.4 Complexity

Let L represent the length of the word.

| Operation | Complexity |
|---|---:|
| Insert | O(L) |
| Search | O(L) |
| Prefix Search | O(L) |
| Delete | O(L), excluding any additional traversal work |

Finding all autocomplete results also depends on the size of the matching subtree and the amount of output produced.

## 9.5 Search Engine Architecture

```text
            USER QUERY
                |
                v
         QUERY PROCESSOR
                |
                v
          PREFIX SEARCH
                |
                v
              TRIE
                |
                v
        MATCHING CANDIDATES
                |
                v
         RANKING ENGINE
                |
                v
          SEARCH RESULTS
```

A Trie finds candidates.

A ranking component decides which suggestions should appear first.

Ranking might consider:

- Frequency.
- Recency.
- Popularity.
- Relevance.

## 9.6 Engineering Challenges

Build:

- Trie implementation.
- Prefix lookup.
- Autocomplete suggestions.
- Frequency-based ranking.
- Case normalisation.
- Duplicate handling.
- Input validation.

**Advanced Extension:** Build an autocomplete engine that supports multiple search fields and persistent indexes.

---

# 📁 10. Project 4 — File System Explorer and Tree-Based Indexing

## 10.1 Understanding a File System

A file system organises files and directories.

Example:

```text
Projects/
    |
    +-- DSA/
    |     |
    |     +-- Arrays/
    |     |
    |     +-- Graphs/
    |
    +-- Android/
    |
    +-- Python/
```

This is hierarchical information.

A Tree is a natural model.

## 10.2 Important Operations

- List directory contents.
- Find a file.
- Search by filename.
- Calculate directory size.
- Count files.
- Display hierarchy.
- Traverse subdirectories.

## 10.3 DFS and BFS

DFS explores one branch deeply before returning.

BFS explores level by level.

### DFS

```text
Projects
   |
   v
  DSA
   |
   v
 Arrays
```

### BFS

```text
Level 0: Projects

Level 1: DSA, Android, Python

Level 2: Arrays, Graphs
```

## 10.4 Real-World Applications

- File explorers.
- Directory indexing.
- Backup software.
- Storage analysis.
- Search tools.
- Project navigation.

## 10.5 Engineering Considerations

When working with a real filesystem, account for:

- Permission errors.
- Symbolic links.
- Cycles caused by following links.
- Files disappearing during traversal.
- Large directories.
- Different path conventions.
- Special files.
- Concurrent modifications.

Never assume that a real filesystem behaves like a perfectly clean textbook tree.

## 10.6 Engineering Challenge

Build a command-line File System Explorer supporting:

```text
ls
find
tree
count
size
search
```

Use the C++ filesystem library where appropriate.

---

# 🔗 11. Project 5 — Dependency Resolver and Graph Processing

This project connects graph theory to software engineering.

## 11.1 What Is a Dependency?

A dependency means one component requires another component.

Example:

```text
Application
     |
     v
Library A
     |
     v
Library B
```

The application cannot be built correctly until its dependencies are available.

## 11.2 Graph Representation

Represent each package as a vertex.

Represent each dependency as a directed edge.

```text
A -> B
B -> C
A -> D
D -> C
```

The graph describes dependency relationships.

## 11.3 Topological Sorting

A topological ordering provides a valid processing order for a Directed Acyclic Graph.

Possible ordering:

```text
C, B, D, A
```

Another valid ordering may exist.

## 11.4 Cycle Detection

Consider:

```text
A -> B
B -> C
C -> A
```

This dependency graph contains a cycle.

No valid topological ordering exists.

The system must detect this condition instead of entering an endless dependency-resolution process.

## 11.5 Engineering Architecture

```text
       PACKAGE DATABASE
               |
               v
       DEPENDENCY GRAPH
               |
               v
         CYCLE DETECTOR
               |
               v
       TOPOLOGICAL SORT
               |
               v
        BUILD EXECUTION
```

## 11.6 Advanced Features

- Dependency versioning.
- Missing dependency detection.
- Circular dependency reports.
- Multiple dependency paths.
- Build-order generation.
- Dependency visualisation.

**Extension:** Create a small build dependency analyser that reads dependencies from a configuration file.

---

# ⏱️ 12. Project 6 — Task Scheduler and Priority-Based Execution

## 12.1 What Is Task Scheduling?

A task scheduler decides which task should be processed and when.

Imagine several tasks waiting:

| Task | Priority |
|---|---:|
| Backup | 2 |
| Security Update | 10 |
| Log Processing | 4 |
| Report Generation | 6 |

If higher priority means greater importance, Security Update should be selected first.

## 12.2 Why Use a Heap?

A Heap allows efficient retrieval of the highest-priority element.

A Max Heap is suitable when larger priority values should be processed first.

## 12.3 Architecture

```text
          TASK INPUT
              |
              v
       PRIORITY ASSIGNMENT
              |
              v
        PRIORITY QUEUE
              |
              v
       HIGHEST PRIORITY
              |
              v
        TASK EXECUTION
```

## 12.4 C++20 Example

```cpp
#include <iostream>
#include <queue>
#include <string>
#include <vector>
using namespace std;

struct Task {
    int priority;
    string name;
};

struct TaskComparator {
    bool operator()(
        const Task& a,
        const Task& b
    ) const {
        return a.priority < b.priority;
    }
};

int main() {
    priority_queue<
        Task,
        vector<Task>,
        TaskComparator
    > scheduler;

    scheduler.push({2, "Backup"});
    scheduler.push({10, "Security Update"});
    scheduler.push({4, "Log Processing"});
    scheduler.push({6, "Report Generation"});

    while (!scheduler.empty()) {
        Task current = scheduler.top();
        scheduler.pop();

        cout << current.name
             << " : "
             << current.priority
             << '\n';
    }
}
```

## 12.5 Complexity

| Operation | Complexity |
|---|---:|
| Insert Task | O(log n) |
| Retrieve Highest Priority | O(1) |
| Remove Highest Priority | O(log n) |

## 12.6 Engineering Considerations

A real scheduler may need:

- Task IDs.
- Execution states.
- Cancellation.
- Deadlines.
- Priority updates.
- Fairness.
- Retry policies.
- Resource limits.
- Concurrency.

A simple priority queue is a starting point, not a complete operating-system scheduler.

---

# 🧠 13. Project 7 — Memory Allocation Simulator

This project connects DSA with systems programming.

## 13.1 What Is Memory Allocation?

Programs require memory to store information.

A memory allocator manages the allocation and release of memory blocks.

Imagine a parking lot.

Cars arrive and require parking spaces.

When a car leaves, its space becomes available again.

Memory allocation works with a similar resource-management idea.

## 13.2 Basic Memory Model

Imagine a memory region:

```text
+----------+----------+----------+----------+
| BLOCK A  | BLOCK B  | BLOCK C  | BLOCK D  |
+----------+----------+----------+----------+
```

Some blocks are allocated.

Others are free.

The allocator must find suitable free space for a request.

## 13.3 Allocation Strategies

### First Fit

Choose the first available block large enough.

### Best Fit

Choose the smallest available block that is large enough.

### Worst Fit

Choose the largest available free block.

These are different allocation strategies with different trade-offs.

## 13.4 Fragmentation

Fragmentation occurs when memory is not available in the arrangement required for an allocation.

### External Fragmentation

Free memory exists, but it is divided into separate regions.

```text
+------+----+------+----+------+
| USED |FREE| USED |FREE| USED |
+------+----+------+----+------+
```

Total free space may be sufficient, but no individual free block may be large enough.

### Internal Fragmentation

An allocated block contains space that the requested object does not use.

## 13.5 Engineering Architecture

```text
       ALLOCATION REQUEST
               |
               v
       FREE BLOCK SEARCH
               |
               v
        ALLOCATION POLICY
               |
               v
       UPDATE MEMORY STATE
               |
               v
        RETURN BLOCK ID
```

## 13.6 Project Requirements

Implement:

- Memory region creation.
- Allocation.
- Deallocation.
- Free-block tracking.
- Fragmentation reporting.
- Allocation statistics.

Compare First Fit, Best Fit and Worst Fit using identical request sequences.

**Important:** This is a simulator for understanding allocation strategies, not a replacement for a production memory allocator.

---

# 🗄️ 14. Project 8 — Database Index and Range Query Simulator

## 14.1 Why Do Databases Need Indexes?

Imagine a database containing one million student records.

You want to find a student using an ID.

Without an index, the database may need to inspect many records.

An index helps locate relevant records efficiently.

## 14.2 Tree-Based Indexing

B-Trees and B+ Trees are important structures in database indexing.

They are designed to organise keys so that search and update operations can be efficient.

A B+ Tree commonly stores records or record pointers in leaf nodes, with internal nodes guiding the search.

### Simplified Visualisation

```text
               [30 | 60]
               /   |   \
              /    |    \
             v     v     v

         [10,20] [40,50] [70,80]
```

This is a conceptual illustration, not a complete B+ Tree with all structural details.

## 14.3 Range Queries

Suppose we want all student IDs between 100 and 200.

An ordered index can help locate the beginning of the range and then traverse relevant entries.

This is one reason ordered database indexes are useful.

## 14.4 Project Requirements

- Insert records.
- Search by key.
- Delete records.
- Perform range queries.
- Display index structure.
- Compare indexed and unindexed lookup.

## 14.5 Engineering Challenge

Build a simplified B+ Tree index simulator.

Test:

- Insertion.
- Splitting.
- Searching.
- Deletion.
- Leaf traversal.
- Range queries.

---

# 🗺️ 15. Project 9 — Navigation and Route Analysis Engine

## 15.1 What Is a Navigation System?

A navigation system calculates routes between locations.

Example:

```text
       A ----- B
       |       |
       |       |
       C ----- D
```

Each location is a vertex.

Each road is an edge.

Road distance or travel cost can be represented by edge weight.

## 15.2 Shortest Path

Suppose:

```text
A -> B = 5
A -> C = 2
C -> B = 1
B -> D = 3
C -> D = 8
```

Possible routes from A to D:

```text
A -> B -> D
Cost = 5 + 3 = 8
```

```text
A -> C -> D
Cost = 2 + 8 = 10
```

```text
A -> C -> B -> D
Cost = 2 + 1 + 3 = 6
```

The shortest route is:

```text
A -> C -> B -> D
```

with total cost 6.

## 15.3 Algorithm Selection

| Situation | Suitable Algorithm |
|---|---|
| Unweighted graph | BFS |
| Non-negative edge weights | Dijkstra |
| Negative edge weights | Bellman-Ford |
| All-pairs shortest paths | Floyd-Warshall for suitable graph sizes |
| Heuristic-guided route search | A* under appropriate heuristic conditions |

Dijkstra's algorithm must not be used with negative edge weights.

## 15.4 Advanced Features

- Multiple destinations.
- Route reconstruction.
- Travel cost.
- Alternative routes.
- Dynamic edge updates.
- Blocked roads.
- Graph visualisation.

**Engineering Extension:** Build a route planner that loads a weighted graph from a file.

---

# 🌐 16. Project 10 — Network Connectivity and Graph Analysis System

## 16.1 Understanding Network Connectivity

Imagine computers connected through a network.

Some computers may be directly connected.

Others may communicate through intermediate computers.

A graph models these relationships.

## 16.2 Connected Components

A connected component is a maximal group of vertices in which every pair is connected through a path in an undirected graph.

Example:

```text
Component 1:

A ----- B
        |
        C


Component 2:

D ----- E


Component 3:

F
```

There are three connected components.

## 16.3 DSU

Disjoint Set Union efficiently maintains groups of connected elements under union operations.

Important operations:

- Find.
- Union.

Optimisations:

- Path Compression.
- Union by Size.
- Union by Rank.

With these optimisations, operations have amortised complexity:

\[
O(\alpha(n))
\]

where \(\alpha(n)\) is the inverse Ackermann function.

## 16.4 Project Requirements

- Add network nodes.
- Connect nodes.
- Check connectivity.
- Count components.
- Detect redundant connections.
- Generate network statistics.

---

# 🎨 17. Project 11 — Algorithm Visualisation and Educational Tools

Algorithms can be difficult to understand when presented only as code.

Visualisation makes their behaviour easier to inspect.

## 17.1 What Is Algorithm Visualisation?

It means displaying the internal progress of an algorithm through visual representations.

Examples:

### Sorting Visualisation

```text
Before:

[8] [3] [6] [1] [5]

After:

[1] [3] [5] [6] [8]
```

### Graph Traversal Visualisation

Show:

- Visited vertices.
- Current vertex.
- Queue or Stack.
- Traversal order.
- Discovered edges.

### Binary Search Visualisation

Show:

- Low.
- Mid.
- High.
- Eliminated region.
- Current search space.

## 17.2 Suggested Components

```text
          ALGORITHM VISUALISER
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    SORTING     SEARCHING     GRAPHS
       |           |           |
       v           v           v
   ANIMATION    POINTERS    TRAVERSAL
       |           |           |
       +-----------+-----------+
                   |
                   v
             EXPLANATION
```

## 17.3 Engineering Requirements

- Step-by-step execution.
- Input configuration.
- Pause and resume.
- Complexity explanation.
- State visualisation.
- Error handling.
- Educational documentation.

---

# ⚙️ 18. Performance Profiling and Optimisation

A program can be correct but inefficient.

Performance engineering helps us identify and improve bottlenecks.

## 18.1 What Is a Bottleneck?

A bottleneck is a component that limits overall system performance.

Imagine a factory.

Ten machines work quickly, but one machine processes products very slowly.

The slow machine limits the output of the entire factory.

Software systems have similar problems.

## 18.2 Profiling

Profiling measures how software uses resources.

Common measurements:

- Execution time.
- CPU utilisation.
- Memory consumption.
- Allocation frequency.
- Cache behaviour.
- Function call frequency.

## 18.3 Optimisation Workflow

```text
        WORKING SOFTWARE
               |
               v
         MEASURE FIRST
               |
               v
       IDENTIFY BOTTLENECK
               |
               v
        UNDERSTAND CAUSE
               |
               v
       DEVELOP IMPROVEMENT
               |
               v
       VERIFY CORRECTNESS
               |
               v
        BENCHMARK AGAIN
               |
               v
        COMPARE RESULTS
```

## 18.4 Common Optimisation Techniques

| Technique | Purpose |
|---|---|
| Better Algorithm | Reduce asymptotic complexity |
| Better Data Structure | Improve operation costs |
| Caching | Avoid repeated expensive work |
| Memory Locality | Improve data access behaviour |
| Avoid Unnecessary Copies | Reduce memory and processing costs |
| Move Semantics | Avoid unnecessary resource duplication |
| Reserve Capacity | Reduce repeated dynamic allocation |
| Lazy Evaluation | Delay work until needed |

## 18.5 Example — Avoid Unnecessary Vector Reallocation

```cpp
#include <vector>
using namespace std;

int main() {
    vector<int> values;

    values.reserve(100000);

    for (int i = 0; i < 100000; i++) {
        values.push_back(i);
    }
}
```

`reserve()` requests capacity in advance.

This can reduce reallocations when the expected number of elements is known.

It does not change the fundamental amortised complexity of `push_back`.

## 18.6 Important Rule

Never optimise based only on assumptions.

Measure first.

Optimise the actual bottleneck.

Measure again.

---

# 🛠️ 19. C++20 Engineering Practices and Code Quality

Writing C++ that works is not the same as writing maintainable C++.

Professional software should be understandable, safe and predictable.

## 19.1 Modern C++ Concepts

Important topics:

- References.
- Const correctness.
- Templates.
- RAII.
- Smart Pointers.
- Move Semantics.
- STL Containers.
- Iterators.
- Algorithms Library.
- Exceptions.
- CMake.
- Unit Testing.

## 19.2 RAII

RAII means Resource Acquisition Is Initialization.

In simple terms:

A resource is acquired when an object is created and released automatically when the object is destroyed.

Example:

```cpp
#include <fstream>
#include <stdexcept>
#include <string>

void writeFile(const std::string& path) {
    std::ofstream file(path);

    if (!file) {
        throw std::runtime_error("Unable to open file");
    }

    file << "Hello, Engineering!\n";
}
```

The file stream manages the file resource and closes it when the object is destroyed.

## 19.3 Smart Pointers

Smart pointers help manage dynamically allocated objects.

### unique_ptr

Represents exclusive ownership.

```cpp
#include <memory>

auto value = std::make_unique<int>(42);
```

### shared_ptr

Allows shared ownership.

```cpp
#include <memory>

auto first = std::make_shared<int>(42);
auto second = first;
```

### weak_ptr

Provides a non-owning reference to an object managed by `shared_ptr`.

It is useful for breaking ownership cycles.

## 19.4 Const Correctness

Use `const` when a function should not modify its input.

```cpp
#include <vector>
using namespace std;

int calculateSum(const vector<int>& values) {
    int sum = 0;

    for (int value : values) {
        sum += value;
    }

    return sum;
}
```

This avoids copying the vector and communicates that the function does not modify it.

## 19.5 Project Build System

CMake helps organise and build C++ projects.

Example:

```cmake
cmake_minimum_required(VERSION 3.20)

project(DSAEngineering LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(
    dsa_engineering
    src/main.cpp
)
```

Build:

```bash
cmake -S . -B build
cmake --build build
```

---

# 📖 20. Documentation, Testing and Project Maintenance

Software engineering does not end when the program compiles.

A project must also be understandable to other developers.

## 20.1 Why Documentation Matters

Imagine opening a repository containing 5,000 lines of code without any explanation.

You may not know:

- What the project does.
- How to build it.
- How to run it.
- Which algorithms it uses.
- What its limitations are.
- How to test it.

Documentation solves this problem.

## 20.2 Project README Structure

A professional project README should contain:

1. Project Title.
2. Overview.
3. Problem Statement.
4. Features.
5. Architecture.
6. Data Structures and Algorithms.
7. Complexity Analysis.
8. Requirements.
9. Build Instructions.
10. Usage Examples.
11. Testing Instructions.
12. Benchmark Results.
13. Limitations.
14. Future Improvements.
15. License.

## 20.3 Documentation Example

```markdown
# Custom HashMap

## Overview

A reusable Hash Map implementation in C++20.

## Features

- Insert
- Search
- Update
- Delete
- Collision Resolution
- Dynamic Resizing

## Complexity

Expected average lookup: O(1)

Expected average insertion: O(1)

Worst-case lookup depends on collision behaviour.

## Build

cmake -S . -B build
cmake --build build
```

## 20.4 Maintenance

Maintenance includes:

- Fixing bugs.
- Updating dependencies.
- Improving performance.
- Adding features.
- Refactoring code.
- Updating documentation.
- Maintaining tests.

A good project should remain understandable after several months.

---

# 🌍 21. Open-Source Contribution Workflow

One of the most valuable ways to apply DSA is by contributing to existing software projects.

## 21.1 What Is Open Source?

Open-source software makes its source code available under a licence that grants specified rights to use, study, modify and distribute it.

Developers collaborate to improve projects.

## 21.2 Contribution Workflow

```text
       FIND REPOSITORY
              |
              v
       READ DOCUMENTATION
              |
              v
       UNDERSTAND CODEBASE
              |
              v
       IDENTIFY AN ISSUE
              |
              v
       REPRODUCE THE ISSUE
              |
              v
       DESIGN A SOLUTION
              |
              v
       IMPLEMENT CHANGES
              |
              v
       WRITE / UPDATE TESTS
              |
              v
       SUBMIT PULL REQUEST
              |
              v
       ADDRESS CODE REVIEW
              |
              v
       MERGE AND MAINTAIN
```

## 21.3 Skills Required

- Git.
- GitHub.
- C++.
- Python.
- Debugging.
- Testing.
- Documentation.
- Code Reading.
- Communication.

## 21.4 DSA in Open-Source Projects

You may encounter:

- Inefficient search algorithms.
- Incorrect sorting behaviour.
- Memory-management bugs.
- Graph traversal issues.
- Poor data organisation.
- Unnecessary repeated computation.
- Expensive data structures.

Understanding DSA helps you investigate such issues.

## 21.5 GSoC Preparation Connection

A successful open-source contributor needs more than algorithm knowledge.

Develop the ability to:

- Understand an existing codebase.
- Follow contribution guidelines.
- Identify a suitable issue.
- Reproduce bugs.
- Write focused changes.
- Add regression tests.
- Explain technical decisions.
- Participate in code review.

Use this module to connect DSA learning with real open-source engineering.

---

# 🏗️ 22. DSA Capstone Project Planning

Now comes the most important engineering challenge.

The capstone is a larger project that combines several concepts from previous modules.

## 22.1 What Is a Capstone?

A capstone is a substantial project that demonstrates the knowledge and skills developed throughout a learning programme.

Instead of implementing one algorithm, you build a complete system.

## 22.2 Capstone Ideas

Choose one primary project.

### Option A — Advanced Search and Indexing Engine

Concepts:

- Hash Maps.
- Tries.
- Trees.
- String Algorithms.
- Sorting.
- Ranking.

### Option B — Dependency and Build Analysis System

Concepts:

- Directed Graphs.
- DFS.
- Topological Sorting.
- Cycle Detection.
- Hash Maps.
- Priority Queues.

### Option C — Task Scheduling and Resource Management Engine

Concepts:

- Heaps.
- Priority Queues.
- Queues.
- Hash Maps.
- Greedy Algorithms.
- Scheduling.

### Option D — File System Analysis Tool

Concepts:

- Trees.
- DFS.
- BFS.
- Hashing.
- Searching.
- Sorting.

### Option E — Database Index Simulator

Concepts:

- B-Trees.
- B+ Trees.
- Hashing.
- Binary Search.
- Range Queries.

### Option F — Graph-Based Navigation Engine

Concepts:

- Graphs.
- Dijkstra.
- A*.
- Priority Queues.
- Heaps.
- Path Reconstruction.

## 22.3 Selecting Your Capstone

Evaluate each idea using:

| Criterion | Question |
|---|---|
| Learning Value | Does it use multiple DSA concepts? |
| Complexity | Is it challenging but achievable? |
| Practical Value | Does it solve a meaningful problem? |
| Testing | Can its behaviour be tested? |
| Performance | Can performance be measured? |
| Documentation | Can its architecture be explained? |
| Extension | Can new features be added later? |

---

# 🏛️ 23. Capstone Architecture and Implementation

Once the project is selected, define its architecture.

## 23.1 Example — Dependency Analysis Engine

Suppose we choose Option B.

Our system should:

- Load packages.
- Store dependencies.
- Detect cycles.
- Generate a valid build order.
- Display dependency relationships.
- Report missing dependencies.

### Architecture

```text
              INPUT FILE
                  |
                  v
             FILE PARSER
                  |
                  v
           PACKAGE MANAGER
                  |
                  v
          DEPENDENCY GRAPH
                  |
          +-------+-------+
          |               |
          v               v
      CYCLE CHECK     TOPOLOGICAL
                       SORT
          |               |
          +-------+-------+
                  |
                  v
             BUILD ORDER
                  |
                  v
             REPORTING
```

## 23.2 Define the Core Data Model

```cpp
struct Package {
    int id;
    std::string name;
    std::vector<int> dependencies;
};
```

This is only an illustrative starting model.

A complete implementation should also consider:

- Duplicate packages.
- Invalid IDs.
- Missing dependencies.
- Version information.
- Circular references.

## 23.3 Implementation Milestones

### Milestone 1 — Requirements

Write down exactly what the application must do.

### Milestone 2 — Data Model

Choose suitable structures.

### Milestone 3 — Core Algorithms

Implement graph construction, cycle detection and topological sorting.

### Milestone 4 — Integration

Connect the components.

### Milestone 5 — Testing

Test normal and invalid dependency graphs.

### Milestone 6 — Documentation

Explain architecture and algorithm choices.

### Milestone 7 — Benchmarking

Measure behaviour for increasingly large graphs.

### Milestone 8 — Demonstration

Show the complete system working.

---

# 🧪 24. Capstone Testing, Benchmarking and Evaluation

A capstone must demonstrate correctness and engineering quality.

## 24.1 Functional Testing

Verify that each feature behaves correctly.

For a dependency resolver:

- Valid dependencies.
- Missing dependencies.
- Multiple dependencies.
- Independent packages.
- Circular dependencies.
- Empty project.

## 24.2 Performance Testing

Test different graph sizes.

Example experiment:

| Vertices | Edges | Expected Measurement |
|---:|---:|---|
| 100 | 200 | Runtime and memory |
| 1,000 | 2,000 | Runtime and memory |
| 10,000 | 20,000 | Runtime and memory |
| 100,000 | 200,000 | Runtime and memory |

These are proposed test sizes, not measured results.

## 24.3 Benchmark Report

Document:

- Hardware.
- Compiler.
- Compiler version.
- Build configuration.
- Dataset generation.
- Number of repetitions.
- Execution time.
- Memory usage.
- Observed bottlenecks.

## 24.4 Correctness Validation

For graph algorithms, compare your implementation with:

- Small manually verified examples.
- Alternative implementations.
- Randomly generated graphs.
- Independent reference solutions.

For larger projects, use automated regression tests.

## 24.5 Final Evaluation

| Category | Evaluation |
|---|---|
| Requirements | Are all required features implemented? |
| Architecture | Are responsibilities separated? |
| Algorithms | Are the selected algorithms appropriate? |
| Correctness | Are results validated? |
| Testing | Are important edge cases covered? |
| Performance | Are benchmarks documented? |
| Code Quality | Is the code readable and maintainable? |
| Documentation | Can another developer understand the project? |
| Presentation | Can the system be demonstrated? |

---

# 🎓 25. Final Engineering Assessment

This module concludes the entire 30-module DSA curriculum.

The final assessment should evaluate practical engineering ability, not just theoretical knowledge.

## A1 — Concept Test

Demonstrate understanding of:

- DSA Engineering.
- Problem Modelling.
- Software Architecture.
- Requirements Analysis.
- Testing.
- Benchmarking.
- Performance Optimisation.

## A2 — Mathematical Test

Demonstrate:

- Complexity analysis.
- Algorithm selection.
- Memory analysis.
- Performance estimation.
- Correctness reasoning.

## A3 — Implementation Test

Implement:

- Reusable data structures.
- Core algorithms.
- Project components.
- Automated tests.
- C++20 applications.

## A4 — Problem-Solving Test

Demonstrate the ability to:

- Analyse unfamiliar requirements.
- Select suitable structures.
- Design algorithms.
- Debug independently.
- Optimise bottlenecks.

## A5 — Engineering Challenge

Complete a capstone project with:

- Working implementation.
- Architecture documentation.
- Automated tests.
- Benchmark results.
- Demonstration.
- Technical report.

---

# 📈 26. Module 30 Progress Tracker

| Project / Area | Planning | Implementation | Testing | Documentation |
|---|---|---|---|---|
| Custom HashMap | Not Started | Not Started | Not Started | Not Started |
| LRU Cache | Not Started | Not Started | Not Started | Not Started |
| Search Engine | Not Started | Not Started | Not Started | Not Started |
| File System Explorer | Not Started | Not Started | Not Started | Not Started |
| Dependency Resolver | Not Started | Not Started | Not Started | Not Started |
| Task Scheduler | Not Started | Not Started | Not Started | Not Started |
| Memory Allocator Simulator | Not Started | Not Started | Not Started | Not Started |
| Database Index Simulator | Not Started | Not Started | Not Started | Not Started |
| Navigation Engine | Not Started | Not Started | Not Started | Not Started |
| Network Analysis System | Not Started | Not Started | Not Started | Not Started |
| Algorithm Visualiser | Not Started | Not Started | Not Started | Not Started |
| Capstone Project | Not Started | Not Started | Not Started | Not Started |

Documentation completion and learner mastery must be tracked independently.

---

# 🏆 27. Professional Engineering Mastery Checklist

## DSA Application

- [ ] Can identify suitable data structures.
- [ ] Can select appropriate algorithms.
- [ ] Can combine multiple DSA concepts.
- [ ] Can explain complexity trade-offs.
- [ ] Can model practical problems computationally.

## C++ Engineering

- [ ] Understand templates.
- [ ] Use STL containers effectively.
- [ ] Understand RAII.
- [ ] Use smart pointers appropriately.
- [ ] Apply const correctness.
- [ ] Understand move semantics.
- [ ] Organise projects with CMake.
- [ ] Write maintainable C++20 code.

## Testing and Performance

- [ ] Write unit tests.
- [ ] Write integration tests.
- [ ] Test edge cases.
- [ ] Use sanitizers.
- [ ] Benchmark implementations.
- [ ] Identify performance bottlenecks.
- [ ] Validate optimisations.

## Software Engineering

- [ ] Understand layered architecture.
- [ ] Apply separation of concerns.
- [ ] Design reusable components.
- [ ] Maintain technical documentation.
- [ ] Use Git and GitHub.
- [ ] Understand code review.
- [ ] Maintain project quality.

## Capstone

- [ ] Select a meaningful project.
- [ ] Define requirements.
- [ ] Design architecture.
- [ ] Implement core algorithms.
- [ ] Integrate components.
- [ ] Test the complete application.
- [ ] Benchmark performance.
- [ ] Document the project.
- [ ] Demonstrate the final system.

---

# 🧠 28. Final Mental Model — From DSA Student to Software Engineer

Let's connect the entire journey.

```text
       COMPUTATIONAL FOUNDATIONS
                  |
                  v
          DATA STRUCTURES
                  |
                  v
             ALGORITHMS
                  |
                  v
        PROBLEM-SOLVING SKILLS
                  |
                  v
          SOFTWARE DESIGN
                  |
                  v
         ENGINEERING PROJECTS
                  |
                  v
           TESTING & DEBUGGING
                  |
                  v
        PERFORMANCE ENGINEERING
                  |
                  v
          OPEN-SOURCE PRACTICE
                  |
                  v
           CAPSTONE PROJECT
                  |
                  v
        PROFESSIONAL PORTFOLIO
```

Every stage contributes something important.

You cannot build a reliable engineering system by knowing only one algorithm.

You need:

- Mathematical reasoning.
- Data structure knowledge.
- Algorithmic thinking.
- Implementation ability.
- Testing discipline.
- Software architecture.
- Performance awareness.
- Communication.

That is the complete engineering picture.

---

# 🎓 29. Completion of the 30-Module DSA Curriculum

Congratulations! 🎉

You have reached the final module of the complete DSA roadmap.

The curriculum was designed to develop six layers of ability.

| Stage | Focus | Result |
|---|---|---|
| Stage I | Computational & Algorithmic Foundations | Understand how algorithms work |
| Stage II | Linear Data Structures & Problem-Solving Patterns | Organise and process information |
| Stage III | Algorithm Design & Optimisation | Design efficient solutions |
| Stage IV | Trees & Advanced Data Structures | Understand advanced information structures |
| Stage V | Graph Theory & Advanced Algorithms | Solve complex computational problems |
| Stage VI | Professional Problem Solving | Apply knowledge to engineering systems |

## 29.1 Final Learning Outcomes

After completing all six stages and demonstrating the required mastery, you should be able to:

1. Understand computational problems.
2. Select appropriate data structures.
3. Design algorithms.
4. Analyse complexity.
5. Prove correctness.
6. Solve unfamiliar problems.
7. Implement efficient C++20 solutions.
8. Build practical software components.
9. Test and debug applications.
10. Benchmark performance.
11. Maintain software projects.
12. Contribute to open-source repositories.

## 29.2 The Final Engineering Challenge

Build one substantial project that demonstrates multiple DSA concepts.

Your project must include:

- A clearly defined problem.
- A documented architecture.
- Multiple data structures.
- Multiple algorithms.
- C++20 implementation.
- Automated tests.
- Complexity analysis.
- Performance benchmarks.
- Technical documentation.
- A working demonstration.

Do not rush this project.

The capstone should demonstrate actual understanding rather than merely contain a large amount of code.

---

# ❤️ Final Message

And that's it. 🥹

Thirty modules.

Six stages.

A complete journey from computational foundations to practical engineering.

But remember something important:

**Finishing the documentation does not automatically mean mastering DSA.**

Mastery comes from implementing, practising, debugging, experimenting and building real systems.

You should be able to look at a problem and reason about it.

You should be able to look at a codebase and understand its structure.

You should be able to look at an inefficient implementation and identify what can be improved.

And eventually, you should be able to build something useful from the knowledge you have developed.

That is the real destination. 🚀

> **Don't become an engineer who only knows how algorithms work. Become an engineer who knows when, why and how to use them to build better software.** ❤️

**END OF THE 30-MODULE DATA STRUCTURES & ALGORITHMS CURRICULUM.** 🎓
