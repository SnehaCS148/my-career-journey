
# Chapter 21 — Generics, Generic Methods & Type Safety

### ☕ Java Programming Internship — Day 21

**Role:** Junior Java Developer Intern  
**Department:** Java Backend Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn to write reusable, type-safe Java code using Generics.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

### Part A — Generics Fundamentals 🎒

1. What are Generics?
2. Why do we need Generics?
3. Problems with non-generic code.
4. Generic classes.
5. Type parameters.
6. Generic objects.
7. Multiple type parameters.
8. Generic constructors.

### Part B — Generic Methods & Bounds 🧬

9. Generic methods.
10. Generic methods vs generic classes.
11. Bounded type parameters.
12. Multiple bounds.
13. Generic interfaces.
14. Generic inheritance.
15. Wildcards.

### Part C — Advanced Generics 🧠

16. Unbounded wildcards.
17. Upper-bounded wildcards.
18. Lower-bounded wildcards.
19. PECS principle.
20. Type erasure.
21. Raw types.
22. Generic arrays limitations.
23. Type safety and heap pollution.
24. Practical engineering implementation.

### Internship Mission 🚀

Build a reusable Generic Repository System that can store and retrieve different types of objects safely.

---

# 🎒 PART A — GENERICS FUNDAMENTALS

# 🧸 2. What Are Generics?

Imagine tum ek school mein ho.

There are different storage boxes:

```text
📦 Box 1 → Books
📦 Box 2 → Pencils
📦 Box 3 → Toys
```

Now imagine a box that can store any category, but you decide its category when creating it.

For example:

```text
Box<Integer>
Box<String>
Box<Double>
```

Java Generics provide this functionality.

### Definition

Generics are a Java feature that allows classes, interfaces and methods to operate on types specified as parameters.

Simple language:

**Generics allow us to write one reusable piece of code that can work with different data types while maintaining type safety.**

### Example

```java
class Box<T> {

    private T value;

    void setValue(T value) {

        this.value = value;

    }

    T getValue() {

        return value;

    }

}
```

Look carefully:

```java
<T>
```

What is this T?

It is a type parameter.

We have not specified whether T is Integer, String or Double.

We will decide that when creating an object.

### Using the Generic Class

```java
public class Main {

    public static void main(String[] args) {

        Box<Integer> numberBox = new Box<>();

        numberBox.setValue(100);

        System.out.println(numberBox.getValue());

        Box<String> nameBox = new Box<>();

        nameBox.setValue("Aman");

        System.out.println(nameBox.getValue());

    }

}
```

Output:

```text
100
Aman
```

### What Happened?

First:

```java
Box<Integer> numberBox
```

Here:

```text
T = Integer
```

Second:

```java
Box<String> nameBox
```

Here:

```text
T = String
```

Same class.

Different data types.

No need to write separate BoxInteger and BoxString classes.

**That is the power of Generics!** 🚀

---

# 🧠 3. Why Do We Need Generics?

Before Java Generics, developers often used Object references to create reusable containers.

Let's understand the problem.

### Example Without Generics

```java
class Box {

    private Object value;

    void setValue(Object value) {

        this.value = value;

    }

    Object getValue() {

        return value;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Box box = new Box();

        box.setValue("Hello Java");

        String value = (String) box.getValue();

        System.out.println(value);

    }

}
```

Output:

```text
Hello Java
```

Looks fine.

But there is a problem.

### Problem 1 — Manual Type Casting

We had to write:

```java
String value = (String) box.getValue();
```

Why?

Because `getValue()` returns Object.

Java does not automatically know that the stored value is a String.

### Problem 2 — Wrong Type Can Cause Runtime Error

```java
public class Main {

    public static void main(String[] args) {

        Box box = new Box();

        box.setValue(100);

        String value = (String) box.getValue();

        System.out.println(value);

    }

}
```

Runtime error:

```text
ClassCastException
```

Why?

We stored an Integer but tried to convert it into a String.

Java allowed the cast syntactically, but the actual object was incompatible.

### Now Solve It Using Generics

```java
class Box<T> {

    private T value;

    void setValue(T value) {

        this.value = value;

    }

    T getValue() {

        return value;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Box<String> box = new Box<>();

        box.setValue("Hello Java");

        String value = box.getValue();

        System.out.println(value);

    }

}
```

Notice:

```java
String value = box.getValue();
```

No casting!

### Try This

```java
Box<String> box = new Box<>();

box.setValue(100);
```

Compilation error!

Why?

Because the box accepts String values, not Integer values.

Java detects the problem before running the program.

### Benefits of Generics

| Benefit | Explanation |
|---|---|
| Type Safety | Prevents incompatible types |
| Reusability | One class works with different types |
| No Manual Casting | Reduces unnecessary casting |
| Compile-Time Checking | Detects many type mistakes before execution |
| Maintainability | Makes APIs clearer |
| Better Abstraction | Separates implementation from data type |

---

# 🧬 4. What Is a Type Parameter?

Look at this:

```java
class Box<T> {
}
```

Here:

```java
T
```

is called a type parameter.

A type parameter is a placeholder for a type that will be supplied when the generic class, interface or method is used.

### Common Naming Conventions

Java developers commonly use:

| Symbol | Meaning |
|---|---|
| T | Type |
| E | Element |
| K | Key |
| V | Value |
| N | Number |
| R | Result/Return type |
| S, U | Additional type parameters |

These are conventions, not reserved keywords.

You can technically write:

```java
class Box<Apple> {
}
```

But using meaningful conventional names is better.

### Example

```java
class Container<T> {

    T data;

}
```

Usage:

```java
Container<Integer> c1;

Container<String> c2;

Container<Double> c3;
```

Each declaration specifies the type argument.

### Important Terminology

| Term | Meaning |
|---|---|
| Type Parameter | Placeholder declared by generic code |
| Type Argument | Actual type supplied when using generic code |

Example:

```java
class Box<T> {
}
```

Here T is the type parameter.

```java
Box<String> box;
```

Here String is the type argument.

---

# 🧸 5. Generic Class

### Definition

A generic class is a class that declares one or more type parameters.

### Syntax

```java
class ClassName<T> {

    T variable;

}
```

### Example — Student Storage

```java
class StudentBox<T> {

    private T studentData;

    StudentBox(T studentData) {

        this.studentData = studentData;

    }

    T getData() {

        return studentData;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        StudentBox<String> box1 =
            new StudentBox<>("Aman");

        StudentBox<Integer> box2 =
            new StudentBox<>(101);

        System.out.println(box1.getData());

        System.out.println(box2.getData());

    }

}
```

Output:

```text
Aman
101
```

### Dry Run

First object:

```java
StudentBox<String> box1
```

Type:

```text
T = String
```

Second object:

```java
StudentBox<Integer> box2
```

Type:

```text
T = Integer
```

Both objects use the same generic class definition.

---

# 🔢 6. Multiple Type Parameters

Sometimes one generic type is not enough.

Imagine a student record contains:

- Roll number.
- Student name.

Roll number is Integer.

Name is String.

We need two type parameters.

### Example

```java
class StudentRecord<K, V> {

    private K key;

    private V value;

    StudentRecord(K key, V value) {

        this.key = key;

        this.value = value;

    }

    K getKey() {

        return key;

    }

    V getValue() {

        return value;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        StudentRecord<Integer, String> student =
            new StudentRecord<>(101, "Aman");

        System.out.println(student.getKey());

        System.out.println(student.getValue());

    }

}
```

Output:

```text
101
Aman
```

### Explanation

```java
<K, V>
```

means two type parameters.

For this object:

```java
StudentRecord<Integer, String>
```

Java uses:

```text
K = Integer
V = String
```

### Another Example

```java
class Pair<A, B> {

    A first;

    B second;

}
```

Possible usage:

```java
Pair<String, Integer> pair;
```

---

# 🧱 7. Generic Constructors

A generic constructor declares its own type parameter.

This is possible even inside a non-generic class.

### Example

```java
class Printer {

    <T> Printer(T value) {

        System.out.println(value);

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Printer p1 = new Printer("Hello");

        Printer p2 = new Printer(100);

    }

}
```

Output:

```text
Hello
100
```

### Explanation

```java
<T> Printer(T value)
```

The constructor has its own type parameter T.

It can accept different reference types.

### Important

A generic constructor and generic class are different concepts.

A class does not need to be generic to declare a generic constructor.

---

# 🧠 8. Generic Class with Multiple Methods

Let's build a slightly more useful example.

```java
class Storage<T> {

    private T data;

    void store(T data) {

        this.data = data;

    }

    T retrieve() {

        return data;

    }

    boolean isEmpty() {

        return data == null;

    }

}
```

Usage:

```java
public class Main {

    public static void main(String[] args) {

        Storage<String> storage = new Storage<>();

        System.out.println(storage.isEmpty());

        storage.store("Java Generics");

        System.out.println(storage.retrieve());

        System.out.println(storage.isEmpty());

    }

}
```

Output:

```text
true
Java Generics
false
```

### Industry Connection

Generic storage abstractions are useful in:

- Repository classes.
- Caching systems.
- API response wrappers.
- Data structures.
- Database access layers.
- Utility libraries.

---

# 🧬 PART B — GENERIC METHODS & BOUNDS

# 🧸 9. What Is a Generic Method?

Imagine you have a method that prints values.

You want it to accept:

- Integer.
- String.
- Double.
- Boolean.

Should you create four separate methods?

No!

Use a generic method.

### Definition

A generic method is a method that declares its own type parameter and uses it in its parameters, return type or implementation.

### Syntax

```java
public <T> void methodName(T value) {

}
```

Look at:

```java
<T>
```

It declares the type parameter.

### Example

```java
class Printer {

    public <T> void print(T value) {

        System.out.println(value);

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Printer printer = new Printer();

        printer.print(100);

        printer.print("Hello Java");

        printer.print(99.5);

        printer.print(true);

    }

}
```

Output:

```text
100
Hello Java
99.5
true
```

Same method!

Different data types!

### Why Is This Useful?

We avoid writing:

```java
printInteger()

printString()

printDouble()

printBoolean()
```

Instead:

```java
print(value)
```

One reusable method.

---

# ⚖️ 10. Generic Class vs Generic Method

Important examination topic.

| Generic Class | Generic Method |
|---|---|
| Declares type parameter at class level | Declares type parameter at method level |
| Type parameter can be used throughout the class | Type parameter is scoped to the method |
| Example: `class Box<T>` | Example: `<T> void print(T value)` |
| Type is usually specified when using the class | Type can often be inferred from method arguments |

### Example — Generic Class

```java
class Box<T> {

    T value;

}
```

### Example — Generic Method

```java
static <T> void display(T value) {

    System.out.println(value);

}
```

### Important

A generic class can contain generic methods.

A non-generic class can also contain generic methods.

---

# 🔍 11. Type Inference in Generic Methods

Java can often determine the generic method's type parameter automatically.

Example:

```java
static <T> void display(T value) {

    System.out.println(value);

}
```

Calling:

```java
display("Java");
```

Java infers:

```text
T = String
```

Calling:

```java
display(100);
```

Java infers:

```text
T = Integer
```

You can also specify the type explicitly in suitable contexts:

```java
Main.<String>display("Java");
```

### What Is Type Inference?

Type inference is the compiler's ability to determine type arguments from the surrounding context and method arguments.

---

# 🔐 12. Bounded Type Parameters

Now imagine a method should accept only numbers.

Not String.

Not Boolean.

Only numeric types.

How can we restrict generic types?

Use bounded type parameters.

### Definition

A bounded type parameter restricts the types that can be supplied to a generic class or method.

### Syntax

```java
<T extends SomeClass>
```

Example:

```java
class Calculator<T extends Number> {
}
```

Here T must be Number or a subclass of Number.

### Why `extends`?

In generic bounds, `extends` represents an upper bound.

It can refer to a class or an interface.

### Example

```java
class Calculator<T extends Number> {

    private T number;

    Calculator(T number) {

        this.number = number;

    }

    double getDoubleValue() {

        return number.doubleValue();

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Calculator<Integer> c1 =
            new Calculator<>(100);

        Calculator<Double> c2 =
            new Calculator<>(99.5);

        System.out.println(c1.getDoubleValue());

        System.out.println(c2.getDoubleValue());

    }

}
```

Output:

```text
100.0
99.5
```

### What Types Are Allowed?

```java
Calculator<Integer> c1;

Calculator<Double> c2;

Calculator<Float> c3;

Calculator<Long> c4;
```

Valid.

But:

```java
Calculator<String> c5;
```

Compilation error.

Why?

String does not extend Number.

### Important

Java generics do not directly accept primitive types.

Incorrect:

```java
Box<int> box;
```

Correct:

```java
Box<Integer> box;
```

Common primitive-wrapper pairs:

| Primitive | Wrapper |
|---|---|
| int | Integer |
| double | Double |
| float | Float |
| long | Long |
| char | Character |
| boolean | Boolean |
| byte | Byte |
| short | Short |

Java supports autoboxing and unboxing.

Example:

```java
Box<Integer> box = new Box<>();

box.setValue(10);
```

The primitive int value is automatically boxed into Integer.

---

# 🧩 13. Bounded Generic Method

We can also restrict generic methods.

Example:

```java
public class Calculator {

    public static <T extends Number>
    double square(T number) {

        double value = number.doubleValue();

        return value * value;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        System.out.println(
            Calculator.square(5)
        );

        System.out.println(
            Calculator.square(2.5)
        );

    }

}
```

Output:

```text
25.0
6.25
```

### Why Use Bounded Types?

They allow us to use methods provided by the upper bound.

For example:

```java
number.doubleValue();
```

This method is available through Number.

Without the bound, Java would only know that T is an Object.

---

# 🧬 14. Multiple Bounds

Sometimes one type must satisfy multiple requirements.

Imagine you want a type that:

1. Extends Number.
2. Implements Comparable.

Java allows multiple bounds.

### Syntax

```java
<T extends Number & Comparable<T>>
```

### Example

```java
class NumericBox<T extends Number & Comparable<T>> {

    private T value;

    NumericBox(T value) {

        this.value = value;

    }

    T getValue() {

        return value;

    }

}
```

Usage:

```java
NumericBox<Integer> box =
    new NumericBox<>(100);
```

Valid.

### Important Rule

If a class bound is present, it must appear first.

Correct:

```java
<T extends Number & Comparable<T>>
```

Incorrect:

```java
<T extends Comparable<T> & Number>
```

The class bound, if any, must come before interface bounds.

Multiple interface bounds are also allowed.

---

# 🔌 15. Generic Interfaces

We have studied generic classes.

Now let's understand generic interfaces.

### Definition

A generic interface is an interface that declares one or more type parameters.

### Example

```java
interface Repository<T> {

    void save(T data);

    T find();

}
```

Implementation:

```java
class StudentRepository implements Repository<String> {

    private String student;

    @Override
    public void save(String data) {

        student = data;

    }

    @Override
    public String find() {

        return student;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        StudentRepository repository =
            new StudentRepository();

        repository.save("Aman");

        System.out.println(repository.find());

    }

}
```

Output:

```text
Aman
```

### Another Implementation

```java
class GenericRepository<T> implements Repository<T> {

    private T data;

    @Override
    public void save(T data) {

        this.data = data;

    }

    @Override
    public T find() {

        return data;

    }

}
```

Usage:

```java
Repository<Integer> repository =
    new GenericRepository<>();

repository.save(101);
```

### Why Are Generic Interfaces Useful?

They define reusable contracts.

Examples:

- Repository<T>.
- Comparable<T>.
- Comparator<T>.
- Iterable<T>.
- Supplier<T>.
- Function<T, R>.

We will study Java Collections in Chapter 23 and functional interfaces in Chapter 26.

---

# 🧬 16. Generic Inheritance

Generic classes can participate in inheritance.

Example:

```java
class Box<T> {

    T value;

}

class SpecialBox<T> extends Box<T> {

}
```

Here SpecialBox inherits the same type parameter.

Usage:

```java
SpecialBox<String> box = new SpecialBox<>();
```

### Fixed Type Inheritance

You can also bind a generic superclass to a specific type.

```java
class StringBox extends Box<String> {

}
```

Now StringBox is specifically a Box of String.

### Important

Generic inheritance does not mean:

```java
Box<Integer>
```

is a subtype of:

```java
Box<Number>
```

This leads us to one of the most important generic concepts.

---

# 🚨 17. Why Are Generics Invariant?

Imagine:

```java
Integer extends Number
```

Therefore, an Integer is a Number.

So you might think:

```java
Box<Integer>
```

should also be a:

```java
Box<Number>
```

But Java does not allow this.

Example:

```java
Box<Integer> integerBox = new Box<>();

Box<Number> numberBox = integerBox;
```

Compilation error!

Why?

Because generics are invariant.

### Definition

Generic types are invariant in Java by default, meaning that different type arguments do not automatically create subtype relationships.

### Why Does Java Do This?

Imagine Java allowed:

```java
Box<Number> numberBox = integerBox;
```

Then:

```java
numberBox.setValue(99.5);
```

Now the original Box<Integer> would contain a Double.

That would violate type safety.

### Visual Explanation

```text
Integer extends Number

But:

Box<Integer> is NOT a subtype of Box<Number>
```

### Memory Trick

```text
Integer → Number
Yes, inheritance works.

Box<Integer> → Box<Number>
No, not automatically.
```

Wildcards help us express safe relationships between generic types.

---

# 🧠 PART C — WILDCARDS

# 🧸 18. What Is a Wildcard?

Imagine you receive a box.

You don't know exactly what type it stores.

You only know that it stores some kind of object.

Java provides the wildcard:

```java
?
```

### Definition

A wildcard represents an unknown type argument in a parameterized type.

Example:

```java
Box<?> box;
```

This means:

A Box of some unknown type.

### Example

```java
static void display(Box<?> box) {

    System.out.println(box.getValue());

}
```

It can accept:

```java
Box<Integer>
```

```java
Box<String>
```

```java
Box<Double>
```

### Important

You can safely read values from Box<?> as Object.

But you generally cannot add arbitrary non-null values to it because its exact type is unknown.

Example:

```java
Box<?> box = new Box<String>();

// box.setValue("Hello"); // Compilation error
```

Why?

Java cannot guarantee that the unknown type accepts String.

The only value that can generally be assigned through a reference of this kind is null, assuming the method accepts the corresponding type.

---

# 🔵 19. Unbounded Wildcard

Syntax:

```java
<?>
```

### Definition

An unbounded wildcard represents a generic type with an unknown type argument and no additional upper or lower bound.

### Example

```java
import java.util.List;

public class Main {

    static void display(List<?> list) {

        for (Object value : list) {

            System.out.println(value);

        }

    }

    public static void main(String[] args) {

        List<String> names =
            List.of("Aman", "Rahul");

        List<Integer> numbers =
            List.of(10, 20, 30);

        display(names);

        display(numbers);

    }

}
```

Output:

```text
Aman
Rahul
10
20
30
```

### Why Is It Useful?

When a method needs to read or process elements without depending on their exact type.

---

# 🟢 20. Upper-Bounded Wildcard

Imagine a method calculates the sum of numbers.

It should accept:

- List<Integer>.
- List<Double>.
- List<Float>.

We can use an upper-bounded wildcard.

### Syntax

```java
<? extends Number>
```

### Definition

An upper-bounded wildcard restricts the unknown type to a specified type or its subtypes.

### Example

```java
import java.util.List;

public class Main {

    static double calculateSum(
            List<? extends Number> numbers) {

        double sum = 0;

        for (Number number : numbers) {

            sum += number.doubleValue();

        }

        return sum;

    }

    public static void main(String[] args) {

        List<Integer> integers =
            List.of(10, 20, 30);

        List<Double> doubles =
            List.of(1.5, 2.5, 3.5);

        System.out.println(
            calculateSum(integers)
        );

        System.out.println(
            calculateSum(doubles)
        );

    }

}
```

Output:

```text
60.0
7.5
```

### Why Does This Work?

Because Integer and Double are subclasses of Number.

Java allows both lists to be passed to the method.

### Can We Add an Integer to This List?

Generally, no.

Example:

```java
static void process(List<? extends Number> numbers) {

    // numbers.add(10); // Compilation error

}
```

Why?

Because the actual list could be:

```java
List<Double>
```

Adding an Integer would violate type safety.

### Important

For an upper-bounded wildcard:

- Reading elements as Number is safe.
- Adding arbitrary non-null values is not safe.

---

# 🟡 21. Lower-Bounded Wildcard

Now imagine you want to insert Integer values into a list.

But the list may be:

- List<Integer>.
- List<Number>.
- List<Object>.

Use a lower-bounded wildcard.

### Syntax

```java
<? super Integer>
```

### Definition

A lower-bounded wildcard specifies a type that is Integer or one of its supertypes.

### Example

```java
import java.util.List;

public class Main {

    static void addNumbers(
            List<? super Integer> list) {

        list.add(10);

        list.add(20);

        list.add(30);

    }

    public static void main(String[] args) {

        List<Number> numbers =
            new java.util.ArrayList<>();

        addNumbers(numbers);

        System.out.println(numbers);

    }

}
```

Output:

```text
[10, 20, 30]
```

### Why Does This Work?

Number is a supertype of Integer.

Object is also a supertype of Integer.

Therefore:

```java
List<Integer>
```

```java
List<Number>
```

```java
List<Object>
```

can all be accepted by:

```java
List<? super Integer>
```

### Can We Read Values?

Yes, but the safe general type is Object.

Example:

```java
static void display(List<? super Integer> list) {

    for (Object value : list) {

        System.out.println(value);

    }

}
```

Why Object?

Because the actual list could be List<Object>.

Java cannot promise that every retrieved element is an Integer.

---

# ⚖️ 22. Upper-Bounded vs Lower-Bounded Wildcards

Very important.

| Upper-Bounded | Lower-Bounded |
|---|---|
| `? extends Number` | `? super Integer` |
| Accepts Number or its subtypes | Accepts Integer or its supertypes |
| Useful when reading values as Number | Useful when inserting Integer values |
| Adding arbitrary values is restricted | Adding Integer values is safe |
| Reading type is Number | Reading type is Object |

### Memory Trick

```text
extends → Read / Producer 📤

super → Write / Consumer 📥
```

This leads to a famous principle.

---

# 🧠 23. PECS Principle

PECS stands for:

**Producer Extends, Consumer Super.**

This is a very important Java Generics design principle.

### Producer Extends

If a structure produces values for your method to read, use:

```java
? extends T
```

Example:

```java
static double sum(List<? extends Number> values) {

    double total = 0;

    for (Number number : values) {

        total += number.doubleValue();

    }

    return total;

}
```

The list produces Number values.

### Consumer Super

If a structure consumes values that your method inserts, use:

```java
? super T
```

Example:

```java
static void addIntegers(
        List<? super Integer> values) {

    values.add(10);

    values.add(20);

}
```

The list consumes Integer values.

### Practical Example

```java
import java.util.ArrayList;
import java.util.List;

public class Main {

    static void copy(
            List<? extends Number> source,
            List<? super Number> destination) {

        for (Number value : source) {

            destination.add(value);

        }

    }

    public static void main(String[] args) {

        List<Integer> source =
            List.of(10, 20, 30);

        List<Object> destination =
            new ArrayList<>();

        copy(source, destination);

        System.out.println(destination);

    }

}
```

Output:

```text
[10, 20, 30]
```

### Explanation

Source:

```java
List<? extends Number>
```

We read Number values from it.

Destination:

```java
List<? super Number>
```

We insert Number values into it.

### PECS Summary

| Requirement | Use |
|---|---|
| Read values of T | `? extends T` |
| Insert values of T | `? super T` |
| Read and write exact T | Usually `T` |
| Accept unknown type without needing to write | `?` |

---

# 🧬 24. Type Erasure

Now we reach one of the most important internal concepts of Java Generics.

Imagine:

```java
Box<String>
```

And:

```java
Box<Integer>
```

Are these completely separate runtime classes?

No.

Java generally implements generics using a technique called type erasure.

### Definition

Type erasure is the process by which the Java compiler removes most generic type information during compilation, replacing type parameters with their bounds or Object and inserting necessary casts and checks.

### Example

Generic class:

```java
class Box<T> {

    private T value;

    void setValue(T value) {

        this.value = value;

    }

    T getValue() {

        return value;

    }

}
```

Conceptually, after type erasure, it resembles:

```java
class Box {

    private Object value;

    void setValue(Object value) {

        this.value = value;

    }

    Object getValue() {

        return value;

    }

}
```

This is a conceptual illustration, not an exact decompilation of every compiler-generated detail.

The compiler also inserts necessary casts at usage sites.

### Example

```java
Box<String> box = new Box<>();

box.setValue("Java");

String value = box.getValue();
```

Conceptually, the compiler handles the conversion needed to retrieve a String.

### What Happens With Bounded Types?

Example:

```java
class Calculator<T extends Number> {

    T value;

}
```

After erasure, T is represented using its leftmost bound:

```java
class Calculator {

    Number value;

}
```

### Why Does Java Use Type Erasure?

Java generics were designed to preserve compatibility with older Java code and the existing JVM ecosystem.

### Important Consequences

1. Generic type arguments are generally not available through ordinary runtime class information.
2. You cannot directly instantiate a type parameter using `new T()`.
3. You cannot create arrays of a non-reifiable type such as `new T[10]`.
4. You cannot overload methods solely by changing their generic type arguments when erasure produces the same signature.
5. Certain runtime type checks involving parameterized types are restricted.

---

# 🔍 25. Generic Type Information at Runtime

Consider:

```java
Box<String> stringBox = new Box<>();

Box<Integer> integerBox = new Box<>();
```

At runtime:

```java
System.out.println(
    stringBox.getClass() == integerBox.getClass()
);
```

Output:

```text
true
```

Why?

Both objects are instances of the same runtime class:

```java
Box
```

The generic type arguments are not represented as separate runtime classes.

### Important

Java reflection can preserve some generic declaration metadata in class files.

However, ordinary runtime object type information does not distinguish Box<String> from Box<Integer>.

This distinction is important.

---

# ⚠️ 26. What Is a Raw Type?

Before generics, Java code often used generic classes without type arguments.

Example:

```java
Box box = new Box();
```

This is called a raw type.

### Definition

A raw type is the name of a generic class or interface used without specifying its type arguments.

### Example

```java
Box box = new Box();

box.setValue("Java");

box.setValue(100);
```

This code may compile with warnings because raw types bypass many generic type checks.

### Problem

```java
Box box = new Box();

box.setValue(100);

String value = (String) box.getValue();
```

Runtime ClassCastException!

### Better Approach

```java
Box<String> box = new Box<>();

box.setValue("Java");
```

### Important

Raw types exist mainly for backward compatibility with pre-generics Java code.

Avoid using them in new code unless a specific interoperability requirement demands them.

---

# 🧩 27. Generic Arrays

Can we create:

```java
T[] values = new T[10];
```

No.

This is generally illegal in Java.

### Why?

Because Java generics use type erasure, while arrays are reified.

Array objects know their runtime component type.

For example:

```java
String[] names = new String[5];
```

At runtime, the array knows it is a String array.

But:

```java
new T[10]
```

cannot determine the actual runtime component type of T.

### Example — Incorrect

```java
class Box<T> {

    T[] values = new T[10];

}
```

Compilation error.

### Alternative 1 — Use Object Array Carefully

```java
class Box<T> {

    private Object[] values = new Object[10];

}
```

But you must manage casts and type safety carefully.

### Alternative 2 — Use Collections

```java
import java.util.ArrayList;
import java.util.List;

class Box<T> {

    private List<T> values = new ArrayList<>();

}
```

This is usually preferable.

### Alternative 3 — Use Array Creation Through Class Information

Advanced code can use reflection:

```java
import java.lang.reflect.Array;

class GenericArray<T> {

    private final T[] values;

    @SuppressWarnings("unchecked")
    GenericArray(Class<T> type, int size) {

        values = (T[]) Array.newInstance(type, size);

    }

}
```

Usage:

```java
GenericArray<String> array =
    new GenericArray<>(String.class, 10);
```

This works because the component class is supplied explicitly.

The unchecked cast is justified by the controlled construction, but such code should be carefully designed.

---

# 🚨 28. Heap Pollution

This is an advanced concept.

### Definition

Heap pollution occurs when a variable of a parameterized type refers to an object that is not of the expected parameterized type.

It can lead to runtime type errors.

### Example

```java
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {

        List<String> names =
            new ArrayList<>();

        List raw = names;

        raw.add(100);

        String name = names.get(0);

        System.out.println(name);

    }

}
```

This code may compile with unchecked warnings.

But at runtime, retrieving the Integer as a String causes ClassCastException.

### What Happened?

Initially:

```text
List<String>
```

Then raw type was used:

```text
List
```

It allowed an Integer to enter the list.

Now the generic promise has been violated.

### Prevention

- Avoid raw types.
- Avoid unnecessary unchecked casts.
- Use generic APIs correctly.
- Review warnings.
- Use `@SuppressWarnings` only when justified and narrowly scoped.

---

# 🧠 29. Type Safety

What exactly does type safety mean?

Imagine a box is declared:

```java
Box<Integer> box = new Box<>();
```

The compiler prevents:

```java
box.setValue("Hello");
```

This means the program cannot accidentally insert an incompatible type through that correctly typed reference.

### Definition

Type safety means that values are used according to their declared types, preventing incompatible operations and reducing type-related errors.

### Generics Improve Type Safety Because:

1. They detect incompatible assignments at compile time.
2. They reduce unsafe casting.
3. They make APIs explicit.
4. They help prevent accidental type mismatches.
5. They support reusable data structures.

### Important

Generics improve type safety, but they do not eliminate every possible runtime error.

For example, a generic Box can still contain null if its implementation allows it.

A method can still throw an exception.

Generics are not a replacement for validation or runtime error handling.

---

# 🧰 30. Generic Utility Methods — Practical Examples

Let's build some useful methods.

### Example 1 — Display Any Array

```java
public class Utility {

    public static <T> void display(T[] array) {

        for (T value : array) {

            System.out.println(value);

        }

    }

}
```

Usage:

```java
String[] names = {"Aman", "Rahul"};

Integer[] numbers = {10, 20, 30};

Utility.display(names);

Utility.display(numbers);
```

### Example 2 — Find First Element

```java
public class Utility {

    public static <T> T first(T[] array) {

        if (array == null || array.length == 0) {

            throw new IllegalArgumentException(
                "Array cannot be empty"
            );

        }

        return array[0];

    }

}
```

Usage:

```java
String[] names = {"Aman", "Rahul"};

System.out.println(Utility.first(names));
```

Output:

```text
Aman
```

### Example 3 — Swap Two Elements

```java
public class Utility {

    public static <T> void swap(
            T[] array,
            int first,
            int second) {

        T temp = array[first];

        array[first] = array[second];

        array[second] = temp;

    }

}
```

Usage:

```java
Integer[] numbers = {10, 20, 30};

Utility.swap(numbers, 0, 2);
```

Output after displaying the array:

```text
[30, 20, 10]
```

### Skills Practised

- Generic methods.
- Type inference.
- Array traversal.
- Generic references.
- Input validation.

---

# 🏢 31. Hypothetical Industry Reality Check — Backend Repository Design

Imagine a software company is building a backend application.

It manages:

- Students.
- Products.
- Employees.
- Orders.
- Payments.

A beginner might create separate storage classes:

```text
StudentRepository
ProductRepository
EmployeeRepository
OrderRepository
PaymentRepository
```

Each class contains almost identical save and find operations.

This creates duplicated code.

### Problem

Repeated repository logic increases maintenance effort.

### Root Cause

The implementation is unnecessarily dependent on individual data types.

### Solution

Create a generic repository abstraction.

### Step 01 — Generic Repository Interface

```java
interface Repository<T, ID> {

    void save(ID id, T value);

    T findById(ID id);

    boolean deleteById(ID id);

}
```

This interface can work with different entity types and identifiers.

### Step 02 — Generic In-Memory Implementation

```java
import java.util.HashMap;
import java.util.Map;

class InMemoryRepository<T, ID>
        implements Repository<T, ID> {

    private final Map<ID, T> storage =
        new HashMap<>();

    @Override
    public void save(ID id, T value) {

        if (id == null || value == null) {

            throw new IllegalArgumentException(
                "ID and value cannot be null"
            );

        }

        storage.put(id, value);

    }

    @Override
    public T findById(ID id) {

        return storage.get(id);

    }

    @Override
    public boolean deleteById(ID id) {

        return storage.remove(id) != null;

    }

}
```

### Step 03 — Student Entity

```java
class Student {

    private final int id;

    private final String name;

    Student(int id, String name) {

        this.id = id;

        this.name = name;

    }

    @Override
    public String toString() {

        return id + " - " + name;

    }

}
```

### Step 04 — Product Entity

```java
class Product {

    private final int id;

    private final String name;

    Product(int id, String name) {

        this.id = id;

        this.name = name;

    }

    @Override
    public String toString() {

        return id + " - " + name;

    }

}
```

### Step 05 — Use the Same Repository

```java
public class Main {

    public static void main(String[] args) {

        Repository<Student, Integer> students =
            new InMemoryRepository<>();

        students.save(
            101,
            new Student(101, "Aman")
        );

        Repository<Product, Integer> products =
            new InMemoryRepository<>();

        products.save(
            501,
            new Product(501, "Laptop")
        );

        System.out.println(
            students.findById(101)
        );

        System.out.println(
            products.findById(501)
        );

    }

}
```

Output:

```text
101 - Aman

501 - Laptop
```

### What Did We Achieve?

| Requirement | Generic Solution |
|---|---|
| Store Students | Repository<Student, Integer> |
| Store Products | Repository<Product, Integer> |
| Store Employees | Repository<Employee, Integer> |
| Store Orders | Repository<Order, String> |
| Reuse logic | Generic Repository |
| Type safety | Compile-time checking |

### Testing Strategy

Test:

1. Saving a Student.
2. Retrieving a Student.
3. Saving a Product.
4. Retrieving a Product.
5. Deleting an existing ID.
6. Deleting a missing ID.
7. Passing null ID.
8. Passing null value.
9. Attempting an incompatible type assignment.

### Trade-Offs

Generics reduce duplication and improve type safety.

But generic abstractions should not be created unnecessarily.

A repository that tries to support every imaginable operation may become difficult to maintain.

Also, this implementation is in-memory only. It does not provide database persistence, concurrency control or transaction management.

### Career Connection

Generic programming is important in:

- Java backend development.
- Spring Data repositories.
- Android architecture.
- API response models.
- Data structures.
- Libraries and frameworks.
- Enterprise application development.

---

# ⚠️ 32. Common Beginner Mistakes

### Mistake 01 — Using Primitive Types as Generic Arguments

Incorrect:

```java
Box<int> box;
```

Correct:

```java
Box<Integer> box;
```

### Mistake 02 — Assuming Box<Integer> Is Box<Number>

Incorrect:

```java
Box<Number> box =
    new Box<Integer>();
```

Generics are invariant.

### Mistake 03 — Confusing T and ?

`T` is a declared type parameter.

`?` represents an unknown type argument.

### Mistake 04 — Trying to Instantiate T Directly

Incorrect:

```java
T value = new T();
```

Java cannot directly instantiate a type parameter like this.

### Mistake 05 — Creating Generic Arrays

Incorrect:

```java
T[] array = new T[10];
```

Use collections or an explicitly supplied runtime component type where appropriate.

### Mistake 06 — Using Raw Types

Bad:

```java
List list = new ArrayList();
```

Better:

```java
List<String> list = new ArrayList<>();
```

### Mistake 07 — Confusing extends and super

Remember:

```java
? extends Number
```

is upper-bounded.

```java
? super Integer
```

is lower-bounded.

### Mistake 08 — Assuming Type Erasure Removes All Generic Information Everywhere

Generic type arguments are generally erased from ordinary runtime object types.

However, some generic declaration metadata can remain in class files and be available through reflection.

### Mistake 09 — Overusing Wildcards

If a method needs to read and write values of exactly the same type, a type parameter may be clearer.

### Mistake 10 — Ignoring Unchecked Warnings

Warnings can reveal unsafe raw-type usage or unchecked casts.

Do not suppress them without understanding the reason.

---

# 🧰 33. Professional Coding Practices

1. Prefer generic types over raw types.
2. Use meaningful type parameters.
3. Use the diamond operator where appropriate.
4. Apply bounds only when needed.
5. Use wildcards to express flexible APIs.
6. Follow PECS when designing producer-consumer APIs.
7. Avoid unnecessary unchecked casts.
8. Avoid unnecessary generic complexity.
9. Keep generic methods focused.
10. Preserve compile-time type safety.
11. Handle null values intentionally.
12. Review compiler warnings.
13. Use collections instead of generic arrays in most application code.
14. Document complicated wildcard APIs.
15. Prefer readable type relationships over clever generic tricks.

### Senior Engineer's Rule

Before making a class generic, ask:

"Does this class genuinely need to operate on multiple types, and can the compiler enforce the relationship between those types?"

Generics should improve API clarity, not make code unnecessarily complicated.

---

# 🎓 34. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define Generics.
2. What is a generic class?
3. What is a type parameter?
4. What is a generic method?
5. What is a bounded type parameter?
6. What is a wildcard?
7. What is an unbounded wildcard?
8. What is an upper-bounded wildcard?
9. What is a lower-bounded wildcard?
10. Define type erasure.
11. What is a raw type?
12. What is type safety?
13. What is heap pollution?
14. What is a generic interface?
15. What is the PECS principle?

## Important 5-Mark Questions

1. Explain the advantages of Generics.
2. Explain generic classes with a program.
3. Explain generic methods with a program.
4. Differentiate generic classes and generic methods.
5. Explain bounded type parameters.
6. Explain multiple bounds.
7. Explain generic interfaces.
8. Explain generic inheritance.
9. Differentiate `T` and `?`.
10. Explain unbounded wildcards.
11. Explain upper-bounded wildcards.
12. Explain lower-bounded wildcards.
13. Explain the PECS principle.
14. Explain type erasure.
15. Explain raw types.

## Important 10-Mark Questions

1. Explain Java Generics and their advantages with suitable examples.
2. Explain generic classes and generic methods with programs.
3. Explain bounded type parameters and multiple bounds.
4. Explain generic interfaces and generic inheritance.
5. Explain different types of wildcards in Java.
6. Differentiate upper-bounded and lower-bounded wildcards.
7. Explain the PECS principle with suitable examples.
8. Explain type erasure and its consequences.
9. Explain raw types, heap pollution and type safety.
10. Design a generic repository or storage system.

### AKTU Answer-Writing Strategy

For a Generics question:

1. Definition.
2. Need for Generics.
3. Syntax.
4. Generic class example.
5. Generic method example.
6. Advantages.

For wildcard questions:

1. Define wildcard.
2. Explain `?`.
3. Explain `? extends T`.
4. Explain `? super T`.
5. Give programs.
6. Explain PECS.

For type erasure:

1. Definition.
2. Compile-time generic checking.
3. Erasure of unbounded type parameters to Object.
4. Erasure of bounded parameters to their leftmost bound.
5. Runtime implications.
6. Limitations.

---

# 🧪 35. Internship Assignments

Your senior developer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Generic Box

Create a generic Box class.

Requirements:

1. Store a value of type T.
2. Add setter and getter methods.
3. Test Integer.
4. Test String.
5. Test Double.
6. Explain why incompatible types are rejected.

Skills tested:

- Generic classes.
- Type parameters.
- Type safety.

## 🟡 Assignment 02 — Intermediate

### Task: Generic Calculator

Create a generic calculator.

Requirements:

1. Use a bounded type parameter.
2. Restrict T to Number.
3. Implement sum.
4. Implement square.
5. Accept Integer and Double.
6. Explain why String is rejected.

Skills tested:

- Bounded type parameters.
- Generic methods.
- Number class.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Generic Repository System

Create:

```text
Repository<T, ID>
       |
       ▼
InMemoryRepository<T, ID>
       |
       ├── Student
       |
       ├── Product
       |
       └── Employee
```

Requirements:

1. Create a generic Repository interface.
2. Implement save.
3. Implement findById.
4. Implement deleteById.
5. Use multiple type parameters.
6. Use HashMap internally.
7. Prevent null IDs and values.
8. Add suitable tests.
9. Explain type erasure.
10. Explain why raw types should be avoided.

Skills tested:

- Generic interfaces.
- Generic classes.
- Type parameters.
- Collections.
- API design.
- Type safety.
- Testing.

---

# 🧠 36. Final Knowledge Check

Try answering these without looking at the notes.

1. What are Generics?
2. Why were Generics introduced?
3. What is a generic class?
4. What is a type parameter?
5. Differentiate type parameter and type argument.
6. What is a generic method?
7. What is the difference between generic class and generic method?
8. What is type inference?
9. What is a bounded type parameter?
10. Why do we use `extends` in generic bounds?
11. What are multiple bounds?
12. What is a generic interface?
13. What is generic inheritance?
14. Why are Java generics invariant?
15. What is a wildcard?
16. What is an unbounded wildcard?
17. What is an upper-bounded wildcard?
18. What is a lower-bounded wildcard?
19. Explain PECS.
20. What is type erasure?
21. What happens to an unbounded type parameter after erasure?
22. What is a raw type?
23. Why should raw types be avoided?
24. Why can't we directly create `new T()`?
25. Why can't we create `new T[10]`?
26. What is heap pollution?
27. What is type safety?
28. Can primitive types be used as generic arguments?
29. Can Box<Integer> be assigned to Box<Number>?
30. Why are generics important in repository design?

---

# 🏁 37. Internship Day 21 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Generics | Understand reusable type-safe code |
| Type Parameters | Declare generic types |
| Generic Classes | Create reusable classes |
| Multiple Parameters | Work with multiple types |
| Generic Constructors | Declare constructor type parameters |
| Generic Methods | Create reusable methods |
| Type Inference | Understand compiler inference |
| Bounded Types | Restrict allowed types |
| Multiple Bounds | Combine type requirements |
| Generic Interfaces | Design generic contracts |
| Generic Inheritance | Understand type relationships |
| Invariance | Understand generic subtype restrictions |
| Wildcards | Work with unknown type arguments |
| Upper Bounds | Use `? extends T` |
| Lower Bounds | Use `? super T` |
| PECS | Design producer-consumer APIs |
| Type Erasure | Understand runtime behavior |
| Raw Types | Identify unsafe legacy usage |
| Heap Pollution | Understand type-safety violations |
| Repository Design | Build reusable storage abstractions |

---

# 🎉 Congratulations, Junior Java Developer!

You have completed another major Java programming chapter.

Let's revise the most important syntax.

### Generic Class

```java
class Box<T> {

    T value;

}
```

### Multiple Type Parameters

```java
class Pair<K, V> {

    K key;

    V value;

}
```

### Generic Method

```java
static <T> void display(T value) {

    System.out.println(value);

}
```

### Bounded Type

```java
class Calculator<T extends Number> {

}
```

### Generic Interface

```java
interface Repository<T> {

    void save(T value);

}
```

### Unbounded Wildcard

```java
List<?> values;
```

### Upper-Bounded Wildcard

```java
List<? extends Number> values;
```

### Lower-Bounded Wildcard

```java
List<? super Integer> values;
```

### PECS

```text
Producer → extends

Consumer → super
```

### Type Erasure

Generic type parameters are mostly removed from ordinary runtime type representations during compilation.

---

# 🧠 The Engineering Mindset

A beginner thinks:

"How do I create a box for Integer and another box for String?"

A programmer thinks:

"Can I create one generic Box<T>?"

An engineer thinks:

"How can I design a reusable, type-safe API that supports multiple domain models without unsafe casting or unnecessary coupling?"

That is the real power of Generics.

**Generics are not just about writing less code. They are about expressing relationships between types so the compiler can help protect your software.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 22 — Multithreading, Thread Lifecycle & Synchronization

Imagine tumhare laptop mein:

- 🎵 Music player running.
- 🌐 Browser downloading a file.
- 💻 Code editor compiling a project.
- 📥 Background update running.

All these activities can make progress without requiring you to wait for each one to finish before starting another.

How?

Welcome to the world of **Multithreading!** 🧵

In Chapter 22, we will learn:

- Process vs thread.
- What is multithreading?
- Thread creation.
- Thread class.
- Runnable interface.
- Thread lifecycle.
- Thread scheduling.
- `start()` vs `run()`.
- `sleep()`.
- `join()`.
- Synchronization.
- Race conditions.
- Critical sections.
- Deadlocks.
- `volatile`.
- Atomic variables.
- Inter-thread communication.
- ExecutorService.
- Concurrent programming practices.

**Next day, we will teach Java how to do multiple jobs without turning the application into a traffic jam!** 😂🚦
