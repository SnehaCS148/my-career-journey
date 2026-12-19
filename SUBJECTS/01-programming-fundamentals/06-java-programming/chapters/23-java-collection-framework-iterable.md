
# Chapter 23 — Java Collections Framework & Iterable

### ☕ Java Programming Internship — Day 23

**Role:** Junior Java Developer Intern  
**Department:** Java Backend Engineering & Data Structures  
**Level:** Beginner → Intermediate → Engineering Challenge  
**Mission:** Understand Java's collection architecture and learn to select the right data structure for real-world applications.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

### Part A — Collections Fundamentals 📦

1. What is a Collection?
2. What is the Java Collections Framework?
3. Why do we need collections?
4. Collection vs Collections.
5. Collection Framework hierarchy.
6. Iterable interface.
7. Collection interface.
8. Generics in collections.
9. Array vs Collection.
10. Collection operations.

### Part B — Iteration & Traversal 🔄

11. for loop.
12. Enhanced for loop.
13. Iterator interface.
14. ListIterator interface.
15. Iterator vs ListIterator.
16. Fail-fast iterators.
17. Safe removal during iteration.

### Part C — Collection Types 🧺

18. List interface.
19. Set interface.
20. Queue interface.
21. Deque interface.
22. Map interface.
23. Collection vs Map.

### Part D — Implementation & Engineering 🚀

24. ArrayList.
25. LinkedList.
26. HashSet.
27. LinkedHashSet.
28. TreeSet.
29. PriorityQueue.
30. ArrayDeque.
31. HashMap.
32. LinkedHashMap.
33. TreeMap.
34. Comparable and Comparator introduction.
35. Time complexity.
36. Choosing the right collection.
37. Common mistakes and best practices.

### Internship Mission

Build a Student Management System using Java Collections.

The application will store students, search by roll number, prevent duplicate records, sort students and manage student data efficiently.

---

# 📦 PART A — COLLECTIONS FUNDAMENTALS

# 🧸 2. What Is a Collection?

Imagine tumhare paas 5 students hain:

```text
Aman
Rahul
Sneha
Priya
Rohit
```

You want to store them together.

One way is using an array:

```java
String[] students = {
    "Aman",
    "Rahul",
    "Sneha",
    "Priya",
    "Rohit"
};
```

But imagine students keep joining and leaving.

You may need to create a new array, copy elements and manage its size manually.

That becomes inconvenient.

Java provides collections.

### Definition

A collection is an object that represents a group of elements and provides operations to store, access, search, add or remove those elements.

Example:

```java
import java.util.ArrayList;

public class Main {

    public static void main(String[] args) {

        ArrayList<String> students =
            new ArrayList<>();

        students.add("Aman");

        students.add("Rahul");

        students.add("Sneha");

        System.out.println(students);

    }

}
```

Output:

```text
[Aman, Rahul, Sneha]
```

Look!

We did not manually decide the array size.

We simply added elements.

**Collections make data management easier.** 🎉

---

# 🧠 3. What Is the Java Collections Framework?

### Definition

The Java Collections Framework is a unified architecture of interfaces, implementations and algorithms used to represent and manipulate groups of objects.

Simple language:

Java Collections Framework is a toolbox containing ready-made data structures and operations for managing data.

### Imagine a Toolbox 🧰

```text
       JAVA COLLECTIONS FRAMEWORK
                   |
       ┌───────────┼───────────┐
       |           |           |
      List        Set        Queue
       |           |           |
   ArrayList    HashSet    PriorityQueue
   LinkedList   TreeSet    ArrayDeque
```

And there is another important interface:

```text
Map
```

It stores data in key-value pairs.

Example:

```text
101 → Aman
102 → Rahul
103 → Sneha
```

### Three Important Components

The Collections Framework consists of:

**1. Interfaces**

Define contracts and expected operations.

Examples:

- List
- Set
- Queue
- Deque
- Map

**2. Implementations**

Provide concrete data structures.

Examples:

- ArrayList
- LinkedList
- HashSet
- TreeSet
- HashMap
- TreeMap

**3. Algorithms**

Provide reusable operations.

Examples:

- Sorting.
- Searching.
- Reversing.
- Shuffling.
- Finding minimum and maximum.

---

# 🧸 4. Why Do We Need Collections?

Let's understand using a practical example.

Suppose you are developing a college management application.

You need to manage:

- Students.
- Teachers.
- Courses.
- Attendance.
- Marks.
- Departments.

Without collections, you may end up writing a lot of manual array-management code.

Collections provide useful features.

| Feature | Explanation |
|---|---|
| Dynamic Size | Grow or shrink as elements are added or removed |
| Reusability | Ready-made implementations |
| Searching | Find elements |
| Sorting | Arrange elements |
| Insertion | Add elements |
| Deletion | Remove elements |
| Traversal | Visit elements |
| Type Safety | Generics restrict element types |
| Data Organization | Different structures for different needs |

### Real-World Example

An online shopping application may use:

```text
ArrayList → Product listing

HashSet → Unique product categories

HashMap → Product ID to Product

PriorityQueue → Priority-based task processing

ArrayDeque → Efficient double-ended operations
```

Choosing the correct collection is an important engineering decision.

---

# ⚖️ 5. Collection vs Collections

This is a common AKTU examination question.

Students often confuse these two names.

Don't worry! 😂

### Collection

`Collection` is an interface in:

```java
java.util
```

It represents a group of elements.

Example:

```java
Collection<String> names;
```

### Collections

`Collections` is a utility class.

It provides static methods for working with collections.

Example:

```java
Collections.sort(list);
```

### Difference

| Collection | Collections |
|---|---|
| Interface | Utility class |
| Represents a group of elements | Provides utility operations |
| Part of collection hierarchy | Contains static methods |
| Implemented by classes | Used to manipulate collections |
| Example: `Collection<String>` | Example: `Collections.sort(list)` |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<Integer> numbers =
            new ArrayList<>();

        numbers.add(30);

        numbers.add(10);

        numbers.add(20);

        Collections.sort(numbers);

        System.out.println(numbers);

    }

}
```

Output:

```text
[10, 20, 30]
```

Here:

- `Collection` is an interface.
- `Collections` is a utility class.
- `List` is an interface.
- `ArrayList` is an implementation.

---

# 🏗️ 6. Java Collections Framework Hierarchy

Now let's understand the architecture.

This is extremely important for interviews and AKTU exams.

### Simplified Hierarchy

```text
                  Iterable<E>
                      |
                      ▼
                 Collection<E>
                      |
          ┌───────────┼───────────┐
          |           |           |
         List        Set        Queue
          |           |           |
      ArrayList    HashSet    PriorityQueue
      LinkedList   TreeSet    ArrayDeque
          |
      Vector
          |
       Stack
```

Additional relationships:

```text
Set
 |
 ├── HashSet
 ├── LinkedHashSet
 └── SortedSet
       |
    NavigableSet
       |
     TreeSet
```

```text
Queue
 |
 ├── PriorityQueue
 └── Deque
       |
       ├── ArrayDeque
       └── LinkedList
```

### Important: Map Is Separate

```text
                  Map<K, V>
                      |
          ┌───────────┼───────────┐
          |           |           |
       HashMap    LinkedHashMap  SortedMap
                                  |
                              NavigableMap
                                  |
                               TreeMap
```

### Important Technical Point

`Map` is part of the Java Collections Framework, but it does not extend the `Collection` interface.

Why?

Because a Map stores key-value mappings rather than individual elements.

### Exam Tip 🎓

Remember:

```text
Iterable
   ↓
Collection
   ↓
List / Set / Queue
```

But:

```text
Map
```

is a separate hierarchy.

---

# 🔄 PART B — ITERABLE & ITERATION

# 🧸 7. What Is Iterable?

Imagine tumhare paas students ki list hai.

You want to visit every student one by one.

How?

You need a mechanism to traverse the elements.

Java provides:

```java
Iterable<E>
```

### Definition

Iterable is an interface that represents an object capable of providing an iterator over its elements.

It belongs to:

```java
java.lang
```

### Basic Structure

```java
public interface Iterable<T> {

    Iterator<T> iterator();

}
```

This is a simplified view of the interface.

### Why Is Iterable Important?

Because it allows objects to work with the enhanced for loop.

Example:

```java
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        for (String name : names) {

            System.out.println(name);

        }

    }

}
```

Output:

```text
Aman
Rahul
Sneha
```

Why does this work?

Because collection types such as List implement Iterable through the Collection hierarchy.

---

# 🔁 8. What Is Iteration?

### Definition

Iteration is the process of accessing elements one by one from a collection or data structure.

Imagine:

```text
[Aman, Rahul, Sneha]
```

Iteration:

```text
First → Aman

Second → Rahul

Third → Sneha
```

We can iterate using different techniques.

---

# 🔢 9. Method 1 — Traditional for Loop

Example:

```java
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        for (int i = 0; i < names.size(); i++) {

            System.out.println(names.get(i));

        }

    }

}
```

Output:

```text
Aman
Rahul
Sneha
```

### Explanation

```java
names.size()
```

Returns the number of elements.

```java
names.get(i)
```

Returns the element at index i.

### When Is It Useful?

- When you need the index.
- When you need indexed access.
- When you want to process elements based on positions.

### Important

This approach is suitable for ArrayList.

Repeated indexed access in a LinkedList can be inefficient because retrieving an element by index requires traversal.

---

# 🔁 10. Method 2 — Enhanced for Loop

Also called:

- For-each loop.
- Enhanced for loop.

### Syntax

```java
for (DataType variable : collection) {

    // Process element

}
```

### Example

```java
import java.util.List;

public class Main {

    public static void main(String[] args) {

        List<Integer> numbers =
            List.of(10, 20, 30, 40);

        for (Integer number : numbers) {

            System.out.println(number);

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

### Advantages

- Simple syntax.
- Easy to read.
- No manual index management.
- Useful for traversing collections.

### Limitation

You do not directly receive the current index.

Also, structurally modifying most collections during enhanced for iteration can cause ConcurrentModificationException.

---

# 🧭 11. Method 3 — Iterator Interface

Now let's understand a very important interface.

```java
Iterator<E>
```

### Definition

Iterator is an interface that provides a standard way to traverse elements of a collection.

Its important methods include:

| Method | Purpose |
|---|---|
| hasNext() | Checks whether another element exists |
| next() | Returns the next element |
| remove() | Removes the last returned element, if supported |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        Iterator<String> iterator =
            names.iterator();

        while (iterator.hasNext()) {

            String name = iterator.next();

            System.out.println(name);

        }

    }

}
```

Output:

```text
Aman
Rahul
Sneha
```

### Dry Run

Initially:

```text
[Aman, Rahul, Sneha]
```

Iterator position:

```text
Before first element
```

First call:

```java
iterator.next();
```

Returns:

```text
Aman
```

Second call:

```java
iterator.next();
```

Returns:

```text
Rahul
```

Third call:

```java
iterator.next();
```

Returns:

```text
Sneha
```

Now:

```java
iterator.hasNext()
```

returns false.

Loop stops.

### Important

Calling `next()` when no elements remain throws:

```text
NoSuchElementException
```

Always check `hasNext()` when traversing manually.

---

# 🗑️ 12. Removing Elements Using Iterator

Imagine tumhe list se Rahul ko remove karna hai.

You might try:

```java
for (String name : names) {

    if (name.equals("Rahul")) {

        names.remove(name);

    }

}
```

This can cause:

```text
ConcurrentModificationException
```

Why?

Because the collection is being structurally modified outside the iterator while iteration is in progress.

### Correct Approach

Use Iterator's remove() method.

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        Iterator<String> iterator =
            names.iterator();

        while (iterator.hasNext()) {

            String name = iterator.next();

            if (name.equals("Rahul")) {

                iterator.remove();

            }

        }

        System.out.println(names);

    }

}
```

Output:

```text
[Aman, Sneha]
```

### Important

Iterator.remove():

- Removes the last element returned by next().
- Can be unsupported by some iterators.
- Must not be called repeatedly without another valid next() call.

---

# ↔️ 13. ListIterator Interface

Iterator allows forward traversal.

But what if we want to move backward too?

Java provides:

```java
ListIterator<E>
```

### Definition

ListIterator is an iterator specifically designed for List implementations, supporting bidirectional traversal and certain modification operations.

### Important Methods

| Method | Purpose |
|---|---|
| hasNext() | Checks for next element |
| next() | Returns next element |
| hasPrevious() | Checks for previous element |
| previous() | Returns previous element |
| nextIndex() | Returns next element index |
| previousIndex() | Returns previous element index |
| add() | Inserts an element |
| set() | Replaces last returned element |
| remove() | Removes last returned element |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        ListIterator<String> iterator =
            names.listIterator();

        System.out.println("Forward:");

        while (iterator.hasNext()) {

            System.out.println(iterator.next());

        }

        System.out.println("Backward:");

        while (iterator.hasPrevious()) {

            System.out.println(iterator.previous());

        }

    }

}
```

Output:

```text
Forward:
Aman
Rahul
Sneha

Backward:
Sneha
Rahul
Aman
```

### Important

ListIterator is available for List implementations.

You cannot directly obtain a ListIterator from a HashSet.

---

# ⚖️ 14. Iterator vs ListIterator

| Iterator | ListIterator |
|---|---|
| Works with collections that provide Iterator | Works with List |
| Forward traversal | Forward and backward traversal |
| hasNext() | hasNext() and hasPrevious() |
| next() | next() and previous() |
| remove() | remove(), add(), set() |
| Does not provide element indexes | Provides nextIndex() and previousIndex() |

### Exam Tip

If the question asks:

"Which iterator supports bidirectional traversal?"

Answer:

**ListIterator.**

---

# 🚨 15. Fail-Fast Iterators

Imagine tumhare paas ek shopping list hai.

You are reading the list.

Suddenly, someone changes the list behind your back.

Your current traversal may become inconsistent.

Java collections often use fail-fast iterators.

### Definition

A fail-fast iterator attempts to detect structural modifications to a collection made outside the iterator during iteration and may throw ConcurrentModificationException.

Example:

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        for (String name : names) {

            if (name.equals("Rahul")) {

                names.add("Priya");

            }

        }

    }

}
```

This will typically result in:

```text
ConcurrentModificationException
```

### Important

Fail-fast behavior is best-effort.

It is not a synchronization mechanism and must not be relied upon for correctness.

### Safe Alternatives

1. Use Iterator.remove().
2. Use a separate collection to store changes.
3. Use suitable concurrent collections.
4. Use `removeIf()` where appropriate.

Example:

```java
names.removeIf(name -> name.equals("Rahul"));
```

---

# 📦 PART C — COLLECTION INTERFACES

# 🧸 16. Collection Interface

Now we understand the parent interface of the major collection types.

```java
Collection<E>
```

### Definition

Collection is the root interface of the Java Collections Framework's main collection hierarchy.

It defines common operations for groups of elements.

### Important Methods

| Method | Purpose |
|---|---|
| add() | Adds an element |
| addAll() | Adds multiple elements |
| remove() | Removes an element |
| removeAll() | Removes matching elements |
| retainAll() | Retains common elements |
| clear() | Removes all elements |
| contains() | Checks whether an element exists |
| containsAll() | Checks whether all specified elements exist |
| size() | Returns element count |
| isEmpty() | Checks whether collection is empty |
| iterator() | Returns an iterator |
| toArray() | Converts collection to an array |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Collection<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        System.out.println(names.size());

        System.out.println(
            names.contains("Aman")
        );

        names.remove("Rahul");

        System.out.println(names);

    }

}
```

Output:

```text
3
true
[Aman, Sneha]
```

---

# 📋 17. What Is List?

Imagine tumhare classroom ki attendance list.

Order matters.

Each student has a position.

Duplicates may also exist.

Java provides:

```java
List<E>
```

### Definition

List is an ordered collection that supports positional access and generally permits duplicate elements.

### Characteristics

1. Maintains element order.
2. Allows duplicate elements.
3. Supports index-based access.
4. Supports insertion at positions.
5. Allows null in many implementations.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<String> students =
            new ArrayList<>();

        students.add("Aman");

        students.add("Rahul");

        students.add("Aman");

        System.out.println(students);

    }

}
```

Output:

```text
[Aman, Rahul, Aman]
```

Duplicate Aman is allowed.

### Important List Methods

| Method | Purpose |
|---|---|
| add(index, element) | Insert at position |
| get(index) | Retrieve element |
| set(index, element) | Replace element |
| remove(index) | Remove by index |
| indexOf(element) | First occurrence |
| lastIndexOf(element) | Last occurrence |
| subList(from, to) | View a portion of the list |

---

# 🧺 18. What Is Set?

Imagine your classroom has unique student roll numbers.

You cannot have the same roll number assigned to two different students.

Java provides:

```java
Set<E>
```

### Definition

Set is a collection that does not permit duplicate elements according to its equality rules.

### Characteristics

- No duplicate elements.
- Usually no positional indexing.
- Ordering depends on the implementation.
- Some implementations allow null; others do not.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Set<Integer> numbers =
            new HashSet<>();

        numbers.add(10);

        numbers.add(20);

        numbers.add(10);

        numbers.add(30);

        System.out.println(numbers);

    }

}
```

Possible output:

```text
[20, 10, 30]
```

The exact iteration order is not guaranteed by HashSet.

Only one occurrence of 10 remains.

### Why?

Because Set prevents duplicates.

---

# 🚦 19. What Is Queue?

Imagine a ticket counter.

Students stand in a line.

The person who comes first is generally served first.

Java provides:

```java
Queue<E>
```

### Definition

Queue is a collection designed for holding elements before processing, commonly following FIFO ordering.

FIFO means:

**First In, First Out.**

### Visual

```text
INSERT →

[A] [B] [C]

← REMOVE
```

A is removed first.

### Important Queue Methods

| Method | Throws Exception Version | Special-Value Version |
|---|---|---|
| Insert | add() | offer() |
| Remove head | remove() | poll() |
| Examine head | element() | peek() |

### Difference Between add() and offer()

- `add()` may throw an exception if insertion fails.
- `offer()` returns false if insertion fails.

### Difference Between remove() and poll()

- `remove()` throws an exception if queue is empty.
- `poll()` returns null if queue is empty.

### Difference Between element() and peek()

- `element()` throws an exception if empty.
- `peek()` returns null if empty.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Queue<String> queue =
            new LinkedList<>();

        queue.offer("Aman");

        queue.offer("Rahul");

        queue.offer("Sneha");

        System.out.println(queue);

        System.out.println(queue.poll());

        System.out.println(queue);

    }

}
```

Output:

```text
[Aman, Rahul, Sneha]

Aman

[Rahul, Sneha]
```

---

# 🔄 20. What Is Deque?

Imagine a line where students can enter and leave from both ends.

Java provides:

```java
Deque<E>
```

Deque means:

**Double-Ended Queue.**

### Definition

Deque is a linear collection that supports insertion and removal at both ends.

### Visual

```text
ADD FIRST → [A] [B] [C] ← ADD LAST

REMOVE FIRST ←       → REMOVE LAST
```

### Important Methods

| Method | Purpose |
|---|---|
| addFirst() | Insert at beginning |
| addLast() | Insert at end |
| removeFirst() | Remove first |
| removeLast() | Remove last |
| peekFirst() | Examine first |
| peekLast() | Examine last |
| offerFirst() | Attempt insertion at beginning |
| offerLast() | Attempt insertion at end |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Deque<String> deque =
            new ArrayDeque<>();

        deque.addFirst("Aman");

        deque.addLast("Rahul");

        deque.addFirst("Sneha");

        System.out.println(deque);

    }

}
```

Output:

```text
[Sneha, Aman, Rahul]
```

### Why Is Deque Useful?

- Queue implementation.
- Stack implementation.
- Double-ended task scheduling.
- Sliding-window algorithms.
- BFS and other algorithms.

---

# 🗺️ 21. What Is Map?

Now imagine a college database.

Each student has:

- Roll number.
- Student name.

You want to find a student using the roll number.

A simple list may require searching.

A Map stores key-value pairs.

### Definition

Map is an interface that represents mappings between unique keys and values.

Example:

```text
101 → Aman
102 → Rahul
103 → Sneha
```

### Characteristics

1. Keys are unique.
2. Values may be duplicated.
3. Each key maps to at most one value.
4. Adding an existing key replaces its previous mapping.
5. Map is not a subtype of Collection.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Map<Integer, String> students =
            new HashMap<>();

        students.put(101, "Aman");

        students.put(102, "Rahul");

        students.put(103, "Sneha");

        System.out.println(
            students.get(101)
        );

    }

}
```

Output:

```text
Aman
```

### Important Map Methods

| Method | Purpose |
|---|---|
| put() | Insert or update mapping |
| get() | Retrieve value |
| remove() | Remove mapping |
| containsKey() | Check key |
| containsValue() | Check value |
| keySet() | Get key set |
| values() | Get values |
| entrySet() | Get key-value entries |
| getOrDefault() | Return default if key absent |
| putIfAbsent() | Insert only if key is absent |

### Example — Duplicate Key

```java
Map<Integer, String> students =
    new HashMap<>();

students.put(101, "Aman");

students.put(101, "Rahul");

System.out.println(students);
```

Output:

```text
{101=Rahul}
```

The old mapping was replaced.

The key remains unique.

---

# ⚖️ 22. Collection vs Map

| Collection | Map |
|---|---|
| Stores individual elements | Stores key-value mappings |
| Main hierarchy includes List, Set and Queue | Separate hierarchy |
| Duplicates depend on implementation | Keys are unique |
| Uses add() | Uses put() |
| Uses iterator() | Uses keySet(), values(), entrySet() |
| Example: ArrayList | Example: HashMap |

### Important

Map is not a Collection.

However, a Map provides collection views:

- Key set.
- Values collection.
- Entry set.

---

# 🧬 PART D — COLLECTION IMPLEMENTATIONS

# 📚 23. ArrayList

Imagine a bookshelf with adjustable space.

You add books, remove books and access books using their positions.

Java provides:

```java
ArrayList<E>
```

### Definition

ArrayList is a resizable-array implementation of the List interface.

### Characteristics

- Maintains insertion order.
- Allows duplicates.
- Allows null.
- Supports fast indexed access.
- Insertion at the end is amortized O(1).
- Insertion/removal in the middle generally requires shifting elements.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        ArrayList<String> names =
            new ArrayList<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        System.out.println(names);

        System.out.println(names.get(1));

    }

}
```

Output:

```text
[Aman, Rahul, Sneha]

Rahul
```

### Internal Working

Conceptually, ArrayList uses an internal array.

When capacity is insufficient, it allocates a larger array and transfers existing elements.

The exact growth policy is an implementation detail and should not be assumed as a fixed API guarantee.

### Time Complexity

| Operation | Typical Complexity |
|---|---|
| get(index) | O(1) |
| set(index) | O(1) |
| Add at end | Amortized O(1) |
| Add at beginning | O(n) |
| Remove at beginning | O(n) |
| Search by value | O(n) |
| Traversal | O(n) |

### When Should You Use ArrayList?

Use it when:

- You need frequent indexed access.
- You mostly append elements.
- You need ordered data.
- You want a general-purpose List.

### Example — Student Names

```java
List<String> students =
    new ArrayList<>();

students.add("Aman");

students.add("Rahul");
```

---

# 🔗 24. LinkedList

Imagine a treasure hunt.

Each clue tells you where the next clue is located.

This resembles a linked list.

Java provides:

```java
LinkedList<E>
```

### Definition

LinkedList is a doubly linked list implementation of the List and Deque interfaces.

### Internal Structure

Each node conceptually contains:

```text
Previous Reference

Element

Next Reference
```

Visual:

```text
NULL ← [A] ⇄ [B] ⇄ [C] → NULL
```

### Characteristics

- Maintains insertion order.
- Allows duplicates.
- Allows null.
- Supports List operations.
- Supports Deque operations.
- Indexed access requires traversal.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        LinkedList<String> names =
            new LinkedList<>();

        names.add("Aman");

        names.add("Rahul");

        names.addFirst("Sneha");

        names.addLast("Priya");

        System.out.println(names);

    }

}
```

Output:

```text
[Sneha, Aman, Rahul, Priya]
```

### Time Complexity

| Operation | Typical Complexity |
|---|---|
| Add/remove at ends | O(1) |
| get(index) | O(n) |
| Search by value | O(n) |
| Traversal | O(n) |
| Insert/remove at known node | O(1) |

Important nuance:

Finding the node at a particular index still requires traversal.

### ArrayList vs LinkedList

| ArrayList | LinkedList |
|---|---|
| Resizable array | Doubly linked list |
| Fast indexed access | Slow indexed access |
| Appending is amortized O(1) | End insertion/removal O(1) |
| Middle insertion requires shifting | Insertion at an already located node is O(1) |
| Generally lower per-element memory overhead | More memory per node |
| Often a good default List choice | Useful for certain deque/list workloads |

### Senior Engineer Tip

Do not assume LinkedList is automatically faster for insertions.

If you must first search for the insertion position, that search can cost O(n).

For many everyday workloads, ArrayList performs better in practice because of memory locality and lower overhead.

---

# 🚫 25. HashSet

Imagine a classroom where each roll number must be unique.

If someone tries to register roll number 101 twice, the second entry should not create a duplicate.

Java provides:

```java
HashSet<E>
```

### Definition

HashSet is a hash-table-based implementation of the Set interface.

### Characteristics

- No duplicate elements.
- Does not guarantee iteration order.
- Allows one null element.
- Provides expected constant-time basic operations under suitable hash distribution.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        HashSet<Integer> numbers =
            new HashSet<>();

        numbers.add(10);

        numbers.add(20);

        numbers.add(10);

        numbers.add(30);

        System.out.println(numbers);

    }

}
```

Possible output:

```text
[20, 10, 30]
```

Order is not guaranteed.

### How Does HashSet Work?

HashSet internally uses a HashMap-based mechanism.

It uses hashing to determine where elements should be stored.

### What Is Hashing?

Hashing is the process of converting an object into an integer hash code using:

```java
hashCode()
```

The hash code helps determine where the object should be placed in the hash table.

### What Is a Collision?

A collision occurs when different objects produce the same hash code or map to the same hash-table bucket.

Java's hash-based collections handle collisions using internal bucket structures.

Modern HashMap implementations can use linked nodes and tree-based bins under suitable conditions.

These are implementation details, not guarantees of every Map implementation.

### Important

For HashSet to behave correctly, equals() and hashCode() must obey their contracts.

We will understand this in detail in Chapter 25.

---

# 🔗 26. LinkedHashSet

Imagine a unique registration list where duplicates are not allowed, but insertion order should be remembered.

Use:

```java
LinkedHashSet<E>
```

### Definition

LinkedHashSet is a Set implementation that maintains predictable insertion order.

### Characteristics

- No duplicates.
- Maintains insertion order.
- Allows null.
- Hash-based lookup.
- Slightly more memory overhead than HashSet.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Set<String> names =
            new LinkedHashSet<>();

        names.add("Aman");

        names.add("Rahul");

        names.add("Sneha");

        names.add("Aman");

        System.out.println(names);

    }

}
```

Output:

```text
[Aman, Rahul, Sneha]
```

Duplicate Aman is ignored.

Insertion order is preserved.

---

# 🌳 27. TreeSet

Imagine students are stored in sorted order.

Whenever a new student name is added, the structure maintains sorted ordering according to its ordering rules.

Java provides:

```java
TreeSet<E>
```

### Definition

TreeSet is a NavigableSet implementation backed by a tree-based structure, typically a Red-Black Tree.

### Characteristics

- No duplicates.
- Maintains sorted order.
- Supports navigation operations.
- Generally O(log n) for basic operations.
- Natural ordering or supplied Comparator.
- Does not allow null with natural ordering.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        TreeSet<Integer> numbers =
            new TreeSet<>();

        numbers.add(50);

        numbers.add(10);

        numbers.add(30);

        numbers.add(20);

        System.out.println(numbers);

    }

}
```

Output:

```text
[10, 20, 30, 50]
```

### Useful Methods

| Method | Purpose |
|---|---|
| first() | Smallest element |
| last() | Largest element |
| higher() | Least element strictly greater |
| lower() | Greatest element strictly smaller |
| ceiling() | Least element greater than or equal |
| floor() | Greatest element less than or equal |
| pollFirst() | Retrieve and remove first |
| pollLast() | Retrieve and remove last |

### Example

```java
TreeSet<Integer> numbers =
    new TreeSet<>();

numbers.add(10);

numbers.add(20);

numbers.add(30);

System.out.println(numbers.first());

System.out.println(numbers.last());

System.out.println(numbers.higher(20));
```

Output:

```text
10
30
30
```

### HashSet vs LinkedHashSet vs TreeSet

| Feature | HashSet | LinkedHashSet | TreeSet |
|---|---|---|---|
| Duplicates | No | No | No |
| Ordering | No guarantee | Insertion order | Sorted order |
| Basic operation | Expected O(1) | Expected O(1) | O(log n) |
| Null | One allowed | One allowed | Not with natural ordering |
| Structure | Hash-based | Hash-based + linked ordering | Tree-based |

---

# 🚦 28. PriorityQueue

Imagine a hospital emergency department.

Patients are not necessarily treated in the order they arrive.

Higher-priority cases may be processed first.

Java provides:

```java
PriorityQueue<E>
```

### Definition

PriorityQueue is a queue implementation that orders elements according to their natural ordering or a supplied Comparator.

### Important

The head is the least element according to the queue's ordering.

It is not necessarily FIFO.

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

### Internal Working

PriorityQueue is commonly implemented using a binary heap.

By default, it behaves like a min-heap.

### Important Operations

| Operation | Typical Complexity |
|---|---|
| offer() | O(log n) |
| poll() | O(log n) |
| peek() | O(1) |
| contains() | O(n) |

### Max-Heap Example

```java
PriorityQueue<Integer> queue =
    new PriorityQueue<>(
        Comparator.reverseOrder()
    );

queue.offer(10);

queue.offer(30);

queue.offer(20);

System.out.println(queue.poll());
```

Output:

```text
30
```

### Important

Iterating directly over a PriorityQueue does not guarantee sorted order.

Use repeated poll() operations when you need elements in priority order.

---

# 🔄 29. ArrayDeque

ArrayDeque is a resizable-array implementation of the Deque interface.

### Characteristics

- Supports insertion and removal at both ends.
- Generally efficient for deque operations.
- Does not permit null.
- Can be used as a queue.
- Can be used as a stack.
- Not thread-safe by default.

### Example — Queue

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Deque<Integer> deque =
            new ArrayDeque<>();

        deque.offerLast(10);

        deque.offerLast(20);

        deque.offerLast(30);

        System.out.println(deque.pollFirst());

    }

}
```

Output:

```text
10
```

### Example — Stack

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Deque<Integer> stack =
            new ArrayDeque<>();

        stack.push(10);

        stack.push(20);

        stack.push(30);

        System.out.println(stack.pop());

    }

}
```

Output:

```text
30
```

### Why Use ArrayDeque Instead of Stack?

The legacy Stack class extends Vector and is generally not preferred for new stack implementations.

For stack behavior, ArrayDeque is usually a better choice.

---

# 🗺️ 30. HashMap

Now let's explore one of the most important Java classes.

```java
HashMap<K, V>
```

Imagine a student database:

```text
101 → Aman
102 → Rahul
103 → Sneha
```

You want to retrieve a student using their roll number.

HashMap is designed for key-value storage.

### Definition

HashMap is a hash-table-based implementation of the Map interface.

### Characteristics

- Stores key-value pairs.
- Keys are unique.
- Values can be duplicated.
- Allows one null key.
- Allows multiple null values.
- Does not guarantee iteration order.
- Provides expected constant-time basic operations under suitable hash distribution.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        HashMap<Integer, String> students =
            new HashMap<>();

        students.put(101, "Aman");

        students.put(102, "Rahul");

        students.put(103, "Sneha");

        System.out.println(
            students.get(101)
        );

    }

}
```

Output:

```text
Aman
```

### Important Methods

```java
put()
```

Insert or update a mapping.

```java
get()
```

Retrieve value by key.

```java
remove()
```

Remove mapping.

```java
containsKey()
```

Check whether a key exists.

```java
containsValue()
```

Check whether a value exists.

```java
keySet()
```

Return a Set view of keys.

```java
values()
```

Return a Collection view of values.

```java
entrySet()
```

Return a Set view of key-value entries.

### Iterating Through HashMap

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Map<Integer, String> students =
            new HashMap<>();

        students.put(101, "Aman");

        students.put(102, "Rahul");

        students.put(103, "Sneha");

        for (Map.Entry<Integer, String> entry
                : students.entrySet()) {

            System.out.println(
                entry.getKey() + " → " +
                entry.getValue()
            );

        }

    }

}
```

Possible output:

```text
101 → Aman
102 → Rahul
103 → Sneha
```

The actual iteration order is not guaranteed.

---

# 🔗 31. LinkedHashMap

Imagine you want a key-value database that remembers insertion order.

Use:

```java
LinkedHashMap<K, V>
```

### Characteristics

- Stores key-value mappings.
- Keys are unique.
- Maintains predictable encounter order.
- Normally preserves insertion order.
- Can also be configured for access order.
- Allows one null key and null values.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Map<Integer, String> students =
            new LinkedHashMap<>();

        students.put(103, "Sneha");

        students.put(101, "Aman");

        students.put(102, "Rahul");

        System.out.println(students);

    }

}
```

Output:

```text
{103=Sneha, 101=Aman, 102=Rahul}
```

Insertion order is preserved.

### Practical Use

LinkedHashMap can be useful when implementing an LRU cache using access-order configuration.

LRU means:

Least Recently Used.

We will explore this idea in advanced DSA.

---

# 🌳 32. TreeMap

Imagine a dictionary.

Words are stored in sorted order.

Similarly, TreeMap stores keys according to sorted ordering.

### Definition

TreeMap is a NavigableMap implementation backed by a tree-based structure, typically a Red-Black Tree.

### Characteristics

- Stores key-value pairs.
- Keys are unique.
- Keys remain sorted.
- Basic operations are O(log n).
- Natural ordering or Comparator.
- Does not permit null keys under natural ordering.
- Allows null values.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        TreeMap<Integer, String> students =
            new TreeMap<>();

        students.put(103, "Sneha");

        students.put(101, "Aman");

        students.put(102, "Rahul");

        System.out.println(students);

    }

}
```

Output:

```text
{101=Aman, 102=Rahul, 103=Sneha}
```

### Useful Methods

| Method | Purpose |
|---|---|
| firstKey() | Smallest key |
| lastKey() | Largest key |
| higherKey() | Next greater key |
| lowerKey() | Previous smaller key |
| ceilingKey() | Greater than or equal |
| floorKey() | Less than or equal |
| firstEntry() | First key-value entry |
| lastEntry() | Last key-value entry |

---

# ⚖️ 33. HashMap vs LinkedHashMap vs TreeMap

| Feature | HashMap | LinkedHashMap | TreeMap |
|---|---|---|---|
| Key ordering | No guarantee | Insertion/access order | Sorted order |
| Basic operations | Expected O(1) | Expected O(1) | O(log n) |
| Null key | One allowed | One allowed | Not with natural ordering |
| Duplicate keys | No | No | No |
| Implementation | Hash table | Hash table + linked ordering | Tree-based |
| Use case | Fast key lookup | Predictable encounter order | Sorted key navigation |

---

# 🔄 34. Comparable and Comparator — Introduction

Imagine you have these students:

```text
Aman
Rahul
Sneha
```

You want to sort them alphabetically.

But what if you want to sort them by marks?

Java provides two important interfaces:

```java
Comparable
```

and

```java
Comparator
```

### Comparable

Comparable defines the natural ordering of objects.

It provides:

```java
compareTo()
```

### Example

```java
class Student implements Comparable<Student> {

    int marks;

    Student(int marks) {

        this.marks = marks;

    }

    @Override
    public int compareTo(Student other) {

        return Integer.compare(
            this.marks,
            other.marks
        );

    }

}
```

This defines natural ordering by marks.

### Comparator

Comparator defines an external or alternative comparison strategy.

It provides:

```java
compare()
```

### Example

```java
import java.util.*;

class Student {

    String name;

    int marks;

    Student(String name, int marks) {

        this.name = name;

        this.marks = marks;

    }

}

public class Main {

    public static void main(String[] args) {

        List<Student> students =
            new ArrayList<>();

        students.add(new Student("Aman", 80));

        students.add(new Student("Rahul", 95));

        students.add(new Student("Sneha", 85));

        students.sort(
            Comparator.comparingInt(
                student -> student.marks
            )
        );

        for (Student student : students) {

            System.out.println(
                student.name + " " +
                student.marks
            );

        }

    }

}
```

Output:

```text
Aman 80
Sneha 85
Rahul 95
```

### Difference

| Comparable | Comparator |
|---|---|
| Defines natural ordering | Defines alternative ordering |
| Uses compareTo() | Uses compare() |
| Implemented by the class being compared | Usually provided separately |
| One natural ordering | Multiple comparison strategies possible |

We will study these interfaces in greater depth in Chapter 25.

---

# 🧠 PART E — ENGINEERING DECISIONS

# ⏱️ 35. Collection Time Complexity

This table is useful for AKTU, interviews and DSA.

The values below are typical expected or worst-case costs for common operations, depending on the implementation and assumptions.

| Collection | Access/Search | Insert | Delete |
|---|---|---|---|
| ArrayList | Index O(1), search O(n) | End amortized O(1) | Middle O(n) |
| LinkedList | O(n) | Ends O(1) | Ends O(1) |
| HashSet | Expected O(1) | Expected O(1) | Expected O(1) |
| LinkedHashSet | Expected O(1) | Expected O(1) | Expected O(1) |
| TreeSet | O(log n) | O(log n) | O(log n) |
| PriorityQueue | Peek O(1), search O(n) | O(log n) | Poll O(log n) |
| HashMap | Expected O(1) | Expected O(1) | Expected O(1) |
| LinkedHashMap | Expected O(1) | Expected O(1) | Expected O(1) |
| TreeMap | O(log n) | O(log n) | O(log n) |

### Important

Complexity is not the only factor.

Actual performance also depends on:

- Memory allocation.
- CPU cache locality.
- Object size.
- Hash distribution.
- Number of elements.
- Workload.
- Garbage collection.

For example, ArrayList is often faster than LinkedList for traversal because of better memory locality.

---

# 🧭 36. How to Choose the Correct Collection?

This is what engineers actually need to understand.

Imagine you are building an application.

Which collection should you choose?

### Scenario 1 — Student Attendance

You need:

- Ordered records.
- Duplicates may be meaningful.
- Index-based access.

Use:

```java
ArrayList<Student>
```

### Scenario 2 — Unique Roll Numbers

You need:

- No duplicate roll numbers.
- Fast expected lookup.

Use:

```java
HashSet<Integer>
```

### Scenario 3 — Maintain Insertion Order

You need:

- Unique elements.
- Insertion order.

Use:

```java
LinkedHashSet<String>
```

### Scenario 4 — Sorted Student IDs

You need:

- Unique IDs.
- Sorted order.
- Navigation operations.

Use:

```java
TreeSet<Integer>
```

### Scenario 5 — Student ID to Student Object

You need:

```text
101 → Student Object
102 → Student Object
```

Use:

```java
HashMap<Integer, Student>
```

### Scenario 6 — Sorted Student ID Mapping

Use:

```java
TreeMap<Integer, Student>
```

### Scenario 7 — Task Scheduling by Priority

Use:

```java
PriorityQueue<Task>
```

### Scenario 8 — Stack Operations

Use:

```java
ArrayDeque<Integer>
```

### Scenario 9 — First-In-First-Out Processing

Use:

```java
Queue<Task>
```

### Engineering Decision Table

| Requirement | Recommended Structure |
|---|---|
| Fast indexed access | ArrayList |
| Unique elements | HashSet |
| Unique + insertion order | LinkedHashSet |
| Unique + sorted | TreeSet |
| Key-value lookup | HashMap |
| Key-value + insertion order | LinkedHashMap |
| Key-value + sorted keys | TreeMap |
| Priority-based processing | PriorityQueue |
| Stack | ArrayDeque |
| Queue | ArrayDeque or suitable Queue implementation |
| Double-ended operations | ArrayDeque |
| Thread-safe key-value access | ConcurrentHashMap |

---

# 🏢 37. Hypothetical Industry Reality Check — Student Management Application

Imagine a software company is building a college management system.

The application needs to handle:

- Student registration.
- Roll number validation.
- Student lookup.
- Student listing.
- Sorting.
- Duplicate prevention.
- Student deletion.

### Problem

A beginner creates multiple arrays:

```text
studentNames[]
rollNumbers[]
marks[]
departments[]
```

Now imagine a student is deleted.

The developer must remove corresponding entries from every array.

If one array is updated incorrectly, the data becomes inconsistent.

### Root Cause

Related data is stored in separate structures without a reliable association.

### Engineering Solution

Create a Student class and use appropriate collections.

### Step 01 — Student Model

```java
class Student {

    private final int rollNumber;

    private final String name;

    private final double marks;

    Student(int rollNumber, String name, double marks) {

        this.rollNumber = rollNumber;

        this.name = name;

        this.marks = marks;

    }

    public int getRollNumber() {

        return rollNumber;

    }

    public String getName() {

        return name;

    }

    public double getMarks() {

        return marks;

    }

    @Override
    public String toString() {

        return rollNumber + " - " +
               name + " - " +
               marks;

    }

}
```

### Step 02 — Repository

```java
import java.util.*;

class StudentRepository {

    private final Map<Integer, Student> students =
        new HashMap<>();

    public boolean addStudent(Student student) {

        if (student == null) {

            throw new IllegalArgumentException(
                "Student cannot be null"
            );

        }

        int rollNumber = student.getRollNumber();

        if (students.containsKey(rollNumber)) {

            return false;

        }

        students.put(rollNumber, student);

        return true;

    }

    public Student findStudent(int rollNumber) {

        return students.get(rollNumber);

    }

    public boolean removeStudent(int rollNumber) {

        return students.remove(rollNumber) != null;

    }

    public List<Student> getAllStudents() {

        return new ArrayList<>(
            students.values()
        );

    }

}
```

### Step 03 — Main Application

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        StudentRepository repository =
            new StudentRepository();

        repository.addStudent(
            new Student(101, "Aman", 85.5)
        );

        repository.addStudent(
            new Student(102, "Rahul", 90.0)
        );

        repository.addStudent(
            new Student(103, "Sneha", 95.0)
        );

        System.out.println(
            repository.findStudent(101)
        );

        System.out.println(
            "All Students:"
        );

        for (Student student :
                repository.getAllStudents()) {

            System.out.println(student);

        }

    }

}
```

Output:

```text
101 - Aman - 85.5

All Students:

101 - Aman - 85.5
102 - Rahul - 90.0
103 - Sneha - 95.0
```

### Why HashMap?

Because we need to retrieve a student using their roll number.

### Why Return a New ArrayList?

The repository does not expose its internal collection directly.

This reduces accidental external modification of internal storage.

### Testing Strategy

Test:

1. Add a valid student.
2. Add a duplicate roll number.
3. Search for an existing student.
4. Search for a missing student.
5. Delete an existing student.
6. Delete a missing student.
7. Retrieve all students.
8. Try passing null.
9. Verify that external modifications do not change the repository's internal collection.

### Trade-Offs

HashMap offers expected constant-time lookup under suitable hash distribution.

However:

- Iteration order is not guaranteed.
- The data is stored only in memory.
- Data disappears when the application stops.
- The current design is not automatically thread-safe.
- Database persistence requires a separate storage layer.

### Career Connection

This architecture introduces concepts used in:

- Java backend services.
- Repository patterns.
- Android application architecture.
- Database access layers.
- Enterprise systems.
- REST API development.

---

# ⚠️ 38. Common Beginner Mistakes

### Mistake 01 — Using Collection Instead of Collections

Incorrect:

```java
Collection.sort(list);
```

Correct:

```java
Collections.sort(list);
```

### Mistake 02 — Assuming HashSet Preserves Order

It does not guarantee insertion order.

Use LinkedHashSet if insertion order matters.

### Mistake 03 — Assuming HashMap Is Sorted

HashMap does not guarantee sorted order.

Use TreeMap when sorted keys are required.

### Mistake 04 — Assuming Set Uses Indexes

Set does not provide List-style indexed access.

### Mistake 05 — Confusing Queue and Stack

Queue commonly uses FIFO.

Stack uses LIFO.

LIFO means Last In, First Out.

### Mistake 06 — Modifying a Collection During Enhanced For Iteration

This can cause ConcurrentModificationException.

Use Iterator.remove() or another appropriate approach.

### Mistake 07 — Using LinkedList for Everything

LinkedList is not automatically faster.

Indexed retrieval is O(n).

### Mistake 08 — Using ArrayList for Every Requirement

If uniqueness is mandatory, a Set may be a better choice.

### Mistake 09 — Forgetting Generics

Avoid:

```java
List list = new ArrayList();
```

Prefer:

```java
List<String> list = new ArrayList<>();
```

### Mistake 10 — Assuming ConcurrentModificationException Means Multiple Threads

It can occur in a single-threaded program when a collection is structurally modified during iteration.

### Mistake 11 — Comparing Custom Objects Incorrectly

HashSet and HashMap depend on correct equals() and hashCode() contracts.

TreeSet and TreeMap depend on consistent comparison rules.

We will study this in Chapter 25.

### Mistake 12 — Assuming PriorityQueue Iteration Is Sorted

Only the queue's head is guaranteed to be the least element according to its ordering.

Repeated polling retrieves elements in priority order.

---

# 🧰 39. Professional Coding Practices

1. Program to interfaces where appropriate.

Prefer:

```java
List<String> names = new ArrayList<>();
```

Instead of:

```java
ArrayList<String> names = new ArrayList<>();
```

2. Use generics for type safety.

3. Select collections according to access patterns.

4. Avoid unnecessary copying.

5. Avoid exposing internal mutable collections.

6. Use immutable collection factories when appropriate.

Example:

```java
List<String> names =
    List.of("Aman", "Rahul");
```

Remember that List.of() returns an unmodifiable list and does not permit null elements.

7. Use iterators when safe removal during traversal is required.

8. Use concurrent collections for suitable shared concurrent workloads.

9. Understand equals() and hashCode() before using custom objects as HashMap keys or HashSet elements.

10. Do not rely on unspecified iteration order.

11. Avoid using raw types.

12. Consider time and space complexity.

13. Document why a non-obvious collection was selected.

### Senior Engineer's Rule

**Do not select a collection because its name looks familiar. Select it because its behavioral contract and performance characteristics match your application's requirements.**

---

# 🎓 40. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define Collection.
2. What is the Java Collections Framework?
3. Differentiate Collection and Collections.
4. What is Iterable?
5. What is Iterator?
6. What is ListIterator?
7. What is a fail-fast iterator?
8. Define List.
9. Define Set.
10. Define Queue.
11. Define Deque.
12. What is Map?
13. Is Map a Collection?
14. What is ArrayList?
15. What is LinkedList?
16. What is HashSet?
17. What is TreeSet?
18. What is HashMap?
19. What is TreeMap?
20. What is PriorityQueue?
21. Define Comparable.
22. Define Comparator.
23. What is ConcurrentModificationException?
24. What is the difference between add() and offer()?

## Important 5-Mark Questions

1. Explain the Java Collections Framework.
2. Explain the Collections Framework hierarchy.
3. Differentiate Collection and Collections.
4. Explain Iterable and Iterator.
5. Differentiate Iterator and ListIterator.
6. Explain fail-fast iterators.
7. Explain List, Set and Queue.
8. Explain the Map interface.
9. Explain ArrayList with an example.
10. Explain LinkedList with an example.
11. Differentiate ArrayList and LinkedList.
12. Explain HashSet and TreeSet.
13. Differentiate HashSet and LinkedHashSet.
14. Explain HashMap.
15. Differentiate HashMap and TreeMap.
16. Explain PriorityQueue.
17. Explain ArrayDeque.
18. Differentiate Comparable and Comparator.
19. Explain collection time complexities.
20. Explain applications of Java Collections.

## Important 10-Mark Questions

1. Explain the Java Collections Framework hierarchy with a suitable diagram.
2. Explain Iterable, Iterator and ListIterator with programs.
3. Differentiate Collection and Map.
4. Explain List, Set, Queue and Deque interfaces.
5. Explain ArrayList and LinkedList with suitable programs.
6. Differentiate ArrayList and LinkedList.
7. Explain HashSet, LinkedHashSet and TreeSet.
8. Explain HashMap, LinkedHashMap and TreeMap.
9. Explain PriorityQueue and ArrayDeque.
10. Explain fail-fast iterators with an example.
11. Compare Java collection implementations based on time complexity.
12. Design a Student Management System using Java Collections.

### AKTU Answer-Writing Strategy

For hierarchy questions:

1. Define Collections Framework.
2. Draw hierarchy.
3. Explain major interfaces.
4. Explain implementation classes.
5. Mention Map separately.
6. Give examples.

For ArrayList vs LinkedList:

1. Definition.
2. Internal structure.
3. Characteristics.
4. Complexity table.
5. Program examples.
6. Applications.

For HashMap:

1. Definition.
2. Key-value concept.
3. Characteristics.
4. Hashing introduction.
5. Collision introduction.
6. Program.
7. Applications.

---

# 🧪 41. Internship Assignments

Your senior developer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Student Name Manager

Create a Java application using ArrayList.

Requirements:

1. Add five student names.
2. Display all names.
3. Search for a name.
4. Remove a name.
5. Update a name.
6. Display the total number of students.

Skills tested:

- ArrayList.
- List methods.
- Iteration.
- Searching.
- Removal.

## 🟡 Assignment 02 — Intermediate

### Task: Unique Roll Number Manager

Create a system using HashSet and HashMap.

Requirements:

1. Store unique roll numbers.
2. Reject duplicates.
3. Store roll number-to-name mappings.
4. Search by roll number.
5. Delete student records.
6. Display all students.
7. Explain why HashMap is appropriate.

Skills tested:

- Set.
- HashSet.
- Map.
- HashMap.
- Generics.
- Type safety.

## 🔴 Assignment 03 — Engineering Challenge

### Task: College Student Management System

Build:

```text
Student Management System
           |
    ┌──────┼─────────┐
    |      |         |
  Model  Repository Service
    |      |         |
 Student HashMap   Sorting
         |
      ArrayList
         |
       Output
```

Requirements:

1. Create Student model.
2. Store students using HashMap.
3. Prevent duplicate roll numbers.
4. Search students.
5. Delete students.
6. Display students.
7. Sort by marks.
8. Sort alphabetically by name.
9. Use Comparator.
10. Use Iterator for safe removal.
11. Handle invalid input.
12. Write unit tests.
13. Explain the time complexity of operations.
14. Document why each collection was selected.

Skills tested:

- Java Collections.
- OOP.
- Generics.
- Sorting.
- Searching.
- API design.
- Testing.
- Complexity analysis.

---

# 🧠 42. Final Knowledge Check

Try answering without looking at the notes.

1. What is a Collection?
2. What is the Collections Framework?
3. Why are collections needed?
4. Differentiate Collection and Collections.
5. Explain the Collections Framework hierarchy.
6. What is Iterable?
7. What is iteration?
8. What is Iterator?
9. Explain hasNext() and next().
10. What is ListIterator?
11. Differentiate Iterator and ListIterator.
12. What is a fail-fast iterator?
13. What causes ConcurrentModificationException?
14. What is List?
15. What is Set?
16. What is Queue?
17. What is Deque?
18. What is Map?
19. Why is Map not a Collection?
20. Explain ArrayList.
21. Explain LinkedList.
22. Differentiate ArrayList and LinkedList.
23. Explain HashSet.
24. Explain LinkedHashSet.
25. Explain TreeSet.
26. Explain PriorityQueue.
27. Explain ArrayDeque.
28. Explain HashMap.
29. Explain LinkedHashMap.
30. Explain TreeMap.
31. Differentiate HashMap and TreeMap.
32. What is hashing?
33. What is a collision?
34. What is Comparable?
35. What is Comparator?
36. Explain collection time complexity.
37. When should you use ArrayList?
38. When should you use HashSet?
39. When should you use TreeMap?
40. Why should you program to interfaces?

---

# 🏁 43. Internship Day 23 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Collections Framework | Understand the overall architecture |
| Collection | Understand common collection operations |
| Collections | Use utility methods |
| Iterable | Understand traversal support |
| Iterator | Traverse elements |
| ListIterator | Traverse in both directions |
| List | Store ordered elements |
| Set | Maintain unique elements |
| Queue | Process queued elements |
| Deque | Work with both ends |
| Map | Store key-value pairs |
| ArrayList | Use resizable arrays |
| LinkedList | Understand linked nodes |
| HashSet | Store unique elements |
| LinkedHashSet | Preserve insertion order |
| TreeSet | Maintain sorted elements |
| PriorityQueue | Process by priority |
| ArrayDeque | Implement stacks and queues |
| HashMap | Perform key-value lookup |
| LinkedHashMap | Preserve encounter order |
| TreeMap | Maintain sorted keys |
| Comparable | Define natural ordering |
| Comparator | Define alternative ordering |
| Iterator | Traverse and remove safely |
| Time Complexity | Select suitable structures |
| Repository Design | Build reusable storage logic |

---

# 🎉 Congratulations, Junior Java Developer!

You have completed Java Collections Framework & Iterable.

Let's revise the most important concepts.

### List

```java
List<String> names =
    new ArrayList<>();
```

### Set

```java
Set<Integer> numbers =
    new HashSet<>();
```

### Queue

```java
Queue<Integer> queue =
    new LinkedList<>();
```

### Deque

```java
Deque<Integer> deque =
    new ArrayDeque<>();
```

### Map

```java
Map<Integer, String> students =
    new HashMap<>();
```

### TreeSet

```java
TreeSet<Integer> numbers =
    new TreeSet<>();
```

### TreeMap

```java
TreeMap<Integer, String> students =
    new TreeMap<>();
```

### Iterator

```java
Iterator<String> iterator =
    names.iterator();
```

### ListIterator

```java
ListIterator<String> iterator =
    names.listIterator();
```

### Sorting

```java
Collections.sort(names);
```

### Removing Safely

```java
names.removeIf(name -> name.equals("Rahul"));
```

---

# 🧠 The Engineering Mindset

A beginner thinks:

"How do I store 500 students?"

A programmer thinks:

"Should I use ArrayList or HashMap?"

An engineer thinks:

"What operations will the application perform most frequently? Do I need ordering? Are duplicates allowed? How important is lookup performance? What are the memory costs? Is the data shared between threads? What are the equality and ordering contracts?"

That is the difference between simply using collections and designing efficient data structures for real software.

**Remember: The best collection is not the most complicated one. It is the simplest data structure that correctly satisfies your application's requirements.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 24 — List, Set, Queue & Deque

Today we learned the overall Collections Framework architecture.

But we only introduced the interfaces and implementations.

Next, we will go deeper into the four major collection families.

### Chapter 24 Roadmap

- List interface in detail.
- ArrayList internals and resizing.
- LinkedList internals.
- Vector and Stack.
- Set interface in detail.
- HashSet and hashing behavior.
- LinkedHashSet.
- TreeSet and navigation.
- Queue interface.
- FIFO behavior.
- PriorityQueue and heap behavior.
- Deque interface.
- ArrayDeque.
- Stack implementation using Deque.
- Complexity comparison.
- Practical labs.
- AKTU examination questions.
- Engineering-level collection selection.

**Next internship day: We will enter the Collections Framework's four major departments and understand how each one works internally!** 😂📦
