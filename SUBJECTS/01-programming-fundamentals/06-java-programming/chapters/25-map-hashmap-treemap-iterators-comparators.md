
# Chapter 25 — Map, HashMap, TreeMap, Iterators & Comparators

### ☕ Java Programming Internship — Day 25

**Role:** Junior Java Developer Intern  
**Department:** Java Collections & Backend Engineering  
**Level:** Beginner → Intermediate → Engineering Challenge

---

# 🎯 1. Learning Objectives

By the end of this chapter, you will understand:

| No. | Topic |
|---|---|
| 1 | Map interface |
| 2 | Key-value pairs |
| 3 | Map methods |
| 4 | HashMap |
| 5 | Hashing and hash codes |
| 6 | Bucket indexing |
| 7 | Hash collisions |
| 8 | equals() and hashCode() contracts |
| 9 | HashMap internal working |
| 10 | HashMap resizing |
| 11 | LinkedHashMap |
| 12 | TreeMap |
| 13 | Red-Black Trees |
| 14 | NavigableMap |
| 15 | Map traversal |
| 16 | EntrySet, KeySet and Values |
| 17 | Map iterators |
| 18 | Comparable |
| 19 | Comparator |
| 20 | Sorting custom objects |
| 21 | ConcurrentHashMap |
| 22 | LRU Cache |
| 23 | Industry-level repository design |

---

# 🗺️ PART A — MAP FUNDAMENTALS

# 🧸 2. What Is Map?

Imagine your college has student records.

Every student has:

- Roll number.
- Name.
- Department.

Suppose:

| Roll Number | Student Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Sneha |
| 104 | Priya |

Now imagine you want to find a student using their roll number.

You need a structure that connects one value to another.

Java provides:

```java
Map<K, V>
```

### Definition

Map is an interface in Java that represents mappings between unique keys and values.

Simple language:

**Map stores data in key-value pairs.**

Example:

```text
101 → Aman

102 → Rahul

103 → Sneha
```

Here:

- 101 is a key.
- Aman is its value.

### Visual Representation

```text
             MAP
              |
       ┌──────┼──────┐
       |      |      |
      KEY    KEY    KEY
       |      |      |
      101    102    103
       |      |      |
      Aman   Rahul  Sneha
      VALUE  VALUE  VALUE
```

### Important Characteristics

1. Keys are unique.
2. Values may be duplicated.
3. One key maps to at most one value.
4. Adding an existing key replaces its previous mapping.
5. Map does not extend Collection.
6. Map provides views of keys, values and entries.

### Important Example

```java
Map<Integer, String> students =
    new HashMap<>();

students.put(101, "Aman");

students.put(102, "Rahul");

students.put(103, "Sneha");
```

The map stores:

```text
101 → Aman
102 → Rahul
103 → Sneha
```

---

# 🧠 3. Key vs Value

Let's understand this properly.

```java
students.put(101, "Aman");
```

Here:

```text
101 = Key

Aman = Value
```

### Rules

**Rule 1 — Keys must be unique.**

```java
students.put(101, "Aman");

students.put(101, "Rahul");
```

Result:

```text
101 → Rahul
```

The old value is replaced.

**Rule 2 — Values can be duplicated.**

```java
students.put(101, "Aman");

students.put(102, "Aman");
```

Result:

```text
101 → Aman

102 → Aman
```

Both mappings are valid.

**Rule 3 — One key cannot simultaneously map to two different values.**

If you insert another value using the same key, the previous mapping is replaced.

---

# 📦 4. Map Interface Hierarchy

The Map hierarchy is separate from Collection.

```text
                  Map<K,V>
                      |
          ┌───────────┼───────────┐
          |           |           |
       HashMap    LinkedHashMap  SortedMap
                                  |
                              NavigableMap
                                  |
                               TreeMap
```

Other important Map implementations include:

```text
Hashtable

ConcurrentHashMap

WeakHashMap

IdentityHashMap

EnumMap
```

We will focus on the commonly used implementations.

### Important

Map is part of the Java Collections Framework, but it does not implement the Collection interface.

Why?

Because Collection represents individual elements.

Map represents key-value mappings.

---

# 🔧 5. Important Map Methods

Let's explore the most useful methods.

| Method | Purpose |
|---|---|
| put(key, value) | Insert or update mapping |
| get(key) | Retrieve value |
| remove(key) | Remove mapping |
| containsKey(key) | Check whether key exists |
| containsValue(value) | Check whether value exists |
| size() | Number of mappings |
| isEmpty() | Check whether map is empty |
| clear() | Remove all mappings |
| keySet() | Return key set |
| values() | Return values collection |
| entrySet() | Return key-value entries |
| getOrDefault() | Return default if key is absent |
| putIfAbsent() | Insert only if key is absent |
| replace() | Replace existing value |
| replaceAll() | Replace values using a function |
| compute() | Compute mapping for a key |
| computeIfAbsent() | Compute value when absent |
| computeIfPresent() | Compute value when present |
| merge() | Merge a value into a mapping |

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Map<Integer, String> students =
            new HashMap<>();

        // Insert
        students.put(101, "Aman");

        students.put(102, "Rahul");

        students.put(103, "Sneha");

        // Retrieve
        System.out.println(
            students.get(101)
        );

        // Check key
        System.out.println(
            students.containsKey(102)
        );

        // Check value
        System.out.println(
            students.containsValue("Sneha")
        );

        // Update
        students.put(101, "Arjun");

        // Remove
        students.remove(102);

        System.out.println(students);

    }

}
```

Output:

```text
Aman

true

true

{101=Arjun, 103=Sneha}
```

---

# 🧸 6. Understanding get() vs getOrDefault()

Imagine you search for roll number 999.

But that student doesn't exist.

```java
students.get(999);
```

Result:

```text
null
```

Now use:

```java
students.getOrDefault(999, "Not Found");
```

Result:

```text
Not Found
```

### Example

```java
Map<Integer, String> students =
    new HashMap<>();

students.put(101, "Aman");

System.out.println(
    students.getOrDefault(101, "Unknown")
);

System.out.println(
    students.getOrDefault(999, "Unknown")
);
```

Output:

```text
Aman

Unknown
```

### Important

`get()` returning null does not always mean that the key is absent.

A key may exist and explicitly map to null.

If you need to distinguish these situations, use `containsKey()`.

---

# 🧠 7. Understanding putIfAbsent()

Suppose roll number 101 is already registered.

You don't want to overwrite the existing student.

Use:

```java
putIfAbsent()
```

Example:

```java
Map<Integer, String> students =
    new HashMap<>();

students.put(101, "Aman");

students.putIfAbsent(101, "Rahul");

students.putIfAbsent(102, "Sneha");

System.out.println(students);
```

Output:

```text
{101=Aman, 102=Sneha}
```

Aman's record remains unchanged.

### Important Null Detail

In a Map implementation that allows null values, `putIfAbsent()` treats an existing null mapping as eligible for replacement.

So it does not simply mean "insert only if the key is completely absent."

---

# ⚙️ PART B — HASHMAP

# 🧸 8. What Is HashMap?

Imagine a school library.

Every book has a unique identification code.

You want to retrieve a book using that code.

Instead of searching every shelf manually, the library uses an organized indexing system.

Java provides:

```java
HashMap<K, V>
```

### Definition

HashMap is a hash-table-based implementation of the Map interface.

It stores key-value pairs and provides expected constant-time basic operations under suitable hash distribution.

### Characteristics

- Keys are unique.
- Values can be duplicated.
- Allows one null key.
- Allows multiple null values.
- Does not guarantee iteration order.
- Not synchronized by default.
- Provides expected O(1) basic lookup and insertion under suitable conditions.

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
            students.get(102)
        );

    }

}
```

Output:

```text
Rahul
```

---

# 🔬 9. What Is Hashing?

Now comes the interesting part!

HashMap uses hashing.

### Definition

Hashing is a technique that converts an object's information into an integer hash code, which helps determine where the object should be stored in a hash table.

Java provides:

```java
hashCode()
```

Example:

```java
String name = "Aman";

int hash = name.hashCode();

System.out.println(hash);
```

The exact integer is produced by Java's String hashing algorithm.

### Simple Concept

```text
Object
  |
  ▼
hashCode()
  |
  ▼
Integer Hash Code
  |
  ▼
Bucket Calculation
  |
  ▼
Storage Location
```

### Important

A hash code is not:

- A unique ID.
- A memory address.
- A guarantee that two different objects have different values.

Two different objects can have the same hash code.

---

# 🪣 10. What Is a Bucket?

Imagine HashMap has several storage boxes.

Each box is called a bucket.

```text
Hash Table

Bucket 0 → [Entry]

Bucket 1 → [Entry]

Bucket 2 → [Entry]

Bucket 3 → [Entry]

Bucket 4 → [Entry]
```

When an object is inserted, HashMap calculates a bucket index.

Conceptually:

```text
hash code → bucket index
```

### Example

Suppose the table has 8 buckets.

For illustration, imagine a hash value maps to bucket 3.

```text
Bucket 0 → Empty

Bucket 1 → Empty

Bucket 2 → Empty

Bucket 3 → 101 → Aman

Bucket 4 → Empty

Bucket 5 → Empty

Bucket 6 → Empty

Bucket 7 → Empty
```

The mapping is stored in the selected bucket.

### Important Engineering Detail

Modern OpenJDK HashMap implementations spread hash bits and calculate an index using a power-of-two table capacity.

A simplified conceptual expression is:

```java
index = (capacity - 1) & hash;
```

This is not the complete implementation.

The actual process includes hash spreading and internal table handling.

---

# 💥 11. What Is Hash Collision?

Imagine two students have different names but produce the same hash code.

```text
Object A → Hash Code 500

Object B → Hash Code 500
```

Both may map to the same bucket.

This is called:

**Hash Collision.**

### Definition

A hash collision occurs when different keys produce the same hash code or map to the same hash-table bucket.

### Visual

```text
             Bucket 3
                |
          ┌─────┴─────┐
          |           |
       Entry A     Entry B
```

### How Does HashMap Handle Collisions?

HashMap stores multiple entries in the same bucket using internal structures.

Modern OpenJDK HashMap implementations commonly use:

- Linked nodes for ordinary collision chains.
- Tree-based bins under certain conditions.

### Important

Collision does not mean that two keys are equal.

HashMap uses equality checking to distinguish keys.

---

# ⚙️ 12. HashMap Internal Working — Step by Step

Suppose:

```java
Map<Integer, String> students =
    new HashMap<>();

students.put(101, "Aman");
```

What happens internally?

### Step 1 — Key Received

```text
Key = 101

Value = Aman
```

### Step 2 — Hash Code Calculated

HashMap obtains the key's hash code.

```java
key.hashCode();
```

### Step 3 — Hash Spreading

HashMap processes the hash value to improve bucket distribution.

### Step 4 — Bucket Index Calculated

The table capacity and processed hash determine the bucket.

### Step 5 — Entry Stored

An internal entry stores information equivalent to:

```text
Hash

Key

Value

Next Reference
```

### Step 6 — Retrieval

When executing:

```java
students.get(101);
```

HashMap:

1. Computes the key's hash.
2. Determines the relevant bucket.
3. Examines candidate entries.
4. Checks hash and key equality.
5. Returns the matching value.

### Important

The actual internal implementation has additional details, but this is the correct conceptual workflow.

---

# ⚖️ 13. Why Are equals() and hashCode() Important?

Imagine:

```java
Student s1 = new Student(101);

Student s2 = new Student(101);
```

Both students have the same roll number.

But they are two different objects in memory.

By default:

```java
s1 == s2
```

returns false.

Because `==` compares object identity.

Now suppose we want two Student objects with the same roll number to represent the same logical student.

We need to define equality.

### equals()

Determines logical equality.

### hashCode()

Provides a hash code used by hash-based collections.

### Contract

If:

```java
a.equals(b) == true
```

Then:

```java
a.hashCode() == b.hashCode()
```

must also be true.

But:

```java
a.hashCode() == b.hashCode()
```

does not guarantee:

```java
a.equals(b)
```

### Why?

Because collisions are allowed.

---

# 🧪 14. Practical Lab — Custom Student Keys

Let's create a Student class.

```java
class Student {

    private final int rollNumber;

    private final String name;

    Student(int rollNumber, String name) {

        this.rollNumber = rollNumber;

        this.name = name;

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

    @Override
    public String toString() {

        return rollNumber + " - " + name;

    }

}
```

Now:

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Map<Student, String> students =
            new HashMap<>();

        Student s1 =
            new Student(101, "Aman");

        Student s2 =
            new Student(101, "Rahul");

        students.put(s1, "First Entry");

        students.put(s2, "Second Entry");

        System.out.println(students.size());

        System.out.println(
            students.get(s1)
        );

    }

}
```

Output:

```text
1

Second Entry
```

### Why?

Both Student objects have:

- Equal roll numbers.
- Equal logical identity.
- Equal hash codes.

Therefore, the second insertion replaces the first mapping.

### Important Engineering Rule

Never change fields involved in equals() and hashCode() while an object is being used as a key in a HashMap or element in a HashSet.

Otherwise, the object may become difficult to find in the collection.

Best practice:

Use immutable key objects whenever possible.

---

# 📈 15. HashMap Capacity and Load Factor

Now let's understand resizing.

HashMap does not increase its storage every time an element is added.

It uses:

- Capacity.
- Load factor.
- Threshold.

### Capacity

Number of buckets in the hash table.

### Load Factor

A measure of how full the table is allowed to become before resizing is triggered.

Default load factor:

```java
0.75
```

### Threshold

Conceptually:

```text
Threshold = Capacity × Load Factor
```

Example:

```text
Capacity = 16

Load Factor = 0.75

Threshold = 12
```

When the number of mappings exceeds the threshold, HashMap generally resizes.

### Example

```java
Map<Integer, String> students =
    new HashMap<>(16, 0.75f);
```

Here:

- Initial capacity requested: 16.
- Load factor: 0.75.

### Important

HashMap may internally adjust requested capacity.

Its capacity is generally maintained as a power of two in standard OpenJDK implementations.

### Resizing

When resizing happens:

1. A larger table is allocated.
2. Existing entries are redistributed into the new table.
3. The new threshold is calculated.

This process can be expensive at that moment.

But ordinary insertions are expected O(1) under suitable conditions.

---

# ⚠️ 16. Common HashMap Mistakes

### Mistake 1 — Assuming HashMap Preserves Insertion Order

Wrong:

```text
HashMap always preserves insertion order.
```

Correct:

HashMap does not guarantee iteration order.

Use LinkedHashMap when predictable insertion order is required.

### Mistake 2 — Using Mutable Keys

Changing a key's hash-related fields after insertion can break lookup behavior.

### Mistake 3 — Overriding equals() Without hashCode()

This violates the equality/hash contract.

### Mistake 4 — Assuming Hash Code Is Unique

Hash codes are not unique identifiers.

### Mistake 5 — Assuming HashMap Is Thread-Safe

HashMap is not synchronized by default.

Use appropriate concurrency controls when shared mutable access is required.

### Mistake 6 — Assuming O(1) Is Guaranteed in Every Situation

Expected O(1) is based on suitable hashing and distribution assumptions.

Performance can degrade with collisions.

---

# 🔗 PART C — LINKEDHASHMAP

# 🧸 17. What Is LinkedHashMap?

Imagine a student database.

You need:

- Key-value storage.
- Fast expected lookup.
- Insertion order preservation.

HashMap alone does not guarantee insertion order.

Java provides:

```java
LinkedHashMap<K, V>
```

### Definition

LinkedHashMap is a hash-table-based Map implementation that maintains predictable encounter order using linked ordering information.

### Characteristics

- Unique keys.
- Duplicate values allowed.
- Maintains insertion order by default.
- Can be configured for access order.
- Allows one null key and null values.
- Not synchronized by default.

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

### How Does It Work?

LinkedHashMap combines:

1. Hash-based lookup.
2. Linked ordering between entries.

Conceptually:

```text
Hash Table

   |
   ▼

Entry 103 ⇄ Entry 101 ⇄ Entry 102
```

This is a simplified representation of encounter-order links.

---

# 🔄 18. Access-Order LinkedHashMap

This is an interesting feature.

LinkedHashMap can maintain access order instead of insertion order.

### Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        LinkedHashMap<Integer, String> map =
            new LinkedHashMap<>(
                16,
                0.75f,
                true
            );

        map.put(101, "Aman");

        map.put(102, "Rahul");

        map.put(103, "Sneha");

        map.get(101);

        System.out.println(map);

    }

}
```

Output:

```text
{102=Rahul, 103=Sneha, 101=Aman}
```

Why?

Because accessing key 101 moved its entry to the most recently accessed position.

### Constructor

```java
new LinkedHashMap<>(
    initialCapacity,
    loadFactor,
    accessOrder
);
```

If:

```java
accessOrder = true
```

The map maintains access order.

### Practical Application

This feature can be used to implement an LRU cache.

LRU means:

**Least Recently Used.**

We will build one later in this chapter.

---

# 🌳 PART D — TREEMAP

# 🧸 19. What Is TreeMap?

Imagine a dictionary.

Words are arranged in sorted order.

You can quickly navigate to:

- The first word.
- The last word.
- The next word.
- The previous word.

Java provides:

```java
TreeMap<K, V>
```

### Definition

TreeMap is a NavigableMap implementation that maintains mappings in sorted key order.

It is backed by a tree-based structure, typically a Red-Black Tree.

### Characteristics

- Unique keys.
- Values can be duplicated.
- Keys remain sorted.
- Basic operations are O(log n).
- Supports range and navigation operations.
- Natural ordering or Comparator.
- Does not allow null keys with natural ordering.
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

Even though we inserted 103 first, keys are sorted.

---

# 🌲 20. What Is a Binary Search Tree?

Before understanding TreeMap, let's understand Binary Search Tree.

A Binary Search Tree is a binary tree where:

- Left subtree keys are smaller.
- Right subtree keys are larger.

Example:

```text
          50
         /  \
       30    70
      / \    / \
    20  40  60  80
```

Searching for 60:

```text
60 < 50? No.

60 > 50? Yes.

Move right.

60 < 70? Yes.

Move left.

Found 60.
```

A balanced BST supports O(log n) operations.

But an ordinary BST can become unbalanced.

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

This resembles a linked list.

Search can degrade to O(n).

We need balancing.

---

# ⚖️ 21. What Is a Red-Black Tree?

A Red-Black Tree is a self-balancing Binary Search Tree.

TreeMap uses this kind of structure in standard Java implementations.

### Main Properties

A Red-Black Tree follows these rules:

1. Every node is either red or black.
2. The root is black.
3. Null leaves are treated as black.
4. A red node cannot have a red child.
5. Every path from a node to its descendant null leaves contains the same number of black nodes.

These properties keep the tree approximately balanced.

### Why Is It Useful?

It prevents the tree from becoming extremely skewed.

Therefore:

```text
Search   → O(log n)

Insert   → O(log n)

Delete   → O(log n)
```

### Simplified Visual

```text
             50
           /    \
         30      70
        /  \    /  \
      20   40  60   80
```

### Rotations

When tree balance needs adjustment, the implementation may use:

- Left rotation.
- Right rotation.
- Recoloring.

You do not manually perform these operations when using TreeMap.

The implementation handles them.

---

# 🔍 22. Important TreeMap Methods

TreeMap provides useful navigation methods.

| Method | Purpose |
|---|---|
| firstKey() | Smallest key |
| lastKey() | Largest key |
| lowerKey(k) | Greatest key strictly less than k |
| higherKey(k) | Smallest key strictly greater than k |
| floorKey(k) | Greatest key less than or equal to k |
| ceilingKey(k) | Smallest key greater than or equal to k |
| firstEntry() | First mapping |
| lastEntry() | Last mapping |
| pollFirstEntry() | Remove and return first mapping |
| pollLastEntry() | Remove and return last mapping |
| headMap() | View mappings below a boundary |
| tailMap() | View mappings from a boundary |
| subMap() | View mappings within a range |
| descendingMap() | Reverse-order view |

### Practical Example

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        TreeMap<Integer, String> students =
            new TreeMap<>();

        students.put(101, "Aman");

        students.put(102, "Rahul");

        students.put(103, "Sneha");

        students.put(104, "Priya");

        System.out.println(
            students.firstKey()
        );

        System.out.println(
            students.lastKey()
        );

        System.out.println(
            students.higherKey(102)
        );

        System.out.println(
            students.lowerKey(103)
        );

    }

}
```

Output:

```text
101

104

103

102
```

### Dry Run

```java
students.higherKey(102);
```

Find the smallest key strictly greater than 102.

Answer:

```text
103
```

```java
students.floorKey(102);
```

Find the greatest key less than or equal to 102.

Answer:

```text
102
```

---

# ⚖️ 23. HashMap vs LinkedHashMap vs TreeMap

| Feature | HashMap | LinkedHashMap | TreeMap |
|---|---|---|---|
| Ordering | No guarantee | Insertion/access order | Sorted keys |
| Basic operation | Expected O(1) | Expected O(1) | O(log n) |
| Null key | One allowed | One allowed | Not with natural ordering |
| Null values | Allowed | Allowed | Allowed |
| Duplicate keys | No | No | No |
| Internal structure | Hash table | Hash table + linked ordering | Red-Black Tree |
| Main use | Fast lookup | Predictable order | Sorted navigation |

### Selection Example

Requirement:

"Find student by roll number quickly."

Use:

```java
HashMap<Integer, Student>
```

Requirement:

"Maintain student registration order."

Use:

```java
LinkedHashMap<Integer, Student>
```

Requirement:

"Maintain students in ascending roll-number order."

Use:

```java
TreeMap<Integer, Student>
```

---

# 🔄 PART E — MAP TRAVERSAL & ITERATORS

# 🧸 24. What Is Map Traversal?

Traversal means visiting elements one by one.

For a Map, we can traverse:

1. Keys.
2. Values.
3. Key-value entries.

Java provides three important methods:

```java
keySet()
```

```java
values()
```

```java
entrySet()
```

---

# 🔑 25. Traversing Keys Using keySet()

Example:

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        Map<Integer, String> students =
            new HashMap<>();

        students.put(101, "Aman");

        students.put(102, "Rahul");

        students.put(103, "Sneha");

        for (Integer key : students.keySet()) {

            System.out.println(key);

        }

    }

}
```

Possible output:

```text
101

102

103
```

Order is not guaranteed.

### Explanation

```java
students.keySet()
```

Returns a Set view of the keys.

It is backed by the map, so changes to the map are reflected in the view and vice versa where supported.

---

# 📦 26. Traversing Values Using values()

Example:

```java
for (String value : students.values()) {

    System.out.println(value);

}
```

Possible output:

```text
Aman

Rahul

Sneha
```

### Explanation

```java
students.values()
```

Returns a Collection view of the values.

Values may contain duplicates.

---

# 🔗 27. Traversing Entries Using entrySet()

This is usually the most convenient approach when both keys and values are needed.

Example:

```java
for (Map.Entry<Integer, String> entry
        : students.entrySet()) {

    System.out.println(
        entry.getKey() + " → " +
        entry.getValue()
    );

}
```

Output:

```text
101 → Aman

102 → Rahul

103 → Sneha
```

### Important Methods

| Method | Purpose |
|---|---|
| getKey() | Get key |
| getValue() | Get value |
| setValue() | Replace value through entry |

### Why Is entrySet() Useful?

Instead of:

1. Traversing keys.
2. Looking up each value separately.

We obtain each key-value entry directly.

It is generally the preferred approach when both components are required.

---

# 🔁 28. Using Iterator with Map

Remember Iterator from Chapter 23?

Let's apply it to Map.

We cannot directly call:

```java
students.iterator();
```

Why?

Because Map does not implement Iterable.

But we can obtain an iterator from its collection views.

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

        Iterator<Map.Entry<Integer, String>> iterator =
            students.entrySet().iterator();

        while (iterator.hasNext()) {

            Map.Entry<Integer, String> entry =
                iterator.next();

            System.out.println(
                entry.getKey() + " → " +
                entry.getValue()
            );

        }

    }

}
```

### Important

Map itself does not provide an Iterator.

Its views provide iteration support.

---

# 🗑️ 29. Removing Map Entries During Iteration

Suppose you want to remove a student whose roll number is 102.

Avoid structurally modifying the map directly inside a normal iteration loop.

Use Iterator.remove().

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

        Iterator<Map.Entry<Integer, String>> iterator =
            students.entrySet().iterator();

        while (iterator.hasNext()) {

            Map.Entry<Integer, String> entry =
                iterator.next();

            if (entry.getKey() == 102) {

                iterator.remove();

            }

        }

        System.out.println(students);

    }

}
```

Output:

```text
{101=Aman, 103=Sneha}
```

### Why Does It Work?

The iterator performs the removal in a way supported by the underlying collection view.

This avoids the common fail-fast modification problem.

---

# ⚖️ PART F — COMPARABLE & COMPARATOR

# 🧸 30. Why Do We Need Sorting?

Imagine your college has:

| Student | Marks |
|---|---:|
| Aman | 80 |
| Rahul | 95 |
| Sneha | 85 |
| Priya | 90 |

You want to sort students by marks.

But Java doesn't automatically know which field represents your preferred sorting rule.

You must define how two objects should be compared.

Java provides two important interfaces:

```java
Comparable<T>
```

and:

```java
Comparator<T>
```

---

# 🧠 31. What Is Comparable?

### Definition

Comparable is an interface used by a class to define its natural ordering.

It provides:

```java
compareTo()
```

### Syntax

```java
class Student implements Comparable<Student> {

    @Override
    public int compareTo(Student other) {

        // Comparison logic

    }

}
```

### How Does compareTo() Work?

It returns:

| Result | Meaning |
|---|---|
| Negative | Current object comes before other |
| Zero | Objects are equal according to this ordering |
| Positive | Current object comes after other |

### Example

Suppose students should be sorted by marks in ascending order.

```java
class Student implements Comparable<Student> {

    String name;

    int marks;

    Student(String name, int marks) {

        this.name = name;

        this.marks = marks;

    }

    @Override
    public int compareTo(Student other) {

        return Integer.compare(
            this.marks,
            other.marks
        );

    }

    @Override
    public String toString() {

        return name + " - " + marks;

    }

}
```

### Main Program

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<Student> students =
            new ArrayList<>();

        students.add(new Student("Aman", 80));

        students.add(new Student("Rahul", 95));

        students.add(new Student("Sneha", 85));

        Collections.sort(students);

        for (Student student : students) {

            System.out.println(student);

        }

    }

}
```

Output:

```text
Aman - 80

Sneha - 85

Rahul - 95
```

### Dry Run

Compare:

```text
Aman = 80

Rahul = 95
```

```java
Integer.compare(80, 95)
```

Result:

```text
Negative
```

Therefore, Aman comes before Rahul.

---

# 🔄 32. Reverse Natural Ordering

What if we want highest marks first?

Change the comparison:

```java
@Override
public int compareTo(Student other) {

    return Integer.compare(
        other.marks,
        this.marks
    );

}
```

Now output becomes:

```text
Rahul - 95

Sneha - 85

Aman - 80
```

### Important

Avoid writing:

```java
return this.marks - other.marks;
```

Why?

Because subtraction can overflow for extreme integer values.

Prefer:

```java
Integer.compare(
    this.marks,
    other.marks
);
```

---

# ⚖️ 33. What Is Comparator?

Imagine the same Student class.

Today you want sorting by marks.

Tomorrow by name.

Next week by roll number.

Should you keep changing the Student class every time?

No!

Java provides Comparator.

### Definition

Comparator is an interface used to define an external comparison strategy for objects.

It provides:

```java
compare(a, b)
```

### Syntax

```java
Comparator<Student> comparator =
    (a, b) -> Integer.compare(
        a.marks,
        b.marks
    );
```

### Example — Sort by Name

```java
import java.util.*;

class Student {

    String name;

    int marks;

    Student(String name, int marks) {

        this.name = name;

        this.marks = marks;

    }

    @Override
    public String toString() {

        return name + " - " + marks;

    }

}

public class Main {

    public static void main(String[] args) {

        List<Student> students =
            new ArrayList<>();

        students.add(new Student("Rahul", 95));

        students.add(new Student("Aman", 80));

        students.add(new Student("Sneha", 85));

        students.sort(
            Comparator.comparing(
                student -> student.name
            )
        );

        for (Student student : students) {

            System.out.println(student);

        }

    }

}
```

Output:

```text
Aman - 80

Rahul - 95

Sneha - 85
```

---

# 🧪 34. Multiple Sorting Strategies

Let's create different comparators.

### Sort by Marks

```java
Comparator<Student> byMarks =
    Comparator.comparingInt(
        student -> student.marks
    );
```

### Sort by Name

```java
Comparator<Student> byName =
    Comparator.comparing(
        student -> student.name
    );
```

### Sort by Marks Descending

```java
Comparator<Student> marksDescending =
    Comparator.comparingInt(
        (Student student) -> student.marks
    ).reversed();
```

### Sort by Name, Then Marks

```java
Comparator<Student> nameThenMarks =
    Comparator.comparing(
        (Student student) -> student.name
    ).thenComparingInt(
        student -> student.marks
    );
```

### Use Them

```java
students.sort(byMarks);

students.sort(byName);

students.sort(marksDescending);

students.sort(nameThenMarks);
```

Each sorting strategy is independent.

---

# ⚖️ 35. Comparable vs Comparator

Very important for AKTU examinations and interviews.

| Comparable | Comparator |
|---|---|
| Defines natural ordering | Defines alternative ordering |
| Uses compareTo() | Uses compare() |
| Implemented by the class | Usually supplied separately |
| Typically one natural ordering | Multiple strategies possible |
| java.lang | java.util |
| Used by Collections.sort(list) when no Comparator is supplied | Used by sort(list, comparator) |

### Example

Comparable:

```java
class Student implements Comparable<Student>
```

Comparator:

```java
Comparator<Student> byMarks =
    (a, b) -> Integer.compare(
        a.marks,
        b.marks
    );
```

### Important Engineering Note

A comparison strategy should obey its ordering contract.

For example, it should be:

- Consistent in its results.
- Antisymmetric in sign.
- Transitive.
- Consistent when comparing equal elements.

In TreeMap and TreeSet, the comparison result also determines whether two keys/elements occupy the same ordering position.

If compare() returns zero, TreeMap treats the keys as equivalent for map-key purposes, even if equals() says they are different.

This can cause surprising data loss if comparison logic is poorly designed.

---

# 🌳 36. Using Comparator with TreeMap

TreeMap sorts keys.

But what if keys are custom objects?

You must provide a natural ordering or a Comparator.

### Example

```java
import java.util.*;

class Student {

    int rollNumber;

    String name;

    Student(int rollNumber, String name) {

        this.rollNumber = rollNumber;

        this.name = name;

    }

    @Override
    public String toString() {

        return rollNumber + " - " + name;

    }

}

public class Main {

    public static void main(String[] args) {

        Comparator<Student> byRoll =
            Comparator.comparingInt(
                student -> student.rollNumber
            );

        TreeMap<Student, String> students =
            new TreeMap<>(byRoll);

        students.put(
            new Student(103, "Sneha"),
            "CSE"
        );

        students.put(
            new Student(101, "Aman"),
            "CSE"
        );

        students.put(
            new Student(102, "Rahul"),
            "IT"
        );

        System.out.println(students);

    }

}
```

The TreeMap arranges keys by roll number.

### Important

If the Comparator returns zero for two different Student objects, TreeMap treats them as the same key according to its ordering.

In this example, roll numbers should be unique.

---

# ⚡ PART G — CONCURRENCY

# 🧸 37. What Is ConcurrentHashMap?

Imagine a shopping application.

Thousands of users are accessing shared product information.

Multiple threads may read and update data simultaneously.

Using an ordinary HashMap without proper synchronization can lead to unsafe concurrent behavior.

Java provides:

```java
ConcurrentHashMap<K, V>
```

### Definition

ConcurrentHashMap is a thread-safe implementation of the ConcurrentMap interface designed for concurrent access.

### Characteristics

- Supports concurrent access.
- Does not permit null keys.
- Does not permit null values.
- Supports atomic operations such as putIfAbsent().
- Provides weakly consistent iterators.
- Does not use one global lock for every ordinary operation in modern implementations.

### Example

```java
import java.util.concurrent.*;

public class Main {

    public static void main(String[] args) {

        ConcurrentHashMap<Integer, String> students =
            new ConcurrentHashMap<>();

        students.put(101, "Aman");

        students.put(102, "Rahul");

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

### Why Not HashMap?

HashMap is not designed for unsynchronized concurrent modification by multiple threads.

ConcurrentHashMap is specifically designed for concurrent access.

### Important

Thread-safe individual Map operations do not automatically make an arbitrary multi-step business operation atomic.

For complex operations, use suitable atomic methods or additional synchronization.

---

# 🧠 38. Atomic Map Operations

Consider:

```java
if (!map.containsKey(101)) {

    map.put(101, "Aman");

}
```

With concurrent threads, another thread might insert the key between the check and insertion.

This is a race condition.

Instead, use:

```java
map.putIfAbsent(101, "Aman");
```

With ConcurrentHashMap, this operation is atomic.

### Other Useful Operations

```java
computeIfAbsent()
```

```java
computeIfPresent()
```

```java
compute()
```

```java
merge()
```

### Example — Word Frequency Counter

```java
import java.util.concurrent.*;

public class Main {

    public static void main(String[] args) {

        ConcurrentHashMap<String, Integer> frequency =
            new ConcurrentHashMap<>();

        String[] words = {
            "java",
            "python",
            "java",
            "c",
            "java",
            "python"
        };

        for (String word : words) {

            frequency.merge(
                word,
                1,
                Integer::sum
            );

        }

        System.out.println(frequency);

    }

}
```

Possible output:

```text
{java=3, python=2, c=1}
```

### Why merge()?

It:

1. Inserts 1 if the key is absent.
2. Adds 1 to the existing count if present.

With ConcurrentHashMap, merge() performs the mapping update atomically for that key.

---

# 💾 PART H — LRU CACHE

# 🧸 39. What Is a Cache?

Imagine you visit a website.

You open the same page repeatedly.

Instead of loading everything from scratch every time, the application may temporarily store frequently needed information.

This is called caching.

### Definition

A cache is a temporary storage mechanism used to improve access speed by keeping frequently or recently used data readily available.

### What Is LRU?

LRU means:

**Least Recently Used.**

When the cache becomes full, remove the item that has not been accessed for the longest time.

### Example

Cache capacity:

```text
3
```

Access sequence:

```text
A → B → C → A → D
```

Initially:

```text
[A, B, C]
```

Access A:

```text
[B, C, A]
```

Access D:

The cache is full.

B is least recently used.

Remove B.

Final cache:

```text
[C, A, D]
```

### How Can Java Implement LRU?

LinkedHashMap provides access-order functionality.

It also provides:

```java
removeEldestEntry()
```

This can be used to implement a simple LRU cache.

---

# 🧪 40. LRU Cache Practical Program

```java
import java.util.*;

class LRUCache<K, V> extends LinkedHashMap<K, V> {

    private final int capacity;

    LRUCache(int capacity) {

        super(16, 0.75f, true);

        if (capacity <= 0) {

            throw new IllegalArgumentException(
                "Capacity must be positive"
            );

        }

        this.capacity = capacity;

    }

    @Override
    protected boolean removeEldestEntry(
        Map.Entry<K, V> eldest
    ) {

        return size() > capacity;

    }

}

public class Main {

    public static void main(String[] args) {

        LRUCache<Integer, String> cache =
            new LRUCache<>(3);

        cache.put(1, "A");

        cache.put(2, "B");

        cache.put(3, "C");

        System.out.println(cache);

        cache.get(1);

        cache.put(4, "D");

        System.out.println(cache);

    }

}
```

Output:

```text
{1=A, 2=B, 3=C}

{3=C, 1=A, 4=D}
```

### Dry Run

Initial:

```text
{1=A, 2=B, 3=C}
```

Access:

```java
cache.get(1);
```

Access order becomes:

```text
2 → 3 → 1
```

Insert:

```java
cache.put(4, "D");
```

Capacity exceeded.

Least recently used entry:

```text
2=B
```

It is removed.

Final:

```text
{3=C, 1=A, 4=D}
```

### Important Engineering Limitation

This simple LRU implementation is not thread-safe.

A production cache may need:

- Concurrency control.
- Expiration policies.
- Memory limits.
- Metrics.
- Cache invalidation.
- Persistence or distributed coordination.

A LinkedHashMap-based LRU cache is a useful learning implementation, not a complete distributed caching system.

---

# 🏢 PART I — HYPOTHETICAL INDUSTRY REALITY CHECK

# 🚀 41. Industry Scenario — College Student Database API

Imagine a software company is building a college management backend.

The API must support:

```text
POST   /students

GET    /students/{rollNumber}

GET    /students

DELETE /students/{rollNumber}
```

The development team needs an in-memory repository for the first prototype.

### Problem

A developer uses an ArrayList and searches through every student.

For every lookup:

```text
Student 1 → Check

Student 2 → Check

Student 3 → Check

...

Student 5000 → Check
```

This requires O(n) lookup.

### Root Cause

The data structure is not optimized for the application's main access pattern.

### Engineering Solution

Use HashMap.

```java
Map<Integer, Student> students =
    new HashMap<>();
```

The roll number becomes the key.

The Student object becomes the value.

### Step 1 — Student Model

```java
class Student {

    private final int rollNumber;

    private final String name;

    private final String department;

    Student(
        int rollNumber,
        String name,
        String department
    ) {

        this.rollNumber = rollNumber;

        this.name = name;

        this.department = department;

    }

    public int getRollNumber() {

        return rollNumber;

    }

    public String getName() {

        return name;

    }

    public String getDepartment() {

        return department;

    }

    @Override
    public String toString() {

        return rollNumber + " - " +
               name + " - " +
               department;

    }

}
```

### Step 2 — Repository

```java
import java.util.*;

class StudentRepository {

    private final Map<Integer, Student> students =
        new HashMap<>();

    public boolean add(Student student) {

        if (student == null) {

            throw new IllegalArgumentException(
                "Student cannot be null"
            );

        }

        int id = student.getRollNumber();

        if (students.containsKey(id)) {

            return false;

        }

        students.put(id, student);

        return true;

    }

    public Student findById(int id) {

        return students.get(id);

    }

    public boolean delete(int id) {

        return students.remove(id) != null;

    }

    public List<Student> findAll() {

        return new ArrayList<>(
            students.values()
        );

    }

}
```

### Step 3 — Application

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        StudentRepository repository =
            new StudentRepository();

        repository.add(
            new Student(101, "Aman", "CSE")
        );

        repository.add(
            new Student(102, "Rahul", "IT")
        );

        repository.add(
            new Student(103, "Sneha", "CSE")
        );

        System.out.println(
            repository.findById(101)
        );

        System.out.println(
            repository.findAll()
        );

    }

}
```

Output:

```text
101 - Aman - CSE

[101 - Aman - CSE,
 102 - Rahul - IT,
 103 - Sneha - CSE]
```

### Why HashMap?

Because the main access pattern is:

```text
Roll Number → Student
```

This is a natural key-value relationship.

### Testing Strategy

Test:

1. Add a student.
2. Add a duplicate roll number.
3. Search for an existing student.
4. Search for a missing student.
5. Delete a student.
6. Delete a missing student.
7. Retrieve all students.
8. Reject null student input.
9. Verify sorting separately from storage.
10. Test large datasets.

### Trade-Offs

HashMap provides expected O(1) lookup under suitable hash distribution.

However:

- Iteration order is unspecified.
- Data is stored only in memory.
- Data disappears after application restart.
- It is not automatically thread-safe.
- Real production systems need persistent storage.

### Career Connection

This design introduces concepts used in:

- Java backend development.
- REST APIs.
- Repository patterns.
- Android data layers.
- Database indexing.
- Caching systems.
- Enterprise applications.

---

# ⚠️ PART J — COMMON MISTAKES

# 🧯 42. Common Beginner Mistakes

### Mistake 1 — Assuming HashMap Is Sorted

Wrong:

```text
HashMap sorts keys automatically.
```

Correct:

HashMap does not guarantee ordering.

Use TreeMap for sorted keys.

### Mistake 2 — Assuming LinkedHashMap Is Always Sorted

It maintains insertion order by default, not sorted order.

### Mistake 3 — Overriding equals() Without hashCode()

This violates the equality/hash contract.

### Mistake 4 — Using Mutable HashMap Keys

Changing key fields used in hashing can make entries difficult to retrieve.

### Mistake 5 — Confusing Comparable and Comparator

Comparable:

```java
compareTo()
```

Comparator:

```java
compare()
```

### Mistake 6 — Using Subtraction for Comparisons

Avoid:

```java
return a.marks - b.marks;
```

Prefer:

```java
return Integer.compare(
    a.marks,
    b.marks
);
```

### Mistake 7 — Assuming Map Is Iterable

Map does not implement Iterable.

Use:

```java
map.entrySet().iterator();
```

### Mistake 8 — Modifying Map During Enhanced For Iteration

This can cause ConcurrentModificationException.

Use the iterator's remove() method or an appropriate Map operation.

### Mistake 9 — Assuming ConcurrentHashMap Makes Every Workflow Atomic

Individual operations may be atomic, but a multi-operation business transaction may require additional coordination.

### Mistake 10 — Assuming TreeMap Uses Hashing

TreeMap uses sorted tree-based ordering.

It does not use HashMap's hashing mechanism.

---

# 🧰 PART K — PROFESSIONAL CODING PRACTICES

# 🛠️ 43. Senior Developer Rules

1. Prefer interfaces over implementation types.

```java
Map<Integer, Student> students =
    new HashMap<>();
```

2. Use immutable keys where possible.

3. Override equals() and hashCode() consistently.

4. Choose HashMap for lookup-oriented key-value storage.

5. Choose LinkedHashMap when predictable encounter order matters.

6. Choose TreeMap when sorted keys and navigation are required.

7. Use entrySet() when both keys and values are needed.

8. Use ConcurrentHashMap for suitable concurrent access patterns.

9. Do not assume iteration order unless the implementation guarantees it.

10. Keep comparison logic consistent.

11. Avoid null mappings unless they are genuinely needed.

12. Test collision and equality behavior.

13. Do not assume an in-memory Map is a database.

14. Measure performance using realistic data.

15. Document the reason behind non-obvious data-structure choices.

---

# 🎓 PART L — AKTU SEMESTER EXAM PREPARATION

# 📖 44. Important 2-Mark Questions

1. Define Map.
2. What is a key-value pair?
3. What is HashMap?
4. Define hashing.
5. What is a hash collision?
6. What is hashCode()?
7. What is equals()?
8. What is LinkedHashMap?
9. What is TreeMap?
10. What is a Red-Black Tree?
11. What is NavigableMap?
12. What is ConcurrentHashMap?
13. Define Comparable.
14. Define Comparator.
15. What is compareTo()?
16. What is compare()?
17. What is an LRU cache?
18. What is access-order LinkedHashMap?
19. What is load factor?
20. What is a HashMap threshold?

# 📖 45. Important 5-Mark Questions

1. Explain the Map interface.
2. Explain HashMap with an example.
3. Explain the internal working of HashMap.
4. Explain hashing and collisions.
5. Explain equals() and hashCode() contracts.
6. Explain HashMap resizing.
7. Explain LinkedHashMap.
8. Explain TreeMap.
9. Differentiate HashMap, LinkedHashMap and TreeMap.
10. Explain Map traversal.
11. Explain keySet(), values() and entrySet().
12. Explain Iterator with Map.
13. Explain Comparable.
14. Explain Comparator.
15. Differentiate Comparable and Comparator.
16. Explain ConcurrentHashMap.
17. Explain LRU cache.

# 📖 46. Important 10-Mark Questions

1. Explain the Map interface and its implementation hierarchy with a diagram.
2. Explain HashMap internal working with hashing and collision handling.
3. Explain the equals() and hashCode() contract with an example.
4. Explain HashMap capacity, load factor and resizing.
5. Explain LinkedHashMap and its ordering behavior.
6. Explain TreeMap and Red-Black Tree.
7. Differentiate HashMap, LinkedHashMap and TreeMap.
8. Explain Map traversal using keySet(), values() and entrySet().
9. Explain Comparable and Comparator with suitable programs.
10. Explain ConcurrentHashMap and its applications.
11. Implement an LRU cache using LinkedHashMap.
12. Design a Student Management System using Map.

### AKTU Answer-Writing Strategy

For HashMap:

1. Definition.
2. Characteristics.
3. Hashing.
4. Bucket calculation.
5. Collision handling.
6. Internal diagram.
7. Example.
8. Complexity.

For TreeMap:

1. Definition.
2. Red-Black Tree.
3. Sorted ordering.
4. Navigation methods.
5. Program.
6. Complexity.

For Comparable vs Comparator:

1. Definitions.
2. Methods.
3. Difference table.
4. Program using Comparable.
5. Program using Comparator.
6. Applications.

---

# 🧪 PART M — INTERNSHIP ASSIGNMENTS

# 🟢 47. Beginner Assignment — Student Lookup System

Create a program using HashMap.

Requirements:

1. Store 10 student records.
2. Use roll number as key.
3. Use student name as value.
4. Search by roll number.
5. Update a student's name.
6. Delete a record.
7. Display all entries.
8. Handle missing keys.

Skills tested:

- Map.
- HashMap.
- put().
- get().
- remove().
- containsKey().
- entrySet().

---

# 🟡 48. Intermediate Assignment — Student Sorting System

Create a Student class.

Fields:

```java
int rollNumber;

String name;

int marks;
```

Requirements:

1. Store students in ArrayList.
2. Implement Comparable using marks.
3. Sort by marks ascending.
4. Create Comparator for marks descending.
5. Create Comparator for alphabetical name sorting.
6. Create Comparator for roll number.
7. Compare the results.

Skills tested:

- Comparable.
- Comparator.
- Collections.sort().
- List.sort().
- Lambda expressions.

---

# 🔴 49. Engineering Challenge — Student Database Engine

Build a complete in-memory Student Database.

Requirements:

1. Use HashMap for student lookup.
2. Use LinkedHashMap to preserve registration order.
3. Use TreeMap to maintain sorted roll numbers.
4. Use Comparator to sort students by marks.
5. Implement safe record deletion.
6. Implement duplicate ID protection.
7. Implement searching.
8. Implement record updates.
9. Implement an LRU cache for recent lookups.
10. Write unit tests.
11. Explain time complexity.
12. Document the choice of every collection.

### Expected Architecture

```text
         STUDENT DATABASE ENGINE
                    |
       ┌────────────┼────────────┐
       |            |            |
    HashMap     LinkedHashMap   TreeMap
       |            |            |
   Fast Lookup  Registration   Sorted IDs
                 Order
                    |
                Comparator
                    |
               Sorting Logic
                    |
                LRU Cache
                    |
               Recent Search
```

---

# 🧠 PART N — FINAL KNOWLEDGE CHECK

Try answering without looking at the notes.

### Map Fundamentals

1. What is Map?
2. What is a key-value pair?
3. Can Map contain duplicate keys?
4. Can Map contain duplicate values?
5. Is Map a subtype of Collection?
6. Explain important Map methods.
7. Differentiate get() and getOrDefault().
8. Explain putIfAbsent().

### HashMap

9. What is HashMap?
10. What is hashing?
11. What is hashCode()?
12. What is a bucket?
13. What is collision?
14. How does HashMap handle collisions?
15. Explain equals() and hashCode().
16. What is load factor?
17. What is capacity?
18. What is threshold?
19. Explain resizing.
20. Why should keys preferably be immutable?

### LinkedHashMap and TreeMap

21. What is LinkedHashMap?
22. What is access-order LinkedHashMap?
23. What is TreeMap?
24. What is a Binary Search Tree?
25. What is a Red-Black Tree?
26. What is NavigableMap?
27. Differentiate HashMap and TreeMap.

### Traversal

28. Explain keySet().
29. Explain values().
30. Explain entrySet().
31. How can you traverse Map using Iterator?
32. How can you safely remove entries during traversal?

### Sorting

33. What is Comparable?
34. What is Comparator?
35. Differentiate compareTo() and compare().
36. Explain multiple sorting strategies.
37. Why should subtraction be avoided in comparison logic?
38. How does TreeMap use Comparator?

### Concurrency and Engineering

39. What is ConcurrentHashMap?
40. Why does HashMap need synchronization in shared concurrent access?
41. What is an LRU cache?
42. How can LinkedHashMap implement LRU?
43. Why is a simple in-memory repository not a production database?
44. Which Map implementation should be selected for sorted keys?
45. Which Map implementation should be selected for insertion order?

---

# 🏁 50. Internship Day 25 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Map | Understand key-value storage |
| HashMap | Understand hash-based lookup |
| Hashing | Explain hash codes |
| Collision | Explain collision handling |
| equals() | Define logical equality |
| hashCode() | Follow equality contract |
| Capacity | Understand table size |
| Load Factor | Understand resizing threshold |
| LinkedHashMap | Preserve encounter order |
| Access Order | Understand LRU behavior |
| TreeMap | Maintain sorted keys |
| Red-Black Tree | Understand self-balancing |
| NavigableMap | Perform key navigation |
| keySet() | Traverse keys |
| values() | Traverse values |
| entrySet() | Traverse mappings |
| Iterator | Safely traverse and remove |
| Comparable | Define natural ordering |
| Comparator | Define alternative ordering |
| ConcurrentHashMap | Understand concurrent maps |
| LRU Cache | Build basic cache logic |
| Repository | Design reusable storage layer |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned that Map is not just another collection.

It is a fundamental way to represent relationships between data.

Remember these examples:

### HashMap

```java
Map<Integer, String> students =
    new HashMap<>();
```

### LinkedHashMap

```java
Map<Integer, String> students =
    new LinkedHashMap<>();
```

### TreeMap

```java
Map<Integer, String> students =
    new TreeMap<>();
```

### ConcurrentHashMap

```java
Map<Integer, String> students =
    new ConcurrentHashMap<>();
```

### Comparable

```java
class Student implements Comparable<Student>
```

### Comparator

```java
Comparator<Student> byMarks =
    Comparator.comparingInt(
        student -> student.marks
    );
```

### Map Traversal

```java
for (Map.Entry<Integer, String> entry :
        students.entrySet()) {

    System.out.println(
        entry.getKey() + " " +
        entry.getValue()
    );

}
```

---

# 🧠 Senior Engineer's Final Advice

A beginner says:

"I need to store student records."

A programmer says:

"I will use HashMap."

An engineer asks:

- What uniquely identifies a student?
- Is the key immutable?
- Are equals() and hashCode() consistent?
- Do we need insertion order?
- Do we need sorted keys?
- Will multiple threads access the data?
- Is the data persistent?
- What happens when the cache becomes full?
- How will the system behave with millions of records?

**The real skill is not knowing how to use HashMap. It is understanding why HashMap is the correct choice for a particular problem.**

That is the mindset of a software engineer. 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 26 — Lambda Expressions & Functional Interfaces

Next, we will enter the world of functional programming in Java.

### Upcoming Topics

1. What is functional programming?
2. What is a functional interface?
3. @FunctionalInterface annotation.
4. Lambda expressions.
5. Lambda syntax.
6. Parameters and return values.
7. Multiple parameters.
8. Block lambdas.
9. Method references.
10. Built-in functional interfaces.
11. Predicate.
12. Function.
13. Consumer.
14. Supplier.
15. BiFunction.
16. UnaryOperator and BinaryOperator.
17. Lambda with Collections.
18. Comparator using Lambda.
19. Variable capture and effectively final variables.
20. Practical industry use cases.

**Next mission: Make Java code shorter, cleaner and smarter using Lambda Expressions!** 😂⚡
