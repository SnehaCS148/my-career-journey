# Module 33 — Advanced Tree Algorithms 🌳

> **From understanding tree relationships to designing efficient algorithms for complex hierarchical structures.**

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Track | Advanced Algorithmic Concepts |
| Module | 33 |
| Difficulty | Advanced |
| Priority | High 🔴 |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Binary Trees, DFS, BFS, Recursion, Graph Fundamentals, Arrays and Dynamic Programming |
| Main Focus | LCA, Euler Tour, Tree DP, Rerooting DP and Advanced Tree Techniques |

---

# 0. Welcome to Advanced Trees! 🌳

Imagine you are managing a family tree. 👨‍👩‍👧‍👦

You want to answer questions like:

- Who is the closest common ancestor of two people? 🤔
- How many descendants does a person have? 👀
- What is the longest path between two people? 📏
- What is the maximum sum of values in a particular subtree? 🧮
- What happens if we change the root of the tree? 🔄

Now imagine the same questions appearing in computer science. 💻

A filesystem contains folders and subfolders. 📁

A compiler represents expressions and program structures using syntax trees. ⚙️

A network may have a hierarchical organisation of connected devices. 🌐

A game engine may represent its scene objects as a hierarchy. 🎮

These systems all contain relationships that can be represented using trees. 🌳

The challenge is that basic tree traversal is not always enough. ⚠️

Suppose a tree contains 100,000 nodes and you receive 100,000 queries asking for the lowest common ancestor of two nodes. 😭

Running a complete traversal for every query would be expensive. 🥲

Advanced tree algorithms solve these problems using preprocessing, mathematical observations, dynamic programming and clever representations. 🚀

## 0.1 What Will You Master? 🎯

By completing this module, you should understand and implement:

1. Tree properties and rooted-tree mathematics. 🌳
2. Tree depth, height, parent and subtree relationships. 📐
3. Tree traversal techniques used in advanced algorithms. 🔍
4. Tree diameter and eccentricity. 📏
5. Lowest Common Ancestor (LCA). 👑
6. Binary Lifting. 🚀
7. Euler Tour and subtree flattening. 🔄
8. Tree path queries. 🛤️
9. Tree Dynamic Programming. 🧠
10. Rerooting Dynamic Programming. 🔁
11. Tree distance calculations. 📍
12. Heavy-Light Decomposition fundamentals. ⚖️
13. Advanced tree problem-solving patterns. 💡
14. Applications in Linux, Android, filesystems and systems engineering. 🐧

---

# 1. Revisiting Tree Fundamentals 🌳

Before going advanced, let's make sure our foundation is strong. 🧱

## 1.1 What Is a Tree?

A tree is a connected, undirected graph containing no cycles. 🌳

Let's understand every word. 🧠

**Connected:** Every pair of vertices has a path between them. 🔗

**Undirected:** Edges do not have a fixed direction. ↔️

**Acyclic:** The graph contains no cycles. 🚫

Consider:

```text
             A
           /   \
          B     C
         / \     \
        D   E     F
```

This is a tree. 🌳

Every node is connected to the others, and no cycle exists. ✅

## 1.2 Important Tree Terminology

| Term | Meaning |
|---|---|
| Node / Vertex | Individual element of a tree |
| Edge | Connection between two nodes |
| Root | Starting node of a rooted tree |
| Parent | Immediate node above another node |
| Child | Immediate node below another node |
| Sibling | Nodes having the same parent |
| Leaf | Node with no children |
| Ancestor | Any node above a particular node |
| Descendant | Any node below a particular node |
| Subtree | A node together with its descendants |
| Depth | Number of edges from root to node |
| Height | Maximum number of edges from node to a descendant leaf |
| Degree | Number of adjacent nodes in an undirected tree |

## 1.3 Rooted Tree

A rooted tree is a tree in which one node is selected as the root. 👑

Example:

```text
                  1  ← ROOT
                /   \
               2     3
              / \     \
             4   5     6
```

Here:

- Root = 1 👑
- Parent of 2 = 1
- Parent of 4 = 2
- Children of 2 = 4 and 5
- Siblings = 4 and 5
- Leaves = 4, 5 and 6

The root gives us a direction for understanding parent-child relationships. 🧭

## 1.4 Depth of a Node

Depth measures how far a node is from the root. 📏

It is calculated using the number of edges between the root and the node. 🔢

For:

```text
              1
             / \
            2   3
           /
          4
         /
        5
```

| Node | Depth |
|---|---:|
| 1 | 0 |
| 2 | 1 |
| 3 | 1 |
| 4 | 2 |
| 5 | 3 |

The root always has depth zero under this convention. 📌

## 1.5 Height of a Node

Height measures the longest downward path from a node to a descendant leaf. 📏

Using the same convention:

```text
              1
             / \
            2   3
           /
          4
         /
        5
```

| Node | Height |
|---|---:|
| 5 | 0 |
| 4 | 1 |
| 2 | 2 |
| 3 | 0 |
| 1 | 3 |

For this module, we use:

\[
height(leaf)=0
\]

And:

\[
height(null)=-1
\]

Therefore:

\[
height(v)=1+\max(height(left),height(right))
\]

for a binary tree. 🌳

For a general rooted tree:

\[
height(v)=
1+\max_{u\in children(v)}height(u)
\]

for a node with at least one child. 📐

## 1.6 Depth vs Height

This distinction is extremely important. ⚠️

| Depth | Height |
|---|---|
| Measures distance from root | Measures distance to deepest descendant leaf |
| Moves conceptually downward from root | Looks downward from current node |
| Root has depth 0 | Leaf has height 0 |
| Depends on selected root | Depends on descendant structure |

Remember this:

**Depth asks how far you travelled from the root, while height asks how far you can travel downward.** 🧠

---

# 2. Mathematical Properties of Trees 🧮

Advanced tree algorithms use several important mathematical properties. 📐

## 2.1 Number of Edges

A tree containing \(N\) vertices has exactly:

\[
\boxed{E=N-1}
\]

edges. 🎯

Why? 🤔

A tree starts with one connected component. 🌳

Every new vertex must connect to the existing tree using exactly one new edge. 🔗

Adding an extra edge between already connected vertices would create a cycle. ⚠️

Therefore:

\[
E=N-1
\]

## 2.2 Unique Path Property

There is exactly one simple path between any two vertices of a tree. 🛤️

Consider:

```text
             1
            / \
           2   3
          /     \
         4       5
```

The path between 4 and 5 is:

```text
4 → 2 → 1 → 3 → 5
```

There cannot be another distinct simple path because that would create a cycle. 🧠

This property is the foundation of many advanced tree algorithms. 🔥

## 2.3 Subtree Size

The subtree of a node contains that node and all its descendants. 🌳

Its size is:

\[
size(v)=1+\sum_{u\in children(v)}size(u)
\]

Example:

```text
             1
            / \
           2   3
          / \
         4   5
```

Subtree sizes:

| Node | Subtree Size |
|---|---:|
| 4 | 1 |
| 5 | 1 |
| 2 | 3 |
| 3 | 1 |
| 1 | 5 |

## 2.4 Why Are These Properties Important?

They allow us to:

- Calculate subtree sizes using DFS. 🔍
- Find ancestor relationships. 👑
- Calculate distances between nodes. 📏
- Design tree DP transitions. 🧠
- Process tree paths efficiently. 🛤️

---

# 3. Tree Representation in C++20 💻

Before implementing algorithms, we need to represent a tree in memory. 🧠

## 3.1 Adjacency List

An adjacency list stores the neighbours of each vertex. 🔗

For a tree with \(N\) nodes, it can be represented using:

```cpp
std::vector<std::vector<int>> tree(N + 1);
```

Suppose we have:

```text
          1
         / \
        2   3
       / \
      4   5
```

Its edges are:

```text
1 - 2
1 - 3
2 - 4
2 - 5
```

C++ representation:

```cpp
#include <iostream>
#include <vector>

int main() {
    int n = 5;

    std::vector<std::vector<int>> tree(n + 1);

    std::vector<std::pair<int, int>> edges = {
        {1, 2},
        {1, 3},
        {2, 4},
        {2, 5}
    };

    for (auto [u, v] : edges) {
        tree[u].push_back(v);
        tree[v].push_back(u);
    }

    return 0;
}
```

Because the tree is undirected, every edge is inserted in both adjacency lists. ↔️

## 3.2 Why Do We Need a Parent Array?

In an undirected tree, the parent is also present in the adjacency list. ⚠️

Suppose DFS moves:

```text
1 → 2 → 4
```

At node 4, the adjacency list contains node 2. 🔄

Without checking the parent, DFS may immediately travel backwards. 😭

We prevent this using:

```cpp
if (neighbor == parent) {
    continue;
}
```

## 3.3 Basic Tree DFS

```cpp
#include <iostream>
#include <vector>

void dfs(
    int node,
    int parent,
    const std::vector<std::vector<int>>& tree
) {
    std::cout << node << " ";

    for (int neighbor : tree[node]) {
        if (neighbor == parent) {
            continue;
        }

        dfs(neighbor, node, tree);
    }
}

int main() {
    int n = 5;

    std::vector<std::vector<int>> tree(n + 1);

    std::vector<std::pair<int, int>> edges = {
        {1, 2},
        {1, 3},
        {2, 4},
        {2, 5}
    };

    for (auto [u, v] : edges) {
        tree[u].push_back(v);
        tree[v].push_back(u);
    }

    dfs(1, 0, tree);

    return 0;
}
```

One possible output:

```text
1 2 4 5 3
```

The exact traversal order depends on adjacency-list insertion order. 📌

## 3.4 Complexity

Every tree vertex is visited once. 🔍

Every undirected edge is examined from both endpoints. 🔗

Since:

\[
E=N-1
\]

the complexity is:

\[
O(N+E)=O(N)
\]

Auxiliary recursion-stack space:

\[
O(H)
\]

where \(H\) is the tree height. 📏

For a highly skewed tree, recursive DFS can reach \(O(N)\) stack depth and may overflow the program stack. ⚠️

For very large trees, iterative DFS is often safer. 🛡️

---

# 4. Tree Diameter — The Longest Path 📏

Imagine two nodes located at opposite ends of a tree. 🌳

The distance between them may be the largest distance between any pair of nodes. 🔍

That maximum distance is called the **tree diameter**. 🎯

## 4.1 Definition

The diameter of a tree is the maximum number of edges on any simple path between two vertices. 📐

Mathematically:

\[
diameter(T)=
\max_{u,v\in V}dist(u,v)
\]

Here:

- \(u,v\) are any two tree vertices. 📍
- \(dist(u,v)\) is the number of edges on their unique path. 🛤️

## 4.2 Visualisation

```text
          1
          |
          2
         / \
        3   4
       /
      5
     /
    6
```

The longest path is:

```text
6 → 5 → 3 → 2 → 4
```

Number of edges:

\[
4
\]

Therefore:

\[
diameter=4
\]

## 4.3 Two-DFS Method

For an unweighted tree, we can find its diameter using two traversals. 🚀

### Step 1

Start DFS or BFS from any node. 🔍

Find the farthest node from the starting node. 📍

Call it \(A\). 🎯

### Step 2

Start another DFS or BFS from \(A\). 🔄

Find the farthest node from \(A\). 📍

Call it \(B\). 🎯

The distance between \(A\) and \(B\) is the tree diameter. 🏆

## 4.4 Visual Explanation

```text
             TREE
               |
               v
        Start from any node
               |
               v
       Find farthest node A
               |
               v
          Start from A
               |
               v
       Find farthest node B
               |
               v
       Distance(A, B)
               |
               v
         TREE DIAMETER
```

## 4.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <utility>

std::pair<int, int> farthestNode(
    int start,
    const std::vector<std::vector<int>>& tree
) {
    int n = static_cast<int>(tree.size()) - 1;

    std::vector<int> dist(n + 1, -1);

    std::queue<int> q;

    q.push(start);
    dist[start] = 0;

    int farthest = start;

    while (!q.empty()) {
        int node = q.front();
        q.pop();

        if (dist[node] > dist[farthest]) {
            farthest = node;
        }

        for (int neighbor : tree[node]) {
            if (dist[neighbor] != -1) {
                continue;
            }

            dist[neighbor] = dist[node] + 1;
            q.push(neighbor);
        }
    }

    return {farthest, dist[farthest]};
}

int treeDiameter(
    const std::vector<std::vector<int>>& tree
) {
    int start = 1;

    auto [A, distanceA] = farthestNode(start, tree);

    auto [B, diameter] = farthestNode(A, tree);

    return diameter;
}
```

This implementation assumes the tree is non-empty and uses vertices numbered from 1 to \(N\). 📌

## 4.6 Complexity

Each BFS visits:

\[
O(N)
\]

Two BFS traversals:

\[
\boxed{O(N)}
\]

Auxiliary space:

\[
\boxed{O(N)}
\]

## 4.7 Important Note

The two-traversal method works for unweighted trees when distance is measured by edge count. 🌳

For weighted trees, the method requires a suitable weighted-distance traversal, and negative edge weights are outside the usual positive-weight tree-distance setting. ⚠️

---

# 5. Lowest Common Ancestor — LCA 👑

Now we reach one of the most important topics in advanced tree algorithms. 😭🔥

Suppose you have a family tree. 👨‍👩‍👧‍👦

You are given two people, and you need to find their closest shared ancestor. 🤔

That person is their **Lowest Common Ancestor**. 👑

## 5.1 What Is an Ancestor?

An ancestor of a node is any node on the path from the root to that node, excluding the node itself under the strict definition. 🌳

Consider:

```text
              1
             / \
            2   3
           / \
          4   5
```

Ancestors of node 4:

```text
1, 2
```

Ancestors of node 5:

```text
1, 2
```

Their common ancestors are:

```text
1, 2
```

The lowest common ancestor is:

```text
2
```

Because it is the deepest shared ancestor. 👑

## 5.2 Formal Definition

For two nodes \(u\) and \(v\), their LCA is the common ancestor with maximum depth. 📐

\[
\boxed{
LCA(u,v)=
\text{deepest common ancestor of }u\text{ and }v
}
\]

## 5.3 Visual Example

```text
                  1
                /   \
               2     3
              / \   / \
             4   5 6   7
                / \
               8   9
```

Find:

\[
LCA(8,9)
\]

Ancestors of 8:

```text
8 → 5 → 2 → 1
```

Ancestors of 9:

```text
9 → 5 → 2 → 1
```

Common ancestors:

```text
5, 2, 1
```

The deepest is:

\[
\boxed{5}
\]

## 5.4 Why Is LCA Important?

LCA is used in:

- Family-tree queries. 👨‍👩‍👧‍👦
- Hierarchical permission systems. 🔐
- Filesystem path relationships. 📁
- Tree distance calculations. 📏
- Network hierarchy analysis. 🌐
- Competitive programming. 🏆

---

# 6. LCA Using Parent Climbing 🧗

Let's start with the simplest LCA approach. 🧠

Suppose we know the parent of every node and its depth. 📍

We can move the deeper node upward until both nodes have the same depth. 🔄

Then move both upward together until they meet. 🎯

## 6.1 Example

```text
              1
             / \
            2   3
           / \
          4   5
         /
        6
```

Find:

\[
LCA(6,5)
\]

Depths:

```text
depth(6) = 3
depth(5) = 2
```

First move node 6 upward:

```text
6 → 4
```

Now both nodes have depth 2:

```text
4 and 5
```

Move both upward:

```text
4 → 2
5 → 2
```

They meet at node 2. 🎯

Therefore:

\[
LCA(6,5)=2
\]

## 6.2 C++20 Implementation

```cpp
#include <iostream>
#include <vector>

class BasicLCA {
private:
    std::vector<int> parent;
    std::vector<int> depth;

public:
    BasicLCA(
        const std::vector<std::vector<int>>& tree,
        int root
    ) {
        int n = static_cast<int>(tree.size()) - 1;

        parent.assign(n + 1, 0);
        depth.assign(n + 1, 0);

        dfs(root, 0, tree);
    }

    void dfs(
        int node,
        int par,
        const std::vector<std::vector<int>>& tree
    ) {
        parent[node] = par;

        for (int neighbor : tree[node]) {
            if (neighbor == par) {
                continue;
            }

            depth[neighbor] = depth[node] + 1;

            dfs(neighbor, node, tree);
        }
    }

    int query(int u, int v) const {
        while (depth[u] > depth[v]) {
            u = parent[u];
        }

        while (depth[v] > depth[u]) {
            v = parent[v];
        }

        while (u != v) {
            u = parent[u];
            v = parent[v];
        }

        return u;
    }
};
```

This educational implementation assumes valid node indices and a connected tree rooted at the supplied root. 📌

## 6.3 Complexity

Preprocessing:

\[
O(N)
\]

Each query may climb up to the tree height:

\[
O(H)
\]

Worst case:

\[
\boxed{O(N)}
\]

for a highly skewed tree. ⚠️

We need something faster for a large number of queries. 🚀

---

# 7. Binary Lifting — Jumping Across Ancestors 🚀

Imagine climbing a staircase. 🪜

If you move one step at a time, reaching the top may take 1,000 steps. 😭

But what if you could jump:

```text
1 step
2 steps
4 steps
8 steps
16 steps
32 steps
...
```

You could reach the required position much faster. ⚡

Binary Lifting applies this idea to tree ancestors. 🌳

## 7.1 Main Idea

Instead of storing only the immediate parent, store the \(2^j\)-th ancestor of every node. 🧠

Define:

\[
up[v][j]
\]

as the ancestor of node \(v\) reached after moving upward by \(2^j\) edges. 📐

Examples:

| Expression | Meaning |
|---|---|
| `up[v][0]` | Parent of v |
| `up[v][1]` | 2nd ancestor |
| `up[v][2]` | 4th ancestor |
| `up[v][3]` | 8th ancestor |
| `up[v][4]` | 16th ancestor |

## 7.2 The Recurrence

The first ancestor is:

\[
up[v][0]=parent[v]
\]

To find the \(2^j\)-th ancestor, jump two times by \(2^{j-1}\). 🔄

\[
\boxed{
up[v][j]
=
up[up[v][j-1]][j-1]
}
\]

This recurrence is the heart of Binary Lifting. ❤️

## 7.3 Visualisation

Suppose:

```text
1
|
2
|
3
|
4
|
5
|
6
|
7
|
8
```

For node 8:

```text
up[8][0] = 7
up[8][1] = 6
up[8][2] = 4
up[8][3] = 1
```

Because:

```text
2^0 = 1
2^1 = 2
2^2 = 4
2^3 = 8
```

We can jump across ancestors using powers of two. 🚀

## 7.4 Finding the Number of Levels

We need enough powers of two to cover the maximum tree depth. 📏

A common choice is:

\[
LOG=\lceil\log_2(N)\rceil+1
\]

This is sufficient to represent jumps up to at least the tree size. 📌

## 7.5 Building the Ancestor Table

```text
For every node v:

up[v][0] = parent[v]

For j = 1 to LOG-1:

    up[v][j] =
        up[up[v][j-1]][j-1]
```

## 7.6 C++20 — Complete Binary Lifting LCA

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

class BinaryLiftingLCA {
private:
    int n;
    int LOG;

    std::vector<int> depth;
    std::vector<std::vector<int>> up;

    void dfs(
        int node,
        int parent,
        const std::vector<std::vector<int>>& tree
    ) {
        up[node][0] = parent;

        for (int j = 1; j < LOG; ++j) {
            up[node][j] =
                up[up[node][j - 1]][j - 1];
        }

        for (int neighbor : tree[node]) {
            if (neighbor == parent) {
                continue;
            }

            depth[neighbor] = depth[node] + 1;

            dfs(neighbor, node, tree);
        }
    }

public:
    BinaryLiftingLCA(
        const std::vector<std::vector<int>>& tree,
        int root
    ) {
        n = static_cast<int>(tree.size()) - 1;

        LOG = 1;

        while ((1LL << LOG) <= n) {
            ++LOG;
        }

        depth.assign(n + 1, 0);

        up.assign(
            n + 1,
            std::vector<int>(LOG, root)
        );

        up[root][0] = root;

        dfs(root, root, tree);
    }

    int kthAncestor(int node, int k) const {
        for (int j = 0; j < LOG; ++j) {
            if (k & (1LL << j)) {
                node = up[node][j];
            }
        }

        return node;
    }

    int lca(int u, int v) const {
        if (depth[u] < depth[v]) {
            std::swap(u, v);
        }

        int difference = depth[u] - depth[v];

        u = kthAncestor(u, difference);

        if (u == v) {
            return u;
        }

        for (int j = LOG - 1; j >= 0; --j) {
            if (up[u][j] != up[v][j]) {
                u = up[u][j];
                v = up[v][j];
            }
        }

        return up[u][0];
    }

    int distance(int u, int v) const {
        int ancestor = lca(u, v);

        return depth[u] + depth[v]
             - 2 * depth[ancestor];
    }
};

int main() {
    int n = 7;

    std::vector<std::vector<int>> tree(n + 1);

    std::vector<std::pair<int, int>> edges = {
        {1, 2},
        {1, 3},
        {2, 4},
        {2, 5},
        {3, 6},
        {3, 7}
    };

    for (auto [u, v] : edges) {
        tree[u].push_back(v);
        tree[v].push_back(u);
    }

    BinaryLiftingLCA lca(tree, 1);

    std::cout << lca.lca(4, 5) << '\n';
    std::cout << lca.lca(4, 6) << '\n';
    std::cout << lca.distance(4, 6) << '\n';

    return 0;
}
```

Output:

```text
2
1
4
```

The implementation uses recursive DFS, so an iterative preprocessing traversal is preferable for extremely deep trees. ⚠️

## 7.7 Understanding the Distance Formula

Suppose the LCA of nodes \(u\) and \(v\) is \(w\). 👑

The path between them goes:

```text
u → w → v
```

Distance from \(u\) to \(w\):

\[
depth[u]-depth[w]
\]

Distance from \(v\) to \(w\):

\[
depth[v]-depth[w]
\]

Add them:

\[
dist(u,v)
=
depth[u]-depth[w]
+
depth[v]-depth[w]
\]

Therefore:

\[
\boxed{
dist(u,v)=depth[u]+depth[v]-2depth[LCA(u,v)]
}
\]

## 7.8 Complexity

Preprocessing:

\[
\boxed{O(N\log N)}
\]

Memory:

\[
\boxed{O(N\log N)}
\]

LCA query:

\[
\boxed{O(\log N)}
\]

K-th ancestor query:

\[
\boxed{O(\log N)}
\]

This is extremely useful when we have many queries. 🚀

---

# 8. Euler Tour — Flattening a Tree 🔄

Now let's learn a beautiful transformation. 😭✨

A tree is hierarchical. 🌳

But arrays are easier to process using prefix sums, Fenwick Trees and Segment Trees. 📊

What if we could represent a tree using an array while preserving important subtree relationships? 🤔

That is one of the main ideas behind Euler Tour techniques. 🚀

## 8.1 What Is an Euler Tour?

In tree algorithms, the term Euler Tour is used for several DFS-based traversal representations. 📚

For this module, we primarily use a DFS entry/exit ordering that assigns every node a position in an array. 📍

The important property is:

**Every node's subtree becomes a contiguous interval in the flattened array.** 🎯

## 8.2 Example Tree

```text
              1
             / \
            2   3
           / \
          4   5
```

Suppose DFS visits nodes in this order:

```text
1 → 2 → 4 → 5 → 3
```

The flattened array becomes:

```text
Position:  0  1  2  3  4
Node:      1  2  4  5  3
```

## 8.3 Entry and Exit Times

For every node, record:

- `tin[v]`: the time when DFS enters node \(v\). 📍
- `tout[v]`: the final DFS time covered by its subtree. 📌

The subtree of node \(v\) corresponds to:

\[
\boxed{[tin[v],tout[v]]}
\]

using inclusive interval boundaries. 📐

## 8.4 Visualisation

```text
                    1
                  /   \
                 2     3
                / \
               4   5
```

DFS order:

```text
1, 2, 4, 5, 3
```

Flattened:

```text
Index:  0  1  2  3  4
Node:   1  2  4  5  3
```

Subtree of node 2:

```text
[2, 4, 5]
```

Its interval is:

```text
[1, 3]
```

Subtree of node 3:

```text
[3]
```

Its interval is:

```text
[4, 4]
```

The subtree of node 2 is now a continuous array segment. 🎯

## 8.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>

class EulerTour {
private:
    int timer = 0;

    std::vector<int> tin;
    std::vector<int> tout;
    std::vector<int> flat;

    void dfs(
        int node,
        int parent,
        const std::vector<std::vector<int>>& tree
    ) {
        tin[node] = timer;

        flat.push_back(node);
        ++timer;

        for (int neighbor : tree[node]) {
            if (neighbor == parent) {
                continue;
            }

            dfs(neighbor, node, tree);
        }

        tout[node] = timer - 1;
    }

public:
    EulerTour(
        const std::vector<std::vector<int>>& tree,
        int root
    ) {
        int n = static_cast<int>(tree.size()) - 1;

        tin.resize(n + 1);
        tout.resize(n + 1);

        dfs(root, 0, tree);
    }

    int entry(int node) const {
        return tin[node];
    }

    int exit(int node) const {
        return tout[node];
    }

    const std::vector<int>& flattened() const {
        return flat;
    }
};
```

## 8.6 Subtree Query Conversion

Suppose each node has a value:

```text
Node values:

1 → 10
2 → 20
3 → 30
4 → 40
5 → 50
```

Flattened values:

```text
[10, 20, 40, 50, 30]
```

Now the sum of subtree 2 is:

\[
20+40+50=110
\]

Using the Euler interval:

\[
sum(tin[2],tout[2])
\]

This can be answered using a prefix sum for static values or a Fenwick Tree / Segment Tree for suitable updates. 📊

## 8.7 Subtree Updates

Suppose we need to add 5 to every node in subtree 2. ➕

Instead of visiting every descendant, we can update the corresponding interval:

```text
[tin[2], tout[2]]
```

A lazy Segment Tree can support range updates and range queries efficiently. ⚡

The actual operation depends on whether we need subtree sums, point values, range minimum or another aggregate. 🧠

## 8.8 Complexity

DFS flattening:

\[
\boxed{O(N)}
\]

Memory:

\[
\boxed{O(N)}
\]

After flattening:

- Static subtree sum with prefix sums: O(1) per query after O(N) preprocessing. 📊
- Point update and subtree sum with Fenwick Tree: O(log N). ⚡
- Range update and range query with an appropriate lazy Segment Tree: typically O(log N). 🚀

---

# 9. Euler Tour for Ancestor Detection 👑

Euler entry and exit times also help determine whether one node is an ancestor of another. 🌳

For nodes \(u\) and \(v\), \(u\) is an ancestor of \(v\) if:

\[
\boxed{
tin[u]\leq tin[v]
\quad\text{and}\quad
tout[v]\leq tout[u]
}
\]

This assumes the inclusive subtree interval convention used above. 📌

## 9.1 Example

```text
              1
             / \
            2   3
           / \
          4   5
```

Node 2 is an ancestor of node 5. 👑

Its interval contains node 5's interval. 📦

But node 3 is not an ancestor of node 5. ❌

## 9.2 Why Does This Work?

DFS completely processes a node's descendants before finishing the node itself. 🔍

Therefore, every descendant receives an entry time and exit time inside the ancestor's DFS interval. 🧠

This is a powerful property for tree queries. 🚀

---

# 10. Tree Path Queries 🛤️

A tree has exactly one simple path between any two nodes. 🌳

This means path-related queries can be solved using LCA and other tree techniques. 🧠

## 10.1 Finding the Distance Between Nodes

We already derived:

\[
dist(u,v)=
depth[u]+depth[v]-2depth[LCA(u,v)]
\]

This works for an unweighted tree when each edge has cost 1. 📏

## 10.2 Finding the K-th Node on a Path

Suppose the path is:

```text
u → ... → LCA → ... → v
```

Let:

\[
w=LCA(u,v)
\]

Define:

\[
a=depth[u]-depth[w]
\]

This is the number of edges from \(u\) to the LCA. 📏

Total path length:

\[
d=a+depth[v]-depth[w]
\]

If \(k\leq a\), the answer is:

\[
k\text{-th ancestor of }u
\]

Otherwise, move upward from \(v\) by:

\[
d-k
\]

edges. 🔄

## 10.3 C++20 Implementation

Add this method to the Binary Lifting class:

```cpp
int kthNodeOnPath(int u, int v, int k) const {
    int w = lca(u, v);

    int leftDistance = depth[u] - depth[w];
    int rightDistance = depth[v] - depth[w];

    int totalDistance = leftDistance + rightDistance;

    if (k < 0 || k > totalDistance) {
        return -1;
    }

    if (k <= leftDistance) {
        return kthAncestor(u, k);
    }

    int stepsFromV = totalDistance - k;

    return kthAncestor(v, stepsFromV);
}
```

Here, \(k=0\) refers to node \(u\). 📌

The method returns `-1` if the requested position is outside the path. ⚠️

## 10.4 Complexity

LCA:

\[
O(\log N)
\]

Ancestor jump:

\[
O(\log N)
\]

Overall:

\[
\boxed{O(\log N)}
\]

---

# 11. Tree Dynamic Programming — Tree DP 🧠

Now let's enter one of the most important advanced topics. 🔥

Dynamic Programming means solving a complex problem by combining solutions to smaller subproblems and reusing their results. 🧩

In tree DP, the subproblems are usually associated with nodes or subtrees. 🌳

## 11.1 Understanding the Idea

Imagine every node asks its children:

**"What is the best answer you can calculate inside your own subtree?"** 🤔

The children return their answers. 📩

The parent combines those answers to calculate its own result. 🧠

This is the basic idea behind many tree DP algorithms. 🚀

## 11.2 Tree DP Structure

```text
                  ROOT
                   |
             Ask children
                   |
                   v
             Child answers
                   |
                   v
             Combine results
                   |
                   v
              Parent answer
                   |
                   v
              Final result
```

This process is commonly performed using DFS. 🔍

## 11.3 Example — Maximum Subtree Sum

Suppose every node has a value. 🔢

We need to calculate the sum of each subtree and find the maximum subtree sum. 🎯

Consider:

```text
              1(5)
             /    \
          2(3)    3(-2)
          / \
       4(4) 5(1)
```

The number inside parentheses represents the node's value. 📌

Subtree sums:

| Node | Subtree Sum |
|---|---:|
| 4 | 4 |
| 5 | 1 |
| 2 | 3 + 4 + 1 = 8 |
| 3 | -2 |
| 1 | 5 + 8 - 2 = 11 |

Maximum subtree sum:

\[
\boxed{11}
\]

## 11.4 Mathematical Recurrence

Let:

\[
dp[v]
\]

represent the sum of the subtree rooted at \(v\). 📌

Then:

\[
\boxed{
dp[v]=value[v]+\sum_{u\in children(v)}dp[u]
}
\]

The answer is:

\[
\max_{v\in V}dp[v]
\]

## 11.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

long long dfs(
    int node,
    int parent,
    const std::vector<std::vector<int>>& tree,
    const std::vector<long long>& value,
    long long& answer
) {
    long long sum = value[node];

    for (int neighbor : tree[node]) {
        if (neighbor == parent) {
            continue;
        }

        sum += dfs(
            neighbor,
            node,
            tree,
            value,
            answer
        );
    }

    answer = std::max(answer, sum);

    return sum;
}

int main() {
    int n = 5;

    std::vector<std::vector<int>> tree(n + 1);

    std::vector<std::pair<int, int>> edges = {
        {1, 2},
        {1, 3},
        {2, 4},
        {2, 5}
    };

    for (auto [u, v] : edges) {
        tree[u].push_back(v);
        tree[v].push_back(u);
    }

    std::vector<long long> value = {
        0, 5, 3, -2, 4, 1
    };

    long long answer = value[1];

    dfs(1, 0, tree, value, answer);

    std::cout << answer;

    return 0;
}
```

Output:

```text
11
```

## 11.6 Complexity

Each node is processed once. 🌳

Each edge is examined a constant number of times. 🔗

Therefore:

\[
\boxed{O(N)}
\]

Auxiliary space:

\[
O(N)
\]

including recursion stack and stored values. 📦

---

# 12. Tree DP Example — Maximum Independent Set 🧩

Now let's solve a more interesting problem. 😈

## 12.1 What Is an Independent Set?

An independent set is a collection of vertices where no two selected vertices are directly connected by an edge. 🔗

Consider:

```text
          1
         / \
        2   3
       / \
      4   5
```

If we select node 2, we cannot select nodes 1, 4 or 5. ⚠️

But we may select node 3 because it is not directly connected to node 2. 📌

## 12.2 Problem

Find the maximum number of nodes that can be selected without selecting two adjacent nodes. 🎯

## 12.3 Two States

For every node \(v\), calculate:

\[
dp[v][0]
\]

Maximum independent-set size in its subtree when \(v\) is not selected. 📌

And:

\[
dp[v][1]
\]

Maximum independent-set size in its subtree when \(v\) is selected. 📌

## 12.4 State Transition

### Case 1 — Do Not Select the Current Node

If the current node is not selected, each child may be selected or not selected. 🔄

Choose the better option independently for every child. 🧠

\[
\boxed{
dp[v][0]
=
\sum_{u\in children(v)}
\max(dp[u][0],dp[u][1])
}
\]

### Case 2 — Select the Current Node

If the current node is selected, none of its children can be selected. ⚠️

Therefore:

\[
\boxed{
dp[v][1]
=
1+\sum_{u\in children(v)}dp[u][0]
}
\]

Final answer:

\[
\boxed{
\max(dp[root][0],dp[root][1])
}
\]

## 12.5 Visual Example

```text
             1
            / \
           2   3
          / \
         4   5
```

One possible maximum independent set is:

```text
{1, 4, 5}
```

Another is:

```text
{2, 3}
```

Both contain three and two nodes respectively, so the first is optimal. 🎯

## 12.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

std::pair<int, int> treeDP(
    int node,
    int parent,
    const std::vector<std::vector<int>>& tree
) {
    int notSelected = 0;
    int selected = 1;

    for (int neighbor : tree[node]) {
        if (neighbor == parent) {
            continue;
        }

        auto [childNotSelected, childSelected] =
            treeDP(neighbor, node, tree);

        notSelected += std::max(
            childNotSelected,
            childSelected
        );

        selected += childNotSelected;
    }

    return {notSelected, selected};
}

int main() {
    int n = 5;

    std::vector<std::vector<int>> tree(n + 1);

    std::vector<std::pair<int, int>> edges = {
        {1, 2},
        {1, 3},
        {2, 4},
        {2, 5}
    };

    for (auto [u, v] : edges) {
        tree[u].push_back(v);
        tree[v].push_back(u);
    }

    auto [notSelected, selected] =
        treeDP(1, 0, tree);

    std::cout << std::max(
        notSelected,
        selected
    );

    return 0;
}
```

Output:

```text
3
```

## 12.7 Complexity

Every node and edge is processed a constant number of times. 🔍

Time:

\[
\boxed{O(N)}
\]

Auxiliary space:

\[
O(N)
\]

---

# 13. Tree DP — Maximum Weighted Independent Set 💰

Now suppose each node has a weight instead of simply contributing 1. 🔢

We want to select non-adjacent nodes with maximum total weight. 💰

The state definitions remain the same. 🧠

Let:

\[
dp[v][0]
\]

be the maximum weight when node \(v\) is excluded. 📌

Let:

\[
dp[v][1]
\]

be the maximum weight when node \(v\) is included. 📌

Transitions:

\[
dp[v][0]=
\sum_{u\in children(v)}
\max(dp[u][0],dp[u][1])
\]

\[
dp[v][1]=
weight[v]+\sum_{u\in children(v)}dp[u][0]
\]

The answer is:

\[
\max(dp[root][0],dp[root][1])
\]

This is a classic example of designing DP states around local constraints. 🧠

---

# 14. Rerooting DP — What If the Root Changes? 🔄

Now we reach a particularly interesting technique. 😭🔥

Most tree DP algorithms choose one root and calculate information from the bottom upwards. 🌳

But sometimes we need an answer for every possible root. 🤔

For example:

**For every node, calculate the sum of distances from that node to all other nodes.** 📏

Running a complete DFS from every node would take:

\[
O(N^2)
\]

for a tree. 😵

Rerooting DP solves many such problems in:

\[
O(N)
\]

or another near-linear complexity, depending on the transition. 🚀

## 14.1 Understanding Rerooting

Imagine the tree initially rooted at node 1. 👑

We calculate information for node 1. 🧠

Now imagine moving the root from node 1 to one of its children. 🔄

Can we update the answer without recomputing the entire tree? 🤔

That is the central idea of rerooting DP. 💡

## 14.2 Visualisation

```text
Initial Root:

             1
            / \
           2   3
          / \
         4   5
```

Now move the root:

```text
New Root:

             2
            / \
           1   4
          / \
         3   5
```

The underlying undirected tree has not changed. 🌳

Only the perspective used to calculate parent-child relationships has changed. 🔄

## 14.3 Classic Problem — Sum of Distances from Every Node

Given a tree, calculate:

\[
answer[v]=\sum_{u\in V}dist(v,u)
\]

for every vertex \(v\). 🎯

Let's solve it in two passes. 🚀

### Pass 1 — Calculate Subtree Sizes and Root Distance Sum

Choose node 1 as the initial root. 👑

Calculate:

- `subtree[v]`: number of nodes in the subtree of \(v\). 🌳
- `answer[1]`: sum of distances from root 1 to every node. 📏

The subtree size recurrence is:

\[
\boxed{
subtree[v]=1+\sum_{u\in children(v)}subtree[u]
}
\]

For the initial root:

\[
answer[1]=\sum_{v\in V}depth[v]
\]

### Pass 2 — Reroot Across Edges

Suppose we move the root from parent \(v\) to its child \(u\). 🔄

What changes? 🤔

Every node inside the subtree of \(u\) becomes one edge closer to the new root. 📉

Every node outside that subtree becomes one edge farther away. 📈

Let:

\[
N=total\ number\ of\ nodes
\]

And:

\[
S=subtree[u]
\]

The nodes inside the child subtree contribute a distance change of:

\[
-S
\]

The remaining nodes contribute:

\[
+(N-S)
\]

Therefore:

\[
answer[u]
=
answer[v]-S+(N-S)
\]

Simplify:

\[
\boxed{
answer[u]=answer[v]+N-2subtree[u]
}
\]

This is the rerooting formula. 🔥

## 14.4 Why Does This Formula Work?

Imagine the parent is the root. 👑

Now move the root one edge down to its child. 🔄

There are two groups of nodes:

```text
             PARENT
                |
              CHILD
             /     \
          GROUP A  GROUP B
```

For every node in the child's subtree:

```text
Distance decreases by 1
```

For every node outside the child's subtree:

```text
Distance increases by 1
```

Therefore:

\[
change=(N-S)-S
\]

\[
change=N-2S
\]

Hence:

\[
answer[child]=answer[parent]+N-2S
\]

The entire formula comes from counting how many distances increase and decrease. 🧠

## 14.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>

class RerootingDP {
private:
    int n;

    std::vector<std::vector<int>> tree;
    std::vector<int> subtree;
    std::vector<long long> answer;

    void dfs1(int node, int parent) {
        subtree[node] = 1;

        for (int neighbor : tree[node]) {
            if (neighbor == parent) {
                continue;
            }

            dfs1(neighbor, node);

            subtree[node] += subtree[neighbor];

            answer[1] +=
                static_cast<long long>(subtree[neighbor]);
        }
    }

    void dfs2(int node, int parent) {
        for (int neighbor : tree[node]) {
            if (neighbor == parent) {
                continue;
            }

            answer[neighbor] =
                answer[node]
                + n
                - 2LL * subtree[neighbor];

            dfs2(neighbor, node);
        }
    }

public:
    explicit RerootingDP(int nodes)
        : n(nodes),
          tree(nodes + 1),
          subtree(nodes + 1, 0),
          answer(nodes + 1, 0) {}

    void addEdge(int u, int v) {
        tree[u].push_back(v);
        tree[v].push_back(u);
    }

    std::vector<long long> solve(int root = 1) {
        if (root != 1) {
            // This implementation uses node 1 as its
            // initial root for the two-pass calculation.
            // The supplied tree must use node 1 as a valid node.
        }

        dfs1(1, 0);

        dfs2(1, 0);

        return answer;
    }
};

int main() {
    RerootingDP solver(5);

    solver.addEdge(1, 2);
    solver.addEdge(1, 3);
    solver.addEdge(2, 4);
    solver.addEdge(2, 5);

    auto answer = solver.solve();

    for (int i = 1; i <= 5; ++i) {
        std::cout << i << ": " << answer[i] << '\n';
    }

    return 0;
}
```

Output:

```text
1: 6
2: 5
3: 9
4: 8
5: 8
```

## 14.6 Complexity

First DFS:

\[
O(N)
\]

Second DFS:

\[
O(N)
\]

Total:

\[
\boxed{O(N)}
\]

Auxiliary space:

\[
\boxed{O(N)}
\]

## 14.7 A General Rerooting Framework

Not every rerooting problem uses the same formula. ⚠️

The general idea is:

1. Calculate information from children towards the root. 🌳
2. Calculate information that the parent contributes to each child. 🔄
3. Combine the contributions while excluding the child being processed. 🧠
4. Produce an answer for every possible root. 🎯

Many problems use a merge operation and a contribution-transfer function. ⚙️

For more complicated rerooting problems, prefix and suffix aggregates help calculate the contribution of all neighbours except one without repeatedly processing every neighbour. 🚀

---

# 15. Tree DP vs Rerooting DP ⚖️

These techniques are related, but they are not identical. 🧠

| Property | Tree DP | Rerooting DP |
|---|---|---|
| Main Perspective | Usually one fixed root | Every node can become the root |
| Main Direction | Often children to parent | Both directions |
| Common Traversals | Postorder DFS | Two or more DFS passes |
| Typical Goal | Calculate subtree information | Calculate answers for every root |
| Example | Maximum subtree sum | Sum of distances from every node |
| Complexity | Often O(N) | Often O(N), problem-dependent |

A useful mental distinction is:

**Tree DP asks what a node can learn from its descendants, while rerooting DP also teaches each node what information comes from outside its subtree.** 🧠

---

# 16. Advanced Tree Technique — Heavy-Light Decomposition ⚖️

Now let's explore a technique used for efficient path queries. 🚀

Suppose a tree has 100,000 nodes. 🌳

You need to answer queries asking for the sum of values along the path between two nodes. 📏

A straightforward solution might traverse the entire path for every query. 😭

In the worst case, one path may contain \(O(N)\) nodes. ⚠️

Heavy-Light Decomposition, commonly called HLD, breaks the tree into chains so that a path can be represented using a small number of intervals. 🔗

## 16.1 The Main Idea

For each node, choose one child with the largest subtree size. 📊

That edge is called a heavy edge. 💪

Other child edges are light edges. 🪶

```text
              1
             / \
            2   3
           / \
          4   5
```

If subtree 2 is larger than subtree 3, the edge:

```text
1 → 2
```

may be selected as heavy. 💪

The other edge is light. 🪶

## 16.2 Why Does This Help?

Along any root-to-leaf path, the number of light edges is at most:

\[
O(\log N)
\]

Why? 🤔

Whenever we move across a light edge, the subtree size at least approximately halves. 📉

A node cannot repeatedly enter subtrees that are at least half the previous size more than logarithmically many times. 🧠

Therefore, a path can be decomposed into:

\[
O(\log N)
\]

heavy-chain segments. 🚀

## 16.3 HLD Components

A typical implementation maintains:

| Array | Purpose |
|---|---|
| `parent[v]` | Parent of node |
| `depth[v]` | Depth of node |
| `subtree[v]` | Subtree size |
| `heavy[v]` | Heavy child |
| `head[v]` | Head of heavy chain |
| `pos[v]` | Flattened array position |

After decomposition, each heavy chain occupies a contiguous interval in a base array. 📊

A Segment Tree or Fenwick Tree can then process operations over those intervals. ⚡

## 16.4 Typical Complexity

With a Segment Tree:

- Build decomposition: \(O(N)\). 🌳
- Build Segment Tree: \(O(N)\). 📊
- Path query: typically \(O(\log^2 N)\). 🔍
- Point update: \(O(\log N)\). ⚡

The exact complexity depends on the query operation and underlying data structure. 📌

## 16.5 Where Is HLD Useful?

- Path sum queries. 🧮
- Path maximum queries. 📈
- Path minimum queries. 📉
- Dynamic node-value updates. 🔄
- Competitive programming. 🏆
- Tree-based network analysis. 🌐

HLD is an advanced technique, so first become comfortable with LCA, Euler Tour and Segment Trees. 🧠

---

# 17. Centroid Decomposition — An Advanced Preview 🌳

Centroid Decomposition is another powerful technique for solving complicated tree problems. 🚀

## 17.1 What Is a Centroid?

A centroid of a tree is a node whose removal leaves connected components containing at most:

\[
\frac{N}{2}
\]

vertices each. 📐

Every tree has at least one centroid, and it may have two. 🎯

## 17.2 Visualisation

Imagine removing a strategically selected node. ✂️

```text
               TREE
                 |
                 v
          Select a centroid
                 |
                 v
          Remove the centroid
                 |
          +------+------+
          |             |
          v             v
       Subtree A     Subtree B
          |             |
          v             v
      Find centroid  Find centroid
          |             |
          +------+------+
                 |
                 v
         Build decomposition
```

The resulting hierarchy is called the centroid decomposition tree. 🌳

## 17.3 Why Is It Useful?

It can solve problems involving:

- Counting pairs of nodes with a particular distance. 📏
- Finding nearest marked nodes. 📍
- Dynamic distance queries. 🔍
- Path-related counting problems. 🧮

Its balanced decomposition often leads to logarithmic decomposition depth. ⚡

## 17.4 Complexity

A typical centroid decomposition has:

\[
O(\log N)
\]

levels because each remaining component has at most half the previous size. 📉

The total construction and query complexity depend on the additional information stored and the problem being solved. ⚠️

This is an advanced specialisation topic, not a prerequisite for understanding ordinary tree DP. 🧠

---

# 18. Advanced Tree Algorithms — Comparison Table ⚖️

| Technique | Main Purpose | Typical Preprocessing | Typical Query / Operation |
|---|---|---:|---:|
| Basic DFS | Tree traversal | None | O(N) complete traversal |
| Tree Diameter | Longest tree path | O(N) | O(N) total |
| Basic LCA | Common ancestor | O(N) | O(H) |
| Binary Lifting | Ancestor and LCA queries | O(N log N) | O(log N) |
| Euler Tour | Flatten subtrees | O(N) | O(1) interval lookup |
| Tree DP | Subtree optimisation | O(N) | Often O(1) after DP |
| Rerooting DP | Answer for every root | Often O(N) | Often O(1) after DP |
| HLD | Efficient path queries | O(N) | Often O(log² N) |
| Centroid Decomposition | Advanced distance/path problems | Problem-dependent | Problem-dependent |

These are typical complexities for common implementations and should not be treated as universal guarantees for every possible variation. 📌

---

# 19. Choosing the Right Tree Algorithm 🧠

Let's train your problem-recognition skills. 🎯

| Problem Statement | Think About |
|---|---|
| Find common ancestor of two nodes | LCA |
| Find the K-th ancestor | Binary Lifting |
| Find distance between two nodes | LCA + Depth |
| Process an entire subtree as an interval | Euler Tour |
| Calculate maximum subtree sum | Tree DP |
| Select non-adjacent maximum-weight nodes | Tree DP |
| Calculate an answer for every possible root | Rerooting DP |
| Answer many path queries with updates | HLD |
| Count node pairs by distance | Centroid Decomposition or another suitable tree technique |
| Find the longest path in a tree | Tree Diameter |

The most important skill is recognising the structure of the question before choosing an algorithm. 💡

---

# 20. Real-World Systems Engineering Applications 🐧

Advanced tree algorithms are not limited to competitive programming. 💻

## 20.1 Filesystem Hierarchies 📁

Consider:

```text
/
├── home
│   └── user
│       ├── documents
│       └── downloads
├── etc
└── var
```

A filesystem naturally contains parent-child relationships. 🌳

Tree algorithms can help with:

- Directory traversal. 🔍
- Subtree size calculation. 📊
- Finding common directory ancestors. 👑
- Hierarchical permission analysis. 🔐
- Folder-size aggregation. 💾

For example, the LCA of two file nodes can identify their nearest common ancestor directory in a rooted directory tree. 📁

Real filesystems also contain symbolic links, mount points and other structures that can introduce cycles or cross-tree references, so they are not always simple trees in their complete representation. ⚠️

## 20.2 Linux and Android 🐧

Hierarchical structures appear in:

- Process parent-child relationships. ⚙️
- Device trees. 📱
- Configuration hierarchies. 📝
- Build dependency structures. 🔗
- Package metadata. 📦
- Compiler abstract syntax trees. 🧠

Understanding tree algorithms helps when exploring system software and large codebases. 🚀

## 20.3 Compiler Engineering ⚙️

Compilers use Abstract Syntax Trees to represent program structure. 🌳

Example:

```cpp
int result = a + b * c;
```

A simplified expression tree is:

```text
             =
           /   \
       result   +
               / \
              a   *
                 / \
                b   c
```

Tree traversals and tree transformations are fundamental to compiler design. 🧠

## 20.4 Build Systems

A build system may represent dependencies as a directed acyclic graph rather than a tree. 🔗

However, tree algorithms remain useful for hierarchical build plans and dependency substructures. 📦

Remember that a general dependency graph can have shared dependencies, so it should not automatically be treated as a tree. ⚠️

---

# 21. C++20 Engineering Practices for Tree Algorithms 💻

Advanced tree algorithms often process very large inputs. 📊

Good implementation practices matter. 🧠

## 21.1 Use `long long` for Large Sums

A subtree may contain many large values. 🔢

An `int` can overflow. ⚠️

Prefer:

```cpp
long long subtreeSum = 0;
```

when constraints justify it. 📌

## 21.2 Avoid Deep Recursive DFS When Necessary

A chain of 200,000 nodes may produce recursion depth close to 200,000. 😭

This can exceed the available call stack. ⚠️

For such cases, use iterative DFS with an explicit stack and process nodes in a suitable order. 🛡️

## 21.3 Understand Indexing Conventions

Some implementations use nodes:

```text
0 to N-1
```

Others use:

```text
1 to N
```

Choose one convention and use it consistently. 📌

## 21.4 Validate Inputs

Production-quality implementations should check:

- Node indices. 🔍
- Number of edges. 🔢
- Root validity. 👑
- Tree connectivity. 🔗
- Duplicate edges where relevant. ⚠️
- Input constraints. 📊

## 21.5 Test Special Cases

Important test structures include:

```text
Single node
```

```text
Two nodes
```

```text
Chain
```

```text
Star
```

```text
Balanced tree
```

```text
Highly unbalanced tree
```

Different structures reveal different bugs. 🐛

---

# 22. AKTU Examination Preparation 🎓

This module contains advanced material, but its foundational ideas are important for university-level understanding. 📚

## Important Theory Questions

1. Define a rooted tree and explain its terminology. 📝
2. Differentiate between depth and height. 📏
3. Explain the diameter of a tree. 🌳
4. Define Lowest Common Ancestor with an example. 👑
5. Explain the Binary Lifting technique. 🚀
6. Explain Euler Tour and subtree flattening. 🔄
7. Explain tree dynamic programming. 🧠
8. Explain the maximum independent-set problem on trees. 🧩
9. What is rerooting DP? 🔁
10. Explain Heavy-Light Decomposition. ⚖️
11. Explain centroid decomposition. 🌳
12. Explain applications of tree algorithms. 💻

## Important Complexity Questions

| Algorithm | Complexity |
|---|---|
| Tree DFS | O(N) |
| Tree Diameter using Two Traversals | O(N) |
| Basic LCA Preprocessing | O(N) |
| Basic LCA Query | O(H) |
| Binary Lifting Preprocessing | O(N log N) |
| Binary Lifting LCA Query | O(log N) |
| Euler Tour | O(N) |
| Standard Tree DP | Often O(N) |
| Distance-Sum Rerooting | O(N) |
| HLD Path Query with Segment Tree | O(log² N) |

### Examination Answer Structure

For a tree algorithm question, write:

1. Definition. 📝
2. Main idea. 💡
3. Diagram. 🌳
4. Algorithm steps. 🔢
5. Mathematical recurrence or formula. 📐
6. Worked example. 🧮
7. Time complexity. ⏱️
8. Space complexity. 💾
9. Applications. 🌍

---

# 23. GATE Preparation 🧠

Focus on understanding why the algorithms work. 📚

| Topic | Important Knowledge |
|---|---|
| Tree Properties | Edges, vertices and unique paths |
| Tree Traversal | DFS and BFS |
| Diameter | Longest path |
| LCA | Ancestor relationships |
| Binary Lifting | Powers of two |
| Euler Tour | DFS intervals |
| Tree DP | States and transitions |
| Rerooting | Distance contribution changes |
| HLD | Heavy and light edges |

### Important Mathematical Questions

1. How many edges does a tree with \(N\) vertices contain? 🌳
2. What is the maximum depth of a tree with \(N\) vertices? 📏
3. How many binary-lifting levels are sufficient? 🔢
4. Derive the LCA distance formula. 🧮
5. Derive the rerooting distance-sum formula. 🔄
6. Why does every subtree form a contiguous Euler interval? 📊
7. Why are there only logarithmically many light edges on a root-to-leaf path in HLD? ⚖️

---

# 24. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Tree Fundamentals and Properties | 10 |
| Diameter and Distance | 10 |
| LCA and Parent Queries | 15 |
| Binary Lifting | 15 |
| Euler Tour and Subtree Queries | 15 |
| Tree DP | 20 |
| Rerooting DP | 15 |
| Heavy-Light Decomposition | 10 |
| Centroid Decomposition | 10 |
| Integrated Tree Challenges | 10 |
| **Total** | **130** |

These are suggested practice targets, not a claim that all possible tree problems are included. 📌

## Suggested Difficulty Progression

| Level | Focus |
|---|---|
| Easy | Tree properties, DFS and subtree sizes |
| Medium | Diameter, LCA and Euler Tour |
| Hard | Binary Lifting, tree DP and rerooting |
| Advanced | HLD, centroid decomposition and integrated queries |

---

# 25. Engineering Project — TreeCore 🌳

Now let's turn theory into an actual engineering project. 🚀

## Project Name

**TreeCore — Advanced Tree Query and Analysis Engine**

## Objective

Build a reusable C++20 library that supports advanced tree operations. 💻

## Component 1 — Tree Representation

Implement:

- Adjacency-list representation. 🔗
- Parent and depth calculation. 📍
- Subtree size calculation. 🌳
- Iterative DFS. 🔍
- BFS. 🚶

## Component 2 — Tree Analysis

Implement:

- Tree diameter. 📏
- Node height. 📐
- Subtree sum. 🧮
- Tree distance. 📍
- Ancestor detection. 👑

## Component 3 — LCA Engine

Implement:

- Basic LCA. 👑
- Binary Lifting. 🚀
- K-th ancestor. 🪜
- Distance queries. 📏
- K-th node on a path. 🛤️

## Component 4 — Euler Tour Engine

Implement:

- Entry and exit times. ⏱️
- Flattened tree representation. 🔄
- Subtree range queries. 📊
- Subtree updates. ⚡

## Component 5 — Dynamic Programming Engine

Implement:

- Maximum subtree sum. 🧮
- Maximum independent set. 🧩
- Tree matching fundamentals. 🔗
- Rerooting distance sums. 🔁
- Additional rerooting problems. 🧠

## Component 6 — Advanced Path Queries

Implement:

- Heavy-Light Decomposition. ⚖️
- Segment Tree integration. 📊
- Path sum queries. 🧮
- Path maximum queries. 📈

## Project Evaluation

| Component | Weight |
|---|---:|
| Algorithm Correctness | 25% |
| Mathematical Understanding | 20% |
| Code Quality | 15% |
| Complexity Analysis | 15% |
| Testing and Debugging | 15% |
| Documentation | 10% |

---

# 26. Thinking Skills Laboratory 🧠

Let's test whether you can reason about trees rather than simply memorising formulas. 😈

## Challenge 1 — Tree Edges

A tree contains 25 vertices. 🌳

How many edges does it contain? 🤔

**Answer:**

\[
E=N-1
\]

\[
E=25-1
\]

\[
\boxed{24}
\]

## Challenge 2 — LCA

Consider:

```text
              1
             / \
            2   3
           / \   \
          4   5   6
```

Find:

\[
LCA(4,5)
\]

**Answer:**

Both nodes have node 2 as their deepest common ancestor. 👑

\[
\boxed{2}
\]

## Challenge 3 — Distance

Using the same tree, calculate:

\[
dist(4,6)
\]

The LCA is node 1. 👑

Depths:

\[
depth[4]=2
\]

\[
depth[6]=2
\]

Therefore:

\[
dist(4,6)=2+2-2(0)
\]

\[
\boxed{4}
\]

## Challenge 4 — Subtree Size

Consider:

```text
          1
         / \
        2   3
       / \
      4   5
```

What is the subtree size of node 2? 🤔

**Answer:**

Its subtree contains:

```text
2, 4, 5
```

Therefore:

\[
\boxed{3}
\]

## Challenge 5 — Tree DP

A node has value 5 and its children have subtree DP values 3 and 7. 🧮

What is its subtree sum? 🤔

**Answer:**

\[
dp[v]=5+3+7
\]

\[
\boxed{15}
\]

## Challenge 6 — Rerooting

A tree contains 10 nodes. 🌳

The subtree of child \(u\) contains 4 nodes. 🔢

If the current root's distance sum is 30, what is the distance sum after moving the root to \(u\)? 🤔

**Answer:**

\[
answer[u]=answer[v]+N-2S
\]

\[
=30+10-2(4)
\]

\[
=30+10-8
\]

\[
\boxed{32}
\]

## Challenge 7 — Binary Lifting

What does:

\[
up[v][3]
\]

represent? 🤔

**Answer:**

It represents the ancestor reached after moving:

\[
2^3=8
\]

edges upward from node \(v\). 🪜

---

# 27. Mini Assessment 📝

### Q1

How many edges does a tree with \(N\) nodes contain? 🌳

A. N  
B. N + 1  
C. N - 1  
D. 2N  

### Q2

What does LCA represent? 👑

A. Largest Connected Array  
B. Lowest Common Ancestor  
C. Longest Common Array  
D. Lowest Connected Algorithm  

### Q3

What is the purpose of Binary Lifting? 🚀

A. Sorting tree nodes  
B. Fast ancestor and LCA queries  
C. Deleting tree leaves  
D. Finding graph cycles  

### Q4

What is the typical preprocessing complexity of Binary Lifting? 📊

A. O(N)  
B. O(log N)  
C. O(N log N)  
D. O(N²)  

### Q5

What is the main property of subtree flattening using DFS entry times? 🔄

A. Every subtree becomes a contiguous interval  
B. Every node becomes a root  
C. Every edge disappears  
D. Every leaf gets the same index  

### Q6

Which technique calculates answers for every possible root? 🌳

A. Binary Search  
B. Rerooting DP  
C. Heap Sort  
D. KMP  

### Q7

What is the maximum independent set condition? 🧩

A. Every node must be selected  
B. No two selected vertices are adjacent  
C. Only leaf nodes can be selected  
D. The root must always be selected  

### Q8

What does Heavy-Light Decomposition do? ⚖️

A. Divides a tree into heavy and light chains  
B. Converts a tree into a linked list  
C. Sorts tree nodes by value  
D. Removes all leaf nodes  

### Answer Key

| Question | Answer |
|---|---|
| Q1 | C |
| Q2 | B |
| Q3 | B |
| Q4 | C |
| Q5 | A |
| Q6 | B |
| Q7 | B |
| Q8 | A |

---

# 28. Module 33 Completion Checklist ✅

## Tree Foundations

- [ ] Understand rooted trees.
- [ ] Understand parent-child relationships.
- [ ] Understand depth and height.
- [ ] Understand subtree size.
- [ ] Understand the unique path property.
- [ ] Implement tree DFS and BFS.

## Tree Analysis

- [ ] Calculate tree diameter.
- [ ] Calculate distances.
- [ ] Understand tree eccentricity.
- [ ] Understand subtree aggregation.

## LCA

- [ ] Understand the LCA definition.
- [ ] Implement basic parent-climbing LCA.
- [ ] Understand binary lifting.
- [ ] Construct the ancestor table.
- [ ] Implement K-th ancestor.
- [ ] Implement LCA queries.
- [ ] Calculate distance using LCA.
- [ ] Find the K-th node on a path.

## Euler Tour

- [ ] Understand DFS entry and exit times.
- [ ] Flatten a tree.
- [ ] Convert subtrees into intervals.
- [ ] Perform ancestor detection.
- [ ] Integrate Fenwick Tree or Segment Tree.

## Tree DP

- [ ] Understand DP states.
- [ ] Design tree DP transitions.
- [ ] Implement subtree sum.
- [ ] Solve maximum independent set.
- [ ] Understand weighted tree DP.

## Rerooting DP

- [ ] Understand the root-changing idea.
- [ ] Calculate subtree sizes.
- [ ] Derive the distance-sum formula.
- [ ] Implement two-pass rerooting.
- [ ] Understand more general rerooting transitions.

## Advanced Techniques

- [ ] Understand Heavy-Light Decomposition.
- [ ] Understand centroid decomposition.
- [ ] Understand tree path queries.
- [ ] Connect tree algorithms with range-query structures.

## Engineering

- [ ] Complete TreeCore.
- [ ] Write automated tests.
- [ ] Test highly unbalanced trees.
- [ ] Avoid recursion-stack problems.
- [ ] Analyse time and memory complexity.
- [ ] Document implementation assumptions.

---

# 29. Final Mental Model — The Tree Algorithm Universe 🧠

Let's put everything into one map. 🚀

```text
                  ADVANCED TREE ALGORITHMS
                            |
          +-----------------+------------------+
          |                 |                  |
          v                 v                  v
       TREE CORE           LCA              TREE DP
          |                 |                  |
          |                 |                  |
       DFS / BFS       Binary Lifting      Subtree DP
       Depth / Height  Parent Jumping      State Design
       Subtree Size    Distance Query      Optimisation
       Diameter        Path Queries
          |                 |                  |
          +-----------------+------------------+
                            |
                            v
                       EULER TOUR
                            |
                     Flatten the Tree
                            |
                            v
                   Subtree Range Queries
                            |
                            v
                       REROOTING DP
                            |
                     Change Root View
                            |
                            v
                  HEAVY-LIGHT DECOMPOSITION
                            |
                      Path Segments
                            |
                            v
                   ADVANCED TREE SYSTEMS
```

## Remember These Core Ideas ❤️

| Technique | Mental Model |
|---|---|
| Tree Diameter | Find the two farthest endpoints |
| LCA | Find the deepest shared ancestor |
| Binary Lifting | Jump upward using powers of two |
| Euler Tour | Turn subtree relationships into array intervals |
| Tree DP | Combine answers from child subtrees |
| Rerooting DP | Recalculate answers from every possible root |
| HLD | Break a tree path into a small number of heavy-chain segments |
| Centroid Decomposition | Repeatedly divide a tree around balanced centres |

The biggest lesson of this module is that **a tree is not just a structure to traverse; it is a structure whose relationships can be mathematically reorganised to answer complex questions efficiently.** 🧠

---

# Module 33 — Advanced Tree Algorithms 🌳

**Stage:** VII — Advanced Concepts  
**Track:** Advanced Algorithmic Concepts  
**Priority:** High 🔴  
**Next Module:** Module 34 — Advanced Graph Algorithms 🕸️

> **Your next engineering challenge:** Stop thinking of a tree as a collection of nodes, and start thinking of it as a system of relationships that can be queried, transformed and optimised. 🚀
