# Module 35 — Advanced Range Query Structures 📊

> **From repeatedly scanning arrays to building intelligent data structures that answer complex range queries efficiently.**

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Track | Advanced Algorithmic Concepts |
| Module | 35 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Arrays, Prefix Sums, Difference Arrays, Binary Search, Trees, Recursion and Complexity Analysis |
| Main Focus | Advanced Range Queries, Persistent Structures, Offline Queries and Dynamic Data Processing |

---

# 0. Welcome to the World of Range Queries 🧠

Imagine a school containing 10,000 students. 🎓

Every student has a particular examination score. 📊

The principal asks:

- What is the total score of students 100 to 500? 📝
- What is the maximum score between students 200 and 800? 🏆
- How many students scored below 40 between positions 300 and 900? 🔍
- What is the minimum score between positions 1000 and 2000? 📉

You could answer every question by checking each student individually. 😭

But imagine receiving 100,000 such questions. 💀

Repeatedly scanning the data would become inefficient. 🐢

This is where **Range Query Data Structures** become useful. 🚀

They organise information so that queries can be answered without unnecessarily examining every element. 🧠

## 0.1 What Is a Range Query?

A range query asks us to calculate something about a continuous section of data. 📊

Consider this array:

```text
Index:  0   1   2   3   4   5   6   7
       --------------------------------
Array:  4   2   7   1   9   3   5   6
```

Suppose the question is:

**Find the sum from index 2 to index 5.** 🧮

The selected range is:

```text
Index:          2   3   4   5
                -----------
Value:          7   1   9   3
```

Therefore:

\[
7+1+9+3=20
\]

The answer is:

\[
\boxed{20}
\]

This is a range sum query. 🎯

## 0.2 What Is a Range Update?

Sometimes we do not just ask questions about a range. 🤔

We also modify every element inside that range. 🔄

Example:

```text
Original Array:

[4, 2, 7, 1, 9, 3, 5, 6]
```

Perform:

```text
Add 5 to indices 2 through 5.
```

Updated array:

```text
[4, 2, 12, 6, 14, 8, 5, 6]
```

This is a range update. 🔧

## 0.3 The Two Main Challenges

| Challenge | Meaning |
|---|---|
| Range Query | Calculate something over a range |
| Range Update | Modify values across a range |

Some structures handle only one efficiently, while others support both. 🧠

---

# 1. The Big Picture — Why Do We Need Advanced Structures? 🏗️

Let's compare different approaches. 📊

Suppose an array contains \(N\) elements and we receive \(Q\) queries. 🔢

## 1.1 Approach A — Brute Force

For every query, visit every element in the requested range. 🔍

Example:

```cpp
long long rangeSum(
    const std::vector<int>& a,
    int left,
    int right
) {
    long long sum = 0;

    for (int i = left; i <= right; ++i) {
        sum += a[i];
    }

    return sum;
}
```

Time complexity:

\[
O(N)
\]

for a worst-case range query. ⏱️

For \(Q\) queries:

\[
O(QN)
\]

This becomes expensive when both \(N\) and \(Q\) are large. 😵

## 1.2 Approach B — Prefix Sum

Precompute cumulative sums. 🧮

For an array:

```text
[4, 2, 7, 1, 9, 3]
```

Construct:

```text
Prefix:

[4, 6, 13, 14, 23, 26]
```

Now the sum from index \(L\) to \(R\) can be calculated in constant time:

\[
\boxed{
sum(L,R)=P[R]-P[L-1]
}
\]

With a suitable convention for \(L=0\). 📌

Complexity:

| Operation | Complexity |
|---|---:|
| Preprocessing | O(N) |
| Range Sum Query | O(1) |
| Point Update | O(N) to rebuild |

Prefix sums are excellent for static arrays, but frequent updates create a problem. ⚠️

## 1.3 Approach C — Advanced Data Structures

Now imagine using structures that organise information hierarchically. 🌳

Examples:

- Fenwick Tree. ⚡
- Segment Tree. 🌳
- Lazy Segment Tree. 🔄
- Sparse Table. 📚
- Persistent Segment Tree. 🧬
- Merge Sort Tree. 🔍
- Wavelet Tree. 🌊
- Sqrt Decomposition. 📦

These structures provide different combinations of query speed, update speed, memory usage and flexibility. 🎯

---

# 2. Mathematical Foundations of Range Queries 📐

Before learning the structures, we need to understand the mathematical operations they support. 🧠

## 2.1 Array Intervals

Consider:

\[
A=[3,5,2,8,6,4]
\]

A range is represented using two indices:

\[
[L,R]
\]

This normally means both endpoints are included. 📌

For example:

\[
A[1,4]=[5,2,8,6]
\]

The number of elements is:

\[
\boxed{R-L+1}
\]

provided \(L\leq R\). 📐

## 2.2 Range Aggregation

An aggregation operation combines multiple values into one result. 🧮

Common examples:

| Operation | Example |
|---|---|
| Sum | 3 + 5 + 2 = 10 |
| Minimum | min(3,5,2) = 2 |
| Maximum | max(3,5,2) = 5 |
| GCD | gcd(12,18) = 6 |
| XOR | 3 XOR 5 XOR 2 |
| Product | 3 × 5 × 2 = 30 |

Different data structures support different operations efficiently. 📊

## 2.3 Associativity

An operation is associative when grouping does not change the answer. 🧠

Mathematically:

\[
\boxed{
(a\circ b)\circ c
=
a\circ(b\circ c)
}
\]

For addition:

\[
(2+3)+4=2+(3+4)
\]

Both sides equal 9. ✅

For minimum:

\[
min(min(5,3),7)
=
min(5,min(3,7))
\]

Both sides equal 3. ✅

Associativity is important because many range-query structures divide a large problem into smaller parts and combine their results. 🌳

## 2.4 Identity Element

An identity element does not change a value when combined with it. 🧠

For addition:

\[
a+0=a
\]

Identity:

\[
0
\]

For multiplication:

\[
a\times1=a
\]

Identity:

\[
1
\]

For minimum over ordinary finite values:

\[
min(a,+\infty)=a
\]

Identity:

\[
+\infty
\]

For maximum:

\[
max(a,-\infty)=a
\]

Identity:

\[
-\infty
\]

These identities are useful when a query is split into several pieces. 🧩

## 2.5 Semigroup, Monoid and Group

These mathematical terms describe properties of operations. 📚

| Structure | Properties |
|---|---|
| Semigroup | Associative operation |
| Monoid | Associative operation + identity |
| Group | Associative operation + identity + inverse for every element |

Examples:

- Integer addition forms a group when considering all integers. ➕
- Non-negative integer addition forms a monoid. 🔢
- Minimum over integers forms a monoid when an appropriate identity is included. 📉

Why should we care? 🤔

Because different range-query structures rely on different algebraic properties. 🧠

For example, a prefix sum can answer range sums using subtraction because addition has an inverse. ➖

A prefix minimum cannot generally answer an arbitrary range minimum using simple subtraction. ⚠️

---

# 3. Square Root Decomposition — Divide Data into Blocks 📦

Let's start with a surprisingly powerful technique. 🚀

Imagine a library containing 10,000 books. 📚

Instead of searching through all books every time, divide them into groups of approximately 100 books. 🗂️

You can maintain a summary for each group. 📊

This is the intuition behind Square Root Decomposition. 🧠

## 3.1 Basic Idea

For an array of \(N\) elements, choose a block size approximately:

\[
\boxed{B=\sqrt{N}}
\]

The number of blocks is approximately:

\[
\boxed{\frac{N}{B}\approx\sqrt{N}}
\]

Example:

If:

\[
N=100
\]

Then:

\[
B=\sqrt{100}=10
\]

We divide the array into ten blocks. 📦

## 3.2 Visualisation

```text
Original Array:

[4 2 7 1 9 3 5 6 8 2 | 3 7 4 1 6 9 2 5 8 3 | ...]

Block 0                Block 1                Block 2
```

Each block stores a summary. 🧠

For range sum queries, that summary is the block sum. ➕

Example:

```text
Block 0:

[4, 2, 7, 1, 9]

Block Sum:

4 + 2 + 7 + 1 + 9 = 23
```

## 3.3 How Does a Query Work?

Suppose we want:

\[
sum(L,R)
\]

There are three possible parts:

1. A partial starting block. 📍
2. Several complete middle blocks. 📦
3. A partial ending block. 🎯

Visualisation:

```text
Array:

[ 1  2  3  4 | 5  6  7  8 | 9 10 11 12 | 13 14 15 16 ]
       START       FULL         FULL          END
```

We directly calculate the partial blocks and use precomputed summaries for complete blocks. ⚡

## 3.4 Complexity

With block size \(B\):

- At most \(O(B)\) elements are scanned at the boundaries. 🔍
- At most \(O(N/B)\) complete blocks are processed. 📦

Therefore:

\[
T(N)=O\left(B+\frac{N}{B}\right)
\]

To minimise this expression, choose:

\[
B\approx\sqrt{N}
\]

Thus:

\[
\boxed{O(\sqrt N)}
\]

for a typical query. 🎯

## 3.5 C++20 Implementation — Range Sum with Point Updates

```cpp
#include <iostream>
#include <vector>
#include <cmath>
#include <algorithm>
#include <stdexcept>

class SqrtDecomposition {
private:
    int n;
    int blockSize;
    std::vector<long long> a;
    std::vector<long long> blockSum;

public:
    explicit SqrtDecomposition(
        const std::vector<int>& values
    ) {
        n = static_cast<int>(values.size());

        blockSize = std::max(
            1,
            static_cast<int>(std::sqrt(n))
        );

        a.assign(values.begin(), values.end());

        int blocks = (n + blockSize - 1) / blockSize;

        blockSum.assign(blocks, 0);

        for (int i = 0; i < n; ++i) {
            blockSum[i / blockSize] += a[i];
        }
    }

    void update(int index, long long value) {
        if (index < 0 || index >= n) {
            throw std::out_of_range("Invalid index");
        }

        int block = index / blockSize;

        blockSum[block] -= a[index];
        a[index] = value;
        blockSum[block] += value;
    }

    long long query(int left, int right) const {
        if (
            left < 0 ||
            right >= n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        long long result = 0;

        while (
            left <= right &&
            left % blockSize != 0
        ) {
            result += a[left++];
        }

        while (
            left + blockSize - 1 <= right
        ) {
            result += blockSum[left / blockSize];
            left += blockSize;
        }

        while (left <= right) {
            result += a[left++];
        }

        return result;
    }
};

int main() {
    std::vector<int> values = {
        4, 2, 7, 1, 9, 3, 5, 6
    };

    SqrtDecomposition ds(values);

    std::cout << ds.query(1, 5) << '\n';

    ds.update(2, 10);

    std::cout << ds.query(1, 5) << '\n';

    return 0;
}
```

Output:

```text
22
25
```

## 3.6 Complexity

| Operation | Complexity |
|---|---:|
| Build | O(N) |
| Range Sum Query | O(√N) |
| Point Update | O(1) |
| Space | O(N + √N) = O(N) |

This implementation uses range queries and point assignments. 📌

## 3.7 When Is Square Root Decomposition Useful?

- When implementation simplicity matters. 🧠
- When the query and update patterns are not handled conveniently by a basic Fenwick Tree. ⚙️
- In offline query algorithms. 🔍
- In Mo's Algorithm. 📊
- As a foundation for advanced block techniques. 📦

---

# 4. Mo's Algorithm — Reordering Queries Intelligently 🧠

Now let's learn a technique that feels like algorithmic cheating. 😭

Imagine you have 1,000 range queries on an array. 📊

Instead of answering them in the order they arrive, what if we rearrange the queries to reduce the amount of movement between consecutive ranges? 🤔

That is the basic idea behind Mo's Algorithm. 🚀

## 4.1 The Core Idea

Mo's Algorithm is an offline range-query technique. 📌

**Offline** means we know all queries before answering them. 🧠

We sort the queries into a carefully chosen order. 📊

Then we maintain a current interval and update its answer as its boundaries move. 🔄

## 4.2 Example

Suppose the array is:

```text
[1, 2, 1, 3, 2, 1, 4]
```

We want to answer:

```text
Query 1: [0, 3]
Query 2: [2, 5]
Query 3: [1, 6]
```

Instead of independently processing every range, we move the current interval between queries. 🚶

```text
Current Range: [0, 3]

Next Range:    [2, 5]

Remove index 0
Remove index 1
Add index 4
Add index 5
```

The maintained answer is updated using only the changes. 🔄

## 4.3 Block Ordering

Choose a block size:

\[
B\approx\sqrt N
\]

For every query \([L,R]\), calculate:

\[
block(L)=\left\lfloor\frac{L}{B}\right\rfloor
\]

Sort queries by:

1. Increasing left block. 📦
2. Increasing or alternating right endpoint within each block. 🔄

Alternating right-endpoint order is sometimes called snake ordering. 🐍

It can reduce unnecessary movement. ⚡

## 4.4 Maintaining Frequency

Suppose we want to count the number of distinct values in a range. 🔍

Maintain:

```text
frequency[x] = occurrences of x in current range
```

When adding a value:

- If its frequency was zero, distinct count increases. ➕
- Increase its frequency. 🔢

When removing a value:

- Decrease its frequency. ➖
- If its frequency becomes zero, distinct count decreases. 📉

## 4.5 C++20 Implementation — Distinct Values in Range

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <cmath>

struct Query {
    int left;
    int right;
    int index;
    int block;
};

std::vector<int> moDistinct(
    const std::vector<int>& input,
    std::vector<Query> queries
) {
    int n = static_cast<int>(input.size());

    int blockSize = std::max(
        1,
        static_cast<int>(std::sqrt(n))
    );

    for (auto& q : queries) {
        q.block = q.left / blockSize;
    }

    std::sort(
        queries.begin(),
        queries.end(),
        [](const Query& a, const Query& b) {
            if (a.block != b.block) {
                return a.block < b.block;
            }

            if (a.block % 2 == 0) {
                return a.right < b.right;
            }

            return a.right > b.right;
        }
    );

    std::vector<int> values = input;

    std::vector<int> compressed = values;

    std::sort(
        compressed.begin(),
        compressed.end()
    );

    compressed.erase(
        std::unique(
            compressed.begin(),
            compressed.end()
        ),
        compressed.end()
    );

    for (int& x : values) {
        x = static_cast<int>(
            std::lower_bound(
                compressed.begin(),
                compressed.end(),
                x
            ) - compressed.begin()
        );
    }

    std::vector<int> frequency(compressed.size(), 0);

    std::vector<int> answer(queries.size());

    int currentLeft = 0;
    int currentRight = -1;
    int distinct = 0;

    auto add = [&](int index) {
        int x = values[index];

        if (frequency[x] == 0) {
            ++distinct;
        }

        ++frequency[x];
    };

    auto remove = [&](int index) {
        int x = values[index];

        --frequency[x];

        if (frequency[x] == 0) {
            --distinct;
        }
    };

    for (const Query& q : queries) {
        while (currentLeft > q.left) {
            add(--currentLeft);
        }

        while (currentRight < q.right) {
            add(++currentRight);
        }

        while (currentLeft < q.left) {
            remove(currentLeft++);
        }

        while (currentRight > q.right) {
            remove(currentRight--);
        }

        answer[q.index] = distinct;
    }

    return answer;
}

int main() {
    std::vector<int> a = {
        1, 2, 1, 3, 2, 1, 4
    };

    std::vector<Query> queries = {
        {0, 3, 0, 0},
        {2, 5, 1, 0},
        {1, 6, 2, 0}
    };

    auto answer = moDistinct(a, queries);

    for (int x : answer) {
        std::cout << x << '\n';
    }

    return 0;
}
```

Output:

```text
3
3
4
```

## 4.6 Complexity

With approximately \(\sqrt N\) left blocks, Mo's Algorithm typically achieves around:

\[
\boxed{O((N+Q)\sqrt N)}
\]

when adding and removing an element each take \(O(1)\). 📊

The exact bound depends on \(N\), \(Q\), block size and query ordering. 📌

For this implementation, coordinate compression takes:

\[
O(N\log N)
\]

and query sorting takes:

\[
O(Q\log Q)
\]

These preprocessing costs should be included in the total analysis. 🧠

## 4.7 When Should You Use Mo's Algorithm?

Use it when:

- Queries are offline. 📦
- You can efficiently add or remove one element from the current interval. 🔄
- The maintained answer can be updated incrementally. 🧮
- A conventional segment tree or Fenwick Tree does not naturally support the required operation. ⚙️

---

# 5. Fenwick Tree — Binary Indexed Tree ⚡

You already encountered Fenwick Trees in the earlier range-query foundations. 🌳

Now let's study them more deeply. 🧠

A Fenwick Tree is a data structure that efficiently supports prefix aggregation and point updates. ⚡

It is especially useful for:

- Prefix sums. ➕
- Range sums. 📊
- Frequency counting. 🔢
- Inversion counting. 🔍
- Order-statistics operations on suitable frequency arrays. 🎯

## 5.1 Why Is It Called a Binary Indexed Tree?

Because its internal structure is controlled by binary representations of indices. 🔢

Every index is associated with a range determined by its least significant set bit. 🧠

The key operation is:

\[
\boxed{
lowbit(i)=i\ \&\ (-i)
}
\]

This isolates the lowest set bit in the binary representation of \(i\). 🔍

## 5.2 Understand Lowbit Visually

Consider:

\[
i=12
\]

Binary:

```text
12 = 1100
```

Two's complement negation:

```text
-12 = ...0100
```

Applying bitwise AND:

```text
  1100
& 0100
------
  0100
```

Therefore:

\[
lowbit(12)=4
\]

## 5.3 What Does Each Fenwick Index Store?

For a one-based Fenwick Tree:

\[
\boxed{
tree[i]
=
\sum_{j=i-lowbit(i)+1}^{i}A[j]
}
\]

Each Fenwick position stores a partial range sum. 📦

Example:

| Index | Binary | Lowbit | Stored Range |
|---|---|---:|---|
| 1 | 0001 | 1 | [1,1] |
| 2 | 0010 | 2 | [1,2] |
| 3 | 0011 | 1 | [3,3] |
| 4 | 0100 | 4 | [1,4] |
| 5 | 0101 | 1 | [5,5] |
| 6 | 0110 | 2 | [5,6] |
| 7 | 0111 | 1 | [7,7] |
| 8 | 1000 | 8 | [1,8] |

The structure stores overlapping partial sums rather than every possible range. 🧠

## 5.4 Query Operation

To calculate a prefix sum:

```text
sum(6)
```

We repeatedly subtract the lowest set bit. 🔄

\[
i\leftarrow i-lowbit(i)
\]

Example:

```text
6 → 4 → 0
```

Therefore:

\[
prefix(6)=tree[6]+tree[4]
\]

Each step removes one set bit. 🔍

## 5.5 Update Operation

To add a value at index \(i\), repeatedly move upward:

\[
i\leftarrow i+lowbit(i)
\]

Example:

```text
3 → 4 → 8 → 16
```

Stop when the index exceeds the array size. 🛑

## 5.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <stdexcept>

class FenwickTree {
private:
    int n;
    std::vector<long long> tree;

public:
    explicit FenwickTree(int size)
        : n(size), tree(size + 1, 0) {}

    void add(int index, long long value) {
        if (index < 1 || index > n) {
            throw std::out_of_range("Invalid index");
        }

        while (index <= n) {
            tree[index] += value;
            index += index & -index;
        }
    }

    long long prefixSum(int index) const {
        if (index < 0 || index > n) {
            throw std::out_of_range("Invalid index");
        }

        long long sum = 0;

        while (index > 0) {
            sum += tree[index];
            index -= index & -index;
        }

        return sum;
    }

    long long rangeSum(int left, int right) const {
        if (
            left < 1 ||
            right > n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        return prefixSum(right) -
               prefixSum(left - 1);
    }
};

int main() {
    FenwickTree bit(5);

    bit.add(1, 4);
    bit.add(2, 2);
    bit.add(3, 7);
    bit.add(4, 1);
    bit.add(5, 9);

    std::cout << bit.rangeSum(2, 4) << '\n';

    bit.add(3, 5);

    std::cout << bit.rangeSum(2, 4) << '\n';

    return 0;
}
```

Output:

```text
10
15
```

## 5.7 Complexity

| Operation | Complexity |
|---|---:|
| Point Addition | O(log N) |
| Prefix Sum | O(log N) |
| Range Sum | O(log N) |
| Space | O(N) |

## 5.8 Important Limitation

The basic Fenwick Tree implementation above supports point additions and prefix sums. ⚠️

It does not automatically support every arbitrary range-update or range-query combination. 📌

More advanced Fenwick variants can support range updates using multiple trees and suitable algebraic transformations. 🧠

---

# 6. Segment Tree — A Tree of Range Information 🌳

Now we reach one of the most important structures in competitive programming. 😭

Imagine an array of 16 elements. 📊

Instead of treating all elements as one long line, recursively divide the array into smaller sections. 🧩

Every tree node stores information about one interval. 🌳

This is a Segment Tree. 🚀

## 6.1 Basic Idea

Suppose:

```text
Array:

[2, 4, 1, 7, 3, 5, 8, 6]
```

The root represents the entire range:

\[
[0,7]
\]

Divide it:

```text
                 [0,7]
                /     \
             [0,3]   [4,7]
             /  \     /  \
          [0,1][2,3][4,5][6,7]
```

Continue dividing until each leaf represents one array element. 🍃

## 6.2 Visualisation

For a range sum Segment Tree:

```text
                    [0,7] = 36
                   /           \
             [0,3] = 14      [4,7] = 22
              /   \            /    \
          [0,1]  [2,3]     [4,5]  [6,7]
             ...
```

Every internal node stores the sum of its children. ➕

For example:

\[
tree[node]
=
tree[leftChild]+tree[rightChild]
\]

## 6.3 Why Is It Efficient?

The tree divides a large interval into smaller intervals. 🌳

When a query covers an entire node interval, we can use that node's stored answer directly. ⚡

We do not need to visit every element. 🎯

## 6.4 Three Query Cases

Suppose the current tree node represents \([L,R]\), and the query asks for \([ql,qr]\). 📍

### Case 1 — No Overlap

If:

\[
qr<L
\]

or:

\[
R<ql
\]

the current node does not contribute to the answer. 🚫

### Case 2 — Complete Overlap

If:

\[
ql\leq L
\]

and:

\[
R\leq qr
\]

the entire node interval is inside the query. ✅

Return the stored value directly. ⚡

### Case 3 — Partial Overlap

The node overlaps only part of the requested range. 🔍

Visit both children and combine their answers. 🔄

## 6.5 C++20 Implementation — Range Sum and Point Update

```cpp
#include <iostream>
#include <vector>
#include <stdexcept>

class SegmentTree {
private:
    int n;
    std::vector<long long> tree;

    void build(
        const std::vector<int>& a,
        int node,
        int left,
        int right
    ) {
        if (left == right) {
            tree[node] = a[left];
            return;
        }

        int mid = left + (right - left) / 2;

        build(a, node * 2, left, mid);
        build(a, node * 2 + 1, mid + 1, right);

        tree[node] =
            tree[node * 2] +
            tree[node * 2 + 1];
    }

    void update(
        int node,
        int left,
        int right,
        int index,
        long long value
    ) {
        if (left == right) {
            tree[node] = value;
            return;
        }

        int mid = left + (right - left) / 2;

        if (index <= mid) {
            update(
                node * 2,
                left,
                mid,
                index,
                value
            );
        } else {
            update(
                node * 2 + 1,
                mid + 1,
                right,
                index,
                value
            );
        }

        tree[node] =
            tree[node * 2] +
            tree[node * 2 + 1];
    }

    long long query(
        int node,
        int left,
        int right,
        int ql,
        int qr
    ) const {
        if (qr < left || right < ql) {
            return 0;
        }

        if (ql <= left && right <= qr) {
            return tree[node];
        }

        int mid = left + (right - left) / 2;

        return query(
                   node * 2,
                   left,
                   mid,
                   ql,
                   qr
               )
             +
               query(
                   node * 2 + 1,
                   mid + 1,
                   right,
                   ql,
                   qr
               );
    }

public:
    explicit SegmentTree(const std::vector<int>& a)
        : n(static_cast<int>(a.size())),
          tree(4 * a.size() + 1, 0) {

        if (n > 0) {
            build(a, 1, 0, n - 1);
        }
    }

    void update(int index, long long value) {
        if (index < 0 || index >= n) {
            throw std::out_of_range("Invalid index");
        }

        update(1, 0, n - 1, index, value);
    }

    long long query(int left, int right) const {
        if (
            left < 0 ||
            right >= n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        return query(1, 0, n - 1, left, right);
    }
};

int main() {
    std::vector<int> a = {
        2, 4, 1, 7, 3, 5, 8, 6
    };

    SegmentTree st(a);

    std::cout << st.query(1, 5) << '\n';

    st.update(3, 10);

    std::cout << st.query(1, 5) << '\n';

    return 0;
}
```

Output:

```text
20
23
```

## 6.6 Complexity

| Operation | Complexity |
|---|---:|
| Build | O(N) |
| Range Query | O(log N) |
| Point Update | O(log N) |
| Space | O(N) |

The recursive tree has logarithmic height because every division approximately halves the interval. 🌳

## 6.7 Why Is the Tree Array Size Approximately 4N?

For a convenient recursive implementation, we often allocate:

\[
\boxed{4N}
\]

slots. 📦

This is a practical upper-bound allocation for the common recursive indexing approach. 📌

It avoids needing a power-of-two-sized backing array. 🧠

---

# 7. Segment Tree Variants — Beyond Sum Queries 🌳

A Segment Tree is not limited to addition. 🚀

The node can store any suitable summary that can be combined efficiently. 🧠

Examples:

| Query | Stored Information | Combine Operation |
|---|---|---|
| Range Sum | Sum | Addition |
| Range Minimum | Minimum | min |
| Range Maximum | Maximum | max |
| Range GCD | GCD | gcd |
| Range XOR | XOR | XOR |
| Range Product | Product | Multiplication |

The query's identity element must match the operation. 📌

For example:

- Sum: 0. ➕
- Minimum: positive infinity. 📉
- Maximum: negative infinity. 📈
- GCD: 0. 🔢
- XOR: 0. ⚡

---

# 8. Lazy Propagation — Updating Large Ranges Efficiently 🔄

Now imagine a Segment Tree containing one million elements. 😭

You receive this operation:

```text
Add 5 to every element from index 1000 to 900000.
```

Updating every individual element would be expensive. 💀

Lazy Propagation solves this problem by delaying updates where possible. 🚀

## 8.1 The Basic Idea

Suppose a tree node represents:

\[
[L,R]
\]

If an update completely covers that interval, we can update the node's stored summary without immediately visiting all descendants. ⚡

We record the pending update in a lazy tag. 🏷️

Later, when a query or update needs to descend into the children, we propagate the pending information. 🔄

## 8.2 Visualisation

Imagine a classroom with 100 students. 🎓

The teacher announces:

**Everyone in this classroom receives five extra marks.** 📝

Instead of updating each student's record immediately, the system records:

```text
Classroom bonus = +5
```

When an individual student's score is requested, the bonus can be applied. 🧠

That is the intuition behind lazy propagation. ❤️

## 8.3 Range Addition and Range Sum

Suppose a node represents:

\[
[L,R]
\]

and the update is:

\[
A[i]\leftarrow A[i]+x
\]

for every \(i\) in the interval. 🔄

The segment contains:

\[
R-L+1
\]

elements. 🔢

Therefore, the node's sum increases by:

\[
\boxed{x(R-L+1)}
\]

The lazy tag increases by:

\[
\boxed{x}
\]

## 8.4 C++20 Implementation — Range Add and Range Sum

```cpp
#include <iostream>
#include <vector>
#include <stdexcept>

class LazySegmentTree {
private:
    int n;

    std::vector<long long> tree;
    std::vector<long long> lazy;

    void build(
        const std::vector<int>& a,
        int node,
        int left,
        int right
    ) {
        if (left == right) {
            tree[node] = a[left];
            return;
        }

        int mid = left + (right - left) / 2;

        build(a, node * 2, left, mid);
        build(a, node * 2 + 1, mid + 1, right);

        tree[node] =
            tree[node * 2] +
            tree[node * 2 + 1];
    }

    void apply(
        int node,
        int left,
        int right,
        long long value
    ) {
        tree[node] +=
            value * (right - left + 1);

        lazy[node] += value;
    }

    void push(
        int node,
        int left,
        int right
    ) {
        if (lazy[node] == 0 || left == right) {
            return;
        }

        int mid = left + (right - left) / 2;

        apply(
            node * 2,
            left,
            mid,
            lazy[node]
        );

        apply(
            node * 2 + 1,
            mid + 1,
            right,
            lazy[node]
        );

        lazy[node] = 0;
    }

    void update(
        int node,
        int left,
        int right,
        int ql,
        int qr,
        long long value
    ) {
        if (qr < left || right < ql) {
            return;
        }

        if (ql <= left && right <= qr) {
            apply(node, left, right, value);
            return;
        }

        push(node, left, right);

        int mid = left + (right - left) / 2;

        update(
            node * 2,
            left,
            mid,
            ql,
            qr,
            value
        );

        update(
            node * 2 + 1,
            mid + 1,
            right,
            ql,
            qr,
            value
        );

        tree[node] =
            tree[node * 2] +
            tree[node * 2 + 1];
    }

    long long query(
        int node,
        int left,
        int right,
        int ql,
        int qr
    ) {
        if (qr < left || right < ql) {
            return 0;
        }

        if (ql <= left && right <= qr) {
            return tree[node];
        }

        push(node, left, right);

        int mid = left + (right - left) / 2;

        return query(
                   node * 2,
                   left,
                   mid,
                   ql,
                   qr
               )
             +
               query(
                   node * 2 + 1,
                   mid + 1,
                   right,
                   ql,
                   qr
               );
    }

public:
    explicit LazySegmentTree(const std::vector<int>& a)
        : n(static_cast<int>(a.size())),
          tree(4 * a.size() + 1, 0),
          lazy(4 * a.size() + 1, 0) {

        if (n > 0) {
            build(a, 1, 0, n - 1);
        }
    }

    void rangeAdd(
        int left,
        int right,
        long long value
    ) {
        if (
            left < 0 ||
            right >= n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        update(
            1,
            0,
            n - 1,
            left,
            right,
            value
        );
    }

    long long rangeSum(int left, int right) {
        if (
            left < 0 ||
            right >= n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        return query(
            1,
            0,
            n - 1,
            left,
            right
        );
    }
};

int main() {
    std::vector<int> a = {
        1, 2, 3, 4, 5
    };

    LazySegmentTree st(a);

    st.rangeAdd(1, 3, 10);

    std::cout << st.rangeSum(0, 4) << '\n';

    return 0;
}
```

Output:

```text
45
```

Original sum:

\[
1+2+3+4+5=15
\]

Three elements receive an additional 10:

\[
15+30=45
\]

## 8.5 Complexity

| Operation | Complexity |
|---|---:|
| Build | O(N) |
| Range Addition | O(log N) |
| Range Sum | O(log N) |
| Space | O(N) |

## 8.6 Important Limitation

Lazy propagation is not a magic mechanism that makes every update operation work automatically. ⚠️

The lazy tag must represent how an update affects the node summary, and pending updates must be composed correctly. 🧠

For example, range assignment and range addition need different tag-composition rules. 🔄

---

# 9. Persistent Segment Tree — Remembering Previous Versions 🧬

This is where things become genuinely interesting. 😭

Imagine editing a document. 📝

You save version 1. 📦

Then you modify it and save version 2. 🔄

You modify it again and save version 3. 🚀

Now suppose someone asks:

**What did the document look like in version 1?** 🤔

You need access to the old version. 🧠

A Persistent Data Structure preserves previous versions even after updates create new versions. 🧬

## 9.1 What Is Persistence?

Persistence means maintaining access to earlier states of a data structure after updates. 📚

Instead of destroying the old structure, we create a new version while reusing unchanged parts. 🔄

## 9.2 Why Is It Called Structural Sharing?

Consider a Segment Tree:

```text
                Version 1
                    |
                 [0,7]
                /     \
             [0,3]   [4,7]
```

Suppose we update one element in the left half. 🔧

We only need to create new nodes along the path to that element. 🧠

The untouched right subtree can be shared with the old version. 🔗

Visualisation:

```text
           VERSION 1             VERSION 2

             ROOT                  ROOT'
             /  \                  /   \
            A    B                A'    B
                 ^                       ^
                 |_______________________|

                Shared unchanged subtree
```

The old root still points to the original version. 📌

The new root points to the updated version. 🚀

## 9.3 Path Copying

Persistent Segment Trees commonly use path copying. 🧬

When updating an element:

1. Create a new root. 🌳
2. Copy the affected node. 📦
3. Follow the path toward the target index. 🛤️
4. Create new nodes along that path. 🔄
5. Reuse all unaffected subtrees. 🔗

The number of newly created nodes is approximately logarithmic for a balanced Segment Tree. 📊

## 9.4 C++20 Implementation — Persistent Range Sum

```cpp
#include <iostream>
#include <vector>
#include <stdexcept>

class PersistentSegmentTree {
private:
    struct Node {
        long long sum;
        int left;
        int right;
    };

    int n;

    std::vector<Node> nodes;
    std::vector<int> roots;

    int build(
        const std::vector<int>& a,
        int left,
        int right
    ) {
        int id = static_cast<int>(nodes.size());

        nodes.push_back({0, -1, -1});

        if (left == right) {
            nodes[id].sum = a[left];
            return id;
        }

        int mid = left + (right - left) / 2;

        int lc = build(a, left, mid);
        int rc = build(a, mid + 1, right);

        nodes[id].left = lc;
        nodes[id].right = rc;

        nodes[id].sum =
            nodes[lc].sum +
            nodes[rc].sum;

        return id;
    }

    int update(
        int oldNode,
        int left,
        int right,
        int index,
        long long value
    ) {
        int newNode =
            static_cast<int>(nodes.size());

        nodes.push_back(nodes[oldNode]);

        if (left == right) {
            nodes[newNode].sum = value;
            return newNode;
        }

        int mid = left + (right - left) / 2;

        if (index <= mid) {
            int newLeft = update(
                nodes[oldNode].left,
                left,
                mid,
                index,
                value
            );

            nodes[newNode].left = newLeft;
        } else {
            int newRight = update(
                nodes[oldNode].right,
                mid + 1,
                right,
                index,
                value
            );

            nodes[newNode].right = newRight;
        }

        int lc = nodes[newNode].left;
        int rc = nodes[newNode].right;

        nodes[newNode].sum =
            nodes[lc].sum +
            nodes[rc].sum;

        return newNode;
    }

    long long query(
        int node,
        int left,
        int right,
        int ql,
        int qr
    ) const {
        if (qr < left || right < ql) {
            return 0;
        }

        if (ql <= left && right <= qr) {
            return nodes[node].sum;
        }

        int mid = left + (right - left) / 2;

        return query(
                   nodes[node].left,
                   left,
                   mid,
                   ql,
                   qr
               )
             +
               query(
                   nodes[node].right,
                   mid + 1,
                   right,
                   ql,
                   qr
               );
    }

public:
    explicit PersistentSegmentTree(
        const std::vector<int>& a
    ) : n(static_cast<int>(a.size())) {

        if (n == 0) {
            throw std::invalid_argument(
                "Array must not be empty"
            );
        }

        int root = build(a, 0, n - 1);

        roots.push_back(root);
    }

    int updateVersion(
        int version,
        int index,
        long long value
    ) {
        if (
            version < 0 ||
            version >= static_cast<int>(roots.size())
        ) {
            throw std::out_of_range("Invalid version");
        }

        if (index < 0 || index >= n) {
            throw std::out_of_range("Invalid index");
        }

        int newRoot = update(
            roots[version],
            0,
            n - 1,
            index,
            value
        );

        roots.push_back(newRoot);

        return static_cast<int>(roots.size()) - 1;
    }

    long long query(
        int version,
        int left,
        int right
    ) const {
        if (
            version < 0 ||
            version >= static_cast<int>(roots.size())
        ) {
            throw std::out_of_range("Invalid version");
        }

        if (
            left < 0 ||
            right >= n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        return query(
            roots[version],
            0,
            n - 1,
            left,
            right
        );
    }
};

int main() {
    std::vector<int> a = {
        2, 4, 1, 7, 3
    };

    PersistentSegmentTree pst(a);

    std::cout << pst.query(0, 0, 4) << '\n';

    int version1 = pst.updateVersion(
        0,
        2,
        10
    );

    std::cout << pst.query(version1, 0, 4) << '\n';

    std::cout << pst.query(0, 0, 4) << '\n';

    return 0;
}
```

Output:

```text
17
26
17
```

Notice something beautiful. 😭❤️

The original version still returns 17 after creating a newer version with a different value. 🧬

That is persistence. 🚀

## 9.5 Complexity

| Operation | Complexity |
|---|---:|
| Initial Build | O(N) |
| Create Updated Version | O(log N) |
| Range Query on Any Version | O(log N) |
| New Nodes per Update | O(log N) |
| Initial Space | O(N) |
| Total Space After U Updates | O(N + U log N) |

The implementation retains every created node, which is necessary for preserving its accessible versions. 📦

## 9.6 Important Applications

- Historical queries. 📚
- Versioned datasets. 🧬
- Offline order-statistics problems. 🔍
- Competitive programming. 🏆
- Immutable data structures. 🔒
- Functional programming. 💻

---

# 10. Merge Sort Tree — Combining Sorting and Range Queries 🔍

Imagine an array where every tree node stores a sorted list of its interval. 📚

This is the main idea behind a Merge Sort Tree. 🌳

Example:

```text
Array:

[5, 1, 7, 3, 2, 8, 4, 6]
```

At the root, store:

```text
[1, 2, 3, 4, 5, 6, 7, 8]
```

At smaller nodes, store sorted subarrays. 📊

## 10.1 What Questions Can It Answer?

For a range \([L,R]\), we may ask:

- How many elements are less than \(x\)? 🔍
- How many elements are greater than \(x\)? 📈
- Does the range contain a value in a given interval? 🎯
- What is the count of values within a threshold? 📊

## 10.2 Main Idea

A query range can be decomposed into \(O(\log N)\) Segment Tree nodes. 🌳

Each node contains a sorted vector. 📚

Binary Search can be performed inside each selected vector. 🔍

## 10.3 Complexity

| Operation | Complexity |
|---|---:|
| Build | O(N log N) |
| Range Count Less Than X | O(log² N) |
| Space | O(N log N) |

## 10.4 Example Query

Suppose we want to count values less than 5 in:

```text
[1, 7, 3, 2, 8, 4]
```

The answer is:

```text
1, 3, 2, 4
```

Therefore:

\[
\boxed{4}
\]

A Merge Sort Tree answers such questions using interval decomposition and binary search. 🧠

## 10.5 When Is It Useful?

- Range counting. 🔢
- Threshold queries. 📊
- Offline and static array problems. 📚
- Queries combining sorting and interval decomposition. 🔍

---

# 11. Wavelet Tree — Understanding Values Across Ranges 🌊

A Wavelet Tree is an advanced structure for answering queries about the values inside an array interval. 🧠

It is particularly useful for range order-statistics problems. 📊

Examples:

- Find the kth smallest element in a range. 🏆
- Count values smaller than a given number. 🔍
- Count occurrences of a value. 🔢
- Count values within a specified value interval. 📈

## 11.1 The Main Idea

Imagine splitting values into two groups:

```text
Values <= MID
Values > MID
```

Then recursively split each group. 🔄

The structure records how elements are distributed across the groups. 📦

Unlike an ordinary Segment Tree that primarily divides positions, a Wavelet Tree recursively organises the value domain. 🧠

## 11.2 Visualisation

Suppose the values are:

```text
[2, 7, 1, 5, 3, 8, 4, 6]
```

A value-domain split might look like:

```text
                 ALL VALUES
                      |
                Split at 4
                 /      \
             <= 4       > 4
             /             \
         [2,1,3,4]       [7,5,8,6]
```

Each side can be divided further. 🌊

The tree stores enough information to navigate the requested interval through these partitions. 🔍

## 11.3 Important Difference

| Merge Sort Tree | Wavelet Tree |
|---|---|
| Stores sorted vectors in tree nodes | Stores value partitions and routing information |
| Range counting with binary search | Range counting and order statistics |
| Typical range threshold query O(log² N) | Often O(log σ) |
| Space typically O(N log N) | Depends on representation, commonly O(N log σ) bits/words |

Here \(\sigma\) represents the size of the value domain. 📊

## 11.4 Applications

- Kth smallest queries. 🏆
- Frequency analysis. 🔢
- Range quantiles. 📊
- Static sequence analysis. 🧠

---

# 12. Sparse Table — Fast Queries on Immutable Arrays 📚

Sparse Table is a powerful structure for static range queries. ⚡

Static means the underlying array does not change after preprocessing. 🔒

It is especially useful for:

- Range Minimum Query. 📉
- Range Maximum Query. 📈
- Range GCD. 🔢

## 12.1 Basic Idea

Instead of storing information for every possible interval, store information for intervals whose lengths are powers of two. 🔢

For example:

```text
Length 1:  1, 2, 3, 4, 5, 6, 7, 8
Length 2:  [1,2] [2,3] [3,4] ...
Length 4:  [1,4] [2,5] [3,6] ...
Length 8:  [1,8]
```

## 12.2 Mathematical Foundation

Define:

\[
st[k][i]
\]

as the answer for an interval starting at \(i\) with length \(2^k\). 📐

For minimum queries:

\[
\boxed{
st[k][i]
=
\min(
st[k-1][i],
st[k-1][i+2^{k-1}]
)
}
\]

The interval is divided into two equal halves. 🧩

## 12.3 Query Operation

Suppose the requested range has length:

\[
len=R-L+1
\]

Find:

\[
k=\lfloor\log_2(len)\rfloor
\]

Then use two overlapping intervals of length \(2^k\). 🔍

The answer is:

\[
\boxed{
\min(
st[k][L],
st[k][R-2^k+1]
)
}
\]

Why is overlap allowed? 🤔

Because minimum is idempotent. 🧠

That means:

\[
\boxed{
\min(x,x)=x
}
\]

Repeating a value does not change the result. 📌

The same idea works for maximum and GCD. 🔢

It does not work directly for ordinary sum because overlapping elements would be counted twice. ⚠️

## 12.4 C++20 Implementation — Range Minimum Query

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <stdexcept>

class SparseTable {
private:
    int n;
    int levels;

    std::vector<std::vector<int>> st;
    std::vector<int> log2;

public:
    explicit SparseTable(const std::vector<int>& a) {
        n = static_cast<int>(a.size());

        if (n == 0) {
            throw std::invalid_argument(
                "Array must not be empty"
            );
        }

        log2.assign(n + 1, 0);

        for (int i = 2; i <= n; ++i) {
            log2[i] = log2[i / 2] + 1;
        }

        levels = log2[n] + 1;

        st.assign(
            levels,
            std::vector<int>(n)
        );

        st[0] = a;

        for (int k = 1; k < levels; ++k) {
            int length = 1 << k;
            int half = length / 2;

            for (int i = 0; i + length <= n; ++i) {
                st[k][i] = std::min(
                    st[k - 1][i],
                    st[k - 1][i + half]
                );
            }
        }
    }

    int query(int left, int right) const {
        if (
            left < 0 ||
            right >= n ||
            left > right
        ) {
            throw std::out_of_range("Invalid range");
        }

        int length = right - left + 1;

        int k = log2[length];

        int secondStart =
            right - (1 << k) + 1;

        return std::min(
            st[k][left],
            st[k][secondStart]
        );
    }
};

int main() {
    std::vector<int> a = {
        4, 2, 7, 1, 9, 3, 5, 6
    };

    SparseTable table(a);

    std::cout << table.query(1, 5) << '\n';

    return 0;
}
```

Output:

```text
1
```

## 12.5 Complexity

| Operation | Complexity |
|---|---:|
| Build | O(N log N) |
| Range Minimum Query | O(1) |
| Space | O(N log N) |

## 12.6 Important Limitation

A standard Sparse Table is designed for static data. ⚠️

Changing one array element may require rebuilding the structure. 🔄

For frequent updates, a Segment Tree or another dynamic structure is usually more suitable. 🌳

---

# 13. Persistent Order Statistics — Kth Smallest in a Range 🏆

Now combine persistence with order statistics. 😭

Suppose:

```text
Array:

[5, 1, 4, 2, 3]
```

Question:

**Find the 2nd smallest element between indices 1 and 4.** 🤔

Selected range:

```text
[1, 4, 2, 3]
```

Sorted:

```text
[1, 2, 3, 4]
```

Therefore:

\[
\boxed{2}
\]

A Persistent Segment Tree can solve this kind of problem using prefix-frequency versions. 🧬

## 13.1 Main Idea

Coordinate-compress the values. 🔢

Build a frequency Segment Tree for each array prefix. 📦

Let:

\[
root[i]
\]

represent the frequency distribution of the first \(i\) array elements. 🧠

Then the frequency distribution of range \([L,R]\) can be obtained conceptually by:

\[
\boxed{
root[R+1]-root[L]
}
\]

The difference represents counts in the selected range. ➖

## 13.2 Why Does This Work?

Suppose the array is:

```text
[5, 1, 4, 2, 3]
```

Prefix 4:

```text
[5, 1, 4, 2]
```

Prefix 1:

```text
[5]
```

Subtract their frequency distributions:

```text
[1, 4, 2]
```

This leaves the values belonging to the selected range. 🎯

## 13.3 Finding the Kth Smallest

At every tree node, compare the count in the left child:

\[
countLeft
\]

with \(k\). 🔍

If:

\[
k\leq countLeft
\]

the answer lies in the left value interval. ⬅️

Otherwise:

\[
k\leftarrow k-countLeft
\]

and move right. ➡️

Continue until reaching a leaf. 🍃

## 13.4 Complexity

With coordinate compression:

| Operation | Complexity |
|---|---:|
| Build Versions | O(N log N) |
| Kth Smallest Query | O(log N) |
| Space | O(N log N) |

This is a major competitive-programming technique for static range order-statistics problems. 🏆

---

# 14. Two-Dimensional Range Queries 📐

So far, we have worked with one-dimensional arrays. 📊

But what if our data is arranged in a grid? 🤔

Imagine a spreadsheet:

```text
       C0  C1  C2  C3

R0     1   2   3   4

R1     5   6   7   8

R2     9  10  11  12

R3    13  14  15  16
```

A query might ask for the sum inside a rectangular region. 📦

Example:

```text
Rows:    1 to 2
Columns: 1 to 3
```

Selected values:

```text
6   7   8
10  11  12
```

Sum:

\[
6+7+8+10+11+12=54
\]

## 14.1 Two-Dimensional Prefix Sum

Define:

\[
P[i][j]
\]

as the sum of the rectangle from the top-left corner to \((i,j)\). 📐

Using one-based indexing:

\[
\boxed{
P[i][j]
=
A[i][j]
+
P[i-1][j]
+
P[i][j-1]
-
P[i-1][j-1]
}
\]

The last term is subtracted because the top-left overlap was counted twice. 🔄

## 14.2 Rectangle Query

For a rectangle with corners:

\[
(r_1,c_1)
\]

and:

\[
(r_2,c_2)
\]

the sum is:

\[
\boxed{
\begin{aligned}
S={}&P[r_2][c_2]\\
&-P[r_1-1][c_2]\\
&-P[r_2][c_1-1]\\
&+P[r_1-1][c_1-1]
\end{aligned}
}
\]

This is the two-dimensional inclusion-exclusion principle. 🧠

## 14.3 Applications

- Image processing. 🖼️
- Matrix queries. 📊
- Geographic grids. 🗺️
- Game boards. 🎮
- Heatmaps. 🌡️
- Spatial statistics. 📈

For dynamic two-dimensional updates and queries, two-dimensional Fenwick Trees and Segment Trees are possible, but their complexity and memory costs are higher. ⚙️

---

# 15. Offline vs Online Range Queries 🔄

This distinction is extremely important. 🧠

## 15.1 Online Queries

Queries arrive one at a time. 📩

The answer to one query may be needed before the next query arrives. ⏱️

The algorithm cannot assume it already knows all future queries. ⚠️

Examples:

- A live database dashboard. 📊
- Interactive applications. 🖥️
- Real-time monitoring. 📡

## 15.2 Offline Queries

All queries are known before processing begins. 📦

We may reorder them to improve efficiency. 🔄

Examples:

- Mo's Algorithm. 🐍
- Some coordinate-compression techniques. 🔢
- Parallel Binary Search. 🎯
- Offline DSU queries. 🌳

## 15.3 Comparison

| Online | Offline |
|---|---|
| Queries handled as they arrive | Queries known beforehand |
| Reordering usually unavailable | Reordering may be useful |
| Useful for interactive systems | Useful for batch processing |
| Dynamic structures are common | Sorting and batching techniques are common |

---

# 16. Parallel Binary Search — Solving Many Monotonic Queries Together 🔍

Parallel Binary Search is an offline technique used when many queries ask for the earliest or smallest parameter at which a monotonic condition becomes true. 🧠

Imagine a sequence of events:

```text
Time 1
Time 2
Time 3
Time 4
...
Time 100
```

For each query, you want to find the earliest time at which a certain condition becomes satisfied. ⏱️

Instead of independently binary-searching every query while rebuilding state repeatedly, group queries that currently test the same midpoint. 📦

## 16.1 Main Idea

1. Maintain a binary-search interval for every query. 🔍
2. Calculate each query's midpoint. 🎯
3. Group queries by midpoint. 📦
4. Process events or updates in order up to each midpoint. 🔄
5. Evaluate all queries assigned to that midpoint. 🧮
6. Narrow each query's search interval. 📉
7. Repeat until answers are determined. 🏁

## 16.2 When Is It Useful?

- Earliest event satisfying a condition. ⏱️
- Threshold queries. 📊
- Offline connectivity over increasing events. 🌐
- Time-dependent accumulation. 🔄

Parallel Binary Search is not the same as parallel computing. ⚠️

The name refers to coordinating many binary searches together. 🧠

---

# 17. Advanced Range Query Selection Guide 🧭

There is no single best data structure for every range-query problem. 🧠

Choose based on the operations and constraints. 🎯

| Problem Requirement | Suitable Structure |
|---|---|
| Static range sum | Prefix Sum |
| Point addition + range sum | Fenwick Tree |
| Point assignment + range sum | Fenwick Tree with suitable delta update, or Segment Tree |
| Range sum + point update | Fenwick Tree or Segment Tree |
| Range update + range sum | Lazy Segment Tree or suitable Fenwick variants |
| Range minimum, static | Sparse Table |
| Range minimum, dynamic | Segment Tree |
| Range GCD, static | Sparse Table |
| Range counting below threshold | Merge Sort Tree or Wavelet Tree |
| Kth smallest in static range | Persistent Segment Tree or Wavelet Tree |
| Historical versions | Persistent Segment Tree |
| Offline queries with reversible updates | Mo's Algorithm |
| Simple block-based range queries | Square Root Decomposition |
| Earliest monotonic event for many queries | Parallel Binary Search |

The choice depends on whether updates are point-based or range-based, whether the data is static, and what mathematical operation must be supported. 📌

---

# 18. Complexity Master Table 📊

| Data Structure / Technique | Build | Query | Update | Space |
|---|---:|---:|---:|---:|
| Brute Force | O(1) | O(N) | O(1) | O(N) |
| Prefix Sum | O(N) | O(1) | O(N) rebuild | O(N) |
| Square Root Decomposition | O(N) | O(√N) | O(1) point update | O(N) |
| Fenwick Tree | O(N log N) with repeated additions | O(log N) | O(log N) | O(N) |
| Segment Tree | O(N) | O(log N) | O(log N) | O(N) |
| Lazy Segment Tree | O(N) | O(log N) | O(log N) range update | O(N) |
| Sparse Table | O(N log N) | O(1) for supported idempotent queries | Not efficient | O(N log N) |
| Persistent Segment Tree | O(N) | O(log N) | O(log N) new version | O(N + U log N) |
| Merge Sort Tree | O(N log N) | O(log² N) threshold query | Usually static | O(N log N) |
| Wavelet Tree | Depends on representation | O(log σ) typical | Usually static | Depends on representation |
| Mo's Algorithm | Query ordering | O((N+Q)√N) typical | Not a general online update structure | O(N+Q) |

These are representative bounds for the implementations and common variants discussed above. 📌

---

# 19. Common Mistakes and Debugging 🐛

Advanced range-query implementations are sensitive to indexing and boundary conditions. ⚠️

## Mistake 1 — Mixing Zero-Based and One-Based Indexing

Fenwick Trees commonly use one-based indexing internally. 🔢

Segment Trees often use zero-based array ranges in user-facing APIs. 📍

Write down the indexing convention before implementing. 📝

## Mistake 2 — Forgetting Inclusive Endpoints

For:

\[
[L,R]
\]

the range length is:

\[
R-L+1
\]

Not:

\[
R-L
\]

## Mistake 3 — Using the Wrong Identity

For a minimum Segment Tree, returning zero for a non-overlapping interval is incorrect when values can be positive. ⚠️

Use an appropriate identity such as positive infinity. 📉

## Mistake 4 — Incorrect Lazy Propagation

When applying a lazy update to a node, update both:

- The node's stored summary. 📊
- Its pending lazy information. 🏷️

Otherwise, future queries can return incorrect answers. 🐛

## Mistake 5 — Assuming Sparse Table Supports Every Operation

The O(1) overlapping-interval query technique relies on idempotence. ⚠️

Ordinary addition is not idempotent. ➕

## Mistake 6 — Forgetting Coordinate Compression

Merge Sort Trees and Wavelet Trees may work better when values are compressed into ranks. 🔢

Coordinate compression preserves ordering but changes the numerical representation. 📌

## Mistake 7 — Ignoring Integer Overflow

Large range sums can exceed `int`. ⚠️

Use `long long` where required. 🛡️

## Mistake 8 — Assuming Every Query Is Valid

Check:

\[
0\leq L\leq R<N
\]

for zero-based inclusive array ranges. 📌

## Mistake 9 — Confusing Persistence with Lazy Propagation

Persistence preserves old versions. 🧬

Lazy propagation delays updates within one evolving structure. 🔄

They solve different problems. 🧠

---

# 20. Real-World Applications 🌍

Advanced range-query structures appear in many engineering domains. 💻

## 20.1 Database Systems

Databases maintain indexes to answer queries without scanning every record. 🗄️

B-Trees and B+ Trees are particularly important in database storage and indexing. 🌳

Segment Trees and Fenwick Trees are useful algorithmic models, though ordinary database engines do not necessarily use them as their primary index structures. 📌

## 20.2 Image Processing

Images are matrices of pixel values. 🖼️

Two-dimensional prefix sums can calculate rectangular sums efficiently. 📊

This is useful in some image statistics and filtering techniques. 🔍

## 20.3 Financial Data

A system may ask:

- Total transactions over a period. 💰
- Maximum price over an interval. 📈
- Minimum price over a period. 📉
- Number of records satisfying a threshold. 🔍

Range structures can support these calculations efficiently. ⚡

## 20.4 Operating Systems and Systems Software

Range-query ideas can help model:

- Memory-region summaries. 🧠
- Interval allocation. 📦
- Resource usage statistics. 📊
- Historical state analysis. 🧬

Actual memory managers and operating systems often use specialised structures tailored to their workloads. 🐧

## 20.5 Competitive Programming

Range-query techniques appear in:

- Array problems. 🔢
- Subarray problems. 📊
- Order statistics. 🏆
- Offline query problems. 📦
- Dynamic programming optimisations. 🧠
- Graph-related query processing. 🌐

---

# 21. AKTU Examination Preparation 🎓

Important theory questions:

1. Define range query and range update. 📝
2. Explain Square Root Decomposition. 📦
3. Explain Mo's Algorithm. 🐍
4. Explain Fenwick Tree with an example. ⚡
5. Explain Segment Tree construction. 🌳
6. Explain Segment Tree range query operations. 🔍
7. Explain Lazy Propagation. 🔄
8. Differentiate Fenwick Tree and Segment Tree. ⚖️
9. Explain Sparse Table. 📚
10. Explain Persistent Segment Tree. 🧬
11. Explain Merge Sort Tree. 🔍
12. Explain Wavelet Tree. 🌊
13. Differentiate online and offline queries. 🔄
14. Explain two-dimensional prefix sums. 📐
15. Explain the applications of range-query data structures. 🌍

## Important Comparison Questions

| Comparison | Main Difference |
|---|---|
| Prefix Sum vs Fenwick Tree | Static query preprocessing vs dynamic point updates |
| Fenwick Tree vs Segment Tree | Compact specialised structure vs flexible interval tree |
| Segment Tree vs Lazy Segment Tree | Point updates vs efficient range updates |
| Sparse Table vs Segment Tree | Static O(1) suitable queries vs dynamic O(log N) queries |
| Merge Sort Tree vs Wavelet Tree | Sorted vectors vs value-domain routing |
| Persistent vs Ordinary Segment Tree | Historical versions vs one evolving structure |
| Online vs Offline Queries | Immediate processing vs batch reordering |

---

# 22. GATE Preparation 🧠

Focus on the mathematical properties behind each data structure. 📐

Important topics:

- Associativity. 🧮
- Identity elements. 🔢
- Idempotent operations. 🔄
- Binary representation and lowbit. ⚡
- Segment Tree interval decomposition. 🌳
- Lazy propagation invariants. 🏷️
- Sparse Table recurrence. 📚
- Persistent path copying. 🧬
- Offline query ordering. 📦
- Coordinate compression. 🔢

## Mathematical Exercises

1. Derive the Fenwick Tree update indices. ⚡
2. Derive the Fenwick Tree prefix query indices. 🔍
3. Explain why Segment Tree height is O(log N). 🌳
4. Prove the Segment Tree range-query complexity. 📐
5. Derive the lazy range-add update formula. 🔄
6. Explain why Sparse Table supports O(1) RMQ. 📊
7. Explain why overlapping blocks work for minimum but not sum. 🧠
8. Derive the Persistent Segment Tree update complexity. 🧬
9. Analyse Mo's Algorithm movement complexity. 🐍
10. Explain why coordinate compression preserves relative order. 🔢

---

# 23. Industry and LeetCode Preparation 💼

Recommended problem families:

## Prefix Sum and Range Queries

- Range Sum Query. ➕
- Immutable Range Sum. 📊
- 2D Range Sum. 📐
- Prefix XOR. ⚡

## Fenwick Tree

- Dynamic Range Sum. 🔢
- Count Smaller Numbers After Self. 🔍
- Inversion Counting. 📈
- Frequency-Based Order Statistics. 🏆

## Segment Tree

- Range Minimum Query. 📉
- Dynamic Range Sum. ➕
- Maximum Subarray Queries. 📊
- Range GCD. 🔢
- Point Updates. 🔄

## Lazy Propagation

- Range Addition and Range Sum. 📈
- Range Assignment and Range Minimum. 📉
- Range Update and Range Maximum. 🏆

## Persistent Structures

- Kth Smallest in Range. 🏆
- Historical Frequency Queries. 🧬
- Versioned Array Queries. 📚

## Offline Techniques

- Mo's Algorithm. 🐍
- Distinct Values in Range. 🔍
- Parallel Binary Search. 🎯

---

# 24. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Range Query Fundamentals | 10 |
| Square Root Decomposition | 10 |
| Mo's Algorithm | 10 |
| Fenwick Tree | 15 |
| Segment Tree | 15 |
| Lazy Propagation | 12 |
| Sparse Table | 10 |
| Persistent Segment Tree | 12 |
| Merge Sort Tree | 8 |
| Wavelet Tree | 8 |
| Two-Dimensional Queries | 5 |
| Parallel Binary Search | 5 |
| **Total** | **120** |

These are practice targets, not a claim that every possible problem has been covered. 📌

---

# 25. Engineering Project — RangeCore 📊

## Project Name

**RangeCore — Advanced Range Query and Versioning Engine**

## Objective

Build a reusable C++20 library that implements several range-query structures and compares their performance. 🚀

## Component 1 — Block Engine

Implement:

- Square Root Decomposition. 📦
- Range Sum. ➕
- Point Updates. 🔄
- Block Size Experiments. 🧪

## Component 2 — Offline Query Engine

Implement:

- Query Storage. 📚
- Mo's Ordering. 🐍
- Frequency Tracking. 🔢
- Distinct Count Queries. 🔍
- Query Result Restoration. 📊

## Component 3 — Fenwick Engine

Implement:

- Point Addition. ➕
- Prefix Sum. 📈
- Range Sum. 📊
- Frequency Queries. 🔢
- Inversion Counting. 🔍

## Component 4 — Segment Tree Engine

Implement:

- Range Sum. ➕
- Range Minimum. 📉
- Range Maximum. 📈
- Point Assignment. 🔄
- Lazy Range Addition. 🏷️
- Range Query Validation. 🧪

## Component 5 — Persistent Engine

Implement:

- Initial Version. 🧬
- Path Copying. 🌳
- Historical Queries. 📚
- Kth Smallest Queries. 🏆
- Memory Tracking. 📦

## Component 6 — Static Range Engine

Implement:

- Sparse Table. 📚
- Merge Sort Tree. 🔍
- Wavelet Tree. 🌊
- Range Threshold Queries. 📊

## Project Evaluation

| Component | Weight |
|---|---:|
| Algorithm Correctness | 25% |
| Mathematical Understanding | 20% |
| Implementation Quality | 15% |
| Complexity Analysis | 15% |
| Testing and Benchmarking | 15% |
| Documentation | 10% |

---

# 26. Testing and Benchmarking Laboratory 🧪

Do not judge a data structure only by its theoretical complexity. 🧠

Measure its actual performance under different workloads. 📊

## Test Dataset Categories

| Dataset | Purpose |
|---|---|
| Small Array | Basic correctness |
| Large Random Array | General performance |
| Sorted Array | Structured input |
| Repeated Values | Frequency behaviour |
| Negative Values | Arithmetic correctness |
| All-Zero Array | Boundary testing |
| Large Values | Overflow testing |
| Single Element | Smallest valid case |

## Workload Categories

1. Query-heavy workload. 🔍
2. Update-heavy workload. 🔄
3. Mixed query/update workload. ⚖️
4. Short-range queries. 📍
5. Full-range queries. 🌍
6. Random intervals. 🎲

## Correctness Testing

Compare advanced structures against a brute-force implementation on small random inputs. 🧪

This is called differential testing. 🔍

For example:

```text
Generate random array
       |
       v
Generate random query
       |
       v
Run Brute Force
       |
       v
Run Segment Tree
       |
       v
Compare Results
       |
    +--+--+
    |     |
  Equal  Different
    |     |
    v     v
  Pass   Debug
```

This approach is extremely effective for finding subtle implementation bugs. 🐛

---

# 27. Thinking Skills Laboratory 🧠

## Challenge 1 — Choosing a Structure

You have a static array and 100,000 range-minimum queries. 🔍

Which structure is suitable? 🤔

**Answer:** Sparse Table. 📚

After O(N log N) preprocessing, each suitable RMQ can be answered in O(1). ⚡

## Challenge 2 — Dynamic Sum

You need point updates and range sums. 🔄

Which structures are suitable? 🤔

**Answer:** Fenwick Tree or Segment Tree. 🌳

A Fenwick Tree is usually simpler for this particular requirement. ⚡

## Challenge 3 — Range Updates

You need to add 10 to every element in a large interval and answer range sums. 📊

Which structure is suitable? 🤔

**Answer:** Lazy Segment Tree or a suitable Fenwick Tree variant. 🏷️

## Challenge 4 — Historical Versions

You must query the array as it existed before several previous updates. 🧬

Which structure is suitable? 🤔

**Answer:** Persistent Segment Tree. 🌳

## Challenge 5 — Offline Distinct Counts

All queries are known in advance, and you can add or remove one element while maintaining a distinct count. 🔍

Which technique is suitable? 🤔

**Answer:** Mo's Algorithm. 🐍

## Challenge 6 — Kth Smallest in a Static Range

Which advanced structures could solve this? 🏆

**Answer:** Persistent Segment Tree or Wavelet Tree. 🌊

## Challenge 7 — Why Does Sparse Table Overlap Work?

Why can two overlapping blocks answer a range minimum query? 🤔

**Answer:** Minimum is idempotent, meaning repeating an element does not change the result. 🧠

---

# 28. Mini Assessment 📝

### Q1

What is the usual block size in Square Root Decomposition? 📦

A. N  
B. log N  
C. √N  
D. N²  

### Q2

Which operation is used in a Fenwick Tree to isolate the lowest set bit? ⚡

A. `i | -i`  
B. `i & -i`  
C. `i ^ -i`  
D. `i + -i`  

### Q3

What is the typical query complexity of a Segment Tree? 🌳

A. O(1)  
B. O(log N)  
C. O(N)  
D. O(N²)  

### Q4

What does Lazy Propagation achieve? 🔄

A. Deletes tree nodes  
B. Delays and efficiently applies range updates  
C. Sorts the array  
D. Removes recursion  

### Q5

Which structure preserves earlier versions? 🧬

A. Ordinary Queue  
B. Persistent Segment Tree  
C. Stack  
D. Linear Search  

### Q6

Which structure supports O(1) static range-minimum queries after O(N log N) preprocessing? 📚

A. Sparse Table  
B. Ordinary Queue  
C. Hash Table  
D. Linked List  

### Q7

What does Mo's Algorithm primarily optimise? 🐍

A. Memory allocation  
B. Movement between offline range queries  
C. Tree balancing  
D. Graph connectivity  

### Q8

What is the typical range-threshold query complexity of a Merge Sort Tree? 🔍

A. O(1)  
B. O(log N)  
C. O(log² N)  
D. O(N²)  

### Q9

Which structure is especially useful for range order statistics? 🏆

A. Wavelet Tree  
B. Stack  
C. Ordinary Queue  
D. Linked List  

### Q10

Why is coordinate compression useful? 🔢

A. It preserves ordering while replacing values with compact ranks  
B. It always sorts queries by time  
C. It deletes duplicate array positions  
D. It converts every integer to zero  

## Answer Key

| Question | Answer |
|---|---|
| Q1 | C |
| Q2 | B |
| Q3 | B |
| Q4 | B |
| Q5 | B |
| Q6 | A |
| Q7 | B |
| Q8 | C |
| Q9 | A |
| Q10 | A |

---

# 29. Module 35 Completion Checklist ✅

## Fundamentals

- [ ] Understand range queries. 📊
- [ ] Understand range updates. 🔄
- [ ] Understand associativity. 🧮
- [ ] Understand identity elements. 🔢
- [ ] Understand idempotent operations. 🧠
- [ ] Understand offline and online queries. 📦

## Decomposition Techniques

- [ ] Implement Square Root Decomposition. 📦
- [ ] Understand block-size selection. 📐
- [ ] Implement Mo's Algorithm. 🐍
- [ ] Understand query reordering. 🔄
- [ ] Implement frequency-based queries. 🔍

## Dynamic Range Structures

- [ ] Implement Fenwick Tree. ⚡
- [ ] Implement Segment Tree. 🌳
- [ ] Implement Lazy Propagation. 🏷️
- [ ] Understand update/query invariants. 🧠

## Advanced Structures

- [ ] Implement Sparse Table. 📚
- [ ] Understand Persistent Segment Tree. 🧬
- [ ] Implement Merge Sort Tree. 🔍
- [ ] Understand Wavelet Tree. 🌊
- [ ] Understand range order statistics. 🏆
- [ ] Understand coordinate compression. 🔢

## Advanced Techniques

- [ ] Understand 2D range queries. 📐
- [ ] Understand Parallel Binary Search. 🎯
- [ ] Compare online and offline approaches. 🔄
- [ ] Analyse time and space complexity. 📊

## Engineering

- [ ] Complete RangeCore. 💻
- [ ] Perform differential testing. 🧪
- [ ] Benchmark multiple structures. 📈
- [ ] Test boundary conditions. 🛡️
- [ ] Document implementation trade-offs. 📝

---

# 30. Final Mental Model — The Range Query Universe 🧠

```text
                 ADVANCED RANGE QUERIES
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
       STATIC           DYNAMIC          OFFLINE
          |               |               |
          v               v               v
     Prefix Sum       Fenwick Tree      Mo's Algorithm
     Sparse Table     Segment Tree      Parallel BS
                      Lazy Segment
                          |
                          v
                    ADVANCED STRUCTURES
                          |
             +------------+------------+
             |            |            |
             v            v            v
         Persistent    Merge Sort    Wavelet
         Segment Tree    Tree         Tree
             |            |            |
             v            v            v
         Historical    Threshold    Order Statistics
         Versions       Queries       Queries
```

## The Core Mental Models ❤️

| Structure | Remember It As |
|---|---|
| Prefix Sum | Store cumulative information |
| Square Root Decomposition | Divide data into manageable blocks |
| Mo's Algorithm | Reorder queries to reduce movement |
| Fenwick Tree | Use binary index structure for prefix aggregation |
| Segment Tree | Store summaries of hierarchical intervals |
| Lazy Propagation | Delay range updates until needed |
| Persistent Segment Tree | Preserve historical versions |
| Sparse Table | Precompute power-of-two intervals |
| Merge Sort Tree | Store sorted values in interval nodes |
| Wavelet Tree | Organise values recursively for range statistics |
| Parallel Binary Search | Coordinate many monotonic binary searches |

The biggest lesson is this: **A range-query data structure is not merely a faster array; it is a carefully designed way of storing information so that the operations you care about can be performed without repeatedly examining the entire dataset.** 🧠

---

# Module 35 — Advanced Range Query Structures 📊

**Stage:** VII — Advanced Concepts  
**Track:** Advanced Algorithmic Concepts  
**Priority:** High 🔴  
**Previous Module:** Module 34 — Advanced Graph Algorithms 🕸️  
**Next Module:** Module 36 — Advanced String Algorithms 🔤

> **Your next engineering challenge:** Build a system that can answer thousands of range questions, process updates, preserve historical states and select the right data structure for each workload. 🚀
