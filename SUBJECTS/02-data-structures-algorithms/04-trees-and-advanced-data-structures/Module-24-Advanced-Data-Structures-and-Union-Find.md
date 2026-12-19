# Module 24 — Advanced Data Structures & Union-Find 🔗

> **Stage IV — Trees & Advanced Data Structures** 🌳  
> **Primary Language:** C++20 💻  
> **Secondary Language:** Python 🐍  
> **Learning Level:** Beginner → Intermediate → Advanced 🚀  
> **Prerequisites:** Module 20 — Binary Trees & Tree Traversals; Module 21 — Binary Search Trees & Ordered Structures; Module 22 — Balanced Trees, Tries & Range Query Structures; Module 23 — Heaps & Priority Queues.

---

# 🧭 0. Welcome to the World of Advanced Data Structures

Imagine you have 10 computers connected through a network. 🌐

Initially, every computer works independently.

Then connections start appearing:

```text
Computer A ←→ Computer B
Computer C ←→ Computer D
Computer E ←→ Computer F
```

Now A and B belong to one connected group, C and D belong to another, and E and F belong to a third.

Suddenly, another connection appears:

```text
Computer B ←→ Computer C
```

Now three computers groups become one larger group:

```text
A ←→ B ←→ C ←→ D
```

You are asked:

- Are A and D connected?
- Are A and E connected?
- How many separate groups exist?
- What happens if two groups are connected?
- Can we determine connectivity efficiently?

This is a classic **dynamic connectivity problem**.

The data structure that solves this problem efficiently is called:

**Disjoint Set Union (DSU)**, also known as **Union-Find**.

But this module goes beyond DSU.

We will also study several advanced data-structure concepts that help solve problems involving relationships, connectivity, grouping, optimisation and efficient information management.

## 🎯 Learning Objectives

By completing this module, you should be able to:

- Understand disjoint sets.
- Understand the Union-Find data structure.
- Implement Find and Union operations.
- Understand path compression.
- Understand union by rank.
- Understand union by size.
- Count connected components.
- Detect cycles in undirected graphs using DSU.
- Apply DSU to Kruskal's Minimum Spanning Tree algorithm.
- Understand offline connectivity queries.
- Understand rollback DSU at a conceptual and implementation level.
- Understand DSU limitations.
- Explore advanced data-structure design patterns.
- Build practical connectivity and grouping systems.

---

# 🗺️ 1. Module Roadmap

| Chapter | Topic | Learning Objective |
|---|---|---|
| 01 | Introduction to Advanced Data Structures | Understand why specialised structures exist |
| 02 | Sets, Partitions and Equivalence Relations | Build the mathematical foundation |
| 03 | Disjoint Set Union Fundamentals | Understand Union-Find |
| 04 | Find Operation | Identify the representative of a set |
| 05 | Union Operation | Merge two sets |
| 06 | Path Compression | Optimise Find |
| 07 | Union by Rank | Optimise merging |
| 08 | Union by Size | Maintain component sizes |
| 09 | Complete DSU Implementation in C++20 | Build a reusable implementation |
| 10 | DSU Complexity Analysis | Understand amortised complexity |
| 11 | Connected Components and Cycle Detection | Apply DSU to graphs |
| 12 | Kruskal's Minimum Spanning Tree | Use DSU in graph optimisation |
| 13 | Offline Connectivity Queries | Solve connectivity problems efficiently |
| 14 | Rollback DSU | Understand reversible operations |
| 15 | Advanced DSU Applications | Explore practical problem-solving patterns |
| 16 | DSU Limitations and Alternatives | Understand when DSU is unsuitable |
| 17 | Advanced Data-Structure Design Patterns | Connect DSU with other structures |
| 18 | Correctness, Testing and Debugging | Build reliable implementations |
| 19 | Engineering Laboratory and Assessments | Apply the concepts in projects |

---

# 📖 CHAPTER 01 — Introduction to Advanced Data Structures

## 1.1 Why Do We Need Advanced Data Structures?

Imagine you have 1,000,000 records.

You need to:

- Group related records.
- Merge groups.
- Identify relationships.
- Answer repeated queries.
- Track changes efficiently.

A simple array can store the information.

A linked list can connect elements.

A tree can organise hierarchical information.

A Heap can manage priorities.

But not every problem is about storing values in a particular order.

Some problems are about **relationships between objects**.

Examples:

| Problem | Relationship |
|---|---|
| Computer network | Which computers are connected? |
| Social network | Which users belong to the same connected group? |
| Road network | Which cities are connected? |
| Image processing | Which neighbouring pixels form a region? |
| Clustering | Which objects belong to the same group? |
| Dependency analysis | Which components are connected? |

These problems often require structures that manage groups efficiently.

## 1.2 What Makes a Data Structure Advanced?

An advanced data structure is not necessarily one with complicated code.

It is a structure designed to solve a specific class of problems efficiently.

For example:

- Heap: efficiently manages minimum or maximum priority.
- Segment Tree: efficiently manages range queries and updates.
- Trie: efficiently manages prefix-based strings.
- DSU: efficiently manages disjoint groups and merging.

The important engineering skill is recognising which structure matches the problem.

---

# 📖 CHAPTER 02 — Sets, Partitions and Equivalence Relations

Before writing DSU code, we need to understand what a set is.

## 2.1 What is a Set?

A set is a collection of distinct elements.

Example:

\[
A=\{1,2,3\}
\]

Another set:

\[
B=\{4,5,6\}
\]

The elements of a set do not need to be arranged in any particular order.

## 2.2 What Are Disjoint Sets?

Two sets are disjoint if they have no common elements.

Mathematically:

\[
A\cap B=\varnothing
\]

Example:

```text
Set A = {1, 2, 3}

Set B = {4, 5, 6}
```

There are no common elements.

Therefore, A and B are disjoint.

But:

```text
Set A = {1, 2, 3}

Set B = {3, 4, 5}
```

These are not disjoint because both contain 3.

## 2.3 What is a Partition?

A partition divides a collection into non-empty, mutually disjoint subsets whose union is the original collection.

Suppose:

\[
U=\{1,2,3,4,5,6\}
\]

A valid partition:

```text
S1 = {1, 2}
S2 = {3, 4}
S3 = {5, 6}
```

Every element belongs to exactly one group.

No element appears in multiple groups.

And:

\[
S_1\cup S_2\cup S_3=U
\]

This is exactly the type of organisation DSU maintains.

## 2.4 What is an Equivalence Relation?

An equivalence relation is a relationship satisfying three mathematical properties.

### Property 1 — Reflexive

Every element is related to itself.

\[
a\sim a
\]

Example:

A computer is in the same connected group as itself.

### Property 2 — Symmetric

If A is related to B, then B is related to A.

\[
a\sim b\Rightarrow b\sim a
\]

If two computers are connected through an undirected network, connectivity works in both directions.

### Property 3 — Transitive

If A is related to B, and B is related to C, then A is related to C.

\[
a\sim b,\quad b\sim c
\Rightarrow a\sim c
\]

If A can reach B, and B can reach C, then A can reach C.

## 2.5 Why Is This Relevant to DSU?

DSU maintains groups that represent equivalence classes.

When two groups are merged, their members become part of the same equivalence class.

For example:

```text
Initially:

{1} {2} {3} {4}
```

After merging 1 and 2:

```text
{1, 2} {3} {4}
```

After merging 2 and 3:

```text
{1, 2, 3} {4}
```

Now 1, 2 and 3 belong to the same group.

This is the mathematical foundation of Union-Find.

---

# 📖 CHAPTER 03 — Disjoint Set Union Fundamentals

## 3.1 What is DSU?

Disjoint Set Union is a data structure that maintains a collection of disjoint sets and supports two fundamental operations:

1. Find.
2. Union.

### Find

Determines which set an element belongs to.

### Union

Combines two different sets into one set.

DSU is also called:

- Union-Find.
- Disjoint Set Data Structure.
- Merge-Find Set.

## 3.2 Real-Life Analogy

Imagine students forming teams for a competition. 🧑‍🤝‍🧑

Initially:

```text
Student 1 → Team 1
Student 2 → Team 2
Student 3 → Team 3
Student 4 → Team 4
```

Now students 1 and 2 form a team.

```text
Team A = {1, 2}
```

Then students 3 and 4 form another team.

```text
Team B = {3, 4}
```

Finally, both teams merge.

```text
Team C = {1, 2, 3, 4}
```

DSU manages these groups efficiently.

## 3.3 Initial State

Suppose we have five elements:

```text
0, 1, 2, 3, 4
```

Initially, every element belongs to its own set.

```text
{0} {1} {2} {3} {4}
```

Each element is its own representative.

A representative is the element used to identify a set.

## 3.4 Parent Array

DSU commonly uses an array called `parent`.

Initially:

```text
Index:   0  1  2  3  4
Parent:  0  1  2  3  4
```

Every element points to itself.

In other words:

\[
parent[i]=i
\]

This means every element is currently the root of its own set.

## 3.5 Visual Representation

```text
       0       1       2       3       4
       |       |       |       |       |
     Root    Root    Root    Root    Root
```

Each element represents a separate component.

---

# 📖 CHAPTER 04 — Find Operation

## 4.1 What Does Find Do?

Find identifies the representative of the set containing an element.

Consider:

```text
        1
       /
      2
     /
    3
```

Suppose:

```text
parent[3] = 2
parent[2] = 1
parent[1] = 1
```

If we call:

```cpp
find(3);
```

We follow the parent links:

```text
3 → 2 → 1
```

Since:

```text
parent[1] = 1
```

1 is the root.

Therefore:

\[
Find(3)=1
\]

## 4.2 Root Identification

A node is a root if:

\[
parent[x]=x
\]

This condition is the stopping point of Find.

## 4.3 Basic Recursive Find

```cpp
int find(int x) {

    if (parent[x] == x) {
        return x;
    }

    return find(parent[x]);
}
```

This implementation follows parent pointers until reaching the root.

## 4.4 Iterative Find

```cpp
int find(int x) {

    while (parent[x] != x) {

        x = parent[x];
    }

    return x;
}
```

Both versions perform the same logical operation.

However, neither version automatically guarantees a shallow tree.

A poor sequence of unions can create long parent chains.

We need optimisation.

---

# 📖 CHAPTER 05 — Union Operation

## 5.1 What Does Union Do?

Union combines two sets into one.

Suppose:

```text
{1, 2}    {3, 4}
```

We want to merge the sets containing 1 and 3.

The result:

```text
{1, 2, 3, 4}
```

## 5.2 Union Strategy

The operation:

1. Find the representative of the first element.
2. Find the representative of the second element.
3. If both representatives are equal, the elements are already connected.
4. Otherwise, connect one representative to the other.

## 5.3 Example

Initial:

```text
parent = [0, 1, 2, 3, 4]
```

Perform:

```cpp
unionSets(0, 1);
```

Find representatives:

```text
Find(0) = 0
Find(1) = 1
```

Connect 1 to 0:

```text
parent = [0, 0, 2, 3, 4]
```

Now:

```text
0
|
1
```

Next:

```cpp
unionSets(2, 3);
```

Result:

```text
parent = [0, 0, 2, 2, 4]
```

Next:

```cpp
unionSets(1, 3);
```

Find:

```text
Find(1) = 0
Find(3) = 2
```

Merge:

```text
parent = [0, 0, 0, 2, 4]
```

Conceptually:

```text
        0
       / \
      1   2
           |
           3
```

Elements 0, 1, 2 and 3 belong to the same set.

Element 4 remains separate.

## 5.4 Basic Union Implementation

```cpp
void unionSets(int a, int b) {

    int rootA = find(a);

    int rootB = find(b);

    if (rootA == rootB) {
        return;
    }

    parent[rootB] = rootA;
}
```

This works logically.

But there is an efficiency problem.

## 5.5 The Problem With Naive Union

Imagine repeatedly connecting elements in a way that creates a chain:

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
```

Finding the representative of 6 requires following many parent links.

The worst-case Find complexity can become:

\[
O(N)
\]

We need smarter merging.

---

# 📖 CHAPTER 06 — Path Compression

This is one of the most important DSU optimisations.

## 6.1 What is Path Compression?

Path compression is an optimisation that makes every node visited during Find point directly to the root.

Instead of maintaining a long chain, we flatten it.

## 6.2 Before Compression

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
```

Find(5) follows:

```text
5 → 4 → 3 → 2 → 1
```

The root is 1.

## 6.3 After Compression

```text
          1
       / / \ \
      2 3  4  5
```

All visited nodes now point directly to 1.

The next Find operation becomes much faster.

## 6.4 Mathematical Idea

Instead of merely returning:

\[
Find(x)=Find(parent[x])
\]

We also update:

\[
parent[x]=Find(parent[x])
\]

This is the key.

## 6.5 Recursive Path Compression

```cpp
int find(int x) {

    if (parent[x] == x) {
        return x;
    }

    return parent[x] = find(parent[x]);
}
```

Understand this line:

```cpp
parent[x] = find(parent[x]);
```

It does two things:

1. Finds the root.
2. Updates the current node's parent to that root.

## 6.6 Step-by-Step Example

Initially:

```text
5 → 4 → 3 → 2 → 1
```

Call:

```cpp
find(5);
```

Recursive calls:

```text
find(5)
  find(4)
    find(3)
      find(2)
        find(1)
```

Node 1 is the root.

Now recursion returns.

Updates:

```text
parent[2] = 1
parent[3] = 1
parent[4] = 1
parent[5] = 1
```

Final structure:

```text
        1
     / / \ \
    2 3  4  5
```

## 6.7 Why Is It So Powerful?

Without path compression, the same nodes may repeatedly require long traversals.

With path compression, previously visited paths become flatter.

This dramatically improves performance over a sequence of operations.

---

# 📖 CHAPTER 07 — Union by Rank

Path compression improves Find.

But we can also make Union smarter.

## 7.1 What is Rank?

Rank is a value used to guide merging.

It is an upper-bound measure related to the tree height.

In the standard union-by-rank algorithm:

- Initially, every root has rank 0.
- Attach the lower-rank tree below the higher-rank tree.
- If both ranks are equal, choose one root and increase its rank by 1.

Important:

After path compression, rank should not be treated as the exact current height.

It is a balancing heuristic.

## 7.2 Why Does Rank Matter?

Consider two trees:

```text
Tree A              Tree B

   1                   5
  / \                 /
 2   3               6
```

Suppose Tree A has a higher rank.

If we attach A below B, the combined tree may become unnecessarily deep.

Instead, attach the shorter-rank tree under the higher-rank root.

This helps control depth.

## 7.3 Union by Rank Rules

Let:

```text
rootA = Find(a)
rootB = Find(b)
```

Three cases:

### Case 1 — Rank A Is Smaller

\[
rank[rootA]<rank[rootB]
\]

Attach A under B.

```cpp
parent[rootA] = rootB;
```

### Case 2 — Rank B Is Smaller

\[
rank[rootB]<rank[rootA]
\]

Attach B under A.

```cpp
parent[rootB] = rootA;
```

### Case 3 — Equal Rank

Attach one root below the other.

Increase the new root's rank:

```cpp
parent[rootB] = rootA;

rank[rootA]++;
```

## 7.4 C++ Implementation

```cpp
void unionSets(int a, int b) {

    int rootA = find(a);

    int rootB = find(b);

    if (rootA == rootB) {
        return;
    }

    if (rank[rootA] < rank[rootB]) {

        parent[rootA] = rootB;

    }
    else if (rank[rootA] > rank[rootB]) {

        parent[rootB] = rootA;

    }
    else {

        parent[rootB] = rootA;

        rank[rootA]++;
    }
}
```

This assumes that Find uses path compression.

---

# 📖 CHAPTER 08 — Union by Size

There is another popular balancing strategy.

Instead of storing rank, store the size of every set.

## 8.1 What is Union by Size?

Each root stores the number of elements belonging to its set.

When two sets are merged:

- Attach the smaller set below the larger set.
- Add the smaller set's size to the larger set's size.

## 8.2 Example

Suppose:

```text
Set A = {1, 2, 3, 4}

Size A = 4
```

And:

```text
Set B = {5, 6}

Size B = 2
```

Merge them.

Attach B under A.

```text
Set A = {1, 2, 3, 4, 5, 6}

Size A = 6
```

## 8.3 C++ Implementation

```cpp
void unionSets(int a, int b) {

    int rootA = find(a);

    int rootB = find(b);

    if (rootA == rootB) {
        return;
    }

    if (size[rootA] < size[rootB]) {
        swap(rootA, rootB);
    }

    parent[rootB] = rootA;

    size[rootA] += size[rootB];
}
```

The size of a non-root node is no longer needed for component-size queries.

The authoritative component size is stored at the root.

## 8.4 Rank Versus Size

| Property | Union by Rank | Union by Size |
|---|---|---|
| Stored information | Rank | Component size |
| Merge strategy | Lower rank under higher rank | Smaller set under larger set |
| Balancing | Yes | Yes |
| Component-size query | Not directly supported | Directly supported at root |
| Path compression | Compatible | Compatible |

Both strategies achieve excellent amortised performance when combined with path compression.

---

# 📖 CHAPTER 09 — Complete DSU Implementation in C++20

Now let's combine everything.

We will implement:

- Parent array.
- Component size.
- Path compression.
- Union by size.
- Connectivity checking.
- Component counting.
- Component-size queries.

## 9.1 Complete Implementation

```cpp
#include <iostream>
#include <vector>
#include <numeric>
#include <stdexcept>
using namespace std;

class DSU {

private:

    vector<int> parent;

    vector<int> componentSize;

    int components;

public:

    DSU(int n)
        : parent(n),
          componentSize(n, 1),
          components(n) {

        iota(parent.begin(), parent.end(), 0);
    }

    int find(int x) {

        if (x < 0 ||
            x >= static_cast<int>(parent.size())) {

            throw out_of_range("Invalid element");
        }

        if (parent[x] != x) {

            parent[x] = find(parent[x]);
        }

        return parent[x];
    }

    bool unite(int a, int b) {

        int rootA = find(a);

        int rootB = find(b);

        if (rootA == rootB) {
            return false;
        }

        if (componentSize[rootA] <
            componentSize[rootB]) {

            swap(rootA, rootB);
        }

        parent[rootB] = rootA;

        componentSize[rootA] +=
            componentSize[rootB];

        components--;

        return true;
    }

    bool connected(int a, int b) {

        return find(a) == find(b);
    }

    int getSize(int x) {

        return componentSize[find(x)];
    }

    int countComponents() const {

        return components;
    }
};

int main() {

    DSU dsu(6);

    dsu.unite(0, 1);

    dsu.unite(2, 3);

    dsu.unite(4, 5);

    dsu.unite(1, 2);

    cout << boolalpha;

    cout << dsu.connected(0, 3) << '\n';

    cout << dsu.connected(0, 5) << '\n';

    cout << dsu.countComponents() << '\n';

    cout << dsu.getSize(0) << '\n';

    return 0;
}
```

## 9.2 Output

```text
true
false
2
4
```

## 9.3 Understanding the Output

Initially:

```text
{0} {1} {2} {3} {4} {5}
```

After:

```cpp
unite(0, 1);
unite(2, 3);
unite(4, 5);
```

We have:

```text
{0,1} {2,3} {4,5}
```

After:

```cpp
unite(1, 2);
```

We have:

```text
{0,1,2,3} {4,5}
```

Therefore:

```cpp
connected(0, 3)
```

returns true.

But:

```cpp
connected(0, 5)
```

returns false.

The total number of components is 2.

The component containing 0 has four elements.

---

# 📖 CHAPTER 10 — DSU Complexity Analysis

This is a very important topic for GATE and algorithm analysis.

## 10.1 Naive DSU

Without balancing and path compression:

A parent chain can become very long.

Worst-case Find:

\[
O(N)
\]

Union also depends on the cost of Find.

## 10.2 Union by Rank or Size

Balancing prevents arbitrary growth of tree height.

Without path compression, the tree height is:

\[
O(\log N)
\]

## 10.3 Path Compression + Union by Rank/Size

When both optimisations are used together, the amortised complexity per operation is:

\[
O(\alpha(N))
\]

Here:

\[
\alpha(N)
\]

is the inverse Ackermann function.

It grows extraordinarily slowly.

For practical input sizes, it is effectively a very small constant.

## 10.4 Important Distinction

Amortised complexity is an average cost over a sequence of operations, not a claim that every individual Find call has a constant worst-case cost.

The standard combined DSU analysis gives:

\[
O(M\alpha(N))
\]

for a sequence of M operations on N elements, up to the conventional initialisation cost.

## 10.5 Complexity Table

| Operation | Complexity |
|---|---|
| Initialisation | O(N) |
| Find without optimisation | O(N) worst case |
| Find with balancing only | O(log N) |
| Union with balancing only | O(log N) |
| Find with both optimisations | O(α(N)) amortised |
| Union with both optimisations | O(α(N)) amortised |
| Connectivity Query | O(α(N)) amortised |
| Storage | O(N) |

---

# 📖 CHAPTER 11 — Connected Components and Cycle Detection

Now we connect DSU with Graph Theory.

## 11.1 What is a Connected Component?

In an undirected graph, a connected component is a maximal group of vertices in which every pair of vertices has a path connecting them.

Consider:

```text
     0 ----- 1

     2 ----- 3
      \     /
        \ /
         4

     5
```

There are three connected components:

```text
Component 1 = {0, 1}

Component 2 = {2, 3, 4}

Component 3 = {5}
```

DSU can maintain these groups while graph edges are processed.

## 11.2 Count Connected Components

Initially, every vertex belongs to its own component.

For V vertices:

\[
Components=V
\]

Whenever an edge joins two different components:

\[
Components=Components-1
\]

If the edge connects vertices already in the same component, the count does not change.

## 11.3 C++ Example

```cpp
#include <iostream>
using namespace std;

// Assume DSU class from the previous chapter.

int main() {

    int n = 6;

    DSU dsu(n);

    int edges[][2] = {
        {0, 1},
        {1, 2},
        {3, 4}
    };

    for (auto& edge : edges) {

        dsu.unite(edge[0], edge[1]);
    }

    cout << dsu.countComponents() << '\n';

    return 0;
}
```

Output:

```text
3
```

## 11.4 Cycle Detection

DSU can detect cycles in an undirected graph while edges are added.

Suppose an edge connects vertices u and v.

Before adding the edge:

```cpp
find(u) == find(v)
```

If true, the vertices are already connected.

Adding the edge creates a cycle.

If false, the edge joins two previously separate components.

## 11.5 Example

Edges:

```text
0 — 1
1 — 2
2 — 3
3 — 0
```

Process the first three edges.

```text
0 — 1 — 2 — 3
```

All four vertices become connected.

Now process:

```text
3 — 0
```

Find:

```text
find(3) == find(0)
```

Both belong to the same component.

Therefore, this edge creates a cycle.

## 11.6 C++ Implementation

```cpp
bool hasCycle(
    int n,
    const vector<pair<int, int>>& edges
) {

    DSU dsu(n);

    for (auto [u, v] : edges) {

        if (dsu.connected(u, v)) {
            return true;
        }

        dsu.unite(u, v);
    }

    return false;
}
```

This method applies to undirected graphs.

It is not a general directed-cycle detection algorithm.

For directed graphs, use suitable algorithms such as DFS-based cycle detection or topological sorting.

---

# 📖 CHAPTER 12 — Kruskal's Minimum Spanning Tree

This is one of the most important applications of DSU.

## 12.1 First, Understand a Spanning Tree

A spanning tree of a connected undirected graph:

- Includes every vertex.
- Is connected.
- Contains no cycles.
- Has exactly V−1 edges.

Consider:

```text
       A ----- B
       |       |
       |       |
       C ----- D
```

A spanning tree connects all four vertices without creating a cycle.

It needs exactly:

\[
V-1=3
\]

edges.

## 12.2 What is a Minimum Spanning Tree?

A Minimum Spanning Tree (MST) is a spanning tree whose total edge weight is minimum.

Suppose:

| Edge | Weight |
|---|---:|
| A-B | 4 |
| A-C | 2 |
| B-C | 1 |
| B-D | 5 |
| C-D | 8 |

We want to connect all vertices with minimum total cost and no cycle.

## 12.3 Kruskal's Algorithm

Kruskal's algorithm uses a greedy strategy.

Steps:

1. Sort all edges by increasing weight.
2. Start with every vertex in its own DSU component.
3. Process edges from smallest to largest.
4. If an edge connects different components, select it.
5. Merge those components.
6. If an edge connects vertices already in the same component, skip it.
7. Stop after selecting V−1 edges for a connected graph.

## 12.4 Visual Dry Run

Edges sorted:

```text
B-C = 1
A-C = 2
A-B = 4
B-D = 5
C-D = 8
```

Initially:

```text
{A} {B} {C} {D}
```

### Step 1 — Select B-C

Weight = 1.

Different components.

Select.

```text
{B,C} {A} {D}
```

### Step 2 — Select A-C

Weight = 2.

Different components.

Select.

```text
{A,B,C} {D}
```

### Step 3 — Examine A-B

Weight = 4.

A and B are already connected.

Adding this edge would create a cycle.

Skip it.

### Step 4 — Select B-D

Weight = 5.

Different components.

Select.

```text
{A,B,C,D}
```

We have selected:

\[
V-1=3
\]

edges.

Stop.

## 12.5 MST Cost

\[
Cost=1+2+5
\]

\[
\boxed{Cost=8}
\]

## 12.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Edge {

    int u;
    int v;
    int weight;
};

// Assume DSU class from Chapter 09.

int kruskal(
    int vertices,
    vector<Edge>& edges
) {

    sort(
        edges.begin(),
        edges.end(),
        [](const Edge& a, const Edge& b) {
            return a.weight < b.weight;
        }
    );

    DSU dsu(vertices);

    int totalCost = 0;

    int selectedEdges = 0;

    for (const Edge& edge : edges) {

        if (dsu.unite(edge.u, edge.v)) {

            totalCost += edge.weight;

            selectedEdges++;

            cout << edge.u
                 << " - "
                 << edge.v
                 << " : "
                 << edge.weight
                 << '\n';
        }

        if (selectedEdges == vertices - 1) {
            break;
        }
    }

    if (selectedEdges != vertices - 1) {

        throw runtime_error(
            "Graph is disconnected; no spanning tree exists"
        );
    }

    return totalCost;
}
```

## 12.7 Complexity

Sorting edges:

\[
O(E\log E)
\]

DSU operations:

\[
O(E\alpha(V))
\]

Total:

\[
\boxed{O(E\log E)}
\]

The sorting step dominates the complexity.

## 12.8 Important MST Observation

If the graph is disconnected, a spanning tree covering all vertices does not exist.

Kruskal's algorithm instead produces a minimum spanning forest.

A minimum spanning forest contains one minimum spanning tree for each connected component.

---

# 📖 CHAPTER 13 — Offline Connectivity Queries

Now let's study a more advanced concept.

## 13.1 What is a Connectivity Query?

Suppose you have a graph and receive questions:

```text
Are vertex 1 and vertex 5 connected?

Are vertex 2 and vertex 3 connected?

Are vertex 4 and vertex 7 connected?
```

If the graph is static, you can build DSU using all edges and answer each query efficiently.

But sometimes queries and updates arrive in a particular order.

This introduces the idea of offline processing.

## 13.2 What Does Offline Mean?

An offline algorithm knows all queries or operations before answering them.

This allows us to reorder or process the operations strategically when the problem permits it.

An online algorithm must answer each operation as it arrives, without knowing future operations.

## 13.3 Example: Edge Addition and Connectivity

Suppose operations are:

```text
1. Add edge 0-1
2. Query 0 and 2
3. Add edge 1-2
4. Query 0 and 2
```

We can process them in order using DSU.

After operation 1:

```text
{0,1} {2}
```

Operation 2:

```text
connected(0,2) = false
```

After operation 3:

```text
{0,1,2}
```

Operation 4:

```text
connected(0,2) = true
```

## 13.4 What If Edges Can Be Removed?

Ordinary DSU does not support arbitrary deletion of edges.

Why?

Because DSU stores merged component relationships, not the complete underlying graph structure.

Once two components are merged, DSU does not retain enough information to determine how to split them if an edge disappears.

This leads to more advanced offline techniques.

Examples:

- Reverse processing.
- Rollback DSU.
- Segment Tree over time.

These are useful in specialised dynamic-connectivity problems.

---

# 📖 CHAPTER 14 — Rollback DSU

## 14.1 What is Rollback DSU?

Rollback DSU is a variation that allows certain previous Union operations to be undone.

It is useful when an algorithm needs to explore different states and return to an earlier state.

## 14.2 Real-Life Analogy

Imagine a game where:

1. You merge two teams.
2. You merge another two teams.
3. You test a scenario.
4. You go back to the previous state.
5. You explore a different scenario.

Ordinary DSU does not naturally support undoing merges.

Rollback DSU stores enough information to reverse recent changes.

## 14.3 Main Idea

Instead of using normal path compression, a rollback implementation commonly uses union by size or rank without path compression.

Why?

Path compression changes many parent pointers during Find.

Undoing all those changes requires recording them.

Avoiding path compression simplifies rollback.

Union by size alone keeps tree height logarithmic.

## 14.4 Basic Rollback DSU

```cpp
#include <vector>
#include <utility>
using namespace std;

class RollbackDSU {

private:

    vector<int> parent;
    vector<int> size;

    vector<pair<int, int>> history;

    int components;

public:

    RollbackDSU(int n)
        : parent(n),
          size(n, 1),
          components(n) {

        for (int i = 0; i < n; i++) {
            parent[i] = i;
        }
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

            history.push_back({-1, -1});

            return false;
        }

        if (size[a] < size[b]) {
            swap(a, b);
        }

        history.push_back({b, size[a]});

        parent[b] = a;

        size[a] += size[b];

        components--;

        return true;
    }

    void rollback() {

        if (history.empty()) {
            return;
        }

        auto [child, oldSize] = history.back();

        history.pop_back();

        if (child == -1) {
            return;
        }

        int root = parent[child];

        parent[child] = child;

        size[root] = oldSize;

        components++;
    }

    int countComponents() const {
        return components;
    }
};
```

## 14.5 Understanding the History

When a merge occurs, we save:

- Which root became a child.
- The previous size of the surviving root.

To undo:

- Restore the child as a root.
- Restore the old component size.
- Increase the component count.

The history also records unsuccessful Union operations so that one rollback corresponds to one Union call.

## 14.6 Complexity

With union by size and no path compression:

\[
Find=O(\log N)
\]

\[
Union=O(\log N)
\]

Rollback of one recorded operation:

\[
O(1)
\]

This implementation assumes rollback is performed in reverse order of operations.

A more advanced interface can support snapshots and rolling back to a particular history size.

---

# 📖 CHAPTER 15 — Advanced DSU Applications

DSU is useful in many problem-solving areas.

## 15.1 Network Connectivity

Suppose computers are connected by network links.

DSU can answer whether two computers belong to the same connected component.

Applications:

- Network grouping.
- Connectivity analysis.
- Component counting.

## 15.2 Image Segmentation

Imagine a black-and-white image.

Each pixel is a node.

Neighbouring pixels with similar properties may be grouped.

DSU can help maintain connected regions.

For example:

```text
1 1 0
1 0 0
0 0 1
```

Depending on the chosen neighbourhood rule, connected pixels can be grouped into separate components.

## 15.3 Social Networks

Suppose users are connected through an undirected relationship.

DSU can group users into connected components.

Important distinction:

Being in the same connected component does not mean every pair has a direct friendship.

It means a path exists between them.

## 15.4 Kruskal's Algorithm

DSU helps determine whether an edge creates a cycle.

This makes it useful for Minimum Spanning Tree construction.

## 15.5 Accounts Merge

Suppose several user accounts share email addresses.

Accounts sharing an email should belong to the same merged group.

DSU can merge account identifiers.

This is a common interview problem.

## 15.6 Equation and Relationship Problems

Some problems ask whether objects belong to the same equivalence class.

DSU is useful when relationships are transitive and only merging is required.

For example:

```text
A is equivalent to B
B is equivalent to C
```

Therefore:

```text
A, B and C belong to one equivalence class.
```

## 15.7 Grid Connectivity

Treat each cell as an element.

When neighbouring cells become active, merge their components.

This is useful in problems involving:

- Islands.
- Connected land regions.
- Dynamic grid activation.
- Component counting.

---

# 📖 CHAPTER 16 — DSU Limitations and Alternatives

Understanding limitations is just as important as understanding advantages.

## 16.1 DSU Does Not Naturally Support Arbitrary Deletion

Suppose:

```text
A — B — C
```

All three belong to one component.

Now remove edge B-C.

A and B remain connected.

C becomes separate.

Ordinary DSU cannot directly undo that separation.

It has already merged the sets.

## 16.2 DSU Does Not Store Complete Graph Structure

DSU only tracks component membership.

It does not automatically store:

- Every edge.
- Shortest paths.
- Exact routes.
- Adjacency information.
- The number of paths between vertices.

For those requirements, additional structures or algorithms are needed.

## 16.3 DSU Cannot Find Shortest Paths

If you need the shortest route between two vertices, use suitable graph algorithms.

Examples:

- BFS for unweighted shortest paths.
- Dijkstra for non-negative weighted graphs.
- Bellman-Ford for graphs that may contain negative edge weights, under its applicable assumptions.

## 16.4 DSU Versus DFS/BFS

| Requirement | DSU | DFS/BFS |
|---|---|---|
| Merge components incrementally | Excellent | Requires graph traversal or recomputation |
| Check connectivity after merges | Very efficient | Traversal-based |
| Find actual path | Not supported directly | Supported |
| Explore graph structure | No | Yes |
| Static component counting | Possible | Excellent |
| Arbitrary edge deletion | Not directly supported | Can recompute components |

## 16.5 Important Selection Rule

Use DSU when the main problem is:

**Which elements belong to the same group, and how do groups merge?**

Use graph traversal when you need:

**How are vertices connected, and what paths exist between them?**

---

# 📖 CHAPTER 17 — Advanced Data-Structure Design Patterns

Now let's connect DSU with the wider world of data structures.

## 17.1 DSU with Metadata

A DSU root can store additional information about its component.

Examples:

- Component size.
- Component sum.
- Minimum element.
- Maximum element.
- Number of active elements.

Suppose every element has a value.

When merging components:

\[
sum[rootA]=sum[rootA]+sum[rootB]
\]

The root stores the aggregate information.

The exact update depends on the chosen metadata.

## 17.2 DSU with Parity

Some problems require tracking whether two vertices have the same or different parity relationships.

A DSU can be extended to maintain parity information between a node and its representative.

This can help solve:

- Bipartiteness constraints.
- Relative parity queries.
- XOR relationship problems.

This requires additional information beyond the ordinary parent array.

## 17.3 Weighted DSU

A weighted DSU maintains relative information between an element and its parent or representative.

Possible relationships include:

- Difference between values.
- Relative distances.
- Ratios.
- XOR relationships.

These structures are useful in specialised constraint problems.

## 17.4 DSU on Tree

Despite the name, DSU on Tree is a separate tree-query optimisation technique.

It is also known as the small-to-large technique in many explanations.

It is used for problems involving subtree information.

Example:

- Count distinct colours in each subtree.
- Count frequencies inside subtrees.
- Maintain subtree statistics efficiently.

Do not confuse DSU on Tree with ordinary Disjoint Set Union.

They are related by some merging ideas, but their purposes and implementations differ.

## 17.5 Small-to-Large Merging

Suppose two collections must be combined.

Instead of always moving every element from the smaller collection into the larger one, maintain the larger collection and move only the smaller collection's elements.

When the destination collection at least doubles in size, each element can be moved only logarithmically many times.

This produces efficient aggregate merging in many problems.

---

# 📖 CHAPTER 18 — Correctness, Testing and Debugging

## 18.1 DSU Invariants

A correct DSU implementation must preserve several properties.

### Invariant 1 — Every Element Has a Parent

Every valid element has a parent index.

### Invariant 2 — Every Set Has Exactly One Root

Following parent links eventually reaches a root.

### Invariant 3 — Roots Point to Themselves

\[
parent[root]=root
\]

### Invariant 4 — Different Roots Represent Different Sets

Two elements belong to the same set if and only if their Find operations return the same root.

### Invariant 5 — Component Count Is Accurate

Every successful Union decreases the number of components by exactly one.

An unsuccessful Union does not change it.

## 18.2 Common Mistakes

### Mistake 1 — Comparing Elements Instead of Roots

Incorrect:

```cpp
if (a == b)
```

Correct:

```cpp
if (find(a) == find(b))
```

The values may differ while belonging to the same component.

### Mistake 2 — Forgetting Path Compression

Incorrect:

```cpp
return find(parent[x]);
```

This still works, but does not perform path compression.

Optimised:

```cpp
return parent[x] = find(parent[x]);
```

### Mistake 3 — Updating Size of the Wrong Root

Always update the root that remains the representative.

### Mistake 4 — Decreasing Component Count Unconditionally

Only decrease the count when two previously separate components are merged.

### Mistake 5 — Using DSU for Directed Cycle Detection

Ordinary DSU cycle detection is designed for undirected graphs.

Directed graphs need different techniques.

### Mistake 6 — Treating DSU Parent Pointers as Graph Edges

Parent pointers represent the internal DSU organisation.

They do not necessarily correspond to actual graph edges.

### Mistake 7 — Confusing Rank with Exact Height

After path compression, rank is not necessarily the current tree height.

---

# 📖 CHAPTER 19 — Engineering Laboratory and Assessments

## 19.1 Coding Problem Bank

### Level 1 — DSU Fundamentals

1. Initialise N disjoint sets.
2. Implement Find.
3. Implement Union.
4. Check whether two elements are connected.
5. Count connected components.
6. Find the representative of every element.
7. Calculate component sizes.
8. Merge two components.
9. Detect duplicate Union operations.
10. Display component membership.

### Level 2 — DSU Optimisation

11. Implement path compression.
12. Implement union by rank.
13. Implement union by size.
14. Compare naive DSU and optimised DSU.
15. Analyse parent-array transformations.
16. Test long parent chains.
17. Count successful Union operations.
18. Build a DSU validator.

### Level 3 — Graph Applications

19. Detect cycles in an undirected graph.
20. Count connected components.
21. Implement Kruskal's algorithm.
22. Construct a Minimum Spanning Tree.
23. Construct a Minimum Spanning Forest.
24. Solve redundant connection problems.
25. Merge connected accounts.
26. Group network devices.

### Level 4 — Advanced DSU

27. Implement offline connectivity queries.
28. Implement rollback DSU.
29. Solve dynamic connectivity problems using offline processing.
30. Implement DSU with component sums.
31. Implement DSU with component minimum and maximum.
32. Understand parity DSU.
33. Solve grid connectivity problems.

### Level 5 — Engineering Challenges

34. Build a network connectivity analyser.
35. Build a social network component analyser.
36. Build an image-region grouping system.
37. Build a dynamic component-counting simulator.
38. Build a Kruskal MST visualiser.
39. Benchmark DSU against repeated DFS/BFS.
40. Implement a rollback connectivity simulator.

---

# 🎯 AKTU EXAMINATION PREPARATION

## Important Theory Questions

1. Define Disjoint Set Union.
2. Explain the Find operation with an example.
3. Explain the Union operation with an example.
4. Explain path compression.
5. Explain union by rank.
6. Explain union by size.
7. Differentiate union by rank and union by size.
8. Explain the applications of DSU.
9. Explain cycle detection using DSU.
10. Explain Kruskal's algorithm.
11. Explain the role of DSU in Minimum Spanning Tree construction.
12. Explain the limitations of DSU.

## Important Programming Questions

1. Implement Find.
2. Implement Union.
3. Implement path compression.
4. Implement union by rank.
5. Implement union by size.
6. Count connected components.
7. Detect cycles in an undirected graph.
8. Implement Kruskal's algorithm.

## Diagram Practice

Practise drawing:

- Initial disjoint sets.
- Union operation.
- Find operation.
- Parent-pointer chains.
- Path compression before and after.
- Union by rank.
- Union by size.
- Connected components.
- Kruskal's algorithm dry run.

---

# 🧠 GATE PREPARATION CONNECTION

Important concepts:

- Disjoint sets.
- Equivalence relations.
- Union-Find operations.
- Path compression.
- Union by rank.
- Union by size.
- Amortised complexity.
- Inverse Ackermann function.
- Connected components.
- Undirected cycle detection.
- Kruskal's algorithm.
- Minimum Spanning Tree.

## Important Conceptual Questions

**Q1. What is the maximum initial number of DSU components for N elements?**

\[
N
\]

**Q2. What happens to the component count after a successful Union?**

It decreases by one.

**Q3. What happens if both elements already belong to the same set?**

No merge occurs.

**Q4. What is the purpose of path compression?**

It reduces future Find traversal costs by making visited nodes point directly to their root.

**Q5. What is the purpose of union by rank?**

It controls tree height by attaching lower-rank trees below higher-rank trees.

**Q6. What is the amortised complexity of optimised DSU operations?**

\[
O(\alpha(N))
\]

**Q7. Can ordinary DSU directly support arbitrary edge deletion?**

No.

---

# 🛠️ SYSTEMS ENGINEERING CONNECTION

DSU is useful in systems where relationships and groups must be managed efficiently.

| Engineering Area | DSU Application |
|---|---|
| Computer Networks | Connected device groups |
| Distributed Systems | Component grouping |
| Image Processing | Connected region identification |
| Graph Processing | Connected components |
| Infrastructure Planning | Network connectivity |
| Database Processing | Group merging |
| Social Platforms | Connected user groups |
| Robotics | Spatial connectivity grouping |
| Simulation Systems | Dynamic grouping |
| Optimisation | Kruskal's MST |

## Suggested Practical Projects

### Project 1 — Network Connectivity Analyser

Features:

- Register devices.
- Add network links.
- Check connectivity.
- Count connected components.
- Display component sizes.
- Detect redundant connections.

### Project 2 — Social Network Grouping Engine

Features:

- Register users.
- Connect users.
- Merge connected groups.
- Check whether users belong to the same component.
- Display group sizes.

### Project 3 — Minimum Spanning Tree Visualiser

Features:

- Add vertices.
- Add weighted edges.
- Sort edges.
- Select MST edges.
- Reject cycle-forming edges.
- Calculate total connection cost.

### Project 4 — Dynamic Grid Connectivity Simulator

Features:

- Represent cells as DSU elements.
- Activate cells.
- Merge active neighbours.
- Count connected regions.
- Display component sizes.

---

# 🚀 ENGINEERING CHALLENGE — ConnectCore

Build a C++20 application named:

**ConnectCore — Dynamic Connectivity and Network Analysis Engine**

## Objective

Create a reusable DSU-powered network management application.

## Required Features

### Network Management

- Register network nodes.
- Connect two nodes.
- Check connectivity.
- Count connected components.
- Retrieve component sizes.

### Graph Analysis

- Detect redundant undirected connections.
- Process graph edges.
- Construct a Minimum Spanning Tree.
- Calculate total connection cost.

### Implementation

- Use a vector-based parent structure.
- Implement path compression.
- Implement union by size or rank.
- Track component count.
- Validate node indices.
- Handle duplicate connections.
- Handle disconnected graphs.

## Advanced Extensions

1. Implement rollback DSU.
2. Support snapshots and rollback.
3. Add component metadata.
4. Implement offline connectivity queries.
5. Add a graph visualisation interface.
6. Benchmark DSU against DFS-based connectivity checks.

## Testing Requirements

Test:

- Zero-sized DSU.
- Single-element DSU.
- Repeated Union operations.
- Invalid indices.
- Large connected components.
- Multiple disconnected components.
- Self-connections.
- Duplicate edges.
- Disconnected MST inputs.

---

# 🏁 MODULE 24 COMPLETION CHECKLIST

## Conceptual Mastery

- [ ] Understand sets and partitions.
- [ ] Understand equivalence relations.
- [ ] Understand disjoint sets.
- [ ] Understand Find.
- [ ] Understand Union.
- [ ] Understand path compression.
- [ ] Understand union by rank.
- [ ] Understand union by size.
- [ ] Understand connected components.
- [ ] Understand DSU limitations.
- [ ] Understand rollback DSU.

## Implementation Mastery

- [ ] Implement basic DSU.
- [ ] Implement path compression.
- [ ] Implement union by rank.
- [ ] Implement union by size.
- [ ] Track component count.
- [ ] Track component size.
- [ ] Implement cycle detection.
- [ ] Implement Kruskal's algorithm.
- [ ] Implement rollback DSU.

## Problem-Solving Mastery

- [ ] Solve connected-component problems.
- [ ] Solve redundant-connection problems.
- [ ] Solve account-merging problems.
- [ ] Solve graph-connectivity problems.
- [ ] Solve MST problems.
- [ ] Understand offline connectivity.
- [ ] Apply DSU to practical systems.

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
                  ADVANCED DATA STRUCTURES
                            |
                     DISJOINT SET UNION
                            |
                     +------+------+
                     |             |
                    FIND          UNION
                     |             |
               Find Root       Merge Sets
                     |             |
               +-----+-------------+
               |                   |
         PATH COMPRESSION     UNION BY RANK
               |                   |
               +---------+---------+
                         |
                   UNION BY SIZE
                         |
                  OPTIMISED DSU
                         |
              +----------+----------+
              |          |          |
          Connected    Cycle       Kruskal
          Components  Detection      MST
              |
         ADVANCED USES
              |
       +------+------+
       |             |
   Rollback DSU   Metadata DSU
       |
   Offline Dynamic
    Connectivity
```

## Five Things You Must Never Forget

1. DSU manages a collection of disjoint sets. 🔗
2. Find identifies the representative of a set. 🎯
3. Union combines two different sets. 🤝
4. Path compression and union by rank/size improve performance. ⚡
5. Optimised DSU operations have amortised complexity involving the inverse Ackermann function. 🧠

---

# 🎉 STAGE IV COMPLETE — TREES & ADVANCED DATA STRUCTURES

Congratulations! 🥳 You have reached the end of Stage IV.

This stage took you from basic hierarchical organisation to advanced data-management structures.

## Stage IV — Completed Module Map

| Module | Topic | Main Capability |
|---|---|---|
| 20 | Binary Trees & Tree Traversals | Hierarchical organisation |
| 21 | Binary Search Trees & Ordered Structures | Ordered searching |
| 22 | Balanced Trees, Tries & Range Query Structures | Efficient searching and range operations |
| 23 | Heaps & Priority Queues | Priority-based processing |
| 24 | Advanced Data Structures & Union-Find | Connectivity and group management |

## What You Have Built Conceptually

```text
                    STAGE IV
                       |
              TREES & ADVANCED DS
                       |
       +---------------+---------------+
       |               |               |
     TREES           SEARCH          QUERIES
       |               |               |
  Binary Trees      AVL / RB         Fenwick
  BST               B-Tree           Segment Tree
  Traversals        B+ Tree          Sparse Table
                    Trie
                       |
                  PRIORITY
                       |
                 Min / Max Heap
                       |
                 CONNECTIVITY
                       |
                     DSU
```

## Your Next Destination

# 🔜 STAGE V — GRAPH THEORY & ADVANCED ALGORITHMS 🌐

Now we will move from organising individual data structures to understanding relationships between entire networks.

| Module | Topic |
|---|---|
| 25 | Graph Fundamentals, BFS & DFS |
| 26 | Advanced Graph Algorithms |
| 27 | Dynamic Programming & Optimisation |
| 28 | Advanced Algorithmic Techniques |

The next stage will introduce:

- Graph representations.
- Directed and undirected graphs.
- Weighted and unweighted graphs.
- BFS.
- DFS.
- Connected components.
- Topological sorting.
- Shortest-path algorithms.
- Minimum Spanning Trees.
- Strongly connected components.
- Dynamic Programming.
- Advanced optimisation techniques.

**You have learned how to organise data. Now it's time to understand how everything connects.** 🌐🚀
