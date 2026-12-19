
# Chapter 27 — Stream API, Method References & Optional

### ☕ Java Programming Internship — Day 27

**Role:** Junior Java Developer Intern  
**Department:** Java Data Processing & Functional Programming  
**Difficulty:** Beginner → Intermediate → Engineering Challenge

---

# 🎯 1. Learning Objectives

By the end of this chapter, you will understand:

| No. | Topic |
|---|---|
| 1 | What is Stream API? |
| 2 | Why Stream API is needed |
| 3 | Collection vs Stream |
| 4 | Stream Architecture |
| 5 | Creating Streams |
| 6 | Intermediate Operations |
| 7 | Terminal Operations |
| 8 | filter() |
| 9 | map() |
| 10 | flatMap() |
| 11 | distinct() |
| 12 | sorted() |
| 13 | limit() and skip() |
| 14 | peek() |
| 15 | reduce() |
| 16 | collect() |
| 17 | Collectors |
| 18 | Grouping and Partitioning |
| 19 | Primitive Streams |
| 20 | Lazy Evaluation |
| 21 | Short-Circuit Operations |
| 22 | Parallel Streams |
| 23 | Method References |
| 24 | Optional |
| 25 | Creating Optional Objects |
| 26 | Optional Methods |
| 27 | NullPointerException Prevention |
| 28 | Industry-Level Data Processing |

---

# 🧸 PART A — UNDERSTANDING STREAM API

# 2. What Is Stream API?

Imagine tumhare paas ek basket hai. 🧺

Usmein fruits hain:

```text
🍎 Apple
🍌 Banana
🍊 Orange
🍇 Grapes
🍎 Apple
🍌 Banana
```

Ab manager bolta hai:

"Sirf Apple nikalo."

Tum ek-ek fruit check karoge.

```text
Apple   → Select
Banana  → Reject
Orange  → Reject
Grapes  → Reject
Apple   → Select
Banana  → Reject
```

Yahi basic filtering ka concept hai.

Java mein Stream API is type ke data-processing operations ko express karne ka ek modern way provide karti hai.

### Definition

The Stream API, introduced in Java 8, provides a functional approach to processing sequences of elements through operations such as filtering, mapping, sorting and reduction.

Simple language:

**Stream ek pipeline hai jisme hum data ko different operations se process karte hain.**

Example:

```java
numbers.stream()
       .filter(n -> n % 2 == 0)
       .forEach(System.out::println);
```

Iska meaning:

1. Collection se Stream banao.
2. Even numbers filter karo.
3. Selected numbers print karo.

### Important

Stream khud data store nahi karti.

Collection data store karti hai, jabki Stream us data ko process karne ka mechanism provide karti hai.

---

# 3. Why Do We Need Stream API?

Suppose tumhare paas numbers hain:

```java
List<Integer> numbers =
    List.of(10, 15, 20, 25, 30, 35, 40);
```

Requirement:

Print only numbers greater than 20.

### Traditional Approach

```java
for (Integer number : numbers) {

    if (number > 20) {

        System.out.println(number);

    }

}
```

Output:

```text
25
30
35
40
```

### Stream Approach

```java
numbers.stream()
       .filter(number -> number > 20)
       .forEach(System.out::println);
```

Output:

```text
25
30
35
40
```

Dono approaches correct hain.

But Stream API lets us describe the processing pipeline more declaratively.

### Advantages

1. Readable data-processing pipelines.
2. Functional-style operations.
3. Less repetitive iteration code.
4. Easy composition of transformations.
5. Built-in grouping and reduction operations.
6. Support for parallel processing.
7. Integration with Lambda Expressions and Method References.

### Important Warning

Stream API automatically faster nahi hoti.

A simple loop can sometimes perform better.

Use Stream API when it makes the logic clearer.

---

# 4. Collection vs Stream

Ye interview aur AKTU dono ke liye important hai.

| Collection | Stream |
|---|---|
| Stores elements | Processes elements |
| Data structure | Processing abstraction |
| Can be traversed multiple times | A stream can be consumed only once |
| Supports adding/removing where implementation allows | Does not provide collection-style add/remove operations |
| Data source | Processing pipeline |
| Can be eager in storing elements | Intermediate operations are generally lazy |

### Example

Collection:

```java
List<Integer> numbers =
    List.of(10, 20, 30);
```

Stream:

```java
Stream<Integer> stream =
    numbers.stream();
```

Here:

- `numbers` stores the elements.
- `stream` provides a way to process them.

### Important

A Stream is not necessarily backed by a Collection.

Streams can also be created from:

- Arrays.
- Files.
- Generated values.
- Ranges.
- Other data sources.

---

# 5. Stream Pipeline Architecture

A Stream pipeline has three major parts.

```text
          DATA SOURCE
               |
               ▼
       INTERMEDIATE OPERATIONS
               |
               ▼
          TERMINAL OPERATION
               |
               ▼
             RESULT
```

Let's understand each.

### 1. Source

Where does the data come from?

Example:

```java
List<Integer> numbers =
    List.of(1, 2, 3, 4, 5);
```

### 2. Intermediate Operations

Operations that transform or filter the stream.

Examples:

```java
filter()
map()
sorted()
distinct()
limit()
```

### 3. Terminal Operations

Operations that produce a result or side effect and consume the stream.

Examples:

```java
forEach()
collect()
reduce()
count()
min()
max()
```

### Complete Example

```java
List<Integer> numbers =
    List.of(1, 2, 3, 4, 5, 6);

List<Integer> result =
    numbers.stream()
           .filter(n -> n % 2 == 0)
           .map(n -> n * 10)
           .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[20, 40, 60]
```

Dry run:

| Original | Even? | Multiply by 10 |
|---:|---|---:|
| 1 | No | — |
| 2 | Yes | 20 |
| 3 | No | — |
| 4 | Yes | 40 |
| 5 | No | — |
| 6 | Yes | 60 |

Final result:

```text
[20, 40, 60]
```

---

# 🌊 PART B — CREATING STREAMS

# 6. Creating a Stream from a Collection

Most common method:

```java
collection.stream()
```

Example:

```java
List<String> names =
    List.of("Aman", "Rahul", "Sneha");

Stream<String> stream =
    names.stream();
```

Complete program:

```java
import java.util.*;
import java.util.stream.*;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            List.of("Aman", "Rahul", "Sneha");

        names.stream()
             .forEach(System.out::println);

    }

}
```

Output:

```text
Aman
Rahul
Sneha
```

---

# 7. Creating a Stream from an Array

Java provides:

```java
Arrays.stream()
```

Example:

```java
import java.util.*;
import java.util.stream.*;

public class Main {

    public static void main(String[] args) {

        int[] numbers = {10, 20, 30, 40};

        Arrays.stream(numbers)
              .forEach(System.out::println);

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

---

# 8. Creating a Stream Using Stream.of()

Example:

```java
Stream<String> names =
    Stream.of("Aman", "Rahul", "Sneha");
```

Complete:

```java
Stream.of(10, 20, 30, 40)
      .forEach(System.out::println);
```

---

# 9. Creating an Empty Stream

```java
Stream<String> empty =
    Stream.empty();
```

This creates a Stream containing zero elements.

Useful when a method needs to return a Stream but there is no data.

---

# 10. Creating Streams Using Stream.generate()

Suppose you want to generate repeated values.

```java
Stream<String> stream =
    Stream.generate(() -> "Hello");
```

This Stream is infinite.

So don't do this:

```java
Stream.generate(() -> "Hello")
      .forEach(System.out::println);
```

It will continue indefinitely.

Instead:

```java
Stream.generate(() -> "Hello")
      .limit(5)
      .forEach(System.out::println);
```

Output:

```text
Hello
Hello
Hello
Hello
Hello
```

### Important

`generate()` creates an infinite sequential Stream unless constrained by an operation such as `limit()`.

---

# 11. Creating Streams Using Stream.iterate()

Example:

```java
Stream<Integer> numbers =
    Stream.iterate(1, n -> n + 1);
```

This generates:

```text
1, 2, 3, 4, 5, 6, ...
```

Limit it:

```java
Stream.iterate(1, n -> n + 1)
      .limit(5)
      .forEach(System.out::println);
```

Output:

```text
1
2
3
4
5
```

### Java 9 Feature

Java 9 introduced an overloaded `iterate()` method with a predicate.

```java
Stream.iterate(
    1,
    n -> n <= 5,
    n -> n + 1
).forEach(System.out::println);
```

Output:

```text
1
2
3
4
5
```

This version stops when the predicate becomes false.

---

# 🛠️ PART C — INTERMEDIATE OPERATIONS

# 12. What Are Intermediate Operations?

Intermediate operations transform a Stream into another Stream.

Examples:

- filter()
- map()
- flatMap()
- distinct()
- sorted()
- limit()
- skip()
- peek()

Important characteristics:

1. They are generally lazy.
2. They return another Stream.
3. They can be chained.
4. They do not normally execute the pipeline by themselves.

Let's understand each operation.

---

# 13. filter() — The Security Guard 🛂

Imagine a school gate.

Rule:

Only students with marks >= 40 can enter.

`filter()` performs this kind of selection.

### Definition

The `filter()` operation selects elements that satisfy a given Predicate.

Syntax:

```java
stream.filter(condition)
```

### Example

```java
List<Integer> numbers =
    List.of(10, 20, 30, 40, 50, 60);

List<Integer> result =
    numbers.stream()
           .filter(n -> n >= 30)
           .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[30, 40, 50, 60]
```

### Dry Run

| Number | Condition n >= 30 | Result |
|---:|---|---|
| 10 | False | Rejected |
| 20 | False | Rejected |
| 30 | True | Selected |
| 40 | True | Selected |
| 50 | True | Selected |
| 60 | True | Selected |

### Important

`filter()` accepts a Predicate.

Remember Chapter 26?

```java
Predicate<Integer>
```

Exactly! Same concept.

---

# 14. map() — The Transformation Machine 🔄

Imagine a machine.

You insert numbers:

```text
1, 2, 3, 4
```

It multiplies every number by 2.

Output:

```text
2, 4, 6, 8
```

This is what `map()` does.

### Definition

The `map()` operation transforms each element of a Stream into another value.

Syntax:

```java
stream.map(transformation)
```

### Example

```java
List<Integer> numbers =
    List.of(1, 2, 3, 4, 5);

List<Integer> result =
    numbers.stream()
           .map(n -> n * 2)
           .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[2, 4, 6, 8, 10]
```

### String Transformation

```java
List<String> names =
    List.of("aman", "rahul", "sneha");

List<String> result =
    names.stream()
         .map(String::toUpperCase)
         .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[AMAN, RAHUL, SNEHA]
```

### Important

`map()` accepts a Function.

```java
Function<T, R>
```

Input type and output type can be different.

Example:

```java
Function<String, Integer> length =
    String::length;
```

A String is transformed into an Integer.

---

# 15. filter() vs map()

Very important distinction.

| filter() | map() |
|---|---|
| Selects elements | Transforms elements |
| Uses Predicate | Uses Function |
| Keeps or rejects an element | Produces a mapped value |
| Stream size may decrease | Normally preserves element count |

Example:

```java
List<Integer> numbers =
    List.of(1, 2, 3, 4, 5, 6);
```

Filtering:

```java
numbers.stream()
       .filter(n -> n > 3);
```

Conceptual result:

```text
4, 5, 6
```

Mapping:

```java
numbers.stream()
       .map(n -> n * 2);
```

Conceptual result:

```text
2, 4, 6, 8, 10, 12
```

Remember:

**filter = Choose**

**map = Change**

---

# 16. flatMap() — The Big Unpacking Machine 📦

This is one of the most important Stream API concepts.

Imagine you have three boxes.

```text
Box 1 → Apple, Banana

Box 2 → Orange, Grapes

Box 3 → Mango, Kiwi
```

You want all fruits in one list.

This is flattening.

### What Does flatMap() Do?

`flatMap()` transforms each element into a Stream and then flattens those resulting Streams into one Stream.

### Example

```java
List<List<Integer>> numbers =
    List.of(
        List.of(1, 2),
        List.of(3, 4),
        List.of(5, 6)
    );

List<Integer> result =
    numbers.stream()
           .flatMap(List::stream)
           .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[1, 2, 3, 4, 5, 6]
```

### Visual Explanation

Before:

```text
[
  [1, 2],
  [3, 4],
  [5, 6]
]
```

After flattening:

```text
[1, 2, 3, 4, 5, 6]
```

### map() vs flatMap()

Using map:

```java
List<List<Integer>> result =
    numbers.stream()
           .map(list -> list)
           .collect(Collectors.toList());
```

Nested structure remains.

Using flatMap:

```java
List<Integer> result =
    numbers.stream()
           .flatMap(List::stream)
           .collect(Collectors.toList());
```

Nested structure is flattened.

### Real-Life Example

An online shopping application:

```text
Customer 1 → Product A, Product B

Customer 2 → Product C, Product D

Customer 3 → Product E
```

To obtain all products:

```java
List<Product> allProducts =
    customers.stream()
             .flatMap(
                 customer -> customer.getProducts().stream()
             )
             .collect(Collectors.toList());
```

---

# 17. distinct() — Duplicate Police 👮

Suppose:

```java
List<Integer> numbers =
    List.of(1, 2, 2, 3, 3, 4, 4, 5);
```

You want unique values.

```java
List<Integer> result =
    numbers.stream()
           .distinct()
           .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[1, 2, 3, 4, 5]
```

### Important

For objects, `distinct()` uses `equals()` to determine whether elements are equal.

Therefore, custom classes should implement `equals()` and `hashCode()` consistently when value-based uniqueness is required.

Example:

```java
class Student {

    private final String name;

    Student(String name) {
        this.name = name;
    }

    @Override
    public boolean equals(Object obj) {

        if (this == obj) return true;

        if (!(obj instanceof Student)) return false;

        Student other = (Student) obj;

        return Objects.equals(name, other.name);

    }

    @Override
    public int hashCode() {

        return Objects.hash(name);

    }

}
```

---

# 18. sorted() — The Arrangement Manager 📊

Ascending order:

```java
List<Integer> numbers =
    List.of(50, 10, 40, 20, 30);

List<Integer> result =
    numbers.stream()
           .sorted()
           .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[10, 20, 30, 40, 50]
```

Descending:

```java
List<Integer> result =
    numbers.stream()
           .sorted(Comparator.reverseOrder())
           .collect(Collectors.toList());
```

Output:

```text
[50, 40, 30, 20, 10]
```

### Custom Sorting

```java
List<String> names =
    List.of("Aman", "Rahul", "Sneha", "Priya");

List<String> result =
    names.stream()
         .sorted(
             Comparator.comparingInt(String::length)
         )
         .collect(Collectors.toList());
```

This sorts names by length.

### Important

`sorted()` creates an ordered stream according to the chosen ordering.

Sorting is generally a stateful operation and may require buffering elements.

---

# 19. limit() — The Top-N Selector 🔝

Suppose you have:

```java
List<Integer> numbers =
    List.of(10, 20, 30, 40, 50);
```

You only want the first three elements.

```java
numbers.stream()
       .limit(3)
       .forEach(System.out::println);
```

Output:

```text
10
20
30
```

`limit(n)` keeps at most n elements.

---

# 20. skip() — The First-N Skipper ⏭️

Suppose:

```java
List<Integer> numbers =
    List.of(10, 20, 30, 40, 50);
```

Skip the first two:

```java
numbers.stream()
       .skip(2)
       .forEach(System.out::println);
```

Output:

```text
30
40
50
```

### limit() vs skip()

| limit() | skip() |
|---|---|
| Keeps first n elements | Skips first n elements |
| Restricts maximum output size | Removes an initial portion |

### Pagination Example

```java
int page = 2;

int pageSize = 5;

List<Integer> pageData =
    numbers.stream()
           .skip((long) (page - 1) * pageSize)
           .limit(pageSize)
           .collect(Collectors.toList());
```

For real pagination over a database, prefer database-level pagination rather than loading every record into memory first.

---

# 21. peek() — The Debugging Camera 📸

`peek()` lets you observe elements as they pass through a pipeline.

Example:

```java
List<Integer> result =
    List.of(1, 2, 3, 4, 5)
        .stream()
        .peek(n -> System.out.println("Original: " + n))
        .filter(n -> n % 2 == 0)
        .peek(n -> System.out.println("Filtered: " + n))
        .collect(Collectors.toList());
```

Output:

```text
Original: 1
Original: 2
Filtered: 2
Original: 3
Original: 4
Filtered: 4
Original: 5
```

### Important

`peek()` is mainly useful for debugging or observation.

Do not depend on it for essential business logic or mandatory side effects.

Stream optimizations and short-circuiting can mean not every element reaches every stage.

---

# 🏁 PART D — TERMINAL OPERATIONS

# 22. What Are Terminal Operations?

Terminal operations finish the Stream pipeline.

They trigger processing and produce a result or side effect.

Examples:

```java
forEach()
count()
collect()
reduce()
min()
max()
anyMatch()
allMatch()
noneMatch()
findFirst()
findAny()
```

After a terminal operation, that Stream is consumed.

You cannot reuse it.

---

# 23. forEach() — Display Every Element

```java
List<String> names =
    List.of("Aman", "Rahul", "Sneha");

names.stream()
     .forEach(System.out::println);
```

Output:

```text
Aman
Rahul
Sneha
```

### Important

For parallel streams, the execution order of `forEach()` is not guaranteed.

Use `forEachOrdered()` when encounter order must be respected.

---

# 24. count() — Count Elements

```java
long count =
    List.of(10, 20, 30, 40, 50)
        .stream()
        .count();

System.out.println(count);
```

Output:

```text
5
```

### Practical Example

Count passing students:

```java
long passedCount =
    students.stream()
            .filter(s -> s.getMarks() >= 40)
            .count();
```

---

# 25. min() and max()

Example:

```java
List<Integer> numbers =
    List.of(10, 50, 20, 80, 30);
```

Minimum:

```java
Optional<Integer> minimum =
    numbers.stream()
           .min(Integer::compareTo);
```

Maximum:

```java
Optional<Integer> maximum =
    numbers.stream()
           .max(Integer::compareTo);
```

Display:

```java
System.out.println(minimum.orElse(0));

System.out.println(maximum.orElse(0));
```

Output:

```text
10
80
```

Why Optional?

Because a Stream may be empty.

In that case, there is no minimum or maximum value.

We will study Optional in detail later.

---

# 26. anyMatch(), allMatch() and noneMatch()

These operations check conditions.

### anyMatch()

Returns true if at least one element matches.

```java
boolean result =
    List.of(10, 20, 30)
        .stream()
        .anyMatch(n -> n > 25);

System.out.println(result);
```

Output:

```text
true
```

### allMatch()

Returns true if every element matches.

```java
boolean result =
    List.of(10, 20, 30)
        .stream()
        .allMatch(n -> n > 5);

System.out.println(result);
```

Output:

```text
true
```

### noneMatch()

Returns true if no element matches.

```java
boolean result =
    List.of(10, 20, 30)
        .stream()
        .noneMatch(n -> n < 0);

System.out.println(result);
```

Output:

```text
true
```

### Important: Empty Streams

For an empty Stream:

- `anyMatch()` returns false.
- `allMatch()` returns true.
- `noneMatch()` returns true.

This follows the logical definitions of these operations.

---

# 27. findFirst() and findAny()

### findFirst()

Returns the first element according to encounter order, if one exists.

```java
Optional<Integer> result =
    List.of(10, 20, 30)
        .stream()
        .findFirst();
```

### findAny()

Returns some element from the Stream.

```java
Optional<Integer> result =
    List.of(10, 20, 30)
        .stream()
        .findAny();
```

For sequential streams, `findAny()` often returns the first encountered element, but that is not guaranteed by its contract.

In parallel streams, it can return any suitable element.

Both return Optional because the Stream might be empty.

---

# 🧮 PART E — REDUCTION

# 28. What Is reduce()?

Imagine you have numbers:

```text
10, 20, 30, 40
```

You want their sum.

You combine them:

```text
10 + 20 = 30

30 + 30 = 60

60 + 40 = 100
```

Final result:

```text
100
```

This is reduction.

### Definition

The `reduce()` operation combines Stream elements into a single result.

### Example

```java
int sum =
    List.of(10, 20, 30, 40)
        .stream()
        .reduce(0, Integer::sum);

System.out.println(sum);
```

Output:

```text
100
```

### Understanding Syntax

```java
reduce(identity, accumulator)
```

- Identity: Starting value.
- Accumulator: Combines the current result with the next element.

### Another Example — Product

```java
int product =
    List.of(1, 2, 3, 4)
        .stream()
        .reduce(1, (a, b) -> a * b);

System.out.println(product);
```

Output:

```text
24
```

### reduce() Without Identity

```java
Optional<Integer> sum =
    List.of(10, 20, 30)
        .stream()
        .reduce(Integer::sum);
```

Why Optional?

Because an empty Stream has no element to reduce.

### Important Engineering Rule

For parallel reduction, the identity and accumulator must satisfy the required associative and identity properties.

For example, addition is associative:

```text
(10 + 20) + 30

=

10 + (20 + 30)
```

Both produce 60.

Subtraction is not associative:

```text
(10 - 20) - 30 = -40

10 - (20 - 30) = 20
```

Therefore, subtraction is generally not suitable as an ordinary parallel reduction accumulator.

---

# 📦 PART F — COLLECTING RESULTS

# 29. What Is collect()?

Imagine you filtered some students.

Now you want to store the selected students in a new List.

`collect()` performs this kind of mutable reduction.

Example:

```java
List<Integer> result =
    List.of(1, 2, 3, 4, 5, 6)
        .stream()
        .filter(n -> n % 2 == 0)
        .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[2, 4, 6]
```

### Important

`collect()` is a terminal operation.

It can collect elements into Lists, Sets, Maps, strings and other results using collectors.

---

# 30. Collectors Class

Java provides:

```java
java.util.stream.Collectors
```

It contains many ready-made collectors.

Important methods:

| Method | Purpose |
|---|---|
| toList() | Collect into a List |
| toSet() | Collect into a Set |
| toMap() | Collect into a Map |
| joining() | Join strings |
| counting() | Count elements |
| summingInt() | Calculate integer sum |
| averagingInt() | Calculate average |
| groupingBy() | Group elements |
| partitioningBy() | Divide into true/false groups |
| summarizingInt() | Produce statistics |

---

# 31. Collecting into a List

```java
List<String> names =
    Stream.of("Aman", "Rahul", "Sneha")
          .collect(Collectors.toList());
```

---

# 32. Collecting into a Set

```java
Set<Integer> numbers =
    Stream.of(1, 2, 2, 3, 3, 4)
          .collect(Collectors.toSet());
```

Possible result:

```text
[1, 2, 3, 4]
```

Do not rely on the iteration order of the resulting Set unless you specifically choose an ordered implementation.

---

# 33. Joining Strings

```java
String result =
    Stream.of("Java", "Python", "C++")
          .collect(Collectors.joining(", "));

System.out.println(result);
```

Output:

```text
Java, Python, C++
```

You can also use prefix and suffix:

```java
String result =
    Stream.of("Java", "Python", "C++")
          .collect(
              Collectors.joining(
                  ", ",
                  "[",
                  "]"
              )
          );
```

Output:

```text
[Java, Python, C++]
```

---

# 34. Counting Elements

```java
long count =
    Stream.of("Java", "Python", "C++")
          .collect(Collectors.counting());
```

Output:

```text
3
```

You can also use `count()` directly when only the count is needed.

---

# 35. Summing and Averaging

```java
List<Integer> marks =
    List.of(70, 80, 90, 60);
```

Sum:

```java
int total =
    marks.stream()
         .collect(Collectors.summingInt(Integer::intValue));
```

Average:

```java
double average =
    marks.stream()
         .collect(Collectors.averagingInt(Integer::intValue));
```

Output:

```text
Total: 300

Average: 75.0
```

---

# 36. summarizingInt()

This gives multiple statistics in one result.

```java
IntSummaryStatistics statistics =
    marks.stream()
         .collect(
             Collectors.summarizingInt(Integer::intValue)
         );
```

Display:

```java
System.out.println(statistics.getCount());

System.out.println(statistics.getSum());

System.out.println(statistics.getMin());

System.out.println(statistics.getMax());

System.out.println(statistics.getAverage());
```

Output:

```text
4
300
60
90
75.0
```

This is useful when multiple summary statistics are needed.

---

# 🗂️ PART G — GROUPING AND PARTITIONING

# 37. What Is groupingBy()?

Imagine a college has students from different departments.

```text
Aman  → CSE

Rahul → ECE

Sneha → CSE

Priya → IT

Arjun → ECE
```

You want to group students department-wise.

Expected:

```text
CSE → Aman, Sneha

ECE → Rahul, Arjun

IT  → Priya
```

This is grouping.

### Example

Student class:

```java
class Student {

    private final String name;

    private final String department;

    Student(String name, String department) {

        this.name = name;

        this.department = department;

    }

    public String getName() {
        return name;
    }

    public String getDepartment() {
        return department;
    }

    @Override
    public String toString() {
        return name;
    }

}
```

Main:

```java
List<Student> students =
    List.of(
        new Student("Aman", "CSE"),
        new Student("Rahul", "ECE"),
        new Student("Sneha", "CSE"),
        new Student("Priya", "IT"),
        new Student("Arjun", "ECE")
    );

Map<String, List<Student>> grouped =
    students.stream()
            .collect(
                Collectors.groupingBy(
                    Student::getDepartment
                )
            );

System.out.println(grouped);
```

Possible output:

```text
{
 CSE=[Aman, Sneha],
 ECE=[Rahul, Arjun],
 IT=[Priya]
}
```

### Important

The default Map returned by `groupingBy()` does not promise a particular key iteration order.

---

# 38. Grouping with Counting

Suppose manager wants department-wise student counts.

```java
Map<String, Long> result =
    students.stream()
            .collect(
                Collectors.groupingBy(
                    Student::getDepartment,
                    Collectors.counting()
                )
            );
```

Possible output:

```text
{
 CSE=2,
 ECE=2,
 IT=1
}
```

This is a very useful industry pattern.

---

# 39. partitioningBy()

`partitioningBy()` divides elements into exactly two groups based on a Predicate.

Example:

```java
List<Integer> numbers =
    List.of(10, 20, 30, 40, 50, 60);
```

Divide even and odd:

```java
Map<Boolean, List<Integer>> result =
    numbers.stream()
           .collect(
               Collectors.partitioningBy(
                   n -> n % 2 == 0
               )
           );

System.out.println(result);
```

Possible output:

```text
{
 true=[10, 20, 30, 40, 50, 60],
 false=[]
}
```

All numbers are even, so the false group is empty.

### Another Example — Pass and Fail

```java
Map<Boolean, List<Integer>> result =
    marks.stream()
         .collect(
             Collectors.partitioningBy(
                 mark -> mark >= 40
             )
         );
```

Here:

```text
true  → Passing students' marks

false → Failing students' marks
```

### groupingBy() vs partitioningBy()

| groupingBy() | partitioningBy() |
|---|---|
| Can create multiple groups | Creates two Boolean groups |
| Uses classifier function | Uses Predicate |
| Result keys depend on classifier values | Result keys are true and false |
| Useful for department-wise grouping | Useful for pass/fail grouping |

---

# ⚡ PART H — PRIMITIVE STREAMS

# 40. What Are Primitive Streams?

Normally, generic Streams work with reference types.

Example:

```java
Stream<Integer>
```

But Java also provides specialized streams for primitive types:

- IntStream
- LongStream
- DoubleStream

These can avoid repeated boxing and unboxing for primitive numeric processing.

### IntStream Example

```java
IntStream.range(1, 6)
         .forEach(System.out::println);
```

Output:

```text
1
2
3
4
5
```

`range(1, 6)` includes 1 but excludes 6.

### rangeClosed()

```java
IntStream.rangeClosed(1, 5)
         .forEach(System.out::println);
```

Output:

```text
1
2
3
4
5
```

`rangeClosed()` includes both endpoints.

---

# 41. IntStream Sum

```java
int sum =
    IntStream.rangeClosed(1, 5)
             .sum();

System.out.println(sum);
```

Output:

```text
15
```

Dry run:

```text
1 + 2 + 3 + 4 + 5 = 15
```

### Other Useful Methods

```java
count()
sum()
average()
min()
max()
summaryStatistics()
```

Example:

```java
IntSummaryStatistics stats =
    IntStream.of(10, 20, 30, 40)
             .summaryStatistics();

System.out.println(stats.getSum());

System.out.println(stats.getAverage());
```

---

# 42. mapToInt()

Suppose you have:

```java
List<Integer> numbers =
    List.of(10, 20, 30, 40);
```

Convert to IntStream:

```java
int sum =
    numbers.stream()
           .mapToInt(Integer::intValue)
           .sum();
```

Output:

```text
100
```

### mapToDouble()

```java
double average =
    numbers.stream()
           .mapToDouble(Integer::doubleValue)
           .average()
           .orElse(0.0);
```

Output:

```text
25.0
```

### Important

Primitive streams are useful for numerical calculations.

But don't assume they automatically solve every performance problem.

---

# 🧠 PART I — LAZY EVALUATION

# 43. What Is Lazy Evaluation?

Imagine you order food.

Restaurant receives your order but doesn't start preparing it until the kitchen begins processing it.

Stream intermediate operations work similarly.

They are generally lazy.

Meaning:

**Intermediate operations do not execute the complete processing immediately.**

### Example

```java
List<Integer> numbers =
    List.of(1, 2, 3, 4, 5);

Stream<Integer> stream =
    numbers.stream()
           .filter(n -> {

               System.out.println("Checking: " + n);

               return n > 2;

           });

System.out.println("Stream created");
```

Output:

```text
Stream created
```

Notice something?

No numbers were checked yet!

Why?

Because no terminal operation was called.

Now add:

```java
stream.forEach(System.out::println);
```

Output:

```text
Checking: 1
Checking: 2
Checking: 3
3
Checking: 4
4
Checking: 5
5
```

### Key Point

The terminal operation triggers evaluation.

### Benefits

- Avoids unnecessary work.
- Allows operation fusion.
- Supports short-circuit operations.
- Enables efficient pipeline execution.

---

# 44. Stream Reuse Is Not Allowed

Example:

```java
Stream<Integer> stream =
    Stream.of(1, 2, 3);

stream.forEach(System.out::println);

stream.count();
```

This throws:

```text
IllegalStateException
```

Why?

The Stream has already been consumed.

### Correct Approach

Create a new Stream from the source:

```java
List<Integer> numbers =
    List.of(1, 2, 3);

numbers.stream().forEach(System.out::println);

long count =
    numbers.stream().count();
```

Each call creates a fresh Stream.

---

# ⚡ PART J — SHORT-CIRCUIT OPERATIONS

# 45. What Is Short-Circuiting?

Imagine you want to check whether a list contains any even number.

```text
1, 3, 5, 8, 10, 12
```

Once Java finds 8, it already knows the answer is true.

It doesn't need to check the remaining elements.

This is short-circuiting.

### Example

```java
boolean result =
    Stream.of(1, 3, 5, 8, 10, 12)
          .anyMatch(n -> n % 2 == 0);

System.out.println(result);
```

Output:

```text
true
```

### Short-Circuit Operations

- anyMatch()
- allMatch()
- noneMatch()
- findFirst()
- findAny()
- limit()

These operations can stop processing early under appropriate conditions.

### Infinite Stream Example

```java
Stream.iterate(1, n -> n + 1)
      .filter(n -> n % 2 == 0)
      .limit(5)
      .forEach(System.out::println);
```

Output:

```text
2
4
6
8
10
```

Without `limit()`, the infinite pipeline would not finish normally.

---

# 🚀 PART K — PARALLEL STREAMS

# 46. What Is a Parallel Stream?

Imagine you have 10,000 numbers.

One worker processes all numbers.

Now imagine multiple workers process different portions of the data.

This is the basic idea behind parallel processing.

Java provides:

```java
parallelStream()
```

Example:

```java
List<Integer> numbers =
    IntStream.rangeClosed(1, 1000)
             .boxed()
             .toList();

int sum =
    numbers.parallelStream()
           .mapToInt(Integer::intValue)
           .sum();

System.out.println(sum);
```

Output:

```text
500500
```

### How Does It Work?

A parallel Stream can divide work into subtasks and process them concurrently.

Java commonly uses the ForkJoin framework and its common pool for parallel stream execution.

### Sequential vs Parallel

Sequential:

```java
numbers.stream()
       .forEach(System.out::println);
```

Parallel:

```java
numbers.parallelStream()
       .forEach(System.out::println);
```

### Important Difference

Parallel Stream output order is not guaranteed with `forEach()`.

Use:

```java
forEachOrdered()
```

when encounter order must be preserved.

---

# 47. When Should You Use Parallel Streams?

Potentially useful when:

- Dataset is sufficiently large.
- Processing is CPU-intensive.
- Operations are independent.
- Work can be divided effectively.
- Shared mutable state is avoided.

Avoid blindly using them when:

- Dataset is tiny.
- Operations are very cheap.
- Tasks perform blocking I/O.
- Shared state is modified.
- Ordering is important.
- Performance has not been measured.

### Important Engineering Warning

Parallel Streams do not guarantee faster execution.

They can introduce:

- Thread coordination overhead.
- Contention.
- Common-pool interference.
- Nondeterministic execution order.
- Harder debugging.

Always benchmark realistic workloads.

---

# 🧩 PART L — METHOD REFERENCES REVISION

# 48. Method References in Stream API

Remember Chapter 26?

Lambda:

```java
name -> System.out.println(name)
```

Method reference:

```java
System.out::println
```

### Example 1 — Static Method

```java
List<String> numbers =
    List.of("10", "20", "30");

List<Integer> result =
    numbers.stream()
           .map(Integer::parseInt)
           .collect(Collectors.toList());
```

Output:

```text
[10, 20, 30]
```

### Example 2 — Instance Method

```java
List<String> names =
    List.of("aman", "rahul", "sneha");

List<String> result =
    names.stream()
         .map(String::toUpperCase)
         .collect(Collectors.toList());
```

### Example 3 — Constructor Reference

```java
List<String> names =
    List.of("Aman", "Rahul", "Sneha");

List<Student> students =
    names.stream()
         .map(Student::new)
         .collect(Collectors.toList());
```

This requires a Student constructor accepting a String.

Method references are especially useful in Stream pipelines.

---

# 🛡️ PART M — OPTIONAL

# 49. What Is Optional?

Imagine you ask a shopkeeper:

"Do you have a laptop?"

Shopkeeper:

"Yes."

You receive a laptop.

Now imagine the shopkeeper says:

"No."

You receive nothing.

In Java, sometimes a method may or may not produce a value.

If we directly use a missing value, we may get a NullPointerException.

Java introduced Optional in Java 8.

### Definition

Optional is a container object that may contain a non-null value or may be empty.

It is located in:

```java
java.util.Optional
```

Simple language:

Optional tells us:

"Value ho bhi sakti hai, aur nahi bhi."

### Traditional Problem

```java
String name = null;

System.out.println(name.length());
```

Runtime error:

```text
NullPointerException
```

### Using Optional

```java
Optional<String> name =
    Optional.empty();
```

Now the absence of a value is represented explicitly.

---

# 50. Creating Optional Objects

Java provides three important methods.

### 1. Optional.of()

Use when value is definitely non-null.

```java
Optional<String> name =
    Optional.of("Aman");
```

Passing null causes NullPointerException.

### 2. Optional.ofNullable()

Use when value may be null.

```java
String name = null;

Optional<String> result =
    Optional.ofNullable(name);
```

This produces an empty Optional.

### 3. Optional.empty()

Creates an empty Optional.

```java
Optional<String> result =
    Optional.empty();
```

### Comparison

| Method | Behavior |
|---|---|
| of(value) | Requires non-null value |
| ofNullable(value) | Accepts null and creates empty Optional |
| empty() | Creates an empty Optional |

---

# 51. isPresent()

Checks whether a value exists.

```java
Optional<String> name =
    Optional.of("Aman");

System.out.println(name.isPresent());
```

Output:

```text
true
```

Empty:

```java
Optional<String> name =
    Optional.empty();

System.out.println(name.isPresent());
```

Output:

```text
false
```

---

# 52. isEmpty()

Checks whether Optional has no value.

Available since Java 11.

```java
Optional<String> name =
    Optional.empty();

System.out.println(name.isEmpty());
```

Output:

```text
true
```

---

# 53. get()

Retrieves the contained value.

```java
Optional<String> name =
    Optional.of("Aman");

System.out.println(name.get());
```

Output:

```text
Aman
```

### Important Warning

Calling `get()` on an empty Optional throws:

```text
NoSuchElementException
```

Therefore, avoid blindly calling `get()`.

Prefer methods such as:

- orElse()
- orElseGet()
- orElseThrow()
- ifPresent()

---

# 54. orElse()

Provides a fallback value if Optional is empty.

```java
Optional<String> name =
    Optional.empty();

String result =
    name.orElse("Unknown");

System.out.println(result);
```

Output:

```text
Unknown
```

### Important

The argument to `orElse()` is evaluated before the method is invoked.

Even when the Optional contains a value, the fallback expression has already been evaluated.

---

# 55. orElseGet()

Provides a fallback through a Supplier.

```java
Optional<String> name =
    Optional.empty();

String result =
    name.orElseGet(
        () -> "Default Name"
    );

System.out.println(result);
```

Output:

```text
Default Name
```

### orElse() vs orElseGet()

| orElse() | orElseGet() |
|---|---|
| Accepts a fallback value | Accepts a Supplier |
| Fallback expression is evaluated eagerly | Supplier executes only when needed |
| Suitable for cheap fallback values | Useful for expensive fallback creation |

Example:

```java
String result =
    optional.orElse(createDefault());
```

Here `createDefault()` executes even if a value exists.

Whereas:

```java
String result =
    optional.orElseGet(() -> createDefault());
```

The method is called only when Optional is empty.

---

# 56. orElseThrow()

Throws an exception when the Optional is empty.

```java
Optional<String> name =
    Optional.empty();

String result =
    name.orElseThrow(
        () -> new IllegalArgumentException("Name missing")
    );
```

This throws:

```text
IllegalArgumentException: Name missing
```

You can also use:

```java
optional.orElseThrow();
```

This throws NoSuchElementException if empty.

---

# 57. ifPresent()

Executes an action only if a value exists.

```java
Optional<String> name =
    Optional.of("Aman");

name.ifPresent(
    System.out::println
);
```

Output:

```text
Aman
```

For an empty Optional, nothing is printed.

### ifPresentOrElse()

Available since Java 9.

```java
Optional<String> name =
    Optional.empty();

name.ifPresentOrElse(
    System.out::println,
    () -> System.out.println("No name found")
);
```

Output:

```text
No name found
```

---

# 58. map() with Optional

Optional also provides `map()`.

Example:

```java
Optional<String> name =
    Optional.of("aman");

Optional<String> result =
    name.map(String::toUpperCase);

System.out.println(result.orElse("Unknown"));
```

Output:

```text
AMAN
```

If the Optional is empty, the mapping function is not executed and the result remains empty.

### Important

Optional.map() wraps a non-null mapped result.

If the mapping function returns null, the resulting Optional becomes empty.

---

# 59. flatMap() with Optional

Imagine a method already returns Optional.

You don't want nested Optional objects.

`flatMap()` avoids this extra nesting.

Example:

```java
Optional<String> getName() {

    return Optional.of("Aman");

}
```

Suppose we want to process it:

```java
Optional<String> result =
    Optional.of("Aman")
            .flatMap(name ->
                Optional.of(name.toUpperCase())
            );
```

Result:

```text
Optional[AMAN]
```

### map() vs flatMap()

| map() | flatMap() |
|---|---|
| Transforms a value | Transforms and flattens an Optional result |
| Mapping function returns a value | Mapping function returns Optional |
| Avoids manual extraction | Avoids nested Optional |

Conceptually:

```text
map:

Optional<String>
      |
      ▼
Optional<Optional<String>>
```

```text
flatMap:

Optional<String>
      |
      ▼
Optional<String>
```

---

# 60. filter() with Optional

Optional also supports filtering.

```java
Optional<Integer> marks =
    Optional.of(85);

Optional<Integer> result =
    marks.filter(m -> m >= 40);

System.out.println(result);
```

Output:

```text
Optional[85]
```

Now:

```java
Optional<Integer> marks =
    Optional.of(25);

Optional<Integer> result =
    marks.filter(m -> m >= 40);

System.out.println(result);
```

Output:

```text
Optional.empty
```

---

# 61. Optional with Stream API

Java 9 introduced:

```java
Optional.stream()
```

It converts:

- A present Optional into a Stream containing one element.
- An empty Optional into an empty Stream.

Example:

```java
List<Optional<String>> values =
    List.of(
        Optional.of("Java"),
        Optional.empty(),
        Optional.of("Python")
    );

List<String> result =
    values.stream()
          .flatMap(Optional::stream)
          .collect(Collectors.toList());

System.out.println(result);
```

Output:

```text
[Java, Python]
```

This is a useful way to remove empty Optional values from a Stream pipeline.

---

# ⚠️ PART N — NULL POINTER EXCEPTION PREVENTION

# 62. What Is NullPointerException?

Imagine you are trying to open an empty box.

There is no object inside.

But your code behaves as if an object exists.

Java throws NullPointerException when code attempts an operation requiring a non-null reference but the reference is null.

Example:

```java
String name = null;

System.out.println(name.length());
```

Error:

```text
NullPointerException
```

### Traditional Null Check

```java
if (name != null) {

    System.out.println(name.length());

}
```

### Optional Approach

```java
Optional<String> name =
    Optional.ofNullable(null);

int length =
    name.map(String::length)
        .orElse(0);

System.out.println(length);
```

Output:

```text
0
```

### Important

Optional is not a magical replacement for all null checks.

Use it where absence of a value is a meaningful part of the API contract.

It is primarily intended as a method return type.

Avoid unnecessarily wrapping every field, parameter or local variable in Optional.

---

# 🏢 PART O — HYPOTHETICAL INDUSTRY REALITY CHECK

# 63. Industry Scenario — College Student Analytics System

Imagine a software company is developing a university management platform.

The system stores student information.

The product manager requests:

1. Find passing students.
2. Calculate bonus marks.
3. Sort students by marks.
4. Find the highest marks.
5. Group students department-wise.
6. Count students in each department.
7. Find a student by name safely.
8. Generate department statistics.

Let's implement a simplified in-memory version.

### Step 1 — Student Model

```java
class Student {

    private final int id;

    private final String name;

    private final String department;

    private final int marks;

    Student(int id, String name, String department, int marks) {

        this.id = id;

        this.name = name;

        this.department = department;

        this.marks = marks;

    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getDepartment() {
        return department;
    }

    public int getMarks() {
        return marks;
    }

    @Override
    public String toString() {

        return id + " | " +
               name + " | " +
               department + " | " +
               marks;

    }

}
```

### Step 2 — Create Data

```java
List<Student> students =
    List.of(

        new Student(1, "Aman", "CSE", 85),

        new Student(2, "Rahul", "ECE", 35),

        new Student(3, "Sneha", "CSE", 95),

        new Student(4, "Priya", "IT", 75),

        new Student(5, "Arjun", "ECE", 45),

        new Student(6, "Neha", "IT", 90),

        new Student(7, "Rohan", "CSE", 30)

    );
```

### Step 3 — Find Passing Students

```java
List<Student> passedStudents =
    students.stream()
            .filter(s -> s.getMarks() >= 40)
            .collect(Collectors.toList());
```

### Step 4 — Sort by Marks

```java
List<Student> sortedStudents =
    students.stream()
            .sorted(
                Comparator.comparingInt(Student::getMarks)
                          .reversed()
            )
            .collect(Collectors.toList());
```

### Step 5 — Calculate Average Marks

```java
double average =
    students.stream()
            .mapToInt(Student::getMarks)
            .average()
            .orElse(0.0);
```

### Step 6 — Find Highest Marks

```java
Optional<Student> topper =
    students.stream()
            .max(
                Comparator.comparingInt(Student::getMarks)
            );
```

Display:

```java
topper.ifPresent(
    student -> System.out.println(
        "Topper: " + student.getName()
    )
);
```

### Step 7 — Department-Wise Grouping

```java
Map<String, List<Student>> departments =
    students.stream()
            .collect(
                Collectors.groupingBy(
                    Student::getDepartment
                )
            );
```

### Step 8 — Department-Wise Counting

```java
Map<String, Long> departmentCount =
    students.stream()
            .collect(
                Collectors.groupingBy(
                    Student::getDepartment,
                    Collectors.counting()
                )
            );
```

### Step 9 — Safe Student Lookup

```java
Optional<Student> findStudentByName(
    List<Student> students,
    String name
) {

    return students.stream()
                   .filter(
                       student -> student.getName().equalsIgnoreCase(name)
                   )
                   .findFirst();

}
```

Usage:

```java
Optional<Student> student =
    findStudentByName(students, "Aman");

student.ifPresentOrElse(

    System.out::println,

    () -> System.out.println("Student not found")

);
```

### Step 10 — Complete Main Program

Combine all operations in one application.

```java
import java.util.*;
import java.util.stream.*;

public class Main {

    public static void main(String[] args) {

        List<Student> students =
            List.of(

                new Student(1, "Aman", "CSE", 85),

                new Student(2, "Rahul", "ECE", 35),

                new Student(3, "Sneha", "CSE", 95),

                new Student(4, "Priya", "IT", 75),

                new Student(5, "Arjun", "ECE", 45),

                new Student(6, "Neha", "IT", 90),

                new Student(7, "Rohan", "CSE", 30)

            );

        System.out.println("PASSING STUDENTS");

        students.stream()
                .filter(s -> s.getMarks() >= 40)
                .forEach(System.out::println);


        System.out.println("\nTOPPER");

        students.stream()
                .max(
                    Comparator.comparingInt(Student::getMarks)
                )
                .ifPresent(System.out::println);


        System.out.println("\nAVERAGE MARKS");

        double average =
            students.stream()
                    .mapToInt(Student::getMarks)
                    .average()
                    .orElse(0.0);

        System.out.println(average);


        System.out.println("\nDEPARTMENT COUNT");

        Map<String, Long> count =
            students.stream()
                    .collect(
                        Collectors.groupingBy(
                            Student::getDepartment,
                            Collectors.counting()
                        )
                    );

        System.out.println(count);


        System.out.println("\nTOP 3 STUDENTS");

        students.stream()
                .sorted(
                    Comparator.comparingInt(Student::getMarks)
                              .reversed()
                )
                .limit(3)
                .forEach(System.out::println);

    }

}
```

### Expected Output

```text
PASSING STUDENTS

1 | Aman | CSE | 85
3 | Sneha | CSE | 95
4 | Priya | IT | 75
5 | Arjun | ECE | 45
6 | Neha | IT | 90


TOPPER

3 | Sneha | CSE | 95


AVERAGE MARKS

65.0


DEPARTMENT COUNT

{CSE=3, ECE=2, IT=2}


TOP 3 STUDENTS

3 | Sneha | CSE | 95
6 | Neha | IT | 90
1 | Aman | CSE | 85
```

Map key order can vary.

### Hypothetical Production Problem

Suppose the application starts showing incorrect department reports.

Possible root causes:

- Incorrect grouping key.
- Incorrect Student equality implementation.
- Null or inconsistent department names.
- Incorrect filtering condition.
- Duplicate records.
- Incomplete database query.
- Concurrent modification of shared data.

### Engineering Solution

1. Validate incoming records.
2. Define clear business rules.
3. Use appropriate equality and ordering logic.
4. Test grouping and aggregation independently.
5. Add database-level pagination for large datasets.
6. Use proper transactions when persistent data changes.
7. Measure performance before introducing parallel streams.

### Testing Strategy

| Test Case | Expected Behavior |
|---|---|
| Empty student list | Empty results, average fallback handled |
| All students fail | Passing list empty |
| All students pass | All students included |
| Same marks | Comparator handles ties |
| Unknown student name | Optional.empty() |
| Duplicate department | Students grouped together |
| Null department | Must be validated or handled explicitly |
| Large dataset | Performance measured |

### Career Connection

Stream API and Optional are widely useful in:

- Backend development.
- Java REST APIs.
- Data transformation.
- Database result processing.
- Android application development.
- Report generation.
- Business analytics.

Remember: this example uses in-memory data. A production application also needs persistence, validation, authorization, database transactions and observability.

---

# 🧰 PART P — PROFESSIONAL ENGINEERING PRACTICES

# 64. Senior Developer Rules

### Rule 1 — Do Not Modify the Source Collection Accidentally

Streams normally produce results without modifying their source.

Avoid mutating the source collection while processing it.

### Rule 2 — Avoid Reusing Streams

A Stream is single-use.

Create a fresh Stream for another pipeline.

### Rule 3 — Avoid Side Effects

Prefer transformations rather than modifying shared variables inside lambdas.

### Rule 4 — Do Not Use peek() for Business Logic

Use it mainly for debugging.

### Rule 5 — Use Primitive Streams for Numeric Work

Consider:

```java
mapToInt()
mapToLong()
mapToDouble()
```

when appropriate.

### Rule 6 — Use Optional Carefully

Avoid blindly calling:

```java
get()
```

Prefer:

```java
orElse()
orElseGet()
orElseThrow()
ifPresent()
```

### Rule 7 — Do Not Assume Parallel Means Faster

Benchmark before optimizing.

### Rule 8 — Use Correct Collectors

- List → `toList()`
- Set → `toSet()`
- Map → `toMap()`
- Groups → `groupingBy()`
- Two partitions → `partitioningBy()`

### Rule 9 — Be Careful with Null Values

`Optional.of()` rejects null.

`Optional.ofNullable()` handles null.

### Rule 10 — Keep Pipelines Readable

Avoid building a 25-operation pipeline that nobody can understand.

Split complicated transformations into meaningful methods.

---

# 🎓 PART Q — AKTU SEMESTER EXAM PREPARATION

# 65. Important 2-Mark Questions

1. Define Stream API.
2. What is a Stream?
3. Differentiate Collection and Stream.
4. What is a Stream pipeline?
5. Define intermediate operation.
6. Define terminal operation.
7. What is filter()?
8. What is map()?
9. What is flatMap()?
10. What is distinct()?
11. What is reduce()?
12. What is collect()?
13. What is Collectors?
14. Define groupingBy().
15. Define partitioningBy().
16. What is IntStream?
17. What is lazy evaluation?
18. What is a parallel Stream?
19. Define Optional.
20. What is Optional.empty()?
21. Differentiate Optional.of() and Optional.ofNullable().
22. What is orElse()?
23. What is orElseGet()?
24. What is findFirst()?
25. What is short-circuiting?

# 66. Important 5-Mark Questions

1. Explain Stream API with an example.
2. Explain Stream pipeline architecture.
3. Differentiate Collection and Stream.
4. Explain intermediate and terminal operations.
5. Explain filter() and map().
6. Explain flatMap() with an example.
7. Explain sorted(), distinct(), limit() and skip().
8. Explain reduce() with an example.
9. Explain collect() and Collectors.
10. Explain groupingBy() and partitioningBy().
11. Explain primitive Streams.
12. Explain lazy evaluation.
13. Explain parallel Streams.
14. Explain Optional class.
15. Explain Optional methods.
16. Differentiate orElse() and orElseGet().
17. Explain map() and flatMap() in Optional.

# 67. Important 10-Mark Questions

1. Explain Stream API architecture with suitable examples.
2. Explain intermediate and terminal operations in Java Streams.
3. Explain filter(), map(), flatMap(), distinct() and sorted().
4. Explain reduce() and collect() with suitable programs.
5. Explain Collectors and its important methods.
6. Explain groupingBy() and partitioningBy() with examples.
7. Explain primitive Streams and their operations.
8. Explain lazy evaluation and short-circuit operations.
9. Explain sequential and parallel Streams.
10. Explain Optional class and its methods.
11. Differentiate Optional.map() and Optional.flatMap().
12. Develop a Student Analytics System using Stream API.

### AKTU Answer-Writing Strategy

For Stream API:

1. Definition.
2. Architecture diagram.
3. Source.
4. Intermediate operations.
5. Terminal operations.
6. Example.
7. Advantages.

For Optional:

1. Definition.
2. Need for Optional.
3. Creation methods.
4. Important methods.
5. Example.
6. Advantages and limitations.

---

# 🧪 PART R — INTERNSHIP ASSIGNMENTS

# 68. Beginner Assignment — Number Processing System

Create a program using Stream API.

Requirements:

1. Store 20 numbers.
2. Filter even numbers.
3. Filter odd numbers.
4. Square every number.
5. Remove duplicates.
6. Sort ascending.
7. Sort descending.
8. Find maximum.
9. Find minimum.
10. Calculate sum.
11. Calculate average.
12. Display the first five elements.

**Skills Tested:**

- Stream creation.
- filter().
- map().
- distinct().
- sorted().
- limit().
- reduce().
- Primitive Streams.

---

# 69. Intermediate Assignment — Employee Management Analytics

Create an Employee class.

Fields:

```java
int id;

String name;

String department;

double salary;
```

Requirements:

1. Store at least 20 employees.
2. Filter employees with salary above ₹50,000.
3. Sort employees by salary.
4. Find highest-paid employee.
5. Find average salary.
6. Group employees by department.
7. Count employees in each department.
8. Find employees whose names start with A.
9. Find top five highest-paid employees.
10. Use Optional to search for an employee by ID.

**Skills Tested:**

- Stream API.
- Collectors.
- Comparator.
- groupingBy().
- Optional.
- Method References.

---

# 70. Engineering Challenge — Data Analytics Engine

Build a reusable Java data-processing engine.

Requirements:

1. Accept a collection of records.
2. Filter records using predicates.
3. Transform records using map().
4. Flatten nested data using flatMap().
5. Group records by categories.
6. Calculate statistical summaries.
7. Support sorting.
8. Support pagination.
9. Use Optional for missing results.
10. Write unit tests.
11. Measure performance.
12. Compare sequential and parallel execution.

### Expected Architecture

```text
            DATA SOURCE
                 |
                 ▼
          STREAM CREATION
                 |
                 ▼
          DATA VALIDATION
                 |
                 ▼
             FILTERING
                 |
                 ▼
          TRANSFORMATION
                 |
                 ▼
              SORTING
                 |
                 ▼
           AGGREGATION
                 |
                 ▼
          OPTIONAL RESULTS
                 |
                 ▼
             REPORTING
```

---

# 🧠 PART S — FINAL KNOWLEDGE CHECK

Try answering these questions without looking at the notes.

### Stream Fundamentals

1. What is Stream API?
2. Why was Stream API introduced?
3. Differentiate Collection and Stream.
4. Explain Stream pipeline.
5. What is a data source?
6. What are intermediate operations?
7. What are terminal operations?
8. Can a Stream be reused?

### Intermediate Operations

9. Explain filter().
10. Explain map().
11. Differentiate map() and flatMap().
12. Explain distinct().
13. Explain sorted().
14. Explain limit().
15. Explain skip().
16. What is peek()?

### Terminal Operations

17. Explain forEach().
18. Explain count().
19. Explain min() and max().
20. Explain anyMatch().
21. Differentiate allMatch() and noneMatch().
22. Explain findFirst() and findAny().
23. Explain reduce().
24. Explain collect().

### Collectors

25. What is Collectors?
26. Explain toList().
27. Explain joining().
28. Explain groupingBy().
29. Explain partitioningBy().
30. Differentiate groupingBy() and partitioningBy().
31. Explain summarizingInt().

### Advanced Stream Concepts

32. What is IntStream?
33. Differentiate range() and rangeClosed().
34. What is lazy evaluation?
35. What is short-circuiting?
36. What is parallel Stream?
37. Differentiate sequential and parallel Streams.
38. Why should shared mutable state be avoided?

### Optional

39. What is Optional?
40. Why is Optional used?
41. Explain Optional.of().
42. Explain Optional.ofNullable().
43. Explain Optional.empty().
44. Explain isPresent() and isEmpty().
45. Explain orElse().
46. Differentiate orElse() and orElseGet().
47. Explain orElseThrow().
48. Explain ifPresent().
49. Differentiate map() and flatMap() in Optional.
50. How can Optional help avoid NullPointerException?

---

# 🏁 71. INTERNSHIP DAY 27 — COMPLETION CHECKLIST

| Skill | Expected Ability |
|---|---|
| Stream Fundamentals | Explain Stream API |
| Collection vs Stream | Understand the difference |
| Stream Creation | Create streams from collections and arrays |
| filter() | Select required elements |
| map() | Transform elements |
| flatMap() | Flatten nested streams |
| distinct() | Remove duplicates |
| sorted() | Sort data |
| limit() and skip() | Control output |
| forEach() | Process elements |
| reduce() | Combine elements |
| collect() | Collect results |
| Collectors | Use standard collectors |
| groupingBy() | Group data |
| partitioningBy() | Create two groups |
| Primitive Streams | Use IntStream, LongStream and DoubleStream |
| Lazy Evaluation | Understand deferred execution |
| Short-Circuiting | Understand early termination |
| Parallel Streams | Understand parallel processing |
| Method References | Use references in pipelines |
| Optional | Represent potentially absent values |
| Optional Operations | Use map, flatMap, orElse and others |
| Null Handling | Avoid unsafe null access |
| Engineering | Build data-processing applications |

---

# 🎉 CONGRATULATIONS, JUNIOR JAVA DEVELOPER! 🚀

Aaj tumne Java ka powerful data-processing ecosystem seekha.

Remember these important operations:

### filter() — Choose

```java
.filter(n -> n > 10)
```

### map() — Transform

```java
.map(n -> n * 2)
```

### flatMap() — Flatten

```java
.flatMap(List::stream)
```

### distinct() — Remove Duplicates

```java
.distinct()
```

### sorted() — Arrange

```java
.sorted()
```

### limit() — Take First N

```java
.limit(5)
```

### reduce() — Combine

```java
.reduce(0, Integer::sum)
```

### collect() — Store Results

```java
.collect(Collectors.toList())
```

### groupingBy() — Group Data

```java
.collect(Collectors.groupingBy(Student::getDepartment))
```

### Optional — Handle Missing Values

```java
Optional<String> name =
    Optional.ofNullable(value);
```

---

# 🧠 SENIOR ENGINEER'S FINAL ADVICE

A beginner says:

"I need to find all students who passed."

A programmer writes:

```java
for (...)
```

A modern Java developer thinks:

```java
.filter(student -> student.getMarks() >= 40)
```

An engineer asks:

- Is the filtering condition correct?
- What happens if the input is empty?
- Are duplicate records possible?
- Is the transformation safe?
- Does the pipeline have unnecessary operations?
- Is the result collection appropriate?
- Could parallel processing improve performance?
- Will parallel processing introduce concurrency problems?
- Are missing values handled correctly?
- Can this pipeline be tested independently?

**Stream API is not just a replacement for loops. It is a way to express data-processing logic as a pipeline of composable operations.**

That is the mindset of a Java engineer. 💻

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 28 — File Handling, I/O Streams, Serialization & NIO

Next, we will learn how Java communicates with files and external data sources.

### Upcoming Topics

1. Introduction to File Handling.
2. File and Directory Concepts.
3. File Class.
4. Reading Text Files.
5. Writing Text Files.
6. Byte Streams.
7. Character Streams.
8. FileInputStream.
9. FileOutputStream.
10. FileReader.
11. FileWriter.
12. BufferedReader.
13. BufferedWriter.
14. Try-with-Resources.
15. Serialization.
16. Deserialization.
17. Serializable Interface.
18. transient Keyword.
19. ObjectInputStream.
20. ObjectOutputStream.
21. Java NIO.
22. Path and Paths.
23. Files Utility Class.
24. ByteBuffer.
25. Channels.
26. File Copying and Moving.
27. File Metadata.
28. Exception Handling in File Operations.
29. Practical File Management System.

**Next mission: Java ko sikhaenge ki files banana, padhna, likhna aur manage karna kaise hai.** 😂📁
