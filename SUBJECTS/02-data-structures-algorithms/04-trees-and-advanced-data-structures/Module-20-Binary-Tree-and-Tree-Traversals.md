# Module 20 — Binary Trees & Tree Traversals 🌳

> **Stage IV — Trees & Advanced Data Structures**  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Learning Level:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand hierarchical data structures, binary trees, their mathematical properties, memory representation and traversal algorithms.

---

# 🧭 0. Welcome to the World of Trees

Imagine opening a folder on your computer.

Inside that folder, you find:

- Other folders.
- Images.
- Documents.
- Videos.
- More folders containing even more folders.

Now imagine representing this entire organisation in a programming language.

An ordinary array is not particularly suitable for representing this kind of relationship because its elements are primarily organised in a sequence.

We need something that can represent **hierarchy**.

That is where trees enter the picture. 🌳

A tree is a non-linear data structure that organises information through relationships between connected elements called nodes.

Think of a tree as a family:

- A person can have children.
- Children can have their own children.
- Every person belongs to a larger family hierarchy.

A computer can represent similar relationships using a tree.

## 🎯 What will you learn?

By the end of this module, you should understand:

1. What a tree actually is.
2. Why trees are different from arrays and linked lists.
3. What nodes, edges, roots, leaves and subtrees mean.
4. How binary trees work.
5. Different types of binary trees.
6. Mathematical properties of binary trees.
7. How trees are stored in computer memory.
8. How preorder, inorder and postorder traversal work.
9. How level-order traversal works.
10. How to construct trees from traversal sequences.
11. How to implement trees in C++20.
12. Where tree structures appear in real software systems.

---

# 🗺️ 1. Module Roadmap

This module is divided into 18 learning chapters.

| Chapter | Topic | Learning Goal |
|---|---|---|
| 01 | Introduction to Trees and Hierarchical Data Structures | Understand why trees exist |
| 02 | Tree Terminology | Learn the language of trees |
| 03 | Degree, Depth, Height and Level | Understand structural measurements |
| 04 | Binary Tree Fundamentals | Understand binary tree rules |
| 05 | Types of Binary Trees | Differentiate tree structures |
| 06 | Mathematical Properties of Binary Trees | Derive important formulas |
| 07 | Binary Tree Memory Representation | Understand internal storage |
| 08 | Linked and Array-Based Representations | Implement both representations |
| 09 | Preorder Traversal | Understand Root → Left → Right |
| 10 | Inorder Traversal | Understand Left → Root → Right |
| 11 | Postorder Traversal | Understand Left → Right → Root |
| 12 | Level-Order Traversal | Understand breadth-first tree traversal |
| 13 | Recursive Tree Traversal | Understand recursion through trees |
| 14 | Iterative Tree Traversal | Use stacks and queues |
| 15 | Binary Tree Construction | Construct trees from traversal sequences |
| 16 | Expression Trees and Applications | Connect trees to practical computing |
| 17 | Correctness, Complexity and Debugging | Analyse and troubleshoot implementations |
| 18 | Tree Laboratory, Assessments and Engineering Challenge | Demonstrate independent mastery |

---

# 📖 CHAPTER 01 — Introduction to Trees and Hierarchical Data Structures

## 1.1 First, understand the problem 🧠

Before learning a data structure, ask one question:

**What problem does this data structure solve?**

Let's examine three ways of organising information.

### Situation A: Organising students in a list

Suppose a classroom has five students:

```text
Aman
Rahul
Priya
Sneha
Rohan
```

We can store them in an array:

```cpp
string students[5] = {
    "Aman",
    "Rahul",
    "Priya",
    "Sneha",
    "Rohan"
};
```

This works because the information is organised sequentially.

### Situation B: Organising students into a hierarchy

Now imagine a college:

```text
                    Principal
                       |
          +------------+------------+
          |                         |
     HOD - CSE                  HOD - ECE
          |                         |
      Teachers                   Teachers
          |                         |
      Students                   Students
```

An ordinary list does not naturally express these parent-child relationships.

We need a structure that can represent multiple levels of relationships.

### Situation C: Organising computer files

Consider this directory hierarchy:

```text
Computer
   |
   +── Documents
   |      |
   |      +── Notes
   |      |
   |      +── Assignments
   |
   +── Pictures
   |      |
   |      +── Wallpapers
   |
   +── Projects
          |
          +── DSA
          |
          +── Android
```

This is a hierarchical arrangement.

A tree is a natural way to represent it.

## 1.2 What is a Tree? 🌳

**Definition:**

A tree is a non-linear hierarchical data structure consisting of a finite set of nodes connected by edges, where one node is designated as the root and the remaining nodes form subtrees.

In simpler words:

A tree is a collection of connected elements arranged in a hierarchy, starting from one topmost element called the root.

### Visual representation

Consider:

```text
                    A
                  /   \
                 B     C
                / \     \
               D   E     F
```

Here:

- A is the starting node.
- B and C are connected below A.
- D and E are connected below B.
- F is connected below C.

This entire structure is a tree.

### 🧠 Remember this

A tree is not necessarily drawn like an actual tree.

The word tree describes the relationships between elements, not their physical appearance.

## 1.3 Why is a Tree Called a Non-Linear Data Structure?

Let's compare two structures.

**Linear structure:**

```text
10 → 20 → 30 → 40 → 50
```

Each element follows another element in a sequence.

Examples:

- Array
- Linked List
- Stack
- Queue

**Non-linear structure:**

```text
                 10
               /    \
             20      30
            /  \       \
           40   50      60
```

Here, one node can connect to multiple other nodes.

There is no single sequential order that describes the entire structure.

That is why trees are classified as non-linear data structures.

### Comparison

| Property | Linear Structure | Tree Structure |
|---|---|---|
| Organisation | Sequential | Hierarchical |
| Relationships | Primarily predecessor/successor | Parent-child |
| Traversal | Usually sequential | Multiple traversal orders |
| Branching | No hierarchical branching | Supports branching |
| Examples | Array, Linked List | Binary Tree, BST |

## 1.4 The Most Important Idea: Hierarchy

Imagine a family tree.

```text
                    Grandparent
                    /         \
                  Parent A   Parent B
                  /    \
              Child A  Child B
```

The relationship is not simply about which element comes next.

It is about who belongs below whom.

This is called a **hierarchical relationship**.

Computer science uses trees to represent many such relationships.

Examples include:

| Application | Tree Representation |
|---|---|
| Computer filesystem | Directory and file hierarchy |
| Compiler | Abstract Syntax Tree |
| Database | Indexing structures |
| HTML document | Document Object Model hierarchy |
| Organisation | Employee reporting hierarchy |
| AI | Decision trees |
| Search engine | Prefix trees and other search structures |

## 1.5 Tree Structure: A Deeper Look

Consider this tree:

```text
                       A
                    /     \
                   B       C
                 /  \     / \
                D    E   F   G
```

Let's understand what makes it a tree.

### Property 1: One root

There is exactly one root node.

In this example:

```text
A
```

### Property 2: Every non-root node has one parent

For example:

- B has parent A.
- C has parent A.
- D has parent B.
- E has parent B.
- F has parent C.
- G has parent C.

### Property 3: Nodes are connected

Every node must be reachable from the root by following edges.

### Property 4: No cycles

A tree does not contain a cycle.

A cycle means that following connections can eventually bring you back to a previously visited node.

For example:

```text
A → B → C → A
```

This is a cycle, so it is not a tree.

### Property 5: A unique path exists between any two nodes

In a tree, there is exactly one simple path between any pair of nodes.

This property is particularly important when understanding tree traversal and hierarchical relationships.

## 1.6 Tree Versus Graph

A tree is actually a special type of graph.

A graph can contain:

- Cycles.
- Multiple possible paths.
- Disconnected components.
- Arbitrary connections.

A tree is more restricted.

For a finite, non-empty, undirected tree:

\[
E = V - 1
\]

Where:

- \(V\) = Number of vertices or nodes.
- \(E\) = Number of edges.

A connected, undirected graph with \(V-1\) edges is a tree.

### Example

Consider:

```text
       A
      / \
     B   C
    / \
   D   E
```

Number of nodes:

\[
V = 5
\]

Number of edges:

\[
E = 4
\]

Therefore:

\[
E = V - 1
\]

The structure satisfies the edge-count property of a tree.

**Important:** This property applies to ordinary finite, non-empty, undirected trees, not every structure called a tree in every context.

## 1.7 Real-World Analogy: Computer Filesystem 💻

Imagine your computer has this structure:

```text
Root
 |
 +── home
 |    |
 |    +── user
 |         |
 |         +── Documents
 |         |
 |         +── Downloads
 |
 +── etc
 |
 +── usr
```

The root directory is the starting point.

Each directory can contain more directories and files.

The filesystem hierarchy can therefore be represented using tree-like relationships.

This concept is useful when building:

- File explorers.
- Directory traversal utilities.
- Storage management software.
- File search systems.

## 1.8 C++20: A First Tree Representation

Let's create a very simple tree.

For now, we will use a general tree node containing a value and a list of children.

```cpp
#include <iostream>
#include <vector>
using namespace std;

struct Node {
    int data;
    vector<Node*> children;

    Node(int value) {
        data = value;
    }
};

int main() {
    Node* root = new Node(10);

    Node* child1 = new Node(20);
    Node* child2 = new Node(30);

    root->children.push_back(child1);
    root->children.push_back(child2);

    cout << "Root: " << root->data << '\n';

    cout << "Children:\n";

    for (Node* child : root->children) {
        cout << child->data << '\n';
    }

    delete child1;
    delete child2;
    delete root;

    return 0;
}
```

Output:

```text
Root: 10
Children:
20
30
```

### Understand the code

**Step 1: Create the structure**

```cpp
struct Node {
    int data;
    vector<Node*> children;
};
```

Every node contains:

- An integer value.
- A vector that stores pointers to its children.

**Step 2: Create the root**

```cpp
Node* root = new Node(10);
```

A node containing 10 is created dynamically.

**Step 3: Create children**

```cpp
Node* child1 = new Node(20);
Node* child2 = new Node(30);
```

Two more nodes are created.

**Step 4: Connect the nodes**

```cpp
root->children.push_back(child1);
root->children.push_back(child2);
```

Both children are connected to the root.

The resulting structure is:

```text
             10
            /  \
           20   30
```

### Important programming concept

The expression:

```cpp
root->data
```

uses the arrow operator because `root` is a pointer.

It accesses the `data` member of the object pointed to by `root`.

We will study pointer-based binary trees in detail later.

## 1.9 What Have We Actually Learned?

Let's summarise the fundamental ideas.

| Concept | Meaning |
|---|---|
| Tree | Hierarchical non-linear data structure |
| Node | Individual element |
| Edge | Connection between two nodes |
| Root | Topmost node |
| Parent | Node directly above another node |
| Child | Node directly below another node |
| Leaf | Node with no children |
| Subtree | A node and its descendants |
| Cycle | A path that returns to a previously visited node |

These terms will appear throughout the remaining chapters.

---

# 📖 CHAPTER 02 — Tree Terminology

## 2.1 Why terminology matters

Imagine someone asks:

"Find the height of the subtree rooted at node D."

If you do not understand:

- Height
- Subtree
- Rooted at

You cannot correctly interpret the problem.

Therefore, before learning algorithms, we must understand the language used to describe trees.

Consider this tree throughout the chapter:

```text
                        A
                     /     \
                    B       C
                  /  \     / \
                 D    E   F   G
                /
               H
```

## 2.2 Node

A node is an individual element of a tree.

Examples:

```text
A, B, C, D, E, F, G, H
```

Total number of nodes:

\[
N = 8
\]

A node can store:

- An integer.
- A character.
- A string.
- An object.
- A pointer to another node.

## 2.3 Edge

An edge represents a connection between two nodes.

In the example:

```text
A — B
A — C
B — D
B — E
C — F
C — G
D — H
```

Total number of edges:

\[
E = 7
\]

For a non-empty tree:

\[
E = N - 1
\]

## 2.4 Root Node

The root is the topmost node of a tree.

```text
          A
        /   \
       B     C
```

A is the root.

The root has no parent.

Every other node is below the root.

## 2.5 Parent Node

A parent is a node that has one or more children directly connected below it.

```text
         A
        / \
       B   C
```

A is the parent of B and C.

B and C are children of A.

## 2.6 Child Node

A child is a node directly connected below another node.

In:

```text
         A
        / \
       B   C
```

B and C are children of A.

## 2.7 Sibling Nodes

Nodes sharing the same parent are called siblings.

```text
         A
        / \
       B   C
```

B and C are siblings because both have the same parent A.

Similarly:

```text
          B
         / \
        D   E
```

D and E are siblings.

## 2.8 Leaf Node

A leaf is a node with no children.

Example:

```text
          A
         / \
        B   C
           / \
          D   E
```

Leaf nodes:

```text
B, D, E
```

A leaf is also called an external node in some textbook contexts.

## 2.9 Internal Node

An internal node is a node that has at least one child.

In the same example:

```text
A, C
```

are internal nodes.

Some texts use the term non-leaf node.

## 2.10 Ancestor

An ancestor of a node is any node appearing above it on the path from the root.

Consider:

```text
             A
            /
           B
          /
         C
        /
       D
```

For node D:

- C is an ancestor.
- B is an ancestor.
- A is an ancestor.

## 2.11 Descendant

A descendant is any node below a particular node.

In:

```text
             A
            /
           B
          / \
         C   D
```

C and D are descendants of B.

## 2.12 Subtree

A subtree consists of a node and all its descendants.

Consider:

```text
                 A
               /   \
              B     C
             / \   / \
            D   E F   G
```

The subtree rooted at B is:

```text
             B
            / \
           D   E
```

The subtree rooted at C is:

```text
             C
            / \
           F   G
```

A tree can be understood as a collection of smaller subtrees.

This idea becomes extremely important in recursive algorithms.

## 2.13 Path

A path is a sequence of nodes connected through edges.

Example:

```text
A → B → D → H
```

This is a path from A to H.

Its number of edges is:

\[
3
\]

## 2.14 Path Length

Path length is the number of edges in a path.

Example:

```text
A → B → D → H
```

There are three edges.

Therefore:

\[
\text{Path Length} = 3
\]

## 2.15 Degree of a Node

The degree of a node is the number of children it has.

Example:

```text
             A
           / | \
          B  C  D
```

Degree of A:

\[
Degree(A)=3
\]

Degree of B, C and D:

\[
0
\]

**Important:** For rooted trees, node degree is commonly defined as the number of children. In graph theory, degree counts incident edges, so be careful about the context.

## 2.16 Degree of a Tree

The degree of a tree is the maximum degree of any node in that tree.

Example:

```text
              A
           /  |  \
          B   C   D
         / \
        E   F
```

Node degrees:

| Node | Degree |
|---|---:|
| A | 3 |
| B | 2 |
| C | 0 |
| D | 0 |
| E | 0 |
| F | 0 |

Therefore:

\[
Degree(Tree)=3
\]

## 2.17 Quick Visual Revision

| Term | Meaning |
|---|---|
| Root | Topmost node |
| Parent | Direct upper node |
| Child | Direct lower node |
| Sibling | Nodes with the same parent |
| Leaf | Node without children |
| Internal Node | Node with at least one child |
| Ancestor | Any node above a given node |
| Descendant | Any node below a given node |
| Subtree | A node with its descendants |
| Path | Connected sequence of nodes |
| Degree | Number of children |

---

# 📖 CHAPTER 03 — Degree, Depth, Height and Level

These four concepts are extremely important.

Students often confuse depth and height.

Let's eliminate that confusion permanently. 🧠

## 3.1 Level of a Node

Level describes the position of a node in a tree.

Consider:

```text
                    A
                   / \
                  B   C
                 / \
                D   E
```

Using the convention that the root is at level 0:

| Node | Level |
|---|---:|
| A | 0 |
| B | 1 |
| C | 1 |
| D | 2 |
| E | 2 |

Some textbooks start the root at level 1.

Always identify the convention used in the question.

## 3.2 Depth of a Node

Depth is the number of edges from the root to the given node.

Formula:

\[
Depth(v)=\text{Number of edges from root to }v
\]

Example:

```text
                    A
                   /
                  B
                 /
                C
               /
              D
```

Depth of D:

```text
A → B → C → D
```

Number of edges:

\[
Depth(D)=3
\]

Depth of root:

\[
Depth(A)=0
\]

## 3.3 Height of a Node

Height of a node is the number of edges on the longest downward path from that node to a leaf.

Consider:

```text
                    A
                   / \
                  B   C
                 / \
                D   E
```

Height of D:

\[
0
\]

Height of E:

\[
0
\]

Height of B:

\[
1
\]

Height of C:

\[
0
\]

Height of A:

\[
2
\]

Why?

The longest downward path from A is:

```text
A → B → D
```

It contains two edges.

## 3.4 Height of a Tree

The height of a non-empty tree is the height of its root.

Therefore:

\[
Height(Tree)=Height(Root)
\]

In our example:

\[
Height(Tree)=2
\]

## 3.5 Depth Versus Height

Remember:

- Depth measures downward distance from the root to a node.
- Height measures the longest downward distance from a node to a leaf.

Visualise it:

```text
                 A
                / \
               B   C
              /
             D
            /
           E
```

For E:

\[
Depth(E)=3
\]

\[
Height(E)=0
\]

For A:

\[
Depth(A)=0
\]

\[
Height(A)=4
\]

### Memory trick 🧠

Depth: How far have you travelled from the top?

Height: How far can you travel downward?

## 3.6 Mathematical Relationship

For any node v:

\[
Height(v)=
\begin{cases}
0 & \text{if }v\text{ is a leaf}\\
1+\max(Height(children)) & \text{otherwise}
\end{cases}
\]

For an empty subtree, a common edge-based convention is:

\[
Height(NULL)=-1
\]

This makes a leaf's height:

\[
1+(-1)=0
\]

## 3.7 C++ Function to Calculate Height

```cpp
#include <iostream>
#include <algorithm>
using namespace std;

struct Node {
    int data;
    Node* left;
    Node* right;

    Node(int value)
        : data(value), left(nullptr), right(nullptr) {}
};

int height(Node* root) {
    if (root == nullptr) {
        return -1;
    }

    int leftHeight = height(root->left);
    int rightHeight = height(root->right);

    return 1 + max(leftHeight, rightHeight);
}

int main() {
    Node* root = new Node(10);

    root->left = new Node(20);
    root->right = new Node(30);

    root->left->left = new Node(40);

    cout << height(root) << '\n';

    return 0;
}
```

Output:

```text
2
```

This program uses the edge-based height convention.

## 3.8 Dry Run

Tree:

```text
             10
            /  \
           20   30
          /
         40
```

The recursive calls calculate:

```text
height(40) = 0

height(20) = 1 + max(0, -1)
           = 1

height(30) = 0

height(10) = 1 + max(1, 0)
           = 2
```

Therefore:

\[
Height(Tree)=2
\]

## 3.9 Important AKTU Examination Point

If a question defines height using the number of nodes instead of edges, the result differs by one.

| Measurement | Edge Convention | Node Convention |
|---|---:|---:|
| Single-node tree height | 0 | 1 |
| Empty tree height | -1 | 0 |
| Root-to-leaf path with 3 edges | 3 | 4 |

Always mention the convention.

---

# 📖 CHAPTER 04 — Binary Tree Fundamentals

Now we move from general trees to a special type called a binary tree.

## 4.1 What is a Binary Tree?

A binary tree is a tree in which every node can have at most two children.

These children are called:

1. Left child.
2. Right child.

The word binary means two.

A node can have:

- Zero children.
- One child.
- Two children.

It cannot have three or more children.

## 4.2 Visual Example

```text
                    10
                   /  \
                  20   30
                 / \
                40  50
```

Node 10:

- Left child = 20
- Right child = 30

Node 20:

- Left child = 40
- Right child = 50

Node 30:

- No children.

This is a binary tree.

## 4.3 Important: Left and Right Are Different

Consider:

```text
       10
      /  \
     20   30
```

And:

```text
       10
      /  \
     30   20
```

These are generally considered different ordered binary trees because left and right positions matter.

Even if the same values appear, their structural arrangement differs.

## 4.4 Binary Tree Is Not Necessarily a Binary Search Tree

This is an extremely important distinction.

Consider:

```text
             50
            /  \
           90   10
```

This is a valid binary tree.

Why?

Every node has at most two children.

But it is not a valid Binary Search Tree under the usual ordering rule.

A Binary Search Tree imposes an additional condition on the values.

We will study BSTs in Module 21.

**Remember:**

Every BST is a binary tree, but every binary tree is not a BST.

## 4.5 Basic Binary Tree Node in C++20

```cpp
struct Node {
    int data;

    Node* left;
    Node* right;

    Node(int value) {
        data = value;
        left = nullptr;
        right = nullptr;
    }
};
```

Visual memory representation:

```text
          +----------------+
          |      10        |
          |----------------|
          | left  → 20     |
          | right → 30     |
          +----------------+
```

A binary tree node stores:

- Data.
- Address of left child.
- Address of right child.

## 4.6 Constructing a Binary Tree

```cpp
#include <iostream>
using namespace std;

struct Node {
    int data;
    Node* left;
    Node* right;

    Node(int value)
        : data(value), left(nullptr), right(nullptr) {}
};

int main() {

    Node* root = new Node(10);

    root->left = new Node(20);
    root->right = new Node(30);

    root->left->left = new Node(40);
    root->left->right = new Node(50);

    return 0;
}
```

Constructed tree:

```text
                10
               /  \
              20   30
             / \
            40  50
```

The expression:

```cpp
root->left->right
```

means:

1. Access the left child of root.
2. Access the right child of that child.

Therefore, it refers to node 50.

## 4.7 Understanding NULL Children

Consider:

```text
          10
         /  \
        20   30
```

Node 20 has no children.

Therefore:

```cpp
root->left->left == nullptr
root->left->right == nullptr
```

A missing child is represented using a null pointer in this linked representation.

This is important because traversal algorithms must check whether a pointer is null before accessing its data.

---

# 📖 CHAPTER 05 — Types of Binary Trees

Not all binary trees have the same structure.

Understanding their shapes is important for mathematical questions and complexity analysis.

We will study five major categories.

## 5.1 Full Binary Tree

A full binary tree is a binary tree in which every node has either:

- Exactly zero children.
- Exactly two children.

No node has only one child.

Example:

```text
                  A
                /   \
               B     C
              / \   / \
             D   E F   G
```

This is a full binary tree.

Why?

- A has two children.
- B has two children.
- C has two children.
- D, E, F and G have zero children.

Invalid example:

```text
             A
            /
           B
```

A has exactly one child.

Therefore, this is not a full binary tree.

## 5.2 Complete Binary Tree

A complete binary tree has:

1. Every level completely filled except possibly the last.
2. Nodes on the last level filled from left to right without gaps.

Example:

```text
                  A
                /   \
               B     C
              / \   /
             D   E F
```

This is complete.

The last level is not full, but its nodes are placed as far left as possible.

Invalid example:

```text
                  A
                /   \
               B     C
                \     \
                 E     G
```

There are gaps before the rightmost nodes.

Therefore, it is not complete.

### Why completeness matters

Heaps use complete binary trees.

Because of their structure, heaps can be stored efficiently using arrays.

We will explore this in Module 23.

## 5.3 Perfect Binary Tree

A perfect binary tree has:

1. Every internal node has exactly two children.
2. Every leaf exists at the same level.

Example:

```text
                  A
                /   \
               B     C
              / \   / \
             D   E F   G
```

Every internal node has two children.

Every leaf is at the same level.

Therefore, this is perfect.

### Mathematical property

For a perfect binary tree of height h, using root height 0:

\[
N=2^{h+1}-1
\]

For height 2:

\[
N=2^{3}-1
\]

\[
N=8-1=7
\]

## 5.4 Balanced Binary Tree

A balanced binary tree has a controlled difference between the heights of its left and right subtrees.

Different balanced-tree definitions use different balance conditions.

For example, an AVL tree requires the balance factor of every node to be -1, 0 or +1.

A simplified illustration:

```text
                  A
                /   \
               B     C
              / \     \
             D   E     F
```

A tree with reasonably controlled height can support efficient operations.

Do not assume that every tree that merely looks symmetrical is formally balanced under every definition.

## 5.5 Skewed Binary Tree

A skewed tree has nodes arranged mainly along one side.

### Left-skewed

```text
          A
         /
        B
       /
      C
     /
    D
```

### Right-skewed

```text
    A
     \
      B
       \
        C
         \
          D
```

These structures resemble linked lists.

Their height can become:

\[
h=n-1
\]

This can make certain recursive operations inefficient.

## 5.6 Degenerate Binary Tree

A degenerate binary tree is a tree in which every internal node has exactly one child.

Example:

```text
          10
            \
             20
               \
                30
                  \
                   40
```

It is effectively a chain.

A skewed tree is a common example of a degenerate tree.

## 5.7 Comparison Table

| Type | Main Condition |
|---|---|
| Full | Every node has 0 or 2 children |
| Complete | Last level filled from left to right |
| Perfect | All internal nodes have 2 children and all leaves are at the same level |
| Balanced | Height is controlled according to a balancing condition |
| Skewed | Nodes are concentrated along one side |
| Degenerate | Every internal node has exactly one child |

## 5.8 Common Examination Confusion ⚠️

Full, complete and perfect are not interchangeable terms.

For example:

A perfect binary tree is both full and complete.

But a complete binary tree is not necessarily full.

Example:

```text
          A
         / \
        B   C
       /
      D
```

This is complete but not full.

---

# 📖 CHAPTER 06 — Mathematical Properties of Binary Trees

This chapter is particularly important for AKTU and GATE preparation.

We will derive the formulas instead of memorising them blindly.

## 6.1 Maximum Nodes at Level L

Assume the root is at level 0.

Consider:

```text
Level 0:                  1

Level 1:                2

Level 2:              4

Level 3:            8
```

The number of nodes doubles at every level.

Therefore:

\[
MaximumNodesAtLevel(L)=2^L
\]

### Example

Find the maximum number of nodes at level 4.

\[
2^4=16
\]

Answer:

\[
\boxed{16}
\]

## 6.2 Maximum Nodes in a Binary Tree of Height H

If the root is at level 0, the last possible level is H.

The maximum number of nodes is:

\[
N=1+2+4+\dots+2^H
\]

This is a geometric series.

Using:

\[
1+2+4+\dots+2^H=2^{H+1}-1
\]

Therefore:

\[
\boxed{N_{max}=2^{H+1}-1}
\]

### Example

Maximum nodes for height 3:

\[
N=2^{4}-1
\]

\[
N=16-1
\]

\[
\boxed{N=15}
\]

## 6.3 Minimum Nodes in a Binary Tree of Height H

For a non-empty binary tree, the minimum number of nodes occurs when the tree is completely skewed.

Example:

```text
A
 \
  B
   \
    C
     \
      D
```

For height 3:

\[
N=4
\]

In general:

\[
\boxed{N_{min}=H+1}
\]

## 6.4 Minimum Height for N Nodes

A binary tree of height H can contain at most:

\[
2^{H+1}-1
\]

nodes.

Therefore:

\[
N\leq2^{H+1}-1
\]

Rearranging:

\[
N+1\leq2^{H+1}
\]

Taking logarithms:

\[
\log_2(N+1)\leq H+1
\]

Therefore:

\[
H\geq\log_2(N+1)-1
\]

Since height must be an integer:

\[
\boxed{H_{min}=\lceil\log_2(N+1)\rceil-1}
\]

### Example

Find minimum height for 15 nodes.

\[
H=\lceil\log_2(16)\rceil-1
\]

\[
H=4-1
\]

\[
\boxed{H=3}
\]

## 6.5 Maximum Height for N Nodes

The maximum height occurs in a skewed binary tree.

Therefore:

\[
\boxed{H_{max}=N-1}
\]

for a non-empty tree under the edge-based convention.

## 6.6 Relationship Between Leaf and Internal Nodes in a Full Binary Tree

Let:

- \(I\) = Number of internal nodes.
- \(L\) = Number of leaf nodes.

In a full binary tree, every internal node has exactly two children.

Every edge connects one parent to one child.

Therefore:

\[
E=2I
\]

But every non-empty tree has:

\[
E=N-1
\]

And:

\[
N=I+L
\]

Substitute:

\[
2I=I+L-1
\]

Therefore:

\[
\boxed{L=I+1}
\]

This is a very useful examination formula.

### Example

If a full binary tree contains 10 internal nodes:

\[
L=10+1
\]

\[
\boxed{L=11}
\]

Total nodes:

\[
N=I+L
\]

\[
N=10+11
\]

\[
\boxed{N=21}
\]

## 6.7 Number of Edges

For every non-empty tree:

\[
\boxed{E=N-1}
\]

Example:

If a binary tree has 12 nodes:

\[
E=12-1=11
\]

## 6.8 Formula Revision Table

| Property | Formula |
|---|---|
| Maximum nodes at level L | \(2^L\) |
| Maximum nodes at height H | \(2^{H+1}-1\) |
| Minimum nodes at height H | \(H+1\) |
| Minimum height for N nodes | \(\lceil\log_2(N+1)\rceil-1\) |
| Maximum height for N nodes | \(N-1\) |
| Edges in a non-empty tree | \(N-1\) |
| Leaves in a full binary tree | \(I+1\) |

---

# 📖 CHAPTER 07 — Binary Tree Memory Representation

Now let's understand something that is often invisible in textbook diagrams:

**How does a computer actually store a tree?** 💻

Consider:

```text
              10
             /  \
            20   30
```

The computer does not automatically understand the visual arrangement.

We must represent the relationships in memory.

Two major approaches are:

1. Linked representation.
2. Array representation.

## 7.1 Linked Representation

Each node stores:

- Data.
- Pointer to left child.
- Pointer to right child.

```text
          +-------------------+
          |       10          |
          |-------------------|
          | Left  → Address B |
          | Right → Address C |
          +-------------------+
```

The left and right pointers connect nodes.

### C++ structure

```cpp
struct Node {
    int data;
    Node* left;
    Node* right;
};
```

### Advantages

- Dynamic size.
- Convenient for irregular tree shapes.
- Nodes can be allocated as needed.
- Insertion and structural modifications are flexible.

### Disadvantages

- Extra memory is needed for pointers.
- Nodes may be scattered in memory.
- Pointer management requires care.

## 7.2 Array Representation

A complete binary tree can be represented efficiently using an array.

Consider:

```text
                A
              /   \
             B     C
            / \   / \
           D   E F   G
```

Store it in level order:

```text
Index:  0  1  2  3  4  5  6

Value:  A  B  C  D  E  F  G
```

The tree structure can be recovered using index calculations.

### For 0-based indexing

For a node at index i:

Left child:

\[
Left(i)=2i+1
\]

Right child:

\[
Right(i)=2i+2
\]

Parent:

\[
Parent(i)=\left\lfloor\frac{i-1}{2}\right\rfloor
\]

for \(i>0\).

### Example

For node B at index 1:

Left child:

\[
2(1)+1=3
\]

Index 3 contains D.

Right child:

\[
2(1)+2=4
\]

Index 4 contains E.

Therefore:

```text
          B
         / \
        D   E
```

## 7.3 Why Array Representation Works Well for Complete Trees

Complete trees have a predictable level-order arrangement.

There are very few unused positions.

For irregular trees, array representation can waste a lot of memory because missing children may require empty slots.

This is why heaps commonly use arrays, while general binary trees commonly use linked nodes.

## 7.4 C++ Array Representation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {

    vector<int> tree = {
        10, 20, 30, 40, 50, 60, 70
    };

    int index = 1;

    int left = 2 * index + 1;
    int right = 2 * index + 2;

    cout << "Node: " << tree[index] << '\n';

    cout << "Left Child: "
         << tree[left] << '\n';

    cout << "Right Child: "
         << tree[right] << '\n';

    return 0;
}
```

Output:

```text
Node: 20
Left Child: 40
Right Child: 50
```

---

# 📖 CHAPTER 08 — Linked and Array-Based Implementations

## 8.1 Linked Binary Tree Using C++20

Let's build a tree using dynamically allocated nodes.

```cpp
#include <iostream>
using namespace std;

struct Node {
    int data;
    Node* left;
    Node* right;

    Node(int value)
        : data(value),
          left(nullptr),
          right(nullptr) {}
};

int main() {

    Node* root = new Node(10);

    root->left = new Node(20);
    root->right = new Node(30);

    root->left->left = new Node(40);
    root->left->right = new Node(50);

    cout << root->data << '\n';

    cout << root->left->data << '\n';

    cout << root->right->data << '\n';

    return 0;
}
```

Output:

```text
10
20
30
```

## 8.2 Understanding Dynamic Allocation

```cpp
Node* root = new Node(10);
```

This creates a node dynamically.

The returned pointer stores its memory address.

```cpp
root->left = new Node(20);
```

This creates another node and stores its address in the left pointer of root.

## 8.3 Memory Management

When using raw pointers and `new`, allocated memory must eventually be released.

For a general binary tree, a postorder deletion strategy is useful:

```cpp
void destroyTree(Node* root) {

    if (root == nullptr) {
        return;
    }

    destroyTree(root->left);
    destroyTree(root->right);

    delete root;
}
```

Why this order?

1. Delete the left subtree.
2. Delete the right subtree.
3. Delete the current node.

Deleting the parent first would make it harder to safely access its child pointers afterward.

Modern C++ also supports smart pointers such as `std::unique_ptr`, which can automatically manage ownership.

## 8.4 When to Use Which Representation?

| Requirement | Suitable Representation |
|---|---|
| Complete binary tree | Array |
| Heap | Array |
| Irregular binary tree | Linked nodes |
| Dynamic tree construction | Linked nodes |
| Compact index-based access | Array |
| Flexible pointer relationships | Linked nodes |

---

# 📖 CHAPTER 09 — Preorder Traversal

Now comes one of the most important concepts in tree data structures.

A tree may contain many nodes.

How do we visit every node?

We need a systematic method.

This process is called **tree traversal**.

## 9.1 What is Tree Traversal?

Tree traversal is the process of visiting every node of a tree in a specified order.

There are four major traversal methods:

1. Preorder.
2. Inorder.
3. Postorder.
4. Level-order.

Let's begin with preorder.

## 9.2 Preorder Rule

Preorder follows:

\[
\boxed{Root \rightarrow Left \rightarrow Right}
\]

Remember:

**Root first, then left, then right.**

Consider:

```text
                    A
                   / \
                  B   C
                 / \ / \
                D  E F  G
```

Visit:

1. A
2. B
3. D
4. E
5. C
6. F
7. G

Result:

```text
A B D E C F G
```

## 9.3 Recursive Algorithm

```text
PREORDER(root)

1. If root is NULL:
       return

2. Visit root

3. PREORDER(root.left)

4. PREORDER(root.right)
```

## 9.4 C++20 Implementation

```cpp
#include <iostream>
using namespace std;

struct Node {
    char data;
    Node* left;
    Node* right;

    Node(char value)
        : data(value), left(nullptr), right(nullptr) {}
};

void preorder(Node* root) {

    if (root == nullptr) {
        return;
    }

    cout << root->data << " ";

    preorder(root->left);

    preorder(root->right);
}

int main() {

    Node* root = new Node('A');

    root->left = new Node('B');
    root->right = new Node('C');

    root->left->left = new Node('D');
    root->left->right = new Node('E');

    root->right->left = new Node('F');
    root->right->right = new Node('G');

    preorder(root);

    return 0;
}
```

Output:

```text
A B D E C F G
```

## 9.5 Dry Run

Initial tree:

```text
                    A
                   / \
                  B   C
                 / \
                D   E
```

Execution:

```text
preorder(A)
```

Visit A.

Then:

```text
preorder(B)
```

Visit B.

Then:

```text
preorder(D)
```

Visit D.

D has no children.

Return to B.

Now:

```text
preorder(E)
```

Visit E.

Return to A.

Now:

```text
preorder(C)
```

Visit C.

Final output:

```text
A B D E C
```

## 9.6 Applications

Preorder is useful when:

- Copying a tree structure.
- Serialising tree nodes in a suitable format.
- Processing a parent before its descendants.
- Generating prefix expressions from expression trees.

---

# 📖 CHAPTER 10 — Inorder Traversal

## 10.1 Inorder Rule

Inorder follows:

\[
\boxed{Left \rightarrow Root \rightarrow Right}
\]

Consider:

```text
                    A
                   / \
                  B   C
                 / \ / \
                D  E F  G
```

Visit:

1. D
2. B
3. E
4. A
5. F
6. C
7. G

Result:

```text
D B E A F C G
```

## 10.2 Recursive Algorithm

```text
INORDER(root)

1. If root is NULL:
       return

2. INORDER(root.left)

3. Visit root

4. INORDER(root.right)
```

## 10.3 C++20 Implementation

```cpp
void inorder(Node* root) {

    if (root == nullptr) {
        return;
    }

    inorder(root->left);

    cout << root->data << " ";

    inorder(root->right);
}
```

## 10.4 Dry Run

Tree:

```text
              A
             / \
            B   C
           / \
          D   E
```

Execution:

```text
inorder(A)
```

First process the left subtree.

```text
inorder(B)
```

First process D.

Visit D.

Return to B.

Visit B.

Process E.

Visit E.

Return to A.

Visit A.

Finally process C.

Result:

```text
D B E A C
```

## 10.5 Important BST Connection

When an ordinary Binary Search Tree satisfies its ordering property, inorder traversal produces values in non-decreasing order.

Example:

```text
                50
               /  \
              30   70
             / \   / \
            20 40 60 80
```

Inorder:

```text
20 30 40 50 60 70 80
```

This is one reason inorder traversal is particularly important.

We will explore this deeply in Module 21.

---

# 📖 CHAPTER 11 — Postorder Traversal

## 11.1 Postorder Rule

Postorder follows:

\[
\boxed{Left \rightarrow Right \rightarrow Root}
\]

The root is visited last.

Consider:

```text
                    A
                   / \
                  B   C
                 / \ / \
                D  E F  G
```

Visit:

1. D
2. E
3. B
4. F
5. G
6. C
7. A

Result:

```text
D E B F G C A
```

## 11.2 Recursive Algorithm

```text
POSTORDER(root)

1. If root is NULL:
       return

2. POSTORDER(root.left)

3. POSTORDER(root.right)

4. Visit root
```

## 11.3 C++20 Implementation

```cpp
void postorder(Node* root) {

    if (root == nullptr) {
        return;
    }

    postorder(root->left);

    postorder(root->right);

    cout << root->data << " ";
}
```

## 11.4 Why Visit the Root Last?

Imagine deleting an entire tree.

You should delete children before deleting their parent.

This is naturally expressed through postorder traversal.

Other applications include:

- Evaluating expression trees.
- Deleting tree structures.
- Processing child dependencies before parents.

---

# 📖 CHAPTER 12 — Level-Order Traversal

The previous traversals follow recursive depth-first patterns.

Now we need a traversal that visits nodes level by level.

## 12.1 What is Level-Order Traversal?

Level-order traversal visits nodes from top to bottom, processing each level from left to right.

Example:

```text
                    A
                   / \
                  B   C
                 / \   \
                D   E   F
```

Level 0:

```text
A
```

Level 1:

```text
B C
```

Level 2:

```text
D E F
```

Final result:

```text
A B C D E F
```

This is also called breadth-first traversal of a tree.

## 12.2 Why Do We Need a Queue?

A queue follows FIFO:

**First In, First Out.**

We need to process nodes in the order they are discovered.

That makes a queue a natural choice.

## 12.3 Algorithm

```text
LEVEL_ORDER(root)

1. If root is NULL:
       return

2. Create an empty queue.

3. Insert root into queue.

4. While queue is not empty:

       a. Remove front node.

       b. Visit that node.

       c. If left child exists:
              Insert left child.

       d. If right child exists:
              Insert right child.
```

## 12.4 C++20 Implementation

```cpp
#include <iostream>
#include <queue>
using namespace std;

void levelOrder(Node* root) {

    if (root == nullptr) {
        return;
    }

    queue<Node*> q;

    q.push(root);

    while (!q.empty()) {

        Node* current = q.front();

        q.pop();

        cout << current->data << " ";

        if (current->left != nullptr) {
            q.push(current->left);
        }

        if (current->right != nullptr) {
            q.push(current->right);
        }
    }
}
```

## 12.5 Detailed Dry Run

Tree:

```text
                    A
                   / \
                  B   C
                 / \   \
                D   E   F
```

Initial state:

```text
Queue: [A]
Output: []
```

Remove A.

```text
Output: A
Queue: [B, C]
```

Remove B.

```text
Output: A B
Queue: [C, D, E]
```

Remove C.

```text
Output: A B C
Queue: [D, E, F]
```

Remove D.

```text
Output: A B C D
Queue: [E, F]
```

Remove E.

```text
Output: A B C D E
Queue: [F]
```

Remove F.

```text
Output: A B C D E F
Queue: []
```

Traversal complete.

## 12.6 Complexity

Every node is inserted into the queue once and removed once.

Therefore:

\[
Time=O(N)
\]

Auxiliary space:

\[
O(W)
\]

Where W is the maximum width of the tree.

In the worst case:

\[
Space=O(N)
\]

---

# 📖 CHAPTER 13 — Recursive Tree Traversal

Let's understand why recursion works so naturally with trees.

## 13.1 A Tree Contains Smaller Trees

Consider:

```text
                 A
                / \
               B   C
              / \
             D   E
```

The tree rooted at A contains:

- The left subtree rooted at B.
- The right subtree rooted at C.

The subtree rooted at B contains:

- The subtree rooted at D.
- The subtree rooted at E.

The same structure repeats.

This is called a recursive structure.

## 13.2 Recursive Thinking

A recursive function solves a problem by solving smaller versions of the same problem.

For a binary tree:

```text
Process current node
Process left subtree
Process right subtree
```

Each subtree follows the same logic.

## 13.3 Base Case

Every recursive tree traversal needs a stopping condition.

```cpp
if (root == nullptr) {
    return;
}
```

Without a correct base case, the function may attempt to access a nonexistent node.

## 13.4 Recursion Call Stack

Consider:

```cpp
void preorder(Node* root) {

    if (root == nullptr) {
        return;
    }

    cout << root->data << " ";

    preorder(root->left);

    preorder(root->right);
}
```

When a function calls another function, the program stores information about the current function in the call stack.

A simplified execution:

```text
preorder(A)
    |
    +── preorder(B)
            |
            +── preorder(D)
                    |
                    +── preorder(NULL)
```

When a call finishes, execution returns to the previous function.

This is called returning from recursion.

## 13.5 Complexity of Recursive Traversal

Every node is visited exactly once.

Therefore:

\[
Time=O(N)
\]

Auxiliary recursion-stack space depends on tree height:

\[
Space=O(H)
\]

For a balanced tree:

\[
H=O(\log N)
\]

For a skewed tree:

\[
H=O(N)
\]

This distinction is important.

---

# 📖 CHAPTER 14 — Iterative Tree Traversal

Recursive traversal is elegant, but sometimes we need iterative implementations.

Iterative algorithms use explicit data structures instead of relying on recursive function calls.

## 14.1 Why Iterative Traversal?

Advantages:

- Explicit control over memory used by the algorithm.
- Avoids deep recursive call stacks.
- Useful when implementing traversal in environments with recursion-depth limitations.

We will use:

- Stack for depth-first traversals.
- Queue for level-order traversal.

## 14.2 Iterative Preorder

Recall:

```text
Root → Left → Right
```

We use a stack.

Because a stack follows LIFO, we push the right child first and the left child second.

That ensures the left child is processed first.

### C++20

```cpp
#include <iostream>
#include <stack>
using namespace std;

void iterativePreorder(Node* root) {

    if (root == nullptr) {
        return;
    }

    stack<Node*> st;

    st.push(root);

    while (!st.empty()) {

        Node* current = st.top();

        st.pop();

        cout << current->data << " ";

        if (current->right != nullptr) {
            st.push(current->right);
        }

        if (current->left != nullptr) {
            st.push(current->left);
        }
    }
}
```

## 14.3 Iterative Inorder

We use a stack to simulate recursive traversal.

### C++20

```cpp
#include <iostream>
#include <stack>
using namespace std;

void iterativeInorder(Node* root) {

    stack<Node*> st;

    Node* current = root;

    while (current != nullptr || !st.empty()) {

        while (current != nullptr) {

            st.push(current);

            current = current->left;
        }

        current = st.top();

        st.pop();

        cout << current->data << " ";

        current = current->right;
    }
}
```

## 14.4 Iterative Postorder

One useful method uses two stacks.

### C++20

```cpp
#include <iostream>
#include <stack>
using namespace std;

void iterativePostorder(Node* root) {

    if (root == nullptr) {
        return;
    }

    stack<Node*> s1;
    stack<Node*> s2;

    s1.push(root);

    while (!s1.empty()) {

        Node* current = s1.top();

        s1.pop();

        s2.push(current);

        if (current->left != nullptr) {
            s1.push(current->left);
        }

        if (current->right != nullptr) {
            s1.push(current->right);
        }
    }

    while (!s2.empty()) {

        cout << s2.top()->data << " ";

        s2.pop();
    }
}
```

## 14.5 Traversal Comparison

| Traversal | Visiting Order | Typical Data Structure |
|---|---|---|
| Preorder | Root → Left → Right | Stack / Recursion |
| Inorder | Left → Root → Right | Stack / Recursion |
| Postorder | Left → Right → Root | Stack / Recursion |
| Level-order | Level by level | Queue |

---

# 📖 CHAPTER 15 — Binary Tree Construction from Traversal Sequences

Now we move toward a more interesting problem.

Suppose someone gives you:

```text
Inorder:   D B E A F C
Preorder:  A B D E C F
```

Can you reconstruct the original tree?

Yes, under appropriate conditions.

## 15.1 Construction Using Preorder and Inorder

Remember:

Preorder:

\[
Root \rightarrow Left \rightarrow Right
\]

Inorder:

\[
Left \rightarrow Root \rightarrow Right
\]

The first element of preorder is always the root.

Here:

```text
Preorder: A B D E C F
```

Therefore:

```text
Root = A
```

Now find A in inorder:

```text
D B E | A | F C
```

Everything before A belongs to the left subtree.

Everything after A belongs to the right subtree.

Therefore:

Left subtree:

```text
D B E
```

Right subtree:

```text
F C
```

Now repeat recursively.

### Reconstructed tree

```text
                  A
                 / \
                B   C
               / \ /
              D  E F
```

## 15.2 Important Condition

Reconstruction from preorder and inorder is straightforward when all node values are unique.

If duplicate values exist, the traversal sequences may not uniquely identify the original tree.

## 15.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <unordered_map>
using namespace std;

struct Node {
    char data;
    Node* left;
    Node* right;

    Node(char value)
        : data(value), left(nullptr), right(nullptr) {}
};

Node* buildTree(
    const vector<char>& preorder,
    int preStart,
    int preEnd,
    int inStart,
    int inEnd,
    const unordered_map<char, int>& position
) {

    if (preStart > preEnd || inStart > inEnd) {
        return nullptr;
    }

    char rootValue = preorder[preStart];

    Node* root = new Node(rootValue);

    int rootIndex = position.at(rootValue);

    int leftSize = rootIndex - inStart;

    root->left = buildTree(
        preorder,
        preStart + 1,
        preStart + leftSize,
        inStart,
        rootIndex - 1,
        position
    );

    root->right = buildTree(
        preorder,
        preStart + leftSize + 1,
        preEnd,
        rootIndex + 1,
        inEnd,
        position
    );

    return root;
}
```

This implementation assumes:

- Both traversals describe the same valid binary tree.
- Every value is unique.
- The values in the position map are valid.

With a hash map, the expected construction time is:

\[
O(N)
\]

The recursion stack uses:

\[
O(H)
\]

additional space, excluding the input arrays and lookup map.

## 15.4 Construction Using Inorder and Postorder

Postorder follows:

\[
Left \rightarrow Right \rightarrow Root
\]

Therefore, the last element of postorder is the root.

Example:

```text
Postorder: D E B F C A
```

Root:

```text
A
```

Locate A in inorder and divide the sequence into left and right subtrees.

The same recursive principle applies.

## 15.5 Important Examination Point

A unique binary tree can be reconstructed using:

- Inorder + Preorder, with unique values.
- Inorder + Postorder, with unique values.

Preorder + Postorder alone does not generally determine a unique binary tree.

---

# 📖 CHAPTER 16 — Expression Trees and Real-World Applications

Trees are not just academic structures.

They appear in actual programming systems.

## 16.1 Expression Tree

An expression tree represents a mathematical expression.

Consider:

\[
(3+5)\times2
\]

Its tree representation:

```text
                 *
                / \
               +   2
              / \
             3   5
```

Operators become internal nodes.

Operands become leaf nodes.

## 16.2 Traversal Connection

Preorder:

```text
* + 3 5 2
```

This corresponds to prefix notation.

Inorder:

```text
3 + 5 * 2
```

The expression requires parentheses to preserve the exact structure.

Postorder:

```text
3 5 + 2 *
```

This corresponds to postfix notation.

## 16.3 Compiler Connection

A compiler often transforms source code into an intermediate representation that includes tree-like structures.

For example:

```cpp
int result = a + b * c;
```

A simplified expression tree:

```text
              +
             / \
            a   *
               / \
              b   c
```

The tree captures operator precedence.

## 16.4 Filesystem Connection

A directory hierarchy:

```text
Project
 |
 +── src
 |    |
 |    +── main.cpp
 |
 +── include
 |
 +── tests
```

A tree representation makes recursive directory traversal possible.

## 16.5 Document Object Model

HTML documents have hierarchical element relationships.

Example:

```html
<html>
  <body>
    <h1>Hello</h1>
    <p>Welcome</p>
  </body>
</html>
```

A simplified hierarchy:

```text
html
 |
 +── body
      |
      +── h1
      |
      +── p
```

This is a tree-like representation of document structure.

---

# 📖 CHAPTER 17 — Correctness, Complexity and Debugging

## 17.1 Traversal Complexity

All four standard traversals visit every node exactly once.

Therefore:

\[
\boxed{Time=O(N)}
\]

| Traversal | Time Complexity | Auxiliary Space |
|---|---|---|
| Recursive Preorder | O(N) | O(H) |
| Recursive Inorder | O(N) | O(H) |
| Recursive Postorder | O(N) | O(H) |
| Iterative Preorder | O(N) | O(H) |
| Iterative Inorder | O(N) | O(H) |
| Iterative Postorder | O(N) | O(N) for two stacks |
| Level-order | O(N) | O(W) |

Where:

- N = Number of nodes.
- H = Tree height.
- W = Maximum tree width.

## 17.2 Common Mistakes

### Mistake 1: Forgetting the NULL condition

Incorrect:

```cpp
cout << root->data;
```

If root is null, accessing its data is invalid.

Correct:

```cpp
if (root == nullptr) {
    return;
}
```

### Mistake 2: Confusing traversal orders

Remember:

```text
Preorder:  Root Left Right
Inorder:   Left Root Right
Postorder: Left Right Root
```

### Mistake 3: Pushing children in the wrong order

For iterative preorder, push right before left.

Otherwise, the right subtree may be processed first.

### Mistake 4: Incorrect height convention

Clarify whether height counts edges or nodes.

### Mistake 5: Memory leaks

Every dynamically allocated node must have a valid ownership and destruction strategy.

### Mistake 6: Assuming all binary trees are BSTs

A binary tree only limits the number of children.

A BST adds an ordering rule.

## 17.3 Debugging Checklist

When a traversal produces incorrect output, inspect:

- Is the root correct?
- Are left and right children connected correctly?
- Is the null condition present?
- Is the visit operation placed at the correct position?
- Are recursive calls in the correct order?
- Are pointers valid?
- Are there cycles caused by incorrect pointer connections?

---

# 📖 CHAPTER 18 — Tree Laboratory, Assessments and Engineering Challenge

This chapter turns theoretical knowledge into practical ability.

## 18.1 Coding Exercise Bank

### Level 1 — Fundamentals

1. Create a binary tree with five nodes.
2. Count the number of nodes.
3. Count the number of leaf nodes.
4. Count the number of internal nodes.
5. Calculate the height of a tree.
6. Calculate the degree of every node.
7. Find the maximum value in a binary tree.
8. Find the minimum value in a binary tree.
9. Search for a value in a binary tree.
10. Print all nodes at a particular depth.

### Level 2 — Traversals

11. Implement preorder traversal.
12. Implement inorder traversal.
13. Implement postorder traversal.
14. Implement level-order traversal.
15. Implement iterative preorder.
16. Implement iterative inorder.
17. Implement iterative postorder.
18. Print nodes level by level.
19. Calculate the sum of all nodes.
20. Calculate the average node value.

### Level 3 — Structural Problems

21. Check whether two binary trees are identical.
22. Check whether a binary tree is symmetric.
23. Find the maximum depth.
24. Find the minimum depth.
25. Count nodes with exactly one child.
26. Count nodes with two children.
27. Find the diameter of a binary tree.
28. Find the lowest common ancestor.
29. Mirror a binary tree.
30. Check whether a binary tree is balanced.

### Level 4 — Construction and Advanced Problems

31. Construct a tree from preorder and inorder.
32. Construct a tree from postorder and inorder.
33. Serialize a binary tree.
34. Deserialize a binary tree.
35. Print the boundary of a binary tree.
36. Perform zigzag level-order traversal.
37. Find the right-side view.
38. Find the left-side view.
39. Perform vertical order traversal.
40. Find the top and bottom views.

These are learning exercises, not a claim that every problem has been fully solved in this README.

Detailed problem solutions should follow the repository's established problem-solution format.

## 18.2 Mathematical Assessment

Solve the following independently.

**Q1.** Find the maximum number of nodes at level 5.

**Q2.** Find the maximum number of nodes in a binary tree of height 4.

**Q3.** Find the minimum number of nodes in a binary tree of height 6.

**Q4.** A full binary tree contains 15 internal nodes. Find its number of leaves.

**Q5.** Find the minimum possible height of a binary tree containing 31 nodes.

**Q6.** How many edges exist in a tree containing 25 nodes?

### Answers

**A1.**

\[
2^5=32
\]

**A2.**

\[
2^{4+1}-1=31
\]

**A3.**

\[
6+1=7
\]

**A4.**

\[
L=I+1=15+1=16
\]

**A5.**

\[
H=\lceil\log_2(31+1)\rceil-1
\]

\[
H=5-1=4
\]

**A6.**

\[
E=N-1=25-1=24
\]

## 18.3 Traversal Thinking Challenge 🧩

Consider:

```text
                    1
                   / \
                  2   3
                 / \   \
                4   5   6
```

Find:

1. Preorder.
2. Inorder.
3. Postorder.
4. Level-order.

### Solution

Preorder:

```text
1 2 4 5 3 6
```

Inorder:

```text
4 2 5 1 3 6
```

Postorder:

```text
4 5 2 6 3 1
```

Level-order:

```text
1 2 3 4 5 6
```

## 18.4 Engineering Challenge — Tree Explorer

Build a small command-line application called:

**Tree Explorer 🌳**

### Objective

Create a program that constructs and analyses a binary tree.

### Required features

1. Create a binary tree.
2. Display preorder traversal.
3. Display inorder traversal.
4. Display postorder traversal.
5. Display level-order traversal.
6. Count total nodes.
7. Count leaf nodes.
8. Calculate tree height.
9. Find the maximum element.
10. Find the minimum element.
11. Search for a given value.
12. Destroy the tree safely.

### Technical requirements

- Use C++20.
- Use a clearly defined `Node` structure.
- Handle empty trees.
- Validate input where appropriate.
- Avoid memory leaks.
- Separate tree operations into functions.
- Test balanced, incomplete and skewed trees.

### Optional advanced features

- Tree visualisation using ASCII.
- Tree construction from traversal sequences.
- Iterative traversal support.
- Tree comparison.
- Tree mirroring.

### Expected learning outcome

By completing this project, you should be able to connect tree theory with actual software implementation.

---

# 🎓 AKTU EXAMINATION PREPARATION

## Important Theory Questions

1. Define a tree and explain its terminology with a suitable diagram.
2. Explain binary trees and their properties.
3. Differentiate between full, complete and perfect binary trees.
4. Explain the mathematical properties of binary trees.
5. Explain linked and array representations of binary trees.
6. Explain preorder, inorder and postorder traversal with examples.
7. Write an algorithm for level-order traversal.
8. Construct a binary tree using given inorder and preorder sequences.
9. Explain recursive and iterative tree traversal.
10. Explain the applications of binary trees.

## Important Programming Questions

1. Write a C++ program for preorder traversal.
2. Write a C++ program for inorder traversal.
3. Write a C++ program for postorder traversal.
4. Write a C++ program for level-order traversal.
5. Find the height of a binary tree.
6. Count leaf nodes.
7. Construct a binary tree from traversal sequences.
8. Search an element in a binary tree.

## Important Complexity Facts

| Operation | Complexity |
|---|---|
| Preorder | O(N) |
| Inorder | O(N) |
| Postorder | O(N) |
| Level-order | O(N) |
| Height calculation | O(N) |
| Node counting | O(N) |
| Leaf counting | O(N) |
| Searching in an ordinary binary tree | O(N) |

---

# 🧠 GATE PREPARATION CONNECTION

The following concepts are especially important for mathematical and algorithmic reasoning:

- Tree terminology.
- Number of nodes at different levels.
- Maximum and minimum height.
- Full and complete binary tree properties.
- Traversal sequences.
- Tree reconstruction.
- Recursive complexity.
- Relationship between tree height and traversal space.
- Binary tree versus Binary Search Tree.
- Identifying valid and invalid traversal sequences.

### Important conceptual distinction

A normal binary tree does not guarantee:

\[
O(\log N)
\]

searching time.

Searching an arbitrary binary tree may require:

\[
O(N)
\]

because there is no guaranteed ordering property.

A balanced BST is a different structure and is studied in Module 21.

---

# 🛠️ SYSTEMS ENGINEERING CONNECTION

The purpose of this module is not only to solve examination questions.

You should be able to recognise tree structures in actual software.

| Engineering Area | Tree Concept |
|---|---|
| Linux filesystem | Directory hierarchy |
| Android development | UI and component hierarchy |
| Compiler development | Syntax trees and AST |
| Database systems | Index structures |
| Programming languages | Expression trees |
| Software tooling | Dependency hierarchies |
| Search systems | Tree-based searching |

### Suggested practical exercises

1. Build a filesystem hierarchy visualiser.
2. Build an expression-tree evaluator.
3. Build a directory traversal utility.
4. Build an ASCII binary-tree visualiser.
5. Build a tree serialisation and deserialisation utility.

These projects will prepare you for more advanced systems-oriented data structures.

---

# 🏁 MODULE 20 COMPLETION CHECKLIST

Use this checklist to assess actual learning progress.

## Conceptual Mastery

- [ ] Understand why tree structures are required.
- [ ] Understand tree terminology.
- [ ] Understand degree, depth, height and level.
- [ ] Understand binary tree fundamentals.
- [ ] Differentiate binary tree types.
- [ ] Derive mathematical properties.

## Implementation Mastery

- [ ] Implement linked binary trees.
- [ ] Understand array representation.
- [ ] Implement preorder traversal.
- [ ] Implement inorder traversal.
- [ ] Implement postorder traversal.
- [ ] Implement level-order traversal.
- [ ] Implement iterative traversals.
- [ ] Construct trees from traversal sequences.
- [ ] Calculate tree height and node counts.
- [ ] Manage memory safely.

## Problem-Solving Mastery

- [ ] Solve basic tree problems independently.
- [ ] Perform traversal dry runs without assistance.
- [ ] Analyse recursive complexity.
- [ ] Solve tree construction problems.
- [ ] Handle empty and skewed trees.
- [ ] Complete the Tree Explorer project.

## Five Assessment Levels

| Assessment | Description | Status |
|---|---|---|
| A1 | Concept Test | Not Started |
| A2 | Mathematical Test | Not Started |
| A3 | Implementation Test | Not Started |
| A4 | Problem-Solving Test | Not Started |
| A5 | Engineering Challenge | Not Started |

### Mastery Tracking

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

**Documentation completion does not automatically mean mastery.**

You should be able to explain, implement and apply the concepts independently.

---

# 🚀 WHAT COMES NEXT?

## Module 21 — Binary Search Trees & Ordered Structures

Now that you understand binary trees, we will introduce an important additional rule:

**The Binary Search Tree ordering property.**

For a conventional BST with distinct keys:

```text
        Left Subtree < Root < Right Subtree
```

This ordering makes searching, insertion and deletion much more structured.

You will learn:

- BST construction.
- Searching.
- Insertion.
- Deletion.
- Minimum and maximum.
- Inorder successor and predecessor.
- BST validation.
- Balanced versus unbalanced BST.
- C++ STL `set` and `map`.

The next step is to understand how a simple binary tree becomes an ordered searching structure. 🌳
