
# Chapter 24 — List, Set, Queue & Deque

### ☕ Java Programming Internship — Day 24

**Role:** Junior Java Developer Intern  
**Department:** Java Collections & Data Structures  
**Level:** Beginner → Intermediate → Engineering Challenge

---

# 🎯 1. Learning Objectives

By the end of this chapter, you will understand:

| No. | Topic |
|---|---|
| 1 | List interface |
| 2 | ArrayList internal working |
| 3 | ArrayList resizing and capacity |
| 4 | LinkedList internal structure |
| 5 | Vector and Stack |
| 6 | List operations and complexity |
| 7 | Set interface |
| 8 | HashSet internal working |
| 9 | Hashing and collision |
| 10 | LinkedHashSet |
| 11 | TreeSet and sorted ordering |
| 12 | NavigableSet operations |
| 13 | Queue interface |
| 14 | FIFO behavior |
| 15 | PriorityQueue and heap |
| 16 | Deque interface |
| 17 | ArrayDeque |
| 18 | Stack implementation using Deque |
| 19 | Collection selection |
| 20 | Industry-level implementation |

---

# 📝 PART A — LIST INTERFACE

# 🧸 2. What Is List?

Imagine your classroom attendance register.

```text
Roll No.     Student

1            Aman
2            Rahul
3            Sneha
4            Priya
```

Notice something?

Every student has a position.

Also, imagine Aman appears twice because someone accidentally entered his name twice.

A List can allow that.

Java provides:

```java
List<E>
```

### Definition

List is an ordered collection that allows positional access and generally permits duplicate elements.

### Main Characteristics

1. Maintains encounter order.
2. Allows duplicate elements.
3. Supports index-based access.
4. Supports insertion at a particular position.
5. Allows replacement of elements.
6. Most List implementations permit null elements.

### Visual Representation

```text
Index       0        1        2        3

          Aman     Rahul    Sneha    Aman
```

Notice:

- Index starts from 0.
- Aman appears twice.
- Order matters.

### Basic Syntax

```java
List<String> students = new ArrayList<>();
```

Here:

- `List` is an interface.
- `String` is the element type.
- `ArrayList` is the implementation.
- `students` is the reference variable.

### First Java Program

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> students = new ArrayList<>();

        students.add("Aman");

        students.add("Rahul");

        students.add("Sneha");

        students.add("Aman");

        System.out.println(students);

    }

}
```

Output:

```text
[Aman, Rahul, Sneha, Aman]
```

😂 Aman bhai ki attendance double lag gayi!

But technically, List is doing exactly what it promises.

---

# 🔍 3. Important List Methods

List provides many useful methods.

| Method | Purpose | Example |
|---|---|---|
| add(element) | Adds an element | `list.add("Aman")` |
| add(index, element) | Inserts at an index | `list.add(1, "Rahul")` |
| get(index) | Retrieves element | `list.get(0)` |
| set(index, element) | Replaces element | `list.set(0, "Sneha")` |
| remove(index) | Removes by index | `list.remove(0)` |
| remove(object) | Removes matching object | `list.remove("Aman")` |
| indexOf() | Finds first occurrence | `list.indexOf("Aman")` |
| lastIndexOf() | Finds last occurrence | `list.lastIndexOf("Aman")` |
| contains() | Checks existence | `list.contains("Aman")` |
| size() | Returns element count | `list.size()` |
| isEmpty() | Checks emptiness | `list.isEmpty()` |
| clear() | Removes all elements | `list.clear()` |
| subList() | Returns a range view | `list.subList(0, 2)` |

### Practical Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> students = new ArrayList<>();

        students.add("Aman");

        students.add("Rahul");

        students.add("Sneha");

        // Insert
        students.add(1, "Priya");

        // Retrieve
        System.out.println(students.get(0));

        // Replace
        students.set(0, "Arjun");

        // Search
        System.out.println(
            students.contains("Rahul")
        );

        // Remove
        students.remove("Rahul");

        // Display
        System.out.println(students);

    }

}
```

Output:

```text
Aman
true
[Arjun, Priya, Sneha]
```

### Important: remove() Confusion ⚠️

Consider:

```java
List<Integer> numbers =
    new ArrayList<>(List.of(10, 20, 30));
```

Now:

```java
numbers.remove(1);
```

Removes the element at index 1.

Result:

```text
[10, 30]
```

But:

```java
numbers.remove(Integer.valueOf(10));
```

Removes the Integer object 10.

Result:

```text
[20, 30]
```

Why?

Because List has two overloaded remove methods:

```java
remove(int index)
```

and:

```java
remove(Object object)
```

Remember this for interviews! 🎯

---

# 📦 PART B — ARRAYLIST

# 🧸 4. What Is ArrayList?

Imagine you have a school bag.

Initially, it has space for some books.

As you keep adding books, you may need a bigger bag.

ArrayList works similarly.

### Definition

ArrayList is a resizable-array implementation of the List interface.

It belongs to:

```java
java.util.ArrayList
```

### Characteristics

- Maintains insertion order.
- Allows duplicate elements.
- Allows null.
- Supports random indexed access.
- Automatically grows when capacity becomes insufficient.
- Is not synchronized by default.

### Syntax

```java
ArrayList<Integer> numbers =
    new ArrayList<>();
```

### Visual Representation

```text
ArrayList

Index       0      1      2      3

           [10]   [20]   [30]   [40]
```

Each element is stored in an internal array.

---

# ⚙️ 5. Internal Working of ArrayList

This is an important interview and engineering concept.

Imagine:

```java
ArrayList<Integer> numbers =
    new ArrayList<>();
```

Conceptually, ArrayList maintains:

```text
ArrayList Object
       |
       ▼
Internal Array
       |
       ▼
[10] [20] [30] [40] ...
```

It tracks:

- The internal array.
- The number of elements currently stored.
- The available capacity.

### Size vs Capacity

These two concepts are different.

**Size:** Number of actual elements.

**Capacity:** Number of elements the internal storage can currently accommodate without resizing.

Example:

```text
Internal capacity = 10

Actual elements = 4
```

Visual:

```text
[10] [20] [30] [40] [ ] [ ] [ ] [ ] [ ] [ ]

  └────── Size = 4 ──────┘

  └──────── Capacity = 10 ────────────────┘
```

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        ArrayList<Integer> numbers =
            new ArrayList<>(10);

        numbers.add(10);

        numbers.add(20);

        numbers.add(30);

        System.out.println(numbers.size());

    }

}
```

Output:

```text
3
```

We requested initial capacity 10.

But only three elements were inserted.

Therefore:

```text
Size = 3
```

The ArrayList API does not expose a public `capacity()` method.

### Important

Capacity is not the same as size.

---

# 📈 6. How Does ArrayList Grow?

Suppose the internal array is full.

You try:

```java
numbers.add(50);
```

But there is no free slot.

What happens?

ArrayList needs a larger internal array.

Conceptually:

### Step 1 — Existing Array

```text
[10] [20] [30] [40]
```

Capacity:

```text
4
```

### Step 2 — New Element Arrives

```text
add(50)
```

No free space!

### Step 3 — Larger Array Created

```text
[10] [20] [30] [40] [50] [ ] [ ] [ ]
```

Existing elements are copied into the new internal storage.

The new element is added.

### Important Engineering Detail

The Java API does not guarantee a fixed growth factor.

OpenJDK's ArrayList implementation commonly grows its capacity by approximately 50% when necessary.

But this is an implementation detail, not a universal Java language guarantee.

### Why Is Appending Amortized O(1)?

Most additions are cheap.

Occasionally, resizing requires copying many elements.

If we distribute that occasional copying cost across many additions, the average cost per append remains constant.

This is called:

**Amortized O(1).**

### Complexity

| Operation | Time Complexity |
|---|---|
| get(index) | O(1) |
| set(index) | O(1) |
| add(element) at end | Amortized O(1) |
| add(index, element) | O(n) |
| remove(index) | O(n) |
| contains(element) | O(n) |
| indexOf(element) | O(n) |
| Traversal | O(n) |

---

# 🧪 7. ArrayList Practical Lab

### Task: College Student List

Requirements:

1. Add student names.
2. Insert a student at a specific index.
3. Update a student name.
4. Search for a student.
5. Remove a student.
6. Display all students.

### Complete Program

```java
import java.util.*;

public class StudentList {

    public static void main(String[] args) {

        List<String> students = new ArrayList<>();

        // Add students
        students.add("Aman");
        students.add("Rahul");
        students.add("Sneha");

        // Insert
        students.add(1, "Priya");

        // Update
        students.set(0, "Arjun");

        // Search
        if (students.contains("Sneha")) {

            System.out.println("Student Found!");

        }

        // Remove
        students.remove("Rahul");

        // Display
        System.out.println("Students:");

        for (String student : students) {

            System.out.println(student);

        }

        // Total students
        System.out.println(
            "Total: " + students.size()
        );

    }

}
```

Output:

```text
Student Found!

Students:

Arjun
Priya
Sneha

Total: 3
```

### Testing Checklist

- Does insertion work?
- Does replacement work?
- Does searching work?
- Does deletion work?
- What happens when the list is empty?
- What happens when an invalid index is accessed?

Invalid index access throws:

```text
IndexOutOfBoundsException
```

---

# 🔗 PART C — LINKEDLIST

# 🧸 8. What Is LinkedList?

Imagine a treasure hunt.

One clue tells you where the next clue is.

But you can also go backward to the previous clue.

This resembles a doubly linked list.

### Definition

LinkedList is a doubly linked list implementation of List and Deque.

### Internal Node Structure

Each node conceptually contains:

```text
Previous Reference

Data

Next Reference
```

Visual:

```text
NULL ← [10] ⇄ [20] ⇄ [30] → NULL
```

Each node is connected to the previous and next nodes.

### Important

Unlike ArrayList, LinkedList does not store elements in one resizable array.

It maintains linked nodes.

---

# ⚙️ 9. Internal Working of LinkedList

Suppose we execute:

```java
LinkedList<Integer> numbers =
    new LinkedList<>();

numbers.add(10);

numbers.add(20);

numbers.add(30);
```

Conceptually:

### Step 1

```text
[10]
```

The first node is both the first and last node.

### Step 2

```text
[10] ⇄ [20]
```

A new node is linked to the previous node.

### Step 3

```text
[10] ⇄ [20] ⇄ [30]
```

Now there are three linked nodes.

### Node Representation

```text
       NODE

  ┌──────────────┐
  │ Previous     │
  ├──────────────┤
  │ Data         │
  ├──────────────┤
  │ Next         │
  └──────────────┘
```

### Advantages

- Efficient insertion/removal at both ends.
- No need to shift all elements when inserting at a known node.
- Supports List and Deque operations.

### Disadvantages

- Indexed access is slow.
- Extra memory is needed for links.
- Poorer memory locality than an array-based structure.
- Searching for a position requires traversal.

---

# 🧪 10. LinkedList Practical Program

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        LinkedList<String> students =
            new LinkedList<>();

        students.add("Aman");

        students.add("Rahul");

        students.add("Sneha");

        students.addFirst("Priya");

        students.addLast("Rohit");

        System.out.println(students);

        students.removeFirst();

        students.removeLast();

        System.out.println(students);

    }

}
```

Output:

```text
[Priya, Aman, Rahul, Sneha, Rohit]

[Aman, Rahul, Sneha]
```

### Important Methods

| Method | Purpose |
|---|---|
| addFirst() | Insert at beginning |
| addLast() | Insert at end |
| getFirst() | Retrieve first |
| getLast() | Retrieve last |
| removeFirst() | Remove first |
| removeLast() | Remove last |
| offerFirst() | Offer at beginning |
| offerLast() | Offer at end |
| pollFirst() | Retrieve and remove first |
| pollLast() | Retrieve and remove last |

---

# ⚖️ 11. ArrayList vs LinkedList

This comparison is important for AKTU exams and interviews.

| Feature | ArrayList | LinkedList |
|---|---|---|
| Internal structure | Resizable array | Doubly linked list |
| Indexed access | O(1) | O(n) |
| Add at end | Amortized O(1) | O(1) |
| Remove at end | O(1) | O(1) |
| Insert at beginning | O(n) | O(1) |
| Remove at beginning | O(n) | O(1) |
| Search | O(n) | O(n) |
| Memory overhead | Generally lower | Generally higher |
| Cache locality | Better | Usually poorer |
| Implements | List | List and Deque |

### Which One Should You Choose?

Use ArrayList when:

- You need frequent indexed access.
- You frequently traverse elements.
- You mostly append elements.
- You want a general-purpose List.

Use LinkedList when:

- You need operations at both ends.
- Your workload benefits from Deque behavior.
- You already have a reference to the node through an iterator and need local insertion/removal.

### Senior Engineer Tip

Do not use LinkedList simply because you expect frequent insertions.

If you first need to search for the insertion position, traversal can cost O(n).

ArrayList is usually the better default List implementation.

---

# 🧱 PART D — VECTOR AND STACK

# 🧸 12. What Is Vector?

Vector is a legacy resizable-array implementation of List.

It is similar to ArrayList but synchronizes its individual methods.

### Syntax

```java
Vector<Integer> numbers =
    new Vector<>();
```

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Vector<String> names =
            new Vector<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        System.out.println(names);

    }

}
```

Output:

```text
[Aman, Rahul, Sneha]
```

### Characteristics

- Maintains insertion order.
- Allows duplicates.
- Allows null.
- Supports indexed access.
- Individual methods are synchronized.
- Is considered a legacy collection class.

### Vector vs ArrayList

| Feature | ArrayList | Vector |
|---|---|---|
| Internal structure | Resizable array | Resizable array |
| Synchronization | Not synchronized | Individual methods synchronized |
| Performance overhead | Usually lower | Synchronization overhead |
| Legacy status | Modern general-purpose List | Legacy class |
| Duplicates | Allowed | Allowed |

### Important Engineering Detail

Vector's synchronized individual methods do not automatically make a multi-step operation atomic.

For example, a sequence of checking size and then adding an element may still require external synchronization if the entire sequence must be atomic.

For new concurrent applications, choose a suitable concurrent design rather than automatically selecting Vector.

---

# 📚 13. What Is Stack?

Imagine a pile of plates.

You place a new plate on top.

When you need a plate, you remove the topmost one.

The last plate added is the first one removed.

This is called:

**LIFO — Last In, First Out.**

### Definition

Stack is a linear data structure that follows LIFO ordering.

Java provides a legacy class:

```java
Stack<E>
```

It extends Vector.

### Visual Representation

```text
       TOP
        |
      [30]
      [20]
      [10]
   ---------
     BOTTOM
```

Push:

```text
push(40)
```

Result:

```text
       TOP
        |
      [40]
      [30]
      [20]
      [10]
```

Pop:

```text
pop()
```

Removes 40.

### Important Methods

| Method | Purpose |
|---|---|
| push() | Add element |
| pop() | Remove and return top |
| peek() | View top |
| empty() | Check whether empty |
| search() | Search for an element |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Stack<Integer> stack =
            new Stack<>();

        stack.push(10);

        stack.push(20);

        stack.push(30);

        System.out.println(stack.peek());

        System.out.println(stack.pop());

        System.out.println(stack);

    }

}
```

Output:

```text
30
30
[10, 20]
```

### Important

`peek()` does not remove the element.

`pop()` removes the element.

Calling pop() or peek() on an empty Stack throws EmptyStackException.

### Should You Use Stack in New Code?

Generally, prefer:

```java
Deque<Integer> stack =
    new ArrayDeque<>();
```

Why?

- Better modern API design.
- Efficient stack operations.
- Avoids the legacy Vector inheritance structure.

We will implement it shortly.

---

# 🚫 PART E — SET INTERFACE

# 🧸 14. What Is Set?

Imagine a college examination system.

Every student must have a unique roll number.

If the same roll number is entered twice, the system should reject the duplicate.

Java provides:

```java
Set<E>
```

### Definition

Set is a collection that does not permit duplicate elements.

### Characteristics

- No duplicate elements.
- Does not provide index-based access.
- Ordering depends on implementation.
- Equality and hashing rules matter for hash-based implementations.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Set<Integer> rollNumbers =
            new HashSet<>();

        rollNumbers.add(101);

        rollNumbers.add(102);

        rollNumbers.add(103);

        rollNumbers.add(101);

        System.out.println(rollNumbers);

    }

}
```

Possible output:

```text
[101, 102, 103]
```

The exact order is not guaranteed.

Only one 101 is stored.

---

# 🔍 15. Important Set Methods

Set inherits common methods from Collection.

| Method | Purpose |
|---|---|
| add() | Add element |
| remove() | Remove element |
| contains() | Check element |
| size() | Count elements |
| isEmpty() | Check emptiness |
| clear() | Remove all |
| iterator() | Traverse elements |
| addAll() | Add multiple elements |
| retainAll() | Retain common elements |
| removeAll() | Remove matching elements |

### Set Operations

Set also supports mathematical-style operations.

Imagine:

```text
A = {10, 20, 30}

B = {20, 30, 40}
```

### Union

All elements from both sets.

```text
{10, 20, 30, 40}
```

Java:

```java
Set<Integer> union =
    new HashSet<>(A);

union.addAll(B);
```

### Intersection

Only common elements.

```text
{20, 30}
```

Java:

```java
Set<Integer> intersection =
    new HashSet<>(A);

intersection.retainAll(B);
```

### Difference

Elements in A but not B.

```text
{10}
```

Java:

```java
Set<Integer> difference =
    new HashSet<>(A);

difference.removeAll(B);
```

These operations are useful in:

- User permission systems.
- Tag management.
- Database result comparison.
- Duplicate detection.
- Recommendation systems.

---

# ⚙️ 16. HashSet Internal Working

Now the interesting part!

HashSet internally uses a HashMap-based mechanism.

When you insert an element:

```java
set.add("Aman");
```

HashSet uses the element's hash code to determine where it should be stored.

### What Is Hashing?

Hashing converts an object's information into an integer hash code using:

```java
hashCode()
```

This helps hash-based data structures determine a bucket location.

### Simple Visual

```text
          HashSet
              |
              ▼
         Hash Table
              |
       ┌──────┼──────┐
       |      |      |
    Bucket  Bucket Bucket
       0      1      2
```

This is a conceptual diagram, not a literal guarantee of physical memory layout.

### Step-by-Step Example

Suppose:

```java
Set<Integer> numbers =
    new HashSet<>();

numbers.add(10);

numbers.add(20);

numbers.add(30);
```

Conceptually:

1. HashSet receives 10.
2. It obtains its hash code.
3. It determines a bucket.
4. It stores the element.
5. The process repeats for 20 and 30.

### What Is Collision?

Suppose two different objects produce the same hash code.

This is called a collision.

```text
Object A ──┐
           ├── Same hash code
Object B ──┘
```

Different objects can have the same hash code.

Java's hash-based collections must handle such collisions.

### Important Rule

If two objects are equal according to equals():

```java
a.equals(b) == true
```

They must return the same hash code:

```java
a.hashCode() == b.hashCode()
```

The reverse is not required.

Two unequal objects may share a hash code.

### Why Are equals() and hashCode() Important?

Consider a Student class.

```java
class Student {

    int rollNumber;

    Student(int rollNumber) {

        this.rollNumber = rollNumber;

    }

}
```

Now:

```java
Student s1 = new Student(101);

Student s2 = new Student(101);
```

By default, these are two distinct objects.

Without overriding equality behavior, HashSet may treat them as different elements.

### Correct Implementation

```java
import java.util.*;

class Student {

    private final int rollNumber;

    Student(int rollNumber) {

        this.rollNumber = rollNumber;

    }

    @Override
    public boolean equals(Object obj) {

        if (this == obj) {

            return true;

        }

        if (!(obj instanceof Student)) {

            return false;

        }

        Student other = (Student) obj;

        return rollNumber == other.rollNumber;

    }

    @Override
    public int hashCode() {

        return Integer.hashCode(rollNumber);

    }

}

public class Main {

    public static void main(String[] args) {

        Set<Student> students =
            new HashSet<>();

        students.add(new Student(101));

        students.add(new Student(101));

        System.out.println(students.size());

    }

}
```

Output:

```text
1
```

### Important Engineering Rule

When overriding equals(), override hashCode() consistently.

This is essential for:

- HashSet.
- HashMap.
- LinkedHashSet.
- LinkedHashMap.

We will study the full contract in Chapter 25.

---

# 🔗 17. LinkedHashSet

Imagine you need unique student IDs, but you also want to remember the order in which students registered.

Use:

```java
LinkedHashSet<E>
```

### Definition

LinkedHashSet is a Set implementation that maintains predictable encounter order, normally insertion order.

### Characteristics

- No duplicates.
- Maintains insertion order.
- Allows one null element.
- Uses hashing for membership operations.
- Has additional ordering-related memory overhead.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Set<String> students =
            new LinkedHashSet<>();

        students.add("Aman");

        students.add("Rahul");

        students.add("Sneha");

        students.add("Aman");

        System.out.println(students);

    }

}
```

Output:

```text
[Aman, Rahul, Sneha]
```

### Why Use It?

Suppose a registration system needs:

- Unique student entries.
- Original registration order.

LinkedHashSet is a good candidate.

---

# 🌳 18. TreeSet

Imagine a classroom where student IDs must always remain sorted.

You insert:

```text
50, 10, 40, 20
```

But the result should be:

```text
10, 20, 40, 50
```

Java provides:

```java
TreeSet<E>
```

### Definition

TreeSet is a NavigableSet implementation that maintains elements in sorted order using a tree-based structure.

In standard Java implementations, it is backed by a TreeMap, which uses a Red-Black Tree.

### Characteristics

- No duplicates.
- Sorted ordering.
- Navigation methods.
- O(log n) basic operations.
- Natural ordering or Comparator.
- Null is not permitted with natural ordering.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        TreeSet<Integer> numbers =
            new TreeSet<>();

        numbers.add(50);

        numbers.add(10);

        numbers.add(40);

        numbers.add(20);

        System.out.println(numbers);

    }

}
```

Output:

```text
[10, 20, 40, 50]
```

### Internal Structure

A Red-Black Tree is a self-balancing binary search tree.

It maintains balancing rules so that operations remain logarithmic.

Conceptually:

```text
          30
         /  \
       20    40
      /        \
    10          50
```

The actual tree shape depends on insertion and balancing operations.

---

# 🔍 19. Important TreeSet Methods

TreeSet provides useful navigation methods.

| Method | Meaning |
|---|---|
| first() | Smallest element |
| last() | Largest element |
| lower(x) | Greatest element strictly less than x |
| higher(x) | Smallest element strictly greater than x |
| floor(x) | Greatest element less than or equal to x |
| ceiling(x) | Smallest element greater than or equal to x |
| pollFirst() | Remove and return smallest |
| pollLast() | Remove and return largest |
| descendingSet() | Reverse-order view |
| headSet() | Elements below a boundary |
| tailSet() | Elements from a boundary onward |
| subSet() | Elements within a range |

### Practical Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        TreeSet<Integer> numbers =
            new TreeSet<>();

        numbers.add(10);

        numbers.add(20);

        numbers.add(30);

        numbers.add(40);

        System.out.println(numbers.first());

        System.out.println(numbers.last());

        System.out.println(numbers.lower(30));

        System.out.println(numbers.higher(30));

        System.out.println(numbers.floor(25));

        System.out.println(numbers.ceiling(25));

    }

}
```

Output:

```text
10
40
20
40
20
30
```

### Dry Run

For:

```java
numbers.lower(30);
```

Find the greatest value strictly less than 30.

Result:

```text
20
```

For:

```java
numbers.ceiling(25);
```

Find the smallest value greater than or equal to 25.

Result:

```text
30
```

---

# ⚖️ 20. HashSet vs LinkedHashSet vs TreeSet

| Feature | HashSet | LinkedHashSet | TreeSet |
|---|---|---|---|
| Duplicates | Not allowed | Not allowed | Not allowed |
| Ordering | No guarantee | Insertion order | Sorted |
| Basic operations | Expected O(1) | Expected O(1) | O(log n) |
| Null | One allowed | One allowed | Not with natural ordering |
| Internal approach | Hash-based | Hash-based + linked ordering | Tree-based |
| Main use | Unique data | Unique + insertion order | Unique + sorted order |

### Decision Example

Requirement:

"Store unique student IDs in the order they were registered."

Choose:

```java
LinkedHashSet<Integer>
```

Requirement:

"Store unique student IDs in ascending order."

Choose:

```java
TreeSet<Integer>
```

Requirement:

"Store unique student IDs with efficient expected membership checks, without needing an order."

Choose:

```java
HashSet<Integer>
```

---

# 🚦 PART F — QUEUE INTERFACE

# 🧸 21. What Is Queue?

Imagine a railway ticket counter.

Students are standing in a line.

```text
Aman → Rahul → Sneha → Priya
```

Aman came first.

So Aman gets served first.

This is called:

**FIFO — First In, First Out.**

### Definition

Queue is a collection designed for holding elements before processing, commonly following FIFO ordering.

### Visual Representation

```text
INSERTION →

[Aman] [Rahul] [Sneha] [Priya]

  ← REMOVAL
```

Aman is removed first.

Then Rahul.

Then Sneha.

Then Priya.

### Basic Syntax

```java
Queue<String> queue =
    new LinkedList<>();
```

Or:

```java
Queue<String> queue =
    new ArrayDeque<>();
```

---

# ⚙️ 22. Important Queue Methods

Queue methods are divided into two groups.

| Operation | Exception Version | Special-Value Version |
|---|---|---|
| Insert | add() | offer() |
| Remove head | remove() | poll() |
| Examine head | element() | peek() |

### add() vs offer()

```java
queue.add("Aman");
```

Attempts insertion and throws an exception if it cannot insert.

```java
queue.offer("Aman");
```

Attempts insertion and returns false if insertion fails.

### remove() vs poll()

```java
queue.remove();
```

Removes and returns the head.

Throws NoSuchElementException if empty.

```java
queue.poll();
```

Removes and returns the head.

Returns null if empty.

### element() vs peek()

```java
queue.element();
```

Examines the head.

Throws an exception if empty.

```java
queue.peek();
```

Examines the head.

Returns null if empty.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Queue<String> queue =
            new ArrayDeque<>();

        queue.offer("Aman");

        queue.offer("Rahul");

        queue.offer("Sneha");

        System.out.println(queue.peek());

        System.out.println(queue.poll());

        System.out.println(queue);

    }

}
```

Output:

```text
Aman

Aman

[Rahul, Sneha]
```

### Important

Queue implementations may have different ordering policies.

FIFO is common, but PriorityQueue uses priority ordering.

---

# 🧪 23. Queue Practical Lab — College Service Counter

### Problem

A college office needs to process student requests in arrival order.

### Requirements

1. Add student requests.
2. Process the first request.
3. Display the next request.
4. Check whether the queue is empty.
5. Display remaining requests.

### Program

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Queue<String> requests =
            new ArrayDeque<>();

        requests.offer("Aman - ID Card");

        requests.offer("Rahul - Fee Receipt");

        requests.offer("Sneha - Bonafide");

        System.out.println(
            "Next Request: " + requests.peek()
        );

        while (!requests.isEmpty()) {

            String request = requests.poll();

            System.out.println(
                "Processing: " + request
            );

        }

        System.out.println(
            "All requests completed!"
        );

    }

}
```

Output:

```text
Next Request: Aman - ID Card

Processing: Aman - ID Card

Processing: Rahul - Fee Receipt

Processing: Sneha - Bonafide

All requests completed!
```

### Real-World Applications

- Printer job processing.
- Customer service requests.
- Message processing.
- Task scheduling.
- Breadth-first search.
- Network packet handling.

---

# 🚀 PART G — PRIORITY QUEUE

# 🧸 24. What Is PriorityQueue?

Imagine a hospital emergency room.

A patient with a serious condition may need attention before someone with a minor condition.

The processing order is determined by priority rather than arrival time.

Java provides:

```java
PriorityQueue<E>
```

### Definition

PriorityQueue is a queue implementation that orders elements according to their natural ordering or a supplied Comparator.

### Important

By default, the head is the least element according to natural ordering.

It is commonly implemented using a binary heap.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        PriorityQueue<Integer> queue =
            new PriorityQueue<>();

        queue.offer(40);

        queue.offer(10);

        queue.offer(30);

        queue.offer(20);

        while (!queue.isEmpty()) {

            System.out.println(queue.poll());

        }

    }

}
```

Output:

```text
10
20
30
40
```

### Why?

The smallest value receives the highest removal priority by default.

---

# 🌳 25. Internal Working of PriorityQueue

PriorityQueue commonly uses a binary heap.

### What Is a Binary Heap?

A binary heap is a complete binary tree that follows a heap-order property.

In a min-heap:

Every parent is less than or equal to its children.

Example:

```text
          10
         /  \
       20    30
      /
    40
```

The smallest element is at the root.

### Array Representation

A binary heap is commonly stored in an array.

For a zero-based array:

For index `i`:

```text
Parent index = (i - 1) / 2

Left child = 2 * i + 1

Right child = 2 * i + 2
```

Integer division is used for the parent index.

### Example

Array:

```text
[10, 20, 30, 40]
```

Tree:

```text
          10
         /  \
       20    30
      /
    40
```

### Insertion

Suppose we insert 5.

Initially:

```text
          10
         /  \
       20    30
      /
    40
```

Insert 5 at the next available position:

```text
          10
         /  \
       20    30
      /  \
    40    5
```

Now heap order is violated because 5 is smaller than its parent.

The element moves upward.

This is called:

**Sift Up / Heapify Up.**

Final structure:

```text
           5
         /   \
       10     30
      /  \
    40   20
```

### Removal

When the root is removed:

1. Remove the root.
2. Move the last element to the root.
3. Restore heap ordering.

This process is called:

**Sift Down / Heapify Down.**

### Complexity

| Operation | Complexity |
|---|---|
| peek() | O(1) |
| offer() | O(log n) |
| poll() | O(log n) |
| contains() | O(n) |
| remove(Object) | O(n) |

### Important

Iterating over PriorityQueue does not guarantee sorted order.

Use repeated `poll()` operations to retrieve elements according to priority.

---

# 🔼 26. Max-Heap Using Comparator

By default:

```java
PriorityQueue<Integer> queue =
    new PriorityQueue<>();
```

Creates min-heap ordering.

What if we want the largest number first?

Use:

```java
Comparator.reverseOrder()
```

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        PriorityQueue<Integer> queue =
            new PriorityQueue<>(
                Comparator.reverseOrder()
            );

        queue.offer(10);

        queue.offer(30);

        queue.offer(20);

        while (!queue.isEmpty()) {

            System.out.println(queue.poll());

        }

    }

}
```

Output:

```text
30
20
10
```

### Practical Application

Priority-based job processing:

```text
Critical Task → Priority 1

High Task → Priority 2

Normal Task → Priority 3
```

The comparator determines the ordering.

Remember that a priority queue does not automatically guarantee FIFO for elements having equal priority.

---

# 🔄 PART H — DEQUE INTERFACE

# 🧸 27. What Is Deque?

Imagine a train.

Passengers can enter from the front or back.

Passengers can also leave from the front or back.

Java provides:

```java
Deque<E>
```

Deque means:

**Double-Ended Queue.**

### Definition

Deque is a linear collection supporting insertion and removal at both ends.

### Visual

```text
ADD FIRST → [A] [B] [C] ← ADD LAST

REMOVE FIRST ←     → REMOVE LAST
```

### Why Is Deque Useful?

- Queue operations.
- Stack operations.
- Sliding-window algorithms.
- Palindrome checking.
- BFS algorithms.
- Task processing.

---

# ⚙️ 28. Important Deque Methods

| First-End Method | Last-End Method |
|---|---|
| addFirst() | addLast() |
| offerFirst() | offerLast() |
| removeFirst() | removeLast() |
| pollFirst() | pollLast() |
| getFirst() | getLast() |
| peekFirst() | peekLast() |

### Stack-Style Methods

Deque also provides:

```java
push()
```

```java
pop()
```

```java
peek()
```

These operate at the front of the deque.

---

# 🧪 29. Deque Practical Program

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Deque<String> deque =
            new ArrayDeque<>();

        deque.addFirst("Aman");

        deque.addLast("Rahul");

        deque.addFirst("Sneha");

        deque.addLast("Priya");

        System.out.println(deque);

        System.out.println(
            deque.removeFirst()
        );

        System.out.println(
            deque.removeLast()
        );

        System.out.println(deque);

    }

}
```

Output:

```text
[Sneha, Aman, Rahul, Priya]

Sneha

Priya

[Aman, Rahul]
```

### Dry Run

Initial:

```text
[]
```

After:

```java
addFirst("Aman");
```

Result:

```text
[Aman]
```

After:

```java
addLast("Rahul");
```

Result:

```text
[Aman, Rahul]
```

After:

```java
addFirst("Sneha");
```

Result:

```text
[Sneha, Aman, Rahul]
```

After:

```java
addLast("Priya");
```

Result:

```text
[Sneha, Aman, Rahul, Priya]
```

---

# 📚 PART I — ARRAYDEQUE

# 🧸 30. What Is ArrayDeque?

ArrayDeque is a resizable-array implementation of Deque.

### Characteristics

- Supports insertion and removal at both ends.
- Efficient for typical deque operations.
- Does not permit null.
- Not synchronized by default.
- Can be used as a stack.
- Can be used as a queue.

### Syntax

```java
Deque<Integer> deque =
    new ArrayDeque<>();
```

### Internal Working

ArrayDeque is commonly implemented using a circular resizable array.

### What Is a Circular Array?

Imagine an array:

```text
Index:

0    1    2    3    4
```

When the end is reached, the next position can wrap around to the beginning if space is available.

Visual:

```text
       0
    4     1
    3     2
```

This circular arrangement allows efficient operations at both ends.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Deque<Integer> deque =
            new ArrayDeque<>();

        deque.offerFirst(20);

        deque.offerLast(30);

        deque.offerFirst(10);

        System.out.println(deque);

        System.out.println(deque.pollFirst());

        System.out.println(deque.pollLast());

        System.out.println(deque);

    }

}
```

Output:

```text
[10, 20, 30]

10

30

[20]
```

### Important

The exact internal representation and resizing strategy are implementation details.

The API guarantees deque behavior, not a specific physical layout.

---

# 🥞 31. Implementing Stack Using ArrayDeque

Remember Stack?

LIFO.

Last In, First Out.

Instead of the legacy Stack class, modern Java code generally prefers Deque.

### Program

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Deque<Integer> stack =
            new ArrayDeque<>();

        // PUSH
        stack.push(10);

        stack.push(20);

        stack.push(30);

        System.out.println(stack);

        // PEEK
        System.out.println(stack.peek());

        // POP
        System.out.println(stack.pop());

        System.out.println(stack);

    }

}
```

Output:

```text
[30, 20, 10]

30

30

[20, 10]
```

### Stack Operations

| Stack Operation | Deque Method |
|---|---|
| PUSH | push() |
| POP | pop() |
| PEEK | peek() |
| EMPTY | isEmpty() |

### Important

- `push()` inserts at the front.
- `pop()` removes from the front.
- `peek()` examines the front.
- `pop()` on an empty deque throws NoSuchElementException.
- `peek()` on an empty deque returns null.

---

# ⚖️ 32. Queue vs Deque vs Stack

| Feature | Queue | Deque | Stack |
|---|---|---|---|
| Basic behavior | Commonly FIFO | Both-end operations | LIFO |
| Insert | Tail | Both ends | Top |
| Remove | Head | Both ends | Top |
| Main interface/class | Queue | Deque | Legacy Stack class |
| Modern implementation | ArrayDeque | ArrayDeque | ArrayDeque |

### Visual Memory Trick

Queue:

```text
A → B → C

Remove A first.
```

Stack:

```text
    C
    B
    A

Remove C first.
```

Deque:

```text
← A [B] C →

Both ends available.
```

---

# ⏱️ PART J — TIME COMPLEXITY COMPARISON

# 🧠 33. Important Complexity Table

These are typical operation costs for the standard implementations discussed here.

| Implementation | Access/Search | Insert | Delete |
|---|---|---|---|
| ArrayList | Index O(1), search O(n) | End amortized O(1) | Middle O(n) |
| LinkedList | O(n) indexed access | Ends O(1) | Ends O(1) |
| Vector | Index O(1), search O(n) | End amortized O(1) | Middle O(n) |
| Stack | Search O(n) | Push O(1) | Pop O(1) |
| HashSet | Expected O(1) | Expected O(1) | Expected O(1) |
| LinkedHashSet | Expected O(1) | Expected O(1) | Expected O(1) |
| TreeSet | O(log n) | O(log n) | O(log n) |
| Queue using ArrayDeque | Head O(1) | Ends O(1) | Ends O(1) |
| PriorityQueue | Peek O(1), search O(n) | O(log n) | Poll O(log n) |

### Important Engineering Notes

1. ArrayList append is amortized O(1), not guaranteed O(1) for every individual append.
2. LinkedList insertion is O(1) when the insertion point is already known.
3. Finding a position in LinkedList may require O(n).
4. HashSet operations are expected O(1) under suitable hashing assumptions.
5. TreeSet operations are O(log n).
6. PriorityQueue is optimized for accessing/removing the highest-priority element, not arbitrary searching.

---

# 🧭 34. Choosing the Correct Collection

Imagine you are designing a real application.

Which collection should you choose?

| Requirement | Suitable Choice |
|---|---|
| Frequent indexed access | ArrayList |
| General-purpose ordered list | ArrayList |
| Frequent operations at both ends | ArrayDeque |
| Unique elements | HashSet |
| Unique + insertion order | LinkedHashSet |
| Unique + sorted order | TreeSet |
| FIFO processing | ArrayDeque |
| Priority-based processing | PriorityQueue |
| Stack operations | ArrayDeque |
| Legacy synchronized resizable list | Vector |
| Legacy Stack API | Stack |

### Engineering Thought Process

Before choosing a collection, ask:

1. Are duplicates allowed?
2. Does insertion order matter?
3. Is sorted order required?
4. Do I need indexed access?
5. Will I frequently insert at the beginning?
6. Will I frequently remove from both ends?
7. Do I need priority-based processing?
8. Is the collection shared between threads?
9. What is the expected number of elements?
10. What is the dominant operation?

This is how engineers make collection decisions.

---

# 🏢 PART K — HYPOTHETICAL INDUSTRY REALITY CHECK

# 🚀 35. Industry Scenario — College Registration Platform

Imagine a software company is developing a college registration platform.

The application has four requirements:

### Requirement 1 — Student Directory

Store students in registration order.

Students can have similar names.

Solution:

```java
List<Student> students =
    new ArrayList<>();
```

Why?

- Insertion order matters.
- Duplicates are allowed.
- Indexed access may be useful.

### Requirement 2 — Unique Student IDs

No duplicate IDs should exist.

Solution:

```java
Set<Integer> studentIds =
    new HashSet<>();
```

Why?

- Duplicate IDs are prohibited.
- Fast expected membership checks are required.

### Requirement 3 — Service Requests

Students submit requests.

The oldest request must be processed first.

Solution:

```java
Queue<String> requests =
    new ArrayDeque<>();
```

Why?

- FIFO processing is required.
- Efficient insertion and removal at the ends.

### Requirement 4 — Emergency Requests

Critical requests must be processed before normal requests.

Solution:

```java
PriorityQueue<Task> tasks =
    new PriorityQueue<>();
```

Why?

- Processing depends on priority rather than arrival order.

### Root Cause of a Bad Design

Suppose a developer uses ArrayList for every requirement.

The application might still work, but:

- Duplicate detection may require repeated linear searches.
- Queue processing may involve inefficient front removals.
- Priority processing may require repeated sorting.
- The design may become harder to maintain.

### Engineering Solution

Choose a collection according to the actual behavior required.

### Testing Strategy

Test:

1. Duplicate student ID rejection.
2. Registration order preservation.
3. FIFO request processing.
4. Priority-based task processing.
5. Empty queue behavior.
6. Invalid student data.
7. Large-volume insertion.
8. Correct handling of equal priorities.

### Trade-Offs

Each collection has different performance characteristics.

For example:

- HashSet gives expected fast membership checks.
- TreeSet provides sorted ordering but generally costs O(log n).
- ArrayDeque provides efficient end operations.
- PriorityQueue provides efficient priority access but does not guarantee sorted iteration.

### Career Connection

These structures are used in:

- Android applications.
- Backend APIs.
- Job scheduling.
- Operating-system task management concepts.
- Network processing.
- Search systems.
- Data processing pipelines.

---

# 🧰 PART L — PROFESSIONAL PRACTICES

# 🛠️ 36. Best Practices

### 1. Prefer Interfaces

Good:

```java
List<String> names =
    new ArrayList<>();
```

Less flexible:

```java
ArrayList<String> names =
    new ArrayList<>();
```

Programming to interfaces makes implementation changes easier.

### 2. Choose ArrayList as the Default List

Unless your workload requires something different, ArrayList is usually the best starting point.

### 3. Avoid Legacy Stack for New Code

Prefer:

```java
Deque<Integer> stack =
    new ArrayDeque<>();
```

### 4. Use Set for Uniqueness

Do not manually search a List every time you want to reject duplicates if a Set naturally expresses the requirement.

### 5. Use PriorityQueue for Priority Processing

Do not repeatedly sort an entire list when the application primarily needs access to the next highest-priority element.

### 6. Avoid Null in Deque

ArrayDeque does not permit null elements.

### 7. Respect Collection Contracts

Do not assume:

- HashSet preserves order.
- PriorityQueue iteration is sorted.
- LinkedList provides constant-time indexed access.
- ArrayList has a fixed capacity.
- Vector makes every multi-step operation atomic.

### 8. Use Generics

Prefer:

```java
Set<Integer> numbers =
    new HashSet<>();
```

Avoid raw collections:

```java
Set numbers =
    new HashSet();
```

### 9. Write Tests

Test normal cases, empty collections, duplicates, invalid indexes and large inputs.

### 10. Measure Before Optimizing

A theoretically faster structure is not automatically faster in every application.

Benchmark realistic workloads before making performance claims.

---

# 🎓 PART M — AKTU SEMESTER EXAM PREPARATION

# 📖 37. Important 2-Mark Questions

1. Define List.
2. What is ArrayList?
3. What is LinkedList?
4. Define Set.
5. What is HashSet?
6. What is LinkedHashSet?
7. What is TreeSet?
8. Define Queue.
9. What is FIFO?
10. Define Deque.
11. What is PriorityQueue?
12. What is Stack?
13. Define LIFO.
14. What is Vector?
15. What is hashing?
16. What is a hash collision?
17. What is a binary heap?
18. What is the difference between peek() and pop()?
19. What is the difference between add() and offer()?
20. What is the difference between HashSet and TreeSet?

# 📖 38. Important 5-Mark Questions

1. Explain the List interface with an example.
2. Explain ArrayList and its characteristics.
3. Explain the internal working of ArrayList.
4. Explain LinkedList with a suitable program.
5. Differentiate ArrayList and LinkedList.
6. Explain Vector.
7. Explain Stack and its operations.
8. Explain the Set interface.
9. Explain HashSet and hashing.
10. Explain LinkedHashSet.
11. Explain TreeSet and its methods.
12. Differentiate HashSet and TreeSet.
13. Explain Queue and its operations.
14. Explain PriorityQueue.
15. Explain Deque.
16. Explain ArrayDeque.
17. Implement Stack using Deque.
18. Compare Queue, Deque and Stack.

# 📖 39. Important 10-Mark Questions

1. Explain List and its implementation classes with examples.
2. Explain ArrayList internal working, resizing and complexity.
3. Explain LinkedList internal structure with a diagram.
4. Compare ArrayList, LinkedList and Vector.
5. Explain Set and its implementation classes.
6. Explain HashSet internal working, hashing and collision handling.
7. Compare HashSet, LinkedHashSet and TreeSet.
8. Explain TreeSet and NavigableSet operations.
9. Explain Queue interface and its implementations.
10. Explain PriorityQueue with heap representation.
11. Explain Deque and ArrayDeque with suitable programs.
12. Explain Stack implementation using ArrayDeque.
13. Compare List, Set, Queue and Deque.
14. Discuss the time complexity of different collection implementations.
15. Explain how to select an appropriate collection for an application.

### AKTU Answer-Writing Strategy

For ArrayList:

1. Definition.
2. Characteristics.
3. Internal structure.
4. Resizing.
5. Program.
6. Complexity.

For LinkedList:

1. Definition.
2. Node structure.
3. Diagram.
4. Operations.
5. Program.
6. Complexity.

For HashSet:

1. Definition.
2. Characteristics.
3. Hashing.
4. Collision.
5. equals() and hashCode().
6. Program.

For PriorityQueue:

1. Definition.
2. FIFO vs priority ordering.
3. Heap diagram.
4. Insertion.
5. Deletion.
6. Complexity.

---

# 🧪 PART N — INTERNSHIP ASSIGNMENTS

# 🟢 40. Beginner Assignment — Student Directory

Create a program using ArrayList.

Requirements:

1. Add 10 student names.
2. Display all students.
3. Search for a student.
4. Update a student's name.
5. Delete a student.
6. Display total students.
7. Handle invalid indexes.

**Skills tested:**

- List.
- ArrayList.
- add().
- get().
- set().
- remove().
- contains().

# 🟡 41. Intermediate Assignment — Unique Registration System

Create a registration system using HashSet and LinkedHashSet.

Requirements:

1. Accept student IDs.
2. Reject duplicate IDs.
3. Display registered IDs.
4. Preserve insertion order.
5. Compare HashSet and LinkedHashSet outputs.
6. Explain their complexity.

**Skills tested:**

- Set.
- HashSet.
- LinkedHashSet.
- Hashing.
- Equality.

# 🔴 42. Engineering Challenge — College Request Manager

Build a request-processing system.

Requirements:

1. Store student requests in a FIFO queue.
2. Process requests one by one.
3. Store emergency tasks in PriorityQueue.
4. Implement a stack for undo operations.
5. Use ArrayDeque for stack operations.
6. Handle empty structures.
7. Write test cases.
8. Explain the complexity of each operation.
9. Compare the performance trade-offs of your choices.

### Expected Architecture

```text
       College Request Manager
                  |
       ┌──────────┼──────────┐
       |          |          |
    Student     Normal    Emergency
    Directory   Requests   Requests
       |          |          |
    ArrayList  ArrayDeque  PriorityQueue
                  |
             Undo History
                  |
              ArrayDeque
```

---

# 🧠 43. Final Knowledge Check

Try answering without looking at the chapter.

### List

1. What is List?
2. Why are duplicates allowed in List?
3. Explain ArrayList.
4. What is capacity?
5. Differentiate size and capacity.
6. How does ArrayList grow?
7. Why is append amortized O(1)?
8. Explain LinkedList.
9. What is a doubly linked list?
10. Differentiate ArrayList and LinkedList.
11. What is Vector?
12. What is Stack?
13. Explain LIFO.

### Set

14. What is Set?
15. Why are duplicate elements rejected?
16. Explain HashSet.
17. What is hashing?
18. What is a collision?
19. Explain equals() and hashCode().
20. What is LinkedHashSet?
21. What is TreeSet?
22. Explain Red-Black Tree.
23. Differentiate HashSet, LinkedHashSet and TreeSet.

### Queue

24. What is Queue?
25. Explain FIFO.
26. Differentiate add() and offer().
27. Differentiate remove() and poll().
28. Explain PriorityQueue.
29. What is a binary heap?
30. What is a min-heap?
31. How does PriorityQueue insert elements?
32. How does PriorityQueue remove elements?

### Deque

33. What is Deque?
34. Explain ArrayDeque.
35. Differentiate Queue and Deque.
36. How can ArrayDeque implement a Stack?
37. Why is ArrayDeque generally preferred over legacy Stack?
38. What is a circular array?
39. Explain the time complexity of ArrayDeque operations.

### Engineering

40. Which collection is best for indexed access?
41. Which collection maintains unique insertion order?
42. Which collection maintains sorted unique elements?
43. Which collection is appropriate for FIFO processing?
44. Which collection is appropriate for priority processing?
45. Which collection should be used for stack behavior?

---

# 🏁 44. Internship Day 24 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| List | Understand ordered collection behavior |
| ArrayList | Understand resizable-array implementation |
| Capacity | Distinguish capacity from size |
| Resizing | Explain growth and amortized complexity |
| LinkedList | Understand doubly linked nodes |
| Vector | Understand legacy synchronized List |
| Stack | Implement LIFO behavior |
| Set | Understand uniqueness |
| HashSet | Understand hashing and membership |
| LinkedHashSet | Preserve insertion order |
| TreeSet | Maintain sorted elements |
| NavigableSet | Perform range and navigation operations |
| Queue | Implement FIFO processing |
| PriorityQueue | Understand priority ordering |
| Binary Heap | Understand insertion and deletion |
| Deque | Work with both ends |
| ArrayDeque | Implement queues and stacks |
| Complexity | Compare implementation costs |
| Engineering | Select suitable data structures |

---

# 🎉 Congratulations, Junior Java Developer!

You have now studied the four major collection families.

Let's lock the concepts into your brain. 🧠

### LIST — Ordered Data

```java
List<String> names =
    new ArrayList<>();
```

### SET — Unique Data

```java
Set<Integer> ids =
    new HashSet<>();
```

### QUEUE — FIFO

```java
Queue<String> queue =
    new ArrayDeque<>();
```

### PRIORITY QUEUE — Priority-Based Processing

```java
PriorityQueue<Integer> pq =
    new PriorityQueue<>();
```

### DEQUE — Both Ends

```java
Deque<Integer> deque =
    new ArrayDeque<>();
```

### STACK — LIFO Using Deque

```java
Deque<Integer> stack =
    new ArrayDeque<>();

stack.push(10);

stack.push(20);

stack.pop();
```

---

# 💡 Senior Engineer's Final Advice

A beginner says:

"I need to store some data."

A programmer says:

"I will use ArrayList."

An engineer asks:

- Do I need duplicates?
- Does ordering matter?
- Is sorted ordering required?
- Do I need indexed access?
- Is insertion frequent?
- Is deletion frequent?
- Do I need FIFO?
- Do I need priority-based processing?
- What is the expected workload?
- What are the memory and performance trade-offs?

**A data structure is not just a container. It is a performance and design decision.**

That mindset will help you become a better Java developer and eventually a better systems engineer. 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 25 — Map, HashMap, TreeMap, Iterators & Comparators

Next, we will explore:

1. Map interface in depth.
2. HashMap internal working.
3. Hashing and bucket indexing.
4. Collision handling.
5. equals() and hashCode() contracts.
6. LinkedHashMap.
7. TreeMap and Red-Black Trees.
8. Map traversal.
9. EntrySet, KeySet and Values.
10. Iterator and Map modification.
11. Comparable and Comparator in depth.
12. Sorting custom objects.
13. ConcurrentHashMap introduction.
14. LRU cache introduction.
15. Practical backend repository.
16. AKTU and interview preparation.

**Next mission: Build a proper key-value storage engine using Java Maps!** 😂🗺️
