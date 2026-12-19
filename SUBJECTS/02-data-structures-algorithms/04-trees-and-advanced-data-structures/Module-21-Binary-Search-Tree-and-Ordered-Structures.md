# Module 21 — Binary Search Trees & Ordered Structures 🌳

> **Stage IV — Trees & Advanced Data Structures**  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Learning Level:** Beginner → Intermediate → Advanced  
> **Prerequisite:** Module 20 — Binary Trees & Tree Traversals

---

# 🧭 0. Welcome to Binary Search Trees

Imagine you have 1,000 books arranged randomly on a table.

Someone asks you to find a book titled *Computer Networks*.

What will you do?

You might inspect the books one by one until you find it.

That is essentially linear searching. 😭

Now imagine the books are arranged alphabetically.

You open the middle section:

- If the title comes before the middle section, search the left half.
- If it comes after, search the right half.
- Repeat.

Suddenly, searching becomes much faster.

A Binary Search Tree applies a similar idea to hierarchical data organisation.

Instead of arranging values randomly, it maintains a mathematical ordering relationship between every node and its subtrees.

**The central idea of this module:**

> Organise data so that comparisons help us decide which direction to search.

By the end of this module, you should be able to:

- Understand Binary Search Tree fundamentals.
- Construct a BST from a sequence of values.
- Search for elements efficiently.
- Insert new elements.
- Delete nodes in all three deletion cases.
- Find minimum and maximum elements.
- Find inorder successor and predecessor.
- Validate whether a binary tree is a BST.
- Understand balanced and unbalanced BSTs.
- Implement BST operations in C++20.
- Understand ordered sets and maps.
- Recognise BST concepts in real-world software.

---

# 🗺️ 1. Module Roadmap

| Chapter | Topic | Learning Objective |
|---|---|---|
| 01 | Introduction to Binary Search Trees | Understand the need for BSTs |
| 02 | BST Ordering Property | Learn the fundamental mathematical rule |
| 03 | BST Construction | Build a BST from given values |
| 04 | Searching in a BST | Find elements using comparisons |
| 05 | Insertion in a BST | Insert values while maintaining order |
| 06 | Deletion in a BST | Understand and implement all deletion cases |
| 07 | Minimum and Maximum Elements | Find extreme values efficiently |
| 08 | Inorder Successor and Predecessor | Understand neighbouring ordered elements |
| 09 | BST Traversal and Validation | Verify BST properties |
| 10 | Recursive BST Operations | Understand recursive implementation |
| 11 | Iterative BST Operations | Implement operations using loops |
| 12 | BST Complexity Analysis | Understand the role of tree height |
| 13 | Balanced Versus Unbalanced BST | Understand performance differences |
| 14 | Ordered Sets and Maps | Connect BST concepts to associative containers |
| 15 | C++ STL `set` and `map` | Use ordered containers correctly |
| 16 | BST Problem-Solving Patterns | Apply BST knowledge to algorithmic problems |
| 17 | Correctness, Complexity and Debugging | Develop reliable implementations |
| 18 | BST Laboratory and Engineering Challenge | Build an ordered data management system |

---

# 📖 CHAPTER 01 — Introduction to Binary Search Trees

## 1.1 First, remember the Binary Tree 🌳

In Module 20, we learned that a binary tree is a structure where every node can have at most two children.

Example:

```text
                 50
                /  \
               80   20
              / \
             10  90
```

This is a valid binary tree.

Why?

Because no node has more than two children.

However, notice something strange.

The left child of 50 is 80, which is greater than 50.

The right child is 20, which is smaller than 50.

A normal binary tree does not impose any ordering rule on values.

It only controls the number of children.

This means that searching for a particular value may require examining many nodes.

## 1.2 What if we introduce an ordering rule?

Let's modify our tree.

```text
                 50
                /  \
               30   70
              / \   / \
             20 40 60 80
```

Notice the pattern:

- Values smaller than 50 appear in its left subtree.
- Values greater than 50 appear in its right subtree.
- The same relationship applies recursively to every node.

This is the central idea behind a Binary Search Tree.

## 1.3 Definition of Binary Search Tree

A Binary Search Tree (BST) is a binary tree in which every node follows an ordering property:

- All keys in the left subtree are smaller than the node's key.
- All keys in the right subtree are greater than the node's key.
- Both left and right subtrees must themselves satisfy the BST property.

For the standard implementation in this module, we assume **unique keys**.

Formally:

\[
Keys(LeftSubtree)<Key(Node)
\]

\[
Keys(RightSubtree)>Key(Node)
\]

These conditions must hold throughout the entire tree.

## 1.4 Binary Tree Versus BST

| Property | Binary Tree | Binary Search Tree |
|---|---|---|
| Maximum children | 2 | 2 |
| Ordering rule | Not required | Required |
| Searching | O(N) generally | O(H) |
| Inorder output | Not necessarily sorted | Sorted for unique keys |
| Structure | Arbitrary binary hierarchy | Ordered binary hierarchy |

Remember:

\[
BST \subset BinaryTree
\]

Every BST is a binary tree.

But every binary tree is not a BST.

## 1.5 Real-World Analogy: A Smart Library 📚

Imagine a library where books are organised by their identification numbers.

```text
                  500
                 /   \
               300   700
              / \    / \
            200 400 600 800
```

Suppose you want book 600.

Start at 500.

```text
600 > 500
```

Go right.

Now at 700:

```text
600 < 700
```

Go left.

You found 600.

Instead of checking every book, the ordering property helped you choose where to go.

This is exactly how BST searching works.

---

# 📖 CHAPTER 02 — BST Ordering Property

This is the most important concept in the entire module.

If you understand this chapter properly, insertion, searching and deletion become much easier.

## 2.1 The Golden Rule

For every node:

```text
              ROOT
             /    \
          SMALL   LARGE
```

The complete left subtree must contain smaller values.

The complete right subtree must contain greater values.

Notice the phrase **complete subtree**.

It is not enough to check only the immediate children.

## 2.2 A Valid BST

```text
                    50
                   /  \
                  30   70
                 / \   / \
                20 40 60 80
```

Check node 50:

Left subtree:

```text
20, 30, 40
```

All are smaller than 50.

Right subtree:

```text
60, 70, 80
```

All are greater than 50.

Check node 30:

```text
20 < 30 < 40
```

Check node 70:

```text
60 < 70 < 80
```

Every node satisfies the rule.

Therefore, this is a valid BST.

## 2.3 An Invalid BST

Consider:

```text
                    50
                   /  \
                  30   70
                 / \
                20 60
```

At first glance, it may appear correct.

Check node 50.

Its right subtree should contain values greater than 50.

But 60 is located inside the left subtree of 50.

Therefore:

\[
60>50
\]

Yet 60 is inside the left subtree.

This violates the BST property.

**Important:** A node must satisfy the ordering constraints imposed by every ancestor, not just its immediate parent.

## 2.4 Visualising the Valid Value Range

Imagine every node receives a permitted numerical range.

For the root 50:

```text
                  50
              (-∞, +∞)
```

Its left child must lie inside:

```text
(-∞, 50)
```

Its right child must lie inside:

```text
(50, +∞)
```

Suppose the left child is 30.

Its allowed range is:

```text
(-∞, 50)
```

Its left child must be:

```text
(-∞, 30)
```

Its right child must be:

```text
(30, 50)
```

This is why 60 cannot appear anywhere in the left subtree of 50.

## 2.5 Mathematical Representation

For every node x:

\[
\forall y\in Left(x),\quad y<x
\]

\[
\forall z\in Right(x),\quad z>x
\]

This condition applies recursively.

For a BST with distinct keys, inorder traversal produces keys in strictly increasing order.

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

## 2.6 What About Duplicate Values?

BST implementations must decide how to handle duplicate keys.

Possible approaches:

1. Reject duplicates.
2. Store a frequency counter in each node.
3. Store duplicate values consistently on one side, with a carefully defined invariant.

For this module, we use the simplest policy:

**Every key must be unique. Duplicate insertion is ignored.**

This keeps our ordering rules consistent.

---

# 📖 CHAPTER 03 — BST Construction

Now let's build our first BST.

## 3.1 Given a Sequence

Suppose the following values arrive in this order:

```text
50, 30, 70, 20, 40, 60, 80
```

We insert each value one at a time.

The first value becomes the root.

```text
50
```

Next value:

```text
30
```

Since:

\[
30<50
\]

It goes left.

```text
       50
      /
     30
```

Next:

```text
70
```

Since:

\[
70>50
\]

It goes right.

```text
       50
      /  \
     30   70
```

Next:

```text
20
```

Compare with 50:

\[
20<50
\]

Go left.

Compare with 30:

\[
20<30
\]

Go left again.

```text
          50
         /  \
        30   70
       /
      20
```

Next:

```text
40
```

Comparison journey:

```text
40 < 50 → LEFT
40 > 30 → RIGHT
```

Insert 40.

Continue similarly for 60 and 80.

Final BST:

```text
                    50
                   /  \
                  30   70
                 / \   / \
                20 40 60 80
```

## 3.2 Construction Algorithm

```text
BUILD_BST(values)

1. root = NULL

2. For every value x:

       root = INSERT(root, x)

3. Return root
```

## 3.3 Why Does Insertion Order Matter?

Consider:

```text
10, 20, 30, 40, 50
```

Insertion produces:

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

Now consider:

```text
30, 20, 40, 10, 25, 35, 50
```

Result:

```text
                 30
                /  \
               20   40
              / \   / \
             10 25 35 50
```

Both contain the same values.

But their shapes are very different.

The second tree is much shorter.

This matters because BST operation complexity depends on tree height.

We will derive that in Chapter 12.

---

# 📖 CHAPTER 04 — Searching in a BST

Searching is the first major operation we implement.

## 4.1 The Search Problem

Given a BST and a target value, determine whether the target exists.

Example:

```text
                    50
                   /  \
                  30   70
                 / \   / \
                20 40 60 80
```

Target:

```text
60
```

## 4.2 Search Strategy

Start at the root.

Compare the target with the current node.

There are three possibilities:

### Case 1: Target equals current value

Element found.

### Case 2: Target is smaller

Move to the left child.

### Case 3: Target is greater

Move to the right child.

## 4.3 Visual Search Journey

Target = 60

```text
                  50
                 /  \
                30   70
                    /
                   60
```

Comparison 1:

\[
60>50
\]

Move right.

Comparison 2:

\[
60<70
\]

Move left.

Comparison 3:

\[
60=60
\]

Found.

Journey:

```text
50 → 70 → 60
```

Only three nodes were examined.

## 4.4 Recursive Search Algorithm

```text
SEARCH(root, target)

1. If root is NULL:
       return NOT_FOUND

2. If root.data == target:
       return FOUND

3. If target < root.data:
       return SEARCH(root.left, target)

4. Otherwise:
       return SEARCH(root.right, target)
```

## 4.5 C++20 Implementation

```cpp
Node* search(Node* root, int target) {

    if (root == nullptr) {
        return nullptr;
    }

    if (root->data == target) {
        return root;
    }

    if (target < root->data) {
        return search(root->left, target);
    }

    return search(root->right, target);
}
```

Assume the following node structure:

```cpp
struct Node {
    int data;
    Node* left;
    Node* right;

    Node(int value)
        : data(value), left(nullptr), right(nullptr) {}
};
```

## 4.6 Iterative Search

The same logic can be implemented using a loop.

```cpp
Node* searchIterative(Node* root, int target) {

    Node* current = root;

    while (current != nullptr) {

        if (current->data == target) {
            return current;
        }

        if (target < current->data) {
            current = current->left;
        }
        else {
            current = current->right;
        }
    }

    return nullptr;
}
```

## 4.7 Search Dry Run

BST:

```text
                40
               /  \
              20   60
             / \   / \
            10 30 50 70
```

Target = 30

| Step | Current Node | Comparison | Action |
|---|---:|---|---|
| 1 | 40 | 30 < 40 | Go left |
| 2 | 20 | 30 > 20 | Go right |
| 3 | 30 | 30 = 30 | Found |

## 4.8 Complexity

Let H be tree height.

At every comparison, we move down one level.

Therefore:

\[
T(N)=O(H)
\]

For a balanced BST:

\[
H=O(\log N)
\]

For a completely skewed BST:

\[
H=O(N)
\]

---

# 📖 CHAPTER 05 — Insertion in a BST

Now we need to insert new elements without breaking the ordering property.

## 5.1 Insertion Principle

To insert a value:

1. Start at the root.
2. Compare the new value with the current node.
3. Move left if smaller.
4. Move right if greater.
5. Continue until an empty child position is found.
6. Insert the new node there.

## 5.2 Example

Initial tree:

```text
                 50
                /  \
               30   70
              / \
             20 40
```

Insert:

```text
35
```

Comparison journey:

```text
35 < 50 → LEFT
35 > 30 → RIGHT
35 < 40 → LEFT
```

Node 40 has no left child.

Insert 35 there.

Result:

```text
                 50
                /  \
               30   70
              / \
             20 40
                /
               35
```

## 5.3 Recursive Insertion Algorithm

```text
INSERT(root, value)

1. If root is NULL:
       Create and return new node.

2. If value < root.data:
       root.left = INSERT(root.left, value)

3. Else if value > root.data:
       root.right = INSERT(root.right, value)

4. Else:
       Duplicate value.
       Do not insert.

5. Return root.
```

## 5.4 C++20 Implementation

```cpp
Node* insert(Node* root, int value) {

    if (root == nullptr) {
        return new Node(value);
    }

    if (value < root->data) {

        root->left = insert(root->left, value);

    }
    else if (value > root->data) {

        root->right = insert(root->right, value);

    }

    return root;
}
```

## 5.5 Why Do We Return Root?

This line is important:

```cpp
root->left = insert(root->left, value);
```

The recursive call may create a new node.

That node must be connected to the correct parent.

Similarly:

```cpp
root->right = insert(root->right, value);
```

connects a newly created right child.

The final:

```cpp
return root;
```

ensures the current subtree's root is returned.

## 5.6 Iterative Insertion

```cpp
Node* insertIterative(Node* root, int value) {

    if (root == nullptr) {
        return new Node(value);
    }

    Node* current = root;
    Node* parent = nullptr;

    while (current != nullptr) {

        parent = current;

        if (value < current->data) {

            current = current->left;

        }
        else if (value > current->data) {

            current = current->right;

        }
        else {

            return root;
        }
    }

    if (value < parent->data) {
        parent->left = new Node(value);
    }
    else {
        parent->right = new Node(value);
    }

    return root;
}
```

## 5.7 Important Edge Case

What happens when the tree is empty?

```cpp
root == nullptr
```

The first inserted value becomes the root.

This is why the initial null condition is necessary.

---

# 📖 CHAPTER 06 — Deletion in a BST

Welcome to the most interesting and slightly mischievous operation in BSTs. 😭

Searching is straightforward.

Insertion is also straightforward.

Deletion is more complicated because removing a node must not destroy the ordering property.

There are three major cases.

1. Deleting a leaf node.
2. Deleting a node with one child.
3. Deleting a node with two children.

Let's understand each one visually.

## 6.1 Case 1 — Deleting a Leaf Node

A leaf has no children.

Example:

```text
                 50
                /  \
               30   70
              / \
             20 40
```

Delete:

```text
20
```

Node 20 has no children.

Simply disconnect it from its parent.

Result:

```text
                 50
                /  \
               30   70
                \
                 40
```

This is the easiest deletion case.

## 6.2 Case 2 — Deleting a Node with One Child

Consider:

```text
                 50
                /  \
               30   70
                 \
                  40
```

Delete:

```text
30
```

Node 30 has one child: 40.

We cannot simply remove 30 and lose access to 40.

Instead, connect its parent directly to its child.

Before:

```text
50
 |
30
  \
   40
```

After:

```text
50
 |
40
```

Complete tree:

```text
                 50
                /  \
               40   70
```

The child takes the deleted node's position.

## 6.3 Case 3 — Deleting a Node with Two Children

This is the important one.

Consider:

```text
                 50
                /  \
               30   70
              / \   / \
             20 40 60 80
```

Delete:

```text
50
```

The node has two children.

We cannot directly remove it because both subtrees must remain connected in a valid BST.

We use one of two replacement strategies:

- Inorder successor.
- Inorder predecessor.

## 6.4 What is an Inorder Successor?

The inorder successor of a node is the smallest key greater than that node's key.

In a BST, the inorder successor is:

**The minimum node in the right subtree.**

For node 50:

Right subtree:

```text
        70
       /  \
      60   80
```

Minimum value:

```text
60
```

Therefore:

\[
Successor(50)=60
\]

Replace 50 with 60.

Then delete the original 60 node from the right subtree.

Result:

```text
                 60
                /  \
               30   70
              / \     \
             20 40     80
```

The BST property remains valid.

## 6.5 What is an Inorder Predecessor?

The inorder predecessor is the largest key smaller than the current key.

In a BST, it is:

**The maximum node in the left subtree.**

For node 50:

Left subtree:

```text
       30
      /  \
     20  40
```

Maximum value:

```text
40
```

Therefore:

\[
Predecessor(50)=40
\]

We could replace 50 with 40 and delete the original 40 node.

Both approaches are valid.

## 6.6 Full Deletion Algorithm

```text
DELETE(root, key)

1. If root is NULL:
       return NULL

2. If key < root.data:
       root.left = DELETE(root.left, key)

3. Else if key > root.data:
       root.right = DELETE(root.right, key)

4. Else:
       Node found.

       Case 1:
       If no left child:
           Save right child.
           Delete current node.
           Return saved child.

       Case 2:
       If no right child:
           Save left child.
           Delete current node.
           Return saved child.

       Case 3:
       Both children exist.

           Find inorder successor.
           Copy successor value.
           Delete successor from right subtree.

5. Return root.
```

## 6.7 C++20 Implementation

First, implement a helper function.

```cpp
Node* minimumNode(Node* root) {

    while (root != nullptr && root->left != nullptr) {
        root = root->left;
    }

    return root;
}
```

Now deletion:

```cpp
Node* deleteNode(Node* root, int key) {

    if (root == nullptr) {
        return nullptr;
    }

    if (key < root->data) {

        root->left = deleteNode(root->left, key);

    }
    else if (key > root->data) {

        root->right = deleteNode(root->right, key);

    }
    else {

        // Case 1 and Case 2

        if (root->left == nullptr) {

            Node* temp = root->right;

            delete root;

            return temp;
        }

        if (root->right == nullptr) {

            Node* temp = root->left;

            delete root;

            return temp;
        }

        // Case 3

        Node* successor = minimumNode(root->right);

        root->data = successor->data;

        root->right = deleteNode(
            root->right,
            successor->data
        );
    }

    return root;
}
```

## 6.8 Understand the Two-Child Case Carefully

```cpp
Node* successor = minimumNode(root->right);
```

Find the smallest node in the right subtree.

```cpp
root->data = successor->data;
```

Copy its value into the current node.

```cpp
root->right = deleteNode(
    root->right,
    successor->data
);
```

Remove the original successor node.

Why delete it?

Because its value now exists at the original node's position.

Keeping both would create a duplicate.

## 6.9 Important Edge Cases

Test deletion for:

- Empty tree.
- Deleting the root.
- Deleting a leaf.
- Deleting a node with only a left child.
- Deleting a node with only a right child.
- Deleting a node with two children.
- Deleting a nonexistent value.
- Deleting the final remaining node.

## 6.10 AKTU Examination Focus

Deletion in a BST is a highly important algorithmic topic.

You should be able to:

1. Draw the initial tree.
2. Identify the deletion case.
3. Show the successor or predecessor.
4. Draw the resulting tree.
5. Explain why the BST property remains valid.

---

# 📖 CHAPTER 07 — Minimum and Maximum Elements

Because a BST is ordered, the smallest and largest values have predictable locations.

## 7.1 Minimum Element

The minimum value is always located at the leftmost node.

Example:

```text
                 50
                /  \
               30   70
              /
             20
            /
           10
```

Minimum:

```text
10
```

Why?

Every move to the left leads to smaller values.

### Algorithm

```text
MINIMUM(root)

1. If root is NULL:
       return NULL

2. While root.left exists:
       root = root.left

3. Return root
```

### C++20

```cpp
Node* findMin(Node* root) {

    if (root == nullptr) {
        return nullptr;
    }

    while (root->left != nullptr) {
        root = root->left;
    }

    return root;
}
```

## 7.2 Maximum Element

The maximum value is located at the rightmost node.

Example:

```text
                 50
                /  \
               30   70
                      \
                       90
                        \
                         100
```

Maximum:

```text
100
```

### C++20

```cpp
Node* findMax(Node* root) {

    if (root == nullptr) {
        return nullptr;
    }

    while (root->right != nullptr) {
        root = root->right;
    }

    return root;
}
```

## 7.3 Complexity

Both operations follow one path from root to a leaf.

Therefore:

\[
O(H)
\]

Balanced tree:

\[
O(\log N)
\]

Skewed tree:

\[
O(N)
\]

---

# 📖 CHAPTER 08 — Inorder Successor and Predecessor

These concepts are important in ordered searching structures.

Imagine the values in a BST arranged in sorted order.

```text
10, 20, 30, 40, 50, 60, 70
```

For value 40:

Successor:

```text
50
```

Predecessor:

```text
30
```

## 8.1 Inorder Successor

The successor is the next larger key.

Two cases exist.

### Case A: Right subtree exists

Find the minimum node in the right subtree.

```text
          40
            \
             60
            /
           50
```

Successor of 40:

```text
50
```

### Case B: Right subtree does not exist

Move upward until you find an ancestor for which the current node lies in its left subtree.

That ancestor is the successor.

Example:

```text
              50
             /
            30
              \
               40
```

For node 40:

- It has no right subtree.
- Move to parent 30.
- 40 is the right child of 30, so continue upward.
- Move to 50.
- 30 lies in the left subtree of 50.

Therefore:

```text
Successor(40) = 50
```

## 8.2 Inorder Predecessor

The predecessor is the next smaller key.

Two cases exist.

### Case A: Left subtree exists

Find the maximum node in the left subtree.

### Case B: Left subtree does not exist

Move upward until you find an ancestor for which the current node lies in its right subtree.

That ancestor is the predecessor.

## 8.3 C++20: Successor with Parent Pointers

For convenience, this implementation assumes every node stores a parent pointer.

```cpp
struct Node {
    int data;

    Node* left;
    Node* right;
    Node* parent;

    Node(int value)
        : data(value),
          left(nullptr),
          right(nullptr),
          parent(nullptr) {}
};
```

Successor:

```cpp
Node* successor(Node* node) {

    if (node == nullptr) {
        return nullptr;
    }

    if (node->right != nullptr) {
        return minimumNode(node->right);
    }

    Node* parent = node->parent;

    while (parent != nullptr &&
           node == parent->right) {

        node = parent;
        parent = parent->parent;
    }

    return parent;
}
```

This requires the parent pointers to be maintained correctly during tree construction and modification.

---

# 📖 CHAPTER 09 — BST Traversal and Validation

## 9.1 Why Inorder Traversal Produces Sorted Output

Consider:

```text
                 40
                /  \
               20   60
              / \   / \
             10 30 50 70
```

Inorder rule:

```text
Left → Root → Right
```

Left subtree:

```text
10 20 30
```

Root:

```text
40
```

Right subtree:

```text
50 60 70
```

Combined:

```text
10 20 30 40 50 60 70
```

Because every left-subtree value is smaller and every right-subtree value is greater, inorder traversal visits keys in increasing order.

## 9.2 Validating a BST

A common beginner mistake is checking only the immediate children.

Incorrect logic:

```cpp
if (root->left->data < root->data &&
    root->right->data > root->data) {
    return true;
}
```

This does not validate the entire subtree.

We need to maintain valid minimum and maximum bounds.

## 9.3 Range-Based Validation

For every node:

\[
minAllowed < value < maxAllowed
\]

The left subtree receives:

```text
(minAllowed, currentValue)
```

The right subtree receives:

```text
(currentValue, maxAllowed)
```

## 9.4 C++20 Implementation

```cpp
#include <climits>

bool isBST(
    Node* root,
    long long minimum,
    long long maximum
) {

    if (root == nullptr) {
        return true;
    }

    if (root->data <= minimum ||
        root->data >= maximum) {
        return false;
    }

    return
        isBST(root->left, minimum, root->data) &&
        isBST(root->right, root->data, maximum);
}
```

Call:

```cpp
bool valid = isBST(root, LLONG_MIN, LLONG_MAX);
```

This implementation assumes unique keys.

## 9.5 Example Dry Run

Consider:

```text
                  50
                 /  \
                30   70
               / \
              20 60
```

Root 50:

Allowed range:

```text
(-∞, +∞)
```

Node 30:

Allowed range:

```text
(-∞, 50)
```

Node 60 is inside the right subtree of 30.

Its allowed range is:

```text
(30, 50)
```

But:

\[
60>50
\]

Therefore, validation fails.

---

# 📖 CHAPTER 10 — Recursive BST Operations

Recursive algorithms are natural for tree structures because each subtree follows the same rules.

## 10.1 Why Recursion Works

Consider searching:

```text
Search current node
    |
    +── Search left subtree
    |
    +── Search right subtree
```

Every subtree is itself a BST.

Therefore, we can apply the same algorithm again.

## 10.2 The Three Essential Components

Every recursive BST function should be understood through:

1. Base case.
2. Recursive case.
3. Return or reconstruction of the current subtree.

Example:

```cpp
Node* insert(Node* root, int value) {

    if (root == nullptr) {
        return new Node(value);
    }

    if (value < root->data) {
        root->left = insert(root->left, value);
    }
    else if (value > root->data) {
        root->right = insert(root->right, value);
    }

    return root;
}
```

### Base case

```cpp
if (root == nullptr)
```

An empty position has been reached.

### Recursive case

```cpp
root->left = insert(root->left, value);
```

Continue searching inside the left subtree.

### Return

```cpp
return root;
```

Return the root of the updated subtree.

## 10.3 Recursion Stack Complexity

If the tree height is H:

\[
AuxiliarySpace=O(H)
\]

A balanced tree generally needs:

\[
O(\log N)
\]

recursive stack space.

A skewed tree can need:

\[
O(N)
\]

recursive stack space.

---

# 📖 CHAPTER 11 — Iterative BST Operations

An iterative implementation uses loops instead of recursive calls.

## 11.1 Why Use Iteration?

- Avoid deep recursive call stacks.
- Control traversal explicitly.
- Useful in environments where recursion depth is a concern.

## 11.2 Iterative Search

```cpp
Node* searchIterative(Node* root, int key) {

    while (root != nullptr) {

        if (key == root->data) {
            return root;
        }

        if (key < root->data) {
            root = root->left;
        }
        else {
            root = root->right;
        }
    }

    return nullptr;
}
```

## 11.3 Iterative Minimum

```cpp
Node* findMinIterative(Node* root) {

    if (root == nullptr) {
        return nullptr;
    }

    while (root->left != nullptr) {
        root = root->left;
    }

    return root;
}
```

## 11.4 Iterative Maximum

```cpp
Node* findMaxIterative(Node* root) {

    if (root == nullptr) {
        return nullptr;
    }

    while (root->right != nullptr) {
        root = root->right;
    }

    return root;
}
```

## 11.5 Recursive Versus Iterative

| Property | Recursive | Iterative |
|---|---|---|
| Implementation | Often shorter | Often more explicit |
| Function calls | Uses recursion | Uses loops |
| Auxiliary stack | O(H) | Usually O(1) for search |
| Readability | Natural for tree logic | Useful for controlled traversal |
| Deep trees | Risk of call-stack exhaustion | Avoids recursion depth |

---

# 📖 CHAPTER 12 — BST Complexity Analysis

This chapter explains why some BSTs are fast and others are painfully slow.

## 12.1 The Most Important Variable: Height

Let:

- N = Number of nodes.
- H = Height of the tree.

Searching follows one root-to-leaf path.

Therefore:

\[
Search=O(H)
\]

Insertion also follows one path.

Deletion also follows one path, plus a possible successor search.

Its asymptotic complexity remains:

\[
O(H)
\]

## 12.2 Balanced Tree Example

```text
                 40
               /    \
             20      60
            / \      / \
           10 30    50 70
```

For seven nodes, the height is 2 using edge-based height.

The tree is short.

Searching requires only a small number of comparisons.

## 12.3 Skewed Tree Example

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

Height:

\[
H=N-1
\]

Searching may require checking every node.

## 12.4 Complexity Table

| Operation | Balanced BST | Skewed BST |
|---|---:|---:|
| Search | O(log N) | O(N) |
| Insert | O(log N) | O(N) |
| Delete | O(log N) | O(N) |
| Minimum | O(log N) worst-case height | O(N) |
| Maximum | O(log N) worst-case height | O(N) |
| Inorder Traversal | O(N) | O(N) |

The logarithmic entries assume the tree height is O(log N).

## 12.5 Why Does Logarithmic Searching Matter?

Imagine 1,024 values.

A perfectly balanced binary tree has a height of approximately:

\[
\log_2(1024)=10
\]

A search can follow a path of roughly ten edges.

A skewed tree may require nearly 1,024 comparisons.

This difference becomes significant as the dataset grows.

---

# 📖 CHAPTER 13 — Balanced Versus Unbalanced BST

## 13.1 The Problem with Ordinary BSTs

An ordinary BST does not automatically maintain balance.

Consider inserting:

```text
10, 20, 30, 40, 50
```

Result:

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

It becomes similar to a linked list.

This is inefficient.

## 13.2 What is a Balanced BST?

A balanced BST maintains a height that grows logarithmically with the number of stored nodes.

The exact balancing conditions depend on the particular tree.

Examples:

- AVL Tree.
- Red-Black Tree.

These structures use additional rules and balancing operations.

## 13.3 AVL Tree Preview

An AVL tree uses a balance factor:

\[
BF=Height(Left)-Height(Right)
\]

For every node:

\[
BF\in\{-1,0,+1\}
\]

If insertion or deletion violates this condition, rotations restore balance.

AVL trees are studied in Module 22.

## 13.4 Red-Black Tree Preview

A Red-Black Tree maintains colour-based structural rules that guarantee logarithmic height.

It is widely used in ordered associative containers.

The internal implementation of `std::map` and `std::set` is commonly a Red-Black Tree, although the C++ standard specifies complexity and behaviour rather than requiring that exact implementation.

## 13.5 Why Balance Matters

Without balancing:

\[
Height=O(N)
\]

With guaranteed logarithmic balancing:

\[
Height=O(\log N)
\]

This gives efficient search, insertion and deletion.

---

# 📖 CHAPTER 14 — Ordered Sets and Maps

Now let's connect BST concepts to a practical programming abstraction.

Imagine storing these numbers:

```text
50, 20, 70, 10, 30
```

You want:

- Unique elements.
- Automatic ordering.
- Efficient search.
- Insertion.
- Deletion.

An ordered set provides these features.

## 14.1 What is an Ordered Set?

An ordered set stores unique keys in sorted order.

Example:

```text
Input:
50, 20, 70, 10, 30
```

Stored order:

```text
10, 20, 30, 50, 70
```

## 14.2 What is an Ordered Map?

An ordered map stores key-value pairs ordered by their keys.

Example:

| Key | Value |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Sneha |

The keys determine the ordering.

## 14.3 Set Versus Map

| Property | Set | Map |
|---|---|---|
| Stores | Unique keys | Unique key-value pairs |
| Ordering | By key | By key |
| Duplicate keys | Not allowed | Not allowed |
| Value lookup | Key itself | Associated mapped value |
| Example | Student IDs | Student ID → Student Name |

---

# 📖 CHAPTER 15 — C++ STL `set` and `map`

The C++ Standard Library provides ordered associative containers.

## 15.1 `std::set`

Header:

```cpp
#include <set>
```

Example:

```cpp
#include <iostream>
#include <set>
using namespace std;

int main() {

    set<int> numbers;

    numbers.insert(50);
    numbers.insert(20);
    numbers.insert(70);
    numbers.insert(10);
    numbers.insert(30);

    for (int x : numbers) {
        cout << x << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30 50 70
```

The elements are automatically sorted.

## 15.2 Searching in a Set

```cpp
if (numbers.find(30) != numbers.end()) {
    cout << "Found";
}
else {
    cout << "Not Found";
}
```

## 15.3 Deleting from a Set

```cpp
numbers.erase(30);
```

## 15.4 Finding Lower Bound

```cpp
auto it = numbers.lower_bound(25);
```

This returns an iterator to the first element that is not less than 25.

If the set contains:

```text
10 20 30 50 70
```

The result points to:

```text
30
```

## 15.5 Finding Upper Bound

```cpp
auto it = numbers.upper_bound(30);
```

This returns the first element strictly greater than 30.

Result:

```text
50
```

## 15.6 `std::map`

Header:

```cpp
#include <map>
```

Example:

```cpp
#include <iostream>
#include <map>
using namespace std;

int main() {

    map<int, string> students;

    students[101] = "Aman";
    students[102] = "Rahul";
    students[103] = "Sneha";

    for (const auto& [id, name] : students) {

        cout << id << " : "
             << name << '\n';
    }

    return 0;
}
```

Output:

```text
101 : Aman
102 : Rahul
103 : Sneha
```

## 15.7 Complexity of Ordered Containers

Typical operation guarantees:

| Operation | `std::set` | `std::map` |
|---|---:|---:|
| Search | O(log N) | O(log N) |
| Insert | O(log N) | O(log N) |
| Erase by key | O(log N) | O(log N) |
| Lower Bound | O(log N) | O(log N) |
| Upper Bound | O(log N) | O(log N) |

These are standard-library complexity guarantees.

## 15.8 Set Versus Unordered Set

C++ also provides:

```cpp
unordered_set<int>
```

The important difference:

| Property | `set` | `unordered_set` |
|---|---|---|
| Organisation | Ordered | Hash-based |
| Iteration | Sorted order | No sorted-order guarantee |
| Search | O(log N) | Average O(1) |
| Worst-case search | O(log N) | O(N) |
| Lower Bound | Supported | Not supported |

Hash-based structures are studied in Module 13.

---

# 📖 CHAPTER 16 — BST Problem-Solving Patterns

BSTs are frequently used in algorithmic problems.

Let's understand some common patterns.

## 16.1 Pattern 1 — Search Using Ordering

If a value is smaller than the current node, eliminate the right subtree.

If it is greater, eliminate the left subtree.

This avoids examining irrelevant nodes.

## 16.2 Pattern 2 — Kth Smallest Element

Inorder traversal produces sorted values.

Therefore, the kth visited node is the kth smallest element.

Example:

```text
                 40
                /  \
               20   60
              / \   / \
             10 30 50 70
```

Inorder:

```text
10 20 30 40 50 60 70
```

The 3rd smallest:

```text
30
```

A recursive inorder traversal with a counter can solve this problem.

## 16.3 Pattern 3 — Range Searching

Suppose we need values between 25 and 65.

A BST can avoid unnecessary branches.

For a node:

- If its value is below 25, the left subtree can be skipped.
- If its value is above 65, the right subtree can be skipped.
- Otherwise, process the node and explore relevant subtrees.

## 16.4 Pattern 4 — Lowest Common Ancestor in a BST

Given two keys p and q:

- If both are smaller than current node, move left.
- If both are greater, move right.
- Otherwise, current node is their lowest common ancestor.

Example:

```text
                 50
                /  \
               30   70
              / \
             20 40
```

For 20 and 40:

The lowest common ancestor is:

```text
30
```

Because the two values lie on different sides of 30.

## 16.5 C++20 Implementation

```cpp
Node* lowestCommonAncestor(
    Node* root,
    int p,
    int q
) {

    if (root == nullptr) {
        return nullptr;
    }

    if (p < root->data && q < root->data) {
        return lowestCommonAncestor(root->left, p, q);
    }

    if (p > root->data && q > root->data) {
        return lowestCommonAncestor(root->right, p, q);
    }

    return root;
}
```

This assumes both keys are present when interpreting the returned node as their LCA.

If presence is not guaranteed, validate both keys first or use an implementation that explicitly tracks their existence.

---

# 📖 CHAPTER 17 — Correctness, Complexity and Debugging

## 17.1 BST Invariant

The central correctness condition is:

For every node:

\[
AllLeftKeys<NodeKey<AllRightKeys
\]

Every insertion and deletion must preserve this invariant.

## 17.2 Searching Correctness

If:

\[
Target<NodeValue
\]

then the target cannot exist in the right subtree.

Therefore, moving left is safe.

Similarly, if:

\[
Target>NodeValue
\]

moving right is safe.

If equality holds, the target is found.

This is the reasoning behind BST search correctness.

## 17.3 Insertion Correctness

Insertion follows the same comparisons as searching.

It reaches an empty child position where the new value satisfies all ordering constraints inherited from its ancestors.

Therefore, inserting the new node there preserves the BST property.

## 17.4 Deletion Correctness

Deletion must preserve:

- The relationship between every node and its left subtree.
- The relationship between every node and its right subtree.
- The ordering constraints inherited from ancestors.

For the two-child case, the inorder successor is the smallest key in the right subtree.

Replacing the deleted node's value with that successor preserves the ordering relationship, provided the successor is then removed from its original position.

## 17.5 Common Bugs

### Bug 1 — Forgetting to update the root

Incorrect:

```cpp
insert(root, 10);
```

If root is null, the returned pointer is lost.

Correct:

```cpp
root = insert(root, 10);
```

### Bug 2 — Incorrect duplicate handling

Repeated values can break a strict unique-key BST policy.

### Bug 3 — Checking only immediate children

A node must satisfy the entire ancestor-imposed range.

### Bug 4 — Incorrect deletion

Removing a two-child node without replacing it correctly can disconnect a subtree or violate ordering.

### Bug 5 — Memory leaks

Every allocated node must eventually be destroyed.

### Bug 6 — Integer boundary errors

When validating with minimum and maximum bounds, use a sufficiently wide type such as `long long` to safely represent sentinel limits around `int` keys.

---

# 📖 CHAPTER 18 — BST Laboratory and Engineering Challenge

## 18.1 Coding Problem Bank

### Level 1 — Fundamentals

1. Create a BST from an array.
2. Search for a value.
3. Insert a value.
4. Find minimum element.
5. Find maximum element.
6. Count nodes.
7. Count leaf nodes.
8. Calculate height.
9. Print inorder traversal.
10. Find whether a value exists.

### Level 2 — Standard Problems

11. Delete a leaf node.
12. Delete a node with one child.
13. Delete a node with two children.
14. Find inorder successor.
15. Find inorder predecessor.
16. Validate a BST.
17. Find kth smallest element.
18. Find kth largest element.
19. Find the lowest common ancestor.
20. Find the floor of a key.

### Level 3 — Intermediate Problems

21. Find the ceiling of a key.
22. Find the closest value to a target.
23. Find all values within a given range.
24. Find two BST elements whose sum equals a target.
25. Convert a sorted array into a balanced BST.
26. Check whether two BSTs contain the same elements.
27. Recover a BST where two nodes were swapped.
28. Find the median of a BST.
29. Merge two BSTs.
30. Find the range sum in a BST.

### Level 4 — Advanced Problems

31. Construct a BST from preorder traversal.
32. Construct a BST from postorder traversal.
33. Find the largest BST subtree inside a binary tree.
34. Convert a BST into a sorted doubly linked list.
35. Implement a BST iterator.
36. Find the inorder successor without parent pointers.
37. Find the inorder predecessor without parent pointers.
38. Maintain a dynamic kth-smallest query.
39. Implement an ordered dictionary.
40. Compare BST and balanced BST performance.

These exercises should be solved progressively, with brute-force and optimised approaches documented where appropriate.

---

# 🎯 AKTU EXAMINATION PREPARATION

## Important Theory Questions

1. Define Binary Search Tree and explain its properties.
2. Differentiate between a binary tree and a BST.
3. Construct a BST for a given sequence of values.
4. Explain searching in a BST with an example.
5. Explain insertion in a BST.
6. Explain all three cases of deletion in a BST.
7. Explain inorder successor and predecessor.
8. Explain the best, average and worst-case complexities of BST operations.
9. Differentiate between balanced and unbalanced BSTs.
10. Explain the applications of ordered trees.

## Important Programming Questions

1. Write a C++ program to create a BST.
2. Write a searching algorithm for a BST.
3. Write an insertion algorithm for a BST.
4. Write a deletion algorithm for a BST.
5. Find minimum and maximum values.
6. Validate a BST.
7. Find the kth smallest element.
8. Find the lowest common ancestor.

## Important Examination Diagrams

Practise drawing:

- BST construction from insertion sequences.
- Search paths.
- Insertion of new nodes.
- Leaf deletion.
- One-child deletion.
- Two-child deletion using successor.
- Two-child deletion using predecessor.
- Balanced and skewed BSTs.

---

# 🧠 GATE PREPARATION CONNECTION

Important concepts:

- BST ordering invariant.
- Inorder traversal.
- Tree height.
- Best, average and worst-case operation complexity.
- Construction from insertion sequences.
- Deletion using inorder successor and predecessor.
- Validation of BSTs.
- Balanced versus unbalanced structures.
- Ordered search and range queries.

### Important reasoning question

Can an ordinary BST guarantee logarithmic searching?

**Answer:** No.

Its performance depends on its height.

A skewed BST can have:

\[
H=N-1
\]

Therefore, searching can require:

\[
O(N)
\]

operations.

A self-balancing BST is required to guarantee logarithmic height.

---

# 🛠️ SYSTEMS ENGINEERING CONNECTION

BST concepts are useful beyond competitive programming.

## 1. Ordered Resource Management

A system may need to maintain resources according to IDs or priorities.

An ordered structure can support:

- Searching.
- Insertion.
- Deletion.
- Minimum and maximum retrieval.

## 2. Database Systems

Databases use specialised indexing structures to support efficient lookups and range operations.

B-Trees and B+ Trees, covered in Module 22, are especially important for storage systems.

A normal in-memory BST is not a direct replacement for a database index.

## 3. Compiler and Tooling Systems

Ordered structures can organise symbols, identifiers and other information where sorted traversal or range queries are useful.

## 4. Linux and C++ Systems Development

Understanding ordered containers helps when reading code that uses:

- `std::set`
- `std::map`
- Tree-based indexing.
- Ordered resource registries.

## 5. Android and Application Engineering

Ordered collections can be useful when applications need deterministic key ordering and efficient lookup.

The practical selection of a data structure depends on the required operations, memory behaviour and workload.

---

# 🚀 ENGINEERING CHALLENGE — Ordered Data Manager

Build a command-line application named:

**OrderCore — Binary Search Tree Manager**

## Objective

Create a program that manages unique integer keys using a BST.

## Required features

1. Insert a key.
2. Search for a key.
3. Delete a key.
4. Display inorder traversal.
5. Display preorder traversal.
6. Display postorder traversal.
7. Find minimum key.
8. Find maximum key.
9. Calculate tree height.
10. Find inorder successor.
11. Find inorder predecessor.
12. Validate BST properties.
13. Count nodes.
14. Count leaf nodes.
15. Destroy the tree safely.

## Technical requirements

- Use C++20.
- Implement the BST manually.
- Do not use `std::set` as the underlying implementation.
- Use separate functions for each operation.
- Follow a consistent duplicate-key policy.
- Handle empty trees.
- Handle invalid deletion requests.
- Avoid memory leaks.
- Test balanced and skewed insertion sequences.

## Advanced extension

Add a performance comparison:

1. Generate a sequence of values.
2. Insert them into a normal BST.
3. Measure the resulting tree height.
4. Search for selected values.
5. Repeat using sorted and shuffled insertion sequences.
6. Compare the resulting structures.

The purpose is to observe how insertion order affects the shape and performance of a BST.

---

# 🏁 MODULE 21 COMPLETION CHECKLIST

## Conceptual Understanding

- [ ] Understand the purpose of BSTs.
- [ ] Understand the ordering invariant.
- [ ] Differentiate BSTs from ordinary binary trees.
- [ ] Understand duplicate-key policies.
- [ ] Understand how insertion order affects tree shape.
- [ ] Understand balanced and skewed BSTs.

## Implementation

- [ ] Implement BST construction.
- [ ] Implement recursive searching.
- [ ] Implement iterative searching.
- [ ] Implement recursive insertion.
- [ ] Implement iterative insertion.
- [ ] Implement deletion for all three cases.
- [ ] Implement minimum and maximum.
- [ ] Implement successor and predecessor.
- [ ] Implement BST validation.
- [ ] Implement safe memory cleanup.

## Problem Solving

- [ ] Solve standard BST search problems.
- [ ] Solve insertion and deletion problems.
- [ ] Solve kth-smallest and kth-largest problems.
- [ ] Solve LCA problems.
- [ ] Solve range-query problems.
- [ ] Explain complexity without memorising blindly.

## Five Assessments

| Assessment | Description | Status |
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

Remember: reading a chapter and mastering a concept are two different things.

Your goal is to reach the point where you can construct, analyse, implement and debug a BST without depending on a tutorial.

---

# 🌟 FINAL RECAP

Let's compress the entire module into one mental model.

A Binary Search Tree is a binary tree with an ordering rule.

```text
                 ROOT
                /    \
          SMALLER    GREATER
```

This rule gives us efficient navigation.

### Searching

Compare and choose a direction.

### Insertion

Find the correct empty position.

### Deletion

Handle leaf, one-child and two-child cases.

### Minimum

Go left until you cannot.

### Maximum

Go right until you cannot.

### Successor

Find the smallest larger key.

### Predecessor

Find the largest smaller key.

### Inorder

Produces sorted keys for a BST with unique keys.

### Complexity

Depends on height.

\[
O(H)
\]

Balanced:

\[
O(\log N)
\]

Skewed:

\[
O(N)
\]

---

# 🔜 NEXT MODULE

## Module 22 — Balanced Trees, Tries & Range Query Structures 🌳

We have now discovered the biggest weakness of ordinary BSTs:

**They can become unbalanced.**

What if we could automatically maintain their shape?

What if searching remained efficient even after thousands of insertions and deletions?

That leads us to:

- AVL Trees.
- Red-Black Trees.
- B-Trees.
- B+ Trees.
- Tries.
- Fenwick Trees.
- Segment Trees.
- Sparse Tables.

We'll move from ordinary ordered trees to advanced structures used in databases, indexing systems, search engines and large-scale software.

**The next level of tree engineering begins here.** 🚀s
