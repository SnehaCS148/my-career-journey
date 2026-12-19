# 🚀 Chapter 39 — C++ Problem-Solving & Data Structure Implementation Laboratory

> **Engineering mindset:** A good programmer does not immediately start writing code. First, they understand the problem, identify constraints, design an algorithm, select appropriate data structures and then implement and test the solution. 🧠

---

# 🎯 1. Chapter Mission

This chapter connects C++ programming fundamentals with practical algorithmic problem-solving.

We will learn how to translate a problem statement into a working implementation.

### Learning Outcomes

By the end of this chapter, you should be able to:

1. Break complex problems into smaller tasks.
2. Understand input, output and constraints.
3. Design algorithms before coding.
4. Perform dry runs.
5. Analyse time and space complexity.
6. Implement arrays and linked lists.
7. Implement stacks and queues.
8. Understand searching algorithms.
9. Implement sorting algorithms.
10. Understand trees and graphs.
11. Compare STL implementations with manual implementations.
12. Test edge cases.
13. Debug algorithmic errors.
14. Build small data-structure-based applications.

### Chapter Roadmap

| Part | Topic |
|---|---|
| A | Problem-solving mindset |
| B | Problem decomposition |
| C | Algorithm design and dry runs |
| D | Complexity analysis |
| E | Arrays |
| F | Linked Lists |
| G | Stacks |
| H | Queues |
| I | Searching Algorithms |
| J | Sorting Algorithms |
| K | Trees and Binary Search Trees |
| L | Graphs |
| M | STL vs Manual Implementation |
| N | Testing and Edge Cases |
| O | Industry Reality Check |
| P | Engineering Laboratory |

---

# 🧩 PART A — THE PROBLEM-SOLVING MINDSET

## 2. What Is Problem-Solving in Programming?

Problem-solving is the process of analysing a problem and developing a logical sequence of steps that produces the required result.

In programming, this generally involves:

1. Understanding the problem.
2. Identifying inputs.
3. Identifying expected outputs.
4. Understanding constraints.
5. Designing an algorithm.
6. Selecting appropriate data structures.
7. Implementing the algorithm.
8. Testing the implementation.
9. Analysing efficiency.

### Example: Find the Largest Number

Problem:

Given three integers, find the largest.

Input:

```text
10 25 15
```

Expected output:

```text
25
```

Before writing code, let's think.

We have three values:

```text
a = 10
b = 25
c = 15
```

We need to determine which one is greatest.

### Algorithm

1. Read three numbers.
2. Assume the first number is the largest.
3. Compare the second number.
4. Compare the third number.
5. Print the largest value.

### C++ Implementation

```cpp
#include <iostream>

int main() {

    int a, b, c;

    std::cin >> a >> b >> c;

    int largest = a;

    if (b > largest) {
        largest = b;
    }

    if (c > largest) {
        largest = c;
    }

    std::cout << largest;

    return 0;
}
```

### Dry Run

| Step | Value of largest | Explanation |
|---|---:|---|
| Initial | 10 | Assume `a` is largest |
| Compare `b` | 25 | 25 > 10 |
| Compare `c` | 25 | 15 is not greater than 25 |
| Final | 25 | Answer |

### Complexity

- Time Complexity: O(1)
- Auxiliary Space Complexity: O(1)

Why O(1)?

The program performs a fixed number of comparisons, regardless of the input size.

### What Did We Learn?

The important part was not the syntax.

The important part was converting a problem statement into a sequence of logical decisions.

That's the foundation of programming. ❤️

---

# 🧠 PART B — PROBLEM DECOMPOSITION

## 3. What Is Problem Decomposition?

Problem decomposition means breaking a complex problem into smaller, manageable subproblems.

Imagine developing a Student Management System.

Instead of thinking about the complete application at once, divide it into modules.

```text
Student Management System
          |
    +-----+------+
    |     |      |
  Add   Search  Delete
    |     |      |
    +-----+------+
          |
     Update Marks
          |
      Save Records
```

Each feature becomes a smaller problem.

### Example: Search for a Student

Suppose we have 1,000 student records.

Requirement:

Find a student using roll number.

Break the task into smaller steps:

1. Receive the roll number.
2. Access student records.
3. Compare stored roll numbers.
4. Identify a matching record.
5. Return the record if found.
6. Report if no record exists.

Now the problem is much easier to implement.

### Engineering Principle

Do not try to solve a large problem in one giant function.

Use smaller functions with clear responsibilities.

Example:

```cpp
void addStudent();

void searchStudent();

void deleteStudent();

void updateStudent();

void displayStudents();
```

Each function represents a distinct operation.

---

# 📝 PART C — ALGORITHM DESIGN

## 4. What Is an Algorithm?

An algorithm is a finite sequence of well-defined steps used to solve a problem.

An algorithm should have:

- Clearly defined inputs.
- Clearly defined outputs.
- Unambiguous steps.
- A finite execution process.
- Correctness for the intended problem.

### Example: Linear Search Algorithm

Problem:

Find a particular number in an array.

Input:

```text
Array = [10, 20, 30, 40, 50]
Target = 30
```

### Algorithm

1. Start from the first element.
2. Compare the current element with the target.
3. If equal, return its index.
4. Otherwise, move to the next element.
5. If all elements are checked, return not found.

### Pseudocode

```text
START

FOR each element in array

    IF element == target

        RETURN index

    END IF

END FOR

RETURN NOT_FOUND

STOP
```

### C++ Implementation

```cpp
#include <iostream>
#include <vector>

int linearSearch(
    const std::vector<int>& values,
    int target
) {

    for (int i = 0; i < static_cast<int>(values.size()); i++) {

        if (values[i] == target) {

            return i;

        }

    }

    return -1;

}

int main() {

    std::vector<int> values = {
        10, 20, 30, 40, 50
    };

    int target = 30;

    int result = linearSearch(values, target);

    std::cout << result;

}
```

Output:

```text
2
```

The index is 2 because array indexing starts at zero.

---

## 5. Dry Run — Why Is It Important?

A dry run means manually tracing an algorithm using sample input.

It helps us understand how variables change during execution.

For example:

```cpp
int numbers[] = {5, 10, 15, 20};

int target = 15;
```

Linear search:

| Iteration | Index | Current Value | Comparison |
|---|---:|---:|---|
| 1 | 0 | 5 | 5 == 15? No |
| 2 | 1 | 10 | 10 == 15? No |
| 3 | 2 | 15 | 15 == 15? Yes |

The algorithm returns index `2`.

### When Should You Dry Run?

- When learning a new algorithm.
- When a loop behaves unexpectedly.
- When recursion becomes confusing.
- When debugging an incorrect output.
- When solving unfamiliar problems.

### Personal Practice Rule ❤️

Before executing your code, predict the output yourself.

Then run the program.

Compare your prediction with the actual result.

This habit gradually improves logical reasoning.

---

# ⏱️ PART D — COMPLEXITY ANALYSIS

## 6. What Is Time Complexity?

Time complexity describes how an algorithm's computational work grows as input size increases.

We commonly express it using Big-O notation.

Important complexities:

| Complexity | Name | Example |
|---|---|---|
| O(1) | Constant | Array element access |
| O(log n) | Logarithmic | Binary search |
| O(n) | Linear | Linear search |
| O(n log n) | Linearithmic | Merge sort |
| O(n²) | Quadratic | Basic bubble sort |
| O(2ⁿ) | Exponential | Some brute-force recursive algorithms |

### Example 1 — O(1)

```cpp
int getFirst(const std::vector<int>& values) {

    return values[0];

}
```

Assuming the vector is non-empty, retrieving its first element takes constant time.

### Example 2 — O(n)

```cpp
for (int value : values) {

    std::cout << value;

}
```

The loop processes every element.

For `n` elements, it performs n iterations.

### Example 3 — O(n²)

```cpp
for (int i = 0; i < n; i++) {

    for (int j = 0; j < n; j++) {

        std::cout << i << " " << j << '\n';

    }

}
```

The inner loop runs n times for every outer iteration.

Total operations:

```text
n × n = n²
```

Time complexity: O(n²).

---

## 7. Understanding Space Complexity

Space complexity describes how memory usage grows with input size.

Consider:

```cpp
int sum(int a, int b) {

    int result = a + b;

    return result;

}
```

The function uses a constant amount of auxiliary memory.

Auxiliary space: O(1).

Now consider:

```cpp
std::vector<int> copyValues(
    const std::vector<int>& values
) {

    std::vector<int> result = values;

    return result;

}
```

The additional vector stores n elements.

Auxiliary space: O(n).

### Important Distinction

Input storage and auxiliary storage are not always counted in the same way.

When analysing an algorithm, clearly state what memory is included.

---

## 8. Complexity Comparison

Imagine two algorithms solve the same problem.

Algorithm A:

O(n)

Algorithm B:

O(n²)

For n = 10:

| Algorithm | Approximate Growth |
|---|---:|
| O(n) | 10 |
| O(n²) | 100 |

For n = 1,000:

| Algorithm | Approximate Growth |
|---|---:|
| O(n) | 1,000 |
| O(n²) | 1,000,000 |

These are simplified operation-growth comparisons, not exact runtime predictions.

### Engineering Takeaway

An algorithm that works perfectly for 10 elements may perform poorly for one million elements.

Always consider input constraints.

---

# 📦 PART E — ARRAYS

## 9. What Is an Array?

An array is a data structure that stores multiple elements of the same type in contiguous memory locations.

Example:

```cpp
int numbers[5] = {
    10, 20, 30, 40, 50
};
```

Memory representation:

```text
Index:    0    1    2    3    4
         +----+----+----+----+----+
Values:  | 10 | 20 | 30 | 40 | 50 |
         +----+----+----+----+----+
```

### Important Properties

- Stores elements of the same type.
- Elements are contiguous.
- Indexing starts at zero.
- Fixed size for built-in arrays.
- Direct indexed access is O(1).

### Accessing an Element

```cpp
std::cout << numbers[2];
```

Output:

```text
30
```

### Updating an Element

```cpp
numbers[2] = 100;
```

The array becomes:

```text
10 20 100 40 50
```

### Array Traversal

```cpp
for (int i = 0; i < 5; i++) {

    std::cout << numbers[i] << '\n';

}
```

### Complexity

| Operation | Complexity |
|---|---|
| Access by index | O(1) |
| Update by index | O(1) |
| Search unsorted array | O(n) |
| Insert at beginning | O(n) |
| Delete from beginning | O(n) |

Insertion and deletion require shifting elements when maintaining a packed sequence.

---

## 10. Dynamic Arrays Using `std::vector`

Built-in arrays have fixed size.

C++ provides `std::vector` for dynamic-size arrays.

```cpp
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers;

    numbers.push_back(10);

    numbers.push_back(20);

    numbers.push_back(30);

    for (int value : numbers) {

        std::cout << value << ' ';

    }

}
```

Output:

```text
10 20 30
```

### Important Operations

| Operation | Purpose |
|---|---|
| `push_back()` | Add at end |
| `pop_back()` | Remove last element |
| `size()` | Number of elements |
| `capacity()` | Allocated element capacity |
| `at()` | Bounds-checked access |
| `clear()` | Remove all elements |
| `reserve()` | Request capacity |
| `resize()` | Change size |

### Complexity

| Operation | Complexity |
|---|---|
| Random access | O(1) |
| `push_back()` | Amortized O(1) |
| Insert at beginning | O(n) |
| Search | O(n) |
| Remove last | O(1) |

### Practical Problem: Student Marks

```cpp
#include <iostream>
#include <vector>

int main() {

    std::vector<int> marks = {
        80, 75, 90, 85, 95
    };

    int total = 0;

    for (int mark : marks) {

        total += mark;

    }

    double average =
        static_cast<double>(total) / marks.size();

    std::cout << "Average: " << average;

}
```

Output:

```text
Average: 85
```

---

# 🔗 PART F — LINKED LISTS

## 11. What Is a Linked List?

A linked list is a linear data structure consisting of nodes.

Each node stores data and a link to another node.

Unlike arrays, linked-list nodes do not need to occupy contiguous memory.

### Singly Linked List

```text
+------+-----+     +------+-----+     +------+------+
|  10  |  o------->|  20  |  o------->|  30  | NULL |
+------+-----+     +------+-----+     +------+------+
```

Each node contains:

1. Data.
2. Pointer to the next node.

### Node Structure

```cpp
struct Node {

    int data;

    Node* next;

};
```

### Creating a Node

```cpp
Node* first = new Node;

first->data = 10;

first->next = nullptr;
```

### Building a Small Linked List

```cpp
#include <iostream>

struct Node {

    int data;

    Node* next;

};

int main() {

    Node* first = new Node{10, nullptr};

    Node* second = new Node{20, nullptr};

    Node* third = new Node{30, nullptr};

    first->next = second;

    second->next = third;

    Node* current = first;

    while (current != nullptr) {

        std::cout << current->data << ' ';

        current = current->next;

    }

    delete third;

    delete second;

    delete first;

}
```

Output:

```text
10 20 30
```

### Understanding Traversal

Initially:

```cpp
current = first;
```

Current points to node containing 10.

Then:

```cpp
current = current->next;
```

Current moves to the next node.

The process continues until `current` becomes `nullptr`.

### Complexity

| Operation | Complexity |
|---|---|
| Access by position | O(n) |
| Search | O(n) |
| Insert at beginning | O(1) |
| Delete at beginning | O(1) |
| Insert after known node | O(1) |
| Delete after known predecessor | O(1) |

### Important Engineering Consideration

Linked lists have pointer overhead and typically poorer cache locality than vectors.

An O(1) insertion does not automatically mean a linked list is faster in real applications.

---

## 12. Implementing a Singly Linked List

Let's create a reusable linked-list class.

```cpp
#include <iostream>

class LinkedList {

private:

    struct Node {

        int data;

        Node* next;

        Node(int value)
            : data(value), next(nullptr) {}

    };

    Node* head = nullptr;

public:

    void insertFront(int value) {

        Node* node = new Node(value);

        node->next = head;

        head = node;

    }

    void display() const {

        Node* current = head;

        while (current != nullptr) {

            std::cout << current->data << " -> ";

            current = current->next;

        }

        std::cout << "NULL\n";

    }

    ~LinkedList() {

        Node* current = head;

        while (current != nullptr) {

            Node* next = current->next;

            delete current;

            current = next;

        }

    }

    LinkedList(const LinkedList&) = delete;

    LinkedList& operator=(const LinkedList&) = delete;

};

int main() {

    LinkedList list;

    list.insertFront(30);

    list.insertFront(20);

    list.insertFront(10);

    list.display();

}
```

Output:

```text
10 -> 20 -> 30 -> NULL
```

### Why Delete Copy Operations?

The class owns dynamically allocated nodes.

A default shallow copy would copy only the head pointer, creating two objects that appear to own the same nodes.

Deleting copy operations prevents accidental double ownership.

A production-quality container would also consider move operations and additional functionality.

---

# 📚 PART G — STACKS

## 13. What Is a Stack?

A stack is a linear data structure that follows LIFO.

LIFO means:

**Last In, First Out.**

Imagine a stack of plates.

The last plate placed on top is the first plate removed.

### Stack Representation

```text
       TOP
        |
      +----+
      | 30 |
      +----+
      | 20 |
      +----+
      | 10 |
      +----+
```

### Basic Operations

| Operation | Meaning |
|---|---|
| Push | Insert an element |
| Pop | Remove top element |
| Top/Peek | Access top element |
| Empty | Check whether stack is empty |

### C++ STL Implementation

```cpp
#include <iostream>
#include <stack>

int main() {

    std::stack<int> values;

    values.push(10);

    values.push(20);

    values.push(30);

    std::cout << values.top() << '\n';

    values.pop();

    std::cout << values.top();

}
```

Output:

```text
30
20
```

### Complexity

| Operation | Complexity |
|---|---|
| Push | O(1) amortized for vector-backed stack |
| Pop | O(1) |
| Top | O(1) |
| Empty | O(1) |

### Practical Applications

- Function call management.
- Undo operations.
- Expression evaluation.
- Parentheses matching.
- Backtracking.
- Depth-first search.

### Mini Problem: Balanced Parentheses

Input:

```text
((A+B)*C)
```

The parentheses are balanced.

Input:

```text
((A+B)
```

The parentheses are not balanced.

### C++ Implementation

```cpp
#include <iostream>
#include <stack>
#include <string>

bool isBalanced(const std::string& expression) {

    std::stack<char> values;

    for (char ch : expression) {

        if (ch == '(') {

            values.push(ch);

        }

        else if (ch == ')') {

            if (values.empty()) {

                return false;

            }

            values.pop();

        }

    }

    return values.empty();

}

int main() {

    std::string expression = "((A+B)*C)";

    if (isBalanced(expression)) {

        std::cout << "Balanced";

    } else {

        std::cout << "Not Balanced";

    }

}
```

Output:

```text
Balanced
```

This version checks parentheses only, not every possible bracket type.

---

# 🚶 PART H — QUEUES

## 14. What Is a Queue?

A queue is a linear data structure following FIFO.

FIFO means:

**First In, First Out.**

Imagine people standing in a ticket queue.

The person who arrives first is generally served first.

### Queue Representation

```text
FRONT                         REAR
  |                              |
  v                              v
+----+----+----+----+
| 10 | 20 | 30 | 40 |
+----+----+----+----+
```

### Basic Operations

| Operation | Meaning |
|---|---|
| Enqueue | Insert an element |
| Dequeue | Remove front element |
| Front | Access first element |
| Back | Access last element |

### C++ STL Implementation

```cpp
#include <iostream>
#include <queue>

int main() {

    std::queue<int> values;

    values.push(10);

    values.push(20);

    values.push(30);

    std::cout << values.front() << '\n';

    values.pop();

    std::cout << values.front();

}
```

Output:

```text
10
20
```

### Complexity

For the standard `std::queue` interface:

| Operation | Complexity |
|---|---|
| Push | O(1) |
| Pop | O(1) |
| Front | O(1) |
| Back | O(1) |

### Practical Applications

- Task scheduling.
- Request processing.
- Breadth-first search.
- Message queues.
- Print queues.
- Network packet buffering.

---

# 🔎 PART I — SEARCHING ALGORITHMS

## 15. What Is Searching?

Searching is the process of locating a particular element in a collection.

Two fundamental algorithms:

1. Linear Search.
2. Binary Search.

### Linear Search

Linear search checks elements one by one.

Example:

```text
Array = [10, 20, 30, 40, 50]
Target = 40
```

Dry run:

| Index | Value | Result |
|---|---:|---|
| 0 | 10 | Not found |
| 1 | 20 | Not found |
| 2 | 30 | Not found |
| 3 | 40 | Found |

Time complexity:

- Best: O(1)
- Average: O(n)
- Worst: O(n)

### Binary Search

Binary search repeatedly divides a sorted search range into two parts.

Important condition:

**The input range must be sorted according to the ordering used by the search.**

Example:

```text
Array = [10, 20, 30, 40, 50, 60, 70]
Target = 60
```

Initial range:

```text
10 20 30 40 50 60 70
         ^
        mid
```

Middle value = 40.

Since 60 > 40, search the right half.

```text
50 60 70
   ^
  mid
```

Middle value = 60.

Target found.

### C++ Implementation

```cpp
#include <iostream>
#include <vector>

int binarySearch(
    const std::vector<int>& values,
    int target
) {

    int left = 0;

    int right = static_cast<int>(values.size()) - 1;

    while (left <= right) {

        int mid = left + (right - left) / 2;

        if (values[mid] == target) {

            return mid;

        }

        if (values[mid] < target) {

            left = mid + 1;

        } else {

            right = mid - 1;

        }

    }

    return -1;

}

int main() {

    std::vector<int> values = {
        10, 20, 30, 40, 50, 60, 70
    };

    std::cout << binarySearch(values, 60);

}
```

Output:

```text
5
```

### Complexity

| Case | Complexity |
|---|---|
| Best | O(1) |
| Average | O(log n) |
| Worst | O(log n) |

Auxiliary space for this iterative implementation: O(1).

### Why Is Binary Search Faster?

Each iteration removes approximately half of the remaining search range.

For 1,000,000 elements, binary search requires roughly 20 comparisons in the worst-case order of growth.

This is dramatically smaller than scanning one million elements linearly.

---

# 🔃 PART J — SORTING ALGORITHMS

## 16. What Is Sorting?

Sorting arranges elements according to a specified ordering.

Example:

Before sorting:

```text
40 10 50 20 30
```

After ascending sorting:

```text
10 20 30 40 50
```

Sorting is useful in:

- Searching.
- Ranking systems.
- Reports.
- Data analysis.
- Scheduling.
- Database operations.

---

## 17. Bubble Sort

Bubble sort repeatedly compares adjacent elements and swaps them if they are in the wrong order.

### Example

Initial:

```text
5 3 4 1
```

First pass:

```text
3 5 4 1
3 4 5 1
3 4 1 5
```

Second pass:

```text
3 4 1 5
3 1 4 5
```

Third pass:

```text
1 3 4 5
```

Sorted!

### Implementation

```cpp
#include <iostream>
#include <vector>

void bubbleSort(std::vector<int>& values) {

    int n = static_cast<int>(values.size());

    for (int i = 0; i < n - 1; i++) {

        bool swapped = false;

        for (int j = 0; j < n - i - 1; j++) {

            if (values[j] > values[j + 1]) {

                std::swap(values[j], values[j + 1]);

                swapped = true;

            }

        }

        if (!swapped) {

            break;

        }

    }

}

int main() {

    std::vector<int> values = {
        5, 3, 4, 1
    };

    bubbleSort(values);

    for (int value : values) {

        std::cout << value << ' ';

    }

}
```

Output:

```text
1 3 4 5
```

### Complexity

| Case | Complexity |
|---|---|
| Best | O(n) with early-exit optimisation |
| Average | O(n²) |
| Worst | O(n²) |
| Auxiliary Space | O(1) |

---

## 18. Selection Sort

Selection sort repeatedly finds the smallest element from the unsorted portion and places it at the beginning.

### Implementation

```cpp
#include <iostream>
#include <vector>

void selectionSort(std::vector<int>& values) {

    int n = static_cast<int>(values.size());

    for (int i = 0; i < n - 1; i++) {

        int minIndex = i;

        for (int j = i + 1; j < n; j++) {

            if (values[j] < values[minIndex]) {

                minIndex = j;

            }

        }

        std::swap(values[i], values[minIndex]);

    }

}

int main() {

    std::vector<int> values = {
        64, 25, 12, 22, 11
    };

    selectionSort(values);

    for (int value : values) {

        std::cout << value << ' ';

    }

}
```

Output:

```text
11 12 22 25 64
```

### Complexity

- Best: O(n²)
- Average: O(n²)
- Worst: O(n²)
- Auxiliary Space: O(1)

Selection sort performs relatively few swaps, but it still performs quadratic comparisons.

---

## 19. Insertion Sort

Insertion sort builds a sorted portion one element at a time.

Imagine arranging playing cards in your hand.

You take one card and insert it into its correct position among already sorted cards.

### Implementation

```cpp
#include <iostream>
#include <vector>

void insertionSort(std::vector<int>& values) {

    int n = static_cast<int>(values.size());

    for (int i = 1; i < n; i++) {

        int key = values[i];

        int j = i - 1;

        while (j >= 0 && values[j] > key) {

            values[j + 1] = values[j];

            j--;

        }

        values[j + 1] = key;

    }

}

int main() {

    std::vector<int> values = {
        5, 2, 4, 1, 3
    };

    insertionSort(values);

    for (int value : values) {

        std::cout << value << ' ';

    }

}
```

Output:

```text
1 2 3 4 5
```

### Complexity

| Case | Complexity |
|---|---|
| Best | O(n) |
| Average | O(n²) |
| Worst | O(n²) |
| Auxiliary Space | O(1) |

Insertion sort performs well on small or nearly sorted inputs.

---

## 20. Merge Sort

Merge sort follows the divide-and-conquer strategy.

It divides the input into smaller parts, sorts those parts and merges them.

### Concept

```text
       [8 3 5 1]
             |
          Divide
             |
       +-----+-----+
       |           |
     [8 3]       [5 1]
       |           |
     [8][3]      [5][1]
       |           |
      [3 8]       [1 5]
       |           |
       +-----+-----+
             |
           Merge
             |
        [1 3 5 8]
```

### Implementation

```cpp
#include <iostream>
#include <vector>

void merge(
    std::vector<int>& values,
    int left,
    int mid,
    int right
) {

    std::vector<int> temp;

    int i = left;

    int j = mid + 1;

    while (i <= mid && j <= right) {

        if (values[i] <= values[j]) {

            temp.push_back(values[i++]);

        } else {

            temp.push_back(values[j++]);

        }

    }

    while (i <= mid) {

        temp.push_back(values[i++]);

    }

    while (j <= right) {

        temp.push_back(values[j++]);

    }

    for (int k = 0; k < static_cast<int>(temp.size()); k++) {

        values[left + k] = temp[k];

    }

}

void mergeSort(
    std::vector<int>& values,
    int left,
    int right
) {

    if (left >= right) {

        return;

    }

    int mid = left + (right - left) / 2;

    mergeSort(values, left, mid);

    mergeSort(values, mid + 1, right);

    merge(values, left, mid, right);

}

int main() {

    std::vector<int> values = {
        8, 3, 5, 1, 9, 2
    };

    mergeSort(
        values,
        0,
        static_cast<int>(values.size()) - 1
    );

    for (int value : values) {

        std::cout << value << ' ';

    }

}
```

Output:

```text
1 2 3 5 8 9
```

### Complexity

- Best: O(n log n)
- Average: O(n log n)
- Worst: O(n log n)
- Auxiliary Space: O(n) for this implementation.

---

## 21. Quick Sort

Quick sort also uses divide and conquer.

It chooses a pivot and partitions elements into groups according to their relationship with the pivot.

### Concept

```text
       [7 2 9 4 1]
              |
          Choose Pivot
              |
             [4]
              |
       +------+------+
       |             |
   Smaller         Larger
    [2 1]           [7 9]
       |             |
      Sort          Sort
       |             |
     [1 2]          [7 9]
       |             |
       +------+------+
              |
        [1 2 4 7 9]
```

### Complexity

| Case | Complexity |
|---|---|
| Best | O(n log n) |
| Average | O(n log n) |
| Worst | O(n²) |

Auxiliary stack space depends on partition balance and implementation.

### Important Observation

Quick sort is often efficient in practice, but its worst-case complexity is quadratic.

Pivot selection and partition strategy matter.

---

## 22. Heap Sort

Heap sort uses a binary heap data structure.

A max heap maintains the property:

```text
Parent >= Children
```

The largest element is stored at the root.

### Basic Process

1. Build a max heap.
2. Swap the root with the final element.
3. Reduce the heap size.
4. Restore the heap property.
5. Repeat.

### Complexity

- Best: O(n log n)
- Average: O(n log n)
- Worst: O(n log n)
- Auxiliary Space: O(1) for an in-place array implementation.

### Why Learn Multiple Sorting Algorithms?

Because different algorithms have different trade-offs.

| Algorithm | Average Time | Auxiliary Space |
|---|---:|---:|
| Bubble Sort | O(n²) | O(1) |
| Selection Sort | O(n²) | O(1) |
| Insertion Sort | O(n²) | O(1) |
| Merge Sort | O(n log n) | O(n) |
| Quick Sort | O(n log n) | Depends on recursion |
| Heap Sort | O(n log n) | O(1) for standard in-place implementation |

For everyday C++ application development, prefer tested standard-library algorithms unless there is a specific reason to implement your own.

---

# 🌳 PART K — TREES

## 23. What Is a Tree?

A tree is a hierarchical, non-linear data structure consisting of nodes connected through edges.

Unlike arrays and linked lists, trees represent hierarchical relationships.

### Basic Tree Structure

```text
              10
             /  \
            5    20
           / \     \
          2   7     30
```

### Important Terminology

| Term | Meaning |
|---|---|
| Root | Topmost node |
| Parent | Node having children |
| Child | Node connected below a parent |
| Leaf | Node with no children |
| Edge | Connection between nodes |
| Subtree | Tree formed by a node and descendants |
| Height | Length of longest downward path under a chosen convention |

### Binary Tree

A binary tree is a tree in which each node has at most two children.

These children are commonly called:

- Left child.
- Right child.

---

## 24. Binary Tree Node in C++

```cpp
struct Node {

    int data;

    Node* left;

    Node* right;

};
```

Create a node:

```cpp
Node* root = new Node{
    10,
    nullptr,
    nullptr
};
```

Add children:

```cpp
root->left = new Node{
    5,
    nullptr,
    nullptr
};

root->right = new Node{
    20,
    nullptr,
    nullptr
};
```

### Result

```text
       10
      /  \
     5    20
```

---

## 25. Tree Traversal

Traversal means visiting nodes according to a specified order.

Three important depth-first traversals:

### Inorder

```text
Left → Root → Right
```

### Preorder

```text
Root → Left → Right
```

### Postorder

```text
Left → Right → Root
```

### Implementation

```cpp
#include <iostream>

struct Node {

    int data;

    Node* left;

    Node* right;

};

void inorder(Node* root) {

    if (root == nullptr) {

        return;

    }

    inorder(root->left);

    std::cout << root->data << ' ';

    inorder(root->right);

}

void preorder(Node* root) {

    if (root == nullptr) {

        return;

    }

    std::cout << root->data << ' ';

    preorder(root->left);

    preorder(root->right);

}

void postorder(Node* root) {

    if (root == nullptr) {

        return;

    }

    postorder(root->left);

    postorder(root->right);

    std::cout << root->data << ' ';

}
```

For the tree:

```text
       10
      /  \
     5    20
```

Expected traversals:

| Traversal | Output |
|---|---|
| Inorder | 5 10 20 |
| Preorder | 10 5 20 |
| Postorder | 5 20 10 |

### Complexity

Each traversal visits every node once.

Time complexity: O(n).

Auxiliary recursion space: O(h), where h is tree height.

---

## 26. Binary Search Tree

A Binary Search Tree, or BST, is a binary tree following an ordering property.

For a typical unique-key BST:

- Values in the left subtree are smaller than the node.
- Values in the right subtree are greater than the node.

### Example

```text
          50
         /  \
        30   70
       / \   / \
      20 40 60 80
```

### Searching in a BST

Suppose we search for 60.

1. Start at 50.
2. 60 > 50, move right.
3. Reach 70.
4. 60 < 70, move left.
5. Reach 60.
6. Target found.

### Complexity

| Case | Search |
|---|---|
| Balanced BST | O(log n) |
| Worst-case skewed BST | O(n) |

A normal BST does not guarantee balance.

Self-balancing trees such as AVL trees and Red-Black trees help control height.

---

# 🕸️ PART L — GRAPHS

## 27. What Is a Graph?

A graph is a non-linear data structure consisting of vertices and edges.

It represents relationships between entities.

### Example

Imagine a social network.

- Users are vertices.
- Connections are edges.

```text
        A
       / \
      B   C
      |   |
      D---E
```

### Important Terminology

| Term | Meaning |
|---|---|
| Vertex | Node in a graph |
| Edge | Connection between vertices |
| Directed Graph | Edges have direction |
| Undirected Graph | Edges have no direction |
| Weighted Graph | Edges contain weights |
| Degree | Number of incident edges in an undirected graph |
| Path | Sequence of connected vertices |
| Cycle | Path that returns to its starting vertex |

---

## 28. Graph Representation

Two common representations:

1. Adjacency Matrix.
2. Adjacency List.

### Adjacency Matrix

A two-dimensional matrix stores whether two vertices are connected.

Example:

```text
Graph:

A ---- B
|      |
C ---- D
```

Matrix representation:

```text
    A B C D

A   0 1 1 0
B   1 0 0 1
C   1 0 0 1
D   0 1 1 0
```

Space complexity: O(V²).

### Adjacency List

Each vertex stores its neighbouring vertices.

```text
A → B → C
B → A → D
C → A → D
D → B → C
```

Space complexity: O(V + E).

### Comparison

| Feature | Adjacency Matrix | Adjacency List |
|---|---|---|
| Storage | O(V²) | O(V + E) |
| Edge lookup | O(1) | O(degree) typically |
| Sparse graphs | Often wasteful | Often efficient |
| Dense graphs | Often suitable | Can require many edge entries |

---

## 29. Graph Traversal: BFS and DFS

Two fundamental graph traversal algorithms are:

- Breadth-First Search.
- Depth-First Search.

### Breadth-First Search

BFS explores neighbours level by level.

It commonly uses a queue.

### Depth-First Search

DFS explores a path deeply before backtracking.

It commonly uses recursion or a stack.

### BFS Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>

void bfs(
    const std::vector<std::vector<int>>& graph,
    int start
) {

    std::vector<bool> visited(graph.size(), false);

    std::queue<int> pending;

    visited[start] = true;

    pending.push(start);

    while (!pending.empty()) {

        int current = pending.front();

        pending.pop();

        std::cout << current << ' ';

        for (int neighbour : graph[current]) {

            if (!visited[neighbour]) {

                visited[neighbour] = true;

                pending.push(neighbour);

            }

        }

    }

}
```

This implementation assumes that `start` is a valid vertex index.

### DFS Implementation

```cpp
#include <iostream>
#include <vector>

void dfs(
    const std::vector<std::vector<int>>& graph,
    int current,
    std::vector<bool>& visited
) {

    visited[current] = true;

    std::cout << current << ' ';

    for (int neighbour : graph[current]) {

        if (!visited[neighbour]) {

            dfs(graph, neighbour, visited);

        }

    }

}
```

### Complexity

For an adjacency-list representation:

- BFS: O(V + E)
- DFS: O(V + E)

These bounds assume the graph is traversed using the standard adjacency-list approach.

---

# 🧰 PART M — STL VS MANUAL IMPLEMENTATION

## 30. Why Does STL Matter?

C++ provides the Standard Template Library, which contains reusable data structures and algorithms.

Examples:

```cpp
std::vector<int>
std::stack<int>
std::queue<int>
std::map<int, int>
std::unordered_map<int, int>
```

You can also implement data structures manually.

### Why Learn Manual Implementation?

Because it helps you understand:

- Memory layout.
- Pointer relationships.
- Algorithm behaviour.
- Complexity.
- Ownership.
- Edge cases.

### Why Use STL?

Because standard containers are well-tested, reusable and designed for general-purpose use.

### Comparison

| Requirement | Manual Implementation | STL |
|---|---|---|
| Learning internals | Excellent | Limited visibility |
| Development speed | Slower | Faster |
| Memory management | Your responsibility | Usually managed automatically |
| Testing responsibility | Your responsibility | Standard library implementation |
| Production suitability | Depends on quality | Usually preferred |
| Custom behaviour | More control | Depends on available abstraction |

### Engineering Rule

Implement a data structure manually when learning or when custom requirements justify it.

Prefer STL in ordinary application code unless you have a specific reason to do otherwise.

---

# 🧪 PART N — TESTING AND EDGE CASES

## 31. What Are Edge Cases?

An edge case is an input or situation near the boundary of the problem's valid operating conditions.

Consider a function that searches an array.

Possible cases:

| Case | Input |
|---|---|
| Empty array | `[]` |
| Single element | `[10]` |
| Target exists | `[10, 20, 30]`, target 20 |
| Target missing | `[10, 20, 30]`, target 50 |
| Duplicate values | `[10, 20, 20, 30]` |
| Target at beginning | `[10, 20, 30]`, target 10 |
| Target at end | `[10, 20, 30]`, target 30 |

### Why Are Edge Cases Important?

A program may work correctly for normal inputs but fail on boundaries.

For example:

```cpp
int middle = (left + right) / 2;
```

This can overflow for sufficiently large integer indices.

A safer expression is:

```cpp
int middle = left + (right - left) / 2;
```

### Testing Strategy

For every algorithm, test:

1. Normal input.
2. Minimum input.
3. Maximum input.
4. Empty input where allowed.
5. Duplicate values.
6. Invalid input.
7. Boundary positions.

---

## 32. Testing a Function

Consider:

```cpp
int linearSearch(
    const std::vector<int>& values,
    int target
) {

    for (int i = 0; i < static_cast<int>(values.size()); i++) {

        if (values[i] == target) {

            return i;

        }

    }

    return -1;

}
```

A simple test:

```cpp
#include <cassert>
#include <vector>

int main() {

    std::vector<int> values = {
        10, 20, 30
    };

    assert(linearSearch(values, 10) == 0);

    assert(linearSearch(values, 20) == 1);

    assert(linearSearch(values, 50) == -1);

    std::vector<int> empty;

    assert(linearSearch(empty, 10) == -1);

}
```

This assumes the `linearSearch()` function is declared and defined appropriately.

### Important Note

Assertions are useful during development, but they can be disabled in builds that define `NDEBUG`.

For larger projects, use a proper testing framework and ensure tests remain active in the intended test configuration.

---

# 🏢 PART O — INDUSTRY REALITY CHECK

## 33. Hypothetical Scenario: Device Process Monitoring System

Imagine a hypothetical Linux-based device management application.

The application monitors running device processes and stores their status.

Requirements:

- Add process records.
- Search by process ID.
- Update process status.
- Remove completed processes.
- Display active processes.
- Process thousands of records.

### Initial Implementation

A developer uses a vector and performs linear search for every request.

```cpp
for (const auto& process : processes) {

    if (process.id == targetId) {

        // Process found

    }

}
```

For n records, searching takes O(n).

### Observed Problem

As the number of records grows, repeated searching becomes expensive.

### Root Cause

The selected data structure does not provide the lookup performance required by the workload.

### Solution Design

Consider using:

```cpp
std::unordered_map<int, Process>
```

where:

- Key = Process ID.
- Value = Process information.

Example:

```cpp
#include <unordered_map>
#include <string>

struct Process {

    int id;

    std::string name;

    bool active;

};

int main() {

    std::unordered_map<int, Process> processes;

    processes.emplace(
        101,
        Process{101, "SystemService", true}
    );

    processes.emplace(
        102,
        Process{102, "DeviceMonitor", true}
    );

    auto it = processes.find(102);

    if (it != processes.end()) {

        it->second.active = false;

    }

}
```

### Performance Consideration

`unordered_map` offers average O(1) lookup under suitable hashing conditions.

Its worst-case lookup complexity is O(n).

If ordered traversal is required, `std::map` may be more appropriate, with O(log n) lookup and sorted key order.

### Testing Strategy

Test:

- Duplicate IDs.
- Missing IDs.
- Large record counts.
- Hash collisions.
- Repeated insertion and deletion.
- Memory usage.
- Concurrent access requirements.

### Trade-offs

An unordered map provides efficient average lookup but introduces:

- Hashing overhead.
- Bucket memory overhead.
- Unspecified iteration order.
- Worst-case linear lookup.

A vector may still be faster for small collections because of contiguous storage and cache locality.

### Engineering Takeaway

The fastest-looking complexity is not always the best engineering choice.

Choose data structures based on actual requirements, access patterns and measured performance.

---

# 🧠 PART P — PROBLEM-SOLVING FRAMEWORK

## 34. The 7-Step Problem-Solving Method

Whenever you receive a new coding problem, follow this process.

### Step 1 — Understand

Read the problem carefully.

Ask:

- What is required?
- What are the inputs?
- What is the output?
- What constraints exist?

### Step 2 — Identify the Pattern

Is the problem related to:

- Searching?
- Sorting?
- Two pointers?
- Stack?
- Queue?
- Recursion?
- Hashing?
- Trees?
- Graphs?

### Step 3 — Select the Data Structure

Choose the structure based on required operations.

Example:

| Requirement | Possible Structure |
|---|---|
| Fast indexed access | Vector |
| LIFO behaviour | Stack |
| FIFO behaviour | Queue |
| Key-value lookup | Map / Unordered Map |
| Hierarchical data | Tree |
| Network relationships | Graph |

### Step 4 — Design the Algorithm

Write pseudocode before implementing.

### Step 5 — Dry Run

Manually trace a small example.

### Step 6 — Implement

Write clean, modular C++ code.

### Step 7 — Test and Analyse

Check:

- Correctness.
- Edge cases.
- Time complexity.
- Space complexity.
- Memory safety.

### Your New Habit

Don't immediately open the editor when you see a coding problem.

Spend a few minutes understanding the problem first.

That small habit can dramatically improve your problem-solving ability. ❤️

---

# 🏋️ PART Q — HANDS-ON ENGINEERING LABORATORY

## 35. Level 1 — Beginner

These problems build basic logical confidence.

### Problem 1: Find the Maximum

Given an array, find its maximum element.

### Problem 2: Reverse an Array

Input:

```text
10 20 30 40
```

Output:

```text
40 30 20 10
```

### Problem 3: Count Even Numbers

Count how many elements in an array are even.

### Problem 4: Linear Search

Find the index of a target element.

### Problem 5: Sum of Array

Calculate the sum of all elements.

### Problem 6: Check Palindrome

Determine whether a given string reads the same forward and backward.

---

## 36. Level 2 — Intermediate

These problems require more careful algorithm design.

### Problem 7: Binary Search

Implement binary search on a sorted vector.

### Problem 8: Remove Duplicates

Remove duplicate elements from a sorted array.

### Problem 9: Balanced Parentheses

Use a stack to validate parentheses.

### Problem 10: Queue Implementation

Implement a queue using a circular array.

### Problem 11: Merge Two Sorted Arrays

Combine two sorted arrays into one sorted result.

### Problem 12: Linked List Reversal

Reverse a singly linked list.

---

## 37. Level 3 — Engineering Challenge 🔥

### Project 1: Student Record Manager

Features:

- Add students.
- Search students.
- Update marks.
- Delete records.
- Sort by marks.
- Display rankings.

Possible data structures:

```cpp
std::vector<Student>
```

or:

```cpp
std::unordered_map<int, Student>
```

Choose based on the required operations.

### Project 2: Browser Navigation Simulator

Implement browser back and forward navigation.

Use two stacks.

Features:

- Visit a page.
- Go back.
- Go forward.
- Display current page.

### Project 3: Task Scheduler

Implement a basic priority-based task scheduler.

Use:

```cpp
std::priority_queue
```

Features:

- Add tasks.
- Assign priorities.
- Process highest-priority task.
- Display pending tasks.

### Project 4: Network Connectivity Simulator

Represent devices as graph vertices and connections as edges.

Implement:

- BFS.
- DFS.
- Connectivity checking.
- Path exploration.

### Difficulty Assessment

| Level | What It Tests |
|---|---|
| Beginner | Basic logic and loops |
| Intermediate | Data structures and algorithms |
| Engineering | Architecture and complexity |
| Advanced | Correctness, testing and optimisation |

---

# 📝 PART R — AKTU EXAM PREPARATION

## 38. Important Short Questions

1. Define algorithm.
2. What is problem decomposition?
3. Define time complexity.
4. Define space complexity.
5. What is Big-O notation?
6. Define array.
7. What is a linked list?
8. Define stack.
9. What is FIFO?
10. What is LIFO?
11. Define linear search.
12. What is binary search?
13. Define sorting.
14. What is merge sort?
15. What is a binary tree?
16. Define BST.
17. What is graph traversal?
18. Differentiate BFS and DFS.
19. What is an edge case?
20. Why is testing important?

## 39. Important Long Questions

1. Explain problem-solving methodology in programming.
2. Explain time and space complexity with examples.
3. Compare arrays and linked lists.
4. Explain stack implementation in C++.
5. Explain queue implementation in C++.
6. Compare linear and binary search.
7. Explain bubble, selection and insertion sort.
8. Explain merge sort with an example.
9. Explain binary tree traversal.
10. Explain binary search trees.
11. Explain graph representation.
12. Compare BFS and DFS.
13. Explain STL containers and their applications.
14. Discuss the importance of edge-case testing.

## 40. Programming Questions

1. Implement linear search.
2. Implement binary search.
3. Implement bubble sort.
4. Implement selection sort.
5. Implement insertion sort.
6. Implement merge sort.
7. Reverse a linked list.
8. Implement stack using an array.
9. Implement circular queue.
10. Perform inorder traversal of a binary tree.
11. Implement BFS.
12. Implement DFS.

---

# 🎤 PART S — INTERVIEW QUESTIONS

## 41. Test Your Understanding

**Q1. What is an algorithm?**

A finite sequence of well-defined steps used to solve a problem.

**Q2. What is time complexity?**

A description of how an algorithm's computational work grows with input size.

**Q3. What is space complexity?**

A description of how memory usage grows with input size.

**Q4. Why is binary search faster than linear search for large sorted datasets?**

Because binary search repeatedly halves the remaining search interval, giving O(log n) time complexity.

**Q5. Why are linked lists useful?**

They support efficient insertion and deletion when the relevant node position is already known, without shifting other elements.

**Q6. Why can vectors outperform linked lists despite insertion complexity?**

Vectors offer contiguous storage and strong cache locality, which can make traversal and many operations faster in practice.

**Q7. What is the difference between stack and queue?**

Stack follows LIFO; queue follows FIFO.

**Q8. What is the difference between BFS and DFS?**

BFS explores level by level using a queue, while DFS explores deeply using recursion or a stack.

**Q9. What is a BST?**

A binary tree that maintains an ordering property between nodes.

**Q10. Does a normal BST guarantee O(log n) search?**

No. Its worst-case search complexity is O(n) when the tree becomes skewed.

**Q11. Why use a hash map?**

It provides average O(1) key lookup under suitable hashing conditions.

**Q12. Why test edge cases?**

Because many defects appear at input boundaries or unusual conditions.

**Q13. Should we always implement data structures manually?**

No. Manual implementations are useful for learning and specialised requirements. STL is generally preferred for ordinary application development.

---

# 📌 42. Chapter Summary

| Concept | Purpose |
|---|---|
| Problem Decomposition | Break complex problems into smaller tasks |
| Algorithm | Defined steps to solve a problem |
| Dry Run | Manually trace algorithm execution |
| Big-O | Describe growth in computational work |
| Array | Contiguous collection |
| Vector | Dynamic sequence container |
| Linked List | Node-based linear structure |
| Stack | LIFO |
| Queue | FIFO |
| Linear Search | Sequential search |
| Binary Search | Search sorted range by halving |
| Sorting | Arrange elements |
| Merge Sort | Divide and conquer |
| Quick Sort | Pivot-based partitioning |
| Tree | Hierarchical structure |
| BST | Ordered binary tree |
| Graph | Vertices and edges |
| BFS | Breadth-first traversal |
| DFS | Depth-first traversal |
| STL | Reusable C++ library components |
| Edge Case | Boundary or unusual input condition |

### Essential Engineering Principles

- Understand the problem before coding.
- Design the algorithm before implementation.
- Choose data structures according to operations.
- Analyse complexity.
- Dry-run unfamiliar algorithms.
- Test empty and boundary inputs.
- Prefer safe memory management.
- Use STL where appropriate.
- Measure actual performance.
- Debug systematically.

---

# ❤️ 43. Final Engineering Mindset

Yaar, ek baar apni journey observe karo.

Starting mein tum simple C++ programs likh rahe the.

Phir tumne:

- Functions seekhe.
- Pointers aur references samjhe.
- OOP implement kiya.
- Templates aur STL seekha.
- Memory management samjha.
- File handling implement ki.
- Multi-file projects banaye.
- CMake aur debugging seekhi.

Ab hum ek naye level par hain.

Ab tumhe kisi problem ko dekhkar ye questions poochne hain:

1. Is problem ka input kya hai?
2. Expected output kya hai?
3. Kaunsa data structure suitable hai?
4. Kaunsa algorithm use kar sakta hoon?
5. Iska time complexity kya hoga?
6. Kaunse edge cases ho sakte hain?
7. Kya mera solution memory-safe hai?

Jab ye questions naturally mind mein aane lagenge, tumhari problem-solving ability genuinely develop ho rahi hogi. 💪

### Career Connection

This chapter builds foundations for:

- Competitive programming.
- Software engineering interviews.
- Systems programming.
- Android native development.
- Linux software development.
- Performance optimisation.
- Open-source contributions.

### Chapter Completion Checklist

- [ ] Problem decomposition understood.
- [ ] Algorithm design practised.
- [ ] Dry runs performed.
- [ ] Time complexity understood.
- [ ] Space complexity understood.
- [ ] Arrays implemented.
- [ ] Linked lists implemented.
- [ ] Stack practised.
- [ ] Queue practised.
- [ ] Linear search implemented.
- [ ] Binary search implemented.
- [ ] Sorting algorithms practised.
- [ ] Tree traversal practised.
- [ ] BST understood.
- [ ] BFS and DFS practised.
- [ ] STL vs manual implementation understood.
- [ ] Edge-case testing practised.
- [ ] At least one engineering project completed.

---

# ⏭️ NEXT CHAPTER 40 — BEGINNER-TO-INTERMEDIATE C++ ENGINEERING PROJECTS

Ab hum algorithms ko complete applications mein combine karenge.

Next chapter will focus on:

- Project planning.
- Requirements analysis.
- Modular architecture.
- OOP-based application design.
- STL integration.
- File persistence.
- Input validation.
- Error handling.
- Testing.
- Documentation.
- Git and repository organisation.
- Practical project development.

**Chapter 39 taught you how to solve algorithmic problems. Chapter 40 will teach you how to combine those solutions into usable C++ applications.** 🚀
