# 📘 Module 14 — Searching Algorithms & Binary Search Patterns

> **Stage III — Algorithm Design & Optimisation** ⚙️  
> **Module Number:** 14  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand searching algorithms, mathematical search-space reduction, Binary Search patterns and their applications in algorithm design and systems engineering.

---

# 🧠 1. Welcome to the World of Searching Algorithms

Imagine you have a mathematics textbook containing 500 pages. 📚

Your teacher asks you:

**"Find the topic of Quadratic Equations."**

How would you find it?

You might start from page 1, inspect every page and continue until you find the topic.

But there's a better approach.

You could open the index, identify the topic and jump directly to its page.

Both approaches solve the same problem, but their efficiency is different.

This is exactly what searching algorithms are about.

## 1.1 What Is Searching?

Searching is the process of locating a particular element, record or piece of information inside a collection of data.

The element we want to find is called the **Target** or **Search Key**.

Example:

```text
Array:

[10, 20, 30, 40, 50, 60, 70]

Target = 40
```

Our objective is to determine:

- Whether 40 exists.
- Where 40 is located.
- What to return if 40 does not exist.

Expected result:

```text
Element found at index 3.
```

Remember that array indexing starts from zero in C++.

## 1.2 Why Do We Need Searching Algorithms?

Computers frequently need to locate information.

Examples:

| Application | Searching Requirement |
|---|---|
| Student Management System 🎓 | Find a student using roll number |
| Banking System 🏦 | Find an account using account identifier |
| Operating System ⚙️ | Locate process or resource information |
| Database 🗄️ | Retrieve records |
| File System 💻 | Locate files and directories |
| Search Engine 🌐 | Retrieve relevant information |
| Android Applications 📱 | Locate application resources and metadata |

Without efficient searching techniques, retrieving information from large collections can become expensive.

## 1.3 What Will You Learn?

By the end of this module, you should understand:

1. What searching means.
2. How Linear Search works.
3. How Binary Search works.
4. Why sorted data matters.
5. How to calculate searching complexity.
6. How to handle duplicate elements.
7. How to find first and last occurrences.
8. How Lower Bound and Upper Bound work.
9. How to search in rotated sorted arrays.
10. How to use Binary Search on Answer.
11. How to identify monotonic search spaces.
12. How to solve unfamiliar searching problems.

---

# 🎯 2. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Searching and Search Fundamentals

**Objective:** Understand searching as a fundamental computational operation.

Topics:

1. Introduction to searching.
2. What is a search problem?
3. Search key and target element.
4. Searching in collections.
5. Search space.
6. Search result representation.
7. Successful searching.
8. Unsuccessful searching.
9. Search termination.
10. Search algorithms.
11. Linear and non-linear search concepts.
12. Searching requirements.
13. Searching applications.
14. Searching efficiency.
15. Searching versus sorting.
16. Introduction to search complexity.

**Conceptual milestone:** Explain what searching means and identify the requirements of a search problem.

## 📖 Chapter 02 — Linear Search

**Objective:** Understand the simplest searching algorithm.

Topics:

1. Introduction to Linear Search.
2. Sequential inspection.
3. Element comparison.
4. Iterative Linear Search.
5. Recursive Linear Search.
6. Searching in unsorted arrays.
7. Searching in sorted arrays.
8. Successful search.
9. Unsuccessful search.
10. First occurrence.
11. Last occurrence.
12. Duplicate elements.
13. Search termination.
14. Algorithm tracing.
15. C++20 implementation.
16. Python implementation.
17. Complexity analysis.
18. Practical applications.

**Conceptual milestone:** Implement Linear Search independently and explain how its comparisons work.

## 📖 Chapter 03 — Mathematical Analysis of Linear Search

**Objective:** Understand the mathematical cost of searching sequentially.

Topics:

1. Input size.
2. Number of comparisons.
3. Best-case analysis.
4. Average-case analysis.
5. Worst-case analysis.
6. Successful search analysis.
7. Unsuccessful search analysis.
8. Comparison counting.
9. Expected number of comparisons.
10. Time complexity.
11. Space complexity.
12. Asymptotic notation.
13. Performance interpretation.
14. Linear Search limitations.

Important results for an array containing \(n\) elements:

Best case:

\[
T(n)=1
\]

\[
\boxed{O(1)}
\]

Worst case:

\[
T(n)=n
\]

\[
\boxed{O(n)}
\]

For a successful search where the target is equally likely to appear at any position:

\[
Average\ Comparisons=\frac{n+1}{2}
\]

For an unsuccessful search:

\[
Comparisons=n
\]

**Conceptual milestone:** Derive the complexity of Linear Search instead of merely memorising it.

## 📖 Chapter 04 — Introduction to Binary Search

**Objective:** Understand how sorted data enables efficient searching.

Imagine searching for a number inside:

```text
[10, 20, 30, 40, 50, 60, 70]
```

Target:

```text
60
```

Instead of starting from the first element, inspect the middle.

The middle element is 40.

Since:

\[
60>40
\]

and the array is sorted, we know that the target cannot exist in the left half.

We eliminate that half.

This is the central idea behind Binary Search.

Topics:

1. Binary Search intuition.
2. Sorted-array requirement.
3. Search-space reduction.
4. Divide-and-conquer connection.
5. Left boundary.
6. Right boundary.
7. Middle index.
8. Target comparison.
9. Search-space elimination.
10. Search termination.
11. Successful search.
12. Unsuccessful search.
13. Iterative Binary Search.
14. Recursive Binary Search.
15. C++ implementation.
16. Complexity analysis.

**Conceptual milestone:** Explain why Binary Search eliminates half of the remaining search space after each comparison.

## 📖 Chapter 05 — Mathematical Foundation of Binary Search

**Objective:** Understand the mathematical reasoning behind logarithmic searching.

Suppose an array contains 16 elements.

After every Binary Search iteration, approximately half the remaining elements are eliminated.

```text
Initial:       16 elements
After 1 step:   8 elements
After 2 steps:  4 elements
After 3 steps:  2 elements
After 4 steps:  1 element
```

The remaining search space can be modelled as:

\[
\frac{n}{2^k}
\]

Where:

- \(n\) = initial number of elements.
- \(k\) = number of iterations.

When the remaining search space becomes approximately one:

\[
\frac{n}{2^k}=1
\]

Rearranging:

\[
n=2^k
\]

Taking logarithms:

\[
k=\log_2 n
\]

Therefore:

\[
\boxed{O(\log n)}
\]

Topics:

1. Repeated halving.
2. Geometric reduction.
3. Logarithms.
4. Search-space size.
5. Iteration counting.
6. Logarithmic complexity.
7. Recurrence relation.
8. Best-case complexity.
9. Worst-case complexity.
10. Binary Search comparison counting.
11. Mathematical derivation.
12. Complexity interpretation.

**Conceptual milestone:** Derive why Binary Search has logarithmic worst-case time complexity.

## 📖 Chapter 06 — Iterative Binary Search Implementation

**Objective:** Implement Binary Search using loops.

Topics:

1. Initialising left and right.
2. Calculating the middle index.
3. Comparing target and middle element.
4. Moving left boundary.
5. Moving right boundary.
6. Finding the target.
7. Handling missing targets.
8. Loop termination.
9. Infinite-loop prevention.
10. Integer overflow considerations.
11. C++20 implementation.
12. Dry-run analysis.
13. Complexity analysis.
14. Common implementation mistakes.

**Conceptual milestone:** Write an iterative Binary Search implementation without depending on memorised code.

## 📖 Chapter 07 — Recursive Binary Search

**Objective:** Understand Binary Search using recursion.

Topics:

1. Recursive search intuition.
2. Base cases.
3. Recursive cases.
4. Left-half recursion.
5. Right-half recursion.
6. Function arguments.
7. Search interval.
8. Recursive termination.
9. Call-stack behaviour.
10. Iterative versus recursive Binary Search.
11. C++ implementation.
12. Recurrence relation.
13. Time complexity.
14. Space complexity.
15. Common recursion mistakes.

**Conceptual milestone:** Explain how recursive Binary Search repeatedly processes smaller search intervals.

## 📖 Chapter 08 — Binary Search Boundaries and Duplicate Elements

**Objective:** Understand Binary Search beyond finding any matching element.

Consider:

```text
Array:

[10, 20, 20, 20, 30, 40, 50]

Target = 20
```

Which position should Binary Search return?

There are three occurrences.

Sometimes we need:

- First occurrence.
- Last occurrence.
- Number of occurrences.
- First position satisfying a condition.

Topics:

1. Duplicate values.
2. First occurrence.
3. Last occurrence.
4. Lower Bound.
5. Upper Bound.
6. First position greater than or equal to target.
7. First position greater than target.
8. Last position less than or equal to target.
9. Counting occurrences.
10. Insertion position.
11. Boundary invariants.
12. C++20 implementation.
13. Standard-library functions.
14. Edge cases.

**Conceptual milestone:** Use Binary Search to locate boundaries rather than merely finding a matching value.

## 📖 Chapter 09 — Binary Search Patterns and Search-Space Design

**Objective:** Understand the general structure of Binary Search problems.

Topics:

1. Search interval design.
2. Inclusive intervals.
3. Half-open intervals.
4. Boundary invariants.
5. Monotonic conditions.
6. Feasibility functions.
7. First true condition.
8. Last true condition.
9. Minimum feasible value.
10. Maximum feasible value.
11. Predicate-based Binary Search.
12. Search-space modelling.
13. Termination conditions.
14. Common boundary mistakes.

**Conceptual milestone:** Recognise the underlying Binary Search structure in problems that do not directly involve searching for an array element.

## 📖 Chapter 10 — Binary Search on Answer

**Objective:** Learn to use Binary Search to solve optimisation problems.

Sometimes we are not searching for an existing element.

Instead, we are searching for the smallest or largest answer that satisfies a condition.

Example:

A factory needs to manufacture a certain number of products.

What is the minimum number of days required?

We can test whether a particular number of days is sufficient.

If 10 days are sufficient, then 11, 12 and larger durations may also be sufficient.

This creates a monotonic feasibility condition.

Topics:

1. Introduction to Binary Search on Answer.
2. Search-space construction.
3. Feasibility checking.
4. Monotonic predicates.
5. Minimum feasible answer.
6. Maximum feasible answer.
7. Answer-space boundaries.
8. Search-space reduction.
9. Optimisation through Binary Search.
10. Aggressive Cows problem.
11. Allocate Books problem.
12. Painter's Partition problem.
13. Minimum capacity problems.
14. Shipping capacity problems.
15. C++ implementation.
16. Complexity analysis.

**Conceptual milestone:** Convert an optimisation problem into a monotonic feasibility problem.

## 📖 Chapter 11 — Binary Search in Rotated Sorted Arrays

**Objective:** Understand searching when a sorted array has been rotated.

Example:

```text
Original:

[10, 20, 30, 40, 50, 60, 70]

Rotated:

[40, 50, 60, 70, 10, 20, 30]
```

The entire array is no longer sorted in ordinary ascending order.

However, at least one side of the middle element can still be identified as sorted under the usual distinct-element formulation.

Topics:

1. Rotated-array fundamentals.
2. Sorted and unsorted halves.
3. Identifying the sorted half.
4. Searching in rotated arrays.
5. Finding the rotation point.
6. Finding the minimum element.
7. Duplicate-related complications.
8. Search-space elimination.
9. Boundary handling.
10. C++ implementation.
11. Complexity analysis.
12. Edge cases.

**Conceptual milestone:** Understand how Binary Search can work with partially ordered arrays.

## 📖 Chapter 12 — Advanced Binary Search Problems

**Objective:** Apply Binary Search to less familiar problem structures.

Topics:

1. Peak element.
2. Bitonic-array searching.
3. Search in nearly sorted arrays.
4. Search in two-dimensional matrices.
5. Search in infinite sorted arrays.
6. Square-root approximation.
7. Integer square root.
8. Floating-point Binary Search.
9. Binary Search over continuous domains.
10. Finding local extrema.
11. Custom monotonic predicates.
12. Search in answer spaces.
13. Advanced boundary management.
14. Complexity analysis.

**Conceptual milestone:** Apply Binary Search to mathematical, multidimensional and custom search spaces.

## 📖 Chapter 13 — Searching in Two-Dimensional and Multidimensional Data

**Objective:** Understand searching beyond one-dimensional arrays.

Topics:

1. Matrix representation.
2. Row-wise sorted matrices.
3. Fully sorted matrices.
4. Row and column sorted matrices.
5. Binary Search in flattened matrices.
6. Matrix coordinate conversion.
7. Two-dimensional search.
8. Search in higher-dimensional structures.
9. Complexity analysis.
10. Implementation trade-offs.

**Conceptual milestone:** Select appropriate searching techniques based on the ordering properties of multidimensional data.

## 📖 Chapter 14 — Searching in Strings and Structured Data

**Objective:** Understand searching when the data consists of characters or structured records.

Topics:

1. Searching in strings.
2. Character searching.
3. Substring searching introduction.
4. Searching sorted strings.
5. Lexicographical ordering.
6. Searching records using keys.
7. Custom comparison.
8. Binary Search over structured data.
9. Search in collections of objects.
10. Complexity analysis.

**Conceptual milestone:** Apply searching principles to strings and structured records.

**Scope distinction:** Advanced pattern-matching algorithms such as KMP, Z-algorithm and Rabin–Karp belong to string-processing study and are not the primary focus of this chapter.

## 📖 Chapter 15 — Searching with STL and Modern C++20

**Objective:** Learn to use standard-library searching algorithms correctly.

Topics:

1. `std::find`.
2. `std::find_if`.
3. `std::binary_search`.
4. `std::lower_bound`.
5. `std::upper_bound`.
6. `std::equal_range`.
7. Iterator-based searching.
8. Comparator-based searching.
9. Searching in vectors.
10. Searching in arrays.
11. Searching in ordered containers.
12. Iterator complexity.
13. Standard-library requirements.
14. Common mistakes.

**Conceptual milestone:** Select and use appropriate C++ standard-library searching tools.

## 📖 Chapter 16 — Searching in Systems Engineering and Real Applications

**Objective:** Connect searching algorithms with practical computer systems.

Topics:

1. Database lookup.
2. File-system search.
3. Sorted metadata retrieval.
4. Search indexes.
5. Memory lookup.
6. Resource discovery.
7. Search in configuration data.
8. Search in logs.
9. Binary-search-based optimisation.
10. Search in large datasets.
11. Performance measurement.
12. Cache considerations.
13. Search-space modelling.
14. Systems-level trade-offs.

**Conceptual milestone:** Understand where searching algorithms are useful in practical systems.

## 📖 Chapter 17 — Searching Correctness, Complexity and Debugging

**Objective:** Develop mathematical and engineering confidence.

Topics:

1. Searching invariants.
2. Correctness reasoning.
3. Linear Search correctness.
4. Binary Search correctness.
5. Loop invariants.
6. Boundary invariants.
7. Best-case complexity.
8. Average-case complexity.
9. Worst-case complexity.
10. Recursive complexity.
11. Iterative complexity.
12. Auxiliary space.
13. Integer overflow.
14. Infinite-loop prevention.
15. Off-by-one errors.
16. Empty-input handling.
17. Duplicate handling.
18. Debugging strategies.
19. Testing strategies.

**Conceptual milestone:** Explain why a searching algorithm works and independently diagnose implementation errors.

## 📖 Chapter 18 — Searching Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent searching and algorithm-design ability.

Activities:

1. Linear Search implementation.
2. Recursive Linear Search.
3. Iterative Binary Search.
4. Recursive Binary Search.
5. First occurrence.
6. Last occurrence.
7. Lower Bound.
8. Upper Bound.
9. Rotated-array searching.
10. Binary Search on Answer.
11. Matrix searching.
12. Peak-element problems.
13. Floating-point Binary Search.
14. STL searching.
15. Complexity derivation.
16. Correctness proofs.
17. AKTU-style questions.
18. GATE-style questions.
19. Coding interview problems.
20. Engineering challenge.

**Conceptual milestone:** Independently identify, implement, verify and optimise searching algorithms.

---

# 🧩 3. Fundamental Concepts You Must Understand

## 3.1 Array Indexing

Before searching, understand how array positions work.

Consider:

```cpp
int arr[] = {10, 20, 30, 40, 50};
```

The array is represented as:

```text
Index:     0    1    2    3    4

Value:    10   20   30   40   50
```

If we write:

```cpp
arr[2]
```

The result is:

```text
30
```

Why?

Because array indexing begins at zero.

This is important because searching algorithms frequently return indices rather than the elements themselves.

## 3.2 Search Key

The value we want to locate is called the search key or target.

Example:

```text
Array  = [10, 20, 30, 40, 50]
Target = 40
```

Our objective is to locate the position of 40.

## 3.3 Search Result

A searching algorithm can return:

- The index of the element.
- A Boolean indicating whether it exists.
- An iterator.
- The insertion position.
- The first or last occurrence.

The appropriate result depends on the problem.

---

# 🔍 4. Linear Search — Your First Searching Algorithm

Let's start with the simplest possible approach.

Imagine you are searching for your friend's name in a list of students.

You check the first student.

Then the second.

Then the third.

You continue until you find the correct person.

That's Linear Search.

## 4.1 Definition

Linear Search is a searching algorithm that examines elements sequentially until the target is found or the collection is exhausted.

## 4.2 Example

Given:

```text
Array:

[12, 25, 37, 49, 56, 68, 79]

Target = 56
```

Start from index 0.

```text
Step 1:

12 == 56 ?

No.
```

Move to the next element.

```text
Step 2:

25 == 56 ?

No.
```

Continue:

```text
Step 3: 37 != 56
Step 4: 49 != 56
Step 5: 56 == 56
```

Target found at index 4.

## 4.3 Algorithm

```text
LINEAR_SEARCH(array, n, target)

1. Start from index 0.
2. Compare the current element with target.
3. If equal, return the current index.
4. Otherwise, move to the next element.
5. Repeat until the array ends.
6. If target is not found, return -1.
```

## 4.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int linearSearch(const vector<int>& arr, int target) {

    for (int i = 0; i < static_cast<int>(arr.size()); i++) {

        if (arr[i] == target) {
            return i;
        }
    }

    return -1;
}

int main() {

    vector<int> arr = {12, 25, 37, 49, 56, 68, 79};

    int target = 56;

    int result = linearSearch(arr, target);

    if (result != -1) {
        cout << "Element found at index " << result;
    }
    else {
        cout << "Element not found";
    }

    return 0;
}
```

Output:

```text
Element found at index 4
```

## 4.5 Understanding the Code

Let's understand every important part.

```cpp
int linearSearch(const vector<int>& arr, int target)
```

This function receives:

- A vector containing elements.
- The target value.

`const vector<int>&` avoids copying the entire vector and prevents accidental modification.

```cpp
for (int i = 0; i < static_cast<int>(arr.size()); i++)
```

The loop visits every valid array index.

```cpp
if (arr[i] == target)
```

We compare the current element with the target.

```cpp
return i;
```

If a match occurs, we return its index immediately.

```cpp
return -1;
```

If the loop finishes without finding the target, we return -1.

The value -1 is a convention indicating that no valid index was found.

---

# 📐 5. Mathematical Analysis of Linear Search

Now let's understand how much work Linear Search performs.

Suppose the array contains:

\[
n=100
\]

elements.

## 5.1 Best Case

The target is at the first position.

Only one comparison is required.

\[
T(n)=1
\]

Therefore:

\[
\boxed{O(1)}
\]

## 5.2 Worst Case

The target is at the last position.

The algorithm checks every element.

\[
T(n)=n
\]

Therefore:

\[
\boxed{O(n)}
\]

An unsuccessful search also requires checking all \(n\) elements.

## 5.3 Average Case

Assume the target is equally likely to occur at any of the \(n\) positions.

The possible comparison counts are:

\[
1,2,3,\ldots,n
\]

Average:

\[
Average=\frac{1+2+3+\cdots+n}{n}
\]

Using the summation formula:

\[
1+2+\cdots+n=\frac{n(n+1)}{2}
\]

Therefore:

\[
Average=\frac{n(n+1)}{2n}
\]

\[
\boxed{Average=\frac{n+1}{2}}
\]

The average-case complexity is:

\[
\boxed{O(n)}
\]

---

# ⚡ 6. Binary Search — The Real Game Begins

Now let's improve our searching strategy.

Consider this sorted array:

```text
[10, 20, 30, 40, 50, 60, 70]
```

Target:

```text
60
```

Instead of starting from index 0, inspect the middle.

The middle index is:

\[
mid=\frac{0+6}{2}=3
\]

The middle element is:

```text
40
```

Compare:

\[
60>40
\]

Since the array is sorted, every element to the left of 40 is smaller than or equal to 40.

Therefore, the target cannot be in the left half.

We eliminate that half.

Remaining search space:

```text
[50, 60, 70]
```

Now inspect the middle of the remaining range.

The middle element is 60.

Target found.

That's Binary Search.

## 6.1 Definition

Binary Search is a searching algorithm that repeatedly divides an ordered search space into smaller parts, eliminating the portion that cannot contain the target.

For the standard array-based implementation, the elements must be sorted according to the comparison being used.

## 6.2 Why Is Sorting Important?

Suppose:

```text
[10, 70, 20, 50, 30, 60, 40]
```

Target:

```text
60
```

Middle element:

```text
50
```

Can we conclude that 60 must be on the right?

No.

Because the array is not sorted.

There is no guarantee that values greater than 50 appear only on the right.

Therefore, ordinary Binary Search cannot safely eliminate half of this array.

**Important:** Binary Search requires an ordered search space or another mathematical property that allows safe elimination.

---

# 🧠 7. Binary Search Step-by-Step Dry Run

Consider:

```text
Array = [10, 20, 30, 40, 50, 60, 70]

Target = 60
```

Initial boundaries:

\[
low=0
\]

\[
high=6
\]

Middle:

\[
mid=\left\lfloor\frac{low+high}{2}\right\rfloor
\]

## Iteration 1

\[
mid=\frac{0+6}{2}=3
\]

```text
Index:  0   1   2   3   4   5   6
Value: 10  20  30  40  50  60  70
                    ↑
                   mid
```

\[
arr[mid]=40
\]

Since:

\[
60>40
\]

Move right:

\[
low=mid+1
\]

\[
low=4
\]

## Iteration 2

Now:

\[
low=4,\quad high=6
\]

\[
mid=\left\lfloor\frac{4+6}{2}\right\rfloor=5
\]

```text
Index:  0   1   2   3   4   5   6
Value: 10  20  30  40  50  60  70
                                ↑
                               mid
```

\[
arr[mid]=60
\]

Target found.

Result:

```text
Index = 5
```

Only two comparisons were required.

---

# 💻 8. Iterative Binary Search in C++20

```cpp
#include <iostream>
#include <vector>
using namespace std;

int binarySearch(const vector<int>& arr, int target) {

    int low = 0;
    int high = static_cast<int>(arr.size()) - 1;

    while (low <= high) {

        int mid = low + (high - low) / 2;

        if (arr[mid] == target) {
            return mid;
        }

        else if (arr[mid] < target) {
            low = mid + 1;
        }

        else {
            high = mid - 1;
        }
    }

    return -1;
}

int main() {

    vector<int> arr = {10, 20, 30, 40, 50, 60, 70};

    int target = 60;

    int result = binarySearch(arr, target);

    if (result != -1) {
        cout << "Element found at index " << result;
    }
    else {
        cout << "Element not found";
    }

    return 0;
}
```

Output:

```text
Element found at index 5
```

## 8.1 Understanding the Important Statements

### Initial boundaries

```cpp
int low = 0;
int high = static_cast<int>(arr.size()) - 1;
```

`low` represents the first index of the current search interval.

`high` represents the last index.

### Middle calculation

```cpp
int mid = low + (high - low) / 2;
```

This calculates the middle position.

This form avoids the potential integer overflow of:

```cpp
(low + high) / 2
```

provided the indices themselves are valid and the subtraction is representable.

### Target found

```cpp
if (arr[mid] == target)
```

If the middle element matches the target, return its index.

### Target is greater

```cpp
else if (arr[mid] < target)
```

Because the array is sorted, discard the left half:

```cpp
low = mid + 1;
```

### Target is smaller

```cpp
else
```

Discard the right half:

```cpp
high = mid - 1;
```

### Search ends

```cpp
return -1;
```

When:

\[
low>high
\]

the search interval is empty, so the target was not found.

---

# 📊 9. Binary Search Complexity

The key idea is repeated halving.

Suppose:

\[
n=16
\]

The search space reduces approximately as follows:

```text
16 → 8 → 4 → 2 → 1
```

The number of reductions is logarithmic.

\[
\boxed{O(\log n)}
\]

## Comparison

| Number of Elements | Linear Search Worst Case | Binary Search Worst Case |
|---:|---:|---:|
| 10 | 10 | Approximately 4 |
| 100 | 100 | Approximately 7 |
| 1,000 | 1,000 | Approximately 10 |
| 10,000 | 10,000 | Approximately 14 |
| 100,000 | 100,000 | Approximately 17 |
| 1,000,000 | 1,000,000 | Approximately 20 |

These Binary Search figures represent the approximate number of halving steps, with exact comparison counts depending on the implementation and input.

Notice the difference.

As the input grows, Linear Search may require many more comparisons, while Binary Search requires relatively few.

---

# 🔁 10. Recursive Binary Search

Binary Search can also be implemented using recursion.

Instead of repeatedly changing variables inside a loop, a recursive function calls itself with a smaller search interval.

## C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int recursiveBinarySearch(
    const vector<int>& arr,
    int low,
    int high,
    int target
) {

    if (low > high) {
        return -1;
    }

    int mid = low + (high - low) / 2;

    if (arr[mid] == target) {
        return mid;
    }

    if (arr[mid] < target) {
        return recursiveBinarySearch(
            arr,
            mid + 1,
            high,
            target
        );
    }

    return recursiveBinarySearch(
        arr,
        low,
        mid - 1,
        target
    );
}

int main() {

    vector<int> arr = {10, 20, 30, 40, 50, 60, 70};

    int result = recursiveBinarySearch(
        arr,
        0,
        static_cast<int>(arr.size()) - 1,
        60
    );

    cout << result;

    return 0;
}
```

## Recursive Base Case

```cpp
if (low > high) {
    return -1;
}
```

This prevents infinite recursion.

## Recursive Case

If the target is greater than the middle element, search the right half.

Otherwise, search the left half.

## Complexity

Time:

\[
O(\log n)
\]

Auxiliary space:

\[
O(\log n)
\]

The additional space comes from recursive function calls on the call stack.

---

# 🎯 11. First Occurrence and Last Occurrence

Finding any occurrence is not always enough.

Consider:

```text
Array = [10, 20, 20, 20, 30, 40, 50]

Target = 20
```

The target appears at:

```text
Index 1
Index 2
Index 3
```

Sometimes we need the first position.

Sometimes we need the last.

## 11.1 First Occurrence

When a matching element is found:

- Store its index.
- Continue searching to the left.

## 11.2 Last Occurrence

When a matching element is found:

- Store its index.
- Continue searching to the right.

## C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int firstOccurrence(
    const vector<int>& arr,
    int target
) {

    int low = 0;
    int high = static_cast<int>(arr.size()) - 1;

    int answer = -1;

    while (low <= high) {

        int mid = low + (high - low) / 2;

        if (arr[mid] == target) {

            answer = mid;

            high = mid - 1;
        }

        else if (arr[mid] < target) {
            low = mid + 1;
        }

        else {
            high = mid - 1;
        }
    }

    return answer;
}

int lastOccurrence(
    const vector<int>& arr,
    int target
) {

    int low = 0;
    int high = static_cast<int>(arr.size()) - 1;

    int answer = -1;

    while (low <= high) {

        int mid = low + (high - low) / 2;

        if (arr[mid] == target) {

            answer = mid;

            low = mid + 1;
        }

        else if (arr[mid] < target) {
            low = mid + 1;
        }

        else {
            high = mid - 1;
        }
    }

    return answer;
}
```

For the example:

```text
First occurrence = 1
Last occurrence  = 3
```

Number of occurrences:

\[
\boxed{last-first+1}
\]

Therefore:

\[
3-1+1=3
\]

This formula applies when the target exists and the array uses contiguous positions for equal values, as a sorted array does.

---

# 📍 12. Lower Bound and Upper Bound

These two concepts are extremely important.

## 12.1 Lower Bound

Lower Bound is the first position where an element is greater than or equal to the target.

Example:

```text
Array = [10, 20, 30, 40, 50]

Target = 30
```

Lower Bound:

```text
Index = 2
```

For a target of 35:

```text
Lower Bound = Index 3
```

Because 40 is the first element greater than or equal to 35.

## 12.2 Upper Bound

Upper Bound is the first position where an element is strictly greater than the target.

Example:

```text
Array = [10, 20, 30, 40, 50]

Target = 30
```

Upper Bound:

```text
Index = 3
```

Because 40 is the first element greater than 30.

## 12.3 C++20 Standard Library

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {

    vector<int> arr = {10, 20, 20, 20, 30, 40, 50};

    auto lb = lower_bound(arr.begin(), arr.end(), 20);

    auto ub = upper_bound(arr.begin(), arr.end(), 20);

    cout << "Lower Bound: " << lb - arr.begin() << "\n";

    cout << "Upper Bound: " << ub - arr.begin() << "\n";

    return 0;
}
```

Output:

```text
Lower Bound: 1
Upper Bound: 4
```

Number of occurrences:

```cpp
int count = ub - lb;
```

Result:

```text
3
```

**Important:** `lower_bound` and `upper_bound` return iterators, not integer indices. The subtraction above works because vector iterators are random-access iterators.

---

# 🔄 13. Binary Search on Rotated Sorted Arrays

Consider an originally sorted array:

```text
[10, 20, 30, 40, 50, 60, 70]
```

Rotate it:

```text
[40, 50, 60, 70, 10, 20, 30]
```

The array is no longer globally sorted.

However, with distinct elements, one of the two halves around the middle is still sorted.

We can identify that half and determine whether the target can be inside it.

## C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int searchRotated(
    const vector<int>& arr,
    int target
) {

    int low = 0;
    int high = static_cast<int>(arr.size()) - 1;

    while (low <= high) {

        int mid = low + (high - low) / 2;

        if (arr[mid] == target) {
            return mid;
        }

        // Left half is sorted.
        if (arr[low] <= arr[mid]) {

            if (arr[low] <= target && target < arr[mid]) {
                high = mid - 1;
            }
            else {
                low = mid + 1;
            }
        }

        // Right half is sorted.
        else {

            if (arr[mid] < target && target <= arr[high]) {
                low = mid + 1;
            }
            else {
                high = mid - 1;
            }
        }
    }

    return -1;
}
```

This implementation assumes distinct values.

With duplicates, determining which half is sorted can become ambiguous, and the worst-case complexity may degrade to O(n).

---

# 🚀 14. Binary Search on Answer

Now we move beyond ordinary array searching.

Suppose a problem asks:

**What is the minimum capacity required to transport all packages within a given number of days?**

We are not searching for an element inside an array.

We are searching for an answer.

The important observation is that if a capacity is sufficient, every larger capacity is also sufficient.

This creates a monotonic condition.

## 14.1 What Is a Monotonic Predicate?

A predicate is a condition that evaluates to either true or false.

Suppose:

```text
Capacity:  1  2  3  4  5  6  7  8  9  10

Possible:  F  F  F  T  T  T  T  T  T  T
```

Once the condition becomes true, it remains true.

We can Binary Search for the first true value.

## 14.2 Basic Algorithm

```text
low = minimum possible answer
high = maximum possible answer

while low < high:

    mid = middle(low, high)

    if condition(mid) is true:
        high = mid

    else:
        low = mid + 1

return low
```

This pattern is commonly used for minimum feasible answers.

For maximum feasible answers, the boundary-update logic is different.

## 14.3 Example — Minimum Capacity

Suppose:

```text
Weights = [1, 2, 3, 4, 5]

Required days = 3
```

We want the minimum capacity that can transport all packages in three days, preserving their order.

The minimum capacity is at least:

\[
max(weights)=5
\]

The maximum capacity is:

\[
sum(weights)=15
\]

So our answer lies between 5 and 15.

We can test capacities using a feasibility function.

The smallest feasible capacity is 6.

This is a Binary Search on Answer problem.

---

# 🧮 15. Binary Search and Mathematical Search Spaces

Binary Search is not limited to arrays.

It can operate on any search space with an appropriate monotonic property.

Examples:

| Problem | Search Space |
|---|---|
| Minimum shipping capacity | Capacity values |
| Minimum production time | Time |
| Maximum minimum distance | Distance |
| Integer square root | Integer values |
| Minimum number of days | Days |
| Resource allocation | Capacity |
| Workload distribution | Maximum workload |

The central requirement is that the feasibility condition must have a monotonic structure that allows safe elimination.

---

# 📊 16. Searching Complexity Comparison

Let \(n\) represent the number of elements.

| Algorithm | Best Case | Average Case | Worst Case |
|---|---:|---:|---:|
| Linear Search | O(1) | O(n) | O(n) |
| Binary Search | O(1) | O(log n) | O(log n) |

For iterative Binary Search:

\[
Auxiliary\ Space=O(1)
\]

For recursive Binary Search:

\[
Auxiliary\ Space=O(\log n)
\]

These standard Binary Search complexities assume constant-time access to the middle element, as with an array or vector.

---

# 🧪 17. Important Edge Cases and Common Mistakes

Searching algorithms are particularly sensitive to boundary errors.

## Common Mistake 1 — Forgetting Empty Arrays

Input:

```text
[]
```

A search must safely return not found.

## Common Mistake 2 — Incorrect Middle Calculation

Prefer:

```cpp
int mid = low + (high - low) / 2;
```

## Common Mistake 3 — Incorrect Boundary Updates

For ordinary Binary Search:

```cpp
low = mid + 1;
```

or:

```cpp
high = mid - 1;
```

The middle position must be eliminated after its value has been checked.

## Common Mistake 4 — Infinite Loops

Incorrect boundary updates can leave `low` and `high` unchanged.

The loop may never terminate.

## Common Mistake 5 — Using Binary Search on Unsorted Data

Ordinary Binary Search cannot safely eliminate half of an arbitrary unsorted array.

## Common Mistake 6 — Mishandling Duplicates

Finding any matching element is different from finding the first or last occurrence.

## Common Mistake 7 — Confusing Index and Value

For:

```text
Array = [10, 20, 30, 40]
```

The index of 30 is 2.

The value is 30.

Do not confuse the two.

## Common Mistake 8 — Forgetting Search-Space Invariants

Always know what interval your algorithm currently represents.

---

# 💻 18. C++20 Programming Standards

C++20 is the primary implementation language.

Important headers:

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <numeric>
#include <cmath>
#include <limits>
#include <functional>
```

Important standard-library algorithms:

| Function | Purpose |
|---|---|
| `find()` | Linear searching |
| `find_if()` | Searching using a condition |
| `binary_search()` | Check whether an element exists in sorted data |
| `lower_bound()` | Find first element not less than target |
| `upper_bound()` | Find first element greater than target |
| `equal_range()` | Obtain the matching range |

Implementation standards:

1. Use meaningful function names.
2. Use `const` references when appropriate.
3. Avoid unnecessary copying.
4. Handle empty inputs.
5. Use safe midpoint calculations.
6. Document important invariants.
7. Analyse complexity.
8. Test boundary conditions.
9. Avoid integer overflow.
10. Explain why the algorithm works.

---

# 🐍 19. Python Reference Implementations

Python is used as a secondary language for comparison.

## Linear Search

```python
def linear_search(arr, target):

    for i in range(len(arr)):

        if arr[i] == target:
            return i

    return -1
```

## Binary Search

```python
def binary_search(arr, target):

    low = 0
    high = len(arr) - 1

    while low <= high:

        mid = low + (high - low) // 2

        if arr[mid] == target:
            return mid

        elif arr[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return -1
```

The same algorithmic principles apply in both languages.

---

# 🎓 20. Four Integrated Learning Perspectives

## 20.1 AKTU Examination Preparation

Prepare:

- Definition of searching.
- Linear Search algorithm.
- Binary Search algorithm.
- Iterative and recursive implementations.
- Best, average and worst cases.
- Complexity derivations.
- Binary Search dry runs.
- First and last occurrence.
- Lower Bound and Upper Bound.
- Searching numerical problems.

Practise diagrams, pseudocode, dry runs and programming questions.

## 20.2 GATE Preparation

Develop analytical skills through:

- Search comparison counting.
- Binary Search execution tracing.
- Search recurrence reasoning.
- Boundary conditions.
- Loop invariants.
- Complexity calculations.
- Rotated-array searching.
- Search-space properties.
- Monotonic predicate reasoning.

Practise MCQ, MSQ and NAT formats.

## 20.3 Industry and LeetCode Preparation

Practise:

- Binary Search.
- Search Insert Position.
- First and Last Position of Element.
- Search in Rotated Sorted Array.
- Find Minimum in Rotated Sorted Array.
- Find Peak Element.
- Search a 2D Matrix.
- Find First and Last Position.
- Koko Eating Bananas.
- Capacity to Ship Packages Within D Days.
- Aggressive Cows.
- Allocate Books.
- Median of Two Sorted Arrays.

Progress through Easy, Medium and Hard problems.

## 20.4 Systems Engineering and Open Source

Understand searching in:

- Sorted metadata.
- File-system indexes.
- Database indexes.
- Resource tables.
- Configuration records.
- Large data collections.
- Lookup systems.
- Search-space optimisation.
- Native C++ systems.
- Performance-sensitive applications.

---

# 🧪 21. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Searching fundamentals.
- Linear Search.
- Binary Search.
- Search-space reduction.
- Duplicate handling.
- Lower Bound and Upper Bound.

## A2 — Mathematical Test

Evaluate:

- Comparison counting.
- Logarithmic complexity.
- Search recurrence.
- Boundary calculations.
- Monotonicity.
- Feasibility conditions.

## A3 — Implementation Test

Evaluate:

- Iterative Linear Search.
- Recursive Linear Search.
- Iterative Binary Search.
- Recursive Binary Search.
- First and last occurrence.
- Rotated-array searching.
- Binary Search on Answer.

## A4 — Problem-Solving Test

Evaluate:

- Brute-force development.
- Search-space recognition.
- Pattern identification.
- Optimisation.
- Correctness reasoning.
- Edge-case handling.
- Unfamiliar searching problems.

## A5 — Engineering Challenge

Evaluate:

- Implementation quality.
- Testing.
- Debugging.
- Performance.
- Correctness.
- Complexity.
- Practical design.
- Technical documentation.

---

# 📊 22. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied searching |
| L1 | Concepts Understood | Can explain Linear and Binary Search |
| L2 | Implementation Completed | Can independently implement searching algorithms |
| L3 | Standard Problems Solved | Can solve familiar searching problems |
| L4 | Unfamiliar Problems Solved | Can solve advanced Binary Search problems |
| L5 | Advanced Mastery Demonstrated | Can design and analyse complex search-based algorithms |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 23. Problem Bank and Practice Requirements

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

Problems should be curated and deduplicated.

---

# 🏗️ 24. Engineering Challenge — Build a Search and Retrieval Engine

**Project Name:** SearchCore — Efficient Data Retrieval Engine

## Objective

Build a C++20 application that demonstrates multiple searching strategies and allows their performance to be compared.

## Required Features

1. Store a collection of integer records.
2. Implement Linear Search.
3. Implement Iterative Binary Search.
4. Implement Recursive Binary Search.
5. Implement First Occurrence.
6. Implement Last Occurrence.
7. Implement Lower Bound.
8. Implement Upper Bound.
9. Support duplicate elements.
10. Support unsuccessful searches.
11. Validate sorted-data requirements.
12. Count element comparisons.
13. Measure execution time.
14. Display search results.
15. Handle empty input.

## Advanced Features

1. Implement rotated-array searching.
2. Implement Binary Search on Answer.
3. Implement matrix searching.
4. Support custom comparison.
5. Search structured records.
6. Benchmark different input sizes.
7. Compare sorted and unsorted data.
8. Analyse best, average and worst cases.
9. Add automated tests.
10. Document algorithm selection.

## Engineering Questions

After completing the project, answer:

- Why does Linear Search work on unsorted data?
- Why does ordinary Binary Search require sorted data?
- Why does Binary Search reduce the search space logarithmically?
- Why can recursive Binary Search use additional memory?
- Why are duplicate elements important in boundary searching?
- Why is a monotonic predicate useful?
- How can an optimisation problem become a Binary Search problem?
- Why can a Binary Search implementation enter an infinite loop?
- Why must midpoint calculations be written carefully?
- When is Linear Search a better practical choice than Binary Search?

The project should demonstrate algorithmic understanding, implementation quality and practical performance analysis.

---

# 📁 25. Suggested Repository Organisation

```text
14-searching-algorithms-and-binary-search-patterns/
│
├── README.md
│
├── concepts/
│   ├── searching-fundamentals.md
│   ├── linear-search.md
│   ├── linear-search-complexity.md
│   ├── binary-search-fundamentals.md
│   ├── binary-search-mathematics.md
│   ├── iterative-binary-search.md
│   ├── recursive-binary-search.md
│   ├── binary-search-boundaries.md
│   ├── search-space-design.md
│   ├── binary-search-on-answer.md
│   ├── rotated-sorted-arrays.md
│   ├── advanced-binary-search.md
│   ├── multidimensional-searching.md
│   ├── searching-strings-and-structured-data.md
│   ├── cpp-standard-library-searching.md
│   ├── systems-engineering-applications.md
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

# 🧠 26. Independent Learning Rules

Follow these rules throughout the module.

1. Understand the problem before choosing a searching algorithm.
2. Master array indexing.
3. Understand Linear Search before Binary Search.
4. Calculate the number of comparisons.
5. Derive complexity mathematically.
6. Understand why sorted data matters.
7. Draw search boundaries after every iteration.
8. Never memorise Binary Search without understanding its invariants.
9. Handle empty arrays.
10. Handle single-element arrays.
11. Handle duplicate elements.
12. Understand first and last occurrence.
13. Understand Lower Bound and Upper Bound.
14. Learn iterative Binary Search before recursive Binary Search.
15. Understand the call stack.
16. Understand monotonic predicates.
17. Recognise Binary Search on Answer.
18. Develop brute-force solutions first.
19. Test unsuccessful searches.
20. Avoid integer overflow.
21. Prevent infinite loops.
22. Explain correctness.
23. Compare alternative approaches.
24. Solve unfamiliar problems independently.

---

# 🏁 27. Module Completion Criteria

You can consider Module 14 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain searching.
- [ ] Understand search keys and targets.
- [ ] Explain Linear Search.
- [ ] Explain Binary Search.
- [ ] Understand sorted-data requirements.
- [ ] Explain search-space reduction.
- [ ] Understand first and last occurrences.
- [ ] Explain Lower Bound and Upper Bound.
- [ ] Understand monotonic predicates.
- [ ] Explain Binary Search on Answer.

## Programming Ability

- [ ] Implement Linear Search.
- [ ] Implement recursive Linear Search.
- [ ] Implement iterative Binary Search.
- [ ] Implement recursive Binary Search.
- [ ] Find first occurrence.
- [ ] Find last occurrence.
- [ ] Calculate occurrence counts.
- [ ] Use STL searching algorithms.
- [ ] Search rotated sorted arrays.
- [ ] Implement Binary Search on Answer.

## Algorithmic Understanding

- [ ] Derive Linear Search complexity.
- [ ] Derive Binary Search complexity.
- [ ] Explain logarithmic growth.
- [ ] Maintain search invariants.
- [ ] Handle duplicates.
- [ ] Design monotonic predicates.
- [ ] Identify suitable search spaces.
- [ ] Optimise searching problems.
- [ ] Prove important algorithms correct.

## Engineering Ability

- [ ] Write maintainable C++20 code.
- [ ] Handle invalid inputs.
- [ ] Avoid integer overflow.
- [ ] Debug boundary errors.
- [ ] Test edge cases.
- [ ] Benchmark searching algorithms.
- [ ] Explain practical trade-offs.
- [ ] Complete SearchCore.
- [ ] Demonstrate A1–A5 mastery.

---

# 🚀 28. Final Mission — Learn to Search Intelligently

Searching looks like a simple operation.

But behind it lies one of the most important ideas in algorithm design: **reducing unnecessary computation.**

A beginner checks elements one by one.

A programmer implements Linear Search and Binary Search.

A computer scientist understands comparison counts, invariants and logarithmic complexity.

An engineer recognises ordered data, identifies monotonic properties and designs efficient search systems.

Your mission is to develop all four levels.

Remember:

- Linear Search examines elements sequentially.
- Binary Search repeatedly eliminates impossible search regions.
- Sorted data enables ordinary Binary Search.
- Lower Bound finds the first element not less than a target.
- Upper Bound finds the first element greater than a target.
- Binary Search on Answer searches for an optimal feasible value.
- Correctness depends on maintaining the right search-space invariant.

**Don't just find the element. Understand how to eliminate everything that cannot possibly be the answer.** 🧠

**Search smarter. Think mathematically. Build efficient algorithms.** 🚀

---

# 🎯 Module 14 Begins Here

**First Learning Chapter:**

## Chapter 01 — Introduction to Searching and Search Fundamentals

Your first mission is to understand how searching works, what a search key represents, how search results are defined and why searching efficiency matters.

We'll begin with simple examples and gradually build the mathematical and programming foundations needed for Binary Search. 💻
