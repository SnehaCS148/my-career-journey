# Module 28 — Advanced Algorithmic Techniques 🧠⚡

> **Stage:** V — Graph Theory & Advanced Algorithms 🌐  
> **Primary Language:** C++20 💻  
> **Secondary Language:** Python 🐍  
> **Learning Level:** Beginner → Intermediate → Advanced 🚀  
> **Prerequisites:** Modules 01–27, particularly Recursion, Complexity Analysis, Sorting, Binary Search, Hashing, Heaps, Graphs, Greedy Algorithms and Dynamic Programming.

---

# 🌟 0. Welcome to Advanced Algorithmic Techniques

Imagine someone gives you this problem:

You have 1,000,000 numbers.

You need to find whether there are two numbers whose sum equals a particular target.

A simple solution checks every possible pair.

But checking every pair requires approximately:

\[
\frac{n(n-1)}{2}
\]

comparisons.

For one million elements, that's approximately 500 billion pairs. 😭

Not exactly a relaxing afternoon.

Now imagine someone tells you that you can sort the array and use two pointers.

Suddenly, the problem becomes much easier to solve efficiently.

This is the central idea of advanced algorithmic thinking:

**Instead of blindly performing operations, discover a structure that allows you to avoid unnecessary work.** 🧠

## 0.1 What Are Advanced Algorithmic Techniques?

Advanced algorithmic techniques are specialised strategies used to solve problems efficiently when ordinary approaches are insufficient.

They help us:

- Divide large problems into smaller problems.
- Reduce the search space.
- Process queries efficiently.
- Exploit mathematical properties.
- Use randomness strategically.
- Transform difficult problems into easier ones.
- Optimise computational resources.
- Combine multiple algorithmic paradigms.

## 0.2 The Big Picture

```text
                 COMPLEX PROBLEM
                        |
                        v
              UNDERSTAND STRUCTURE
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
   DIVIDE          REDUCE SEARCH     REORDER WORK
       |                |                |
 Divide & Conquer    Meet in Middle   Offline Queries
       |                |                |
       +----------------+----------------+
                        |
                        v
                 SPECIALISED TOOLS
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
    RANDOMISED       MATHEMATICAL      STRING
    ALGORITHMS        TECHNIQUES       ALGORITHMS
       |                |                |
       +----------------+----------------+
                        |
                        v
                OPTIMISED SOLUTIONS
```

## 0.3 Module Roadmap

| Chapter | Topic | Primary Objective |
|---|---|---|
| 01 | Advanced Algorithmic Thinking | Understand how to approach unfamiliar problems |
| 02 | Divide and Conquer | Break problems into independent smaller problems |
| 03 | Advanced Divide and Conquer | Optimise recursive problem-solving |
| 04 | Meet in the Middle | Reduce exponential search complexity |
| 05 | Square Root Decomposition | Trade preprocessing for faster queries |
| 06 | Mo's Algorithm | Process offline range queries efficiently |
| 07 | Offline Query Processing | Reorder queries to reduce computational work |
| 08 | Randomised Algorithms | Use randomness to improve expected performance |
| 09 | Advanced Binary Search Techniques | Exploit monotonicity and search structures |
| 10 | Coordinate Compression | Replace large values with compact ranks |
| 11 | Advanced String Algorithms | Process strings efficiently |
| 12 | KMP and Prefix Function | Find patterns without repeated comparisons |
| 13 | Z Algorithm | Analyse prefix matches across a string |
| 14 | Rolling Hash and String Matching | Compare substrings efficiently |
| 15 | Number Theory Foundations | Understand divisibility and prime numbers |
| 16 | Sieve and Prime Factorisation | Precompute number-theoretic information |
| 17 | Modular Arithmetic and Fast Exponentiation | Perform efficient arithmetic |
| 18 | GCD, Extended Euclid and Modular Inverse | Solve mathematical problems |
| 19 | Advanced Mathematical Techniques | Apply combinatorics and specialised methods |
| 20 | Computational Geometry Fundamentals | Solve geometric problems |
| 21 | Bitwise and Mathematical Optimisation | Combine mathematical reasoning with bit operations |
| 22 | Algorithm Selection and Hybrid Techniques | Combine algorithms intelligently |
| 23 | Systems Engineering Applications | Apply advanced techniques to real systems |
| 24 | Correctness, Complexity and Debugging | Verify advanced implementations |
| 25 | Engineering Laboratory and Assessments | Build an Advanced Algorithm Toolkit |

---

# 📖 CHAPTER 01 — Advanced Algorithmic Thinking

## 1.1 Why Do We Need Advanced Techniques?

Imagine you are given an array of n elements.

You need to answer:

> What is the sum of elements from index l to index r?

If there is only one query, a simple loop works.

But what if there are 1,000,000 queries?

Calculating every answer independently may take:

\[
O(nq)
\]

where:

- n = array size.
- q = number of queries.

We need to avoid repeatedly processing the same information.

This is where algorithmic techniques become useful.

## 1.2 Four Questions Before Writing Code

Whenever you encounter an unfamiliar problem, ask:

**Question 1:** Can I reduce the search space? 🔍

**Question 2:** Can I preprocess information once and reuse it? 💾

**Question 3:** Can I divide the problem into smaller independent problems? 🧩

**Question 4:** Can I change the order in which operations are performed? 🔄

These questions reveal possible algorithmic approaches.

## 1.3 Algorithmic Paradigms

A paradigm is a general way of designing algorithms.

| Paradigm | Main Idea | Example |
|---|---|---|
| Brute Force | Examine possibilities directly | All-pairs checking |
| Divide and Conquer | Split, solve, combine | Merge Sort |
| Greedy | Make justified local choices | Kruskal |
| Dynamic Programming | Reuse subproblem results | Knapsack |
| Backtracking | Explore and undo choices | N-Queens |
| Randomised | Use random choices | Randomised Quick Sort |
| Offline Processing | Reorder queries before answering | Mo's Algorithm |

## 1.4 The Complexity Ladder

```text
             O(1)
              |
             O(log n)
              |
              O(n)
              |
           O(n log n)
              |
             O(n²)
              |
             O(n³)
              |
             O(2ⁿ)
              |
              O(n!)
```

Generally, lower growth rates are preferable for large inputs.

However, actual performance also depends on:

- Constant factors.
- Memory usage.
- Input distribution.
- Cache behaviour.
- Implementation details.

An algorithm with a better asymptotic complexity is not automatically faster for every small input.

---

# 📖 CHAPTER 02 — Divide and Conquer

## 2.1 Understanding the Idea

Imagine you need to organise 64 books alphabetically.

You could sort all 64 books directly.

But another approach is:

1. Divide the books into smaller groups.
2. Sort each group.
3. Combine the sorted groups.

This is the intuition behind Divide and Conquer.

## 2.2 Definition

Divide and Conquer is an algorithmic technique that:

1. Divides a problem into smaller subproblems.
2. Solves those subproblems.
3. Combines their results to produce the final solution.

Visualisation:

```text
                 PROBLEM
                    |
          +---------+---------+
          |                   |
       Problem A           Problem B
          |                   |
       +--+--+             +--+--+
       |     |             |     |
      A1    A2            B1    B2
       |     |             |     |
       +--+--+             +--+--+
          |                   |
          +---------+---------+
                    |
                    v
              FINAL ANSWER
```

## 2.3 The Three Steps

### Divide

Break the original problem into smaller subproblems.

### Conquer

Solve each subproblem recursively.

### Combine

Merge the subproblem answers into one final result.

## 2.4 Example — Binary Search

Suppose:

```text
Array:

2, 4, 7, 10, 14, 18, 21, 25
```

Find 18.

Instead of checking every element:

1. Check the middle element.
2. Eliminate half of the search space.
3. Repeat.

```text
Initial:

[2, 4, 7, 10, 14, 18, 21, 25]

Middle = 10

Target > 10

Discard left half.

Remaining:

[14, 18, 21, 25]

Middle = 18

FOUND!
```

Every operation reduces the problem size.

## 2.5 Example — Merge Sort

Merge Sort follows three steps.

### Step 1 — Divide

```text
[8, 3, 6, 2, 7, 1, 5, 4]

           |
      +----+----+
      |         |
 [8,3,6,2] [7,1,5,4]
```

### Step 2 — Divide Again

```text
[8,3] [6,2] [7,1] [5,4]
```

Continue until every subarray contains one element.

### Step 3 — Combine

```text
[8] [3] → [3,8]

[6] [2] → [2,6]

[7] [1] → [1,7]

[5] [4] → [4,5]
```

Then merge again:

```text
[2,3,6,8]

[1,4,5,7]
```

Final:

```text
[1,2,3,4,5,6,7,8]
```

## 2.6 Divide and Conquer Recurrence

A common recurrence is:

\[
T(n)=aT(n/b)+f(n)
\]

Where:

- a = number of recursive subproblems.
- n/b = size of each subproblem.
- f(n) = work outside recursive calls.

For Merge Sort:

\[
T(n)=2T(n/2)+O(n)
\]

The result is:

\[
\boxed{O(n\log n)}
\]

## 2.7 When Is Divide and Conquer Useful?

- Sorting.
- Searching.
- Matrix multiplication.
- Computational geometry.
- Closest-pair problems.
- Large mathematical computations.

---

# 📖 CHAPTER 03 — Advanced Divide and Conquer

## 3.1 Master Theorem

The Master Theorem helps analyse recurrences of the form:

\[
T(n)=aT(n/b)+f(n)
\]

Compare:

\[
f(n)
\]

with:

\[
n^{\log_b a}
\]

There are three standard cases.

### Case 1

If:

\[
f(n)=O(n^{\log_b a-\epsilon})
\]

for some \(\epsilon>0\), then:

\[
\boxed{T(n)=\Theta(n^{\log_b a})}
\]

### Case 2

If:

\[
f(n)=\Theta(n^{\log_b a}\log^k n)
\]

for fixed \(k\geq0\), then:

\[
\boxed{
T(n)=\Theta(n^{\log_b a}\log^{k+1}n)
}
\]

### Case 3

If:

\[
f(n)=\Omega(n^{\log_b a+\epsilon})
\]

and the regularity condition holds, then:

\[
\boxed{T(n)=\Theta(f(n))}
\]

## 3.2 Example — Merge Sort

\[
T(n)=2T(n/2)+n
\]

Here:

\[
a=2,\quad b=2
\]

Calculate:

\[
n^{\log_2 2}=n
\]

And:

\[
f(n)=n
\]

This matches Case 2 with k=0.

Therefore:

\[
T(n)=\Theta(n\log n)
\]

## 3.3 Example — Binary Search

\[
T(n)=T(n/2)+O(1)
\]

Here:

\[
a=1,\quad b=2
\]

Therefore:

\[
n^{\log_2 1}=1
\]

The non-recursive work is also constant.

Thus:

\[
\boxed{T(n)=\Theta(\log n)}
\]

## 3.4 Important Limitation

The standard Master Theorem does not directly solve every recurrence.

For example, recurrences with unequal subproblem sizes or unusual non-polynomial terms may require other techniques such as recursion trees or the Akra-Bazzi theorem.

---

# 📖 CHAPTER 04 — Meet in the Middle

This is one of the most interesting techniques in competitive programming. 😭🔥

## 4.1 The Problem

Suppose you have an array containing 40 elements.

You need to find a subset whose sum equals a target.

A brute-force approach checks every subset.

Number of subsets:

\[
2^{40}
\]

That's approximately one trillion possibilities.

Too expensive for ordinary enumeration.

Can we do better?

Yes.

Meet in the Middle.

## 4.2 Core Idea

Divide the array into two halves.

```text
Original Array:

[A B C D E F G H]

          |
      +---+---+
      |       |
    LEFT    RIGHT

   [A B C D] [E F G H]
```

Generate all subset sums of each half.

Each half contains 20 elements.

Number of subset sums per half:

\[
2^{20}
\]

Instead of processing:

\[
2^{40}
\]

subsets directly, we process approximately:

\[
2\times2^{20}
\]

subsets.

Then combine the results intelligently.

## 4.3 Mathematical Idea

Suppose:

\[
target=S
\]

We need:

\[
leftSum+rightSum=S
\]

Therefore:

\[
rightSum=S-leftSum
\]

For every left subset sum, search for its required complementary right subset sum.

## 4.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

using ll = long long;

vector<ll> generateSubsetSums(
    const vector<ll>& arr,
    int start,
    int end
) {

    vector<ll> sums;

    int n = end - start;

    int total = 1 << n;

    for (int mask = 0; mask < total; mask++) {

        ll sum = 0;

        for (int i = 0; i < n; i++) {

            if (mask & (1 << i)) {

                sum += arr[start + i];
            }
        }

        sums.push_back(sum);
    }

    return sums;
}

bool subsetSumMeetInMiddle(
    const vector<ll>& arr,
    ll target
) {

    int n = static_cast<int>(arr.size());

    int mid = n / 2;

    vector<ll> left =
        generateSubsetSums(arr, 0, mid);

    vector<ll> right =
        generateSubsetSums(arr, mid, n);

    sort(right.begin(), right.end());

    for (ll sum : left) {

        ll required = target - sum;

        if (
            binary_search(
                right.begin(),
                right.end(),
                required
            )
        ) {

            return true;
        }
    }

    return false;
}

int main() {

    vector<ll> arr = {
        3, 7, 2, 9, 4, 1
    };

    ll target = 12;

    cout << boolalpha
         << subsetSumMeetInMiddle(arr, target);

    return 0;
}
```

## 4.5 Complexity

For n elements split approximately equally:

Subset generation:

\[
O(2^{n/2}\cdot n)
\]

Sorting:

\[
O(2^{n/2}\cdot n)
\]

Searching:

\[
O(2^{n/2}\cdot n)
\]

Overall:

\[
\boxed{O(n2^{n/2})}
\]

Space:

\[
\boxed{O(2^{n/2})}
\]

## 4.6 Important Applications

- Subset Sum.
- Partition problems.
- Closest subset sum.
- Some small-size combinatorial optimisation problems.
- Certain cryptographic and combinatorial search problems.

## 4.7 When Should We Use It?

Meet in the Middle is useful when:

- n is too large for direct \(2^n\) enumeration.
- n is small enough for approximately \(2^{n/2}\) states.
- The problem can be split into two independent portions.
- Their results can be combined efficiently.

---

# 📖 CHAPTER 05 — Square Root Decomposition

## 5.1 The Problem

Imagine an array:

```text
A = [2, 4, 6, 8, 10, 12, 14, 16, 18]
```

You need to answer many range-sum queries.

For example:

```text
Query 1: Sum from index 1 to 5

Query 2: Sum from index 3 to 8

Query 3: Sum from index 0 to 6
```

A simple query takes O(n) time.

We need something better.

## 5.2 Core Idea

Divide the array into blocks of approximately equal size.

Choose:

\[
B\approx\sqrt n
\]

For n = 16:

\[
B=4
\]

Visualise:

```text
Array:

[2,4,6,8] [10,12,14,16] [18,20,22,24]

    Block 0     Block 1       Block 2
```

Precompute the sum of every block.

## 5.3 Block Sums

Suppose:

```text
Block 0 = [2, 4, 6, 8]

Sum = 20
```

```text
Block 1 = [10, 12, 14, 16]

Sum = 52
```

Now a query can use:

- Individual elements near the boundaries.
- Complete block sums in the middle.

## 5.4 Query Example

Suppose we want:

\[
sum(2,13)
\]

Instead of adding every element individually:

1. Process the partial first block.
2. Add complete middle blocks.
3. Process the partial final block.

```text
[2,4,6,8] [10,12,14,16] [18,20,22,24]

       ^       COMPLETE       ^
     PARTIAL     BLOCK       PARTIAL
```

The algorithm avoids repeatedly visiting all elements.

## 5.5 Complexity

Let:

\[
B=\sqrt n
\]

A range query requires:

- At most O(B) boundary work.
- At most O(n/B) complete block processing.

Total:

\[
O(B+n/B)
\]

Choosing:

\[
B\approx\sqrt n
\]

gives:

\[
\boxed{O(\sqrt n)}
\]

for a query.

Point updates can also be supported in O(1) after identifying the relevant block, if we maintain block sums.

## 5.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <cmath>
#include <algorithm>
using namespace std;

class SqrtDecomposition {

private:

    vector<long long> arr;

    vector<long long> blockSum;

    int n;

    int blockSize;

public:

    SqrtDecomposition(
        const vector<long long>& input
    ) {

        arr = input;

        n = static_cast<int>(arr.size());

        blockSize = max(
            1,
            static_cast<int>(sqrt(n))
        );

        int blocks =
            (n + blockSize - 1) / blockSize;

        blockSum.assign(blocks, 0);

        for (int i = 0; i < n; i++) {

            blockSum[i / blockSize] += arr[i];
        }
    }

    long long query(int left, int right) const {

        long long answer = 0;

        while (
            left <= right &&
            left % blockSize != 0
        ) {

            answer += arr[left];

            left++;
        }

        while (
            left + blockSize - 1 <= right
        ) {

            answer += blockSum[left / blockSize];

            left += blockSize;
        }

        while (left <= right) {

            answer += arr[left];

            left++;
        }

        return answer;
    }

    void update(int index, long long value) {

        int block = index / blockSize;

        blockSum[block] += value - arr[index];

        arr[index] = value;
    }
};

int main() {

    vector<long long> arr = {
        2, 4, 6, 8, 10, 12, 14, 16
    };

    SqrtDecomposition ds(arr);

    cout << ds.query(1, 6) << '\n';

    ds.update(2, 100);

    cout << ds.query(1, 6) << '\n';

    return 0;
}
```

## 5.7 Applications

- Range-sum queries.
- Range-frequency queries.
- Offline range-query processing.
- Problems with moderate constraints.
- Situations where a simpler structure is preferable to a segment tree.

---

# 📖 CHAPTER 06 — Mo's Algorithm

## 6.1 What Is the Problem?

Suppose we have an array and many range queries.

Each query asks:

> How many distinct numbers exist between indices l and r?

Example:

```text
Array:

[1, 2, 1, 3, 2, 4, 3]
```

Query:

```text
l = 1
r = 5
```

Selected range:

```text
[2, 1, 3, 2, 4]
```

Distinct values:

```text
2, 1, 3, 4
```

Answer:

\[
4
\]

## 6.2 The Basic Problem

If we independently inspect every range, repeated work may be enormous.

Mo's Algorithm uses an interesting idea:

**Reorder queries so that consecutive queries have similar boundaries.**

Then we move the current range using small changes.

## 6.3 Visualisation

Suppose the current range is:

```text
[    L -------- R    ]
```

The next query is:

```text
[      L' ------- R' ]
```

Instead of rebuilding the answer from scratch, we:

- Remove elements that leave the range.
- Add elements that enter the range.
- Update the current answer.

## 6.4 Block Ordering

Choose a block size:

\[
B\approx\sqrt n
\]

Sort queries primarily by:

\[
\left\lfloor\frac{l}{B}\right\rfloor
\]

Within each left block, sort by right endpoint.

This creates a useful processing order.

## 6.5 Distinct-Count Maintenance

Maintain:

```cpp
vector<int> frequency;
```

When adding x:

```cpp
if (frequency[x] == 0) {
    distinct++;
}

frequency[x]++;
```

When removing x:

```cpp
frequency[x]--;

if (frequency[x] == 0) {
    distinct--;
}
```

## 6.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <cmath>
using namespace std;

struct Query {

    int left;

    int right;

    int index;
};

vector<int> moDistinctQueries(
    const vector<int>& arr,
    vector<Query> queries
) {

    int n = static_cast<int>(arr.size());

    int blockSize = max(
        1,
        static_cast<int>(sqrt(n))
    );

    sort(
        queries.begin(),
        queries.end(),
        [&](const Query& a, const Query& b) {

            int blockA = a.left / blockSize;

            int blockB = b.left / blockSize;

            if (blockA != blockB) {

                return blockA < blockB;
            }

            if (blockA % 2 == 0) {

                return a.right < b.right;
            }

            return a.right > b.right;
        }
    );

    vector<int> values = arr;

    sort(values.begin(), values.end());

    values.erase(
        unique(values.begin(), values.end()),
        values.end()
    );

    vector<int> compressed(n);

    for (int i = 0; i < n; i++) {

        compressed[i] = lower_bound(
            values.begin(),
            values.end(),
            arr[i]
        ) - values.begin();
    }

    vector<int> frequency(values.size(), 0);

    vector<int> answer(queries.size());

    int currentLeft = 0;

    int currentRight = -1;

    int distinct = 0;

    auto add = [&](int index) {

        int x = compressed[index];

        if (frequency[x] == 0) {

            distinct++;
        }

        frequency[x]++;
    };

    auto remove = [&](int index) {

        int x = compressed[index];

        frequency[x]--;

        if (frequency[x] == 0) {

            distinct--;
        }
    };

    for (const Query& query : queries) {

        while (currentLeft > query.left) {

            add(--currentLeft);
        }

        while (currentRight < query.right) {

            add(++currentRight);
        }

        while (currentLeft < query.left) {

            remove(currentLeft++);
        }

        while (currentRight > query.right) {

            remove(currentRight--);
        }

        answer[query.index] = distinct;
    }

    return answer;
}
```

This implementation assumes every query has valid inclusive endpoints:

\[
0\le l\le r<n
\]

## 6.7 Complexity

The precise movement count depends on the query ordering and block size.

With the usual square-root ordering, the commonly stated bound is approximately:

\[
O((n+q)\sqrt n)
\]

for O(1) add/remove operations.

Coordinate compression contributes preprocessing and sorting costs.

## 6.8 When Is Mo's Algorithm Useful?

- Offline range queries.
- Distinct-value counting.
- Frequency-based queries.
- Problems with efficient add/remove operations.
- Queries that can be reordered without changing the required output.

Mo's Algorithm is not automatically the best choice for every range-query problem.

If queries must be answered online, or if a Fenwick Tree or Segment Tree gives a better solution, use the appropriate structure instead.

---

# 📖 CHAPTER 07 — Offline Query Processing

## 7.1 Online vs Offline

Imagine you receive 100 queries.

An online algorithm must answer each query before knowing future queries.

An offline algorithm receives all queries first and can reorder or preprocess them.

## 7.2 Analogy

Online:

```text
Query 1 arrives → Answer

Query 2 arrives → Answer

Query 3 arrives → Answer
```

Offline:

```text
Receive all queries
        |
        v
Analyse queries
        |
        v
Reorder queries
        |
        v
Preprocess
        |
        v
Answer efficiently
        |
        v
Restore original order
```

## 7.3 Example — Range Maximum Query

Suppose all queries are known beforehand.

We may sort queries by their right endpoints.

Then process the array from left to right while maintaining a suitable data structure.

The correct structure depends on the problem.

For example, some offline range queries can be solved using:

- Fenwick Trees.
- Segment Trees.
- DSU.
- Monotonic stacks.
- Sorting plus sweeping.

## 7.4 Offline Query Techniques

| Technique | Typical Use |
|---|---|
| Mo's Algorithm | Reorder range queries |
| Sorting + Sweep Line | Process events in order |
| DSU Offline Processing | Connectivity queries |
| Fenwick Tree | Ordered frequency and prefix queries |
| Segment Tree | Dynamic range information |
| Parallel Binary Search | Group multiple answer-search processes |

## 7.5 Parallel Binary Search

Suppose we have many queries.

Each query asks for the earliest time when a condition becomes true.

If the condition is monotonic, we can binary search each answer.

Instead of running all searches independently, group queries by their current midpoint.

Then process each midpoint together using a shared data structure.

This is called Parallel Binary Search.

It is not actual parallel hardware execution.

The word parallel describes grouping binary-search operations by their current search positions.

---

# 📖 CHAPTER 08 — Randomised Algorithms

## 8.1 What Is Randomisation?

Some algorithms use random choices during execution.

Instead of always choosing the same element or strategy, the algorithm may use randomness to improve expected performance or avoid predictable bad cases.

## 8.2 Everyday Analogy

Imagine you are choosing a student randomly to answer a question.

You don't always choose the first student.

Random selection can prevent the process from repeatedly favouring one fixed position.

Algorithms can use a similar idea.

## 8.3 Types of Randomised Algorithms

### Las Vegas Algorithms

They always produce a correct result, but their running time may vary.

Example:

Randomised Quick Sort.

The pivot is random, but sorting correctness is preserved.

### Monte Carlo Algorithms

They have a bounded or controlled running time, but may produce an incorrect result with some probability.

Example:

Certain probabilistic primality tests.

## 8.4 Randomised Quick Sort

Quick Sort selects a pivot.

A poor pivot can create highly unbalanced partitions.

Example:

```text
[1,2,3,4,5,6,7]
```

If the smallest element is repeatedly selected:

```text
0 elements | Pivot | 6 elements
```

The recursion becomes unbalanced.

Randomised pivot selection reduces the chance of repeatedly encountering a bad partition pattern on fixed inputs.

## 8.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
using namespace std;

mt19937 rng(
    static_cast<unsigned int>(
        random_device{}()
    )
);

int partitionArray(
    vector<int>& arr,
    int low,
    int high
) {

    uniform_int_distribution<int> dist(
        low,
        high
    );

    int pivotIndex = dist(rng);

    swap(
        arr[pivotIndex],
        arr[high]
    );

    int pivot = arr[high];

    int i = low;

    for (int j = low; j < high; j++) {

        if (arr[j] <= pivot) {

            swap(arr[i], arr[j]);

            i++;
        }
    }

    swap(arr[i], arr[high]);

    return i;
}

void quickSort(
    vector<int>& arr,
    int low,
    int high
) {

    if (low >= high) {
        return;
    }

    int pivot = partitionArray(
        arr,
        low,
        high
    );

    quickSort(
        arr,
        low,
        pivot - 1
    );

    quickSort(
        arr,
        pivot + 1,
        high
    );
}
```

## 8.6 Complexity

Expected time:

\[
O(n\log n)
\]

Worst-case time:

\[
O(n^2)
\]

Randomisation improves expected behaviour but does not remove the theoretical worst case.

## 8.7 Randomised Algorithms in Practice

- Randomised Quick Sort.
- Randomised selection.
- Probabilistic primality testing.
- Hashing strategies.
- Sampling algorithms.
- Monte Carlo simulation.

---

# 📖 CHAPTER 09 — Advanced Binary Search Techniques

Module 14 introduced Binary Search.

Now we extend it.

## 9.1 Binary Search Is Not Only for Sorted Arrays

Binary Search works whenever we can identify a monotonic condition.

Example:

```text
False False False True True True True
```

Once the condition becomes true, it stays true.

We can search for the first true position.

## 9.2 First True Position

Consider:

```text
Index:      0  1  2  3  4  5  6

Predicate:  F  F  F  T  T  T  T
```

We want:

```text
Index = 3
```

This is a classic binary-search-on-answer pattern.

## 9.3 General First-True Implementation

```cpp
#include <iostream>
using namespace std;

template <typename Predicate>
long long firstTrue(
    long long low,
    long long high,
    Predicate condition
) {

    while (low < high) {

        long long mid =
            low + (high - low) / 2;

        if (condition(mid)) {

            high = mid;

        } else {

            low = mid + 1;
        }
    }

    return low;
}
```

This function assumes the search interval contains at least one true position and the predicate is monotonic.

## 9.4 Parallel Binary Search

Parallel Binary Search combines:

- Binary Search.
- Offline queries.
- Shared data structures.

It is useful when multiple queries ask for the earliest threshold or event at which a monotonic condition becomes true.

## 9.5 Fractional Cascading

Fractional Cascading is an advanced technique used to accelerate repeated searches across related sorted lists.

Imagine searching the same value in many sorted arrays.

Instead of performing independent binary searches in every list, the lists are augmented with carefully selected cross-references.

This allows information from one search to guide searches in subsequent lists.

It is particularly useful in certain computational geometry and multi-list searching problems.

---

# 📖 CHAPTER 10 — Coordinate Compression

## 10.1 The Problem

Imagine these numbers:

```text
1000000000

-500000000

700000000

1000000000
```

Their values are huge.

But we only have four distinct values.

Suppose we need to use them as array indices.

Allocating an array indexed by the original values would be wasteful.

## 10.2 Core Idea

Replace every distinct value with a compact rank.

Original values:

```text
-500000000

700000000

1000000000
```

Compressed ranks:

```text
0

1

2
```

The relative ordering is preserved.

## 10.3 Visualisation

```text
Original:

[1000000000, -500000000, 700000000]

          |
          v

Sorted Unique:

[-500000000, 700000000, 1000000000]

          |
          v

Compressed:

[2, 0, 1]
```

## 10.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

vector<int> coordinateCompress(
    const vector<long long>& arr
) {

    vector<long long> sorted = arr;

    sort(
        sorted.begin(),
        sorted.end()
    );

    sorted.erase(
        unique(
            sorted.begin(),
            sorted.end()
        ),
        sorted.end()
    );

    vector<int> result;

    for (long long x : arr) {

        int rank = lower_bound(
            sorted.begin(),
            sorted.end(),
            x
        ) - sorted.begin();

        result.push_back(rank);
    }

    return result;
}
```

## 10.5 Complexity

Sorting:

\[
O(n\log n)
\]

Mapping:

\[
O(n\log n)
\]

Overall:

\[
\boxed{O(n\log n)}
\]

## 10.6 Important Applications

- Fenwick Trees.
- Segment Trees.
- Frequency counting.
- Offline queries.
- Large coordinate ranges.
- Computational geometry.

---

# 📖 CHAPTER 11 — Advanced String Algorithms

Strings are not merely arrays of characters.

They have useful mathematical structures that allow efficient pattern matching.

## 11.1 The Pattern-Matching Problem

Suppose:

```text
Text:

ABABABCABABABC

Pattern:

ABABC
```

Find every occurrence of the pattern in the text.

A naive algorithm checks the pattern at every possible starting position.

This may require:

\[
O(nm)
\]

time.

Where:

- n = text length.
- m = pattern length.

We need better approaches.

## 11.2 Important String Algorithms

| Algorithm | Main Purpose |
|---|---|
| KMP | Linear-time pattern matching |
| Z Algorithm | Prefix-match analysis |
| Rolling Hash | Efficient substring hashing |
| Rabin-Karp | Hash-based pattern matching |
| Trie | Prefix-based search |
| Aho-Corasick | Multiple-pattern matching |
| Suffix Array | Suffix ordering and substring analysis |
| LCP Array | Longest common prefixes of adjacent suffixes |

---

# 📖 CHAPTER 12 — KMP Algorithm

## 12.1 Why Is KMP Needed?

Consider:

```text
Text:

AAAAAB

Pattern:

AAAB
```

A naive search may repeatedly compare the same characters.

KMP avoids unnecessary comparisons by remembering information about the pattern.

## 12.2 Prefix Function

The prefix function:

\[
\pi[i]
\]

represents the length of the longest proper prefix of the substring ending at i that is also a suffix of that substring.

Let's simplify.

For:

```text
Pattern = ABABC
```

At every position, calculate the longest prefix that also appears as a suffix.

Example:

```text
Substring: ABAB

Prefix:    AB

Suffix:    AB
```

Therefore, the matching length is 2.

## 12.3 Prefix Function Example

For:

```text
Pattern:

A B A B C
```

The prefix function is:

```text
Index:   0 1 2 3 4

Char:    A B A B C

pi:      0 0 1 2 0
```

## 12.4 Why Is This Useful?

Suppose a mismatch occurs after matching:

```text
ABAB
```

We already know that:

```text
AB
```

is both a prefix and suffix.

Therefore, we don't need to restart from the beginning.

We can continue from the known matching length.

## 12.5 C++20 Prefix Function

```cpp
#include <iostream>
#include <vector>
#include <string>
using namespace std;

vector<int> prefixFunction(
    const string& pattern
) {

    int n = static_cast<int>(pattern.size());

    vector<int> pi(n, 0);

    for (int i = 1; i < n; i++) {

        int j = pi[i - 1];

        while (
            j > 0 &&
            pattern[i] != pattern[j]
        ) {

            j = pi[j - 1];
        }

        if (pattern[i] == pattern[j]) {

            j++;
        }

        pi[i] = j;
    }

    return pi;
}
```

## 12.6 KMP Pattern Search

```cpp
#include <iostream>
#include <vector>
#include <string>
using namespace std;

vector<int> kmpSearch(
    const string& text,
    const string& pattern
) {

    vector<int> positions;

    if (pattern.empty()) {
        return positions;
    }

    vector<int> pi =
        prefixFunction(pattern);

    int j = 0;

    for (int i = 0;
         i < static_cast<int>(text.size());
         i++) {

        while (
            j > 0 &&
            text[i] != pattern[j]
        ) {

            j = pi[j - 1];
        }

        if (text[i] == pattern[j]) {

            j++;
        }

        if (
            j == static_cast<int>(pattern.size())
        ) {

            positions.push_back(
                i - j + 1
            );

            j = pi[j - 1];
        }
    }

    return positions;
}
```

## 12.7 Complexity

Prefix construction:

\[
O(m)
\]

Pattern search:

\[
O(n)
\]

Total:

\[
\boxed{O(n+m)}
\]

---

# 📖 CHAPTER 13 — Z Algorithm

## 13.1 What Is the Z Array?

The Z array stores information about how much of the string's prefix matches the substring starting at each position.

For string s:

\[
Z[i]
\]

is the length of the longest substring starting at i that matches the prefix of s.

Conventionally:

\[
Z[0]=0
\]

## 13.2 Example

```text
String:

A A B A A B A
```

At index 3:

```text
Remaining:

A A B A
```

The prefix:

```text
A A B A
```

matches completely.

Therefore:

\[
Z[3]=4
\]

## 13.3 The Z-Box

The algorithm maintains a window:

\[
[l,r]
\]

where the substring:

\[
s[l\ldots r]
\]

matches a prefix of the original string.

This information helps avoid repeating comparisons.

## 13.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
using namespace std;

vector<int> zFunction(
    const string& s
) {

    int n = static_cast<int>(s.size());

    vector<int> z(n, 0);

    int l = 0;

    int r = 0;

    for (int i = 1; i < n; i++) {

        if (i <= r) {

            z[i] = min(
                r - i + 1,
                z[i - l]
            );
        }

        while (
            i + z[i] < n &&
            s[z[i]] == s[i + z[i]]
        ) {

            z[i]++;
        }

        if (i + z[i] - 1 > r) {

            l = i;

            r = i + z[i] - 1;
        }
    }

    return z;
}
```

## 13.5 Pattern Matching Using Z

Construct:

```text
pattern + separator + text
```

For example:

```text
ABABC#ABABABCABABC
```

Choose a separator that does not occur in the pattern or text.

Whenever:

\[
Z[i]=m
\]

the pattern occurs at the corresponding text position.

## 13.6 Complexity

\[
\boxed{O(n)}
\]

for a string of length n.

---

# 📖 CHAPTER 14 — Rolling Hash and String Matching

## 14.1 The Problem

Imagine comparing two very long substrings.

Direct comparison may require checking every character.

Can we represent a substring using a compact numerical fingerprint?

Yes.

This is the idea behind rolling hash.

## 14.2 Polynomial Hash

For a string:

```text
ABCD
```

Map characters to numerical values.

A polynomial hash can be written as:

\[
H(s)=
(s_0p^{m-1}
+s_1p^{m-2}
+\cdots+s_{m-1})
\bmod M
\]

Where:

- p = base.
- M = modulus.
- \(s_i\) = numerical character value.

## 14.3 Why Is It Useful?

Instead of comparing long substrings directly, compare their hashes.

If hashes differ:

The substrings are definitely different under the same hash definition.

If hashes match:

The substrings are probably equal, but a collision is possible.

## 14.4 What Is a Hash Collision?

Two different strings may produce the same hash.

This is called a collision.

Therefore, hashing is probabilistic unless collisions are ruled out by an additional verification step.

## 14.5 Rolling Hash

A rolling hash allows us to move a fixed-size window through a string while updating the hash efficiently.

Instead of recalculating every character's contribution, remove the outgoing character and add the incoming character.

## 14.6 Applications

- Rabin-Karp.
- Duplicate substring detection.
- String comparison.
- Plagiarism detection.
- Substring search.
- Competitive programming.

---

# 📖 CHAPTER 15 — Number Theory Foundations

Now let's connect algorithms with mathematics. 🔢

## 15.1 Divisibility

An integer a divides b if there exists an integer k such that:

\[
b=ak
\]

We write:

\[
a\mid b
\]

Example:

\[
3\mid12
\]

because:

\[
12=3\times4
\]

## 15.2 Prime Numbers

A prime number is an integer greater than 1 that has exactly two positive divisors:

1. 1.
2. Itself.

Examples:

```text
2, 3, 5, 7, 11, 13, 17
```

The number 1 is not prime.

## 15.3 Composite Numbers

A composite number has more than two positive divisors.

Examples:

```text
4, 6, 8, 9, 10, 12
```

## 15.4 Prime Factorisation

Every integer greater than 1 can be expressed as a product of prime numbers.

Example:

\[
60=2^2\times3\times5
\]

This representation is called prime factorisation.

## 15.5 Why Is Number Theory Useful?

- Cryptography.
- Modular arithmetic.
- Hashing.
- Competitive programming.
- Combinatorics.
- Mathematical optimisation.

---

# 📖 CHAPTER 16 — Sieve of Eratosthenes

## 16.1 The Problem

Find all prime numbers up to n.

Testing every number independently for primality can be expensive.

The Sieve of Eratosthenes uses a clever elimination process.

## 16.2 Core Idea

Imagine writing:

```text
2 3 4 5 6 7 8 9 10 11 12 ...
```

Start from 2.

Mark all multiples of 2 except 2 itself.

Then move to 3.

Mark all multiples of 3 except 3 itself.

Continue.

Numbers that remain unmarked are prime.

## 16.3 Visualisation

```text
Initial:

2 3 4 5 6 7 8 9 10 11 12


After removing multiples of 2:

2 3 X 5 X 7 X 9 X 11 X


After removing multiples of 3:

2 3 X 5 X 7 X X 9 X 11 X
```

The surviving numbers are prime.

## 16.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

vector<int> sieve(int n) {

    vector<bool> isPrime(n + 1, true);

    if (n >= 0) {
        isPrime[0] = false;
    }

    if (n >= 1) {
        isPrime[1] = false;
    }

    for (int i = 2; i <= n / i; i++) {

        if (isPrime[i]) {

            for (
                int j = i * i;
                j <= n;
                j += i
            ) {

                isPrime[j] = false;
            }
        }
    }

    vector<int> primes;

    for (int i = 2; i <= n; i++) {

        if (isPrime[i]) {

            primes.push_back(i);
        }
    }

    return primes;
}
```

## 16.5 Why Start at i²?

When processing prime i, smaller multiples of i have already been eliminated by smaller prime factors.

For example:

```text
2 × 3 = 6

2 × 4 = 8

3 × 3 = 9
```

When processing 3, multiples 6 and 12 have already been eliminated by 2.

The first new multiple worth marking is:

\[
3^2=9
\]

## 16.6 Complexity

Time:

\[
\boxed{O(n\log\log n)}
\]

Space:

\[
O(n)
\]

---

# 📖 CHAPTER 17 — GCD, LCM and Euclidean Algorithm

## 17.1 What Is GCD?

GCD means Greatest Common Divisor.

It is the largest positive integer that divides two integers exactly.

Example:

Divisors of 12:

```text
1, 2, 3, 4, 6, 12
```

Divisors of 18:

```text
1, 2, 3, 6, 9, 18
```

Common divisors:

```text
1, 2, 3, 6
```

Therefore:

\[
\boxed{GCD(12,18)=6}
\]

## 17.2 Euclidean Algorithm

The Euclidean Algorithm uses:

\[
\boxed{
gcd(a,b)=gcd(b,a\bmod b)
}
\]

Repeat until the second number becomes zero.

Example:

\[
gcd(48,18)
\]

First:

\[
48\bmod18=12
\]

Then:

\[
gcd(48,18)=gcd(18,12)
\]

Next:

\[
18\bmod12=6
\]

Then:

\[
gcd(18,12)=gcd(12,6)
\]

Finally:

\[
12\bmod6=0
\]

Answer:

\[
\boxed{6}
\]

## 17.3 C++20 Implementation

```cpp
#include <iostream>
#include <numeric>
using namespace std;

int main() {

    int a = 48;

    int b = 18;

    cout << gcd(a, b);

    return 0;
}
```

C++ provides `std::gcd` through `<numeric>`.

## 17.4 LCM

LCM means Least Common Multiple.

For positive integers a and b:

\[
\boxed{
LCM(a,b)=\frac{a}{GCD(a,b)}\times b
}
\]

Dividing before multiplying reduces overflow risk.

A production implementation should still use checked arithmetic when input bounds are unrestricted.

---

# 📖 CHAPTER 18 — Modular Arithmetic and Fast Exponentiation

## 18.1 Why Do We Need Modular Arithmetic?

Suppose we calculate:

\[
2^{1000}
\]

The result is enormous.

It cannot fit inside ordinary integer types.

But many programming problems only ask for:

\[
2^{1000}\bmod M
\]

This is much more manageable.

## 18.2 Modulo Operation

The expression:

\[
a\bmod m
\]

returns the remainder after dividing a by m.

Example:

\[
17\bmod5=2
\]

Because:

\[
17=5\times3+2
\]

## 18.3 Important Modular Properties

\[
(a+b)\bmod m
=
((a\bmod m)+(b\bmod m))\bmod m
\]

\[
(a\times b)\bmod m
=
((a\bmod m)(b\bmod m))\bmod m
\]

These properties allow us to reduce intermediate values.

## 18.4 Fast Exponentiation

Suppose we want:

\[
2^{10}
\]

Instead of multiplying 2 ten times, use repeated squaring.

\[
2^{10}=(2^5)^2
\]

\[
2^5=2\times2^4
\]

\[
2^4=(2^2)^2
\]

We repeatedly square the base.

## 18.5 Binary Representation

Consider:

\[
13=8+4+1
\]

Binary:

```text
1101
```

Therefore:

\[
a^{13}=a^8\times a^4\times a
\]

We can calculate this using only logarithmically many multiplications.

## 18.6 C++20 Implementation

```cpp
#include <iostream>
using namespace std;

using ll = long long;

ll modPow(
    ll base,
    ll exponent,
    ll mod
) {

    base %= mod;

    ll result = 1 % mod;

    while (exponent > 0) {

        if (exponent & 1) {

            result =
                result * base % mod;
        }

        base =
            base * base % mod;

        exponent >>= 1;
    }

    return result;
}

int main() {

    cout << modPow(2, 10, 1000);

    return 0;
}
```

## 18.7 Complexity

\[
\boxed{O(\log exponent)}
\]

Space:

\[
O(1)
\]

The implementation assumes non-negative exponents and positive modulus, with intermediate multiplication fitting in `long long`.

For larger moduli, use a wider intermediate type or a safe modular multiplication method.

---

# 📖 CHAPTER 19 — Extended Euclidean Algorithm and Modular Inverse

## 19.1 Extended Euclidean Algorithm

The ordinary Euclidean Algorithm calculates:

\[
gcd(a,b)
\]

The Extended Euclidean Algorithm also finds integers x and y such that:

\[
\boxed{ax+by=gcd(a,b)}
\]

This is called Bézout's identity.

## 19.2 Example

Find x and y such that:

\[
30x+18y=6
\]

The GCD is:

\[
gcd(30,18)=6
\]

One valid solution is:

\[
x=-1,\quad y=2
\]

Check:

\[
30(-1)+18(2)
\]

\[
=-30+36
\]

\[
=6
\]

## 19.3 C++20 Implementation

```cpp
#include <iostream>
using namespace std;

long long extendedGCD(
    long long a,
    long long b,
    long long& x,
    long long& y
) {

    if (b == 0) {

        x = 1;

        y = 0;

        return a;
    }

    long long x1, y1;

    long long g = extendedGCD(
        b,
        a % b,
        x1,
        y1
    );

    x = y1;

    y = x1 - (a / b) * y1;

    return g;
}
```

This implementation assumes non-negative inputs and intermediate values that fit in `long long`.

## 19.4 Modular Inverse

A modular inverse of a modulo m is a number x satisfying:

\[
\boxed{ax\equiv1\pmod m}
\]

It exists if and only if:

\[
\boxed{gcd(a,m)=1}
\]

For prime modulus p, Fermat's Little Theorem gives:

\[
a^{-1}\equiv a^{p-2}\pmod p
\]

provided a is not divisible by p.

## 19.5 Applications

- Modular division.
- Combinatorics.
- Competitive programming.
- Number-theoretic algorithms.
- Cryptographic mathematics.

---

# 📖 CHAPTER 20 — Advanced Mathematical Techniques

## 20.1 Combinatorics

Combinatorics studies counting arrangements and selections.

### Permutations

The number of arrangements of n distinct objects:

\[
\boxed{n!}
\]

Example:

Three objects A, B and C have:

\[
3!=6
\]

arrangements.

### Combinations

The number of ways to select r objects from n distinct objects:

\[
\boxed{
\binom nr=\frac{n!}{r!(n-r)!}
}
\]

The order of selection does not matter.

## 20.2 Pascal's Identity

\[
\boxed{
\binom nr=
\binom{n-1}{r-1}
+
\binom{n-1}{r}
}
\]

This is the mathematical foundation behind Pascal's Triangle.

## 20.3 Pascal's Triangle

```text
             1
           1   1
         1   2   1
       1   3   3   1
     1   4   6   4   1
```

Every interior value is the sum of the two values above it.

This is another example of a recurrence relation.

## 20.4 Catalan Numbers

Catalan numbers appear in many counting problems.

The nth Catalan number is:

\[
\boxed{
C_n=\frac{1}{n+1}\binom{2n}{n}
}
\]

They count structures such as:

- Valid balanced-parentheses sequences.
- Binary tree shapes.
- Certain polygon triangulations.
- Valid combinations of nested structures.

The first few values are:

```text
1, 1, 2, 5, 14, 42, 132
```

## 20.5 Applications

- Counting problems.
- Combinatorial DP.
- Tree structures.
- Parentheses generation.
- Mathematical programming problems.

---

# 📖 CHAPTER 21 — Computational Geometry Fundamentals

## 21.1 What Is Computational Geometry?

Computational Geometry studies algorithms that solve problems involving geometric objects.

Examples:

- Points.
- Lines.
- Segments.
- Polygons.
- Circles.
- Convex shapes.

## 21.2 Representing a Point

A two-dimensional point can be represented as:

\[
P=(x,y)
\]

Example:

```cpp
struct Point {

    double x;

    double y;
};
```

## 21.3 Euclidean Distance

Given:

\[
A=(x_1,y_1)
\]

and:

\[
B=(x_2,y_2)
\]

The distance is:

\[
\boxed{
d(A,B)=
\sqrt{
(x_2-x_1)^2+
(y_2-y_1)^2
}
}
\]

## 21.4 Orientation of Three Points

Given points A, B and C, determine whether they form:

- Clockwise orientation.
- Counter-clockwise orientation.
- Collinear orientation.

Use the cross product:

\[
cross=
(B_x-A_x)(C_y-A_y)
-
(B_y-A_y)(C_x-A_x)
\]

Interpretation:

```text
cross > 0 : Counter-clockwise

cross < 0 : Clockwise

cross = 0 : Collinear
```

## 21.5 C++20 Implementation

```cpp
#include <iostream>
using namespace std;

struct Point {

    long long x;

    long long y;
};

long long crossProduct(
    Point A,
    Point B,
    Point C
) {

    return
        (B.x - A.x) * (C.y - A.y) -
        (B.y - A.y) * (C.x - A.x);
}

int orientation(
    Point A,
    Point B,
    Point C
) {

    long long cross =
        crossProduct(A, B, C);

    if (cross > 0) {
        return 1;
    }

    if (cross < 0) {
        return -1;
    }

    return 0;
}
```

For unrestricted coordinate magnitudes, use a sufficiently wide arithmetic type because cross products can overflow `long long`.

## 21.6 Convex Hull

A convex hull is the smallest convex polygon containing all given points.

Imagine stretching a rubber band around a group of points.

The shape formed by the rubber band is the convex hull.

Important algorithms:

- Graham Scan.
- Monotonic Chain.

The Monotonic Chain algorithm sorts points and constructs lower and upper hulls using cross products.

Typical complexity:

\[
\boxed{O(n\log n)}
\]

because of sorting.

## 21.7 Applications

- Computer graphics.
- Robotics.
- Navigation.
- Collision detection.
- Geographic information systems.
- Computer vision.

---

# 📖 CHAPTER 22 — Bitwise and Mathematical Optimisation

## 22.1 Why Bitwise Operations Matter

Computers represent information using binary digits.

Each bit is either:

```text
0 or 1
```

Bitwise operations allow us to manipulate these representations directly.

## 22.2 Common Operations

| Operator | Meaning |
|---|---|
| `&` | Bitwise AND |
| `\|` | Bitwise OR |
| `^` | Bitwise XOR |
| `~` | Bitwise NOT |
| `<<` | Left Shift |
| `>>` | Right Shift |

## 22.3 Check Whether a Number Is a Power of Two

A positive power of two has exactly one set bit.

Examples:

```text
1  = 0001

2  = 0010

4  = 0100

8  = 1000
```

Use:

\[
\boxed{n\&(n-1)=0}
\]

for positive n.

C++20:

```cpp
bool isPowerOfTwo(unsigned int n) {

    return n != 0 &&
           (n & (n - 1)) == 0;
}
```

## 22.4 Isolate the Lowest Set Bit

For an unsigned integer n:

\[
\boxed{n\&(-n)}
\]

This isolates the lowest set bit in two's-complement arithmetic.

It is commonly used in Fenwick Trees.

## 22.5 Count Set Bits

```cpp
#include <bit>

int countBits(unsigned int n) {

    return std::popcount(n);
}
```

## 22.6 Important Warning

Bitwise operations are powerful, but correctness depends on:

- Integer width.
- Signed versus unsigned representation.
- Shift limits.
- Overflow behaviour.
- Input constraints.

Avoid shifting by a number greater than or equal to the bit width of the operand.

---

# 📖 CHAPTER 23 — Advanced Algorithm Selection

Knowing algorithms is only half the job.

You must also know when to use them.

## 23.1 Problem-to-Technique Mapping

| Problem Pattern | Technique |
|---|---|
| Large problem with independent subproblems | Divide and Conquer |
| Exponential search with n around 40 | Meet in the Middle |
| Range queries with simple block summaries | Square Root Decomposition |
| Reorderable range queries | Mo's Algorithm |
| Multiple known queries | Offline Processing |
| Predictable bad pivots | Randomised Quick Sort |
| Large coordinate values | Coordinate Compression |
| Long pattern matching | KMP |
| Prefix-match analysis | Z Algorithm |
| Substring comparison | Rolling Hash |
| Many prime queries | Sieve |
| Huge modular powers | Fast Exponentiation |
| GCD and integer equations | Euclidean Algorithms |
| Geometric point problems | Computational Geometry |
| Small subset-state problems | Bitmask DP |

## 23.2 Combining Techniques

Real problems often require multiple techniques.

Example:

Suppose you have:

- Large coordinate values.
- Many range queries.
- Frequency-based conditions.

A possible approach might be:

```text
Coordinate Compression
        |
        v
Compact Value Representation
        |
        v
Mo's Algorithm
        |
        v
Frequency Maintenance
        |
        v
Query Answers
```

Another example:

```text
Subset Optimisation
        |
        v
Meet in the Middle
        |
        v
Subset Sum Generation
        |
        v
Sorting + Binary Search
        |
        v
Final Answer
```

Advanced problem solving is often about combining familiar tools in unfamiliar ways.

---

# 📖 CHAPTER 24 — Systems Engineering Applications

## 24.1 Compiler Engineering

Potential applications:

- Parsing.
- Instruction selection.
- Expression optimisation.
- Dependency ordering.
- String processing.

Relevant techniques:

- Dynamic Programming.
- Graph Algorithms.
- String Algorithms.
- Divide and Conquer.

## 24.2 Operating Systems

Potential applications:

- Resource allocation.
- Scheduling optimisation.
- Memory-management simulations.
- Dependency analysis.
- Search and indexing.

Relevant techniques:

- Greedy Algorithms.
- Dynamic Programming.
- Priority Queues.
- Offline Queries.
- Mathematical Optimisation.

## 24.3 Android and AOSP Engineering

Advanced algorithmic techniques can help with:

- Analysing build dependencies.
- Processing source-code indexes.
- Comparing large configuration files.
- Optimising task-selection problems.
- Analysing dependency graphs.
- Building efficient search utilities.

## 24.4 Database Engineering

Relevant techniques include:

- Sorting.
- Binary Search.
- Hashing.
- B-Tree indexing.
- Range Queries.
- Coordinate Compression.
- Offline Query Processing.

## 24.5 Networking

Potential applications:

- Network optimisation.
- Route analysis.
- Flow modelling.
- Geometric network calculations.
- Graph-based dependency processing.

---

# 📖 CHAPTER 25 — Correctness, Complexity and Debugging

## 25.1 Correctness First

An advanced algorithm is not useful if it produces incorrect results.

For every implementation, verify:

1. Input assumptions.
2. Base cases.
3. Boundary conditions.
4. Invariants.
5. Mathematical transitions.
6. Overflow safety.
7. Final answer interpretation.

## 25.2 Important Algorithmic Invariants

An invariant is a condition that remains true throughout algorithm execution.

Examples:

**Binary Search:** The answer remains inside the current search interval.

**Merge Sort:** Each recursively sorted portion is correctly ordered before merging.

**Mo's Algorithm:** The maintained frequency structure represents exactly the current query range.

**KMP:** The prefix-function value represents the longest valid prefix-suffix match.

**Sieve:** Every number marked composite has a prime divisor already processed.

## 25.3 Common Advanced Algorithm Mistakes

- Incorrect recurrence relations.
- Incorrect block-size assumptions.
- Invalid query ordering.
- Failing to restore original query order.
- Hash collision assumptions.
- Incorrect KMP fallback.
- Invalid Z-box boundaries.
- Integer overflow in modular multiplication.
- Incorrect coordinate-compression ranks.
- Using signed bitwise arithmetic carelessly.
- Geometric cross-product overflow.
- Assuming a randomised algorithm has no worst case.
- Applying Master Theorem outside its assumptions.

## 25.4 Testing Strategy

Test:

- Empty input.
- One element.
- Repeated values.
- Negative values.
- Very large values.
- Sorted input.
- Reverse-sorted input.
- Duplicate coordinates.
- Equal query boundaries.
- Full-range queries.
- Single-element ranges.
- Maximum constraints.
- Randomly generated small cases.

For advanced algorithms, comparing your solution against a brute-force implementation on many small random inputs is particularly valuable.

---

# 🧪 CHAPTER 26 — Engineering Laboratory: Advanced Algorithm Toolkit

## Project Name

**Advanced Algorithm Toolkit**

## Objective

Build a reusable C++20 toolkit containing specialised algorithms from this module.

## Core Features

### Divide and Conquer

- Merge Sort.
- Binary Search.
- Recurrence analysis.

### Search Optimisation

- Meet in the Middle.
- Coordinate Compression.
- Binary Search on Answer.

### Range Queries

- Square Root Decomposition.
- Mo's Algorithm.
- Offline Query Processing.

### String Algorithms

- Prefix Function.
- KMP.
- Z Algorithm.
- Rolling Hash.

### Mathematical Algorithms

- Sieve.
- GCD.
- Extended Euclidean Algorithm.
- Fast Exponentiation.
- Modular Inverse.
- Combinatorics.

### Geometry

- Point representation.
- Cross Product.
- Orientation.
- Convex Hull.

## Suggested Project Structure

```text
Advanced-Algorithm-Toolkit/
│
├── include/
│   ├── DivideAndConquer.hpp
│   ├── MeetInMiddle.hpp
│   ├── SqrtDecomposition.hpp
│   ├── MoAlgorithm.hpp
│   ├── Randomised.hpp
│   ├── CoordinateCompression.hpp
│   ├── StringAlgorithms.hpp
│   ├── NumberTheory.hpp
│   ├── ModularArithmetic.hpp
│   └── Geometry.hpp
│
├── src/
│   ├── DivideAndConquer.cpp
│   ├── MeetInMiddle.cpp
│   ├── RangeQueries.cpp
│   ├── StringAlgorithms.cpp
│   ├── NumberTheory.cpp
│   ├── ModularArithmetic.cpp
│   ├── Geometry.cpp
│   └── main.cpp
│
├── tests/
│   ├── test_search.cpp
│   ├── test_range_queries.cpp
│   ├── test_strings.cpp
│   ├── test_number_theory.cpp
│   └── test_geometry.cpp
│
├── benchmarks/
│   └── benchmark.cpp
│
├── README.md
└── CMakeLists.txt
```

## Engineering Extensions

- Build an algorithm visualiser.
- Compare brute force and optimised solutions.
- Benchmark different block sizes.
- Compare KMP and naive string matching.
- Generate random test cases.
- Build a number-theory calculator.
- Visualise convex hull construction.
- Create a reusable offline-query engine.

---

# 🧩 CHAPTER 27 — Coding Problem Bank

## Level 1 — Foundational

1. Binary Search.
2. Merge Sort.
3. Count Inversions.
4. Search in Rotated Sorted Array.
5. Coordinate Compression.
6. GCD and LCM.
7. Fast Exponentiation.
8. Prime Number Generation.
9. Set Bit Counting.
10. Power of Two.

## Level 2 — Intermediate

11. Subset Sum.
12. Closest Subsequence Sum.
13. Range Sum Queries.
14. Distinct Elements in Ranges.
15. KMP Pattern Matching.
16. Z Function.
17. Rabin-Karp.
18. Modular Inverse.
19. Extended Euclidean Algorithm.
20. Convex Hull.

## Level 3 — Advanced

21. Meet in the Middle.
22. Mo's Algorithm.
23. Parallel Binary Search.
24. Aho-Corasick.
25. Suffix Array.
26. Longest Common Prefix Array.
27. Prime Factorisation Queries.
28. Modular Combinatorics.
29. Fast Polynomial Multiplication.
30. Closest Pair of Points.

## Level 4 — Engineering Challenges

31. Build a string-search engine.
32. Implement an offline range-query processor.
33. Create a mathematical computation library.
34. Build a coordinate-compression utility.
35. Implement a randomised selection engine.
36. Create a geometric point analyser.
37. Build a query benchmark system.
38. Implement a reusable number-theory toolkit.
39. Build an advanced algorithm visualiser.
40. Complete the Advanced Algorithm Toolkit.

---

# 🎓 CHAPTER 28 — AKTU Examination Preparation

## Important Theory Questions

1. Explain Divide and Conquer with an example.
2. State and explain the Master Theorem.
3. Explain Meet in the Middle.
4. Explain Square Root Decomposition.
5. Explain Mo's Algorithm.
6. Differentiate online and offline query processing.
7. Explain Randomised Algorithms.
8. Explain Coordinate Compression.
9. Explain KMP Algorithm.
10. Explain the Z Algorithm.
11. Explain the Sieve of Eratosthenes.
12. Explain the Euclidean Algorithm.
13. Explain Modular Arithmetic.
14. Explain Fast Exponentiation.
15. Explain the Extended Euclidean Algorithm.
16. Explain Convex Hull.

## Important Dry Runs

Practise:

- Merge Sort.
- Recurrence analysis.
- Meet in the Middle.
- Square Root Decomposition.
- Mo's Algorithm.
- KMP Prefix Function.
- Z Array.
- Sieve of Eratosthenes.
- Fast Exponentiation.
- Euclidean Algorithm.
- Convex Hull construction.

## Examination Answer Structure

For an algorithm question:

1. Definition.
2. Intuition.
3. Mathematical foundation.
4. Diagram or example.
5. Algorithm or pseudocode.
6. Detailed dry run.
7. Complexity.
8. Applications.

The exact examination coverage should be checked against the applicable AKTU syllabus and previous-year papers.

---

# 🧠 CHAPTER 29 — GATE Preparation

Focus on mathematical reasoning and complexity analysis.

## Important Areas

- Recurrence relations.
- Master Theorem.
- Divide and Conquer.
- Binary Search.
- Randomised Algorithms.
- Number Theory.
- Modular Arithmetic.
- String Matching.
- GCD.
- Prime Generation.
- Combinatorics.
- Computational Geometry.

## GATE-Style Questions

### Q1. What is the complexity of Merge Sort?

\[
\boxed{O(n\log n)}
\]

### Q2. How many subsets exist for n elements?

\[
\boxed{2^n}
\]

### Q3. What is the time complexity of the Sieve of Eratosthenes?

\[
\boxed{O(n\log\log n)}
\]

### Q4. What is the complexity of KMP?

For text length n and pattern length m:

\[
\boxed{O(n+m)}
\]

### Q5. What is the complexity of Fast Exponentiation?

\[
\boxed{O(\log exponent)}
\]

### Q6. When does a modular inverse of a modulo m exist?

Exactly when:

\[
\boxed{gcd(a,m)=1}
\]

### Q7. What is the number of distinct subsets of a set containing 5 elements?

\[
2^5=32
\]

\[
\boxed{32}
\]

---

# 💻 CHAPTER 30 — Industry and Interview Preparation

## Recognising Advanced Patterns

| Problem Clue | Technique to Consider |
|---|---|
| n around 40 with exponential search | Meet in the Middle |
| Many reorderable range queries | Mo's Algorithm |
| Very large coordinate values | Coordinate Compression |
| Repeated prefix matching | KMP / Z Algorithm |
| Many primality queries | Sieve |
| Huge exponent | Fast Exponentiation |
| GCD equation | Extended Euclidean Algorithm |
| Random pivot selection | Randomised Quick Sort |
| Geometric point arrangement | Computational Geometry |
| Repeated searches over related sorted lists | Fractional Cascading |

## Professional Problem-Solving Behaviour

Before selecting an algorithm, ask:

1. What are the input constraints?
2. Is the solution online or offline?
3. Can preprocessing help?
4. Is the search space exponential?
5. Can the problem be split?
6. Are there mathematical properties to exploit?
7. Can queries be reordered?
8. Is randomness acceptable?
9. What is the worst-case complexity?
10. How will correctness be verified?

---

# 📊 CHAPTER 31 — Advanced Algorithm Complexity Reference

| Technique | Typical Complexity | Main Purpose |
|---|---|---|
| Merge Sort | O(n log n) | Divide-and-conquer sorting |
| Binary Search | O(log n) | Monotonic search |
| Meet in the Middle | O(n2^(n/2)) | Reduce exponential enumeration |
| Square Root Decomposition | O(√n) per basic query | Range-query processing |
| Mo's Algorithm | Approximately O((n+q)√n) | Offline range queries |
| Randomised Quick Sort | Expected O(n log n) | Sorting |
| Coordinate Compression | O(n log n) | Compact value representation |
| KMP | O(n+m) | Pattern matching |
| Z Algorithm | O(n) | Prefix-match analysis |
| Sieve | O(n log log n) | Prime generation |
| Euclidean Algorithm | O(log min(a,b)) | GCD |
| Fast Exponentiation | O(log exponent) | Efficient powers |
| Convex Hull — Monotonic Chain | O(n log n) | Geometric boundary construction |

Complexities assume the standard implementations described in this module and their stated input conditions.

---

# 🧪 CHAPTER 32 — Assessment Framework

| Assessment | Objective | Status |
|---|---|---|
| A1 — Concept Test | Understand advanced techniques | Not Started |
| A2 — Mathematical Test | Understand recurrences and number theory | Not Started |
| A3 — Implementation Test | Implement specialised algorithms | Not Started |
| A4 — Problem-Solving Test | Select and combine techniques | Not Started |
| A5 — Engineering Challenge | Build Advanced Algorithm Toolkit | Not Started |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

Documentation completion and learner mastery must be tracked independently.

---

# 🏁 CHAPTER 33 — Module Completion Checklist

## Conceptual Understanding

- [ ] Understand advanced algorithmic thinking.
- [ ] Understand Divide and Conquer.
- [ ] Understand Master Theorem.
- [ ] Understand Meet in the Middle.
- [ ] Understand Square Root Decomposition.
- [ ] Understand Mo's Algorithm.
- [ ] Understand Offline Query Processing.
- [ ] Understand Randomised Algorithms.
- [ ] Understand Coordinate Compression.
- [ ] Understand KMP.
- [ ] Understand Z Algorithm.
- [ ] Understand Rolling Hash.
- [ ] Understand Number Theory.
- [ ] Understand Modular Arithmetic.
- [ ] Understand Computational Geometry.

## Mathematical Understanding

- [ ] Solve basic divide-and-conquer recurrences.
- [ ] Understand subset enumeration complexity.
- [ ] Understand square-root block sizing.
- [ ] Understand modular arithmetic.
- [ ] Understand Euclidean Algorithm.
- [ ] Understand Extended Euclidean Algorithm.
- [ ] Understand combinatorial formulas.
- [ ] Understand geometric cross products.

## Implementation

- [ ] Implement Merge Sort.
- [ ] Implement Meet in the Middle.
- [ ] Implement Square Root Decomposition.
- [ ] Implement Mo's Algorithm.
- [ ] Implement Coordinate Compression.
- [ ] Implement Randomised Quick Sort.
- [ ] Implement KMP.
- [ ] Implement Z Algorithm.
- [ ] Implement Rolling Hash.
- [ ] Implement Sieve.
- [ ] Implement Fast Exponentiation.
- [ ] Implement Extended GCD.
- [ ] Implement Convex Hull.

## Problem-Solving

- [ ] Recognise suitable advanced techniques.
- [ ] Select algorithms based on constraints.
- [ ] Combine multiple techniques.
- [ ] Analyse worst-case complexity.
- [ ] Understand expected complexity.
- [ ] Compare brute-force and optimised approaches.
- [ ] Test against small brute-force solutions.

## Engineering

- [ ] Build Advanced Algorithm Toolkit.
- [ ] Create reusable implementations.
- [ ] Write automated tests.
- [ ] Benchmark implementations.
- [ ] Document assumptions.
- [ ] Verify edge cases.
- [ ] Maintain clean C++20 code.

---

# 🌌 34. Final Mental Map

```text
                 ADVANCED ALGORITHMS
                          |
         +----------------+----------------+
         |                |                |
    DIVIDE & CONQUER   SEARCH REDUCTION   QUERY OPTIMISATION
         |                |                |
      Merge Sort       Meet in Middle    Mo's Algorithm
      Recurrences      Coordinate        Sqrt Decomposition
      Master Theorem   Compression       Offline Processing
         |                |                |
         +----------------+----------------+
                          |
                  SPECIALISED TECHNIQUES
                          |
         +----------------+----------------+
         |                |                |
      RANDOMISED       STRING           MATHEMATICS
      ALGORITHMS       ALGORITHMS       AND GEOMETRY
         |                |                |
      Quick Sort         KMP              Sieve
      Selection          Z Algorithm      GCD
      Sampling           Rolling Hash     Modular Arithmetic
                         Suffix Array     Convex Hull
                          |
                          v
                  ALGORITHM ENGINEERING
                          |
                Testing + Benchmarking
                          |
                          v
                 ADVANCED TOOLKIT
```

## The 15 Rules to Remember

1. Understand the problem before choosing an algorithm. 🧠
2. Divide and Conquer reduces large problems into smaller ones. 🧩
3. Master Theorem analyses certain recursive algorithms. 📐
4. Meet in the Middle can reduce exponential search from approximately \(2^n\) to approximately \(2^{n/2}\) states. ⚡
5. Square Root Decomposition balances block processing and individual-element processing. 📦
6. Mo's Algorithm reorders offline range queries. 🔄
7. Offline processing allows queries to be rearranged before answering. 📊
8. Randomisation can improve expected performance. 🎲
9. Coordinate Compression preserves relative ordering while reducing the value range. 🔢
10. KMP avoids unnecessary pattern comparisons. 🔍
11. The Z Algorithm measures prefix matches. 🧵
12. Rolling Hash compares compact fingerprints but can have collisions. 🔐
13. The Sieve efficiently generates prime numbers. 🔢
14. Fast Exponentiation reduces power calculations to logarithmic time. 🚀
15. Correctness and complexity matter as much as implementation. 💻

---

# 🎉 MODULE 28 — ADVANCED ALGORITHMIC TECHNIQUES COMPLETE!

You have now reached the end of Stage V. 🥹🎓

Across Modules 25–28, you have studied:

- Graph Fundamentals, BFS and DFS.
- Advanced Graph Algorithms.
- Dynamic Programming and Optimisation.
- Advanced Algorithmic Techniques.

You now have a much broader algorithmic toolkit.

But the most important skill is your ability to inspect an unfamiliar problem, identify its mathematical structure and select a suitable algorithm. 🧠

**Don't become a student who memorises 100 algorithms; become an engineer who understands when and why to use them.** 🚀

# 🔜 NEXT — STAGE VI: PROFESSIONAL PROBLEM SOLVING

Stage VI contains the final two modules:

| Module | Title | Main Objective |
|---|---|---|
| 29 | Competitive Programming, Interview Patterns & Advanced Problem Solving | Develop independent problem-solving ability |
| 30 | DSA Engineering Projects, Applications & Capstone | Apply DSA to practical engineering systems |

The next step is Module 29, where we'll combine everything learned across the previous 28 modules into a professional problem-solving workflow. 💻
