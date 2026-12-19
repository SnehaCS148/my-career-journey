# 📘 Module 15 — Sorting Algorithms & Order Statistics

> **Stage III — Algorithm Design & Optimisation** ⚙️  
> **Module Number:** 15  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand sorting algorithms, their mathematical foundations, performance characteristics, implementation techniques and order-statistics algorithms.

---

# 🧠 1. Welcome to the World of Sorting

Imagine your teacher gives you the marks of ten students. 🎓

```text
78, 45, 92, 60, 35, 88, 55, 70, 95, 40
```

Now your teacher asks:

**"Arrange these marks from smallest to largest."**

How would you do it?

You would compare numbers, identify smaller values and rearrange their positions until the entire sequence is ordered.

The final result should be:

```text
35, 40, 45, 55, 60, 70, 78, 88, 92, 95
```

This process is called **Sorting**.

## 1.1 What Is Sorting?

Sorting is the process of arranging elements in a particular order according to a specified comparison rule.

Common ordering types:

### Ascending Order

Elements are arranged from smallest to largest.

```text
10, 20, 30, 40, 50
```

### Descending Order

Elements are arranged from largest to smallest.

```text
50, 40, 30, 20, 10
```

### Lexicographical Order

Strings are arranged according to dictionary-like character ordering.

```text
Apple
Banana
Mango
Orange
```

### Custom Ordering

Elements are arranged according to a specific rule.

For example:

- Students according to marks.
- Products according to price.
- Employees according to salary.
- Tasks according to priority.
- Files according to modification time.

## 1.2 Why Do We Need Sorting?

Sorting is important because ordered data can make other operations easier.

| Application | Why Sorting Is Useful |
|---|---|
| Searching 🔍 | Binary Search requires ordered data |
| Databases 🗄️ | Ordered records support efficient retrieval and range processing |
| Operating Systems ⚙️ | Tasks may be ordered according to scheduling criteria |
| E-commerce 🛒 | Products can be arranged by price or rating |
| Competitive Programming 💻 | Sorting often simplifies complex problems |
| Data Analysis 📊 | Ordered values help identify medians and distributions |
| Networking 🌐 | Events and records may need chronological ordering |

Sorting is not just about arranging numbers.

It is a fundamental tool used in algorithm design.

---

# 🎯 2. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Sorting and Data Ordering

**Objective:** Understand the meaning, purpose and properties of sorting.

Topics:

1. Introduction to sorting.
2. What is a sorting algorithm?
3. Ascending order.
4. Descending order.
5. Lexicographical ordering.
6. Custom ordering.
7. Comparison-based sorting.
8. Non-comparison-based sorting.
9. Sorting input data.
10. Sorting output data.
11. Internal sorting.
12. External sorting.
13. Sorting applications.
14. Sorting requirements.
15. Sorting correctness.
16. Introduction to sorting complexity.

**Conceptual milestone:** Explain sorting and identify different ordering requirements.

## 📖 Chapter 02 — Mathematical Foundations of Sorting

**Objective:** Understand the mathematical concepts behind sorting algorithms.

Topics:

1. Element comparisons.
2. Swapping.
3. Permutations.
4. Inversions.
5. Comparison counting.
6. Input size.
7. Growth functions.
8. Sorting complexity.
9. Best-case analysis.
10. Average-case analysis.
11. Worst-case analysis.
12. Auxiliary space.
13. Recurrence relations.
14. Divide-and-conquer complexity.
15. Lower bounds for comparison sorting.
16. Mathematical performance analysis.

Important concept:

An inversion in an array is a pair of positions \(i<j\) for which:

\[
A[i]>A[j]
\]

Example:

```text
Array = [3, 1, 2]
```

Inversions:

```text
(3, 1)
(3, 2)
```

The number of inversions is 2.

Inversions help measure how far a sequence is from sorted order.

**Conceptual milestone:** Understand how comparisons, inversions and mathematical complexity relate to sorting.

## 📖 Chapter 03 — Bubble Sort

**Objective:** Understand sorting through repeated adjacent comparisons.

Imagine bubbles rising towards the surface of water. 🫧

In Bubble Sort, adjacent elements are compared, and if they are in the wrong order, they are swapped.

After one complete pass, the largest remaining element reaches its correct position at the end.

Topics:

1. Introduction to Bubble Sort.
2. Adjacent comparison.
3. Element swapping.
4. Pass-based sorting.
5. First pass.
6. Subsequent passes.
7. Optimised Bubble Sort.
8. Early termination.
9. Stable sorting behaviour.
10. In-place sorting.
11. Best-case complexity.
12. Average-case complexity.
13. Worst-case complexity.
14. Comparison counting.
15. Swap counting.
16. C++20 implementation.
17. Dry-run analysis.
18. Common mistakes.

**Conceptual milestone:** Implement Bubble Sort and explain why larger elements move towards the end after successive passes.

## 📖 Chapter 04 — Selection Sort

**Objective:** Understand sorting by repeatedly selecting the smallest remaining element.

Imagine you have a collection of numbered cards.

You repeatedly identify the smallest remaining card and place it at the next correct position.

That's Selection Sort.

Topics:

1. Introduction to Selection Sort.
2. Minimum-element identification.
3. Unsorted region.
4. Sorted region.
5. Minimum index.
6. Element swapping.
7. Pass-by-pass sorting.
8. Comparison counting.
9. Swap counting.
10. Stability.
11. In-place behaviour.
12. Best-case complexity.
13. Average-case complexity.
14. Worst-case complexity.
15. C++20 implementation.
16. Dry-run analysis.
17. Bubble Sort comparison.
18. Practical limitations.

**Conceptual milestone:** Understand how Selection Sort progressively expands the sorted portion of an array.

## 📖 Chapter 05 — Insertion Sort

**Objective:** Understand how elements can be inserted into their correct positions within an already sorted portion.

Imagine arranging playing cards in your hand. 🃏

You pick a new card and insert it into the correct position among the cards already arranged.

This is the central idea behind Insertion Sort.

Topics:

1. Introduction to Insertion Sort.
2. Sorted and unsorted regions.
3. Key element.
4. Shifting elements.
5. Correct insertion position.
6. Iterative implementation.
7. Stable behaviour.
8. In-place sorting.
9. Adaptive sorting.
10. Nearly sorted arrays.
11. Best-case complexity.
12. Average-case complexity.
13. Worst-case complexity.
14. Comparison counting.
15. Shift counting.
16. C++20 implementation.
17. Dry-run analysis.
18. Applications.

**Conceptual milestone:** Explain how each new element is inserted into the sorted portion of the array.

## 📖 Chapter 06 — Comparison of Elementary Sorting Algorithms

**Objective:** Understand the differences between Bubble Sort, Selection Sort and Insertion Sort.

Topics:

1. Algorithm comparison.
2. Comparison operations.
3. Swap operations.
4. Shifting operations.
5. Stability.
6. In-place behaviour.
7. Adaptiveness.
8. Best-case performance.
9. Average-case performance.
10. Worst-case performance.
11. Nearly sorted data.
12. Reverse-sorted data.
13. Duplicate elements.
14. Practical performance.
15. Algorithm selection.

**Conceptual milestone:** Select an appropriate elementary sorting algorithm based on input characteristics.

## 📖 Chapter 07 — Merge Sort

**Objective:** Understand sorting through divide and conquer.

Imagine dividing a large collection of unsorted numbers into smaller groups.

You sort the smaller groups and then combine them in the correct order.

This is Merge Sort.

Topics:

1. Introduction to Merge Sort.
2. Divide-and-conquer strategy.
3. Array division.
4. Recursive decomposition.
5. Base case.
6. Merge operation.
7. Two-pointer merging.
8. Temporary arrays.
9. Recursive implementation.
10. Iterative bottom-up Merge Sort.
11. Stability.
12. Auxiliary space.
13. Best-case complexity.
14. Average-case complexity.
15. Worst-case complexity.
16. Recurrence relation.
17. Recursion-tree analysis.
18. C++20 implementation.

Important recurrence:

\[
T(n)=2T(n/2)+O(n)
\]

Therefore:

\[
\boxed{T(n)=O(n\log n)}
\]

**Conceptual milestone:** Understand how dividing and merging produce an efficient sorting algorithm.

## 📖 Chapter 08 — Quick Sort

**Objective:** Understand sorting through partitioning.

Quick Sort chooses a pivot element and rearranges the collection so that elements are placed on appropriate sides of the pivot according to the partitioning rule.

Topics:

1. Introduction to Quick Sort.
2. Divide-and-conquer.
3. Pivot selection.
4. Partitioning.
5. Lomuto partition scheme.
6. Hoare partition scheme.
7. Recursive sorting.
8. Partition boundaries.
9. Pivot placement.
10. Randomised pivot selection.
11. Best-case complexity.
12. Average-case complexity.
13. Worst-case complexity.
14. Recursion depth.
15. Stability.
16. In-place behaviour.
17. C++20 implementation.
18. Dry-run analysis.

**Conceptual milestone:** Understand how partitioning places elements into appropriate regions around a pivot.

## 📖 Chapter 09 — Heap Sort

**Objective:** Understand sorting through heap-based selection.

A heap is a tree-based structure that maintains a special ordering property.

A Max Heap keeps the largest element at its root.

Heap Sort repeatedly extracts the largest element and places it into its final position.

Topics:

1. Introduction to Heap Sort.
2. Binary Heap fundamentals.
3. Max Heap.
4. Min Heap.
5. Array representation.
6. Parent and child indices.
7. Heapify.
8. Building a heap.
9. Extracting maximum.
10. Heap-size reduction.
11. Heap Sort algorithm.
12. In-place sorting.
13. Stability.
14. Complexity analysis.
15. C++20 implementation.
16. Heap Sort versus Quick Sort.
17. Practical applications.

Important index relationships for a zero-indexed array:

\[
Parent(i)=\left\lfloor\frac{i-1}{2}\right\rfloor
\]

\[
LeftChild(i)=2i+1
\]

\[
RightChild(i)=2i+2
\]

**Conceptual milestone:** Understand how a binary heap can be used to sort an array.

## 📖 Chapter 10 — Non-Comparison Sorting Algorithms

**Objective:** Understand sorting algorithms that do not primarily depend on pairwise comparisons.

Not every sorting algorithm needs to compare elements in the same way as Bubble Sort or Merge Sort.

Some algorithms use value ranges, digits or distribution information.

Topics:

1. Introduction to non-comparison sorting.
2. Comparison versus non-comparison sorting.
3. Counting Sort.
4. Frequency arrays.
5. Key-range limitations.
6. Stable Counting Sort.
7. Radix Sort.
8. Least Significant Digit processing.
9. Most Significant Digit processing.
10. Bucket Sort.
11. Bucket distribution.
12. Sorting within buckets.
13. Complexity analysis.
14. Memory trade-offs.
15. Practical limitations.

**Conceptual milestone:** Understand when non-comparison sorting can outperform comparison-based techniques.

## 📖 Chapter 11 — Advanced Sorting Concepts and Algorithm Selection

**Objective:** Understand the properties that distinguish sorting algorithms.

Topics:

1. Stable sorting.
2. Unstable sorting.
3. In-place sorting.
4. Out-of-place sorting.
5. Adaptive sorting.
6. Non-adaptive sorting.
7. Internal sorting.
8. External sorting.
9. Comparison-based sorting.
10. Non-comparison sorting.
11. Sorting lower bounds.
12. Practical algorithm selection.
13. Hybrid sorting.
14. Cache behaviour.
15. Memory consumption.
16. Performance benchmarking.

**Conceptual milestone:** Compare sorting algorithms beyond their Big-O complexity.

## 📖 Chapter 12 — Order Statistics Fundamentals

**Objective:** Understand how to identify elements according to their relative positions in an ordered collection.

Imagine a class of students ranked according to marks.

You may want:

- Highest-scoring student.
- Lowest-scoring student.
- Second-highest score.
- Median score.
- Kth smallest score.

These are order-statistics problems.

Topics:

1. Introduction to order statistics.
2. Minimum element.
3. Maximum element.
4. Second smallest.
5. Second largest.
6. Kth smallest element.
7. Kth largest element.
8. Rank.
9. Median.
10. Percentiles introduction.
11. Sorted-array selection.
12. Sorting-based selection.
13. Complexity analysis.

**Conceptual milestone:** Understand how an element's rank determines its position in an ordered collection.

## 📖 Chapter 13 — Selection Algorithms and Quickselect

**Objective:** Understand how to select an element without fully sorting the entire collection.

Suppose you need the 3rd smallest element.

One approach is to sort the entire array.

But what if we only need one element?

Can we avoid sorting everything?

Quickselect uses partitioning to focus on the portion containing the desired rank.

Topics:

1. Introduction to selection algorithms.
2. Sorting-based selection.
3. Quickselect.
4. Partitioning.
5. Pivot selection.
6. Rank interpretation.
7. Kth smallest element.
8. Kth largest element.
9. Randomised Quickselect.
10. Average-case complexity.
11. Worst-case complexity.
12. Expected linear-time reasoning.
13. Duplicate handling.
14. C++20 implementation.
15. Comparison with sorting.

**Conceptual milestone:** Understand why selection algorithms can avoid fully sorting an array.

## 📖 Chapter 14 — Heap-Based Order Statistics

**Objective:** Understand how heaps support selection problems.

Topics:

1. Heap fundamentals review.
2. Kth largest element.
3. Kth smallest element.
4. Min Heap selection.
5. Max Heap selection.
6. Maintaining a heap of size K.
7. Top K elements.
8. Top K frequent elements.
9. Priority-queue applications.
10. Streaming order statistics.
11. Complexity analysis.
12. Heap-based selection versus Quickselect.

**Conceptual milestone:** Select elements efficiently using appropriately sized heaps.

## 📖 Chapter 15 — Sorting and Order Statistics Problem-Solving Patterns

**Objective:** Recognise sorting and selection techniques in unfamiliar problems.

Topics:

1. Sorting before searching.
2. Sorting plus two pointers.
3. Sorting plus greedy algorithms.
4. Sorting intervals.
5. Sorting custom objects.
6. Frequency-based ordering.
7. Inversion counting.
8. Kth-element problems.
9. Median problems.
10. Top K problems.
11. Partial sorting.
12. Custom comparator problems.
13. Coordinate compression introduction.
14. Brute-force versus optimised approaches.
15. Complexity analysis.

**Conceptual milestone:** Combine sorting and selection techniques with other algorithmic patterns.

## 📖 Chapter 16 — Sorting in Systems Engineering and Real Applications

**Objective:** Connect sorting algorithms with practical computing systems.

Topics:

1. Database sorting.
2. External sorting.
3. File sorting.
4. Log ordering.
5. Event ordering.
6. Memory-efficient sorting.
7. Sorting large datasets.
8. Distributed sorting concepts.
9. Parallel sorting introduction.
10. Cache locality.
11. Data-processing pipelines.
12. Benchmarking.
13. Performance trade-offs.
14. Sorting in native C++ systems.

**Conceptual milestone:** Understand how sorting algorithms are used in real-world software systems.

## 📖 Chapter 17 — Sorting Correctness, Complexity and Debugging

**Objective:** Develop mathematical and engineering confidence.

Topics:

1. Sorting correctness.
2. Ordering invariants.
3. Permutation preservation.
4. Stability verification.
5. Comparison counting.
6. Swap counting.
7. Best-case analysis.
8. Average-case analysis.
9. Worst-case analysis.
10. Auxiliary-space analysis.
11. Recurrence relations.
12. Sorting lower bounds.
13. Integer overflow.
14. Partition errors.
15. Merge errors.
16. Index boundaries.
17. Duplicate handling.
18. Debugging.
19. Testing strategies.

**Conceptual milestone:** Explain why sorting algorithms are correct and analyse their performance independently.

## 📖 Chapter 18 — Sorting Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent sorting and order-statistics ability.

Activities:

1. Bubble Sort implementation.
2. Selection Sort implementation.
3. Insertion Sort implementation.
4. Merge Sort implementation.
5. Quick Sort implementation.
6. Heap Sort implementation.
7. Counting Sort implementation.
8. Radix Sort implementation.
9. Bucket Sort implementation.
10. Quickselect implementation.
11. Kth-element problems.
12. Top K problems.
13. Stability analysis.
14. Complexity derivation.
15. Sorting benchmarks.
16. Correctness proofs.
17. AKTU-style questions.
18. GATE-style questions.
19. Coding interview problems.
20. Engineering challenge.

**Conceptual milestone:** Independently select, implement, evaluate and optimise sorting and selection algorithms.

---

# 🧩 3. Fundamental Concepts You Must Understand

## 3.1 What Is an Element?

An element is an individual item stored in a collection.

Example:

```text id="11w2qd"
[40, 10, 30, 20, 50]
```

The individual elements are:

```text id="9zftn1"
40
10
30
20
50
```

A sorting algorithm rearranges these elements according to a chosen ordering rule.

## 3.2 What Is a Comparison?

A comparison determines the relative order of two elements.

Example:

\[
10<40
\]

Therefore, 10 should appear before 40 in ascending order.

In C++:

```cpp id="6bq0zc"
if (a < b) {
    // a comes before b
}
```

Comparisons are fundamental to comparison-based sorting algorithms.

## 3.3 What Is a Swap?

A swap exchanges the positions of two elements.

Example:

```text id="d77e3f"
Before:

[40, 10]

After:

[10, 40]
```

C++:

```cpp id="q5t0gc"
swap(a, b);
```

## 3.4 What Is a Sorted Sequence?

A sequence is sorted in ascending order when every element is less than or equal to the next element.

For:

\[
A=[a_0,a_1,\ldots,a_{n-1}]
\]

Ascending order requires:

\[
a_i\le a_{i+1}
\]

for all valid adjacent positions.

---

# 🫧 4. Bubble Sort — Understanding Sorting Through Adjacent Swaps

Let's start with Bubble Sort.

Consider:

```text id="2h6z6v"
[5, 3, 8, 1, 2]
```

Our objective is ascending order.

## 4.1 First Pass

Compare adjacent elements.

```text id="t1w0aj"
5 and 3

5 > 3

Swap.
```

Array:

```text id="s3ryne"
[3, 5, 8, 1, 2]
```

Next:

```text id="j9gh42"
5 and 8

5 < 8

No swap.
```

Next:

```text id="r0s9do"
8 and 1

8 > 1

Swap.
```

Array:

```text id="p5f0bi"
[3, 5, 1, 8, 2]
```

Next:

```text id="m4wdlb"
8 and 2

8 > 2

Swap.
```

Array:

```text id="7rpgqj"
[3, 5, 1, 2, 8]
```

After the first pass, the largest element is at the end.

## 4.2 Complete Bubble Sort Implementation

```cpp id="j7i6yu"
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

void bubbleSort(vector<int>& arr) {

    int n = static_cast<int>(arr.size());

    for (int i = 0; i < n - 1; i++) {

        bool swapped = false;

        for (int j = 0; j < n - i - 1; j++) {

            if (arr[j] > arr[j + 1]) {

                swap(arr[j], arr[j + 1]);

                swapped = true;
            }
        }

        if (!swapped) {
            break;
        }
    }
}

int main() {

    vector<int> arr = {5, 3, 8, 1, 2};

    bubbleSort(arr);

    for (int x : arr) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text id="3nq1uv"
1 2 3 5 8
```

## 4.3 Complexity

Best case with early termination:

\[
O(n)
\]

Average case:

\[
O(n^2)
\]

Worst case:

\[
O(n^2)
\]

Auxiliary space:

\[
O(1)
\]

Bubble Sort is stable when equal elements are not swapped unnecessarily.

---

# 🎯 5. Selection Sort — Selecting the Minimum Element

Consider:

```text id="v4pfxk"
[64, 25, 12, 22, 11]
```

We need ascending order.

The first step is to identify the smallest element.

The smallest value is 11.

Swap it with the first element.

```text id="18s9dv"
[11, 25, 12, 22, 64]
```

Now the first position is correct.

Next, search the remaining unsorted region.

The smallest remaining element is 12.

```text id="xv4g5n"
[11, 12, 25, 22, 64]
```

Continue until the array is sorted.

## C++20 Implementation

```cpp id="4pg8k5"
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

void selectionSort(vector<int>& arr) {

    int n = static_cast<int>(arr.size());

    for (int i = 0; i < n - 1; i++) {

        int minIndex = i;

        for (int j = i + 1; j < n; j++) {

            if (arr[j] < arr[minIndex]) {
                minIndex = j;
            }
        }

        if (minIndex != i) {
            swap(arr[i], arr[minIndex]);
        }
    }
}

int main() {

    vector<int> arr = {64, 25, 12, 22, 11};

    selectionSort(arr);

    for (int x : arr) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text id="z9hqnt"
11 12 22 25 64
```

Complexity:

\[
Best=Average=Worst=O(n^2)
\]

Auxiliary space:

\[
O(1)
\]

Standard Selection Sort is not stable in its usual swapping implementation.

---

# 🃏 6. Insertion Sort — Sorting Like Playing Cards

Imagine arranging playing cards.

You already have some cards in sorted order.

You pick a new card and insert it into its correct position.

That's Insertion Sort.

Consider:

```text id="5d8e4n"
[5, 3, 8, 1, 2]
```

Initially, consider the first element sorted.

```text id="jfhc4s"
[5] | [3, 8, 1, 2]
```

Take 3.

Since 3 is smaller than 5, shift 5 to the right.

Insert 3.

```text id="9pvbr3"
[3, 5] | [8, 1, 2]
```

Take 8.

It is already in the correct position.

```text id="o5c8sd"
[3, 5, 8] | [1, 2]
```

Take 1.

Shift larger elements and insert 1 at the beginning.

```text id="9c4bwr"
[1, 3, 5, 8] | [2]
```

Finally, insert 2.

```text id="jv0qfp"
[1, 2, 3, 5, 8]
```

## C++20 Implementation

```cpp id="q0k2gh"
#include <iostream>
#include <vector>
using namespace std;

void insertionSort(vector<int>& arr) {

    int n = static_cast<int>(arr.size());

    for (int i = 1; i < n; i++) {

        int key = arr[i];

        int j = i - 1;

        while (j >= 0 && arr[j] > key) {

            arr[j + 1] = arr[j];

            j--;
        }

        arr[j + 1] = key;
    }
}

int main() {

    vector<int> arr = {5, 3, 8, 1, 2};

    insertionSort(arr);

    for (int x : arr) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text id="q18b1e"
1 2 3 5 8
```

Complexity:

Best case:

\[
O(n)
\]

Average case:

\[
O(n^2)
\]

Worst case:

\[
O(n^2)
\]

Auxiliary space:

\[
O(1)
\]

Insertion Sort is stable when elements are shifted only when they are strictly greater than the key.

---

# ⚖️ 7. Comparison of Elementary Sorting Algorithms

| Property | Bubble Sort | Selection Sort | Insertion Sort |
|---|---|---|---|
| Best-case time | O(n) with early exit | O(n²) | O(n) |
| Average time | O(n²) | O(n²) | O(n²) |
| Worst-case time | O(n²) | O(n²) | O(n²) |
| Auxiliary space | O(1) | O(1) | O(1) |
| Stable | Yes, with standard strict comparison | Usually no | Yes, with standard shifting |
| Adaptive | Yes, with early exit | No | Yes |
| Main operation | Adjacent swaps | Minimum selection | Shifting |

Important observations:

- Bubble Sort performs adjacent comparisons and swaps.
- Selection Sort minimises the number of swaps in its standard implementation.
- Insertion Sort is useful for small or nearly sorted collections.

---

# 🧩 8. Divide and Conquer — The Foundation of Merge Sort

Before learning Merge Sort, understand an important algorithm-design technique.

**Divide and Conquer** means:

1. Divide a large problem into smaller subproblems.
2. Solve the smaller subproblems.
3. Combine their results.

Imagine cleaning a huge room.

Instead of cleaning everything simultaneously, divide the room into smaller sections.

Clean each section.

Finally, the entire room becomes clean.

The same principle applies to algorithms.

Merge Sort uses this strategy.

---

# 🔀 9. Merge Sort — Divide, Sort and Combine

Consider:

```text id="0v2krd"
[8, 3, 5, 1, 9, 2, 7, 4]
```

## 9.1 Divide

Split the array:

```text id="3q0tdh"
[8, 3, 5, 1]       [9, 2, 7, 4]
```

Split again:

```text id="j9e9ik"
[8, 3] [5, 1]      [9, 2] [7, 4]
```

Continue until each group contains one element.

```text id="u8h3qk"
[8] [3] [5] [1] [9] [2] [7] [4]
```

A single element is already sorted.

## 9.2 Merge

Merge smaller sorted groups.

```text id="9x6c8p"
[3, 8] [1, 5]      [2, 9] [4, 7]
```

Merge again:

```text id="h9c0xs"
[1, 3, 5, 8]       [2, 4, 7, 9]
```

Final merge:

```text id="p7hx9q"
[1, 2, 3, 4, 5, 7, 8, 9]
```

## 9.3 C++20 Implementation

```cpp id="r2j3xf"
#include <iostream>
#include <vector>
using namespace std;

void merge(
    vector<int>& arr,
    int left,
    int mid,
    int right
) {

    vector<int> temp;

    int i = left;
    int j = mid + 1;

    while (i <= mid && j <= right) {

        if (arr[i] <= arr[j]) {
            temp.push_back(arr[i]);
            i++;
        }
        else {
            temp.push_back(arr[j]);
            j++;
        }
    }

    while (i <= mid) {
        temp.push_back(arr[i]);
        i++;
    }

    while (j <= right) {
        temp.push_back(arr[j]);
        j++;
    }

    for (int k = 0; k < static_cast<int>(temp.size()); k++) {
        arr[left + k] = temp[k];
    }
}

void mergeSort(
    vector<int>& arr,
    int left,
    int right
) {

    if (left >= right) {
        return;
    }

    int mid = left + (right - left) / 2;

    mergeSort(arr, left, mid);

    mergeSort(arr, mid + 1, right);

    merge(arr, left, mid, right);
}

int main() {

    vector<int> arr = {8, 3, 5, 1, 9, 2, 7, 4};

    mergeSort(arr, 0, static_cast<int>(arr.size()) - 1);

    for (int x : arr) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text id="b13pfx"
1 2 3 4 5 7 8 9
```

## 9.4 Complexity Analysis

Merge Sort divides the array into two halves.

Its recurrence is:

\[
T(n)=2T(n/2)+O(n)
\]

The two recursive calls process half the input each.

The merge operation takes linear time.

Therefore:

\[
\boxed{O(n\log n)}
\]

Auxiliary space:

\[
\boxed{O(n)}
\]

Standard Merge Sort is stable when equal elements are merged while preserving their original relative order.

---

# ⚡ 10. Quick Sort — Sorting Through Partitioning

Quick Sort also uses divide and conquer.

However, its main operation is partitioning rather than merging.

Consider:

```text id="ubp5p6"
[8, 3, 5, 1, 9, 2, 7, 4]
```

Choose a pivot.

For illustration, choose 4.

Partition the array so that:

- Values smaller than the pivot are placed on its left.
- Values larger than the pivot are placed on its right.

One possible partition arrangement:

```text id="o8a0rz"
[3, 1, 2]  4  [9, 8, 7, 5]
```

Then recursively sort the left and right regions.

The final result:

```text id="7ps9tw"
[1, 2, 3, 4, 5, 7, 8, 9]
```

The exact intermediate arrangement depends on the partition scheme.

## 10.1 Pivot Selection

The pivot can be selected using different strategies:

- First element.
- Last element.
- Middle element.
- Random element.
- Median-of-three.

Poor pivot selection can produce unbalanced partitions.

## 10.2 Complexity

Best case:

\[
O(n\log n)
\]

Average case:

\[
O(n\log n)
\]

Worst case:

\[
O(n^2)
\]

The worst case occurs when partitions repeatedly become highly unbalanced.

Quick Sort is generally not stable.

Its auxiliary-space requirements depend on partition implementation and recursion depth.

---

# 🌳 11. Heap Sort — Sorting Using a Binary Heap

A heap is a complete binary tree that satisfies a heap-order property.

## 11.1 Max Heap

Every parent node is greater than or equal to its children.

Example:

```text id="n8d7ce"
          90
        /    \
      70      60
     /  \    /  \
   40   50  20   30
```

The largest element is at the root.

Heap Sort uses this property to repeatedly place the maximum element at the end of the array.

## 11.2 Array Representation

For zero-indexed arrays:

\[
Left(i)=2i+1
\]

\[
Right(i)=2i+2
\]

\[
Parent(i)=\lfloor(i-1)/2\rfloor
\]

## 11.3 Heap Sort Process

1. Build a Max Heap.
2. Swap the root with the final element.
3. Reduce the heap size.
4. Restore the heap property.
5. Repeat until sorted.

## 11.4 Complexity

Building a heap:

\[
O(n)
\]

Each extraction and heap restoration:

\[
O(\log n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

Auxiliary space:

\[
O(1)
\]

Standard in-place Heap Sort is not stable.

---

# 🔢 12. Non-Comparison Sorting

Comparison-based algorithms determine ordering by comparing pairs of elements.

But some algorithms use other information.

These are called non-comparison sorting algorithms.

## 12.1 Counting Sort

Counting Sort is useful when elements belong to a manageable integer range.

Example:

```text id="z9j0td"
[4, 2, 2, 8, 3, 3, 1]
```

Count occurrences:

```text id="2j94wg"
1 → 1
2 → 2
3 → 2
4 → 1
8 → 1
```

Reconstruct:

```text id="ptx3uv"
[1, 2, 2, 3, 3, 4, 8]
```

A standard frequency-based implementation can achieve:

\[
O(n+k)
\]

Where:

- \(n\) = number of input elements.
- \(k\) = size of the value range.

A stable Counting Sort typically uses cumulative counts and an output array.

## 12.2 Radix Sort

Radix Sort processes numbers digit by digit.

Example:

```text id="s67h9r"
170, 45, 75, 90, 802, 24, 2, 66
```

In Least Significant Digit Radix Sort:

1. Sort by units digit.
2. Sort by tens digit.
3. Sort by hundreds digit.

Each digit pass must use a stable sorting procedure to preserve the ordering established by previous passes.

## 12.3 Bucket Sort

Bucket Sort distributes elements into buckets according to their values.

Then individual buckets are sorted and combined.

It can perform well when data is distributed suitably across buckets.

Its performance depends on the distribution and the algorithm used to sort each bucket.

---

# 📊 13. Sorting Algorithm Comparison

| Algorithm | Best | Average | Worst | Auxiliary Space | Stable |
|---|---:|---:|---:|---:|---|
| Bubble Sort | O(n) | O(n²) | O(n²) | O(1) | Yes |
| Selection Sort | O(n²) | O(n²) | O(n²) | O(1) | Usually No |
| Insertion Sort | O(n) | O(n²) | O(n²) | O(1) | Yes |
| Merge Sort | O(n log n) | O(n log n) | O(n log n) | O(n) | Yes |
| Quick Sort | O(n log n) | O(n log n) | O(n²) | O(log n) average recursion | No |
| Heap Sort | O(n log n) | O(n log n) | O(n log n) | O(1) | No |
| Counting Sort | O(n+k) | O(n+k) | O(n+k) | O(n+k) typical stable implementation | Yes |
| Radix Sort | O(d(n+k)) | O(d(n+k)) | O(d(n+k)) | Depends on implementation | Yes with stable passes |

Here:

- \(n\) = number of elements.
- \(k\) = relevant value range or digit-base size, depending on the algorithm.
- \(d\) = number of processed digits.

The Quick Sort space figure is a typical average recursion-stack bound, not a universal guarantee for every implementation.

---

# 🏆 14. Order Statistics — Finding the Kth Element

Now let's move beyond ordinary sorting.

Suppose:

```text id="8y2xrk"
Marks:

[70, 20, 90, 40, 60]
```

Sorted:

```text id="2u3g8r"
[20, 40, 60, 70, 90]
```

The smallest element is:

\[
20
\]

The largest element is:

\[
90
\]

The third smallest element is:

\[
60
\]

The third largest element is:

\[
60
\]

These are order-statistics questions.

## 14.1 What Is an Order Statistic?

An order statistic identifies an element based on its position in the sorted ordering of a collection.

Examples:

- First smallest.
- Second smallest.
- Kth smallest.
- Median.
- Kth largest.

## 14.2 Kth Smallest

For:

```text id="3r5l2e"
[8, 3, 5, 1, 9]
```

Sorted:

```text id="9a9f08"
[1, 3, 5, 8, 9]
```

The third smallest element is:

\[
5
\]

## 14.3 Kth Largest

The same array:

```text id="h0v2cj"
[1, 3, 5, 8, 9]
```

The second largest element is:

\[
8
\]

Be careful with indexing.

For a collection of \(n\) elements:

\[
Kth\ Largest = (n-k+1)th\ Smallest
\]

This relationship assumes one-based ranks and counts duplicate occurrences as separate positions.

---

# 🎯 15. Quickselect — Selecting Without Fully Sorting

Suppose you need the third smallest element.

One approach is:

1. Sort the entire array.
2. Return the element at index 2.

But sorting everything may be unnecessary.

Quickselect uses partitioning to focus only on the part containing the desired rank.

## Basic Idea

1. Select a pivot.
2. Partition the array.
3. Determine the pivot's final position.
4. Compare that position with the required rank.
5. Continue only in the relevant partition.

Expected time complexity:

\[
O(n)
\]

Worst-case complexity:

\[
O(n^2)
\]

Quickselect is an important selection algorithm because it can find an order statistic without fully sorting the collection.

---

# 🏗️ 16. Heap-Based Order Statistics

Heaps can also solve Kth-element problems.

Suppose we want the K largest elements.

One strategy is to maintain a Min Heap containing only K elements.

For each new element:

1. Insert it if the heap contains fewer than K elements.
2. Otherwise, compare it with the smallest heap element.
3. Replace the smallest element if the new value is larger.

At the end, the heap contains the K largest elements.

A typical implementation has:

\[
O(n\log k)
\]

time complexity and:

\[
O(k)
\]

auxiliary space.

This is useful when K is small compared with the input size.

---

# 🧠 17. Sorting Problem-Solving Patterns

Sorting becomes especially powerful when combined with other techniques.

Important patterns:

## Pattern 1 — Sorting + Two Pointers

Sort an array and use two pointers to search for pairs satisfying a condition.

Applications:

- Two Sum in a sorted array.
- Pair with a given difference.
- Three Sum.
- Closest pair problems.

## Pattern 2 — Sorting + Greedy

Sort tasks according to a useful criterion.

Applications:

- Activity selection.
- Interval scheduling.
- Minimum platforms.
- Job sequencing.

## Pattern 3 — Sorting + Binary Search

Sort the data and perform efficient searches.

Applications:

- Search insertion position.
- Finding boundaries.
- Counting elements in ranges.
- Searching for candidate values.

## Pattern 4 — Sorting + Order Statistics

Sort the array and inspect a required rank.

Applications:

- Median.
- Kth smallest.
- Kth largest.
- Ranking.

## Pattern 5 — Frequency-Based Sorting

Use frequency information to organise values.

Applications:

- Sort by frequency.
- Top K frequent elements.
- Character frequency ordering.

---

# ⚙️ 18. C++20 Standard Sorting Tools

C++ provides efficient standard-library algorithms.

Important header:

```cpp
#include <algorithm>
```

## 18.1 std::sort

```cpp id="y2j3f7"
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {

    vector<int> arr = {5, 2, 8, 1, 3};

    sort(arr.begin(), arr.end());

    for (int x : arr) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text
1 2 3 5 8
```

`std::sort` sorts using the specified ordering and provides O(n log n) comparison complexity.

## 18.2 Descending Order

```cpp id="d7p8q0"
sort(arr.begin(), arr.end(), greater<int>());
```

## 18.3 stable_sort

```cpp id="j0q1ns"
stable_sort(arr.begin(), arr.end());
```

`std::stable_sort` preserves the relative ordering of equivalent elements.

## 18.4 Custom Comparator

Suppose we have student records.

```cpp id="6k7s4m"
struct Student {
    string name;
    int marks;
};
```

Sort by marks in descending order:

```cpp id="g1r5z9"
sort(students.begin(), students.end(),
    [](const Student& a, const Student& b) {
        return a.marks > b.marks;
    }
);
```

A comparator must provide a strict weak ordering.

Do not use `<=` in place of `<` for an ordinary ascending comparator.

---

# 📐 19. Sorting Correctness and Mathematical Reasoning

A sorting algorithm must satisfy two fundamental properties.

## Property 1 — Ordering

The final sequence must obey the requested ordering.

For ascending order:

\[
A[i]\le A[i+1]
\]

for all valid adjacent positions.

## Property 2 — Permutation Preservation

The algorithm must preserve the original collection of elements.

It may change their positions, but it must not:

- Lose elements.
- Invent elements.
- Duplicate elements accidentally.

Example:

Original:

```text
[5, 2, 8, 1]
```

Correct sorted result:

```text
[1, 2, 5, 8]
```

Incorrect result:

```text
[1, 2, 5, 9]
```

The second result is ordered, but it is not a valid sorting result because the original value 8 disappeared and 9 appeared.

Both properties are required.

---

# 🧪 20. Important Edge Cases and Common Mistakes

Always test:

1. Empty arrays.
2. Single-element arrays.
3. Already sorted arrays.
4. Reverse-sorted arrays.
5. Duplicate elements.
6. All elements equal.
7. Negative numbers.
8. Very large values.
9. Very small values.
10. Large input sizes.
11. Odd-sized arrays.
12. Even-sized arrays.
13. Invalid K values.
14. Integer-overflow conditions.
15. Incorrect comparator behaviour.

Common mistakes include:

- Incorrect loop boundaries.
- Incorrect merge indices.
- Incorrect pivot placement.
- Incorrect heap child indices.
- Confusing Kth smallest with Kth largest.
- Forgetting duplicate values.
- Incorrectly analysing auxiliary space.
- Assuming Quick Sort always runs in O(n log n).
- Assuming every sorting algorithm is stable.
- Using an invalid comparator.

---

# 💻 21. C++20 Programming Standards

C++20 is the primary implementation language.

Important headers:

```cpp id="v6b4mk"
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <queue>
#include <functional>
#include <random>
#include <utility>
```

Important tools:

| Tool | Purpose |
|---|---|
| `sort()` | General sorting |
| `stable_sort()` | Stable sorting |
| `partial_sort()` | Sort a selected portion |
| `nth_element()` | Place the element that would occupy a given sorted position |
| `is_sorted()` | Check whether a range is sorted |
| `greater<T>()` | Descending comparator |
| `priority_queue` | Heap-based selection |

Understand the algorithm before depending on the library implementation.

---

# 🐍 22. Python Reference Implementations

Python provides convenient sorting tools.

## Ascending Sort

```python id="a5f9n2"
arr = [5, 2, 8, 1, 3]

arr.sort()

print(arr)
```

Output:

```text
[1, 2, 3, 5, 8]
```

## Descending Sort

```python id="x8v3q1"
arr.sort(reverse=True)
```

## Creating a Sorted Copy

```python id="h4j7k2"
arr = [5, 2, 8, 1, 3]

result = sorted(arr)

print(result)
```

The original list remains unchanged.

## Custom Sorting

```python id="m9r2f6"
students = [
    ("Aman", 85),
    ("Rahul", 92),
    ("Sneha", 78)
]

students.sort(key=lambda student: student[1], reverse=True)

print(students)
```

Python's sorting is stable.

---

# 🎓 23. Four Integrated Learning Perspectives

## 23.1 AKTU Examination Preparation

Prepare:

- Sorting definitions.
- Bubble Sort.
- Selection Sort.
- Insertion Sort.
- Merge Sort.
- Quick Sort.
- Heap Sort.
- Counting Sort.
- Radix Sort.
- Sorting comparisons.
- Stability.
- Complexity analysis.
- Order statistics.

Practise algorithm tracing, diagrams, pseudocode, numerical exercises and programming questions.

## 23.2 GATE Preparation

Develop analytical skills through:

- Comparison counting.
- Sorting pass tracing.
- Inversion counting.
- Recurrence relations.
- Sorting lower bounds.
- Stability analysis.
- Partitioning.
- Heap construction.
- Order-statistics reasoning.
- Quickselect complexity.
- Best, average and worst cases.

Practise MCQ, MSQ and NAT formats.

## 23.3 Industry and LeetCode Preparation

Practise:

- Sort an Array.
- Merge Sorted Arrays.
- Sort Colors.
- Kth Largest Element.
- Top K Frequent Elements.
- Kth Smallest Element.
- Find Median from Data Stream.
- Count Inversions.
- Merge Intervals.
- Largest Number.
- Meeting Rooms.
- Wiggle Sort.
- Relative Sort Array.

Progress through Easy, Medium and Hard problems.

## 23.4 Systems Engineering and Open Source

Understand sorting in:

- Database processing.
- File systems.
- Log processing.
- Data pipelines.
- Native C++ applications.
- Memory-sensitive applications.
- Distributed processing.
- Event ordering.
- Performance benchmarking.
- Large-scale data processing.

---

# 🧪 24. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Sorting fundamentals.
- Algorithm properties.
- Stability.
- In-place sorting.
- Comparison-based sorting.
- Order statistics.

## A2 — Mathematical Test

Evaluate:

- Comparison counting.
- Inversion counting.
- Complexity derivations.
- Recurrence relations.
- Sorting lower bounds.
- Kth-element calculations.

## A3 — Implementation Test

Evaluate:

- Bubble Sort.
- Selection Sort.
- Insertion Sort.
- Merge Sort.
- Quick Sort.
- Heap Sort.
- Counting Sort.
- Quickselect.

## A4 — Problem-Solving Test

Evaluate:

- Brute-force development.
- Algorithm selection.
- Sorting-based optimisation.
- Kth-element problems.
- Top K problems.
- Unfamiliar problem solving.

## A5 — Engineering Challenge

Evaluate:

- Correctness.
- Code quality.
- Memory usage.
- Benchmarking.
- Performance.
- Testing.
- Algorithm selection.
- Engineering documentation.

---

# 📊 25. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied sorting |
| L1 | Concepts Understood | Can explain fundamental sorting algorithms |
| L2 | Implementation Completed | Can implement major sorting algorithms |
| L3 | Standard Problems Solved | Can solve familiar sorting problems |
| L4 | Unfamiliar Problems Solved | Can apply selection and advanced sorting patterns |
| L5 | Advanced Mastery Demonstrated | Can design, benchmark and analyse sorting systems |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 26. Problem Bank and Practice Requirements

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
4. Input and output.
5. Constraints.
6. Brute-force intuition.
7. Brute-force C++ implementation.
8. Complexity analysis.
9. Bottleneck identification.
10. Optimised approach.
11. Optimised C++ implementation.
12. Detailed dry run.
13. Correctness explanation.
14. Time and space complexity.
15. Edge cases.
16. Common mistakes.
17. Alternative approaches where useful.
18. Related variations.
19. Independent challenge.

Problems should be curated, deduplicated and tagged.

---

# 🏗️ 27. Engineering Challenge — Build a Sorting and Selection Laboratory

**Project Name:** SortCore — Sorting and Order Statistics Engine

## Objective

Build a C++20 application that implements, compares and benchmarks multiple sorting and selection algorithms.

## Required Features

1. Implement Bubble Sort.
2. Implement Selection Sort.
3. Implement Insertion Sort.
4. Implement Merge Sort.
5. Implement Quick Sort.
6. Implement Heap Sort.
7. Implement Counting Sort.
8. Implement Quickselect.
9. Support ascending sorting.
10. Support descending sorting.
11. Support duplicate elements.
12. Support negative values where applicable.
13. Find minimum and maximum.
14. Find Kth smallest.
15. Find Kth largest.
16. Measure execution time.
17. Count comparisons where practical.
18. Validate sorting correctness.

## Advanced Features

1. Implement Radix Sort.
2. Implement Bucket Sort.
3. Add custom comparators.
4. Add stable sorting demonstrations.
5. Add inversion counting.
6. Add top K selection.
7. Compare sorting algorithms.
8. Generate random datasets.
9. Benchmark different input distributions.
10. Compare with `std::sort`.
11. Compare with `std::nth_element`.
12. Analyse memory usage.

## Engineering Questions

After completing the project, answer:

- Why does sorting make some searching problems easier?
- Why is Insertion Sort effective on nearly sorted data?
- Why does Merge Sort require additional memory in a typical array implementation?
- Why can Quick Sort become O(n²)?
- Why does Heap Sort guarantee O(n log n) worst-case time?
- Why can Counting Sort outperform comparison-based sorting?
- Why does Counting Sort become impractical when the value range is extremely large?
- Why is stability important when sorting records by multiple fields?
- Why can Quickselect find a Kth element without sorting everything?
- Why can a small heap be useful for Top K problems?

The project should demonstrate algorithmic understanding, mathematical analysis and practical engineering ability.

---

# 📁 28. Suggested Repository Organisation

```text id="r5k2vx"
15-sorting-algorithms-and-order-statistics/
│
├── README.md
│
├── concepts/
│   ├── sorting-fundamentals.md
│   ├── mathematical-foundations.md
│   ├── bubble-sort.md
│   ├── selection-sort.md
│   ├── insertion-sort.md
│   ├── elementary-sorting-comparison.md
│   ├── merge-sort.md
│   ├── quick-sort.md
│   ├── heap-sort.md
│   ├── non-comparison-sorting.md
│   ├── advanced-sorting-concepts.md
│   ├── order-statistics.md
│   ├── quickselect.md
│   ├── heap-based-selection.md
│   ├── sorting-problem-solving-patterns.md
│   ├── sorting-systems-applications.md
│   └── correctness-complexity-and-debugging.md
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

# 🧠 29. Independent Learning Rules

Follow these rules throughout the module.

1. Understand ordering before studying sorting algorithms.
2. Master comparisons and swaps.
3. Understand Bubble Sort manually.
4. Understand Selection Sort manually.
5. Understand Insertion Sort through the playing-card analogy.
6. Compare elementary algorithms.
7. Understand divide and conquer before Merge Sort.
8. Understand partitioning before Quick Sort.
9. Understand binary heaps before Heap Sort.
10. Understand value ranges before Counting Sort.
11. Understand stable digit passes before Radix Sort.
12. Understand algorithm properties beyond Big-O.
13. Distinguish stable and unstable sorting.
14. Distinguish in-place and out-of-place sorting.
15. Understand order statistics.
16. Distinguish Kth smallest from Kth largest.
17. Understand Quickselect.
18. Understand heap-based selection.
19. Develop brute-force solutions first.
20. Benchmark algorithms using suitable inputs.
21. Test duplicate and extreme values.
22. Explain algorithm correctness.
23. Analyse auxiliary memory.
24. Solve unfamiliar problems independently.

---

# 🏁 30. Module Completion Criteria

You can consider Module 15 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain sorting.
- [ ] Understand ordering rules.
- [ ] Explain comparison-based sorting.
- [ ] Understand Bubble Sort.
- [ ] Understand Selection Sort.
- [ ] Understand Insertion Sort.
- [ ] Explain Merge Sort.
- [ ] Explain Quick Sort.
- [ ] Understand Heap Sort.
- [ ] Explain Counting Sort.
- [ ] Understand Radix Sort.
- [ ] Understand stability.
- [ ] Understand in-place sorting.
- [ ] Explain order statistics.
- [ ] Understand Quickselect.

## Programming Ability

- [ ] Implement Bubble Sort.
- [ ] Implement Selection Sort.
- [ ] Implement Insertion Sort.
- [ ] Implement Merge Sort.
- [ ] Implement Quick Sort.
- [ ] Implement Heap Sort.
- [ ] Implement Counting Sort.
- [ ] Implement Radix Sort.
- [ ] Implement Quickselect.
- [ ] Solve Kth-element problems.
- [ ] Use C++20 sorting utilities.
- [ ] Implement custom comparators.

## Algorithmic Understanding

- [ ] Derive sorting complexity.
- [ ] Understand inversions.
- [ ] Analyse sorting stability.
- [ ] Understand divide and conquer.
- [ ] Understand partitioning.
- [ ] Understand heap construction.
- [ ] Analyse sorting lower bounds.
- [ ] Solve order-statistics problems.
- [ ] Recognise sorting-based patterns.
- [ ] Select appropriate algorithms.

## Engineering Ability

- [ ] Write maintainable C++20 code.
- [ ] Handle edge cases.
- [ ] Test sorting correctness.
- [ ] Benchmark sorting algorithms.
- [ ] Analyse memory usage.
- [ ] Explain performance trade-offs.
- [ ] Complete SortCore.
- [ ] Demonstrate A1–A5 mastery.

---

# 🚀 31. Final Mission — Become an Algorithm Designer

Sorting is one of the most fundamental operations in computer science.

But knowing how to arrange numbers is only the beginning.

A beginner knows how to sort an array.

A programmer knows how to implement Bubble Sort, Merge Sort and Quick Sort.

A computer scientist understands comparisons, permutations, stability, recurrence relations and order statistics.

An engineer knows how to select a suitable sorting algorithm based on input characteristics, memory constraints and performance requirements.

Your mission is to develop all four levels.

Remember:

- Bubble Sort uses adjacent comparisons.
- Selection Sort repeatedly selects the minimum.
- Insertion Sort inserts elements into a sorted region.
- Merge Sort divides and combines.
- Quick Sort partitions around a pivot.
- Heap Sort uses heap properties.
- Counting Sort uses frequencies.
- Radix Sort processes digits.
- Quickselect finds order statistics without fully sorting the input.

**Don't just arrange data. Understand the mathematics behind the arrangement.** 🧠

**Don't just memorise sorting algorithms. Understand their trade-offs.** ⚙️

**Don't just find the Kth element. Understand why you don't always need to sort everything.** 🚀

---

# 🎯 Module 15 Begins Here

**First Learning Chapter:**

## Chapter 01 — Introduction to Sorting and Data Ordering

Your first mission is to understand what sorting means, why computers need ordered data, how comparison-based ordering works and what makes a sorting algorithm correct.

We'll begin with simple number arrangements and gradually develop the mathematical and programming foundations needed for advanced sorting algorithms. 💻
