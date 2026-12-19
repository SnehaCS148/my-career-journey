# 📘 Module 16 — Prefix Sum, Difference Arrays & Range Queries

> **Stage III — Algorithm Design & Optimisation** ⚙️  
> **Module Number:** 16  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand cumulative computation, prefix sums, difference arrays, range queries, multidimensional prefix sums and advanced range-query data structures.

---

# 🧠 1. Welcome to the World of Prefix Sum and Range Queries

Imagine your bank records your daily expenses. 💰

For seven days, your expenses are:

```text
Day:       1   2   3   4   5   6   7

Expense:  10  20  15  30  25  40  10
```

Now someone asks:

**"What was your total expense from Day 2 to Day 5?"** 🤔

You calculate:

\[
20+15+30+25=90
\]

The answer is 90.

Now imagine someone asks another question:

- Total expense from Day 1 to Day 4.
- Total expense from Day 3 to Day 7.
- Total expense from Day 2 to Day 6.
- Total expense from Day 4 to Day 5.

You could calculate every answer by adding the required elements again.

But what if there are 100,000 questions? 😵

Repeatedly adding elements can become expensive.

What if we prepare some information before answering the questions?

That's where **Prefix Sum** becomes useful. 🚀

## 1.1 What Is a Prefix Sum?

A Prefix Sum is a cumulative sum of elements in a sequence.

In simple words, each prefix-sum position stores the total of all elements from the beginning of the array up to that position.

Consider:

```text
Original Array:

[10, 20, 15, 30, 25]
```

Calculate cumulative sums:

```text
Position 0:

10

Position 1:

10 + 20 = 30

Position 2:

10 + 20 + 15 = 45

Position 3:

10 + 20 + 15 + 30 = 75

Position 4:

10 + 20 + 15 + 30 + 25 = 100
```

Therefore:

```text
Prefix Sum:

[10, 30, 45, 75, 100]
```

Notice something interesting. 👀

The prefix-sum array remembers the cumulative total at every position.

We can use these stored totals to calculate range sums efficiently.

## 1.2 What Is a Range Query?

A range query asks us to calculate or retrieve information about a particular continuous section of a data structure.

Example:

```text
Array:

[10, 20, 15, 30, 25, 40, 10]
```

A query might ask:

```text
Find the sum from index 2 to index 5.
```

The required range is:

```text
[15, 30, 25, 40]
```

Answer:

\[
15+30+25+40=110
\]

The important idea is that we want to answer these questions efficiently.

## 1.3 Why Is This Module Important?

Prefix sums and range-query techniques are used in:

| Application | Usage |
|---|---|
| Financial systems 💰 | Calculate total transactions over a period |
| Analytics 📊 | Calculate cumulative statistics |
| Databases 🗄️ | Process range-based information |
| Competitive programming 💻 | Solve repeated range-sum problems |
| Image processing 🖼️ | Calculate rectangular pixel sums |
| Operating systems ⚙️ | Analyse resource usage over intervals |
| Networking 🌐 | Analyse traffic over time windows |
| Scientific computing 🔬 | Process cumulative measurements |

This module teaches you how to avoid repeatedly performing the same calculations.

---

# 🎯 2. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Cumulative Computation and Range Queries

**Objective:** Understand cumulative information and the need for efficient range processing.

Topics:

1. Introduction to cumulative computation.
2. What is an array range?
3. Continuous subarrays.
4. Range boundaries.
5. Inclusive and exclusive ranges.
6. Range-query fundamentals.
7. Range-sum queries.
8. Range-minimum queries.
9. Range-maximum queries.
10. Repeated query processing.
11. Naive range-query algorithms.
12. Repeated computation.
13. Preprocessing.
14. Query optimisation.
15. Static and dynamic data.
16. Introduction to prefix-based techniques.

**Conceptual milestone:** Explain what a range query is and why preprocessing can improve query performance.

## 📖 Chapter 02 — Prefix Sum Fundamentals

**Objective:** Understand cumulative sums from the ground up.

Topics:

1. Introduction to Prefix Sum.
2. Cumulative addition.
3. Prefix-sum construction.
4. Prefix-sum array representation.
5. Prefix sums using loops.
6. Prefix sums using recurrence relations.
7. Zero-based indexing.
8. Prefix arrays with an extra initial zero.
9. Empty prefixes.
10. Prefix-sum tracing.
11. C++20 implementation.
12. Python implementation.
13. Complexity analysis.
14. Common mistakes.

Important formula:

\[
P[i]=A[0]+A[1]+\cdots+A[i]
\]

Or:

\[
P[i]=P[i-1]+A[i]
\]

For the first element:

\[
P[0]=A[0]
\]

**Conceptual milestone:** Construct a prefix-sum array independently and explain how every position is calculated.

## 📖 Chapter 03 — Range Sum Queries Using Prefix Sum

**Objective:** Answer range-sum questions efficiently.

Consider:

```text
Array:

[10, 20, 15, 30, 25]
```

Using an extra initial zero:

```text
Prefix:

[0, 10, 30, 45, 75, 100]
```

Suppose we want the sum from index 1 to index 3.

\[
Sum(1,3)=20+15+30
\]

Using prefix sums:

\[
Sum(l,r)=P[r+1]-P[l]
\]

Therefore:

\[
Sum(1,3)=P[4]-P[1]
\]

\[
=75-10
\]

\[
\boxed{65}
\]

Topics:

1. Range-sum query definition.
2. Prefix-sum subtraction.
3. Left boundary.
4. Right boundary.
5. Inclusive range queries.
6. Half-open intervals.
7. Zero-based indexing.
8. Single-element queries.
9. Full-array queries.
10. Empty ranges.
11. Multiple queries.
12. Query processing.
13. Complexity analysis.
14. C++20 implementation.
15. Edge cases.

**Conceptual milestone:** Answer any valid static range-sum query in O(1) time after O(n) preprocessing.

## 📖 Chapter 04 — Prefix Sum Mathematical Foundations

**Objective:** Understand why prefix-sum subtraction works.

Topics:

1. Cumulative addition.
2. Mathematical summation.
3. Prefix intervals.
4. Overlapping ranges.
5. Cancellation of common elements.
6. Summation notation.
7. Prefix recurrence.
8. Range derivation.
9. Inclusive intervals.
10. Half-open intervals.
11. Mathematical invariants.
12. Complexity derivation.
13. Prefix-sum correctness.
14. Integer overflow.
15. Signed values.

Important mathematical relationship:

\[
P[r+1]=A[0]+A[1]+\cdots+A[r]
\]

\[
P[l]=A[0]+A[1]+\cdots+A[l-1]
\]

Subtracting:

\[
P[r+1]-P[l]
\]

All common elements cancel.

The remaining elements are:

\[
A[l]+A[l+1]+\cdots+A[r]
\]

Therefore:

\[
\boxed{Sum(l,r)=P[r+1]-P[l]}
\]

**Conceptual milestone:** Derive the range-sum formula mathematically instead of memorising it.

## 📖 Chapter 05 — Advanced Prefix Sum Techniques

**Objective:** Apply prefix sums to more complex problems.

Topics:

1. Prefix sums with negative numbers.
2. Prefix sums with repeated values.
3. Prefix sums with zeros.
4. Prefix sums over long arrays.
5. Prefix sums for frequency counting.
6. Prefix sums for binary arrays.
7. Prefix sums for character frequencies.
8. Prefix sums for weighted values.
9. Prefix sums over transformed arrays.
10. Prefix sums for parity.
11. Prefix sums for modulo-based problems.
12. Prefix sums with multiple conditions.
13. Prefix sums and subarray problems.
14. Prefix sums and hash maps.
15. Prefix-sum problem-solving patterns.

**Conceptual milestone:** Recognise prefix-sum structures in problems beyond ordinary range addition.

## 📖 Chapter 06 — Prefix Sum and Subarray Problems

**Objective:** Understand how prefix sums simplify continuous-subarray problems.

Topics:

1. What is a subarray?
2. Subarray versus subsequence.
3. Prefix-sum relationships.
4. Subarray sum calculation.
5. Subarray sum equals K.
6. Number of subarrays.
7. Zero-sum subarrays.
8. Equal-sum partitions.
9. Maximum subarray connections.
10. Minimum-length subarray connections.
11. Prefix sums with hash maps.
12. Prefix sums with frequency maps.
13. Prefix sums with negative values.
14. Modulo-based subarray problems.
15. Complexity analysis.

**Conceptual milestone:** Transform subarray-sum questions into relationships between prefix sums.

## 📖 Chapter 07 — Difference Arrays Fundamentals

**Objective:** Understand how to perform repeated range updates efficiently.

Now let's reverse our thinking.

Prefix Sum helps answer range queries.

Difference Arrays help perform range updates.

Imagine:

```text
Array:

[0, 0, 0, 0, 0]
```

We want to add 5 to every element from index 1 to index 3.

The expected result is:

```text
[0, 5, 5, 5, 0]
```

A naive method updates all three positions.

But imagine thousands of range updates.

We need something better.

Difference Arrays provide that solution.

Topics:

1. Introduction to Difference Arrays.
2. Difference representation.
3. Relationship with original arrays.
4. Difference-array construction.
5. Range-update fundamentals.
6. Left-boundary updates.
7. Right-boundary cancellation.
8. Prefix reconstruction.
9. Difference-array recurrence.
10. Single range updates.
11. Multiple range updates.
12. C++20 implementation.
13. Complexity analysis.
14. Edge cases.

Important construction:

\[
D[0]=A[0]
\]

\[
D[i]=A[i]-A[i-1]
\]

To add value \(x\) to an inclusive range \([l,r]\):

\[
D[l]+=x
\]

If the cancellation position exists:

\[
D[r+1]-=x
\]

Finally, reconstruct the array using prefix sums of the difference array.

**Conceptual milestone:** Understand why two boundary modifications can represent an entire range update.

## 📖 Chapter 08 — Multiple Range Updates Using Difference Arrays

**Objective:** Efficiently process many range-update operations.

Example:

```text
Initial Array:

[0, 0, 0, 0, 0, 0]
```

Operations:

```text
Add 3 to indices 1 through 4.

Add 2 to indices 2 through 5.

Add 5 to indices 0 through 2.
```

Instead of updating every element immediately, record the changes at the boundaries.

After all updates, reconstruct the final array using cumulative sums.

Topics:

1. Multiple range updates.
2. Difference-array accumulation.
3. Boundary cancellation.
4. Update recording.
5. Array reconstruction.
6. Inclusive ranges.
7. Half-open ranges.
8. Negative updates.
9. Overlapping updates.
10. Non-overlapping updates.
11. Large update counts.
12. Complexity analysis.
13. Overflow considerations.
14. Practical applications.

**Conceptual milestone:** Process multiple range additions in O(1) time per update and reconstruct the final array in O(n) time.

## 📖 Chapter 09 — Two-Dimensional Prefix Sum

**Objective:** Understand cumulative sums in matrices.

Imagine a classroom represented as a grid.

Each cell contains the number of students present in a particular section.

You need to calculate the total number of students inside different rectangular regions.

A one-dimensional prefix sum is not enough.

We need a two-dimensional prefix sum.

Example:

```text
Matrix:

1  2  3
4  5  6
7  8  9
```

The two-dimensional prefix sum stores the sum of all elements inside the rectangle from the top-left corner to each position.

Topics:

1. Matrix fundamentals.
2. Rectangular ranges.
3. Two-dimensional cumulative sums.
4. Matrix prefix construction.
5. Row-wise accumulation.
6. Column-wise accumulation.
7. Inclusion-exclusion principle.
8. Rectangle-sum queries.
9. Matrix boundaries.
10. One-based prefix indexing.
11. C++20 implementation.
12. Complexity analysis.
13. Edge cases.
14. Applications.

Important formula:

\[
P[i][j]
=
A[i][j]
+P[i-1][j]
+P[i][j-1]
-P[i-1][j-1]
\]

**Conceptual milestone:** Construct a 2D prefix-sum matrix and answer rectangular sum queries efficiently.

## 📖 Chapter 10 — Two-Dimensional Difference Arrays

**Objective:** Understand efficient rectangular updates in matrices.

Suppose we have a matrix and need to add a value to every cell inside a rectangular region.

Updating every cell individually can be expensive.

A 2D Difference Array allows us to record changes at rectangle boundaries.

Topics:

1. Two-dimensional difference representation.
2. Rectangular updates.
3. Four-corner update technique.
4. Boundary cancellation.
5. Matrix reconstruction.
6. Two-dimensional prefix accumulation.
7. Overlapping rectangle updates.
8. Multiple rectangular updates.
9. Negative updates.
10. Complexity analysis.
11. C++20 implementation.
12. Edge cases.

**Conceptual milestone:** Perform multiple rectangular updates efficiently using four-corner modifications.

## 📖 Chapter 11 — Prefix Sum on Strings, Frequencies and Other Data

**Objective:** Extend prefix-based techniques beyond integer summation.

Topics:

1. Character-frequency prefix arrays.
2. Binary-array prefix sums.
3. Parity prefix sums.
4. Prefix sums for categorical values.
5. Weighted prefix sums.
6. Multiple prefix arrays.
7. Frequency range queries.
8. Character-count queries.
9. Prefix-based equality conditions.
10. Prefix sums over transformed values.
11. Applications in text processing.
12. Applications in data analysis.

**Conceptual milestone:** Apply prefix-based preprocessing to different kinds of information.

## 📖 Chapter 12 — Static and Dynamic Range Queries

**Objective:** Understand why different query structures are needed.

A static array does not change after preprocessing.

A dynamic array may receive updates between queries.

Consider:

```text
Query 1: Find sum from index 2 to 5.

Update: Change index 3.

Query 2: Find sum from index 1 to 6.
```

An ordinary prefix-sum array becomes outdated after the update.

Therefore, we need techniques that support both updates and queries efficiently.

Topics:

1. Static data.
2. Dynamic data.
3. Static range queries.
4. Point updates.
5. Range updates.
6. Query-update trade-offs.
7. Preprocessing costs.
8. Update costs.
9. Rebuilding prefix sums.
10. Introduction to Fenwick Trees.
11. Introduction to Segment Trees.
12. Structure selection.

**Conceptual milestone:** Understand why ordinary prefix sums are ideal for static data but require additional structures for frequent updates.

## 📖 Chapter 13 — Fenwick Tree / Binary Indexed Tree

**Objective:** Understand a compact data structure for dynamic prefix queries.

A Fenwick Tree, also called a Binary Indexed Tree, supports efficient cumulative-frequency and sum operations.

Its important operations are:

- Point update.
- Prefix-sum query.
- Range-sum query.

Topics:

1. Introduction to Fenwick Trees.
2. Binary Indexed Tree representation.
3. One-based indexing.
4. Least Significant Bit.
5. `i & -i`.
6. Tree structure intuition.
7. Point updates.
8. Prefix queries.
9. Range queries.
10. Construction.
11. Coordinate compression connections.
12. C++20 implementation.
13. Complexity analysis.
14. Applications.
15. Common mistakes.

Important operation:

\[
lowbit(i)=i\ \&\ (-i)
\]

Update movement:

\[
i=i+lowbit(i)
\]

Query movement:

\[
i=i-lowbit(i)
\]

Both point updates and prefix queries take:

\[
\boxed{O(\log n)}
\]

**Conceptual milestone:** Understand how Fenwick Trees support dynamic cumulative queries using logarithmic operations.

## 📖 Chapter 14 — Segment Trees Fundamentals

**Objective:** Understand a tree-based structure for flexible range queries.

Imagine an array with 16 elements.

Instead of storing only one cumulative array, a Segment Tree divides the array into smaller intervals.

Each tree node stores information about a particular segment.

Topics:

1. Introduction to Segment Trees.
2. Interval representation.
3. Tree construction.
4. Recursive subdivision.
5. Leaf nodes.
6. Internal nodes.
7. Parent-child relationships.
8. Range-sum queries.
9. Point updates.
10. Query decomposition.
11. Recursive implementation.
12. Iterative implementation introduction.
13. Tree storage.
14. Complexity analysis.
15. C++20 implementation.

Important complexity:

Build:

\[
O(n)
\]

Point update:

\[
O(\log n)
\]

Range-sum query:

\[
O(\log n)
\]

**Conceptual milestone:** Understand how Segment Trees represent and combine information about array intervals.

## 📖 Chapter 15 — Advanced Segment Trees and Lazy Propagation

**Objective:** Understand efficient range updates and advanced query operations.

Topics:

1. Segment Tree review.
2. Range updates.
3. Lazy propagation intuition.
4. Deferred updates.
5. Lazy tags.
6. Range addition.
7. Range assignment.
8. Range-sum queries.
9. Update propagation.
10. Push and pull operations.
11. Node information merging.
12. Minimum and maximum queries.
13. Advanced interval queries.
14. C++20 implementation.
15. Complexity analysis.
16. Common implementation mistakes.

**Conceptual milestone:** Understand how Lazy Propagation avoids immediately updating every affected element.

## 📖 Chapter 16 — Sparse Tables and Static Range Queries

**Objective:** Understand efficient range queries when the underlying array does not change.

A Sparse Table preprocesses information about intervals of different lengths.

It is especially useful for static idempotent operations such as:

- Minimum.
- Maximum.
- Greatest Common Divisor.

Topics:

1. Introduction to Sparse Tables.
2. Static range-query requirements.
3. Power-of-two intervals.
4. Preprocessing.
5. Binary logarithms.
6. Interval decomposition.
7. Range Minimum Query.
8. Range Maximum Query.
9. GCD queries.
10. Idempotent operations.
11. Overlapping intervals.
12. C++20 implementation.
13. Complexity analysis.
14. Sparse Table versus Segment Tree.

For a static Range Minimum Query, a standard Sparse Table supports:

Preprocessing:

\[
O(n\log n)
\]

Query:

\[
O(1)
\]

**Conceptual milestone:** Understand why Sparse Tables can answer certain static range queries in constant time.

## 📖 Chapter 17 — Advanced Range-Query Algorithms and Offline Processing

**Objective:** Understand more advanced methods for processing range-query problems.

Topics:

1. Online queries.
2. Offline queries.
3. Query reordering.
4. Mo's Algorithm.
5. Query blocks.
6. Maintaining a current range.
7. Adding and removing elements.
8. Frequency-based range processing.
9. Coordinate compression.
10. Range-query optimisation.
11. Prefix sums with hash maps.
12. Persistent Segment Tree introduction.
13. Advanced query trade-offs.
14. Complexity analysis.

**Conceptual milestone:** Understand when rearranging the order of queries can improve overall processing efficiency.

## 📖 Chapter 18 — Range Query Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent range-query design and implementation.

Activities:

1. Prefix-sum construction.
2. Static range-sum queries.
3. Difference-array updates.
4. Multiple range additions.
5. Two-dimensional prefix sums.
6. Two-dimensional difference arrays.
7. Character-frequency queries.
8. Subarray-sum problems.
9. Fenwick Tree implementation.
10. Segment Tree implementation.
11. Lazy Propagation.
12. Sparse Table implementation.
13. Mo's Algorithm.
14. Complexity derivation.
15. Correctness proofs.
16. Benchmarking.
17. AKTU-style questions.
18. GATE-style questions.
19. Coding interview problems.
20. Engineering challenge.

**Conceptual milestone:** Independently choose and implement an appropriate range-query technique based on the operations and constraints.

---

# 🧩 3. Fundamental Concepts You Must Understand

Before learning Prefix Sum, understand a few basic ideas.

## 3.1 What Is an Array?

An array stores multiple elements in an ordered collection.

Example:

```cpp
int arr[] = {10, 20, 30, 40, 50};
```

Visual representation:

```text
Index:     0    1    2    3    4

Value:    10   20   30   40   50
```

Each element has an index.

## 3.2 What Is a Range?

A range represents a continuous section of an array.

Example:

```text
Array:

[10, 20, 30, 40, 50, 60]
```

Range from index 1 to index 4:

```text
[20, 30, 40, 50]
```

The range contains all elements between the two boundaries.

## 3.3 Inclusive and Exclusive Boundaries

This distinction is extremely important.

An inclusive range:

\[
[l,r]
\]

includes both index \(l\) and index \(r\).

Example:

\[
[1,4]
\]

includes indices:

```text
1, 2, 3, 4
```

A half-open range:

\[
[l,r)
\]

includes the left boundary but excludes the right boundary.

Example:

\[
[1,4)
\]

includes:

```text
1, 2, 3
```

C++ iterators frequently use half-open ranges.

We'll primarily use inclusive ranges for array-query explanations and clearly identify half-open ranges when needed.

---

# ⚡ 4. Prefix Sum — Building Cumulative Information

Let's understand Prefix Sum properly.

Consider:

```text
Array:

[5, 10, 15, 20, 25]
```

We want to calculate the cumulative sum.

Start from the first element.

```text
Position 0:

5
```

Next:

```text
Position 1:

5 + 10 = 15
```

Next:

```text
Position 2:

5 + 10 + 15 = 30
```

Continue:

```text
Position 3:

50

Position 4:

75
```

Final result:

```text
Original:

[5, 10, 15, 20, 25]

Prefix:

[5, 15, 30, 50, 75]
```

Every prefix position contains the sum of all previous elements, including itself.

## 4.1 Mathematical Formula

For an array \(A\):

\[
P[i]=\sum_{j=0}^{i}A[j]
\]

This means:

\[
P[i]=A[0]+A[1]+\cdots+A[i]
\]

## 4.2 Recursive Relationship

Instead of calculating every prefix from the beginning, we can use the previous prefix.

\[
P[i]=P[i-1]+A[i]
\]

For the first element:

\[
P[0]=A[0]
\]

This makes prefix construction efficient.

## 4.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

vector<long long> buildPrefix(
    const vector<int>& arr
) {

    int n = static_cast<int>(arr.size());

    vector<long long> prefix(n);

    if (n == 0) {
        return prefix;
    }

    prefix[0] = arr[0];

    for (int i = 1; i < n; i++) {

        prefix[i] = prefix[i - 1] + arr[i];
    }

    return prefix;
}

int main() {

    vector<int> arr = {5, 10, 15, 20, 25};

    vector<long long> prefix = buildPrefix(arr);

    for (long long x : prefix) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text
5 15 30 50 75
```

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(n)
\]

---

# 🎯 5. Prefix Sum with an Extra Zero

There is another implementation style that makes range queries easier.

Instead of creating a prefix array of size \(n\), create one of size \(n+1\).

The first element is zero.

Consider:

```text
Original Array:

[10, 20, 15, 30, 25]
```

Prefix array:

```text
[0, 10, 30, 45, 75, 100]
```

Notice that:

\[
P[0]=0
\]

\[
P[1]=10
\]

\[
P[2]=30
\]

\[
P[3]=45
\]

Each prefix position now represents the sum of the first \(i\) elements.

Mathematically:

\[
P[i]=\sum_{j=0}^{i-1}A[j]
\]

For \(i=0\), the sum is zero.

This convention makes the range-sum formula especially clean.

## C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

vector<long long> buildPrefix(
    const vector<int>& arr
) {

    int n = static_cast<int>(arr.size());

    vector<long long> prefix(n + 1, 0);

    for (int i = 0; i < n; i++) {

        prefix[i + 1] = prefix[i] + arr[i];
    }

    return prefix;
}
```

---

# 🔍 6. Range Sum Queries Using Prefix Sum

Now comes the interesting part.

Suppose:

```text
Array:

[10, 20, 15, 30, 25]
```

Prefix:

```text
[0, 10, 30, 45, 75, 100]
```

We want:

```text
Sum from index 1 to index 3.
```

The actual elements are:

```text
20 + 15 + 30
```

Answer:

\[
65
\]

But how can we calculate this using prefix sums?

## 6.1 Understanding the Subtraction

Look at:

\[
P[4]
\]

It contains:

\[
10+20+15+30
\]

Now look at:

\[
P[1]
\]

It contains:

\[
10
\]

Subtract:

\[
P[4]-P[1]
\]

\[
=(10+20+15+30)-10
\]

The common part disappears.

Remaining:

\[
20+15+30
\]

Therefore:

\[
\boxed{Sum(l,r)=P[r+1]-P[l]}
\]

## 6.2 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

long long rangeSum(
    const vector<long long>& prefix,
    int left,
    int right
) {

    return prefix[right + 1] - prefix[left];
}

int main() {

    vector<int> arr = {10, 20, 15, 30, 25};

    vector<long long> prefix(arr.size() + 1, 0);

    for (int i = 0; i < static_cast<int>(arr.size()); i++) {
        prefix[i + 1] = prefix[i] + arr[i];
    }

    cout << rangeSum(prefix, 1, 3);

    return 0;
}
```

Output:

```text
65
```

## 6.3 Complexity Comparison

Suppose:

\[
n=100000
\]

and there are:

\[
q=100000
\]

range-sum queries.

### Naive Approach

Each query may inspect every element.

Worst-case total complexity:

\[
O(nq)
\]

### Prefix Sum Approach

Preprocessing:

\[
O(n)
\]

Each query:

\[
O(1)
\]

Total:

\[
\boxed{O(n+q)}
\]

This is the power of preprocessing.

We perform some work once and reuse the result for many queries.

---

# 🧮 7. Prefix Sum with Negative Numbers

Prefix sums also work when arrays contain negative values.

Example:

```text
Array:

[5, -2, 4, -1, 3]
```

Prefix:

```text
[0, 5, 3, 7, 6, 9]
```

Notice that the prefix sum sometimes decreases.

That's perfectly valid.

For the range from index 1 to index 3:

\[
-2+4-1=1
\]

Using prefix sums:

\[
P[4]-P[1]
\]

\[
=6-5
\]

\[
\boxed{1}
\]

Prefix sums do not require positive numbers.

They work with positive, negative and zero values.

---

# 🧠 8. Prefix Sum and Subarray Problems

A subarray is a continuous section of an array.

Example:

```text
Array:

[2, 4, 6, 8]
```

Some possible subarrays:

```text
[2]

[4, 6]

[6, 8]

[2, 4, 6]

[2, 4, 6, 8]
```

But:

```text
[2, 6]
```

is not a subarray because the elements are not continuous.

## 8.1 Subarray Sum

Suppose:

```text
Array:

[3, 2, 5, 1, 4]
```

We want the sum of the subarray from index 1 to index 3.

\[
2+5+1=8
\]

Using prefix sums:

\[
Sum(l,r)=P[r+1]-P[l]
\]

## 8.2 Finding Subarrays with Sum K

Suppose we want to count subarrays whose sum equals a target \(K\).

A useful relationship is:

\[
P[r+1]-P[l]=K
\]

Rearrange:

\[
P[l]=P[r+1]-K
\]

This means that while processing a prefix sum, we can search for an earlier prefix sum equal to the current prefix minus \(K\).

A hash map can store the frequencies of previously encountered prefix sums.

## C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <unordered_map>
using namespace std;

long long countSubarraysWithSumK(
    const vector<int>& arr,
    long long k
) {

    unordered_map<long long, long long> frequency;

    long long prefix = 0;

    long long answer = 0;

    frequency[0] = 1;

    for (int x : arr) {

        prefix += x;

        long long required = prefix - k;

        if (frequency.count(required)) {
            answer += frequency[required];
        }

        frequency[prefix]++;
    }

    return answer;
}

int main() {

    vector<int> arr = {1, 2, 3, -2, 2};

    cout << countSubarraysWithSumK(arr, 3);

    return 0;
}
```

This approach uses a hash map to count earlier prefix sums.

Expected time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(n)
\]

The hash-table complexity is expected rather than a strict worst-case guarantee.

---

# ⚡ 9. Difference Arrays — The Reverse Side of Prefix Sum

Now let's learn the opposite technique.

Prefix Sum helps answer repeated range queries.

Difference Arrays help process repeated range updates.

Consider:

```text
Original Array:

[0, 0, 0, 0, 0]
```

We want to add 5 to indices 1 through 3.

Expected:

```text
[0, 5, 5, 5, 0]
```

A naive implementation:

```cpp
for (int i = 1; i <= 3; i++) {
    arr[i] += 5;
}
```

This takes time proportional to the updated range.

But what if we have thousands of updates?

Let's use a difference array.

## 9.1 What Is a Difference Array?

A Difference Array stores the difference between consecutive elements.

For an original array \(A\):

\[
D[0]=A[0]
\]

For later positions:

\[
D[i]=A[i]-A[i-1]
\]

Example:

```text
Original:

[10, 15, 20, 25, 30]
```

Difference:

```text
[10, 5, 5, 5, 5]
```

Why?

\[
15-10=5
\]

\[
20-15=5
\]

\[
25-20=5
\]

\[
30-25=5
\]

## 9.2 Reconstructing the Original Array

Take cumulative sums of the difference array.

```text
Difference:

[10, 5, 5, 5, 5]
```

Cumulative sums:

```text
10

10 + 5 = 15

15 + 5 = 20

20 + 5 = 25

25 + 5 = 30
```

Result:

```text
[10, 15, 20, 25, 30]
```

Therefore:

**Prefix Sum reconstructs the original array from its difference representation.**

---

# 🎯 10. Performing a Range Update with a Difference Array

Consider:

```text
Initial Array:

[0, 0, 0, 0, 0, 0]
```

We want:

```text
Add 5 to indices 1 through 3.
```

Create a difference array:

```text
D = [0, 0, 0, 0, 0, 0]
```

Apply:

\[
D[l]+=x
\]

\[
D[r+1]-=x
\]

Here:

\[
l=1,\quad r=3,\quad x=5
\]

Therefore:

```text
D[1] += 5

D[4] -= 5
```

New difference array:

```text
[0, 5, 0, 0, -5, 0]
```

Now calculate prefix sums:

```text
[0, 5, 5, 5, 0, 0]
```

That's our expected result.

## 10.1 Why Does This Work?

At index 1, we introduce an increase of 5.

The cumulative sum carries this increase forward.

At index 4, we subtract 5.

The cumulative contribution becomes zero again.

So the increase exists exactly from index 1 through index 3.

That's the mathematical magic behind Difference Arrays.

## 10.2 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {

    int n = 6;

    vector<long long> diff(n + 1, 0);

    int left = 1;
    int right = 3;
    int value = 5;

    diff[left] += value;

    diff[right + 1] -= value;

    vector<long long> result(n);

    long long current = 0;

    for (int i = 0; i < n; i++) {

        current += diff[i];

        result[i] = current;
    }

    for (long long x : result) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text
0 5 5 5 0 0
```

---

# 🔥 11. Multiple Range Updates

Now let's make things more interesting.

Initial array:

```text
[0, 0, 0, 0, 0, 0]
```

Operations:

```text
Operation 1:

Add 3 to indices 1 through 4.

Operation 2:

Add 2 to indices 2 through 5.

Operation 3:

Add 5 to indices 0 through 2.
```

We don't update every array element immediately.

Instead, record the difference-array changes.

### Operation 1

\[
D[1]+=3
\]

\[
D[5]-=3
\]

### Operation 2

\[
D[2]+=2
\]

\[
D[6]-=2
\]

### Operation 3

\[
D[0]+=5
\]

\[
D[3]-=5
\]

After all updates, calculate cumulative sums.

Final result:

```text
[5, 8, 10, 5, 5, 2]
```

The complexity becomes:

For \(q\) updates:

\[
O(q)
\]

For reconstructing the array:

\[
O(n)
\]

Total:

\[
\boxed{O(n+q)}
\]

This is much more efficient than repeatedly modifying every element in every range.

---

# 🖼️ 12. Two-Dimensional Prefix Sum

Now imagine a classroom divided into rows and columns.

Each cell contains a number.

```text
Matrix:

1  2  3

4  5  6

7  8  9
```

We want to calculate the sum of a rectangular region.

For example:

```text
2  3

5  6
```

The answer is:

\[
2+3+5+6=16
\]

A one-dimensional prefix sum cannot directly answer arbitrary rectangular queries.

We need a two-dimensional prefix sum.

## 12.1 What Is a 2D Prefix Sum?

A 2D Prefix Sum stores the sum of all elements from the top-left corner of the matrix to a particular position.

We use a prefix matrix with an extra zero row and zero column.

For the original matrix:

```text
1 2 3

4 5 6

7 8 9
```

The prefix matrix becomes:

```text
0  0   0   0

0  1   3   6

0  5  12  21

0 12  27  45
```

## 12.2 Mathematical Formula

\[
P[i][j]
=
A[i-1][j-1]
+
P[i-1][j]
+
P[i][j-1]
-
P[i-1][j-1]
\]

Why subtract the top-left overlapping region?

Because when we add the top and left prefix regions, their intersection is counted twice.

We subtract it once to correct the result.

This is an application of the **Inclusion-Exclusion Principle**.

## 12.3 Rectangle Sum Query

Suppose we need the rectangle:

\[
(r_1,c_1)\rightarrow(r_2,c_2)
\]

Using a one-based padded prefix matrix:

\[
\begin{aligned}
Sum={}&P[r_2+1][c_2+1]\\
&-P[r_1][c_2+1]\\
&-P[r_2+1][c_1]\\
&+P[r_1][c_1]
\end{aligned}
\]

The final addition restores the top-left overlapping region that was subtracted twice.

## 12.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

vector<vector<long long>> build2DPrefix(
    const vector<vector<int>>& matrix
) {

    int rows = static_cast<int>(matrix.size());

    int cols = rows == 0
        ? 0
        : static_cast<int>(matrix[0].size());

    vector<vector<long long>> prefix(
        rows + 1,
        vector<long long>(cols + 1, 0)
    );

    for (int i = 1; i <= rows; i++) {

        for (int j = 1; j <= cols; j++) {

            prefix[i][j] =
                matrix[i - 1][j - 1]
                + prefix[i - 1][j]
                + prefix[i][j - 1]
                - prefix[i - 1][j - 1];
        }
    }

    return prefix;
}

long long rectangleSum(
    const vector<vector<long long>>& prefix,
    int r1,
    int c1,
    int r2,
    int c2
) {

    return prefix[r2 + 1][c2 + 1]
         - prefix[r1][c2 + 1]
         - prefix[r2 + 1][c1]
         + prefix[r1][c1];
}

int main() {

    vector<vector<int>> matrix = {
        {1, 2, 3},
        {4, 5, 6},
        {7, 8, 9}
    };

    auto prefix = build2DPrefix(matrix);

    cout << rectangleSum(prefix, 0, 1, 1, 2);

    return 0;
}
```

Output:

```text
16
```

Preprocessing:

\[
O(RC)
\]

Each rectangular query:

\[
O(1)
\]

Where \(R\) and \(C\) are the number of rows and columns.

---

# 📊 13. Prefix Sum on Frequencies and Strings

Prefix sums are not limited to ordinary addition of numbers.

They can also store cumulative frequencies.

Suppose:

```text
String:

"abacaba"
```

We want to answer:

**How many times does character 'a' appear between two positions?**

One approach is to build a separate prefix-frequency array for each relevant character.

For character `'a'`:

```text
Position: 0 1 2 3 4 5 6

String:   a b a c a b a

Prefix:   1 1 2 2 3 3 4
```

The number of `'a'` characters between indices \(l\) and \(r\) is:

\[
Count(l,r)=P[r+1]-P[l]
\]

This is useful in:

- Character-frequency queries.
- DNA sequence analysis.
- Text processing.
- Binary-string problems.
- Categorical data analysis.

For a small fixed alphabet, multiple prefix-frequency arrays can be practical.

For larger or dynamic alphabets, other data structures may be more suitable.

---

# ⚖️ 14. Static Versus Dynamic Range Queries

Now let's understand an important limitation.

Suppose:

```text
Array:

[10, 20, 30, 40, 50]
```

We build prefix sums:

```text
[0, 10, 30, 60, 100, 150]
```

Now someone updates index 2:

```text
arr[2] = 100
```

The original array becomes:

```text
[10, 20, 100, 40, 50]
```

But the old prefix array is no longer correct.

We would need to rebuild it.

Rebuilding takes:

\[
O(n)
\]

If updates are frequent, ordinary Prefix Sum may not be the best structure.

This is why we need Fenwick Trees and Segment Trees.

| Structure | Point Update | Range Sum Query | Typical Use |
|---|---:|---:|---|
| Prefix Sum | O(n) to rebuild | O(1) | Static arrays |
| Fenwick Tree | O(log n) | O(log n) | Dynamic sums |
| Segment Tree | O(log n) | O(log n) | Flexible dynamic range queries |
| Sparse Table | Not efficiently supported | O(1) for suitable idempotent operations | Static minimum/maximum/GCD |

The correct structure depends on the operations we need.

---

# 🌳 15. Fenwick Tree — Binary Indexed Tree

A Fenwick Tree is a data structure that supports efficient cumulative queries and point updates.

It is also called a Binary Indexed Tree.

Imagine a large array.

Instead of recalculating the entire prefix after every update, we maintain carefully selected partial sums.

These partial sums allow us to process operations in logarithmic time.

## 15.1 The Least Significant Set Bit

A Fenwick Tree uses:

\[
lowbit(i)=i\ \&\ (-i)
\]

This expression extracts the lowest set bit of a positive integer.

Example:

```text
i = 12

Binary:

1100
```

The lowest set bit is:

```text
0100
```

Therefore:

\[
lowbit(12)=4
\]

## 15.2 Update Operation

To add a value at index \(i\):

```text
while i <= n:

    tree[i] += value

    i += lowbit(i)
```

## 15.3 Prefix Query

To calculate the sum from index 1 to index \(i\):

```text
while i > 0:

    answer += tree[i]

    i -= lowbit(i)
```

## 15.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

class FenwickTree {

private:

    int n;

    vector<long long> tree;

public:

    FenwickTree(int size) {

        n = size;

        tree.assign(n + 1, 0);
    }

    void update(int index, long long value) {

        while (index <= n) {

            tree[index] += value;

            index += index & -index;
        }
    }

    long long prefixSum(int index) const {

        long long answer = 0;

        while (index > 0) {

            answer += tree[index];

            index -= index & -index;
        }

        return answer;
    }

    long long rangeSum(int left, int right) const {

        return prefixSum(right) - prefixSum(left - 1);
    }
};

int main() {

    FenwickTree bit(5);

    vector<int> arr = {10, 20, 30, 40, 50};

    for (int i = 0; i < 5; i++) {
        bit.update(i + 1, arr[i]);
    }

    cout << bit.rangeSum(2, 4);

    return 0;
}
```

Output:

```text
90
```

The query calculates:

\[
20+30+40=90
\]

Both point updates and prefix queries take:

\[
O(\log n)
\]

This implementation uses one-based indexing.

---

# 🌲 16. Segment Tree — Flexible Range Queries

A Segment Tree is a tree-based data structure that stores information about intervals.

Imagine:

```text
Array:

[2, 4, 6, 8, 10, 12, 14, 16]
```

Instead of storing only cumulative sums, we divide the array into smaller segments.

For example:

```text
Entire array:

[0, 7]
```

Divide:

```text
[0, 3]       [4, 7]
```

Divide again:

```text
[0, 1] [2, 3] [4, 5] [6, 7]
```

Continue until each leaf represents one array element.

Each internal node stores information obtained by combining its children.

For a sum Segment Tree:

\[
NodeSum=LeftSum+RightSum
\]

## 16.1 Important Operations

A Segment Tree generally supports:

- Building the tree.
- Point updates.
- Range queries.

## 16.2 Complexity

Build:

\[
O(n)
\]

Point update:

\[
O(\log n)
\]

Range query:

\[
O(\log n)
\]

Space:

\[
O(n)
\]

The exact implementation and stored information depend on the problem.

## 16.3 Why Is It More Flexible?

A Fenwick Tree is excellent for many prefix-sum and related operations.

A Segment Tree can support a broader collection of associative range operations, such as:

- Sum.
- Minimum.
- Maximum.
- Greatest Common Divisor.
- Custom aggregate information.

More advanced versions can support range updates using Lazy Propagation.

---

# 🧊 17. Sparse Table — Fast Static Range Queries

A Sparse Table is useful when the array does not change.

Suppose:

```text
Array:

[8, 3, 6, 2, 7, 1, 9]
```

We repeatedly ask:

```text
What is the minimum between index 1 and index 5?
```

The answer is:

\[
1
\]

If the array is static, we can preprocess minimum values for intervals of different lengths.

A Sparse Table stores answers for intervals whose lengths are powers of two.

## 17.1 Interval Sizes

```text
Length 1

Length 2

Length 4

Length 8

...
```

The idea is to combine precomputed overlapping intervals.

For a Range Minimum Query:

\[
k=\lfloor\log_2(r-l+1)\rfloor
\]

Then:

\[
RMQ(l,r)=
\min(
ST[k][l],
ST[k][r-2^k+1]
)
\]

Why does overlapping work?

Because minimum is an idempotent operation:

\[
\min(x,x)=x
\]

An overlapping value does not change the result when included twice.

This constant-time technique is not valid for ordinary sums because adding an overlapping region twice would change the answer.

## 17.2 Complexity

Preprocessing:

\[
O(n\log n)
\]

Query:

\[
O(1)
\]

Space:

\[
O(n\log n)
\]

Sparse Tables are particularly useful for static Range Minimum, Range Maximum and GCD queries.

---

# 🧠 18. Offline Queries and Mo's Algorithm

Sometimes the order of queries does not matter.

Instead of answering queries in the order received, we can reorder them to make processing more efficient.

This is called offline query processing.

Mo's Algorithm is one example.

## Basic Idea

1. Store all queries.
2. Divide the array into blocks.
3. Sort queries according to their left block and right boundary.
4. Maintain a current interval.
5. Expand or shrink the interval to process each query.
6. Reuse the information maintained from the previous query.

Mo's Algorithm is useful when we can efficiently add or remove elements while maintaining an answer.

Examples include:

- Distinct-element counts in ranges.
- Frequency-based queries.
- Other range statistics with suitable add/remove operations.

Its performance depends on the maintained operation and query ordering.

A common complexity target is approximately:

\[
O((n+q)\sqrt n)
\]

for suitable problems, with implementation-specific variations.

---

# 📊 19. Complexity Comparison of Range-Query Techniques

Let:

- \(n\) = number of array elements.
- \(q\) = number of queries.
- \(R\) = matrix rows.
- \(C\) = matrix columns.

| Technique | Preprocessing | Query | Update | Typical Application |
|---|---:|---:|---:|---|
| Naive range sum | O(1) | O(n) | O(1) per element | Very few queries |
| Prefix Sum | O(n) | O(1) | O(n) rebuild | Static range sums |
| Difference Array | O(n) | Reconstruction O(n) | O(1) per range update | Batch range additions |
| 2D Prefix Sum | O(RC) | O(1) | Rebuild after changes | Static rectangle sums |
| Fenwick Tree | O(n log n) with repeated updates | O(log n) | O(log n) point update | Dynamic sums |
| Segment Tree | O(n) | O(log n) | O(log n) point update | Dynamic range aggregates |
| Sparse Table | O(n log n) | O(1) for suitable operations | Not designed for updates | Static RMQ |
| Mo's Algorithm | Query sorting and setup | Amortised movement-based processing | Not a general update structure | Offline range statistics |

The table describes standard implementations and common operation models.

---

# ⚠️ 20. Important Edge Cases and Common Mistakes

These techniques often fail because of small indexing mistakes.

Always test:

1. Empty arrays.
2. Single-element arrays.
3. Full-array queries.
4. Single-position queries.
5. Queries beginning at index zero.
6. Queries ending at the final index.
7. Negative values.
8. Repeated values.
9. Zero-valued updates.
10. Negative range updates.
11. Overlapping updates.
12. Non-overlapping updates.
13. Large cumulative sums.
14. Large matrices.
15. Invalid range boundaries.
16. Empty query sets.
17. Integer overflow.
18. One-based versus zero-based indexing.

### Common Mistake 1 — Forgetting the Extra Zero

When using:

```cpp
prefix(n + 1, 0);
```

the correct range formula is:

```cpp
prefix[right + 1] - prefix[left]
```

### Common Mistake 2 — Using the Wrong Right Boundary

For an inclusive range update:

```cpp
diff[left] += value;
diff[right + 1] -= value;
```

### Common Mistake 3 — Incorrect Difference Reconstruction

You must calculate cumulative sums.

The difference array is not the final updated array.

### Common Mistake 4 — Forgetting the 2D Overlap

The top-left overlapping region must be corrected using inclusion-exclusion.

### Common Mistake 5 — Using Prefix Sum for Frequent Updates Without Rebuilding

An ordinary prefix array becomes invalid when its underlying array changes.

### Common Mistake 6 — Confusing Fenwick Tree Indexing

The common Fenwick Tree implementation uses one-based indices.

### Common Mistake 7 — Assuming Sparse Table Supports Arbitrary Updates

Sparse Tables are designed for static data.

---

# 💻 21. C++20 Programming Standards

C++20 is the primary implementation language.

Important headers:

```cpp
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <unordered_map>
#include <cmath>
#include <limits>
```

Recommended practices:

1. Use `long long` when cumulative sums may exceed the `int` range.
2. Use `const` references when appropriate.
3. Check array boundaries.
4. Make indexing conventions explicit.
5. Use descriptive variable names.
6. Avoid unnecessary copying.
7. Validate input dimensions.
8. Test empty and single-element cases.
9. Understand integer overflow.
10. Document important invariants.
11. Compare preprocessing and query costs.
12. Choose data structures based on actual operations.

---

# 🐍 22. Python Reference Implementations

Python provides a simple way to understand cumulative computation.

## Prefix Sum

```python
def build_prefix(arr):

    prefix = [0] * (len(arr) + 1)

    for i in range(len(arr)):

        prefix[i + 1] = prefix[i] + arr[i]

    return prefix
```

## Range Sum

```python
def range_sum(prefix, left, right):

    return prefix[right + 1] - prefix[left]
```

## Difference Array

```python
def apply_range_updates(n, updates):

    diff = [0] * (n + 1)

    for left, right, value in updates:

        diff[left] += value

        diff[right + 1] -= value

    result = [0] * n

    current = 0

    for i in range(n):

        current += diff[i]

        result[i] = current

    return result
```

## Example

```python
updates = [
    (1, 4, 3),
    (2, 5, 2),
    (0, 2, 5)
]

print(apply_range_updates(6, updates))
```

Output:

```text
[5, 8, 10, 5, 5, 2]
```

---

# 🎓 23. Four Integrated Learning Perspectives

## 23.1 AKTU Examination Preparation

Prepare:

- Prefix Sum definition.
- Prefix Sum construction.
- Range-sum formula.
- Difference Array.
- Multiple range updates.
- Two-dimensional Prefix Sum.
- Inclusion-Exclusion Principle.
- Fenwick Tree.
- Segment Tree.
- Sparse Table.
- Complexity analysis.

Practise numerical examples, diagrams, algorithms, dry runs and programming questions.

## 23.2 GATE Preparation

Develop analytical skills through:

- Prefix-sum derivations.
- Subarray-sum relationships.
- Range-update reasoning.
- Difference-array reconstruction.
- Matrix inclusion-exclusion.
- Fenwick Tree operations.
- Segment Tree complexity.
- Static versus dynamic queries.
- Idempotent operations.
- Offline query processing.

Practise MCQ, MSQ and NAT formats.

## 23.3 Industry and LeetCode Preparation

Practise:

- Range Sum Query.
- Range Sum Query 2D.
- Subarray Sum Equals K.
- Continuous Subarray Sum.
- Product of Array Except Self.
- Corporate Flight Bookings.
- Car Pooling.
- Range Addition.
- Count of Smaller Numbers After Self.
- Range Minimum Query.
- Count of Smaller Elements.
- Maximum Sum Rectangle.
- Range Frequency Queries.

Progress through Easy, Medium and Hard problems.

## 23.4 Systems Engineering and Open Source

Understand applications in:

- Database aggregation.
- Resource-usage analysis.
- Event statistics.
- Log processing.
- Image processing.
- Matrix computations.
- Performance monitoring.
- Financial transaction analysis.
- Dynamic data-processing systems.
- Memory-efficient query structures.

---

# 🧪 24. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Cumulative computation.
- Prefix Sum.
- Range queries.
- Difference Arrays.
- Static and dynamic data.
- Fenwick Trees.
- Segment Trees.
- Sparse Tables.

## A2 — Mathematical Test

Evaluate:

- Prefix-sum derivation.
- Range-sum derivation.
- Difference-array reconstruction.
- Inclusion-exclusion.
- Complexity calculations.
- Fenwick Tree index movement.
- Segment Tree interval analysis.

## A3 — Implementation Test

Evaluate:

- Prefix Sum construction.
- Range-sum queries.
- Difference Arrays.
- Multiple range updates.
- 2D Prefix Sum.
- 2D Difference Arrays.
- Fenwick Tree.
- Segment Tree.
- Sparse Table.

## A4 — Problem-Solving Test

Evaluate:

- Subarray-sum problems.
- Frequency queries.
- Range-update problems.
- Matrix queries.
- Dynamic range queries.
- Offline processing.
- Brute-force optimisation.
- Unfamiliar problems.

## A5 — Engineering Challenge

Evaluate:

- Correctness.
- Implementation quality.
- Complexity.
- Memory efficiency.
- Query performance.
- Update performance.
- Testing.
- Benchmarking.
- Technical documentation.

---

# 📊 25. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied range-query techniques |
| L1 | Concepts Understood | Can explain Prefix Sum and Difference Arrays |
| L2 | Implementation Completed | Can implement fundamental techniques |
| L3 | Standard Problems Solved | Can solve familiar range-query problems |
| L4 | Unfamiliar Problems Solved | Can apply advanced range-query structures |
| L5 | Advanced Mastery Demonstrated | Can design and evaluate efficient query systems |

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

# 🏗️ 27. Engineering Challenge — Build a Range Query and Update Engine

**Project Name:** RangeCore — Efficient Range Processing Engine

## Objective

Build a C++20 application that processes range queries and updates using multiple algorithmic techniques.

## Required Features

1. Store an integer array.
2. Implement Prefix Sum.
3. Implement static range-sum queries.
4. Implement Difference Arrays.
5. Process multiple range additions.
6. Reconstruct updated arrays.
7. Implement two-dimensional Prefix Sum.
8. Implement rectangular sum queries.
9. Handle negative values.
10. Support empty and single-element arrays.
11. Validate query boundaries.
12. Compare naive and optimised approaches.
13. Count query operations.
14. Measure execution time.

## Advanced Features

1. Implement a Fenwick Tree.
2. Implement a Segment Tree.
3. Implement range minimum queries.
4. Implement Lazy Propagation.
5. Implement a Sparse Table.
6. Support point updates.
7. Support range updates.
8. Add character-frequency queries.
9. Add subarray-sum counting.
10. Implement offline range processing.
11. Compare memory consumption.
12. Benchmark different query distributions.

## Engineering Questions

After completing the project, answer:

- Why is Prefix Sum useful for repeated range queries?
- Why does subtracting two prefix sums produce a range sum?
- Why do Difference Arrays require only boundary modifications?
- Why is Prefix Sum inefficient when updates are frequent?
- Why does a Fenwick Tree use the lowest set bit?
- Why can a Segment Tree support more flexible range operations?
- Why does a Sparse Table support O(1) minimum queries?
- Why does overlapping work for minimum but not ordinary sum?
- What is the difference between online and offline queries?
- How does Mo's Algorithm reuse information between queries?

The project should demonstrate mathematical understanding, algorithmic selection and practical implementation skills.

---

# 📁 28. Suggested Repository Organisation

```text
16-prefix-sum-difference-arrays-and-range-queries/
│
├── README.md
│
├── concepts/
│   ├── cumulative-computation-and-range-queries.md
│   ├── prefix-sum-fundamentals.md
│   ├── prefix-sum-range-queries.md
│   ├── prefix-sum-mathematics.md
│   ├── advanced-prefix-sum.md
│   ├── prefix-sum-subarray-problems.md
│   ├── difference-array-fundamentals.md
│   ├── multiple-range-updates.md
│   ├── two-dimensional-prefix-sum.md
│   ├── two-dimensional-difference-arrays.md
│   ├── frequency-and-string-prefix-sums.md
│   ├── static-and-dynamic-range-queries.md
│   ├── fenwick-tree.md
│   ├── segment-tree.md
│   ├── advanced-segment-tree-and-lazy-propagation.md
│   ├── sparse-table.md
│   ├── offline-range-queries.md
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

1. Understand arrays and indexing first.
2. Understand inclusive and exclusive ranges.
3. Build Prefix Sum manually.
4. Derive the range-sum formula.
5. Practise queries containing negative values.
6. Understand why the extra zero simplifies indexing.
7. Learn Difference Arrays after Prefix Sum.
8. Understand boundary cancellation.
9. Reconstruct the original array using cumulative sums.
10. Practise multiple range updates.
11. Understand two-dimensional Prefix Sum.
12. Derive inclusion-exclusion.
13. Understand static and dynamic data.
14. Learn Fenwick Trees step by step.
15. Understand one-based Fenwick indexing.
16. Understand Segment Tree intervals.
17. Learn Lazy Propagation only after basic Segment Trees.
18. Understand Sparse Table prerequisites.
19. Distinguish sum queries from idempotent queries.
20. Understand offline processing.
21. Develop brute-force solutions first.
22. Analyse preprocessing costs.
23. Test boundary conditions.
24. Avoid integer overflow.
25. Solve unfamiliar range-query problems independently.

---

# 🏁 30. Module Completion Criteria

You can consider Module 16 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain cumulative computation.
- [ ] Understand range queries.
- [ ] Explain Prefix Sum.
- [ ] Understand the extra-zero convention.
- [ ] Explain range-sum subtraction.
- [ ] Understand Difference Arrays.
- [ ] Explain range-update cancellation.
- [ ] Understand 2D Prefix Sum.
- [ ] Explain inclusion-exclusion.
- [ ] Understand Fenwick Trees.
- [ ] Understand Segment Trees.
- [ ] Explain Lazy Propagation.
- [ ] Understand Sparse Tables.
- [ ] Understand offline queries.

## Programming Ability

- [ ] Build a Prefix Sum array.
- [ ] Answer static range-sum queries.
- [ ] Handle negative values.
- [ ] Count subarrays with sum K.
- [ ] Implement Difference Arrays.
- [ ] Process multiple range updates.
- [ ] Implement 2D Prefix Sum.
- [ ] Implement 2D Difference Arrays.
- [ ] Implement Fenwick Trees.
- [ ] Implement Segment Trees.
- [ ] Implement Lazy Propagation.
- [ ] Implement Sparse Tables.

## Algorithmic Understanding

- [ ] Derive the prefix-sum formula.
- [ ] Derive the difference-array update rule.
- [ ] Understand inclusion-exclusion.
- [ ] Compare naive and optimised queries.
- [ ] Understand static versus dynamic queries.
- [ ] Analyse Fenwick Tree complexity.
- [ ] Analyse Segment Tree complexity.
- [ ] Understand Sparse Table limitations.
- [ ] Recognise offline-query opportunities.
- [ ] Select suitable range-query structures.

## Engineering Ability

- [ ] Write maintainable C++20 code.
- [ ] Handle indexing correctly.
- [ ] Avoid integer overflow.
- [ ] Test boundary conditions.
- [ ] Compare algorithmic approaches.
- [ ] Benchmark query performance.
- [ ] Analyse memory usage.
- [ ] Complete RangeCore.
- [ ] Demonstrate A1–A5 mastery.

---

# 🚀 31. Final Mission — Learn to Reuse Computation

The most important lesson of this module is not a formula.

It is a way of thinking.

A beginner calculates the same range repeatedly.

A programmer builds Prefix Sum arrays and uses Difference Arrays.

A computer scientist understands cumulative relationships, inclusion-exclusion and mathematical invariants.

An engineer selects Fenwick Trees, Segment Trees, Sparse Tables or offline algorithms based on actual query and update requirements.

Your mission is to develop all four levels.

Remember:

- Prefix Sum makes repeated static range-sum queries efficient.
- Difference Arrays make repeated range additions efficient.
- Two-dimensional Prefix Sum handles rectangular queries.
- Fenwick Trees support dynamic cumulative queries.
- Segment Trees support flexible dynamic range operations.
- Lazy Propagation handles suitable range updates efficiently.
- Sparse Tables answer certain static queries in O(1).
- Mo's Algorithm can optimise suitable offline range-query problems.

**Don't calculate the same information again and again.** 🧠

**Preprocess intelligently. Reuse computation. Optimise the entire algorithm.** ⚡

**Understand the mathematics, implement the structures and become an independent problem solver.** 🚀

---

# 🎯 Module 16 Begins Here

**First Learning Chapter:**

## Chapter 01 — Introduction to Cumulative Computation and Range Queries

Your first mission is to understand arrays, continuous ranges, query boundaries, repeated calculations and the difference between naive and optimised range processing.

We'll begin with everyday examples and gradually build the mathematical foundations needed for Prefix Sum and Difference Arrays. 💻
