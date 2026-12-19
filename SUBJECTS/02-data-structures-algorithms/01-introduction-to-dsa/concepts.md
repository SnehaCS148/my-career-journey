# 📚 Introduction to Data Structures & Algorithms

> 🎀 **Module 01 — Stage I: Computational & Algorithmic Foundations**
>
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Learning Tracks:** AKTU · GATE · Industry · Systems Engineering  
> **Difficulty:** Beginner → Intermediate Foundations

---

## 🌸 1. Welcome to the World of DSA!

Imagine you're developing an application that manages thousands of students.

Each student has:

- A unique ID.
- A name.
- An email address.
- Academic marks.
- Attendance records.
- Course information.

Now imagine that your application must:

1. Store all student records.
2. Find a student using their ID.
3. Sort students according to their marks.
4. Update an individual student's information.
5. Find students whose marks exceed a particular threshold.

How would you organise this information?

Would you create thousands of separate variables? Store everything in one enormous string? Or develop a systematic way to organise and process the information?

Obviously, neither of the first two options sounds particularly intelligent. 😭

This is precisely where **Data Structures and Algorithms (DSA)** become important.

DSA provides the fundamental techniques required to organise data efficiently and solve computational problems systematically.

### 🧠 What will you learn in this module?

By the end of this module, you should understand:

- What data structures are and why they exist.
- What algorithms are and how they operate.
- How data structures and algorithms work together.
- Different classifications of data structures.
- Abstract Data Types and their relationship with implementations.
- How programmers choose appropriate data structures.
- How these concepts appear in real-world software systems.

---

# 🧩 2. Understanding Data, Information and Data Organisation

Before understanding data structures, let's establish what we're actually trying to organise.

## 2.1 What is Data?

**Data** refers to raw facts, values, observations or symbols that can be stored and processed by a computer.

Examples:

```text
85
"Aman"
"aman@example.com"
true
3.14159
```

These values represent different types of data.

In programming, data may be represented using:

- Integers.
- Floating-point numbers.
- Characters.
- Strings.
- Boolean values.
- Structures.
- Objects.
- Collections of values.

## 2.2 What is Information?

Information is data that has been processed, interpreted or organised to provide meaningful context.

Consider:

```text
85
```

This is simply a numerical value.

However:

```text
Student: Aman
Subject: Data Structures
Marks: 85
Result: Pass
```

Now the values have meaningful context.

That's the difference between raw data and meaningful information.

## 2.3 Why Does Data Organisation Matter?

Consider two situations.

**Situation A:**

You store 10,000 student records without any organised structure.

Finding a particular student may require checking records one by one.

**Situation B:**

You organise student records using an appropriate data structure, potentially supported by an indexing mechanism.

Now searching can become significantly more efficient.

The important observation is:

> The way data is organised directly influences how efficiently it can be accessed, modified, searched and processed.

💡 Data organisation is not merely about storing information. It is about making operations on that information efficient and manageable.

---

# 🏗️ 3. What is a Data Structure?

A **Data Structure** is a systematic way of organising, storing and managing data in a computer so that operations can be performed efficiently.

A data structure determines how information is logically organised and how its elements relate to one another.

### 🎯 Simple example

Suppose you have five integers:

```text
10, 20, 30, 40, 50
```

You could store them in an array:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

Conceptually, the array looks like this:

```text
Index:    0     1     2     3     4
        +-----+-----+-----+-----+-----+
Value:  | 10  | 20  | 30  | 40  | 50  |
        +-----+-----+-----+-----+-----+
```

The array provides an organised representation of these values.

You can access an element using its index:

```cpp
cout << numbers[2];
```

Output:

```text
30
```

The array is therefore a data structure that provides indexed access to its elements.

### 🧠 Important characteristics of a data structure

A data structure can be understood through several characteristics:

| Characteristic | Meaning |
|---|---|
| Organisation | How data elements are arranged |
| Relationships | How elements are logically connected |
| Operations | What operations can be performed |
| Storage | How data is represented in memory |
| Efficiency | How much time and memory operations require |
| Constraints | Limitations imposed by the structure |

### 💡 Think about this!

Why would we need different data structures?

An array is useful when indexed access is important.

A stack is useful when the most recently inserted element must be accessed first.

A queue is useful when elements should be processed in arrival order.

A tree is useful when hierarchical relationships need to be represented.

A graph is useful when relationships between entities are more complex.

There is no universally best data structure.

The appropriate choice depends on the problem.

---

# ⚙️ 4. What is an Algorithm?

An **Algorithm** is a finite, well-defined sequence of instructions used to solve a particular problem or perform a computational task.

Think of an algorithm as a recipe.

A recipe tells you:

1. What ingredients are required.
2. What steps must be performed.
3. In what order the steps should execute.
4. When the process is complete.

Similarly, an algorithm describes the logical steps required to transform input into the desired output.

## 4.1 Example: Finding the Greater Number

Suppose we have two integers:

```text
A = 15
B = 25
```

Our objective is to find the greater number.

### Step 1 — Understand the problem

Input:

```text
Two integers A and B.
```

Output:

```text
The greater integer.
```

### Step 2 — Develop the logic

1. Read A and B.
2. Compare A with B.
3. If A is greater, return A.
4. Otherwise, if B is greater, return B.
5. If both are equal, report equality.

### Step 3 — Write pseudocode

```text
START

INPUT A, B

IF A > B
    PRINT A
ELSE IF B > A
    PRINT B
ELSE
    PRINT "Both are equal"

STOP
```

### Step 4 — Implement in C++

```cpp
#include <iostream>
using namespace std;

int main() {
    int a, b;

    cout << "Enter two numbers: ";
    cin >> a >> b;

    if (a > b) {
        cout << "Greater number: " << a;
    }
    else if (b > a) {
        cout << "Greater number: " << b;
    }
    else {
        cout << "Both numbers are equal";
    }

    return 0;
}
```

### Step 5 — Test the algorithm

| Input A | Input B | Expected Output |
|---:|---:|---|
| 15 | 25 | 25 |
| 40 | 10 | 40 |
| 7 | 7 | Both are equal |
| -5 | -2 | -2 |

Notice something important:

We didn't immediately start writing code.

We first understood the problem, designed the logic, represented it using pseudocode and then implemented it.

🔥 This is the foundation of systematic problem-solving.

## 4.2 Characteristics of a Good Algorithm

A properly designed algorithm should satisfy the following properties.

| Property | Explanation |
|---|---|
| Input | Accepts zero or more clearly defined inputs |
| Output | Produces at least one meaningful output |
| Definiteness | Every instruction must be unambiguous |
| Finiteness | Must terminate after a finite number of steps |
| Effectiveness | Each operation must be sufficiently basic and executable |
| Correctness | Must produce the required result for valid inputs |

### 🚨 Important: Algorithm vs Program

These terms are related, but they are not identical.

**Algorithm:**

A logical solution expressed independently of a particular programming language.

**Program:**

An implementation of an algorithm using a programming language.

For example:

```text
Algorithm:
Add two numbers.
```

C++ implementation:

```cpp
int add(int a, int b) {
    return a + b;
}
```

Python implementation:

```python
def add(a, b):
    return a + b
```

The underlying algorithm remains the same, even though the implementations use different languages.

---

# 🔗 5. Relationship Between Data Structures and Algorithms

Data structures and algorithms are two fundamental components of efficient software development.

They complement each other.

- Data structures organise and store information.
- Algorithms process that information to solve problems.

### 🧠 Example: Searching for a Student

Imagine a student management application containing 100,000 student records.

You need to find a student using their registration number.

Possible approaches include:

**Approach A: Linear Search**

Check each record sequentially until the required student is found.

**Approach B: Indexed Search**

Organise records using an appropriate indexing structure, allowing the system to locate records without examining every entry.

The data organisation influences which searching algorithms can be used efficiently.

Likewise, the selected algorithm influences which data structure is appropriate.

### Visual relationship

```text
             PROBLEM
                |
                v
       Understand the Data
                |
                v
       Select Data Structure
                |
                v
       Design an Algorithm
                |
                v
       Implement the Solution
                |
                v
       Test and Analyse
                |
                v
        Optimise if Needed
```

### 💡 Engineering insight

A technically correct algorithm can still perform poorly when paired with an unsuitable data structure.

Similarly, an excellent data structure does not automatically guarantee an efficient solution.

Good software engineering requires both to be considered together.

---

# 🗂️ 6. Classification of Data Structures

Data structures can be classified in different ways according to their organisation, behaviour and implementation.

The major classifications are discussed below.

## 6.1 Primitive Data Structures

Primitive data structures are the fundamental data types directly supported by a programming language.

Examples in C++ include:

```cpp
int age = 20;
float percentage = 85.5f;
double pi = 3.1415926535;
char grade = 'A';
bool passed = true;
```

Common primitive types:

| Type | Purpose |
|---|---|
| `int` | Integer values |
| `float` | Floating-point values |
| `double` | Higher-precision floating-point values |
| `char` | Character values |
| `bool` | Boolean values |

Note that exact storage sizes and representations are implementation-dependent for several C++ types.

## 6.2 Non-Primitive Data Structures

Non-primitive data structures organise multiple values or represent more complex relationships.

They are commonly divided into:

1. Linear data structures.
2. Non-linear data structures.

```text
                 DATA STRUCTURES
                        |
              +---------+---------+
              |                   |
          Primitive           Non-Primitive
                                  |
                         +--------+--------+
                         |                 |
                       Linear          Non-Linear
                         |                 |
                    +----+----+       +----+----+
                    |    |    |       |         |
                   Array Stack Queue Tree      Graph
                         |
                    Linked List
```

This is a conceptual classification; actual classifications can vary depending on the textbook and context.

---

# 📏 7. Linear Data Structures

A **Linear Data Structure** is a structure in which elements are logically arranged in a sequence.

Each element generally has a predecessor and successor, except at the boundaries.

Examples:

- Arrays.
- Linked Lists.
- Stacks.
- Queues.

## 7.1 Array

An array stores a collection of elements of the same type in contiguous memory locations.

Example:

```cpp
int marks[5] = {70, 80, 90, 85, 95};
```

Representation:

```text
+------+------+------+------+------+
|  70  |  80  |  90  |  85  |  95  |
+------+------+------+------+------+
   0      1      2      3      4
```

Important properties:

- Elements are accessed using indices.
- Array elements occupy contiguous memory locations.
- Traditional fixed-size arrays have a fixed capacity.
- Indexed access takes constant time: O(1).
- Inserting or deleting elements in the middle generally requires shifting elements.

**Real-world applications:**

- Storing examination marks.
- Image pixel representations.
- Lookup tables.
- Fixed-size buffers.

## 7.2 Linked List

A linked list consists of nodes containing data and links connecting the nodes.

Unlike a conventional array, linked-list nodes do not need to occupy contiguous memory locations.

Example:

```text
+------+-----+    +------+-----+    +------+------+
|  10  |  o------>|  20  |  o------>|  30  | NULL |
+------+-----+    +------+-----+    +------+------+
```

Each node contains:

- Data.
- A pointer to another node.

Example implementation:

```cpp
struct Node {
    int data;
    Node* next;
};
```

Important properties:

- Dynamic node allocation is possible.
- Sequential traversal is required for ordinary element access.
- Insertion and deletion can be efficient when the relevant node position is already known.
- Additional memory is required for pointers.

**Real-world applications:**

- Implementing lists.
- Memory management structures.
- Certain queue and stack implementations.
- Graph adjacency lists.

## 7.3 Stack

A stack is a linear data structure that follows:

**LIFO — Last In, First Out.**

The most recently inserted element is removed first.

Imagine a stack of plates.

You place a new plate on top and normally remove the top plate first.

```text
          TOP
           |
        +------+
        |  30  |  <-- Last inserted
        +------+
        |  20  |
        +------+
        |  10  |
        +------+
```

Important operations:

| Operation | Purpose |
|---|---|
| `push()` | Insert an element |
| `pop()` | Remove the top element |
| `top()` / `peek()` | Inspect the top element |
| `empty()` | Check whether the stack is empty |

**Real-world applications:**

- Function call management.
- Undo operations.
- Expression evaluation.
- Parentheses matching.
- Depth-first search.

## 7.4 Queue

A queue is a linear data structure that follows:

**FIFO — First In, First Out.**

The first element inserted is the first element removed.

Imagine a queue at a ticket counter.

The person who arrives first is normally served first.

```text
FRONT                         REAR
  |                             |
  v                             v
+------+------+------+------+
|  10  |  20  |  30  |  40  |
+------+------+------+------+
  ^
Deletion                  Insertion
```

Important operations:

| Operation | Purpose |
|---|---|
| `enqueue()` | Insert an element |
| `dequeue()` | Remove an element |
| `front()` | Access the first element |
| `empty()` | Check whether the queue is empty |

**Real-world applications:**

- CPU scheduling.
- Print-job management.
- Network packet processing.
- Breadth-first search.
- Task processing systems.

---

# 🌳 8. Non-Linear Data Structures

In non-linear data structures, elements are not organised as a simple sequential chain.

They can represent hierarchical or interconnected relationships.

Major examples include trees and graphs.

## 8.1 Trees

A tree is a hierarchical data structure consisting of nodes connected through edges.

A tree generally contains:

- A root node.
- Parent nodes.
- Child nodes.
- Leaf nodes.
- Subtrees.

Example:

```text
                A
              /   \
             B     C
            / \     \
           D   E     F
```

Here:

- A is the root.
- B and C are children of A.
- D, E and F are leaf nodes.
- A, B and C are internal nodes.

**Real-world applications:**

- File-system hierarchies.
- Database indexing.
- Syntax trees.
- Decision trees.
- Hierarchical organisation systems.

## 8.2 Graphs

A graph is a non-linear data structure consisting of vertices and edges.

A graph can represent relationships between different entities.

Example:

```text
       A -------- B
       |          |
       |          |
       C -------- D
            \
             E
```

Here:

- A, B, C, D and E are vertices.
- Connections between them are edges.

Graphs may be:

- Directed or undirected.
- Weighted or unweighted.
- Connected or disconnected.
- Cyclic or acyclic.

**Real-world applications:**

- Social networks.
- Navigation systems.
- Computer networks.
- Dependency management.
- Recommendation engines.

### 🧠 Think beyond definitions!

A file system is hierarchical, so trees are useful.

A road network contains interconnected locations, so graphs are useful.

Choosing the correct representation is an important engineering decision.

---

# 📦 9. Static vs Dynamic Data Structures

Another important classification is based on how memory allocation and capacity are managed.

## 9.1 Static Data Structures

A static data structure has a fixed capacity or size established before its ordinary use.

Example:

```cpp
int numbers[100];
```

This array has space for 100 integers.

Its capacity cannot automatically expand when additional elements are needed.

Characteristics:

- Fixed capacity.
- Simple memory organisation.
- Predictable storage requirements.
- Potential unused capacity.
- Capacity limitations.

## 9.2 Dynamic Data Structures

Dynamic data structures can manage changing amounts of data during program execution.

Example:

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {
    vector<int> numbers;

    numbers.push_back(10);
    numbers.push_back(20);
    numbers.push_back(30);

    for (int value : numbers) {
        cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30
```

A vector can grow as elements are added.

Characteristics:

- Flexible capacity.
- Dynamic memory management.
- Potential allocation overhead.
- More complex memory behaviour in some implementations.

### ⚠️ Important C++ distinction

Do not confuse these concepts:

```cpp
int arr[100];
```

and:

```cpp
vector<int> arr;
```

A conventional fixed-size array has a fixed number of elements.

A `std::vector` manages a dynamically resizable sequence.

However, a vector does not necessarily allocate fresh memory every time an element is inserted. It maintains a capacity and may allocate additional storage when its capacity is exhausted.

Also, the distinction between static and dynamic data structures is not always identical to the distinction between stack and heap memory.

For example, a local fixed-size array may have automatic storage duration, while a dynamically allocated object may have dynamic storage duration.

---

# 🧠 10. Abstract Data Types (ADTs)

Now we're entering an important concept that beginners frequently overlook.

An **Abstract Data Type (ADT)** describes a data type in terms of its values and permitted operations, without requiring a particular internal implementation.

In simple words:

> An ADT describes WHAT a structure does, while an implementation describes HOW it does it.

### Example: Stack ADT

A stack ADT defines operations such as:

```text
push(x)
pop()
top()
isEmpty()
```

However, it does not require the stack to be implemented using an array.

It could be implemented using:

- An array.
- A linked list.
- Another suitable internal representation.

### Visual understanding

```text
               STACK ADT
                   |
        +----------+----------+
        |          |          |
       PUSH       POP        TOP
        |          |          |
        +----------+----------+
                   |
             IMPLEMENTATION
                   |
          +--------+--------+
          |                 |
         Array          Linked List
```

The external behaviour remains consistent even when the internal implementation changes.

### ADT vs Data Structure

| Abstract Data Type | Concrete Data Structure |
|---|---|
| Defines logical behaviour | Provides an implementation |
| Describes permitted operations | Defines internal representation |
| Independent of implementation details | Depends on implementation |
| Example: Stack ADT | Example: Array-based stack |

### 💡 Real-world analogy

Think about a television remote.

You know that pressing the volume-up button increases the volume.

You don't need to understand its internal circuitry to use that operation.

Similarly, a user of a stack does not need to know whether the stack internally uses an array or linked list.

This separation between interface and implementation is fundamental to software engineering.

---

# ⚡ 11. Common Operations on Data Structures

Different data structures support different operations.

Understanding these operations is necessary before studying their implementation and complexity.

| Operation | Meaning | Example |
|---|---|---|
| Traversal | Visit elements systematically | Print all array elements |
| Insertion | Add an element | Insert a value into a list |
| Deletion | Remove an element | Remove an item from a queue |
| Searching | Locate an element | Find a student by ID |
| Sorting | Arrange elements in an order | Sort marks in ascending order |
| Access | Retrieve an element | Read `arr[3]` |
| Updating | Modify an existing element | Change a student's marks |
| Merging | Combine data structures | Merge two sorted arrays |

### Example: Array Operations

```cpp
#include <iostream>
using namespace std;

int main() {
    int arr[5] = {10, 20, 30, 40, 50};

    // Traversal
    for (int i = 0; i < 5; i++) {
        cout << arr[i] << " ";
    }

    // Access
    cout << "\nElement at index 2: " << arr[2];

    // Update
    arr[2] = 99;

    cout << "\nUpdated element: " << arr[2];

    return 0;
}
```

Output:

```text
10 20 30 40 50
Element at index 2: 30
Updated element: 99
```

Notice that the same data structure supports several different operations.

Their efficiency, however, may differ.

We'll investigate that properly in the Complexity Analysis module.

---

# 🔬 12. How Data Structures and Algorithms Work Inside a Program

Let's understand how a typical program processes data.

Suppose you're developing a student-record application.

The application receives student information and needs to identify the student with the highest marks.

A simplified execution process looks like this:

```text
           USER INPUT
               |
               v
       READ STUDENT DATA
               |
               v
       STORE STUDENT RECORDS
               |
               v
       SELECT DATA STRUCTURE
               |
               v
       APPLY ALGORITHM
               |
               v
       FIND HIGHEST MARKS
               |
               v
       DISPLAY RESULT
```

The program performs several distinct responsibilities:

1. **Input:** Receives information.
2. **Representation:** Converts information into program-compatible values.
3. **Storage:** Organises values in memory.
4. **Processing:** Executes algorithms on stored data.
5. **Output:** Presents the result.

### Example implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {
    vector<int> marks = {75, 88, 92, 67, 95};

    int highest = marks[0];

    for (int mark : marks) {
        if (mark > highest) {
            highest = mark;
        }
    }

    cout << "Highest marks: " << highest;

    return 0;
}
```

Output:

```text
Highest marks: 95
```

Here:

- `vector<int>` represents the data structure.
- The loop and comparison represent the algorithm.
- The program combines both to solve the problem.

### 🧠 Engineering observation

The algorithm is a linear scan through the collection.

If there are `n` elements, the algorithm examines each element once.

Its time complexity is:

```text
O(n)
```

Don't worry if Big-O notation is not fully clear yet. We'll formally develop it in Module 03.

For now, remember that algorithms can be evaluated according to the resources they consume.

---

# 🌍 13. Real-World Applications of DSA

DSA isn't just an examination subject or a collection of LeetCode problems.

It is deeply integrated into real software systems.

Let's investigate where these concepts actually appear.

| Application | Relevant DSA Concepts | Purpose |
|---|---|---|
| Search engines | Trees, graphs, hashing | Indexing and information retrieval |
| Operating systems | Queues, linked lists, trees | Scheduling and resource management |
| Databases | B-Trees, hashing | Indexing and record retrieval |
| Navigation systems | Graphs, priority queues | Route optimisation |
| Compilers | Trees, stacks, graphs | Parsing and program analysis |
| Social networks | Graphs, hashing | Relationship representation |
| Memory managers | Linked lists, trees | Managing memory blocks |
| Text editors | Arrays, trees, stacks | Editing and undo operations |
| Network systems | Queues, graphs | Packet processing and routing |
| Recommendation systems | Graphs, hashing | Relationship and preference analysis |

## 13.1 DSA in Operating Systems

Operating systems manage multiple processes and system resources.

Examples:

- Queues can represent processes waiting for execution.
- Scheduling algorithms determine which process executes next.
- Trees can represent hierarchical structures.
- Linked lists can manage certain kernel objects and memory structures.

## 13.2 DSA in Databases

Databases must efficiently retrieve and organise large amounts of information.

B-Trees and B+ Trees are widely used in database indexing systems.

Hash-based structures can also support efficient key-based retrieval.

## 13.3 DSA in Android and Linux Engineering

For developers interested in Android, Linux and systems programming, DSA is particularly valuable.

Examples include:

- Graph algorithms for dependency analysis.
- Trees for hierarchical configuration data.
- Hash tables for lookup operations.
- Queues for event processing.
- Linked structures for managing collections of system objects.

Understanding these structures helps developers investigate performance, memory usage and implementation trade-offs.

🔥 This is where theoretical DSA begins connecting with real engineering work.

---

# 🚨 14. Common Beginner Misconceptions

Let's eliminate some misconceptions before they become permanent habits. 😭

| Misconception | Correct Understanding |
|---|---|
| DSA means memorising algorithms | DSA requires reasoning, design and implementation |
| Arrays and linked lists are interchangeable | They have different memory and operational characteristics |
| The fastest-looking code is always efficient | Efficiency must be analysed using appropriate complexity measures |
| Every problem requires an advanced data structure | Simple solutions are often the best starting point |
| A data structure and ADT are identical | An ADT defines behaviour; a data structure implements it |
| Dynamic means unlimited memory | Dynamic structures are still constrained by available resources |
| An algorithm is the same as a program | An algorithm is a solution procedure; a program implements it |
| Big-O always describes exact execution time | Big-O describes an asymptotic upper bound, not an exact runtime |

### 💗 Senior developer advice

Never jump directly to an advanced algorithm because it looks impressive.

First establish a correct solution.

Then analyse its limitations.

Finally, improve it when the problem constraints justify optimisation.

A complicated solution that solves the wrong problem is still a bad solution. 🤡

---

# 🧠 15. How to Approach a DSA Problem

This is one of the most important habits you will develop throughout the programme.

Whenever you encounter an unfamiliar problem, follow this reasoning process.

## Step 1 — Understand the Problem

Identify:

- What is given?
- What is required?
- What are the input constraints?
- What should the output contain?

## Step 2 — Identify the Data

Ask:

- What information needs to be stored?
- Are the values related?
- Is the data sequential or hierarchical?
- Are duplicates allowed?
- Does the input change frequently?

## Step 3 — Develop a Brute-Force Solution

Start with the simplest correct approach.

Do not optimise prematurely.

## Step 4 — Analyse the Approach

Investigate:

- How many operations are performed?
- How much additional memory is required?
- What happens for large inputs?
- Are there repeated operations?

## Step 5 — Select an Appropriate Data Structure

Consider whether an array, linked list, stack, queue, hash table, tree or graph is suitable.

## Step 6 — Optimise the Algorithm

Look for opportunities to reduce:

- Unnecessary operations.
- Repeated calculations.
- Memory consumption.
- Expensive searches.
- Unnecessary data movement.

## Step 7 — Implement and Test

Test:

- Normal inputs.
- Boundary values.
- Empty inputs where permitted.
- Duplicate values.
- Negative values where permitted.
- Invalid inputs according to the problem specification.

## Step 8 — Explain Your Solution

A strong developer should be able to explain:

1. Why the solution works.
2. Why the chosen data structure is appropriate.
3. What the algorithm does.
4. Its time complexity.
5. Its space complexity.
6. Its limitations and alternatives.

---

# 🛠️ 16. Practical C++ Foundation

Before proceeding to more complex structures, understand how C++ represents basic collections.

## 16.1 Array

```cpp
#include <iostream>
using namespace std;

int main() {
    int numbers[5] = {10, 20, 30, 40, 50};

    for (int i = 0; i < 5; i++) {
        cout << numbers[i] << " ";
    }

    return 0;
}
```

## 16.2 Vector

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {
    vector<int> numbers;

    numbers.push_back(10);
    numbers.push_back(20);
    numbers.push_back(30);

    for (int value : numbers) {
        cout << value << " ";
    }

    return 0;
}
```

## 16.3 Stack

```cpp
#include <iostream>
#include <stack>
using namespace std;

int main() {
    stack<int> st;

    st.push(10);
    st.push(20);
    st.push(30);

    cout << st.top() << '\n';

    st.pop();

    cout << st.top() << '\n';

    return 0;
}
```

Output:

```text
30
20
```

## 16.4 Queue

```cpp
#include <iostream>
#include <queue>
using namespace std;

int main() {
    queue<int> q;

    q.push(10);
    q.push(20);
    q.push(30);

    cout << q.front() << '\n';

    q.pop();

    cout << q.front() << '\n';

    return 0;
}
```

Output:

```text
10
20
```

### 🔍 Important implementation note

These examples use the C++ Standard Library.

You should understand how to use these containers, but you must eventually learn how to implement their underlying structures yourself.

For example:

- Implement a stack using an array.
- Implement a stack using a linked list.
- Implement a queue using an array.
- Implement a linked list manually.

Using `std::stack` is useful in production programming, but understanding its implementation is essential for learning DSA.

---

# 🎓 17. AKTU Examination Preparation

This section connects the concepts with university examination expectations.

## 17.1 Important Definitions

Prepare precise definitions of:

1. Data Structure.
2. Algorithm.
3. Primitive Data Structure.
4. Non-Primitive Data Structure.
5. Linear Data Structure.
6. Non-Linear Data Structure.
7. Static Data Structure.
8. Dynamic Data Structure.
9. Abstract Data Type.
10. Algorithmic Correctness.

## 17.2 Important Theory Questions

### Short-answer questions

1. Define a data structure.
2. What is an algorithm?
3. Define linear data structure.
4. Define non-linear data structure.
5. What is an Abstract Data Type?
6. Differentiate between primitive and non-primitive data structures.
7. What is the difference between static and dynamic data structures?
8. State the characteristics of an algorithm.

### Long-answer questions

1. Explain the classification of data structures with a suitable diagram.
2. Differentiate between linear and non-linear data structures with examples.
3. Explain the characteristics of a good algorithm.
4. Explain the relationship between data structures and algorithms.
5. Differentiate between an Abstract Data Type and its implementation.

### Programming questions

1. Write a C++ program to find the maximum of two integers.
2. Write a program to calculate the sum of array elements.
3. Write a program to find the maximum element in an array.
4. Write a program to traverse an array.
5. Write a program to count even and odd elements.

**Examination strategy:** Learn definitions accurately, practise diagrams, understand classifications and write small programs without depending on memorised code.

---

# 🧮 18. GATE and Mathematical Reasoning Connections

This introductory module establishes concepts that will support later GATE preparation.

Relevant foundations include:

- Mathematical representation of algorithms.
- Logical reasoning.
- Problem decomposition.
- Understanding input and output.
- Basic algorithmic correctness.
- Recognising data organisation.
- Understanding computational operations.

The broader GATE-oriented topics of asymptotic analysis, recurrence relations, graph algorithms, trees and algorithm design will be studied in their respective modules.

Do not treat every topic in this introduction as an independently listed GATE syllabus topic. Use this section as foundational preparation.

---

# 💻 19. Industry and Problem-Solving Connections

A professional developer must make decisions based on requirements rather than simply choosing a familiar data structure.

Consider these engineering scenarios.

| Requirement | Possible Choice | Reason |
|---|---|---|
| Fast indexed access | Array / Vector | Constant-time indexed access |
| Last-in-first-out processing | Stack | LIFO behaviour |
| First-in-first-out processing | Queue | FIFO behaviour |
| Key-based lookup | Hash table | Efficient average-case lookup |
| Hierarchical representation | Tree | Parent-child relationships |
| Network relationships | Graph | Arbitrary connections |
| Priority-based processing | Heap / Priority Queue | Efficient access to highest- or lowest-priority element |

These are starting points, not universal rules.

For example, hash tables offer average-case efficient lookup, but they do not automatically maintain sorted order.

Likewise, a vector supports efficient indexed access, but inserting elements near its beginning can require shifting existing elements.

### 🧠 Engineering question

Suppose you're developing a task-management application.

It needs to:

- Store thousands of tasks.
- Retrieve tasks using unique IDs.
- Process tasks according to priority.
- Maintain task dependencies.
- Display tasks in creation order.

Would one data structure be sufficient for every operation?

Probably not.

A practical solution may combine:

- A hash table for task-ID lookup.
- A priority queue for task scheduling.
- A graph for task dependencies.
- A vector or another sequence structure for ordered display.

This is an example of combining data structures to satisfy different requirements.

---

# 🧪 20. Knowledge Check — Test Your Understanding

Before moving forward, answer these questions without looking at the explanations above.

## Level 1 — Conceptual Understanding 🟢

1. What is a data structure?
2. What is an algorithm?
3. Why is data organisation important?
4. What is the difference between data and information?
5. What is an Abstract Data Type?

## Level 2 — Classification 🟡

6. Classify arrays, stacks, queues, trees and graphs.
7. Explain the difference between linear and non-linear data structures.
8. Differentiate between static and dynamic data structures.
9. Why is a linked list considered a linear data structure?
10. Why is a tree considered a non-linear data structure?

## Level 3 — Analytical Thinking 🔵

11. Why is an array suitable for indexed access?
12. Why does a stack follow LIFO?
13. Why does a queue follow FIFO?
14. Can the same ADT have multiple implementations? Explain.
15. Why might a system use multiple data structures simultaneously?

## Level 4 — Engineering Reasoning 🔴

16. You are developing a browser's back-navigation feature. Which data structure would be a reasonable choice, and why?

17. A navigation application needs to represent cities and the roads connecting them. Which data structure would you consider?

18. A system needs to process incoming requests in arrival order. Which structure would be appropriate?

19. A database needs efficient key-based record retrieval. What kind of data structure might help?

20. You have two implementations of the same ADT. How would you decide which implementation is more appropriate for a particular application?

---

# 🏆 21. Module 01 Learning Outcomes

After completing this module, you should be able to:

- [ ] Define data structures and algorithms accurately.
- [ ] Explain the difference between data and information.
- [ ] Describe why data organisation matters.
- [ ] Explain the relationship between data structures and algorithms.
- [ ] Classify primitive and non-primitive structures.
- [ ] Differentiate linear and non-linear structures.
- [ ] Differentiate static and dynamic structures.
- [ ] Explain Abstract Data Types.
- [ ] Identify common operations on data structures.
- [ ] Implement basic C++ examples using arrays, vectors, stacks and queues.
- [ ] Recognise real-world applications of DSA.
- [ ] Select a reasonable starting data structure for simple problems.
- [ ] Explain basic engineering trade-offs.

---

# 🎀 22. Final Engineering Perspective

Let's finish with one important idea.

Data Structures and Algorithms are not about memorising the names of arrays, stacks, queues, trees and graphs.

They are about learning how to think computationally.

Whenever you develop software, you make decisions about:

- How information should be represented.
- How information should be stored.
- How information should be accessed.
- How operations should be performed.
- How resources should be used.
- How your solution should behave as the input grows.

These decisions influence the performance, reliability and maintainability of software.

Your goal is not simply to become someone who can solve familiar coding questions.

Your goal is to become an engineer who can investigate an unfamiliar problem, reason about its requirements, select an appropriate approach, implement a correct solution and justify the engineering decisions behind it.

And that journey starts here. 🥹💗

**Remember:**

> Don't memorise the solution. Understand the problem, derive the solution and prove to yourself why it works.

🚀 **Next document:** `mathematical-foundations.md`

We'll establish the mathematical reasoning needed to analyse algorithms, understand computational growth and eventually derive complexity rather than memorising it.
