# Module 22 — Balanced Trees, Tries & Range Query Structures 🌳

> **Stage IV — Trees & Advanced Data Structures**  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Learning Level:** Beginner → Intermediate → Advanced  
> **Prerequisites:** Module 20 — Binary Trees & Tree Traversals; Module 21 — Binary Search Trees & Ordered Structures.

---

# 🧭 0. Welcome to Advanced Tree Engineering

Imagine you have a library containing one million books.

You want to:

- Find a particular book.
- Insert a new book.
- Remove an old book.
- Find all books within a particular ID range.
- Search for every title beginning with "comp".
- Update information without rebuilding the entire library.

A basic Binary Search Tree can help with these operations.

But it has limitations.

Remember what happened when we inserted sorted values into an ordinary BST?

```text
10
  \
   20
     \
      30
        \
         40
           \
            50
```

Our beautiful tree became a linked-list-looking structure. 😭

Its height increased, and searching could become O(N).

Now imagine a structure that automatically reorganises itself to maintain a controlled height.

That is the idea behind **balanced trees**.

But we also have another problem.

Suppose an array contains one million numbers, and someone repeatedly asks:

"What is the sum of elements from index 100 to index 50,000?"

Calculating every query from scratch is expensive.

We need specialised structures for range queries.

And suppose someone types:

```text
comp
```

into a search box.

The application should suggest:

```text
computer
compiler
company
comparison
```

That is where Tries become useful.

This module combines these three major areas:

1. Balanced search structures.
2. Prefix-based search structures.
3. Efficient range-query structures.

## 🎯 Learning Objectives

By completing this module, you should be able to:

- Understand why ordinary BSTs become inefficient.
- Understand height-balanced search trees.
- Perform AVL rotations.
- Understand Red-Black Tree properties.
- Understand B-Tree and B+ Tree structures.
- Implement Trie insertion, searching and deletion.
- Understand prefix searching and autocomplete.
- Implement Fenwick Trees.
- Implement Segment Trees.
- Understand lazy propagation.
- Understand Sparse Tables.
- Analyse time and space complexity.
- Select suitable structures for practical engineering problems.

---

# 🗺️ 1. Module Roadmap

| Chapter | Topic | Learning Objective |
|---|---|---|
| 01 | Limitations of Ordinary BSTs | Understand why balancing is necessary |
| 02 | Introduction to Balanced Search Trees | Understand height balancing |
| 03 | AVL Tree Fundamentals | Understand AVL structure and balance factors |
| 04 | AVL Rotations | Learn LL, RR, LR and RL rotations |
| 05 | AVL Insertion and Deletion | Maintain AVL balance after modifications |
| 06 | Red-Black Tree Fundamentals | Understand colour-based balancing |
| 07 | Red-Black Tree Properties and Balancing | Understand insertion and deletion repair |
| 08 | B-Tree Fundamentals | Understand multiway search trees |
| 09 | B-Tree Insertion and Deletion | Maintain B-Tree properties |
| 10 | B+ Tree Fundamentals | Understand database-oriented indexing |
| 11 | B-Tree Versus B+ Tree | Compare storage-oriented structures |
| 12 | Trie Data Structure | Understand prefix-based organisation |
| 13 | Trie Insertion, Searching and Deletion | Implement Trie operations |
| 14 | Prefix Searching and Autocomplete | Build practical text-search features |
| 15 | Range Query Fundamentals | Understand range-query problems |
| 16 | Fenwick Tree / Binary Indexed Tree | Implement efficient prefix queries |
| 17 | Segment Tree Fundamentals | Build range-query trees |
| 18 | Segment Tree Updates and Lazy Propagation | Handle dynamic range operations |
| 19 | Sparse Table Fundamentals | Answer static range queries |
| 20 | Complexity and Structure Selection | Choose appropriate data structures |
| 21 | Engineering Laboratory and Assessments | Apply advanced structures |

---

# 📖 CHAPTER 01 — Limitations of Ordinary Binary Search Trees

## 1.1 Remember the BST rule

In Module 21, we learned:

```text
          ROOT
         /    \
     SMALLER  GREATER
```

For every node:

- Smaller keys belong in the left subtree.
- Greater keys belong in the right subtree.

Example:

```text
                  40
                /    \
               20    60
              / \    / \
             10 30  50 70
```

This is a good-looking BST.

Searching follows a path from the root.

But the BST itself does not guarantee that its height remains small.

## 1.2 The Problem: Insertion Order

Consider inserting:

```text
10, 20, 30, 40, 50, 60, 70
```

The resulting BST:

```text
10
  \
   20
     \
      30
        \
         40
           \
            50
              \
               60
                 \
                  70
```

This is a skewed BST.

Its height is:

\[
H=N-1
\]

For seven nodes:

\[
H=6
\]

A search may examine all seven nodes.

Therefore:

\[
Search=O(N)
\]

## 1.3 Compare With a Balanced Tree

Now arrange the same values like this:

```text
                   40
                 /    \
                20    60
               / \    / \
              10 30  50 70
```

The height is:

\[
H=2
\]

The structure is much shorter.

Searching requires fewer comparisons.

The important idea:

> A tree's height determines how many levels an operation may need to visit.

## 1.4 What Does Balancing Mean?

Balancing means maintaining a tree structure whose height remains controlled relative to its number of nodes.

For many self-balancing search trees:

\[
H=O(\log N)
\]

This allows searching, insertion and deletion to operate in logarithmic time.

## 1.5 Important Distinction

A balanced tree does not necessarily mean that its left and right subtrees have exactly equal numbers of nodes.

Different structures use different balancing rules.

For example:

- AVL Trees use a strict height-balance condition.
- Red-Black Trees use colour and black-height properties.
- B-Trees use occupancy and equal leaf-depth requirements.

We will study each separately.

---

# 📖 CHAPTER 02 — Introduction to Balanced Search Trees

## 2.1 The Height Problem

A binary tree can grow in different shapes.

Consider three structures:

**Balanced-looking:**

```text
                 40
               /    \
             20      60
            / \      / \
           10 30    50 70
```

**Left-skewed:**

```text
                  70
                 /
                60
               /
              50
             /
            40
```

**Right-skewed:**

```text
        10
          \
           20
             \
              30
                \
                 40
```

The number of nodes may be similar, but the heights are different.

## 2.2 Why Does Height Matter?

Suppose searching follows one root-to-leaf path.

Each level requires at most one comparison and one direction decision.

Therefore:

\[
Search=O(H)
\]

If:

\[
H=O(\log N)
\]

then:

\[
Search=O(\log N)
\]

If:

\[
H=O(N)
\]

then:

\[
Search=O(N)
\]

## 2.3 Two Important Families

### Binary self-balancing search trees

Examples:

- AVL Tree.
- Red-Black Tree.

They maintain a binary search tree ordering property while controlling height.

### Multiway search trees

Examples:

- B-Tree.
- B+ Tree.

They allow a node to contain multiple keys and have multiple children.

This reduces tree height and is particularly useful for storage systems.

## 2.4 Engineering Analogy

Imagine a company with a reporting hierarchy.

If every employee reports to exactly one person, and everyone is arranged in a very long chain, communication to the bottom becomes inefficient.

A more balanced hierarchy distributes the organisation across multiple levels.

Similarly, a balanced tree prevents excessive depth.

---

# 📖 CHAPTER 03 — AVL Tree Fundamentals

## 3.1 What is an AVL Tree?

An AVL Tree is a self-balancing Binary Search Tree.

Its name comes from its inventors, Georgy Adelson-Velsky and Evgenii Landis.

The main idea is simple:

Every node must maintain a limited difference between the heights of its left and right subtrees.

## 3.2 Balance Factor

The balance factor of a node is:

\[
BF=Height(LeftSubtree)-Height(RightSubtree)
\]

For every node in a valid AVL tree:

\[
\boxed{BF\in\{-1,0,+1\}}
\]

That means:

- BF = 0: both subtree heights are equal.
- BF = +1: left subtree is one level taller.
- BF = -1: right subtree is one level taller.

If the balance factor becomes:

\[
BF=+2
\]

or:

\[
BF=-2
\]

the node is unbalanced.

## 3.3 Visualising Balance Factor

Consider:

```text
                  40
                 /  \
                20   60
               / \
              10 30
```

Assume edge-based height.

Left subtree height:

\[
H_L=1
\]

Right subtree height:

\[
H_R=0
\]

Therefore:

\[
BF(40)=1-0=+1
\]

The node is balanced.

## 3.4 Another Example

```text
                  40
                 /
                20
               /
              10
```

For node 40:

Left subtree height:

\[
H_L=1
\]

Right subtree height:

\[
H_R=-1
\]

Therefore:

\[
BF(40)=1-(-1)=2
\]

The node is unbalanced.

## 3.5 AVL Node Structure in C++20

```cpp
struct Node {
    int key;

    Node* left;
    Node* right;

    int height;

    Node(int value)
        : key(value),
          left(nullptr),
          right(nullptr),
          height(0) {}
};
```

A height field is stored in each node so that balance calculations can be performed efficiently.

## 3.6 Height Helper

Using edge-based height:

```cpp
int height(Node* node) {
    return node == nullptr ? -1 : node->height;
}
```

## 3.7 Balance Factor Helper

```cpp
int balanceFactor(Node* node) {

    if (node == nullptr) {
        return 0;
    }

    return height(node->left) -
           height(node->right);
}
```

## 3.8 Update Height

```cpp
void updateHeight(Node* node) {

    if (node == nullptr) {
        return;
    }

    node->height = 1 + max(
        height(node->left),
        height(node->right)
    );
}
```

These three helper functions form the foundation of an AVL implementation.

---

# 📖 CHAPTER 04 — AVL Rotations

Now comes the most important part of AVL Trees.

**Rotations restore balance while preserving BST ordering.**

Think of a rotation as rearranging connected nodes without changing their sorted order.

There are four major cases:

1. LL.
2. RR.
3. LR.
4. RL.

Let's understand them visually.

## 4.1 LL Case — Left-Left Imbalance

Insert:

```text
30, 20, 10
```

Before balancing:

```text
           30
          /
         20
        /
       10
```

The imbalance occurs because a node became too heavy on the left side of its left child.

This is called LL imbalance.

### Solution: Right Rotation

Perform a right rotation at 30.

After rotation:

```text
           20
          /  \
         10   30
```

The tree is balanced.

### Right Rotation Implementation

```cpp
Node* rotateRight(Node* y) {

    Node* x = y->left;
    Node* T2 = x->right;

    x->right = y;
    y->left = T2;

    updateHeight(y);
    updateHeight(x);

    return x;
}
```

### Understand the pointer changes

Before:

```text
        y
       /
      x
       \
        T2
```

After:

```text
        x
         \
          y
         /
        T2
```

The subtree T2 is transferred to the left side of y.

The BST ordering property is preserved.

## 4.2 RR Case — Right-Right Imbalance

Insert:

```text
10, 20, 30
```

Before balancing:

```text
10
  \
   20
     \
      30
```

The tree is too heavy on the right side of the right child.

### Solution: Left Rotation

After rotation:

```text
           20
          /  \
         10   30
```

### Left Rotation Implementation

```cpp
Node* rotateLeft(Node* x) {

    Node* y = x->right;
    Node* T2 = y->left;

    y->left = x;
    x->right = T2;

    updateHeight(x);
    updateHeight(y);

    return y;
}
```

## 4.3 LR Case — Left-Right Imbalance

Insert:

```text
30, 10, 20
```

Before balancing:

```text
           30
          /
         10
           \
            20
```

The imbalance occurs:

- In the left subtree.
- Specifically, in the right subtree of the left child.

### Solution

Two rotations are required.

Step 1: Left rotation at 10.

```text
           30
          /
         20
        /
       10
```

Step 2: Right rotation at 30.

```text
           20
          /  \
         10   30
```

Implementation:

```cpp
root->left = rotateLeft(root->left);
root = rotateRight(root);
```

## 4.4 RL Case — Right-Left Imbalance

Insert:

```text
10, 30, 20
```

Before balancing:

```text
10
  \
   30
  /
 20
```

The imbalance occurs:

- In the right subtree.
- Specifically, in the left subtree of the right child.

### Solution

Step 1: Right rotation at 30.

```text
10
  \
   20
     \
      30
```

Step 2: Left rotation at 10.

```text
           20
          /  \
         10   30
```

Implementation:

```cpp
root->right = rotateRight(root->right);
root = rotateLeft(root);
```

## 4.5 Rotation Summary

| Imbalance | Pattern | Correction |
|---|---|---|
| LL | Left of Left | Right Rotation |
| RR | Right of Right | Left Rotation |
| LR | Right of Left | Left Rotation, then Right Rotation |
| RL | Left of Right | Right Rotation, then Left Rotation |

## 4.6 Important Memory Trick

```text
LL → Right
RR → Left
LR → Left + Right
RL → Right + Left
```

The names describe where the imbalance occurs.

The rotation direction is chosen to repair it.

## 4.7 Why Do Rotations Preserve BST Ordering?

Consider:

```text
          y
         /
        x
         \
          T2
```

For a valid BST:

\[
Keys(x.left)<x<T2<y
\]

After right rotation:

```text
        x
         \
          y
         /
        T2
```

The relationships remain valid:

- x is smaller than y.
- T2 remains between x and y.
- All other subtree relationships are preserved.

Rotations change structure, not the sorted ordering.

---

# 📖 CHAPTER 05 — AVL Insertion and Deletion

## 5.1 AVL Insertion

AVL insertion follows two stages:

1. Perform ordinary BST insertion.
2. Update heights and restore balance.

### Algorithm

```text
AVL_INSERT(root, key)

1. Perform normal BST insertion.

2. Update the height of the current node.

3. Calculate its balance factor.

4. If balance > 1:
       Handle LL or LR.

5. If balance < -1:
       Handle RR or RL.

6. Return the possibly new subtree root.
```

## 5.2 C++20 AVL Insertion

```cpp
Node* insertAVL(Node* root, int key) {

    if (root == nullptr) {
        return new Node(key);
    }

    if (key < root->key) {

        root->left = insertAVL(root->left, key);

    }
    else if (key > root->key) {

        root->right = insertAVL(root->right, key);

    }
    else {

        return root;
    }

    updateHeight(root);

    int balance = balanceFactor(root);

    // LL
    if (balance > 1 &&
        key < root->left->key) {

        return rotateRight(root);
    }

    // RR
    if (balance < -1 &&
        key > root->right->key) {

        return rotateLeft(root);
    }

    // LR
    if (balance > 1 &&
        key > root->left->key) {

        root->left = rotateLeft(root->left);

        return rotateRight(root);
    }

    // RL
    if (balance < -1 &&
        key < root->right->key) {

        root->right = rotateRight(root->right);

        return rotateLeft(root);
    }

    return root;
}
```

This implementation uses the inserted key to identify the imbalance case.

## 5.3 AVL Deletion

AVL deletion is more complicated than insertion.

Why?

Because deleting a node can cause imbalance at multiple ancestors.

The process is:

1. Perform ordinary BST deletion.
2. Update heights.
3. Calculate balance factor.
4. Perform the required rotation.
5. Continue repairing ancestors while returning from recursion.

Unlike insertion, deletion may require balancing at several levels.

## 5.4 Deletion Balance Cases

Suppose a node becomes left-heavy:

\[
BF>1
\]

Check the balance factor of its left child.

- If the left child is balanced or left-heavy, perform right rotation.
- If the left child is right-heavy, perform left rotation on the left child, then right rotation.

Similarly, for a right-heavy node:

\[
BF<-1
\]

- If the right child is balanced or right-heavy, perform left rotation.
- If the right child is left-heavy, perform right rotation on the right child, then left rotation.

## 5.5 AVL Deletion Implementation

```cpp
Node* deleteAVL(Node* root, int key) {

    if (root == nullptr) {
        return nullptr;
    }

    if (key < root->key) {

        root->left = deleteAVL(root->left, key);

    }
    else if (key > root->key) {

        root->right = deleteAVL(root->right, key);

    }
    else {

        if (root->left == nullptr ||
            root->right == nullptr) {

            Node* child =
                root->left != nullptr
                ? root->left
                : root->right;

            if (child == nullptr) {

                delete root;
                return nullptr;

            }

            Node* oldRoot = root;

            root = child;

            delete oldRoot;

        }
        else {

            Node* successor = root->right;

            while (successor->left != nullptr) {
                successor = successor->left;
            }

            root->key = successor->key;

            root->right = deleteAVL(
                root->right,
                successor->key
            );
        }
    }

    updateHeight(root);

    int balance = balanceFactor(root);

    // Left-heavy
    if (balance > 1) {

        if (balanceFactor(root->left) >= 0) {
            return rotateRight(root);
        }

        root->left = rotateLeft(root->left);

        return rotateRight(root);
    }

    // Right-heavy
    if (balance < -1) {

        if (balanceFactor(root->right) <= 0) {
            return rotateLeft(root);
        }

        root->right = rotateRight(root->right);

        return rotateLeft(root);
    }

    return root;
}
```

This code assumes the node structure and helper functions defined earlier.

## 5.6 AVL Complexity

| Operation | Complexity |
|---|---|
| Search | O(log N) |
| Insertion | O(log N) |
| Deletion | O(log N) |
| Minimum | O(log N) |
| Maximum | O(log N) |
| Traversal | O(N) |

AVL trees maintain logarithmic height.

---

# 📖 CHAPTER 06 — Red-Black Tree Fundamentals

AVL trees maintain strict height balance.

Red-Black Trees use a different strategy.

Instead of directly enforcing a small height difference at every node, they assign each node a colour:

- Red.
- Black.

These colours follow specific structural rules.

## 6.1 What is a Red-Black Tree?

A Red-Black Tree is a self-balancing Binary Search Tree in which nodes are coloured red or black, and a set of colour and black-height rules ensures logarithmic height.

## 6.2 The Five Properties

A Red-Black Tree follows these properties:

1. Every node is either red or black.
2. The root is black.
3. Every NIL leaf is black.
4. A red node cannot have a red child.
5. Every path from a node to its descendant NIL leaves contains the same number of black nodes.

Here, NIL leaves represent missing child positions.

They are often represented conceptually using black sentinel leaves.

## 6.3 Visual Example

```text
                   20(B)
                  /     \
              10(R)     30(R)
```

B means black.

R means red.

The root is black.

No red node has a red child.

Paths contain the same number of black nodes when NIL leaves are included.

## 6.4 Why Do These Rules Matter?

They prevent the tree from becoming excessively unbalanced.

A Red-Black Tree guarantees:

\[
H=O(\log N)
\]

Therefore:

- Search: O(log N).
- Insert: O(log N).
- Delete: O(log N).

## 6.5 Red-Black Tree Versus AVL

| Property | AVL | Red-Black |
|---|---|---|
| Balancing | Height-based | Colour-based |
| Balance strictness | More strict | Less strict |
| Search | Often shallower | May be slightly taller |
| Updates | May require rebalancing | Often fewer rotations in typical cases |
| Complexity | O(log N) | O(log N) |

Neither structure is universally better.

The best choice depends on workload and implementation requirements.

---

# 📖 CHAPTER 07 — Red-Black Tree Properties and Balancing

## 7.1 Understanding Black Height

Black height describes the number of black nodes on a path from a node to a descendant NIL leaf, under a consistent counting convention.

Every path from the same node to a descendant NIL leaf must have the same black height.

This property prevents one side from becoming arbitrarily deeper than another.

## 7.2 Why Red-Black Trees Stay Logarithmic

A Red-Black Tree has two important restrictions:

- No red node can have a red child.
- All root-to-NIL paths have equal black height.

Therefore, the longest possible path cannot be more than twice the shortest black-height-based path.

A standard height bound is:

\[
H\leq2\log_2(N+1)
\]

This gives:

\[
H=O(\log N)
\]

## 7.3 Insertion Overview

A new node is initially inserted using BST ordering.

It is typically coloured red.

Then the tree is repaired using:

- Recolouring.
- Left rotations.
- Right rotations.

The repair depends on the colours and positions of the parent, uncle and grandparent.

## 7.4 Insertion Cases

### Case A — Parent is Black

No red-red violation exists.

The insertion can finish.

### Case B — Parent and Uncle Are Red

Recolour:

- Parent → Black.
- Uncle → Black.
- Grandparent → Red.

Then continue checking upward.

### Case C — Parent Is Red and Uncle Is Black

Rotations and recolouring are required.

The exact rotation depends on whether the new node forms an LL, LR, RR or RL configuration relative to its grandparent.

## 7.5 Deletion Overview

Deletion can reduce the black height of a path.

This creates a condition commonly called double black in teaching explanations.

The repair process examines:

- Sibling colour.
- Sibling's children.
- Parent colour.

It may use recolouring and rotations.

Full Red-Black deletion is more involved than AVL deletion and should be implemented only after understanding the invariants and individual cases.

## 7.6 Practical Engineering Connection

Red-Black Trees are widely used to implement ordered associative containers.

In C++, `std::map` and `std::set` are commonly implemented with Red-Black Trees.

The C++ standard requires ordered behaviour and complexity guarantees, not a particular internal tree implementation.

---

# 📖 CHAPTER 08 — B-Tree Fundamentals

Now we move beyond binary trees.

A binary tree node can contain at most one key and have at most two children.

But what if one node could contain several keys?

That is the basic idea of a B-Tree.

## 8.1 Why Do We Need B-Trees?

Imagine searching through millions of database records.

A traditional binary tree may need many levels.

Each level could require accessing a different memory location or storage block.

On storage devices, reducing the number of disk accesses is extremely important.

B-Trees solve this problem by storing multiple keys in each node.

This reduces tree height.

## 8.2 What is a B-Tree?

A B-Tree is a height-balanced multiway search tree in which each node can contain multiple sorted keys and multiple child pointers.

All leaves are at the same depth.

A node can therefore branch into more than two children.

## 8.3 Visual Example

Consider a node containing:

```text
[20 | 40]
```

It can have three children:

```text
                 [20 | 40]
                /    |    \
               /     |     \
          <20     20–40    >40
```

The child ranges are determined by the keys stored in the parent.

## 8.4 B-Tree of Order M

In a common textbook convention, a B-Tree of order M has:

- At most M children per node.
- At most M−1 keys per node.
- At least \(\lceil M/2\rceil\) children for every non-root internal node.
- At least \(\lceil M/2\rceil-1\) keys for every non-root node.

The root is subject to special minimum-occupancy rules.

A root with children must have at least two children.

A root that is also a leaf may contain fewer keys.

**Important:** Some textbooks define B-Tree minimum degree t instead of order M.

Do not mix the two conventions.

## 8.5 Example: Order 4

Maximum children:

\[
M=4
\]

Maximum keys:

\[
M-1=3
\]

Minimum children for a non-root internal node:

\[
\lceil4/2\rceil=2
\]

Minimum keys:

\[
2-1=1
\]

Therefore, a non-root node can contain between 1 and 3 keys.

## 8.6 Why Are Multiple Keys Useful?

Suppose a node contains:

```text
[20 | 40 | 60]
```

A search compares against these keys.

Depending on the result, it follows one of four child pointers.

This can reduce the number of tree levels.

B-Trees are particularly useful for storage-oriented indexing.

---

# 📖 CHAPTER 09 — B-Tree Insertion and Deletion

## 9.1 B-Tree Insertion

Insertion follows a general strategy:

1. Find the appropriate leaf.
2. Insert the new key in sorted order.
3. If the node exceeds its maximum key count, split it.
4. Promote a middle key to the parent.
5. Repeat splitting upward if necessary.

## 9.2 Example: Order 4

Maximum keys per node:

\[
3
\]

Insert:

```text
10, 20, 30
```

Tree:

```text
[10 | 20 | 30]
```

Now insert:

```text
40
```

The node would contain four keys.

This exceeds the maximum.

Split around a median key.

One possible split result is:

```text
           [30]
          /    \
    [10 | 20]  [40]
```

The median is promoted to the parent.

## 9.3 Important Note About Splitting

Different textbooks use different median conventions and B-Tree order definitions.

Always follow the exact convention given in the question.

## 9.4 B-Tree Deletion

Deletion is more complicated.

Possible cases:

1. Delete a key from a leaf with enough remaining keys.
2. Delete an internal key by replacing it with a predecessor or successor.
3. Borrow a key from a sibling through the parent.
4. Merge nodes when borrowing is not possible.
5. Reduce the root height when the root becomes empty.

## 9.5 Borrowing

Suppose one child has too few keys, but a sibling has an extra key.

A key can move:

```text
Sibling → Parent → Underfull Child
```

The parent key separates the child ranges.

## 9.6 Merging

If neither sibling can lend a key, nodes may merge with a separating parent key.

The resulting node must satisfy the B-Tree occupancy limits.

## 9.7 Complexity

B-Tree operations depend on the height and the number of keys inspected inside each node.

With a fixed order, standard search, insertion and deletion are:

\[
O(\log N)
\]

in terms of the number of stored keys.

For storage systems, the number of node or page accesses is especially important.

---

# 📖 CHAPTER 10 — B+ Tree Fundamentals

A B+ Tree is a specialised multiway search tree widely used for database indexing and storage systems.

## 10.1 What Makes It Different?

In a typical B+ Tree:

- Internal nodes store separator keys and child pointers.
- Actual records or record pointers are stored in leaf nodes.
- Leaf nodes are linked in sorted order.
- All leaves are at the same depth.

## 10.2 Visual Representation

Simplified example:

```text
                   [30 | 60]
                  /    |    \
                 /     |     \
                /      |      \
         [10,20]   [30,40,50]  [60,70,80]
             ↔          ↔           ↔
```

The arrows represent linked leaf nodes.

The internal keys guide searching.

The linked leaves support ordered traversal and range scanning.

## 10.3 Why Are Leaf Links Useful?

Suppose a database needs all keys between 25 and 75.

It can:

1. Search for the starting position.
2. Move through linked leaves.
3. Stop when the upper bound is reached.

It does not need to repeatedly return to the root.

## 10.4 Database Connection

B+ Trees are useful because:

- They support efficient searching.
- They support range queries.
- They reduce tree height.
- They organise storage pages efficiently.
- Linked leaves make sequential range scanning convenient.

## 10.5 B-Tree Versus B+ Tree

| Property | B-Tree | B+ Tree |
|---|---|---|
| Data storage | May store records in internal and leaf nodes | Records or record pointers are typically stored in leaves |
| Internal nodes | Store keys and may store records | Store separator keys and child pointers |
| Leaf linking | Not required | Commonly linked |
| Range queries | Supported | Particularly convenient |
| Sequential traversal | Less direct | Efficient through linked leaves |

---

# 📖 CHAPTER 11 — B-Tree and B+ Tree Applications

## 11.1 Database Indexing

A database may contain millions of rows.

Without an index, searching can require examining many records.

An index helps locate relevant records efficiently.

B-Tree and B+ Tree structures are commonly used in database storage engines.

## 11.2 File Systems

Storage systems often use tree-based structures to organise metadata and blocks.

The exact structure varies by filesystem.

## 11.3 Storage Engineering

B-Trees are especially valuable when accessing data from storage pages rather than only from RAM.

The goal is to reduce expensive storage accesses.

## 11.4 Practical Project Idea

Build a simplified database index simulator.

Required features:

- Insert keys.
- Search keys.
- Split nodes.
- Perform ordered traversal.
- Count node accesses.
- Compare different node capacities.

This project helps connect abstract tree operations with storage-system behaviour.

---

# 📖 CHAPTER 12 — Trie Data Structure

Now let's move from numerical ordering to string prefixes.

Imagine opening a search engine and typing:

```text
prog
```

The system suggests:

```text
program
programming
programmer
progress
```

How can it quickly locate words sharing a prefix?

A Trie is designed for this kind of problem.

## 12.1 What is a Trie?

A Trie is a tree-based data structure used to store and retrieve strings by sharing common prefixes.

It is also called a prefix tree.

Each edge represents a character or symbol.

A path from the root represents a sequence of characters.

## 12.2 Example

Store:

```text
cat
car
care
dog
```

A simplified Trie:

```text
(root)
  |
  +── c
  |    |
  |    +── a
  |         |
  |         +── t*
  |         |
  |         +── r*
  |              |
  |              +── e*
  |
  +── d
       |
       +── o
            |
            +── g*
```

The `*` indicates the end of a stored word.

Notice that `car` and `care` share the prefix `car`.

They reuse the same path.

## 12.3 Why Is a Trie Useful?

Suppose you store thousands of words.

Many words share prefixes.

A Trie avoids storing every prefix path independently.

It is useful for:

- Autocomplete.
- Dictionary search.
- Prefix matching.
- Word games.
- Command completion.
- Search suggestions.

## 12.4 Important Trie Terminology

| Term | Meaning |
|---|---|
| Root | Starting node |
| Edge | Character transition |
| Prefix | Beginning portion of a word |
| Terminal Node | Marks the end of a stored word |
| Branch | Different character continuation |
| Depth | Number of characters from root |

## 12.5 Trie Versus BST

| Property | BST | Trie |
|---|---|---|
| Stores | Ordered keys | Character sequences |
| Navigation | Numeric or key comparison | Character transitions |
| Search cost | O(H) | O(L) for a word of length L |
| Prefix search | Not naturally specialised | Naturally supported |
| Common application | Ordered lookup | Autocomplete and dictionary search |

---

# 📖 CHAPTER 13 — Trie Insertion, Searching and Deletion

We will implement a Trie for lowercase English letters.

## 13.1 Trie Node Structure

Every node needs:

- An array of child pointers.
- A marker indicating whether a word ends at that node.

```cpp
struct TrieNode {

    TrieNode* children[26];

    bool isEndOfWord;

    TrieNode() {

        isEndOfWord = false;

        for (int i = 0; i < 26; i++) {
            children[i] = nullptr;
        }
    }
};
```

Why 26?

Because the alphabet contains 26 lowercase English letters.

Character mapping:

\[
index=character-'a'
\]

For example:

```text
'a' → 0
'b' → 1
'c' → 2
...
'z' → 25
```

## 13.2 Trie Insertion

Suppose we insert:

```text
cat
```

Start at the root.

Process:

```text
c → a → t
```

Create missing nodes.

Finally:

```cpp
isEndOfWord = true;
```

This marks that `cat` is a complete stored word.

### C++20

```cpp
void insert(TrieNode* root, const string& word) {

    TrieNode* current = root;

    for (char ch : word) {

        int index = ch - 'a';

        if (current->children[index] == nullptr) {

            current->children[index] =
                new TrieNode();
        }

        current = current->children[index];
    }

    current->isEndOfWord = true;
}
```

## 13.3 Trie Search

Suppose we search:

```text
car
```

Follow:

```text
c → a → r
```

If every transition exists and the final node has `isEndOfWord == true`, the word exists.

### C++20

```cpp
bool search(TrieNode* root, const string& word) {

    TrieNode* current = root;

    for (char ch : word) {

        int index = ch - 'a';

        if (current->children[index] == nullptr) {
            return false;
        }

        current = current->children[index];
    }

    return current->isEndOfWord;
}
```

## 13.4 Prefix Search

Suppose the Trie contains:

```text
car
care
cat
dog
```

Search prefix:

```text
ca
```

We only need to verify that the path exists.

The final node does not need to be a complete word.

### C++20

```cpp
bool startsWith(
    TrieNode* root,
    const string& prefix
) {

    TrieNode* current = root;

    for (char ch : prefix) {

        int index = ch - 'a';

        if (current->children[index] == nullptr) {
            return false;
        }

        current = current->children[index];
    }

    return true;
}
```

## 13.5 Important Difference

Search:

```text
Does the complete word exist?
```

Prefix search:

```text
Does any stored word begin with this sequence?
```

For example, if `care` exists:

- Searching `car` returns false if `car` was never inserted.
- Searching prefix `car` returns true.

## 13.6 Trie Deletion

Deleting a word is not always as simple as removing its final node.

Consider:

```text
car
care
```

Both words share a path.

Deleting `car` must not destroy `care`.

The correct process is:

1. Find the final node.
2. Set its terminal marker to false.
3. Remove nodes only when they are no longer needed by another word.

### Recursive C++20 Implementation

```cpp
bool hasChildren(TrieNode* node) {

    for (int i = 0; i < 26; i++) {

        if (node->children[i] != nullptr) {
            return true;
        }
    }

    return false;
}

bool erase(
    TrieNode* node,
    const string& word,
    int depth = 0
) {

    if (node == nullptr) {
        return false;
    }

    if (depth == static_cast<int>(word.size())) {

        if (!node->isEndOfWord) {
            return false;
        }

        node->isEndOfWord = false;

        return !hasChildren(node);
    }

    int index = word[depth] - 'a';

    TrieNode* child = node->children[index];

    if (child == nullptr) {
        return false;
    }

    bool shouldDeleteChild = erase(
        child,
        word,
        depth + 1
    );

    if (shouldDeleteChild) {

        delete child;

        node->children[index] = nullptr;
    }

    return !node->isEndOfWord && !hasChildren(node);
}
```

Call it using:

```cpp
erase(root, "car");
```

The root should be retained even if it becomes empty.

A production implementation should also validate character ranges and define ownership and destruction rules for the entire Trie.

## 13.7 Trie Complexity

Let L be the length of the word.

| Operation | Complexity |
|---|---|
| Insert | O(L) |
| Search | O(L) |
| Prefix Search | O(L) |
| Delete | O(L), excluding child-array scanning costs under fixed alphabet size |

For a fixed alphabet of 26 characters, checking all child slots takes constant time per node.

---

# 📖 CHAPTER 14 — Prefix Searching and Autocomplete

Now let's turn our Trie into a useful application.

## 14.1 Autocomplete Problem

Suppose we have stored:

```text
apple
application
apply
apt
banana
```

User types:

```text
app
```

We want:

```text
apple
application
apply
```

## 14.2 How It Works

Step 1:

Follow the prefix path:

```text
a → p → p
```

Step 2:

Start a traversal from the prefix node.

Step 3:

Collect terminal words.

Step 4:

Return the suggestions.

## 14.3 Autocomplete Algorithm

```text
AUTOCOMPLETE(root, prefix)

1. Find the node corresponding to prefix.

2. If the prefix does not exist:
       Return empty result.

3. Perform DFS from that node.

4. Whenever a terminal node is found:
       Add the current word to results.

5. Return suggestions.
```

## 14.4 Engineering Extensions

A practical autocomplete system can include:

- Frequency-based ranking.
- Recent searches.
- Case-insensitive matching.
- Unicode support.
- Maximum suggestion count.
- Deletion and updates.
- Fuzzy matching.

A simple Trie is a foundation, not a complete modern search engine.

---

# 📖 CHAPTER 15 — Range Query Fundamentals

Now we move to another important problem-solving family.

## 15.1 What is a Range Query?

A range query asks us to calculate or retrieve information about a portion of an array.

Example:

```text
Array:
[2, 4, 6, 8, 10, 12]
```

Question:

Find the sum from index 1 to index 4.

That means:

```text
[4, 6, 8, 10]
```

Answer:

\[
4+6+8+10=28
\]

This is a range-sum query.

## 15.2 Different Range Queries

| Query | Meaning |
|---|---|
| Range Sum | Sum of elements from L to R |
| Range Minimum | Smallest value from L to R |
| Range Maximum | Largest value from L to R |
| Range GCD | GCD of elements from L to R |
| Range Frequency | Number of occurrences in a range |

## 15.3 The Naive Method

For every query:

```cpp
int sum = 0;

for (int i = left; i <= right; i++) {
    sum += arr[i];
}
```

If the range contains N elements:

\[
O(N)
\]

per query in the worst case.

For many queries, this can be expensive.

## 15.4 Static Versus Dynamic Queries

This distinction is extremely important.

### Static array

The array does not change.

We only ask questions.

### Dynamic array

Values may change between queries.

Example:

```text
Update index 3 to 100.
Find sum from index 1 to 5.
Update index 2 to 50.
Find minimum from index 0 to 4.
```

Different data structures support these requirements.

## 15.5 Structure Selection

| Requirement | Suitable Structure |
|---|---|
| Static range sum | Prefix Sum |
| Dynamic point update + range sum | Fenwick Tree |
| Dynamic point update + flexible range query | Segment Tree |
| Static range minimum | Sparse Table |
| Dynamic range update | Segment Tree with Lazy Propagation |

---

# 📖 CHAPTER 16 — Fenwick Tree / Binary Indexed Tree

## 16.1 What is a Fenwick Tree?

A Fenwick Tree, also called a Binary Indexed Tree (BIT), is a data structure that efficiently supports prefix aggregation and point updates.

It is commonly used for:

- Prefix sums.
- Frequency counting.
- Dynamic cumulative frequencies.
- Inversion counting.
- Coordinate-compressed queries.

## 16.2 The Problem

Consider:

```text
A = [2, 4, 6, 8, 10]
```

We want:

- Update one element.
- Find prefix sums quickly.
- Answer range-sum queries.

A Fenwick Tree supports these operations in:

\[
O(\log N)
\]

time.

## 16.3 The Secret: Binary Representation

Fenwick Trees use a special bitwise expression:

\[
lowbit(i)=i\ \&\ (-i)
\]

This extracts the lowest set bit of i.

Example:

```text
i = 12
Binary = 1100
```

The lowest set bit is:

```text
0100
```

Therefore:

\[
lowbit(12)=4
\]

Another example:

```text
i = 10
Binary = 1010
```

Lowest set bit:

```text
0010
```

Therefore:

\[
lowbit(10)=2
\]

## 16.4 Why Does This Matter?

Each Fenwick Tree index stores information about a specific range of array positions.

The range size is determined by its lowest set bit.

Using one-based indexing:

\[
BIT[i]
\]

stores information about:

\[
[i-lowbit(i)+1,\ i]
\]

For example:

\[
lowbit(4)=4
\]

So BIT[4] represents:

\[
[1,4]
\]

And:

\[
lowbit(6)=2
\]

So BIT[6] represents:

\[
[5,6]
\]

## 16.5 Fenwick Tree Visualisation

For an array:

```text
Index:  1  2  3  4  5  6  7  8
Value:  2  4  6  8 10 12 14 16
```

Some Fenwick Tree ranges:

| BIT Index | Stored Range |
|---|---|
| 1 | [1,1] |
| 2 | [1,2] |
| 3 | [3,3] |
| 4 | [1,4] |
| 5 | [5,5] |
| 6 | [5,6] |
| 7 | [7,7] |
| 8 | [1,8] |

The ranges are not arbitrary.

They are determined by the binary representation of the index.

## 16.6 Fenwick Tree Structure

```cpp
#include <vector>
using namespace std;

class FenwickTree {

private:

    int n;

    vector<long long> bit;

public:

    FenwickTree(int size)
        : n(size), bit(size + 1, 0) {}

    void add(int index, long long value) {

        for (; index <= n; index += index & -index) {

            bit[index] += value;
        }
    }

    long long prefixSum(int index) const {

        long long result = 0;

        for (; index > 0; index -= index & -index) {

            result += bit[index];
        }

        return result;
    }

    long long rangeSum(int left, int right) const {

        if (left > right) {
            return 0;
        }

        return prefixSum(right) -
               prefixSum(left - 1);
    }
};
```

This implementation uses one-based indexing.

## 16.7 Understanding Update

```cpp
index += index & -index;
```

Move to the next Fenwick Tree position that must include the update.

For example, updating index 3 may affect:

```text
3 → 4 → 8 → ...
```

Each affected Fenwick position stores a range containing index 3.

## 16.8 Understanding Prefix Query

```cpp
index -= index & -index;
```

Move through Fenwick Tree blocks that together cover the requested prefix.

For prefix sum 7:

The query may use:

```text
BIT[7]
+
BIT[6]
+
BIT[4]
```

These blocks cover:

```text
[7,7] + [5,6] + [1,4]
```

Together:

```text
[1,7]
```

## 16.9 Point Assignment Versus Point Addition

The `add()` operation adds a value to an existing position.

If the original value is 10 and we want to change it to 20:

```cpp
add(index, 10);
```

because:

\[
20-10=10
\]

The Fenwick Tree must receive the difference.

## 16.10 Complexity

| Operation | Complexity |
|---|---|
| Point Addition | O(log N) |
| Prefix Sum | O(log N) |
| Range Sum | O(log N) |
| Storage | O(N) |

---

# 📖 CHAPTER 17 — Segment Tree Fundamentals

## 17.1 What is a Segment Tree?

A Segment Tree is a binary tree-based data structure used to answer range queries and perform updates efficiently.

Each node represents an interval of an array.

For example:

```text
Array:
[2, 4, 6, 8]
```

The root represents:

```text
[0,3]
```

Its children represent:

```text
[0,1]       [2,3]
```

Their children represent individual positions.

## 17.2 Visual Representation

For the array:

```text
[2, 4, 6, 8]
```

A range-sum Segment Tree:

```text
                    [0,3] = 20
                    /        \
             [0,1] = 6      [2,3] = 14
              /   \          /    \
          [0]=2  [1]=4    [2]=6  [3]=8
```

Every internal node stores the sum of its interval.

## 17.3 Why Is It Useful?

Suppose we want:

\[
Sum(1,3)
\]

The requested range is:

```text
[4, 6, 8]
```

A Segment Tree can combine precomputed interval sums instead of visiting every array element.

## 17.4 Segment Tree Operations

Common operations:

- Build.
- Range query.
- Point update.
- Range update.
- Lazy propagation.

## 17.5 Building a Segment Tree

A simple recursive construction:

```cpp
#include <vector>
using namespace std;

class SegmentTree {

private:

    int n;

    vector<long long> tree;

    void build(
        const vector<int>& arr,
        int node,
        int start,
        int end
    ) {

        if (start == end) {

            tree[node] = arr[start];

            return;
        }

        int mid = start + (end - start) / 2;

        build(arr, 2 * node, start, mid);

        build(arr, 2 * node + 1, mid + 1, end);

        tree[node] =
            tree[2 * node] +
            tree[2 * node + 1];
    }

public:

    SegmentTree(const vector<int>& arr) {

        n = static_cast<int>(arr.size());

        tree.assign(4 * n, 0);

        if (n > 0) {
            build(arr, 1, 0, n - 1);
        }
    }
};
```

## 17.6 Why Allocate Approximately 4N Positions?

A Segment Tree is stored in an array.

Its logical shape is a binary tree.

A common safe allocation for recursive segment-tree implementations is:

\[
4N
\]

This provides enough space for the node indexing scheme.

## 17.7 Range Query

We need three cases.

### Case 1: Complete overlap

The current node interval lies entirely inside the requested range.

Return its stored answer.

### Case 2: No overlap

The current interval is completely outside the requested range.

Return the identity value for the operation.

For sum:

\[
Identity=0
\]

### Case 3: Partial overlap

The interval overlaps only partly.

Query both children and combine their results.

## 17.8 C++20 Range Sum Query

Add this method to the previous class:

```cpp
long long query(
    int node,
    int start,
    int end,
    int left,
    int right
) const {

    // No overlap
    if (right < start || end < left) {
        return 0;
    }

    // Complete overlap
    if (left <= start && end <= right) {
        return tree[node];
    }

    // Partial overlap
    int mid = start + (end - start) / 2;

    long long leftSum = query(
        2 * node,
        start,
        mid,
        left,
        right
    );

    long long rightSum = query(
        2 * node + 1,
        mid + 1,
        end,
        left,
        right
    );

    return leftSum + rightSum;
}
```

A public wrapper can call:

```cpp
long long rangeSum(int left, int right) const {

    if (n == 0 || left < 0 || right >= n || left > right) {
        return 0;
    }

    return query(1, 0, n - 1, left, right);
}
```

## 17.9 Point Update

Suppose:

```text
Array = [2, 4, 6, 8]
```

We change index 2 from 6 to 10.

The leaf representing index 2 changes.

Then all ancestor sums are updated.

### C++20

```cpp
void update(
    int node,
    int start,
    int end,
    int index,
    long long value
) {

    if (start == end) {

        tree[node] = value;

        return;
    }

    int mid = start + (end - start) / 2;

    if (index <= mid) {

        update(
            2 * node,
            start,
            mid,
            index,
            value
        );

    }
    else {

        update(
            2 * node + 1,
            mid + 1,
            end,
            index,
            value
        );
    }

    tree[node] =
        tree[2 * node] +
        tree[2 * node + 1];
}
```

The public wrapper:

```cpp
void pointUpdate(int index, long long value) {

    if (n == 0 || index < 0 || index >= n) {
        return;
    }

    update(1, 0, n - 1, index, value);
}
```

## 17.10 Complexity

| Operation | Complexity |
|---|---|
| Build | O(N) |
| Range Query | O(log N) |
| Point Update | O(log N) |
| Storage | O(N) |

---

# 📖 CHAPTER 18 — Range Updates and Lazy Propagation

Now imagine a more demanding problem.

You have:

```text
Array = [1, 2, 3, 4, 5, 6, 7, 8]
```

You need to add 10 to every element from index 2 to index 6.

A naive method updates five individual elements.

But imagine performing thousands of such operations.

We need something better.

## 18.1 What is Lazy Propagation?

Lazy propagation is a Segment Tree optimisation that delays applying updates to descendants until those descendants are actually needed.

Instead of immediately updating every individual element, we store a pending update at a larger interval.

## 18.2 Visual Example

Suppose a node represents:

```text
[0,7]
```

We want to add 5 to the entire interval.

Instead of updating all eight leaves immediately:

```text
[0] [1] [2] [3] [4] [5] [6] [7]
```

We update the node's stored sum and record a pending addition.

If a later query enters that node's children, the pending update is propagated.

## 18.3 Range Sum with Range Addition

For a node covering:

\[
[L,R]
\]

If every element receives an addition of x, its sum increases by:

\[
x(R-L+1)
\]

Therefore:

\[
tree[node]+=x(R-L+1)
\]

The lazy value is also increased:

\[
lazy[node]+=x
\]

## 18.4 C++20 Implementation

```cpp
#include <vector>
#include <algorithm>
using namespace std;

class LazySegmentTree {

private:

    int n;

    vector<long long> tree;
    vector<long long> lazy;

    void build(
        const vector<int>& arr,
        int node,
        int start,
        int end
    ) {

        if (start == end) {

            tree[node] = arr[start];

            return;
        }

        int mid = start + (end - start) / 2;

        build(arr, 2 * node, start, mid);

        build(arr, 2 * node + 1, mid + 1, end);

        tree[node] =
            tree[2 * node] +
            tree[2 * node + 1];
    }

    void apply(
        int node,
        int start,
        int end,
        long long value
    ) {

        tree[node] +=
            value * (end - start + 1);

        lazy[node] += value;
    }

    void push(
        int node,
        int start,
        int end
    ) {

        if (lazy[node] == 0 || start == end) {
            return;
        }

        int mid = start + (end - start) / 2;

        apply(
            2 * node,
            start,
            mid,
            lazy[node]
        );

        apply(
            2 * node + 1,
            mid + 1,
            end,
            lazy[node]
        );

        lazy[node] = 0;
    }

    void rangeAdd(
        int node,
        int start,
        int end,
        int left,
        int right,
        long long value
    ) {

        if (right < start || end < left) {
            return;
        }

        if (left <= start && end <= right) {

            apply(node, start, end, value);

            return;
        }

        push(node, start, end);

        int mid = start + (end - start) / 2;

        rangeAdd(
            2 * node,
            start,
            mid,
            left,
            right,
            value
        );

        rangeAdd(
            2 * node + 1,
            mid + 1,
            end,
            left,
            right,
            value
        );

        tree[node] =
            tree[2 * node] +
            tree[2 * node + 1];
    }

    long long query(
        int node,
        int start,
        int end,
        int left,
        int right
    ) {

        if (right < start || end < left) {
            return 0;
        }

        if (left <= start && end <= right) {
            return tree[node];
        }

        push(node, start, end);

        int mid = start + (end - start) / 2;

        return
            query(
                2 * node,
                start,
                mid,
                left,
                right
            )
            +
            query(
                2 * node + 1,
                mid + 1,
                end,
                left,
                right
            );
    }

public:

    LazySegmentTree(const vector<int>& arr) {

        n = static_cast<int>(arr.size());

        tree.assign(4 * n, 0);
        lazy.assign(4 * n, 0);

        if (n > 0) {
            build(arr, 1, 0, n - 1);
        }
    }

    void addRange(
        int left,
        int right,
        long long value
    ) {

        if (n == 0 ||
            left < 0 ||
            right >= n ||
            left > right) {
            return;
        }

        rangeAdd(
            1,
            0,
            n - 1,
            left,
            right,
            value
        );
    }

    long long rangeSum(int left, int right) {

        if (n == 0 ||
            left < 0 ||
            right >= n ||
            left > right) {
            return 0;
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
```

This example implements range addition and range-sum queries.

Other update types, such as range assignment or range minimum, require different lazy-tag composition rules.

## 18.5 Complexity

| Operation | Complexity |
|---|---|
| Build | O(N) |
| Range Addition | O(log N) |
| Range Sum | O(log N) |
| Storage | O(N) |

The key is that large updates are represented lazily rather than immediately visiting every element.

---

# 📖 CHAPTER 19 — Sparse Table Fundamentals

## 19.1 What is a Sparse Table?

A Sparse Table is a static range-query data structure that precomputes answers for intervals whose lengths are powers of two.

It is especially useful for immutable arrays.

Immutable means the values do not change after preprocessing.

## 19.2 Why Does It Exist?

Suppose:

```text
Array = [4, 2, 7, 1, 9, 3, 5]
```

You need many minimum queries.

If the array never changes, we can preprocess interval answers.

Then many queries can be answered quickly.

## 19.3 Power-of-Two Intervals

A Sparse Table stores answers for intervals of lengths:

```text
1, 2, 4, 8, 16, ...
```

For example:

```text
Length 1:
[4] [2] [7] [1] [9] [3] [5]

Length 2:
[4,2] [2,7] [7,1] [1,9] ...

Length 4:
[4,2,7,1] [2,7,1,9] ...
```

Each larger interval is built from two smaller intervals.

## 19.4 Mathematical Definition

Let:

\[
ST[i][j]
\]

represent the minimum value in the interval starting at i with length:

\[
2^j
\]

Base case:

\[
ST[i][0]=A[i]
\]

Recurrence:

\[
ST[i][j]=
\min(
ST[i][j-1],
ST[i+2^{j-1}][j-1]
)
\]

## 19.5 Query

For a range:

\[
[L,R]
\]

Let:

\[
k=\lfloor\log_2(R-L+1)\rfloor
\]

Then:

\[
RMQ(L,R)=
\min(
ST[L][k],
ST[R-2^k+1][k]
)
\]

Why does this work?

The two intervals overlap, but minimum is idempotent:

\[
\min(x,x)=x
\]

Therefore, overlapping the intervals does not change the result.

This method is valid for idempotent operations such as:

- Minimum.
- Maximum.
- GCD.

It does not directly work for sum because overlapping elements would be counted more than once.

## 19.6 C++20 Sparse Table for Minimum

```cpp
#include <vector>
#include <algorithm>
using namespace std;

class SparseTable {

private:

    int n;

    vector<int> logTable;

    vector<vector<int>> table;

public:

    SparseTable(const vector<int>& arr) {

        n = static_cast<int>(arr.size());

        if (n == 0) {
            return;
        }

        logTable.assign(n + 1, 0);

        for (int i = 2; i <= n; i++) {
            logTable[i] = logTable[i / 2] + 1;
        }

        int levels = logTable[n] + 1;

        table.assign(
            levels,
            vector<int>(n)
        );

        for (int i = 0; i < n; i++) {
            table[0][i] = arr[i];
        }

        for (int j = 1; j < levels; j++) {

            for (int i = 0;
                 i + (1 << j) <= n;
                 i++) {

                table[j][i] = min(
                    table[j - 1][i],
                    table[j - 1][i + (1 << (j - 1))]
                );
            }
        }
    }

    int rangeMin(int left, int right) const {

        if (n == 0 ||
            left < 0 ||
            right >= n ||
            left > right) {
            throw out_of_range("Invalid query range");
        }

        int length = right - left + 1;

        int k = logTable[length];

        return min(
            table[k][left],
            table[k][right - (1 << k) + 1]
        );
    }
};
```

## 19.7 Complexity

| Operation | Complexity |
|---|---|
| Preprocessing | O(N log N) |
| Range Minimum Query | O(1) |
| Storage | O(N log N) |

Sparse Tables are excellent for many static range-minimum queries.

They are not suitable when frequent updates are required.

---

# 📖 CHAPTER 20 — Complexity and Structure Selection

This chapter helps you decide which structure to use.

## 20.1 Comparison Table

| Structure | Search / Query | Update | Typical Use |
|---|---:|---:|---|
| AVL Tree | O(log N) | O(log N) | Strictly balanced ordered search |
| Red-Black Tree | O(log N) | O(log N) | Dynamic ordered collections |
| B-Tree | O(log N) | O(log N) | Storage indexing |
| B+ Tree | O(log N) | O(log N) | Database indexing and range scans |
| Trie | O(L) | O(L) | Prefix-based string lookup |
| Fenwick Tree | O(log N) | O(log N) | Dynamic prefix aggregates |
| Segment Tree | O(log N) | O(log N) | Dynamic range queries |
| Lazy Segment Tree | O(log N) | O(log N) | Range updates and queries |
| Sparse Table | O(1) for supported queries | Not naturally supported | Static range minimum/maximum/GCD |

The complexity depends on the exact operation and implementation.

## 20.2 How to Choose

### Situation 1

Need ordered insertion, deletion and search?

Consider:

- AVL Tree.
- Red-Black Tree.

### Situation 2

Need to search strings by prefix?

Consider:

- Trie.

### Situation 3

Need dynamic prefix sums?

Consider:

- Fenwick Tree.

### Situation 4

Need dynamic range minimum or range sum?

Consider:

- Segment Tree.

### Situation 5

Need range minimum queries on an immutable array?

Consider:

- Sparse Table.

### Situation 6

Need storage-oriented indexing with efficient range scans?

Consider:

- B+ Tree.

---

# 📖 CHAPTER 21 — Engineering Laboratory and Assessments

## 21.1 Coding Exercise Bank

### Level 1 — AVL Trees

1. Implement AVL node structure.
2. Calculate node height.
3. Calculate balance factor.
4. Implement right rotation.
5. Implement left rotation.
6. Implement LL balancing.
7. Implement RR balancing.
8. Implement LR balancing.
9. Implement RL balancing.
10. Implement AVL insertion.

### Level 2 — Balanced Trees

11. Implement AVL deletion.
12. Validate AVL balance.
13. Compare AVL and ordinary BST height.
14. Explain Red-Black Tree properties.
15. Perform Red-Black insertion dry runs.
16. Study Red-Black deletion cases.

### Level 3 — Multiway Trees

17. Construct a B-Tree of order 3.
18. Construct a B-Tree of order 4.
19. Perform B-Tree insertion.
20. Perform B-Tree deletion.
21. Understand node splitting.
22. Understand node merging.
23. Compare B-Tree and B+ Tree.

### Level 4 — Tries

24. Implement Trie insertion.
25. Implement Trie searching.
26. Implement prefix searching.
27. Implement Trie deletion.
28. Generate autocomplete suggestions.
29. Count stored words.
30. Find the longest common prefix.

### Level 5 — Range Queries

31. Implement Fenwick Tree.
32. Implement Fenwick range sum.
33. Implement Segment Tree.
34. Implement point updates.
35. Implement range queries.
36. Implement lazy propagation.
37. Implement Sparse Table.
38. Solve static range-minimum problems.

---

# 🎯 AKTU EXAMINATION PREPARATION

## Important Theory Questions

1. Define AVL Tree and explain its properties.
2. Explain the balance factor of an AVL Tree.
3. Explain LL, RR, LR and RL rotations with diagrams.
4. Explain AVL insertion and deletion.
5. Explain Red-Black Tree properties.
6. Differentiate AVL Tree and Red-Black Tree.
7. Define B-Tree and explain its properties.
8. Explain B-Tree insertion with a suitable example.
9. Explain B-Tree deletion.
10. Explain B+ Tree and its applications.
11. Differentiate B-Tree and B+ Tree.
12. Explain Trie and its applications.
13. Explain Fenwick Tree.
14. Explain Segment Tree.
15. Explain Sparse Table.

## Important Programming Questions

1. Implement AVL insertion.
2. Implement AVL rotations.
3. Implement Trie insertion and searching.
4. Implement Trie prefix searching.
5. Implement Fenwick Tree.
6. Implement Segment Tree.
7. Implement range-sum queries.
8. Implement Sparse Table for range minimum.

## Diagram Practice

Practise drawing:

- Four AVL rotation cases.
- AVL insertion transformations.
- Red-Black Tree properties.
- B-Tree node splitting.
- B+ Tree linked leaves.
- Trie construction.
- Fenwick Tree range representation.
- Segment Tree interval decomposition.
- Sparse Table power-of-two intervals.

---

# 🧠 GATE PREPARATION CONNECTION

Important areas:

- AVL balance factor and rotations.
- Height of balanced trees.
- Red-Black Tree properties.
- B-Tree order and node occupancy.
- B+ Tree structure.
- Trie operation complexity.
- Fenwick Tree bitwise operations.
- Segment Tree construction and queries.
- Lazy propagation.
- Sparse Table preprocessing and query complexity.

### Important Conceptual Questions

**Q1. Why does AVL Tree search take O(log N)?**

Because AVL balancing ensures logarithmic height.

**Q2. Can a Trie search be independent of word length?**

No.

Searching a string of length L generally takes O(L) time.

**Q3. Why does Sparse Table answer minimum queries in O(1)?**

It combines two overlapping precomputed power-of-two intervals using the idempotent minimum operation.

**Q4. Why is a Fenwick Tree efficient?**

Its binary-indexing structure allows updates and prefix queries to skip through relevant index blocks in logarithmic time.

**Q5. Why are B+ Trees useful in databases?**

Their multiway structure reduces height, and linked leaves support efficient sequential range scanning.

---

# 🛠️ SYSTEMS ENGINEERING CONNECTION

This module has particularly strong connections to database and search-system engineering.

| Engineering Area | Relevant Structure |
|---|---|
| Ordered in-memory collections | AVL / Red-Black Trees |
| Database indexes | B-Tree / B+ Tree |
| Autocomplete | Trie |
| Dictionary lookup | Trie |
| Dynamic cumulative frequencies | Fenwick Tree |
| Dynamic range queries | Segment Tree |
| Static range minimum | Sparse Table |
| Storage indexing | B+ Tree |
| Search suggestions | Trie |

## Suggested Practical Projects

### Project 1 — AutoComplete Engine

Implement:

- Word insertion.
- Prefix search.
- Suggestion generation.
- Word deletion.
- Frequency-based ranking.

### Project 2 — Database Index Simulator

Implement:

- Multiway node organisation.
- Key insertion.
- Node splitting.
- Search.
- Ordered traversal.

### Project 3 — Dynamic Range Query Engine

Implement:

- Fenwick Tree.
- Segment Tree.
- Point updates.
- Range-sum queries.
- Range-minimum queries.

### Project 4 — Balanced Tree Visualiser

Visualise:

- AVL insertion.
- Balance factors.
- Rotations.
- Tree height.
- Before-and-after structures.

---

# 🚀 ENGINEERING CHALLENGE — Advanced Data Structure Toolkit

Build a C++20 project named:

**StructureLab — Advanced Data Structure Toolkit**

## Required Modules

### AVL Engine

- Insert.
- Delete.
- Search.
- Rotate.
- Validate balance.
- Display height.

### Trie Engine

- Insert words.
- Search words.
- Delete words.
- Prefix search.
- Generate suggestions.

### Fenwick Engine

- Point addition.
- Prefix sum.
- Range sum.
- Point assignment using differences.

### Segment Tree Engine

- Build.
- Range sum.
- Point update.
- Range update.
- Lazy propagation.

### Sparse Table Engine

- Preprocessing.
- Range minimum.
- Static query handling.

## Technical Requirements

- Use C++20.
- Separate each data structure into its own class.
- Use appropriate memory ownership.
- Validate input.
- Handle empty structures.
- Test edge cases.
- Document operation complexities.
- Include automated tests.

## Advanced Engineering Extension

Create a benchmarking program comparing:

- Ordinary BST.
- AVL Tree.
- Red-Black Tree through `std::set`.

Measure:

- Construction time.
- Search time.
- Insertion time.
- Resulting tree height where accessible.
- Behaviour under sorted and random insertion sequences.

Be careful when comparing: a standard-library container does not expose its internal height, so do not invent that measurement.

---

# 🏁 MODULE 22 COMPLETION CHECKLIST

## Conceptual Mastery

- [ ] Understand why ordinary BSTs become inefficient.
- [ ] Understand height-balanced structures.
- [ ] Understand AVL balance factors.
- [ ] Understand all four AVL rotations.
- [ ] Understand Red-Black Tree properties.
- [ ] Understand B-Tree node organisation.
- [ ] Understand B+ Tree leaf linking.
- [ ] Understand Trie prefix organisation.
- [ ] Understand range queries.
- [ ] Understand Fenwick Tree bitwise indexing.
- [ ] Understand Segment Tree interval decomposition.
- [ ] Understand lazy propagation.
- [ ] Understand Sparse Table preprocessing.

## Implementation Mastery

- [ ] Implement AVL insertion.
- [ ] Implement AVL deletion.
- [ ] Implement AVL rotations.
- [ ] Implement Trie insertion.
- [ ] Implement Trie search.
- [ ] Implement Trie deletion.
- [ ] Implement prefix searching.
- [ ] Implement Fenwick Tree.
- [ ] Implement Segment Tree.
- [ ] Implement range updates.
- [ ] Implement Sparse Table.

## Problem-Solving Mastery

- [ ] Solve AVL rotation problems.
- [ ] Solve Trie prefix problems.
- [ ] Solve dynamic range-sum problems.
- [ ] Solve range-minimum problems.
- [ ] Understand when to use each structure.
- [ ] Complete at least one engineering project.

## Assessment Framework

| Assessment | Purpose | Status |
|---|---|---|
| A1 | Concept Test | Not Started |
| A2 | Mathematical Test | Not Started |
| A3 | Implementation Test | Not Started |
| A4 | Problem-Solving Test | Not Started |
| A5 | Engineering Challenge | Not Started |

## Mastery Levels

| Level | Meaning |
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
          +-------------+-------------+
          |             |             |
       BALANCED       PREFIX        RANGE
        TREES         SEARCH        QUERIES
          |             |             |
      +---+---+         |       +-----+------+
      |       |         |       |     |      |
     AVL    RED-       TRIE    BIT SEGMENT SPARSE
            BLACK                       TABLE
      |
      +-------------------------+
      |                         |
    B-TREE                    B+ TREE
```

### Remember the purpose of each structure

| Structure | Main Idea |
|---|---|
| AVL Tree | Strict height balancing |
| Red-Black Tree | Colour-based balancing |
| B-Tree | Multiway search and storage indexing |
| B+ Tree | Leaf-oriented indexing and range scanning |
| Trie | Prefix-based string searching |
| Fenwick Tree | Efficient dynamic prefix aggregates |
| Segment Tree | Dynamic range queries |
| Lazy Propagation | Efficient deferred range updates |
| Sparse Table | Fast static range queries |

---

# 🔜 NEXT MODULE

## Module 23 — Heaps & Priority Queues 🏔️

We have learned how trees organise information for searching, indexing and range queries.

Now we will explore another interesting requirement:

**What if we always need the smallest or largest element immediately?**

Imagine a task scheduler.

Thousands of tasks are waiting.

The system must quickly select the task with the highest priority.

Searching through every task is inefficient.

A Heap solves this problem.

Next, we will study:

- Min Heap.
- Max Heap.
- Heap properties.
- Array representation.
- Heapify.
- Heap construction.
- Insertion and deletion.
- Priority Queues.
- Heap Sort.
- Top-K problems.
- Kth smallest and largest.
- Real-world scheduling applications.

**Welcome to the world of priority-based data organisation.** 🚀
