# Module 40 — Advanced Data Structures, Persistent Structures & Computational Optimisation 🧠

> **Building data structures that remember history, adapt to operations, answer complex queries and optimise computational performance.** 🚀

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 40 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Arrays, Trees, BST, Heaps, Hashing, Segment Trees, Fenwick Trees, Graphs, Recursion, Complexity Analysis |
| Main Focus | Persistent Data Structures, Treaps, Splay Trees, Rollback DSU, Wavelet Trees, Advanced Range Queries, Memory Optimisation and Computational Techniques |

---

# 0. Welcome to the Advanced Data Structure Laboratory 🧪

Imagine you have a notebook. 📓

You write something on page one, change it on page two, and update it again on page three. ✍️

Now imagine somebody asks:

- What did the notebook contain before the first modification? 🤔
- What was written after the second modification? 🔍
- Can you compare two previous versions? ⚖️
- Can you return to an older version without destroying the newer one? 🔄

Ordinary mutable data structures generally maintain their current state. 📌

Persistent data structures take a different approach by preserving access to previous versions after updates. 🧠

This is one of the central ideas of this module. 🚀

## 0.1 What Are Advanced Data Structures?

Advanced data structures are specialised ways of organising information to support operations that would otherwise be expensive. ⚡

Consider an ordinary array:

```text
Index:   0   1   2   3   4

Array:  10  20  30  40  50
```

Finding an element by index is easy. 🎯

But consider these questions:

- How many values are smaller than 30? 🔍
- What is the 4th smallest element? 📊
- How many values lie between 20 and 40? 📏
- What did the array look like before its last update? ⏳
- Can we compare two historical versions efficiently? ⚖️

Ordinary arrays do not efficiently answer every such question. ⚠️

Advanced data structures are designed to handle specialised operations efficiently. 🧠

## 0.2 The Advanced Data Structure Universe 🌌

```text
             ADVANCED DATA STRUCTURES
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
   PERSISTENT         SELF-ADJUSTING    ADVANCED QUERY
   STRUCTURES         STRUCTURES       STRUCTURES
       |                |                |
       v                v                v
 Persistent          Splay Tree       Wavelet Tree
 Segment Tree        Treap            Merge Sort Tree
 Persistent Trie     Implicit Treap   Persistent Queries
       |                |                |
       +----------------+----------------+
                        |
                        v
                ADVANCED TECHNIQUES
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       ROLLBACK      MEMORY        OPTIMISATION
         DSU        MANAGEMENT       METHODS
          |             |             |
          +-------------+-------------+
                        |
                        v
                SYSTEMS ENGINEERING
```

## 0.3 What Will You Learn? 🎯

By the end of this module, you should understand:

1. How data structures preserve historical versions. ⏳
2. How persistent segment trees work. 🌳
3. How Treaps combine trees and randomness. 🎲
4. How Splay Trees reorganise themselves. 🔄
5. How Rollback DSU reverses operations. ↩️
6. How Wavelet Trees answer advanced range queries. 📊
7. How memory sharing reduces duplication. 💾
8. How advanced structures support real systems. 🖥️
9. How to select a data structure based on constraints. 🧠
10. How to implement and test these structures using C++20. 💻

---

# 1. Mutable vs Immutable vs Persistent Data Structures 🔄

Before understanding persistence, we need three important terms. 🧠

## 1.1 Mutable Data Structures

Mutable means that an existing data structure can be modified directly. ✏️

Example:

```cpp
#include <iostream>
#include <vector>

using namespace std;

int main() {
    vector<int> arr = {10, 20, 30};

    arr[1] = 99;

    for (int x : arr) {
        cout << x << " ";
    }
}
```

Output:

```text
10 99 30
```

The original value 20 has been replaced. 🔄

The previous state is not automatically preserved. 📌

Visualisation:

```text
BEFORE                 AFTER

10                     10
20       UPDATE        99
30                     30

Original state         Modified state
```

## 1.2 Immutable Data Structures

Immutable means that an existing object is not modified after creation. 🔒

Instead, an operation produces a new object or value. 🆕

Conceptual example:

```text
Version A:

[10, 20, 30]

          |
          | Change 20 to 99
          v

Version B:

[10, 99, 30]
```

Version A remains unchanged. 🛡️

Version B represents the updated state. 🎯

## 1.3 Persistent Data Structures

A persistent data structure preserves access to previous versions after updates. ⏳

It can create new versions without destroying the old ones. 🧠

Example:

```text
             VERSION 0
           [10, 20, 30]
                 |
                 | Update index 1
                 v
             VERSION 1
           [10, 99, 30]
                 |
                 | Update index 2
                 v
             VERSION 2
           [10, 99, 50]
```

All three versions remain accessible. 🎉

## 1.4 Important Distinction

| Type | Can Modify Existing State? | Preserves Previous Versions? |
|---|---|---|
| Mutable | Yes | Not automatically |
| Immutable | No | Existing object remains unchanged |
| Persistent | Usually creates a new version | Yes |

A persistent structure may use immutability internally, but persistence is specifically about retaining access to previous versions. 📌

## 1.5 Why Is Persistence Useful? 🌍

Consider:

- Undo and redo systems. ↩️
- Version-control systems. 🌿
- Historical database queries. 🗄️
- Time-travel debugging. 🕰️
- Snapshot-based applications. 📸
- Functional programming. 💻

**Mental model:** A mutable structure edits the same notebook, while a persistent structure keeps a history of notebooks. 📚

---

# 2. Structural Sharing — The Secret Behind Persistence 🧩

Now comes a very interesting problem. 🤯

Suppose an array contains one million elements. 📊

You want to create a new version after changing just one element. ✏️

Should you copy all one million elements? 🤔

That would waste memory. 💀

Persistent structures often solve this using structural sharing. 🧠

## 2.1 What Is Structural Sharing?

Structural sharing means that multiple versions reuse unchanged parts of the same underlying structure. 🔗

Only the parts affected by an update need to be recreated. 🆕

## 2.2 Visual Example Using a Binary Tree

Suppose our structure looks like this:

```text
                 ROOT
                /    \
               A      B
              / \    / \
             C   D  E   F
```

Now we want to update node E. ✏️

Instead of copying the entire tree, we create new nodes only along the path from the root to E. 🌳

Conceptually:

```text
OLD VERSION                  NEW VERSION

     ROOT                       ROOT'
    /    \                     /     \
   A      B                   A       B'
  / \    / \                 / \     /  \
 C   D  E   F               C   D   E'   F
```

Notice:

- Unchanged subtree A is shared. 🔗
- Unchanged nodes C, D and F are shared. 🔗
- The path to the changed node is recreated. 🆕
- The old root remains available. 🛡️

## 2.3 Path Copying

Path copying is a common technique for implementing persistent trees. 🌳

If the tree height is:

\[
h
\]

then an update usually creates:

\[
O(h)
\]

new nodes. 📊

For a balanced tree:

\[
h=O(\log n)
\]

Therefore:

\[
\boxed{\text{New Nodes Per Update}=O(\log n)}
\]

This is much more efficient than copying an entire structure containing \(n\) elements. 🚀

## 2.4 When Is Structural Sharing Useful?

Structural sharing is useful when:

- Updates affect a small portion of a structure. ✏️
- Many historical versions must remain available. ⏳
- Copying the entire structure is expensive. 💾
- Immutable snapshots are required. 📸

**Mental model:** Instead of photocopying an entire textbook for one corrected sentence, you replace only the affected pages while reusing everything else. 📚

---

# 3. Persistent Segment Trees 🌳

This is one of the most important structures in this module. 🚀

Before understanding persistence, remember what a Segment Tree does. 🧠

A Segment Tree divides an array into smaller ranges and stores information about those ranges. 📊

It can answer range queries and perform updates efficiently. ⚡

## 3.1 Ordinary Segment Tree Refresher

Consider:

```text
Array:

[2, 4, 6, 8]
```

We want range sums. ➕

The Segment Tree stores:

```text
                  20
                /    \
               6      14
              / \    /  \
             2   4  6    8
```

Root:

\[
2+4+6+8=20
\]

Left subtree:

\[
2+4=6
\]

Right subtree:

\[
6+8=14
\]

## 3.2 What Happens During an Update?

Suppose index 2 changes from 6 to 10. ✏️

New array:

```text
[2, 4, 10, 8]
```

New total:

\[
2+4+10+8=24
\]

An ordinary Segment Tree updates the affected nodes in place. 🔄

But a persistent Segment Tree creates a new version. 🆕

## 3.3 Persistent Version Visualisation

```text
              VERSION 0

                  20
                /    \
               6      14
              / \    /  \
             2   4  6    8


              VERSION 1

                  24
                /    \
               6      18
              / \    /  \
             2   4  10   8
```

The unchanged nodes can be shared. 🔗

The affected path is copied. 🧠

Both roots remain available. ⏳

## 3.4 Operations

A persistent Segment Tree commonly supports:

| Operation | Meaning |
|---|---|
| Build | Create the first version |
| Update | Create a new version |
| Query | Read information from a selected version |
| Compare | Compare two versions through their stored structures |

## 3.5 Complexity

For a balanced Segment Tree:

| Operation | Complexity |
|---|---:|
| Build | O(n) |
| Point Update | O(log n) |
| Range Query | O(log n) |
| New Nodes Per Update | O(log n) |
| Historical Version Access | O(1) to obtain the root reference |

The total memory for \(q\) point updates is typically:

\[
\boxed{O(n+q\log n)}
\]

This assumes each update creates only the nodes on one root-to-leaf path. 📌

## 3.6 C++20 Implementation

The following implementation supports persistent point updates and range-sum queries. 💻

```cpp
#include <iostream>
#include <vector>
#include <stdexcept>
#include <algorithm>

using namespace std;

class PersistentSegmentTree {
private:
    struct Node {
        long long sum;
        int left;
        int right;
    };

    vector<Node> tree;

    int build(
        const vector<int>& arr,
        int l,
        int r
    ) {
        int id = static_cast<int>(tree.size());

        tree.push_back({0, -1, -1});

        if (l == r) {
            tree[id].sum = arr[l];
            return id;
        }

        int mid = l + (r - l) / 2;

        int leftChild = build(arr, l, mid);
        int rightChild = build(arr, mid + 1, r);

        tree[id].left = leftChild;
        tree[id].right = rightChild;

        tree[id].sum =
            tree[leftChild].sum +
            tree[rightChild].sum;

        return id;
    }

    int update(
        int oldNode,
        int l,
        int r,
        int index,
        int value
    ) {
        int newNode = static_cast<int>(tree.size());

        tree.push_back(tree[oldNode]);

        if (l == r) {
            tree[newNode].sum = value;
            return newNode;
        }

        int mid = l + (r - l) / 2;

        if (index <= mid) {
            int newLeft = update(
                tree[oldNode].left,
                l,
                mid,
                index,
                value
            );

            tree[newNode].left = newLeft;
        } else {
            int newRight = update(
                tree[oldNode].right,
                mid + 1,
                r,
                index,
                value
            );

            tree[newNode].right = newRight;
        }

        int leftChild = tree[newNode].left;
        int rightChild = tree[newNode].right;

        tree[newNode].sum =
            tree[leftChild].sum +
            tree[rightChild].sum;

        return newNode;
    }

    long long query(
        int node,
        int l,
        int r,
        int ql,
        int qr
    ) const {
        if (qr < l || r < ql) {
            return 0;
        }

        if (ql <= l && r <= qr) {
            return tree[node].sum;
        }

        int mid = l + (r - l) / 2;

        return query(
                   tree[node].left,
                   l,
                   mid,
                   ql,
                   qr
               ) +
               query(
                   tree[node].right,
                   mid + 1,
                   r,
                   ql,
                   qr
               );
    }

    int n;

public:
    explicit PersistentSegmentTree(
        const vector<int>& arr
    ) : n(static_cast<int>(arr.size())) {

        if (n == 0) {
            throw invalid_argument(
                "Array cannot be empty"
            );
        }

        tree.reserve(2 * n + 100);

        build(arr, 0, n - 1);
    }

    int initialVersion() const {
        return 0;
    }

    int updateVersion(
        int oldRoot,
        int index,
        int value
    ) {
        if (oldRoot < 0 ||
            oldRoot >= static_cast<int>(tree.size())) {
            throw out_of_range("Invalid root");
        }

        if (index < 0 || index >= n) {
            throw out_of_range("Invalid index");
        }

        return update(
            oldRoot,
            0,
            n - 1,
            index,
            value
        );
    }

    long long rangeSum(
        int root,
        int left,
        int right
    ) const {
        if (root < 0 ||
            root >= static_cast<int>(tree.size())) {
            throw out_of_range("Invalid root");
        }

        if (left < 0 ||
            right >= n ||
            left > right) {
            throw out_of_range("Invalid range");
        }

        return query(
            root,
            0,
            n - 1,
            left,
            right
        );
    }
};

int main() {
    vector<int> arr = {2, 4, 6, 8};

    PersistentSegmentTree pst(arr);

    int version0 = pst.initialVersion();

    int version1 = pst.updateVersion(
        version0,
        2,
        10
    );

    cout << pst.rangeSum(
        version0,
        0,
        3
    ) << '\n';

    cout << pst.rangeSum(
        version1,
        0,
        3
    ) << '\n';
}
```

Output:

```text
20
24
```

## 3.7 Understanding the Code

The most important part is:

```cpp
tree.push_back(tree[oldNode]);
```

This copies the old node into a new node. 🆕

Then only the affected child is replaced. 🔄

The other child remains shared. 🔗

The old node is never modified. 🛡️

The returned root identifies the new version. 🌳

## 3.8 Applications

- Historical range queries. ⏳
- Versioned databases. 🗄️
- Competitive programming. 🏆
- Time-travel data structures. 🕰️
- Snapshot-based systems. 📸

---

# 4. Persistent Frequency Segment Tree 📊

Now let's learn a powerful application of persistent Segment Trees. 🚀

Imagine an array:

```text
[5, 1, 4, 2, 3]
```

You want to answer:

**What is the Kth smallest element in a particular subarray?** 🤔

For example:

```text
Subarray = [1, 4, 2, 3]

Sorted = [1, 2, 3, 4]
```

The second smallest element is:

\[
\boxed{2}
\]

Sorting every subarray separately would be expensive. ⚠️

Persistent frequency Segment Trees provide a more efficient approach. 🧠

## 4.1 Coordinate Compression

First, transform values into ranks. 📊

Original values:

```text
[5, 1, 4, 2, 3]
```

Sorted unique values:

```text
[1, 2, 3, 4, 5]
```

Compressed ranks:

| Value | Rank |
|---|---:|
| 1 | 0 |
| 2 | 1 |
| 3 | 2 |
| 4 | 3 |
| 5 | 4 |

Now our frequency Segment Tree operates over ranks rather than large original values. 🎯

## 4.2 Prefix Versions

Create one version for each array prefix. 🧠

```text
Version 0: No elements

Version 1: [5]

Version 2: [5, 1]

Version 3: [5, 1, 4]

Version 4: [5, 1, 4, 2]

Version 5: [5, 1, 4, 2, 3]
```

Each version stores the frequency distribution of its prefix. 📊

## 4.3 Extracting a Subarray

Suppose we need the frequency distribution of:

\[
A[l...r]
\]

We can subtract the frequency counts in two prefix versions:

\[
\boxed{
Frequency(l,r)=Version_r-Version_{l-1}
}
\]

This is the key trick. 🔥

## 4.4 Finding the Kth Smallest Element

At every Segment Tree node:

1. Count how many elements belong to the left value range. 🔍
2. If \(k\) is no greater than that count, go left. ⬅️
3. Otherwise, subtract that count from \(k\) and go right. ➡️
4. Continue until reaching one compressed value. 🎯

Complexity:

\[
\boxed{O(\log n)}
\]

per Kth-order-statistic query after preprocessing, assuming the persistent prefix structures have been built. 📊

## 4.5 Why Is This Powerful?

It allows us to answer historical frequency and order-statistic questions without sorting each queried subarray. 🚀

Applications:

- Kth smallest in a subarray. 📊
- Frequency queries. 🔍
- Range order statistics. 🎯
- Historical data analysis. ⏳

---

# 5. Treap — A Tree That Uses Randomness 🎲🌳

Now meet a fascinating data structure. 😭

A Treap combines two familiar structures:

- Binary Search Tree. 🌳
- Heap. 🏔️

Its name comes from:

\[
\boxed{\text{Tree}+\text{Heap}=\text{Treap}}
\]

## 5.1 Why Combine Them?

A Binary Search Tree maintains ordering by key. 📚

A Heap maintains ordering by priority. 🏔️

A Treap maintains both properties. 🧠

Every node contains:

```text
Node:

+-----------+
| Key       |
| Priority  |
+-----------+
```

## 5.2 Two Important Properties

### Property 1 — BST Property

For every node:

- Keys in the left subtree are smaller. ⬅️
- Keys in the right subtree are larger. ➡️

### Property 2 — Heap Property

Priorities follow either a min-heap or max-heap rule. 🏔️

We will use a max-heap priority convention:

\[
priority(parent)\ge priority(child)
\]

## 5.3 Visualisation

```text
              (50, 90)
              /      \
         (20, 70)   (80, 60)
          /   \          \
      (10,30) (40,50)   (90,20)
```

The first number is the key. 🔢

The second number is the priority. 🎲

Keys follow BST ordering. 📚

Priorities follow heap ordering. 🏔️

## 5.4 How Does Randomness Help?

A Treap assigns random priorities to keys. 🎲

Under suitable independent random priorities, the resulting tree has expected logarithmic height. 📊

This provides expected efficient operations without requiring deterministic AVL-style balancing. 🧠

## 5.5 Treap Operations

| Operation | Expected Complexity |
|---|---:|
| Search | O(log n) |
| Insert | O(log n) |
| Delete | O(log n) |
| Split | O(log n) |
| Merge | O(log n) |

These are expected bounds under the random-priority model. 📌

## 5.6 Rotations

Treaps use rotations to restore heap priority ordering after insertion. 🔄

Right rotation:

```text
          Y                  X
         / \                / \
        X   C     --->     A   Y
       / \                    / \
      A   B                  B   C
```

Left rotation:

```text
        X                      Y
       / \                    / \
      A   Y       --->       X   C
         / \                / \
        B   C              A   B
```

BST key ordering remains valid after rotations. 🛡️

## 5.7 C++20 Treap Implementation

```cpp
#include <iostream>
#include <random>
#include <memory>
#include <utility>

using namespace std;

class Treap {
private:
    struct Node {
        int key;
        unsigned priority;

        unique_ptr<Node> left;
        unique_ptr<Node> right;

        Node(int k, unsigned p)
            : key(k), priority(p) {}
    };

    unique_ptr<Node> root;

    mt19937 rng{random_device{}()};

    void rotateRight(unique_ptr<Node>& node) {
        auto x = move(node->left);

        node->left = move(x->right);

        x->right = move(node);

        node = move(x);
    }

    void rotateLeft(unique_ptr<Node>& node) {
        auto y = move(node->right);

        node->right = move(y->left);

        y->left = move(node);

        node = move(y);
    }

    void insert(
        unique_ptr<Node>& node,
        int key,
        unsigned priority
    ) {
        if (!node) {
            node = make_unique<Node>(
                key,
                priority
            );

            return;
        }

        if (key == node->key) {
            return;
        }

        if (key < node->key) {
            insert(node->left, key, priority);

            if (node->left &&
                node->left->priority > node->priority) {
                rotateRight(node);
            }
        } else {
            insert(node->right, key, priority);

            if (node->right &&
                node->right->priority > node->priority) {
                rotateLeft(node);
            }
        }
    }

    bool search(
        const unique_ptr<Node>& node,
        int key
    ) const {
        if (!node) {
            return false;
        }

        if (key == node->key) {
            return true;
        }

        if (key < node->key) {
            return search(node->left, key);
        }

        return search(node->right, key);
    }

    void inorder(const unique_ptr<Node>& node) const {
        if (!node) {
            return;
        }

        inorder(node->left);

        cout << node->key << " ";

        inorder(node->right);
    }

public:
    void insert(int key) {
        uniform_int_distribution<unsigned> dist;

        insert(root, key, dist(rng));
    }

    bool search(int key) const {
        return search(root, key);
    }

    void printSorted() const {
        inorder(root);
        cout << '\n';
    }
};

int main() {
    Treap tree;

    tree.insert(50);
    tree.insert(20);
    tree.insert(80);
    tree.insert(10);
    tree.insert(40);

    tree.printSorted();

    cout << boolalpha << tree.search(40);
}
```

Output:

```text
10 20 40 50 80
true
```

## 5.8 Important Implementation Notes

This implementation uses `unique_ptr` for ownership. 🛡️

Duplicate keys are ignored. 📌

Random priorities make the expected balance probabilistic rather than guaranteed. 🎲

The recursive implementation can still become deep in an unusually unbalanced tree. ⚠️

A production implementation should also define explicit deletion, split and merge operations. 🛠️

## 5.9 Applications

- Ordered sets. 📚
- Dynamic sequence processing. 📊
- Competitive programming. 🏆
- Split and merge operations. 🔄
- Implicit sequence structures. 📦

---

# 6. Implicit Treap — When Position Becomes the Key 📍

An ordinary Treap stores explicit keys. 🔢

An Implicit Treap uses the position of an element as its logical key. 📍

Imagine a sequence:

```text
[A, B, C, D, E]
```

The positions are:

```text
 0  1  2  3  4
```

But the data structure does not need to store these positions as ordinary search keys. 🧠

Instead, subtree sizes help calculate the position of each node. 🌳

## 6.1 Why Is This Useful?

An Implicit Treap can support:

- Insert at a position. ➕
- Delete a position. ❌
- Reverse a range. 🔄
- Move a sequence segment. 📦
- Query a sequence range. 🔍

## 6.2 Subtree Size

For every node:

\[
\boxed{
size(v)=1+size(left)+size(right)
}
\]

This information tells us how many elements appear in each subtree. 📊

## 6.3 Split

Split a sequence into two parts. ✂️

Example:

```text
Original:

[A, B, C, D, E]

Split after 3 elements:

[A, B, C]     [D, E]
```

## 6.4 Merge

Combine two ordered sequence trees. 🔗

```text
[A, B, C] + [D, E]

       |

       v

[A, B, C, D, E]
```

## 6.5 Lazy Reversal

A lazy reversal flag can indicate that a subtree should be interpreted in reverse order. 🔄

Instead of immediately reversing every element, the structure postpones the work until the subtree is accessed. 🧠

This is a form of lazy propagation. ⚡

## 6.6 Complexity

With expected balanced height:

| Operation | Expected Complexity |
|---|---:|
| Split | O(log n) |
| Merge | O(log n) |
| Insert at Position | O(log n) |
| Delete at Position | O(log n) |
| Reverse a Range | O(log n) |

These bounds depend on expected Treap balance and correct lazy-tag handling. 📌

## 6.7 Applications

- Text editors. 📝
- Sequence manipulation. 📚
- Competitive programming. 🏆
- Dynamic arrays with range operations. 📊

---

# 7. Splay Trees — A Tree That Moves Frequently Used Data Closer 🔄

Imagine a library. 📚

You repeatedly borrow the same book. ❤️

Wouldn't it be useful if that book became easier to reach? 🤔

A Splay Tree follows a similar idea. 🧠

Frequently accessed nodes are moved toward the root through rotations. 🌳

## 7.1 What Is a Splay Tree?

A Splay Tree is a self-adjusting Binary Search Tree. 🔄

Whenever a node is accessed, it is moved toward the root using rotations. 🚀

This process is called splaying. 📌

## 7.2 Why Splaying?

Suppose a node is accessed repeatedly:

```text
Before:

          50
         /
        30
       /
      20
     /
    10
```

After splaying node 10:

```text
       10
         \
          20
            \
             30
               \
                50
```

The accessed node becomes the root. 🎯

The actual resulting shape depends on the sequence of rotations. 📌

## 7.3 Three Main Rotation Cases

### Case 1 — Zig

The node's parent is the root. 🌳

One rotation is performed. 🔄

```text
      P             X
     /      --->     \
    X                 P
```

### Case 2 — Zig-Zig

The node and parent are both left children or both right children. 🔄

Two rotations occur in the same direction. 📌

```text
       G              X
      /                \
     P       --->       P
    /                    \
   X                      G
```

### Case 3 — Zig-Zag

The node and parent are on opposite sides. 🔄

Two rotations occur in opposite directions. 📌

```text
       G              X
      /              / \
     P      --->     P   G
      \
       X
```

## 7.4 Complexity

A Splay Tree does not guarantee logarithmic time for every individual operation. ⚠️

However, its amortised operation complexity is:

\[
\boxed{O(\log n)}
\]

A single operation can take:

\[
O(n)
\]

in the worst case. 📌

The amortised guarantee applies over a sequence of operations. 🧠

## 7.5 Why Is It Useful?

- Frequently accessed data. 🔍
- Adaptive search structures. 🧠
- Locality of reference. 📍
- Dynamic ordered sets. 📚

---

# 8. Rollback DSU — Undoing Connectivity Operations ↩️

You already studied Disjoint Set Union in the earlier DSA curriculum. 🧠

A normal DSU supports:

- Find. 🔍
- Union. 🔗
- Connected-component queries. 🌐

But what if we want to undo an earlier union? 🤔

Ordinary DSU does not naturally support this. ⚠️

Rollback DSU introduces the ability to restore previous states. ↩️

## 8.1 Normal DSU Refresher

Suppose:

```text
1     2     3     4
```

Initially, every element belongs to its own component. 📦

After:

```text
Union(1, 2)
```

We get:

```text
1 ---- 2       3       4
```

After:

```text
Union(3, 4)
```

We get:

```text
1 ---- 2       3 ---- 4
```

## 8.2 The Rollback Problem

Now suppose we want to undo:

```text
Union(1, 2)
```

We need to restore the previous DSU state. 🔄

Rollback DSU records enough information to reverse changes. 📚

## 8.3 Change History

Whenever a union changes the structure, record:

- Which root was attached. 🌳
- Which root received it. 🌳
- Previous component size or rank. 📏

Then a rollback operation restores those values. ↩️

## 8.4 Important Path Compression Warning

Ordinary DSU often uses path compression. ⚡

However, path compression changes many parent pointers during a find operation. 🔄

Those changes complicate rollback. ⚠️

A common rollback DSU implementation uses:

- Union by size. 📦
- No path compression. 🚫
- Explicit history stack. 📚

Its find operation takes:

\[
O(\log n)
\]

because union by size keeps the tree height logarithmic. 📊

## 8.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <numeric>
#include <stdexcept>

using namespace std;

class RollbackDSU {
private:
    vector<int> parent;
    vector<int> size;

    struct Change {
        int child;
        int root;
        int oldRootSize;
    };

    vector<Change> history;

public:
    explicit RollbackDSU(int n)
        : parent(n), size(n, 1) {

        iota(parent.begin(), parent.end(), 0);
    }

    int find(int x) const {
        while (parent[x] != x) {
            x = parent[x];
        }

        return x;
    }

    bool unite(int a, int b) {
        a = find(a);
        b = find(b);

        if (a == b) {
            history.push_back({-1, -1, -1});
            return false;
        }

        if (size[a] < size[b]) {
            swap(a, b);
        }

        history.push_back({
            b,
            a,
            size[a]
        });

        parent[b] = a;
        size[a] += size[b];

        return true;
    }

    int snapshot() const {
        return static_cast<int>(history.size());
    }

    void rollback(int snapshotSize) {
        if (snapshotSize < 0 ||
            snapshotSize > static_cast<int>(history.size())) {
            throw out_of_range("Invalid snapshot");
        }

        while (static_cast<int>(history.size()) >
               snapshotSize) {

            Change change = history.back();
            history.pop_back();

            if (change.child == -1) {
                continue;
            }

            parent[change.child] = change.child;

            size[change.root] = change.oldRootSize;
        }
    }

    bool connected(int a, int b) const {
        return find(a) == find(b);
    }
};

int main() {
    RollbackDSU dsu(5);

    int initial = dsu.snapshot();

    dsu.unite(0, 1);
    dsu.unite(1, 2);

    cout << boolalpha
         << dsu.connected(0, 2)
         << '\n';

    dsu.rollback(initial);

    cout << dsu.connected(0, 2);
}
```

Output:

```text
true
false
```

## 8.6 Complexity

| Operation | Complexity |
|---|---:|
| Find | O(log n) |
| Union | O(log n) |
| Snapshot | O(1) |
| Rollback One Change | O(1) |
| Rollback k Changes | O(k) |

The logarithmic find/union bounds follow from union by size without path compression. 📌

## 8.7 Applications

- Offline dynamic connectivity. 🌐
- Backtracking algorithms. ↩️
- Divide-and-conquer over time. ⏳
- Competitive programming. 🏆

---

# 9. Offline Dynamic Connectivity — Solving Connectivity Over Time ⏳

Imagine a network with computers connected by cables. 🖥️

Connections are added and removed over time. 🔌

We receive questions such as:

- Are computer A and B connected at time 1? 🤔
- Are they connected after a cable is removed? 🔍
- Are they connected after another cable is added? 🔄

A normal DSU handles additions efficiently but does not support arbitrary deletions. ⚠️

Rollback DSU can help solve certain offline dynamic-connectivity problems. 🧠

## 9.1 What Does Offline Mean?

Offline means that all queries are known before processing begins. 📋

We can reorganise the work to solve the entire query set efficiently. 🧠

## 9.2 Segment Tree Over Time

Suppose an edge exists during a time interval:

\[
[l,r]
\]

We can store that edge in the nodes of a Segment Tree covering that interval. 🌳

Then traverse the Segment Tree:

1. Save a DSU snapshot. 📸
2. Apply the edges associated with the current node. 🔗
3. Answer queries at leaf time positions. 🔍
4. Roll back changes when leaving the node. ↩️

## 9.3 Visualisation

```text
          TIME SEGMENT TREE

                 [0,7]
                /     \
             [0,3]   [4,7]
             /  \     /  \
           [0,1][2,3][4,5][6,7]

          Apply active edges
          Save snapshot
          Process children
          Roll back
```

## 9.4 Complexity

With a Segment Tree over \(Q\) time positions, each edge interval is stored in:

\[
O(\log Q)
\]

nodes. 📊

The total work depends on the number of edge intervals and connectivity queries. 📌

A common bound is approximately:

\[
O((K\log Q+Q)\log V)
\]

where:

- \(K\) is the number of edge-active intervals. 🔢
- \(Q\) is the number of time positions or operations. ⏳
- \(V\) is the number of graph vertices. 🌐

This assumes rollback DSU operations use union by size without path compression. 📌

---

# 10. Wavelet Trees — Answering Range Questions About Values 📊

Imagine a large array:

```text
[5, 1, 4, 2, 3, 5, 2]
```

You receive queries:

- What is the Kth smallest value in a range? 🔍
- How many values are smaller than X? 📊
- How many values lie between L and R? 📏

Wavelet Trees are designed for this family of problems. 🧠

## 10.1 What Is a Wavelet Tree?

A Wavelet Tree recursively partitions values into ranges. 🌳

It stores information about how elements are distributed between those ranges. 📊

It is not simply a tree containing the original values. 📌

## 10.2 Example

Suppose the value domain is:

\[
[1,8]
\]

Split it into:

```text
          [1,8]
          /   \
       [1,4] [5,8]
```

Then split again:

```text
             [1,8]
            /     \
         [1,4]    [5,8]
         /  \      /  \
       [1,2][3,4][5,6][7,8]
```

Each level records how elements move into the left or right value range. 🧠

## 10.3 Kth Smallest Query

Suppose we need the Kth smallest value in a range. 🎯

At each level:

1. Count how many queried elements go left. 🔍
2. If K is within that count, continue left. ⬅️
3. Otherwise, subtract the left count and continue right. ➡️
4. Repeat until one value remains. 🎯

## 10.4 Complexity

For a value domain of size \(\sigma\):

\[
\boxed{O(\log \sigma)}
\]

is the typical query time for a Wavelet Tree supporting Kth-order statistics. 📊

Storage is typically:

\[
O(n\log \sigma)
\]

bits or machine-word units depending on representation and implementation. 📌

## 10.5 Applications

- Range Kth smallest. 📊
- Range frequency queries. 🔍
- Rank and select queries. 🎯
- Compressed data structures. 💾

---

# 11. Merge Sort Tree — Combining Sorting and Segment Trees 🌳

A Merge Sort Tree is a Segment Tree in which each node stores a sorted collection of values from its corresponding array interval. 📚

Imagine:

```text
Array:

[5, 1, 4, 2]
```

Its Segment Tree nodes may store:

```text
                  [1,2,4,5]
                 /        \
              [1,5]      [2,4]
              /   \      /   \
             [5]  [1]   [4]  [2]
```

Every internal node stores a merged sorted list. 🔄

## 11.1 What Can It Answer?

For a range \([l,r]\), it can answer questions such as:

- How many values are less than X? 🔍
- How many values are greater than X? 📊
- How many values fall inside a value interval? 📏

## 11.2 Complexity

For a standard static Merge Sort Tree:

| Operation | Complexity |
|---|---:|
| Build | O(n log n) |
| Range Count Less Than X | O(log² n) |
| Storage | O(n log n) |

A query decomposes the requested interval into O(log n) Segment Tree nodes. 🔍

Each node uses binary search in its sorted vector. 📊

## 11.3 Difference from Persistent Segment Trees

| Feature | Merge Sort Tree | Persistent Segment Tree |
|---|---|---|
| Main Idea | Sorted vectors at tree nodes | Historical versions |
| Typical Use | Static range queries | Historical and order-statistic queries |
| Update | More complicated in static form | Creates new version |
| Memory | O(n log n) | Depends on initial build and updates |
| Main Technique | Merge + Binary Search | Path Copying |

---

# 12. Persistent Trie — Remembering Previous Word Dictionaries 📚

A Trie stores strings through shared prefixes. 🌳

Example:

```text
Words:

CAT
CAR
CARE
DOG
```

The Trie shares common prefixes:

```text
             ROOT
            /    \
           C      D
           |      |
           A      O
          / \      \
         T   R      G
             |
             E
```

Now imagine creating multiple dictionary versions. ⏳

Version 0:

```text
CAT
DOG
```

Version 1:

```text
CAT
DOG
CAR
```

Version 2:

```text
CAT
DOG
CAR
CARE
```

A Persistent Trie can preserve all these versions. 🧠

## 12.1 How Does It Work?

When inserting a word:

1. Start at the old root. 🌳
2. Copy nodes along the word's path. 🆕
3. Reuse unchanged branches. 🔗
4. Mark the final node as a complete word. 🎯
5. Return the new root. 🆕

## 12.2 Complexity

For a word of length \(L\):

\[
\boxed{O(L)}
\]

new path nodes are typically required per insertion, assuming a fixed-size or appropriately managed child representation. 📊

## 12.3 Applications

- Versioned dictionaries. 📚
- Autocomplete history. 🔍
- Text editor snapshots. 📝
- Historical prefix queries. ⏳

---

# 13. Persistent Data Structures and Version Control 🌿

Version control is a useful way to understand persistence. 🧠

Imagine a software project. 💻

You make a change, commit it, make another change and create another commit. 🔄

You want to access older states without losing the current one. ⏳

This is conceptually similar to persistent data structures. 📌

## 13.1 Version Graph

```text
          V0
          |
          v
          V1
         /  \
        v    v
       V2    V3
        |
        v
       V4
```

Each version can refer to shared unchanged data. 🔗

## 13.2 Important Connection

Version-control systems may use persistent structures, immutable objects, content-addressed storage and other techniques. 🧠

They are not necessarily implemented using one persistent Segment Tree or one persistent Trie. 📌

The shared concept is preserving and efficiently referencing historical states. ⏳

---

# 14. Memory Management in Persistent Structures 💾

Persistence creates a memory-management challenge. ⚠️

Every update may create new nodes. 🆕

If old versions are retained forever, memory usage can grow continuously. 📈

## 14.1 Node Allocation

A persistent tree commonly stores nodes in:

- Dynamic arrays. 📦
- Memory pools. 🏊
- Arena allocators. 🧱
- Carefully managed node ownership. 🛡️

## 14.2 Why Use an Arena?

An arena allocates many objects from a managed memory region. 📦

Instead of performing an independent allocation for every node, it can allocate blocks of memory efficiently. ⚡

## 14.3 Index-Based Node Storage

Consider:

```cpp
struct Node {
    int left;
    int right;
    long long value;
};
```

Instead of storing raw pointers, children can be represented by integer indices. 🔢

Example:

```text
Node 0
 |
 +---- left  = 1
 |
 +---- right = 2
```

Benefits:

- Compact references. 📦
- Convenient contiguous storage. 🧱
- Easy index-based debugging. 🔍
- Fewer independent allocations. ⚡

## 14.4 Memory Complexity

If each update creates O(log n) nodes, then after \(q\) updates:

\[
O(n+q\log n)
\]

nodes may be required. 📊

Actual byte usage depends on:

- Node size. 📏
- Alignment. 📐
- Container capacity. 📦
- Allocator overhead. 🧠
- Stored metadata. 🔍

## 14.5 Memory Reclamation

If a version is no longer needed, its memory may become reclaimable. 🗑️

However, shared nodes cannot be freed while another version still references them. ⚠️

Possible techniques include:

- Reference counting. 🔢
- Garbage collection. 🧹
- Arena lifetime management. 🧱
- Epoch-based reclamation in concurrent systems. ⏳

The correct choice depends on ownership and concurrency requirements. 📌

---

# 15. Cache Locality — Why Memory Layout Matters ⚡

An algorithm can have excellent theoretical complexity and still perform poorly in practice. 😭

Why? 🤔

Because accessing memory has a cost. 💾

## 15.1 What Is Cache?

A CPU cache is a small, fast memory located close to the processor. ⚡

It stores recently used or nearby data so that the CPU does not always need to access slower main memory. 🧠

## 15.2 Spatial Locality

Spatial locality means that accessing one memory location makes nearby locations likely to be accessed soon. 📍

Example:

```cpp
vector<int> arr(1000000);

for (int i = 0; i < static_cast<int>(arr.size()); ++i) {
    arr[i] = i;
}
```

Array elements are stored contiguously. 📦

Sequential traversal often benefits from spatial locality. ⚡

## 15.3 Pointer-Based Trees

A pointer-based tree may store nodes at unrelated memory locations. 🌳

Following child pointers can cause scattered memory accesses. 🧩

## 15.4 Array-Based Trees

An array-based structure may store nodes close together. 📦

This can improve locality and reduce allocation overhead. ⚡

## 15.5 Comparison

| Structure | Typical Memory Layout | Locality |
|---|---|---|
| Vector | Contiguous | Often excellent |
| Linked List | Scattered nodes | Often poor |
| Array Heap | Contiguous | Often excellent |
| Pointer BST | Scattered nodes | Depends on allocation |
| Index-Based Segment Tree | Contiguous node storage | Often good |

Cache performance depends on implementation, workload and hardware. 📌

## 15.6 Systems Engineering Connection

Cache locality matters in:

- Operating systems. 🖥️
- Databases. 🗄️
- Compilers. ⚙️
- Game engines. 🎮
- Networking software. 🌐
- Android system components. 📱

---

# 16. Lock-Free and Concurrent Data Structures 🔐

So far, our data structures have mostly assumed one thread is performing operations at a time. 🧠

But modern software often uses multiple threads. ⚡

Imagine two threads updating the same shared data structure simultaneously. 🤯

Without proper synchronisation, operations may interfere with each other. ⚠️

## 16.1 What Is Concurrency?

Concurrency means multiple tasks make progress during overlapping periods. 🔄

Example:

```text
Thread A ---- Update
Thread B ---- Read
Thread C ---- Insert
```

These operations may overlap in time. ⏳

## 16.2 What Is a Data Race?

A data race occurs when conflicting memory accesses happen concurrently without the required synchronisation, and at least one access modifies the memory. ⚠️

Data races can cause undefined behaviour in C++. 🚫

## 16.3 Mutex-Based Protection

A mutex ensures that only one thread at a time enters a protected critical section. 🔒

Example:

```cpp
#include <iostream>
#include <mutex>
#include <vector>

using namespace std;

class SafeCounter {
private:
    int value = 0;
    mutable mutex mtx;

public:
    void increment() {
        lock_guard<mutex> lock(mtx);
        ++value;
    }

    int get() const {
        lock_guard<mutex> lock(mtx);
        return value;
    }
};
```

This is a thread-safe counter protected by a mutex. 🛡️

## 16.4 What Is Lock-Free?

A lock-free algorithm guarantees system-wide progress: even if an individual thread is delayed, other threads can continue completing operations. ⚡

It does not mean every individual thread is guaranteed to complete immediately. 📌

Lock-free algorithms often use atomic operations. 🔗

## 16.5 Compare Synchronisation Models

| Model | Meaning |
|---|---|
| Single-threaded | One thread accesses the structure |
| Mutex-based | Threads coordinate using locks |
| Lock-free | System-wide progress without blocking locks |
| Wait-free | Every operation completes in a bounded number of its own steps |

Lock-free programming is advanced and requires careful memory-order reasoning. 🧠

## 16.6 C++ Atomic Example

```cpp
#include <atomic>
#include <iostream>

using namespace std;

int main() {
    atomic<int> counter{0};

    counter.fetch_add(1);

    cout << counter.load();
}
```

Output:

```text
1
```

This demonstrates an atomic counter operation. 📌

It is not a complete lock-free data structure implementation. 🛡️

## 16.7 Important Concepts to Study

- Atomic variables. ⚛️
- Compare-and-swap. 🔄
- Memory ordering. 🧠
- ABA problem. ⚠️
- Hazard pointers. 🛡️
- Epoch-based reclamation. ⏳
- Linearizability. 📐

---

# 17. Persistent vs Rollback Data Structures ⏳

These concepts sound similar, but they solve different problems. 🧠

Persistent structures preserve multiple versions so that old versions can be queried. 📚

Rollback structures record changes so that the current state can be restored to an earlier checkpoint. ↩️

## 17.1 Comparison

| Feature | Persistent Structure | Rollback Structure |
|---|---|---|
| Main Idea | Preserve historical versions | Undo changes |
| Old State Access | Directly through old version references | Restore through history |
| Multiple Versions | Naturally supported | Usually managed through snapshots and a history stack |
| Typical Example | Persistent Segment Tree | Rollback DSU |
| Main Technique | Path Copying | Change Logging |

## 17.2 Mental Model

Persistent:

```text
V0 ----> V1 ----> V2

All versions remain accessible.
```

Rollback:

```text
STATE A
   |
   v
STATE B
   |
   v
STATE C

Rollback to A.
```

The rollback structure restores state by reversing recorded modifications. 🔄

---

# 18. Advanced Range Query Techniques — Choosing the Right Tool 🧰

Different queries need different data structures. 🧠

Let's compare several structures. 📊

| Structure | Main Capability | Typical Query Complexity |
|---|---|---:|
| Prefix Sum | Static range sum | O(1) |
| Fenwick Tree | Prefix/range sums with point updates | O(log n) |
| Segment Tree | Flexible range queries and updates | O(log n) |
| Persistent Segment Tree | Historical range queries and versions | O(log n) |
| Merge Sort Tree | Range counting by value | O(log² n) |
| Wavelet Tree | Range frequency and order statistics | O(log σ) |
| Sparse Table | Static idempotent range queries | O(1) |
| Treap | Dynamic ordered operations | Expected O(log n) |
| Splay Tree | Self-adjusting ordered operations | Amortised O(log n) |

Here \(\sigma\) represents the size of the value domain. 📌

## 18.1 How to Select?

Ask these questions:

1. Is the data static or changing? 🔄
2. Do I need historical versions? ⏳
3. Are queries about positions or values? 📍
4. Do I need order statistics? 📊
5. Is memory limited? 💾
6. Are operations online or offline? 🧠
7. Do I need concurrency? 🔐

The best data structure is the one that satisfies the problem's requirements with acceptable complexity and engineering cost. 🎯

---

# 19. Computational Optimisation — Beyond Choosing a Data Structure ⚡

A good algorithm is not only about selecting the correct data structure. 🧠

We must also consider:

- Time complexity. ⏱️
- Space complexity. 💾
- Cache behaviour. ⚡
- Allocation overhead. 📦
- Branch prediction. 🔀
- Data distribution. 📊
- Thread contention. 🔐

## 19.1 Time Complexity vs Actual Runtime

Consider two algorithms:

Algorithm A:

\[
O(n\log n)
\]

Algorithm B:

\[
O(n^2)
\]

For sufficiently large inputs, A is generally preferable. 📊

But for tiny inputs, B may sometimes run faster because it has lower constant overhead. ⚡

Asymptotic complexity describes growth, not every real-world runtime comparison. 📌

## 19.2 Benchmarking

A benchmark measures performance under defined conditions. 🧪

You should record:

- Input size. 📏
- Input distribution. 📊
- Hardware. 🖥️
- Compiler. ⚙️
- Compiler flags. 🔧
- Runtime. ⏱️
- Memory consumption. 💾

Never compare algorithms using uncontrolled conditions and claim the result is universally valid. ⚠️

## 19.3 C++20 Optimisation Practices

- Prefer contiguous storage when appropriate. 📦
- Avoid unnecessary allocations. 🚫
- Reserve vector capacity when useful. 📏
- Use move semantics correctly. 🔄
- Avoid copying large structures unnecessarily. 💾
- Profile before optimising. 🔍
- Use sanitizers during development. 🛡️
- Measure actual performance. 📊

---

# 20. Real-World Applications 🌍

## 20.1 Databases 🗄️

Persistent structures can support:

- Historical snapshots. 📸
- Versioned indexes. 🌳
- Efficient immutable metadata. 📚
- Transaction-related data representations. 🔄

Actual database engines use many additional mechanisms, including storage pages, logging, concurrency control and recovery systems. 📌

## 20.2 Text Editors 📝

Persistent structures can help model:

- Undo and redo. ↩️
- Document snapshots. 📸
- Version comparison. ⚖️
- Efficient structural sharing. 🔗

## 20.3 Operating Systems 🖥️

Advanced data structures appear in:

- Process scheduling. ⚙️
- Memory management. 💾
- Filesystem metadata. 📁
- Virtual memory management. 🧠
- Concurrent resource management. 🔐

## 20.4 Compilers ⚙️

Compilers use data structures to represent:

- Syntax trees. 🌳
- Symbol tables. 📚
- Control-flow graphs. 🔗
- Intermediate representations. 🧩
- Data-flow information. 📊

Persistent structures can be useful when transformations need to preserve earlier representations. ⏳

## 20.5 Android and Systems Engineering 📱

Advanced structures are useful when studying:

- Memory allocation. 💾
- Runtime data structures. ⚙️
- Filesystem indexing. 📁
- Dependency graphs. 🔗
- Efficient system services. 🖥️
- Concurrent data access. 🔐

---

# 21. C++20 Engineering Practices for Advanced Structures 💻

Advanced structures are difficult to implement correctly because memory ownership and invariants become more complicated. 🧠

## 21.1 RAII

RAII means resource ownership is tied to object lifetime. 🛡️

Use:

- `unique_ptr` for exclusive ownership. 🔒
- `shared_ptr` for shared ownership when necessary. 🔗
- Standard containers for managed storage. 📦
- Automatic object lifetime wherever possible. ⚡

## 21.2 Avoid Unnecessary Raw Ownership

Raw pointers can be useful for non-owning references. 📍

But manual memory ownership creates risks such as leaks, double deletion and dangling pointers. ⚠️

## 21.3 Const Correctness

If a query does not modify a structure, make the method `const` where appropriate. 📌

Example:

```cpp
long long query(int left, int right) const;
```

## 21.4 Testing

Every advanced structure should have tests for:

- Empty structures. 🕳️
- Single elements. 1️⃣
- Duplicate values. 🔁
- Minimum and maximum values. 📏
- Invalid indices. 🚧
- Repeated updates. 🔄
- Historical versions. ⏳
- Large inputs. 📊

## 21.5 Correctness Invariants

An invariant is a property that must remain true throughout an algorithm. 🧠

Examples:

| Structure | Important Invariant |
|---|---|
| Persistent Segment Tree | Old roots must remain unchanged |
| Treap | BST and heap properties must both hold |
| Splay Tree | BST ordering must remain valid |
| Rollback DSU | Rollback must restore previous parent and size values |
| Wavelet Tree | Stored partitions must preserve value-position relationships |

---

# 22. Algorithm Comparison and Complexity Reference 📊

| Data Structure | Search | Update | Special Feature |
|---|---:|---:|---|
| Persistent Segment Tree | O(log n) range query | O(log n) new-version update | Historical versions |
| Persistent Trie | O(L) | O(L) new-version insertion | Versioned string dictionary |
| Treap | Expected O(log n) | Expected O(log n) | Randomised balancing |
| Implicit Treap | Expected O(log n) | Expected O(log n) | Dynamic sequence operations |
| Splay Tree | Amortised O(log n) | Amortised O(log n) | Self-adjusting structure |
| Rollback DSU | O(log n) | O(log n) | Undo operations |
| Wavelet Tree | O(log σ) | Usually static | Range order statistics |
| Merge Sort Tree | O(log² n) | Usually static | Range counting |
| Ordinary Segment Tree | O(log n) | O(log n) | Range queries |

These complexities describe the standard variants introduced in this module. 📌

---

# 23. AKTU Examination Preparation 🎓

Important theory questions:

1. Define persistent data structures. 📚
2. Differentiate mutable and persistent structures. 🔄
3. Explain structural sharing. 🧩
4. Explain path copying. 🌳
5. Explain Persistent Segment Tree. 📊
6. Explain Treap and its properties. 🎲
7. Explain rotations in Treap. 🔄
8. Explain Splay Tree. 🌳
9. Explain Zig, Zig-Zig and Zig-Zag operations. 🔁
10. Explain Rollback DSU. ↩️
11. Explain Wavelet Tree. 📊
12. Explain Merge Sort Tree. 🌳
13. Explain cache locality. ⚡
14. Explain concurrent data structures. 🔐
15. Differentiate persistent and rollback structures. ⏳

## Important Numerical and Practical Questions

- Calculate the number of new nodes created by a persistent update. 🌳
- Trace a Treap insertion. 🎲
- Perform Splay Tree rotations. 🔄
- Trace DSU rollback operations. ↩️
- Find Kth smallest using a Wavelet Tree. 📊
- Compare Merge Sort Tree query complexity. 📐
- Analyse memory usage. 💾

---

# 24. GATE Preparation 🧠

Focus on mathematical reasoning and complexity analysis. 📐

Important topics:

- Persistent data structures. ⏳
- Structural sharing. 🧩
- Segment Tree complexity. 🌳
- Randomised data structures. 🎲
- Expected complexity. 📊
- Amortised complexity. ⚖️
- DSU with rollback. ↩️
- Range order statistics. 🔍
- Cache locality. ⚡
- Memory complexity. 💾

## Conceptual Questions

**Q1.** Why does path copying avoid copying the complete tree? 🤔

**Answer:** It recreates only the nodes on the affected path and shares unchanged subtrees. 🔗

**Q2.** Does a Treap guarantee O(log n) height for every random priority assignment? 🤔

**Answer:** No, logarithmic height is expected under the random-priority model, not guaranteed for every outcome. 🎲

**Q3.** Why is path compression often avoided in rollback DSU? 🤔

**Answer:** It can modify many parent pointers, making rollback history more complicated. ↩️

**Q4.** What does a Wavelet Tree help answer? 🤔

**Answer:** Range queries involving frequencies and order statistics. 📊

**Q5.** What is structural sharing? 🤔

**Answer:** Reusing unchanged parts of multiple data structure versions. 🔗

---

# 25. Industry and LeetCode Preparation 🏆

Important problem-solving patterns:

| Pattern | Relevant Structure |
|---|---|
| Historical Queries | Persistent Segment Tree |
| Kth Smallest in Range | Persistent Segment Tree / Wavelet Tree |
| Dynamic Sequence | Implicit Treap |
| Ordered Dynamic Set | Treap / Splay Tree |
| Undo Connectivity | Rollback DSU |
| Offline Dynamic Connectivity | Segment Tree over Time + Rollback DSU |
| Range Frequency | Wavelet Tree |
| Range Counting | Merge Sort Tree |
| Versioned Dictionary | Persistent Trie |
| High-Performance Storage | Cache-Aware Structures |

## Recommended Problem-Solving Method

```text
       Understand the Query
                |
                v
       Identify Required State
                |
                v
       Determine Update Pattern
                |
                v
       Choose Data Structure
                |
                v
       Analyse Complexity
                |
                v
       Implement Correctly
                |
                v
       Test Invariants
                |
                v
       Benchmark Performance
```

---

# 26. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Persistence Fundamentals | 10 |
| Persistent Segment Tree | 15 |
| Persistent Frequency Queries | 10 |
| Treap | 10 |
| Implicit Treap | 10 |
| Splay Tree | 10 |
| Rollback DSU | 10 |
| Offline Dynamic Connectivity | 10 |
| Wavelet Tree | 10 |
| Merge Sort Tree | 10 |
| Persistent Trie | 5 |
| Cache and Memory Optimisation | 10 |
| **Total** | **120** |

For every significant problem, follow this process. 🧠

1. Understand the problem statement. 📖
2. Identify the required operations. 🔍
3. Build a brute-force solution. 🐢
4. Identify the bottleneck. 🚧
5. Select a suitable data structure. 🌳
6. Derive the complexity. 📊
7. Implement using C++20. 💻
8. Test edge cases. 🧪
9. Verify invariants. 🛡️
10. Benchmark the implementation. ⚡

---

# 27. Engineering Project — StructureLab 🧪

## Project Name

**StructureLab — Advanced Data Structure and Persistence Toolkit**

## Objective

Build a reusable C++20 library demonstrating persistent, randomised, self-adjusting and rollback-based data structures. 🚀

## Component 1 — Persistent Segment Tree

Implement:

- Initial construction. 🌳
- Persistent point update. ✏️
- Historical range queries. 🔍
- Version management. ⏳
- Memory tracking. 💾

## Component 2 — Persistent Frequency Engine

Implement:

- Coordinate compression. 📊
- Prefix versions. 🧠
- Kth smallest queries. 🎯
- Frequency queries. 🔍

## Component 3 — Treap Engine

Implement:

- Random priorities. 🎲
- Search. 🔍
- Insert. ➕
- Delete. ❌
- Split. ✂️
- Merge. 🔗

## Component 4 — Implicit Sequence Engine

Implement:

- Position-based insertion. 📍
- Position-based deletion. ❌
- Range reversal. 🔄
- Sequence extraction. 📦

## Component 5 — Rollback Connectivity Engine

Implement:

- DSU. 🌐
- Snapshots. 📸
- Rollback. ↩️
- Offline connectivity queries. 🔍

## Component 6 — Range Query Engine

Implement:

- Merge Sort Tree. 🌳
- Wavelet Tree. 📊
- Kth smallest query. 🎯
- Frequency query. 🔍

## Component 7 — Performance Laboratory

Measure:

- Execution time. ⏱️
- Memory consumption. 💾
- Node allocations. 📦
- Cache behaviour where measurable. ⚡
- Scaling with input size. 📊

## Evaluation

| Component | Weight |
|---|---:|
| Correctness | 25% |
| Data Structure Design | 20% |
| Complexity Analysis | 15% |
| Memory Management | 15% |
| Testing | 15% |
| Documentation | 10% |

---

# 28. Testing and Debugging Laboratory 🧪

Advanced data structures need more than a few example tests. 🧠

Their internal invariants must be checked carefully. 🛡️

## 28.1 Persistent Structure Tests

Test:

- Initial version. 📸
- One update. ✏️
- Multiple updates. 🔄
- Queries on old versions. ⏳
- Queries on new versions. 🆕
- Repeated updates to one position. 🔁
- Invalid version identifiers. 🚧

Important property:

An update must never change the contents of an older version. 🛡️

## 28.2 Treap Tests

Test:

- Increasing insertion order. 📈
- Decreasing insertion order. 📉
- Duplicate keys. 🔁
- Search for missing values. 🔍
- Priority ordering. 🎲
- BST ordering. 🌳

## 28.3 Rollback DSU Tests

Test:

- Snapshot before any operation. 📸
- Successful union. 🔗
- Failed union. 🚫
- Multiple rollbacks. ↩️
- Rollback to an older snapshot. ⏳
- Repeated connectivity queries. 🔍

## 28.4 Differential Testing

Compare advanced structures against simple reference implementations. 🧪

Example:

```text
             Random Input
                  |
          +-------+-------+
          |               |
          v               v
    Advanced DS       Brute Force
          |               |
          +-------+-------+
                  |
                  v
             Compare Output
                  |
           +------+------+
           |             |
           v             v
          Pass        Investigate
```

For a range-query structure, compare its answers against a simple vector implementation on small random inputs. 🔍

---

# 29. Thinking Skills Laboratory 🧠

## Challenge 1 — Persistence

You have Version 0:

```text
[10, 20, 30]
```

You create Version 1 by replacing 20 with 99. ✏️

What should Version 0 contain after the update? 🤔

**Solution:**

```text
Version 0: [10, 20, 30]
Version 1: [10, 99, 30]
```

Version 0 must remain unchanged. 🛡️

## Challenge 2 — Structural Sharing

A balanced tree has height:

\[
O(\log n)
\]

A persistent update uses path copying. 🌳

How many new nodes are typically required? 🤔

**Solution:**

Only nodes along the update path need to be copied. 🔗

Therefore:

\[
\boxed{O(\log n)}
\]

## Challenge 3 — Treap

What two structures are combined to create a Treap? 🤔

**Answer:** Binary Search Tree and Heap. 🌳

## Challenge 4 — Randomness

Does random priority guarantee a perfectly balanced Treap? 🤔

**Answer:** No, it gives expected logarithmic height under the random-priority model. 🎲

## Challenge 5 — Splay Tree

What happens to an accessed node in a Splay Tree? 🤔

**Answer:** It is moved toward the root through rotations. 🔄

## Challenge 6 — Rollback DSU

Why do we store old component sizes? 🤔

**Answer:** Because those sizes must be restored when reversing a union. ↩️

## Challenge 7 — Wavelet Tree

What type of query is a Wavelet Tree particularly useful for? 🤔

**Answer:** Range frequency and Kth-order-statistic queries. 📊

## Challenge 8 — Memory

Why can persistent structures consume substantial memory? 🤔

**Answer:** Each update may create new nodes while old versions remain accessible. 💾

## Challenge 9 — Cache Locality

Why is sequential access to a vector often efficient? 🤔

**Answer:** Its elements are contiguous, allowing good spatial locality. ⚡

## Challenge 10 — Concurrency

Does using an atomic variable automatically make an entire data structure thread-safe? 🤔

**Answer:** No, every shared operation and its invariants must be designed correctly. 🔐

---

# 30. Mini Assessment 📝

### Q1

What is the primary purpose of a persistent data structure? ⏳

A. Delete old data  
B. Preserve access to previous versions  
C. Always use less memory  
D. Avoid all updates  

### Q2

What is structural sharing? 🧩

A. Copying the complete structure  
B. Reusing unchanged parts between versions  
C. Deleting duplicate values  
D. Sorting all nodes  

### Q3

What two structures are combined in a Treap? 🎲

A. Queue and Stack  
B. BST and Heap  
C. Graph and Trie  
D. Array and Linked List  

### Q4

What is the expected operation complexity of a randomised Treap? 📊

A. O(log n)  
B. O(n²)  
C. O(2ⁿ)  
D. O(n!)  

### Q5

What does a Splay Tree do after accessing a node? 🔄

A. Deletes the node  
B. Moves it toward the root  
C. Converts it into a heap  
D. Reverses the complete tree  

### Q6

What is the main purpose of Rollback DSU? ↩️

A. Sort elements  
B. Undo previous connectivity changes  
C. Find shortest paths  
D. Perform string matching  

### Q7

Why is path compression commonly avoided in basic Rollback DSU? 🤔

A. It makes find impossible  
B. It complicates restoring changed parent pointers  
C. It requires a heap  
D. It sorts the graph  

### Q8

Which structure is particularly useful for range Kth-smallest queries? 📊

A. Wavelet Tree  
B. Ordinary Stack  
C. Queue  
D. Linked List  

### Q9

What does cache locality describe? ⚡

A. How frequently code is compiled  
B. How memory-access patterns benefit from nearby or recently accessed data  
C. How many variables exist  
D. How many functions are recursive  

### Q10

What does lock-free mean? 🔐

A. No thread can make progress  
B. System-wide progress is guaranteed without blocking locks  
C. Every operation takes constant time  
D. Memory cannot be modified  

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | B |
| Q4 | A |
| Q5 | B |
| Q6 | B |
| Q7 | B |
| Q8 | A |
| Q9 | B |
| Q10 | B |

---

# 31. Module 40 Completion Checklist ✅

## Persistent Data Structures

- [ ] Understand mutable and immutable structures. 🔄
- [ ] Understand persistence. ⏳
- [ ] Understand structural sharing. 🧩
- [ ] Understand path copying. 🌳
- [ ] Implement Persistent Segment Tree. 💻
- [ ] Implement historical queries. 🔍
- [ ] Understand persistent frequency queries. 📊
- [ ] Understand Persistent Trie. 📚

## Advanced Trees

- [ ] Understand Treap. 🎲
- [ ] Understand random priorities. 🎯
- [ ] Implement Treap search and insertion. 💻
- [ ] Understand rotations. 🔄
- [ ] Understand Split and Merge. ✂️
- [ ] Understand Implicit Treap. 📍
- [ ] Understand Splay Tree. 🌳
- [ ] Understand Zig, Zig-Zig and Zig-Zag. 🔁

## Rollback and Range Queries

- [ ] Understand Rollback DSU. ↩️
- [ ] Implement snapshots. 📸
- [ ] Implement rollback. 🔄
- [ ] Understand offline dynamic connectivity. 🌐
- [ ] Understand Wavelet Tree. 📊
- [ ] Understand Merge Sort Tree. 🌳

## Systems Engineering

- [ ] Understand memory allocation strategies. 💾
- [ ] Understand cache locality. ⚡
- [ ] Understand concurrency. 🔐
- [ ] Understand atomic operations. ⚛️
- [ ] Understand lock-free concepts. 🧠
- [ ] Benchmark advanced structures. 📊

## Engineering Project

- [ ] Build StructureLab. 🧪
- [ ] Implement persistent structures. 🌳
- [ ] Implement rollback connectivity. ↩️
- [ ] Implement advanced range queries. 📊
- [ ] Test correctness invariants. 🛡️
- [ ] Measure memory usage. 💾
- [ ] Document complexity. 📚

---

# 32. Final Mental Model — The Advanced Data Structure Universe 🌌

```text
                 ADVANCED DSA
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
      PERSISTENT    DYNAMIC     ADVANCED
      STRUCTURES   STRUCTURES   QUERIES
          |           |           |
          v           v           v
       PATH COPY     TREAP     WAVELET TREE
          |           |           |
          v           v           v
    SEGMENT TREE   SPLAY TREE  MERGE SORT TREE
          |           |           |
          +-----------+-----------+
                      |
                      v
                ROLLBACK SYSTEMS
                      |
                      v
                  ROLLBACK DSU
                      |
                      v
              MEMORY MANAGEMENT
                      |
                      v
              CACHE OPTIMISATION
                      |
                      v
             CONCURRENT STRUCTURES
                      |
                      v
              SYSTEMS ENGINEERING
```

## The Most Important Mental Models ❤️

| Concept | Remember It As |
|---|---|
| Persistent Structure | A data structure that remembers previous versions. ⏳ |
| Structural Sharing | Reusing unchanged parts. 🔗 |
| Path Copying | Recreating only the affected path. 🌳 |
| Persistent Segment Tree | Historical range-query structure. 📊 |
| Persistent Frequency Tree | Historical value-frequency structure. 🔍 |
| Treap | BST + Heap + Random Priorities. 🎲 |
| Implicit Treap | A Treap that manages sequence positions. 📍 |
| Splay Tree | A tree that moves accessed nodes toward the root. 🔄 |
| Rollback DSU | Connectivity with undo operations. ↩️ |
| Wavelet Tree | Range order statistics and frequency queries. 📊 |
| Merge Sort Tree | Segment Tree containing sorted lists. 🌳 |
| Cache Locality | Keeping frequently used data close in memory. ⚡ |
| Lock-Free | System-wide progress without blocking locks. 🔐 |
| Memory Pool | Managing many allocations efficiently. 📦 |

---

# Module 40 — Advanced Data Structures, Persistent Structures & Computational Optimisation 🧠

**Stage:** VII — Advanced Concepts  
**Previous Module:** Module 39 — Advanced Graph Optimisation, Network Flow & Matching 🌐  
**Next Module:** Module 41 — Advanced Algorithm Engineering, Computational Complexity & Systems Optimisation ⚙️

> **Final Engineering Challenge:** Build StructureLab, a C++20 toolkit that supports persistent versions, randomised trees, rollback connectivity, advanced range queries and memory-aware implementations. 🚀

Remember these five principles. ❤️

1. A persistent structure remembers its previous versions. ⏳
2. Structural sharing prevents unnecessary copying. 🔗
3. Self-adjusting structures adapt to access patterns. 🔄
4. Rollback structures allow controlled restoration of previous states. ↩️
5. Engineering performance depends on algorithms, memory layout and hardware behaviour together. ⚡

**The real goal is not simply learning more data structures; it is learning how to design the right structure for the problem, prove that it works, and implement it efficiently.** 🧠💻
