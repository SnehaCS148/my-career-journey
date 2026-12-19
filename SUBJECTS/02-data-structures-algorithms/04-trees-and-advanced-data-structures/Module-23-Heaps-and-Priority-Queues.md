# Module 23 — Heaps & Priority Queues 🏔️

> **Stage IV — Trees & Advanced Data Structures**  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Learning Level:** Beginner → Intermediate → Advanced  
> **Prerequisites:** Module 20 — Binary Trees & Tree Traversals; Module 21 — Binary Search Trees & Ordered Structures; Module 22 — Balanced Trees, Tries & Range Query Structures.

---

# 🧭 0. Welcome to the World of Priority-Based Data Organisation

Imagine you are standing in a hospital emergency room. 🏥

Five patients arrive:

| Patient | Condition | Priority |
|---|---|---|
| A | Minor injury | 5 |
| B | Critical condition | 1 |
| C | Moderate injury | 3 |
| D | Serious condition | 2 |
| E | Routine checkup | 6 |

Should the hospital treat patients simply in the order they arrive?

Not necessarily.

The patient with the highest urgency should receive attention first.

This is a **priority-based processing problem**.

Now imagine a computer system managing:

- CPU scheduling.
- Background tasks.
- Network packets.
- Emergency notifications.
- Search results.
- Event simulations.

It often needs to quickly identify the element with the highest or lowest priority.

A normal array or linked list can store the elements, but finding the minimum or maximum may require examining many elements.

A Heap is designed to make this operation efficient.

## 🎯 What You Will Learn

By completing this module, you should be able to:

- Understand the concept of a Heap.
- Differentiate a Heap from an ordinary binary tree and BST.
- Understand Min Heap and Max Heap.
- Represent a Heap using arrays.
- Calculate parent and child indices.
- Implement insertion.
- Implement deletion.
- Understand Heapify.
- Build a Heap efficiently.
- Implement Heap Sort.
- Understand Priority Queues.
- Use `priority_queue` in C++20.
- Solve Top-K and Kth-element problems.
- Build a practical priority-based task scheduler.
- Analyse Heap complexity.
- Understand Heap applications in systems engineering.

---

# 🗺️ 1. Module Roadmap

| Chapter | Topic | Learning Objective |
|---|---|---|
| 01 | Introduction to Heaps | Understand why Heaps exist |
| 02 | Complete Binary Tree Foundation | Understand the structural requirement |
| 03 | Heap Properties | Understand Heap ordering |
| 04 | Min Heap and Max Heap | Differentiate the two major types |
| 05 | Array Representation of Heaps | Understand index-based organisation |
| 06 | Heap Insertion | Insert elements while maintaining Heap properties |
| 07 | Heap Deletion | Remove the root efficiently |
| 08 | Heapify and Heap Construction | Understand structural restoration |
| 09 | Build Heap Algorithm | Construct a Heap efficiently |
| 10 | Heap Complexity Analysis | Understand time and space complexity |
| 11 | Heap Sort | Sort elements using a Heap |
| 12 | Priority Queue Fundamentals | Understand priority-based processing |
| 13 | C++ STL Priority Queue | Use standard-library implementations |
| 14 | Top-K and Kth-Element Problems | Solve common Heap patterns |
| 15 | Two Heaps and Advanced Patterns | Apply multiple Heaps |
| 16 | Heaps in Graph and Greedy Algorithms | Connect Heaps to other algorithms |
| 17 | Heap Engineering and Real-World Applications | Understand practical usage |
| 18 | Correctness, Testing and Debugging | Develop reliable implementations |
| 19 | Engineering Laboratory and Assessments | Build a Heap-based system |

---

# 📖 CHAPTER 01 — Introduction to Heaps

## 1.1 First, Understand the Problem

Suppose you have the following numbers:

```text
45, 12, 89, 23, 67, 10, 34
```

You are repeatedly asked:

> Find the smallest number.

Using an ordinary unsorted array, you must inspect all elements.

For N elements:

\[
O(N)
\]

Now suppose you arrange the elements in a special tree structure where the smallest element is always at the root.

Searching for the minimum becomes much easier.

You simply look at the root.

This is the basic motivation behind a Min Heap.

## 1.2 What is a Heap?

A Heap is a specialised tree-based data structure that satisfies two important conditions:

1. It follows a particular structural property.
2. It follows a particular ordering property.

For the conventional binary Heap studied in this module:

- The structure is a Complete Binary Tree.
- The values follow either Min Heap or Max Heap ordering.

## 1.3 Visual Example

Consider:

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
```

Notice:

- 10 is smaller than its children.
- 20 is smaller than 30 and 40.
- 15 is smaller than 25 and 35.

This is a Min Heap.

The smallest element is always at the root.

## 1.4 Why Not Just Use a Sorted Array?

A sorted array:

```text
10, 15, 20, 25, 30, 35, 40
```

Finding the minimum:

\[
O(1)
\]

But inserting a new element may require shifting many elements:

\[
O(N)
\]

A Heap offers a useful compromise:

| Operation | Binary Heap |
|---|---:|
| Find minimum in Min Heap | O(1) |
| Find maximum in Max Heap | O(1) |
| Insert | O(log N) |
| Remove root | O(log N) |
| Build Heap | O(N) |

This makes Heaps particularly useful when elements are frequently inserted and the highest- or lowest-priority element must be retrieved.

---

# 📖 CHAPTER 02 — Complete Binary Tree Foundation

Before understanding Heap operations, we need to understand the shape of a Heap.

## 2.1 What is a Complete Binary Tree?

A Complete Binary Tree is a binary tree in which:

- Every level except possibly the last is completely filled.
- The last level is filled from left to right without gaps.

Consider:

```text
                 10
                /  \
              20    30
             / \   /
            40 50 60
```

This is a Complete Binary Tree.

Why?

- The first level is complete.
- The second level is complete.
- The last level fills positions from left to right.

## 2.2 An Incomplete Binary Tree

```text
                 10
                /  \
              20    30
                \     \
                 50    60
```

This is not complete.

Why?

There are missing positions before later nodes appear.

A complete tree cannot have arbitrary gaps in its last level.

## 2.3 Why Does a Heap Need This Structure?

A binary Heap is stored efficiently inside an array.

The complete-tree property allows nodes to be stored sequentially without explicit left and right child pointers.

This is one of the main reasons Heaps are memory-efficient.

## 2.4 Height of a Complete Binary Tree

For N nodes, the height is:

\[
H=\lfloor\log_2N\rfloor
\]

This means the tree height grows logarithmically with the number of nodes.

For example:

| Nodes | Maximum Height |
|---:|---:|
| 1 | 0 |
| 3 | 1 |
| 7 | 2 |
| 15 | 3 |
| 31 | 4 |

The height remains small even when the number of nodes becomes large.

---

# 📖 CHAPTER 03 — Heap Properties

A Heap follows two major rules.

## 3.1 Structural Property

A binary Heap must be a Complete Binary Tree.

## 3.2 Heap-Order Property

The values must follow a specific parent-child relationship.

There are two major types.

### Min Heap

Every parent is smaller than or equal to its children.

\[
Parent\leq Children
\]

### Max Heap

Every parent is greater than or equal to its children.

\[
Parent\geq Children
\]

These conditions must hold throughout the tree.

## 3.3 Important: Heap Is Not a BST

Consider:

```text
                 10
                /  \
              30    20
             / \    / \
            50 40  60 70
```

This is a valid Min Heap.

But it is not necessarily a BST.

Why?

In a BST:

- Every value in the left subtree must be smaller than the root.
- Every value in the right subtree must be greater than the root.

A Heap does not require this.

It only requires parent-child ordering.

## 3.4 Heap Versus BST

| Property | Heap | BST |
|---|---|---|
| Structure | Complete Binary Tree | Binary tree |
| Ordering | Parent-child | Entire left/right subtrees |
| Root | Minimum or maximum | Depends on inserted values |
| Search arbitrary key | O(N) | O(H) |
| Insert | O(log N) | O(H) |
| Delete root | O(log N) | Not the standard BST deletion operation |
| Find minimum | O(1) in Min Heap | O(H) |

## 3.5 A Common Misunderstanding

A Min Heap does not mean that the entire array is sorted.

Example:

```text
10, 20, 15, 30, 40, 25, 35
```

This can represent a valid Min Heap.

But the sequence is not sorted.

The only guaranteed relationship is between each parent and its children.

---

# 📖 CHAPTER 04 — Min Heap and Max Heap

## 4.1 Min Heap

In a Min Heap:

\[
Parent\leq LeftChild
\]

\[
Parent\leq RightChild
\]

Example:

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
```

The root contains the minimum value.

\[
Minimum=10
\]

## 4.2 Max Heap

In a Max Heap:

\[
Parent\geq LeftChild
\]

\[
Parent\geq RightChild
\]

Example:

```text
                  90
                /    \
              70      80
             / \      / \
            30 40    50 60
```

The root contains the maximum value.

\[
Maximum=90
\]

## 4.3 Comparison

| Property | Min Heap | Max Heap |
|---|---|---|
| Root | Smallest element | Largest element |
| Parent relation | Parent ≤ children | Parent ≥ children |
| Useful for | Minimum-priority processing | Maximum-priority processing |
| Root removal | Removes minimum | Removes maximum |

## 4.4 Important Observation

The smallest element in a Max Heap is not guaranteed to be at a fixed location.

Similarly, the largest element in a Min Heap is not guaranteed to be at a fixed location.

Finding the opposite extreme generally requires examining the leaves or all elements.

---

# 📖 CHAPTER 05 — Array Representation of Heaps

This is one of the most important implementation concepts.

A Heap is a tree, but we can store it in an ordinary array.

How?

Because it is a Complete Binary Tree.

## 5.1 Consider This Heap

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
```

Store its nodes level by level:

```text
Index:  0   1   2   3   4   5   6
Value: 10  20  15  30  40  25  35
```

Array:

```cpp
vector<int> heap = {
    10, 20, 15, 30, 40, 25, 35
};
```

No explicit pointers are needed.

## 5.2 Index Relationships

For a zero-based array:

Parent of index i:

\[
Parent(i)=\left\lfloor\frac{i-1}{2}\right\rfloor
\]

Left child:

\[
Left(i)=2i+1
\]

Right child:

\[
Right(i)=2i+2
\]

These formulas are extremely important.

Memorise them.

## 5.3 Example

Suppose:

\[
i=2
\]

Left child:

\[
2(2)+1=5
\]

Right child:

\[
2(2)+2=6
\]

Therefore, the children of index 2 are:

```text
Index 5 → 25
Index 6 → 35
```

## 5.4 Visual Index Map

```text
                   10(0)
                  /     \
              20(1)     15(2)
              /  \       /  \
          30(3) 40(4) 25(5) 35(6)
```

The numbers inside parentheses represent array indices.

## 5.5 One-Based Indexing

Some textbooks use one-based indexing.

For one-based arrays:

\[
Parent(i)=\lfloor i/2\rfloor
\]

\[
Left(i)=2i
\]

\[
Right(i)=2i+1
\]

Be careful not to mix zero-based and one-based formulas.

Our C++ implementations will use zero-based indexing.

---

# 📖 CHAPTER 06 — Heap Insertion

Now let's insert an element into a Heap.

The process has two major steps:

1. Insert the element at the end.
2. Restore Heap order by moving it upward.

This upward movement is called:

- Sift Up.
- Bubble Up.
- Percolate Up.

## 6.1 Example: Insert 5 into a Min Heap

Initial Heap:

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
```

Array:

```text
[10, 20, 15, 30, 40, 25, 35]
```

Insert 5 at the end.

```text
[10, 20, 15, 30, 40, 25, 35, 5]
```

Tree:

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
           /
          5
```

But this violates Min Heap order.

Because:

\[
5<30
\]

The child is smaller than its parent.

## 6.2 Step 1 — Compare with Parent

5 is at index 7.

Parent:

\[
Parent(7)=\lfloor(7-1)/2\rfloor=3
\]

Value at index 3:

```text
30
```

Since:

\[
5<30
\]

Swap them.

```text
[10, 20, 15, 5, 40, 25, 35, 30]
```

## 6.3 Step 2 — Continue Upward

Now 5 is at index 3.

Its parent:

\[
Parent(3)=1
\]

Parent value:

```text
20
```

Since:

\[
5<20
\]

Swap.

```text
[10, 5, 15, 20, 40, 25, 35, 30]
```

## 6.4 Step 3 — Continue Again

Now 5 is at index 1.

Parent:

\[
Parent(1)=0
\]

Parent value:

```text
10
```

Since:

\[
5<10
\]

Swap.

Final Heap:

```text
[5, 10, 15, 20, 40, 25, 35, 30]
```

Tree:

```text
                   5
                 /   \
               10     15
              / \    / \
             20 40  25 35
            /
           30
```

The Min Heap property is restored.

## 6.5 Insertion Algorithm

```text
INSERT(value)

1. Insert value at the end.

2. Set index to the last position.

3. While index > 0:

       Find parent index.

       If parent <= current:
           Stop.

       Swap parent and current.

       Move index to parent.

4. Finish.
```

## 6.6 C++20 Implementation — Min Heap

```cpp
#include <vector>
#include <utility>
using namespace std;

class MinHeap {

private:

    vector<int> heap;

    void siftUp(int index) {

        while (index > 0) {

            int parent = (index - 1) / 2;

            if (heap[parent] <= heap[index]) {
                break;
            }

            swap(heap[parent], heap[index]);

            index = parent;
        }
    }

public:

    void insert(int value) {

        heap.push_back(value);

        siftUp(
            static_cast<int>(heap.size()) - 1
        );
    }

    bool empty() const {
        return heap.empty();
    }

    int top() const {

        if (heap.empty()) {
            throw runtime_error("Heap is empty");
        }

        return heap[0];
    }
};
```

This implementation uses `std::vector` for dynamic storage.

## 6.7 Complexity

The newly inserted node starts at the last level.

It may move upward through at most H levels.

Therefore:

\[
T(N)=O(H)
\]

Since a complete binary tree has logarithmic height:

\[
\boxed{Insertion=O(\log N)}
\]

---

# 📖 CHAPTER 07 — Heap Deletion

In a binary Heap, the most common deletion operation removes the root.

- Min Heap: remove minimum.
- Max Heap: remove maximum.

This is commonly called Extract-Min or Extract-Max.

## 7.1 Why Not Just Remove the Root?

Suppose:

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
```

If we simply remove 10, the tree would have a missing root.

That breaks the complete-tree representation.

We need a better strategy.

## 7.2 Deletion Strategy

1. Save the root value.
2. Move the last element to the root.
3. Remove the last array position.
4. Restore Heap order by moving the root downward.

This downward movement is called:

- Sift Down.
- Heapify Down.
- Percolate Down.

## 7.3 Example

Initial Heap:

```text
[10, 20, 15, 30, 40, 25, 35]
```

Remove root 10.

Move the last value, 35, to the root.

```text
[35, 20, 15, 30, 40, 25]
```

Tree:

```text
                  35
                /    \
              20      15
             / \      /
            30 40    25
```

This violates Min Heap order.

## 7.4 Compare with Children

Current value:

```text
35
```

Children:

```text
20 and 15
```

Choose the smaller child:

```text
15
```

Since:

\[
35>15
\]

Swap.

```text
[15, 20, 35, 30, 40, 25]
```

Continue.

Now 35 has one child:

```text
25
```

Since:

\[
35>25
\]

Swap.

Final Heap:

```text
[15, 20, 25, 30, 40, 35]
```

Tree:

```text
                  15
                /    \
              20      25
             / \     /
            30 40   35
```

The Min Heap property is restored.

## 7.5 Why Choose the Smaller Child?

In a Min Heap, the parent must be smaller than both children.

If we swap with the larger child while the smaller child remains below, the Heap property may still be violated.

Therefore, always compare both children and select the smaller one.

## 7.6 C++20 Implementation

Add the following methods to `MinHeap`:

```cpp
void siftDown(int index) {

    int n = static_cast<int>(heap.size());

    while (true) {

        int left = 2 * index + 1;
        int right = 2 * index + 2;

        int smallest = index;

        if (left < n &&
            heap[left] < heap[smallest]) {

            smallest = left;
        }

        if (right < n &&
            heap[right] < heap[smallest]) {

            smallest = right;
        }

        if (smallest == index) {
            break;
        }

        swap(heap[index], heap[smallest]);

        index = smallest;
    }
}

int extractMin() {

    if (heap.empty()) {
        throw runtime_error("Heap is empty");
    }

    int result = heap[0];

    heap[0] = heap.back();

    heap.pop_back();

    if (!heap.empty()) {
        siftDown(0);
    }

    return result;
}
```

## 7.7 Complexity

The element moves downward through at most H levels.

Therefore:

\[
\boxed{Deletion=O(\log N)}
\]

---

# 📖 CHAPTER 08 — Heapify and Heap Construction

## 8.1 What is Heapify?

Heapify is the process of restoring Heap order when a node violates the Heap property.

For a Min Heap, if a parent is larger than one of its children, we move it downward appropriately.

For a Max Heap, if a parent is smaller than one of its children, we move it downward.

## 8.2 Example

Consider:

```text
                  50
                /    \
              20      15
             / \      / \
            30 40    25 35
```

The root violates Min Heap order.

Its children are 20 and 15.

Choose 15.

Swap:

```text
                  15
                /    \
              20      50
             / \      / \
            30 40    25 35
```

Now 50 is larger than 25 and 35.

Choose 25.

Swap:

```text
                  15
                /    \
              20      25
             / \      / \
            30 40    50 35
```

The Min Heap property is restored.

## 8.3 Heapify Algorithm

```text
HEAPIFY(index)

1. Assume current node is the smallest.

2. Find left child.

3. Find right child.

4. Compare both children with current node.

5. Select the smallest value.

6. If current node is already smallest:
       Stop.

7. Otherwise:
       Swap with smallest child.

8. Continue downward.
```

## 8.4 Why Is Heapify Important?

Heapify is used in:

- Deletion.
- Building a Heap.
- Heap Sort.
- Priority Queue maintenance.

It is one of the fundamental Heap operations.

---

# 📖 CHAPTER 09 — Build Heap Algorithm

Suppose you receive an ordinary array:

```text
[40, 10, 30, 50, 20, 60, 15]
```

You want to transform it into a Min Heap.

There are two general approaches.

### Approach 1: Repeated Insertion

Insert each element individually.

Each insertion takes O(log N).

Total:

\[
O(N\log N)
\]

### Approach 2: Bottom-Up Heap Construction

Start from the last non-leaf node.

Apply Heapify to every internal node in reverse order.

This produces a Heap in:

\[
\boxed{O(N)}
\]

## 9.1 Finding the Last Non-Leaf Node

For zero-based indexing:

\[
LastNonLeaf=\lfloor N/2\rfloor-1
\]

Why?

All indices from:

\[
\lfloor N/2\rfloor
\]

to:

\[
N-1
\]

represent leaves.

Leaves already satisfy the Heap property because they have no children.

## 9.2 Algorithm

```text
BUILD_MIN_HEAP(array)

1. Find last non-leaf node.

2. Starting from that node:

       Move backwards to index 0.

3. Apply Heapify at each index.

4. Return Heap.
```

## 9.3 C++20 Implementation

```cpp
#include <vector>
#include <algorithm>
using namespace std;

void minHeapify(
    vector<int>& arr,
    int n,
    int index
) {

    while (true) {

        int smallest = index;

        int left = 2 * index + 1;
        int right = 2 * index + 2;

        if (left < n &&
            arr[left] < arr[smallest]) {

            smallest = left;
        }

        if (right < n &&
            arr[right] < arr[smallest]) {

            smallest = right;
        }

        if (smallest == index) {
            break;
        }

        swap(arr[index], arr[smallest]);

        index = smallest;
    }
}

void buildMinHeap(vector<int>& arr) {

    int n = static_cast<int>(arr.size());

    for (int i = n / 2 - 1; i >= 0; i--) {

        minHeapify(arr, n, i);
    }
}
```

## 9.4 Why Is Building a Heap O(N)?

This is a famous complexity result.

A common mistake is thinking:

There are N nodes, and each Heapify costs O(log N).

Therefore:

\[
O(N\log N)
\]

But this is not the correct analysis for bottom-up construction.

Most nodes are near the leaves.

They have very little distance to move.

Only a small number of nodes exist near the root, where Heapify can travel many levels.

The total work is:

\[
O(N)
\]

A more formal way to see this is to group nodes by height.

The number of nodes of height h is bounded by approximately:

\[
\frac{N}{2^{h+1}}
\]

The total work is bounded by:

\[
\sum_{h=0}^{\lfloor\log N\rfloor}
\frac{N}{2^{h+1}}O(h)
\]

The geometric series involving h converges to a constant.

Therefore:

\[
\boxed{BuildHeap=O(N)}
\]

This distinction is important for AKTU and GATE examinations.

---

# 📖 CHAPTER 10 — Heap Complexity Analysis

Let:

- N = Number of elements.
- H = Height of Heap.

A binary Heap is a Complete Binary Tree.

Therefore:

\[
H=O(\log N)
\]

## 10.1 Complexity Table

| Operation | Min/Max Binary Heap |
|---|---:|
| Find root | O(1) |
| Insert | O(log N) |
| Extract root | O(log N) |
| Heapify | O(log N) |
| Build Heap | O(N) |
| Search arbitrary element | O(N) |
| Storage | O(N) |

## 10.2 Why Is Searching O(N)?

A Heap does not have the global ordering property of a BST.

Suppose you search for 35 in:

```text
                  10
                /    \
              20      15
             / \      / \
            30 40    25 35
```

Knowing that:

\[
35>10
\]

does not tell you whether to search left or right.

Both subtrees may contain larger values.

Therefore, an arbitrary search may require examining all nodes.

## 10.3 Important GATE Concept

A Heap is not designed for fast arbitrary searching.

It is designed for efficient access to the root element.

---

# 📖 CHAPTER 11 — Heap Sort

Now let's use Heaps to sort an array.

Heap Sort is a comparison-based sorting algorithm.

It uses a Heap to repeatedly extract the maximum element.

## 11.1 Main Idea

Suppose we want ascending order.

We first build a Max Heap.

Why Max Heap?

Because the largest element appears at the root.

We repeatedly:

1. Swap the root with the last element in the unsorted portion.
2. Reduce the unsorted portion.
3. Restore Max Heap order.
4. Repeat.

## 11.2 Example

Initial array:

```text
[4, 10, 3, 5, 1]
```

Build Max Heap:

```text
[10, 5, 3, 4, 1]
```

The largest element is 10.

Swap with last element:

```text
[1, 5, 3, 4, 10]
```

The sorted portion is now:

```text
[10]
```

Heapify the remaining portion:

```text
[5, 4, 3, 1, 10]
```

Continue extracting maximum values.

Final sorted array:

```text
[1, 3, 4, 5, 10]
```

## 11.3 C++20 Heap Sort

```cpp
#include <vector>
#include <algorithm>
using namespace std;

void maxHeapify(
    vector<int>& arr,
    int n,
    int index
) {

    while (true) {

        int largest = index;

        int left = 2 * index + 1;
        int right = 2 * index + 2;

        if (left < n &&
            arr[left] > arr[largest]) {

            largest = left;
        }

        if (right < n &&
            arr[right] > arr[largest]) {

            largest = right;
        }

        if (largest == index) {
            break;
        }

        swap(arr[index], arr[largest]);

        index = largest;
    }
}

void heapSort(vector<int>& arr) {

    int n = static_cast<int>(arr.size());

    // Build Max Heap

    for (int i = n / 2 - 1; i >= 0; i--) {

        maxHeapify(arr, n, i);
    }

    // Extract maximum repeatedly

    for (int i = n - 1; i > 0; i--) {

        swap(arr[0], arr[i]);

        maxHeapify(arr, i, 0);
    }
}
```

## 11.4 Complexity

Building the Heap:

\[
O(N)
\]

Extracting the maximum N−1 times:

\[
O(N\log N)
\]

Total:

\[
\boxed{O(N\log N)}
\]

## 11.5 Heap Sort Properties

| Property | Result |
|---|---|
| Best Time | O(N log N) |
| Average Time | O(N log N) |
| Worst Time | O(N log N) |
| Auxiliary Space | O(1) for the in-place array implementation |
| Stable | No |
| In-place | Yes |

Heap Sort is useful when guaranteed O(N log N) comparison sorting and constant auxiliary array space are desirable.

---

# 📖 CHAPTER 12 — Priority Queue Fundamentals

A Priority Queue is an abstract data type in which elements are processed according to priority rather than simply following arrival order.

## 12.1 Ordinary Queue

A normal Queue follows:

\[
FIFO
\]

First In, First Out.

Example:

```text
A → B → C
```

A is processed first.

## 12.2 Priority Queue

A Priority Queue selects the highest-priority element.

Example:

| Task | Priority |
|---|---:|
| A | 5 |
| B | 1 |
| C | 3 |

If smaller numbers represent higher priority:

```text
B → C → A
```

The processing order depends on priority.

## 12.3 Relationship Between Heap and Priority Queue

A Priority Queue is an abstract data type.

A Binary Heap is a common implementation of it.

Think of it like this:

```text
Priority Queue
      |
      +── Binary Heap
      |
      +── Other possible implementations
```

A Priority Queue can be implemented using:

- Arrays.
- Linked Lists.
- Binary Heaps.
- Other ordered structures.

But Binary Heaps are particularly effective for dynamic priority-based processing.

## 12.4 Operations

Typical Priority Queue operations:

| Operation | Meaning |
|---|---|
| Push | Insert an element |
| Top | Access highest-priority element |
| Pop | Remove highest-priority element |
| Empty | Check whether queue is empty |
| Size | Return number of elements |

---

# 📖 CHAPTER 13 — C++ STL Priority Queue

C++ provides:

```cpp
#include <queue>
```

The standard `priority_queue` is a container adaptor.

Its default configuration behaves like a Max Heap.

## 13.1 Max Priority Queue

```cpp
#include <iostream>
#include <queue>
using namespace std;

int main() {

    priority_queue<int> pq;

    pq.push(30);
    pq.push(10);
    pq.push(50);
    pq.push(20);

    cout << pq.top() << '\n';

    pq.pop();

    cout << pq.top() << '\n';

    return 0;
}
```

Output:

```text
50
30
```

The largest element is available at the top.

## 13.2 Min Priority Queue

Use:

```cpp
priority_queue<
    int,
    vector<int>,
    greater<int>
> pq;
```

Complete example:

```cpp
#include <iostream>
#include <queue>
#include <vector>
#include <functional>
using namespace std;

int main() {

    priority_queue<
        int,
        vector<int>,
        greater<int>
    > pq;

    pq.push(30);
    pq.push(10);
    pq.push(50);
    pq.push(20);

    cout << pq.top() << '\n';

    return 0;
}
```

Output:

```text
10
```

## 13.3 Complexity

| Operation | Complexity |
|---|---:|
| `push()` | O(log N) |
| `top()` | O(1) |
| `pop()` | O(log N) |
| `empty()` | O(1) |
| `size()` | O(1) |

## 13.4 Priority Queue with Pairs

Sometimes priority depends on more than one value.

Example:

```cpp
priority_queue<pair<int, string>> pq;

pq.push({5, "Task A"});
pq.push({1, "Task B"});
pq.push({3, "Task C"});
```

Pairs are compared lexicographically.

First, the integer is compared.

If the integers are equal, the string is compared.

The default priority queue places the lexicographically greatest pair at the top.

## 13.5 Custom Comparator

Suppose we have:

```cpp
struct Task {

    int priority;
    string name;
};
```

We want the smaller priority number first.

```cpp
struct Compare {

    bool operator()(
        const Task& a,
        const Task& b
    ) const {

        return a.priority > b.priority;
    }
};
```

Use:

```cpp
priority_queue<
    Task,
    vector<Task>,
    Compare
> tasks;
```

Remember:

For a C++ priority queue comparator, returning true means the first argument is ordered behind the second in the priority queue's ordering.

Custom comparators must provide a strict weak ordering.

---

# 📖 CHAPTER 14 — Top-K and Kth-Element Problems

This is one of the most useful Heap problem-solving patterns.

## 14.1 What is a Top-K Problem?

Suppose a website has:

```text
[40, 90, 10, 70, 60, 30, 80]
```

You need the three largest values.

Answer:

```text
90, 80, 70
```

Sorting the entire array is one possible approach.

But sometimes we only need a small number of extreme elements.

A Heap can solve this efficiently.

## 14.2 Pattern: K Largest Elements

Maintain a Min Heap containing at most K elements.

Why Min Heap?

Because its root is the smallest among the currently selected K largest candidates.

When a new value arrives:

- If Heap size is less than K, insert it.
- Otherwise, compare with the root.
- If the new value is larger, remove the root and insert the new value.

## 14.3 Example

Array:

```text
[40, 90, 10, 70, 60, 30, 80]
```

K = 3.

Process values.

After processing 40:

```text
[40]
```

After processing 90:

```text
[40, 90]
```

After processing 10:

```text
[10, 90, 40]
```

Now process 70.

Since:

\[
70>10
\]

Remove 10 and insert 70.

Heap:

```text
[40, 90, 70]
```

Process 60.

Since:

\[
60>40
\]

Remove 40 and insert 60.

Heap:

```text
[60, 90, 70]
```

Process 30.

Since:

\[
30<60
\]

Ignore it.

Process 80.

Since:

\[
80>60
\]

Remove 60 and insert 80.

Final selected values:

```text
70, 80, 90
```

## 14.4 C++20 Implementation

```cpp
#include <vector>
#include <queue>
using namespace std;

vector<int> kLargest(
    const vector<int>& arr,
    int k
) {

    priority_queue<
        int,
        vector<int>,
        greater<int>
    > minHeap;

    for (int value : arr) {

        if (static_cast<int>(minHeap.size()) < k) {

            minHeap.push(value);
        }
        else if (k > 0 && value > minHeap.top()) {

            minHeap.pop();

            minHeap.push(value);
        }
    }

    vector<int> result;

    while (!minHeap.empty()) {

        result.push_back(minHeap.top());

        minHeap.pop();
    }

    return result;
}
```

The result is returned in ascending order.

## 14.5 Complexity

For each element, we may perform a Heap operation.

\[
O(N\log K)
\]

Space:

\[
O(K)
\]

This is useful when:

\[
K\ll N
\]

## 14.6 Kth Largest Element

The kth largest element can be found using a Min Heap of size K.

After processing all elements, the root is the kth largest element.

Remember that duplicates count as separate positions unless the problem explicitly asks for distinct values.

## 14.7 Kth Smallest Element

Use a Max Heap of size K.

The root becomes the kth smallest value.

## 14.8 Alternative Approaches

Other possible approaches include:

- Sorting: O(N log N).
- Quickselect: expected O(N).
- Heap-based selection: O(N log K).

The best method depends on constraints and whether multiple Top-K queries are required.

---

# 📖 CHAPTER 15 — Two Heaps and Advanced Patterns

Now let's study a slightly more advanced technique.

## 15.1 Running Median

Suppose numbers arrive one at a time:

```text
10, 20, 30, 40, 50
```

After each insertion, we want the median.

For an odd number of values:

The median is the middle sorted value.

For an even number:

The median is usually the average of the two middle values.

Sorting the entire dataset after every insertion would be expensive.

Two Heaps can help.

## 15.2 The Two-Heap Strategy

Maintain:

### Max Heap

Stores the smaller half.

Its root is the largest value in the smaller half.

### Min Heap

Stores the larger half.

Its root is the smallest value in the larger half.

Visualisation:

```text
         MAX HEAP                 MIN HEAP

       Smaller half             Larger half
            |                        |
         Largest                  Smallest
         smaller                  larger
```

## 15.3 Balance Conditions

The two Heaps should satisfy:

1. Their sizes differ by at most one.
2. Every value in the smaller half is less than or equal to every value in the larger half.

Then:

- If sizes are equal, median is the average of both roots.
- Otherwise, median is the root of the larger Heap.

## 15.4 Example

Insert:

```text
10
```

Smaller half:

```text
[10]
```

Larger half:

```text
[]
```

Median:

\[
10
\]

Insert 20.

Smaller half:

```text
[10]
```

Larger half:

```text
[20]
```

Median:

\[
\frac{10+20}{2}=15
\]

Insert 30.

Smaller half:

```text
[10]
```

Larger half:

```text
[20,30]
```

Median:

\[
20
\]

## 15.5 C++20 Running Median

```cpp
#include <queue>
#include <vector>
#include <functional>
using namespace std;

class MedianFinder {

private:

    priority_queue<int> lower;

    priority_queue<
        int,
        vector<int>,
        greater<int>
    > upper;

public:

    void addNum(int value) {

        if (lower.empty() ||
            value <= lower.top()) {

            lower.push(value);

        }
        else {

            upper.push(value);
        }

        if (lower.size() > upper.size() + 1) {

            upper.push(lower.top());

            lower.pop();

        }
        else if (upper.size() > lower.size() + 1) {

            lower.push(upper.top());

            upper.pop();
        }
    }

    double findMedian() const {

        if (lower.size() == upper.size()) {

            return (
                static_cast<double>(lower.top()) +
                static_cast<double>(upper.top())
            ) / 2.0;
        }

        if (lower.size() > upper.size()) {
            return lower.top();
        }

        return upper.top();
    }
};
```

## 15.6 Complexity

Insertion:

\[
O(\log N)
\]

Median retrieval:

\[
O(1)
\]

This is a classic advanced Heap pattern.

---

# 📖 CHAPTER 16 — Heaps in Graph and Greedy Algorithms

Heaps are not isolated data structures.

They are used inside many important algorithms.

## 16.1 Dijkstra's Shortest Path Algorithm

Dijkstra's algorithm finds shortest paths from a source vertex when edge weights are non-negative.

A Min Heap can select the currently known vertex with the smallest tentative distance.

Conceptually:

```text
                 MIN HEAP
                    |
            Smallest distance
                    |
              Process vertex
                    |
           Relax neighbouring edges
                    |
             Update distances
```

With an adjacency list and binary Min Heap, a common complexity bound is:

\[
O((V+E)\log V)
\]

under the usual implementation assumptions.

## 16.2 Prim's Minimum Spanning Tree Algorithm

Prim's algorithm repeatedly selects the minimum-weight eligible edge connecting the growing tree to a new vertex.

A Min Heap helps retrieve the smallest candidate efficiently.

## 16.3 Huffman Coding

Huffman coding repeatedly combines the two least frequent nodes.

A Min Heap efficiently retrieves those two nodes.

For N distinct symbols, a conventional implementation takes:

\[
O(N\log N)
\]

## 16.4 Event Simulation

Suppose events have different scheduled times.

A Min Heap can store the next event at the root.

The simulation repeatedly processes the earliest event.

## 16.5 Greedy Scheduling

A Priority Queue can help choose:

- Earliest deadline.
- Lowest cost.
- Highest reward.
- Smallest processing time.

The exact Heap direction depends on the problem's priority definition.

---

# 📖 CHAPTER 17 — Heap Engineering and Real-World Applications

## 17.1 Operating Systems

Operating systems may use priority-based scheduling structures to decide which work should run next.

A binary Heap is one possible implementation of a priority queue, though actual kernel scheduling algorithms may use more specialised structures.

## 17.2 Network Systems

A network application may prioritise packets or events.

Priority queues can help process urgent items first.

## 17.3 Task Scheduling

Consider:

```text
Task A → Priority 5
Task B → Priority 1
Task C → Priority 3
```

If lower numbers mean higher priority:

```text
B → C → A
```

A Min Heap can efficiently expose the next task.

## 17.4 Search and Recommendation Systems

Top-K selection appears in:

- Search ranking.
- Recommendation systems.
- Popular-content analysis.
- Leaderboards.
- Monitoring dashboards.

A bounded Heap can maintain a small set of the best candidates without fully sorting all input values.

## 17.5 Memory Management

Priority queues can be useful in algorithms that manage available resources, events or candidate blocks.

The correct choice depends on the exact allocation policy.

---

# 📖 CHAPTER 18 — Correctness, Testing and Debugging

## 18.1 The Two Heap Invariants

Every binary Heap must preserve:

### Structural Invariant

The tree is complete.

### Ordering Invariant

Every parent satisfies the Min Heap or Max Heap relation with its children.

An operation is correct only when both invariants remain true.

## 18.2 Insertion Correctness

Insertion places the new value at the end, preserving completeness.

Sift Up exchanges it with violating parents until no violation remains.

Therefore, both structural and ordering properties are restored.

## 18.3 Deletion Correctness

Deletion moves the final element to the root and removes the final array position.

This preserves completeness.

Sift Down then restores parent-child ordering.

## 18.4 Build Heap Correctness

Every leaf is already a valid Heap.

Processing internal nodes from bottom to top ensures that both child subtrees are valid before the parent is heapified.

Therefore, the process produces a valid Heap.

## 18.5 Common Bugs

### Bug 1 — Incorrect child index

For zero-based indexing:

```cpp
left = 2 * i + 1;
right = 2 * i + 2;
```

Do not accidentally use one-based formulas.

### Bug 2 — Forgetting array bounds

Always check whether the child index is less than Heap size.

### Bug 3 — Incorrect child selection

For Min Heap deletion, choose the smaller child.

For Max Heap deletion, choose the larger child.

### Bug 4 — Forgetting the empty Heap case

Do not access:

```cpp
heap[0]
```

when the Heap is empty.

### Bug 5 — Confusing Heap with Sorted Array

A Heap does not guarantee complete sorted order.

### Bug 6 — Confusing `pop()` with retrieving the value

In C++:

```cpp
pq.pop();
```

removes the top element.

It does not return that element.

Use:

```cpp
int value = pq.top();
pq.pop();
```

### Bug 7 — Integer overflow

Use `long long` where sums, priorities or calculations can exceed the range of `int`.

### Bug 8 — Incorrect custom comparator

A comparator must satisfy strict weak ordering.

Avoid inconsistent comparisons.

---

# 📖 CHAPTER 19 — Engineering Laboratory and Assessments

## 19.1 Coding Problem Bank

### Level 1 — Heap Fundamentals

1. Check whether an array represents a Min Heap.
2. Check whether an array represents a Max Heap.
3. Find the root of a Heap.
4. Find the parent of a given index.
5. Find the left child of a given index.
6. Find the right child of a given index.
7. Implement Min Heap insertion.
8. Implement Max Heap insertion.
9. Implement Extract-Min.
10. Implement Extract-Max.

### Level 2 — Heap Construction

11. Implement Min Heapify.
12. Implement Max Heapify.
13. Build a Min Heap from an array.
14. Build a Max Heap from an array.
15. Compare repeated insertion with bottom-up construction.
16. Convert a Min Heap into a Max Heap.
17. Find the height of a Heap.
18. Print Heap level by level.

### Level 3 — Heap Sort and Priority Queues

19. Implement Heap Sort.
20. Sort an array using a Min Heap.
21. Implement a custom Priority Queue.
22. Use `std::priority_queue`.
23. Implement a task scheduler.
24. Process events by timestamp.
25. Merge multiple sorted arrays.

### Level 4 — Top-K Problems

26. Find kth largest element.
27. Find kth smallest element.
28. Find K largest elements.
29. Find K smallest elements.
30. Find top K frequent elements.
31. Find the K closest points to the origin.
32. Find the K most frequent words.
33. Merge K sorted linked lists.

### Level 5 — Advanced Heap Patterns

34. Find running median.
35. Merge K sorted arrays.
36. Find the smallest range covering K sorted lists.
37. Implement a sliding-window median.
38. Schedule tasks by priority.
39. Implement an event simulation.
40. Use a Heap in Dijkstra's algorithm.

---

# 🎯 AKTU EXAMINATION PREPARATION

## Important Theory Questions

1. Define Heap and explain its properties.
2. Differentiate between Min Heap and Max Heap.
3. Explain the array representation of a Heap.
4. Explain insertion in a Min Heap with an example.
5. Explain deletion from a Max Heap.
6. What is Heapify?
7. Explain the Build Heap algorithm.
8. Prove or explain why Build Heap takes O(N).
9. Explain Heap Sort with an example.
10. Differentiate Heap and BST.
11. Explain Priority Queue and its applications.
12. Explain the time complexity of Heap operations.

## Important Programming Questions

1. Implement a Min Heap.
2. Implement a Max Heap.
3. Write a Heapify function.
4. Build a Heap from an array.
5. Implement Heap Sort.
6. Find kth largest element.
7. Find kth smallest element.
8. Implement a Priority Queue.

## Important Diagrams

Practise drawing:

- Min Heap.
- Max Heap.
- Array representation.
- Insertion using Sift Up.
- Deletion using Sift Down.
- Heapify.
- Bottom-up Build Heap.
- Heap Sort stages.

---

# 🧠 GATE PREPARATION CONNECTION

Important concepts:

- Complete Binary Tree.
- Heap-order property.
- Min Heap and Max Heap.
- Parent-child index formulas.
- Height of a Heap.
- Insertion and deletion.
- Heapify.
- Build Heap complexity.
- Heap Sort.
- Priority Queue complexity.
- Kth smallest and largest patterns.

## Important Questions

**Q1. What is the height of a binary Heap containing N elements?**

\[
H=\lfloor\log_2N\rfloor
\]

**Q2. What is the complexity of Build Heap?**

\[
O(N)
\]

**Q3. What is the complexity of Heap Sort?**

\[
O(N\log N)
\]

**Q4. Is searching for an arbitrary element in a Heap O(log N)?**

No.

The general worst-case complexity is:

\[
O(N)
\]

**Q5. Is Heap Sort stable?**

No.

**Q6. Does a Min Heap store elements in sorted order?**

No.

Only parent-child ordering is guaranteed.

---

# 🛠️ SYSTEMS ENGINEERING CONNECTION

Heaps are particularly relevant to systems programming because they support efficient priority-based processing.

| Engineering Area | Heap Application |
|---|---|
| Operating Systems | Priority-based scheduling structures |
| Networking | Event and packet prioritisation |
| Graph Algorithms | Dijkstra and Prim |
| Databases | Top-K query processing |
| Search Engines | Top-ranked results |
| Simulations | Next-event selection |
| Applications | Task scheduling |
| Monitoring | Highest-priority alerts |

## Suggested Engineering Projects

### Project 1 — Priority Task Scheduler

Create a system where tasks have:

- Task ID.
- Name.
- Priority.
- Creation timestamp.
- Execution status.

Implement:

- Add task.
- Retrieve highest-priority task.
- Process task.
- Remove task.
- Display pending tasks.

### Project 2 — Top-K Analytics Engine

Process a stream of values and maintain:

- Top K largest values.
- Top K smallest values.
- K most frequent elements.

### Project 3 — Event Simulation Engine

Store events by scheduled execution time.

The earliest event should always be available at the root.

### Project 4 — Custom Heap Library

Implement:

- Min Heap.
- Max Heap.
- Dynamic insertion.
- Extraction.
- Heap construction.
- Heap Sort.
- Validation.

---

# 🚀 ENGINEERING CHALLENGE — PriorityCore

Build a C++20 application named:

**PriorityCore — Intelligent Task Scheduling Engine**

## Objective

Develop a task scheduler using a custom Binary Heap.

## Required Features

1. Add a task.
2. Assign a priority.
3. Retrieve the highest-priority task.
4. Process the highest-priority task.
5. Remove a task.
6. Display pending tasks.
7. Count pending tasks.
8. Handle empty queues.
9. Handle duplicate priorities.
10. Support dynamic task insertion.

## Technical Requirements

- Implement your own Heap.
- Use a vector for underlying storage.
- Implement Sift Up.
- Implement Sift Down.
- Implement insertion.
- Implement extraction.
- Use a custom comparison policy.
- Validate all operations.
- Test boundary cases.
- Use clear C++20 class design.

## Advanced Extensions

1. Add task timestamps.
2. Add priority updates.
3. Add task cancellation.
4. Support FIFO ordering among tasks with equal priority.
5. Compare your implementation with `std::priority_queue`.
6. Benchmark different input sizes.

**Important engineering detail:** A basic binary Heap does not efficiently locate an arbitrary task by ID. If you want fast arbitrary updates and deletions, introduce an index map that tracks each task's current Heap position and update that map during every swap.

---

# 🏁 MODULE 23 COMPLETION CHECKLIST

## Conceptual Understanding

- [ ] Understand why Heaps exist.
- [ ] Understand Complete Binary Trees.
- [ ] Understand Min Heap.
- [ ] Understand Max Heap.
- [ ] Differentiate Heap and BST.
- [ ] Understand Heap ordering.
- [ ] Understand array representation.
- [ ] Understand Heap height.

## Implementation Understanding

- [ ] Implement Min Heap.
- [ ] Implement Max Heap.
- [ ] Implement insertion.
- [ ] Implement extraction.
- [ ] Implement Sift Up.
- [ ] Implement Sift Down.
- [ ] Implement Heapify.
- [ ] Implement Build Heap.
- [ ] Implement Heap Sort.
- [ ] Use `std::priority_queue`.

## Problem-Solving Understanding

- [ ] Solve kth-largest problems.
- [ ] Solve kth-smallest problems.
- [ ] Solve Top-K problems.
- [ ] Understand two-Heap patterns.
- [ ] Solve running-median problems.
- [ ] Use Heaps in graph algorithms.
- [ ] Understand practical scheduling.

## Assessment Framework

| Assessment | Purpose | Status |
|---|---|---|
| A1 | Concept Test | Not Started |
| A2 | Mathematical Test | Not Started |
| A3 | Implementation Test | Not Started |
| A4 | Problem-Solving Test | Not Started |
| A5 | Engineering Challenge | Not Started |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

---

# 🌟 FINAL RECAP — The Entire Module in One Mental Map

```text
                    HEAPS
                      |
              COMPLETE BINARY TREE
                      |
              HEAP-ORDER PROPERTY
                      |
              +-------+-------+
              |               |
            MIN HEAP        MAX HEAP
              |               |
           Minimum          Maximum
             Root             Root
              |               |
              +-------+-------+
                      |
                HEAP OPERATIONS
                      |
        +-------------+-------------+
        |             |             |
      Insert        Delete        Heapify
        |             |             |
      Sift Up       Sift Down    Restore Order
                      |
               BUILD HEAP
                      |
                  HEAP SORT
                      |
                PRIORITY QUEUE
                      |
           +----------+----------+
           |          |          |
         Top-K      Running    Scheduling
                    Median
```

## Five Things You Must Never Forget

1. A binary Heap is a Complete Binary Tree. 🌳
2. A Min Heap keeps the smallest value at the root. 🔽
3. A Max Heap keeps the largest value at the root. 🔼
4. Insertion and root deletion take O(log N). ⚡
5. Bottom-up Build Heap takes O(N), not O(N log N). 🧠

---

# 🔜 NEXT MODULE

## Module 24 — Advanced Data Structures & Union-Find 🔗

We have learned how to organise data using trees and Heaps.

But one more interesting problem remains.

Imagine thousands of computers connected through a network.

You need to answer:

- Which computers belong to the same connected group?
- Are two computers connected?
- Can two groups be merged efficiently?
- How many separate components exist?

Searching through the entire network repeatedly would be expensive.

This brings us to:

- Disjoint Set Union (DSU).
- Union-Find.
- Path Compression.
- Union by Rank.
- Union by Size.
- Connected Components.
- Kruskal's Minimum Spanning Tree.
- Advanced data-structure applications.

**The journey from storing data to managing relationships between data continues.** 🚀
