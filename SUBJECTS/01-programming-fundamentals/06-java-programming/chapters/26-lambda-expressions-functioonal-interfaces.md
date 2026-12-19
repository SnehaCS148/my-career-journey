
# Chapter 26 — Lambda Expressions & Functional Interfaces

### ☕ Java Programming Internship — Day 26

**Role:** Junior Java Developer Intern  
**Department:** Modern Java & Functional Programming  
**Level:** Beginner → Intermediate → Engineering Challenge

---

# 🎯 1. Learning Objectives

By the end of this chapter, you will understand:

| No. | Topic |
|---|---|
| 1 | Functional Programming |
| 2 | Imperative vs Declarative Programming |
| 3 | What is Lambda Expression? |
| 4 | Lambda Syntax |
| 5 | Lambda Parameters |
| 6 | Lambda Return Values |
| 7 | Block Lambda |
| 8 | Functional Interface |
| 9 | @FunctionalInterface |
| 10 | Anonymous Inner Classes |
| 11 | Lambda vs Anonymous Class |
| 12 | Built-in Functional Interfaces |
| 13 | Predicate |
| 14 | Function |
| 15 | Consumer |
| 16 | Supplier |
| 17 | BiFunction |
| 18 | UnaryOperator |
| 19 | BinaryOperator |
| 20 | BiPredicate and BiConsumer |
| 21 | Lambda with Collections |
| 22 | Lambda with Comparator |
| 23 | Method References |
| 24 | Variable Capture |
| 25 | Effectively Final Variables |
| 26 | Lambda Scope and `this` |
| 27 | Exception Handling in Lambdas |
| 28 | Practical Industry Applications |

---

# 🧸 PART A — UNDERSTANDING FUNCTIONAL PROGRAMMING

# 2. What Is Programming Paradigm?

Imagine tumhare paas ek robot hai. 🤖

Tum usko bolte ho:

1. Kitchen mein jao.
2. Ek glass uthao.
3. Water bottle kholo.
4. Glass mein paani daalo.
5. Glass lekar wapas aao.

Tumne robot ko har step explain kiya.

This is similar to an **imperative programming approach**.

Now imagine tum robot ko sirf bolte ho:

"Give me a glass of water."

Robot internally decide karta hai ki kaise kaam complete karna hai.

This resembles a **declarative programming approach**.

### Definition

A programming paradigm is a style or approach used to design and write computer programs.

Common paradigms:

- Imperative Programming.
- Object-Oriented Programming.
- Functional Programming.
- Declarative Programming.
- Procedural Programming.

Java supports multiple programming styles.

It is primarily object-oriented, but also supports functional programming features.

---

# 3. What Is Functional Programming?

Functional programming is a programming approach that emphasizes functions, behavior composition, and avoiding unnecessary mutable state.

Simple language:

Instead of writing every operation as a long sequence of instructions, we can express operations using functions and reusable behavior.

### Real-Life Example

Imagine a marks calculator.

Input:

```text
70, 80, 90
```

Required operation:

```text
Increase each mark by 5.
```

Expected output:

```text
75, 85, 95
```

A function represents the transformation:

```text
Input → Function → Output
```

Visual:

```text
     70
      |
      ▼
  Add 5 Function
      |
      ▼
     75
```

This idea of passing and composing behavior is important in functional programming.

### Important Functional Programming Concepts

| Concept | Meaning |
|---|---|
| First-class functions | Functions can be treated as values in a language |
| Higher-order functions | Functions can accept or return other functions |
| Pure functions | Same input produces same output without observable side effects |
| Immutability | Avoid changing existing data |
| Function composition | Combine smaller functions to create larger behavior |

Java supports functional programming features, but it is not a purely functional language.

For example, Java allows mutable objects, side effects and traditional loops.

---

# 4. Imperative vs Declarative Programming

Let's compare both approaches.

### Imperative Approach

Task: Print all even numbers.

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<Integer> numbers =
            List.of(1, 2, 3, 4, 5, 6);

        for (Integer number : numbers) {

            if (number % 2 == 0) {

                System.out.println(number);

            }

        }

    }

}
```

Output:

```text
2
4
6
```

We explicitly explain:

- Visit each number.
- Check whether it is even.
- Print it.

### Declarative Style Using Stream API

```java
import java.util.*;

public class Main {

    public static void main(String[] args) {

        List<Integer> numbers =
            List.of(1, 2, 3, 4, 5, 6);

        numbers.stream()
               .filter(n -> n % 2 == 0)
               .forEach(System.out::println);

    }

}
```

Output:

```text
2
4
6
```

Here we express:

- Filter even numbers.
- Print each result.

**Important:** The Stream API will be covered in detail in Chapter 27.

---

# ⚡ PART B — LAMBDA EXPRESSIONS

# 5. What Is a Lambda Expression?

Imagine your manager asks:

"Write a small piece of behavior that takes two numbers and adds them."

Traditional approach:

```java
class Calculator {

    int add(int a, int b) {

        return a + b;

    }

}
```

You created an entire class just to describe addition.

Java 8 introduced Lambda Expressions to represent function-like behavior more concisely.

### Definition

A Lambda Expression is an anonymous function-like expression that can be used to provide an implementation of a functional interface.

Simple language:

Lambda is a short way to describe behavior without writing a separate named method or traditional anonymous class.

### Basic Syntax

```java
(parameters) -> expression
```

Example:

```java
(a, b) -> a + b
```

Let's break it down.

```text
(a, b) → a + b
  |        |
  |        |
Inputs   Operation
```

Here:

- `a` and `b` are parameters.
- `->` is the lambda operator.
- `a + b` is the expression.

### Another Example

```java
name -> System.out.println(name)
```

Meaning:

Take a name and print it.

---

# 6. Understanding Lambda Syntax

There are different ways to write lambdas.

### Case 1 — No Parameters

```java
() -> System.out.println("Hello Java")
```

Output:

```text
Hello Java
```

### Case 2 — One Parameter

```java
name -> System.out.println(name)
```

Parentheses around one parameter can be omitted when its type is inferred.

### Case 3 — Multiple Parameters

```java
(a, b) -> a + b
```

### Case 4 — Explicit Parameter Types

```java
(int a, int b) -> a + b
```

### Case 5 — Block Lambda

```java
(a, b) -> {

    int result = a + b;

    return result;

}
```

### Important

If the lambda body is a block and the target functional method returns a value, use an explicit `return` where required.

---

# 7. Your First Lambda Program

Let's create a simple calculator.

```java
public class Main {

    public static void main(String[] args) {

        Calculator add =
            (a, b) -> a + b;

        System.out.println(
            add.calculate(10, 20)
        );

    }

}

@FunctionalInterface
interface Calculator {

    int calculate(int a, int b);

}
```

Output:

```text
30
```

Wait! What is Calculator?

Don't worry.

It is a Functional Interface.

We will understand it in the next section.

For now, remember:

```java
(a, b) -> a + b
```

provides the implementation of the single abstract method.

---

# 8. Expression Lambda vs Block Lambda

### Expression Lambda

```java
(a, b) -> a + b
```

Suitable for a single expression.

### Block Lambda

```java
(a, b) -> {

    int sum = a + b;

    System.out.println("Calculating...");

    return sum;

}
```

Suitable when multiple statements are required.

### Important Rule

Expression lambda:

```java
(a, b) -> a + b
```

Block lambda:

```java
(a, b) -> {

    return a + b;

}
```

Both can represent the same calculation.

---

# 🧩 PART C — FUNCTIONAL INTERFACES

# 9. What Is an Interface?

Before functional interfaces, remember a normal Java interface.

An interface defines a contract that implementing classes must follow.

Example:

```java
interface Animal {

    void sound();

}
```

A class can implement it:

```java
class Dog implements Animal {

    @Override
    public void sound() {

        System.out.println("Bark");

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        animal.sound();

    }

}
```

Output:

```text
Bark
```

Now imagine the interface contains only one abstract method.

That is where functional interfaces enter the picture.

---

# 10. What Is a Functional Interface?

### Definition

A Functional Interface is an interface that has exactly one abstract method.

It is also known as a SAM interface.

SAM means:

**Single Abstract Method.**

Example:

```java
@FunctionalInterface
interface Greeting {

    void sayHello();

}
```

This is a functional interface.

Why?

Because it contains exactly one abstract method:

```java
void sayHello();
```

### Can It Have Other Methods?

Yes!

A functional interface can also have:

- Default methods.
- Static methods.
- Private methods.

These do not count as additional abstract methods.

Example:

```java
@FunctionalInterface
interface Greeting {

    void sayHello();

    default void message() {

        System.out.println("Welcome!");

    }

    static void info() {

        System.out.println("Greeting Interface");

    }

}
```

This is still a functional interface.

### Important

An interface may have multiple inherited abstract method declarations but still qualify as functional if they correspond to one compatible abstract method signature under the Java language rules.

For beginners, remember the central rule:

**One abstract method contract.**

---

# 11. What Is @FunctionalInterface?

It is an annotation.

```java
@FunctionalInterface
```

It tells the compiler:

"This interface is intended to be a functional interface."

If you accidentally introduce another incompatible abstract method, the compiler reports an error.

Example:

```java
@FunctionalInterface
interface Calculator {

    int add(int a, int b);

    int subtract(int a, int b);

}
```

Compilation error:

```text
Invalid functional interface
```

Why?

Because there are two distinct abstract method contracts.

### Is Annotation Mandatory?

No.

An interface with one abstract method can be used as a functional interface without the annotation.

But using the annotation is good practice.

---

# 12. Lambda vs Anonymous Inner Class

Before Java 8, developers often used anonymous inner classes to implement small interfaces.

### Traditional Approach

```java
interface Greeting {

    void sayHello();

}

public class Main {

    public static void main(String[] args) {

        Greeting greeting = new Greeting() {

            @Override
            public void sayHello() {

                System.out.println("Hello!");

            }

        };

        greeting.sayHello();

    }

}
```

### Lambda Approach

```java
interface Greeting {

    void sayHello();

}

public class Main {

    public static void main(String[] args) {

        Greeting greeting =
            () -> System.out.println("Hello!");

        greeting.sayHello();

    }

}
```

Output:

```text
Hello!
```

### Comparison

| Anonymous Class | Lambda |
|---|---|
| More verbose | More concise |
| Creates an anonymous class instance | Provides functional-interface behavior |
| Has its own `this` | `this` refers to enclosing instance |
| Can declare additional methods and fields | Cannot declare additional members as an anonymous class does |
| Can implement broader interface/class behavior | Targets functional interfaces |

### Important Technical Detail

A lambda expression is not simply syntactic replacement for every anonymous class.

A lambda must target a functional interface.

---

# 🛠️ PART D — BUILT-IN FUNCTIONAL INTERFACES

# 13. Why Does Java Provide Built-in Functional Interfaces?

Imagine every developer creates their own interface for:

- Checking conditions.
- Transforming values.
- Consuming data.
- Producing values.

This would create unnecessary duplication.

Java provides reusable functional interfaces in:

```java
java.util.function
```

These interfaces are used throughout modern Java APIs.

The most important ones:

| Interface | Main Purpose |
|---|---|
| Predicate<T> | Test a condition |
| Function<T,R> | Transform a value |
| Consumer<T> | Consume a value |
| Supplier<T> | Supply a value |
| BiFunction<T,U,R> | Transform two inputs |
| BiPredicate<T,U> | Test two inputs |
| BiConsumer<T,U> | Consume two inputs |
| UnaryOperator<T> | Transform T into T |
| BinaryOperator<T> | Combine two T values into T |

Let's learn each one.

---

# 14. Predicate<T> — The Judge 👨‍⚖️

Imagine a teacher checking whether a student passed.

Rule:

```text
Marks >= 40 → Pass

Marks < 40 → Fail
```

The teacher only answers:

```text
true or false
```

Java provides:

```java
Predicate<T>
```

### Definition

Predicate is a functional interface that accepts one input and returns a boolean result.

Its abstract method:

```java
boolean test(T t);
```

### Syntax

```java
Predicate<Integer> isAdult =
    age -> age >= 18;
```

### Example

```java
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        Predicate<Integer> isAdult =
            age -> age >= 18;

        System.out.println(isAdult.test(20));

        System.out.println(isAdult.test(15));

    }

}
```

Output:

```text
true
false
```

### Practical Example — Pass or Fail

```java
Predicate<Integer> passed =
    marks -> marks >= 40;

System.out.println(passed.test(75));

System.out.println(passed.test(25));
```

Output:

```text
true
false
```

### Predicate Composition

Predicate provides:

```java
and()
or()
negate()
```

Example:

```java
Predicate<Integer> isAdult =
    age -> age >= 18;

Predicate<Integer> hasLicense =
    age -> age >= 18;

Predicate<Integer> eligible =
    isAdult.and(hasLicense);
```

`and()` combines two conditions.

`or()` combines conditions using logical OR.

`negate()` reverses the result.

Example:

```java
Predicate<Integer> isEven =
    number -> number % 2 == 0;

Predicate<Integer> isOdd =
    isEven.negate();

System.out.println(isOdd.test(5));
```

Output:

```text
true
```

---

# 15. Function<T, R> — The Transformer 🔄

Imagine a machine.

You insert a number.

It doubles the number and returns the result.

Input:

```text
5
```

Output:

```text
10
```

Java provides:

```java
Function<T, R>
```

### Definition

Function is a functional interface that accepts one input of type T and produces an output of type R.

Abstract method:

```java
R apply(T t);
```

### Example

```java
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        Function<Integer, Integer> square =
            number -> number * number;

        System.out.println(
            square.apply(5)
        );

    }

}
```

Output:

```text
25
```

### Understanding Generic Types

```java
Function<Integer, String>
```

Means:

```text
Input  = Integer

Output = String
```

Example:

```java
Function<Integer, String> converter =
    number -> "Number: " + number;

System.out.println(
    converter.apply(100)
);
```

Output:

```text
Number: 100
```

### Function Composition

Function provides:

```java
andThen()
compose()
```

Example:

```java
Function<Integer, Integer> multiplyBy2 =
    n -> n * 2;

Function<Integer, Integer> add5 =
    n -> n + 5;

Function<Integer, Integer> result =
    multiplyBy2.andThen(add5);

System.out.println(result.apply(10));
```

Dry run:

```text
Input = 10

Multiply by 2

10 × 2 = 20

Add 5

20 + 5 = 25
```

Output:

```text
25
```

### compose() vs andThen()

`andThen()`:

First execute the current function, then the supplied function.

`compose()`:

First execute the supplied function, then the current function.

---

# 16. Consumer<T> — The Receiver 📥

Imagine you give a student a notice.

The student receives it, reads it, but does not return a value.

Java provides:

```java
Consumer<T>
```

### Definition

Consumer accepts one input and performs an operation without returning a result.

Abstract method:

```java
void accept(T t);
```

### Example

```java
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        Consumer<String> printName =
            name -> System.out.println(name);

        printName.accept("Aman");

    }

}
```

Output:

```text
Aman
```

### Practical Example

```java
Consumer<Integer> displaySquare =
    number -> System.out.println(
        number * number
    );

displaySquare.accept(5);
```

Output:

```text
25
```

### Consumer Composition

Consumer provides:

```java
andThen()
```

Example:

```java
Consumer<String> first =
    name -> System.out.println("Hello " + name);

Consumer<String> second =
    name -> System.out.println("Welcome!");

Consumer<String> combined =
    first.andThen(second);

combined.accept("Aman");
```

Output:

```text
Hello Aman

Welcome!
```

---

# 17. Supplier<T> — The Provider 🎁

Imagine a vending machine.

You press a button.

It gives you a product.

You do not provide an input value.

Java provides:

```java
Supplier<T>
```

### Definition

Supplier provides a result without accepting any input.

Abstract method:

```java
T get();
```

### Example

```java
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        Supplier<String> message =
            () -> "Hello Java";

        System.out.println(message.get());

    }

}
```

Output:

```text
Hello Java
```

### Practical Example — Random Number

```java
import java.util.*;
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        Random random = new Random();

        Supplier<Integer> randomNumber =
            () -> random.nextInt(100);

        System.out.println(
            randomNumber.get()
        );

    }

}
```

The output varies.

`nextInt(100)` generates an integer from 0 to 99.

---

# 18. BiFunction<T, U, R>

What if we need two inputs and one output?

Example:

```text
10 + 20 = 30
```

Java provides:

```java
BiFunction<T, U, R>
```

### Definition

BiFunction accepts two input values and returns one result.

Abstract method:

```java
R apply(T t, U u);
```

### Example

```java
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        BiFunction<Integer, Integer, Integer> add =
            (a, b) -> a + b;

        System.out.println(
            add.apply(10, 20)
        );

    }

}
```

Output:

```text
30
```

### Another Example

```java
BiFunction<String, Integer, String> createMessage =
    (name, age) ->
        name + " is " + age + " years old.";

System.out.println(
    createMessage.apply("Aman", 20)
);
```

Output:

```text
Aman is 20 years old.
```

---

# 19. BiPredicate<T, U>

BiPredicate accepts two values and returns boolean.

Abstract method:

```java
boolean test(T t, U u);
```

Example:

```java
BiPredicate<Integer, Integer> isGreater =
    (a, b) -> a > b;

System.out.println(
    isGreater.test(20, 10)
);
```

Output:

```text
true
```

---

# 20. BiConsumer<T, U>

BiConsumer accepts two inputs and returns nothing.

Abstract method:

```java
void accept(T t, U u);
```

Example:

```java
BiConsumer<String, Integer> displayStudent =
    (name, marks) ->
        System.out.println(
            name + " scored " + marks
        );

displayStudent.accept("Aman", 90);
```

Output:

```text
Aman scored 90
```

---

# 21. UnaryOperator<T>

UnaryOperator is a specialized Function.

It accepts and returns the same type.

Conceptually:

```text
T → T
```

Example:

```java
UnaryOperator<Integer> square =
    number -> number * number;

System.out.println(square.apply(5));
```

Output:

```text
25
```

Compare:

```java
Function<Integer, Integer>
```

and:

```java
UnaryOperator<Integer>
```

UnaryOperator is specialized for the same input and output type.

---

# 22. BinaryOperator<T>

BinaryOperator is a specialized BiFunction.

It accepts two values of the same type and returns the same type.

Conceptually:

```text
T, T → T
```

Example:

```java
BinaryOperator<Integer> add =
    (a, b) -> a + b;

System.out.println(add.apply(10, 20));
```

Output:

```text
30
```

### Quick Revision Table

| Interface | Input | Output |
|---|---|---|
| Predicate<T> | One T | boolean |
| Function<T,R> | One T | R |
| Consumer<T> | One T | void |
| Supplier<T> | None | T |
| BiPredicate<T,U> | Two inputs | boolean |
| BiFunction<T,U,R> | Two inputs | R |
| BiConsumer<T,U> | Two inputs | void |
| UnaryOperator<T> | One T | T |
| BinaryOperator<T> | Two T values | T |

### Memory Trick

- Predicate = Judge.
- Function = Transformer.
- Consumer = Receiver.
- Supplier = Provider.
- Bi = Two inputs.
- Unary = One input of the same type.
- Binary = Two inputs of the same type.

---

# 🛠️ PART E — LAMBDA WITH COLLECTIONS

# 23. Lambda with forEach()

Remember ArrayList?

Traditional approach:

```java
List<String> names =
    List.of("Aman", "Rahul", "Sneha");

for (String name : names) {

    System.out.println(name);

}
```

Lambda approach:

```java
names.forEach(
    name -> System.out.println(name)
);
```

Even shorter:

```java
names.forEach(System.out::println);
```

We will understand method references shortly.

### Important

`forEach()` accepts a Consumer.

That is why this works:

```java
name -> System.out.println(name)
```

It receives a value and performs an operation without returning anything.

---

# 24. Lambda with removeIf()

Suppose you have a list of numbers.

You want to remove all even numbers.

Traditional:

```java
List<Integer> numbers =
    new ArrayList<>(
        List.of(1, 2, 3, 4, 5, 6)
    );

Iterator<Integer> iterator =
    numbers.iterator();

while (iterator.hasNext()) {

    Integer number = iterator.next();

    if (number % 2 == 0) {

        iterator.remove();

    }

}
```

Lambda:

```java
numbers.removeIf(
    number -> number % 2 == 0
);
```

Output:

```text
[1, 3, 5]
```

### Why Does It Work?

`removeIf()` accepts a Predicate.

Predicate returns true for elements that should be removed.

---

# 25. Lambda with replaceAll()

Suppose you want to double every number.

```java
List<Integer> numbers =
    new ArrayList<>(
        List.of(1, 2, 3, 4)
    );

numbers.replaceAll(
    number -> number * 2
);

System.out.println(numbers);
```

Output:

```text
[2, 4, 6, 8]
```

`replaceAll()` accepts a UnaryOperator.

Why?

Because each element is transformed into another element of the same type.

---

# 26. Lambda with sort()

Remember Comparator from Chapter 25?

Now we can create one using lambdas.

```java
List<Integer> numbers =
    new ArrayList<>(
        List.of(50, 10, 40, 20, 30)
    );

numbers.sort(
    (a, b) -> Integer.compare(a, b)
);

System.out.println(numbers);
```

Output:

```text
[10, 20, 30, 40, 50]
```

Descending:

```java
numbers.sort(
    (a, b) -> Integer.compare(b, a)
);
```

Output:

```text
[50, 40, 30, 20, 10]
```

### Better Version

```java
numbers.sort(
    Comparator.naturalOrder()
);
```

Descending:

```java
numbers.sort(
    Comparator.reverseOrder()
);
```

---

# 🧠 PART F — METHOD REFERENCES

# 27. What Is a Method Reference?

Imagine:

```java
name -> System.out.println(name)
```

This lambda simply passes the name to an existing method.

Java lets us write it more concisely:

```java
System.out::println
```

This is called a Method Reference.

### Definition

A method reference is a compact way of referring to an existing method or constructor when its behavior matches the target functional interface.

### Syntax

```java
ClassName::methodName
```

or:

```java
objectReference::methodName
```

### Four Common Forms

1. Reference to a static method.
2. Reference to an instance method of a particular object.
3. Reference to an instance method of an arbitrary object of a particular type.
4. Reference to a constructor.

---

# 28. Static Method Reference

Example:

```java
Function<String, Integer> parser =
    Integer::parseInt;
```

Equivalent lambda:

```java
Function<String, Integer> parser =
    text -> Integer.parseInt(text);
```

Usage:

```java
System.out.println(parser.apply("100"));
```

Output:

```text
100
```

---

# 29. Instance Method Reference of a Particular Object

Example:

```java
import java.util.function.*;

public class Main {

    public static void main(String[] args) {

        Consumer<String> printer =
            System.out::println;

        printer.accept("Hello Java");

    }

}
```

Equivalent lambda:

```java
Consumer<String> printer =
    text -> System.out.println(text);
```

---

# 30. Instance Method Reference of an Arbitrary Object

Example:

```java
Function<String, String> converter =
    String::toUpperCase;
```

Equivalent lambda:

```java
Function<String, String> converter =
    text -> text.toUpperCase();
```

Usage:

```java
System.out.println(
    converter.apply("java")
);
```

Output:

```text
JAVA
```

The String object is supplied as the input, and its method is invoked.

---

# 31. Constructor Reference

Suppose:

```java
class Student {

    Student() {

        System.out.println("Student Created");

    }

}
```

Constructor reference:

```java
Supplier<Student> studentFactory =
    Student::new;
```

Usage:

```java
Student student =
    studentFactory.get();
```

Output:

```text
Student Created
```

Equivalent lambda:

```java
Supplier<Student> studentFactory =
    () -> new Student();
```

### Important

Method references do not execute a method immediately when the reference is created.

They provide behavior that can be invoked later through the functional interface.

---

# ⚠️ PART G — VARIABLE CAPTURE & SCOPE

# 32. What Is Variable Capture?

Imagine a lambda uses a local variable from the surrounding method.

Example:

```java
public class Main {

    public static void main(String[] args) {

        int bonus = 10;

        Function<Integer, Integer> addBonus =
            marks -> marks + bonus;

        System.out.println(
            addBonus.apply(80)
        );

    }

}
```

Output:

```text
90
```

The lambda uses the local variable `bonus`.

This is called variable capture.

---

# 33. What Is Effectively Final?

Java requires local variables captured by lambdas to be final or effectively final.

### Final Variable

```java
final int bonus = 10;
```

You cannot reassign it.

### Effectively Final Variable

```java
int bonus = 10;
```

You never reassign it.

It behaves like a final variable.

### Valid Example

```java
int bonus = 10;

Function<Integer, Integer> result =
    marks -> marks + bonus;
```

### Invalid Example

```java
int bonus = 10;

bonus = 20;

Function<Integer, Integer> result =
    marks -> marks + bonus;
```

This fails compilation because `bonus` is not effectively final.

### Why Does Java Have This Rule?

It prevents confusing behavior when local variables are captured by lambdas.

It also relates to how local variables and lambda execution are managed.

### Important

Effectively final does not mean the object itself is immutable.

Example:

```java
List<String> names =
    new ArrayList<>();

Consumer<String> addName =
    name -> names.add(name);
```

This can compile because the `names` reference is not reassigned.

The referenced List is still mutable.

---

# 34. What Does `this` Mean Inside Lambda?

This is an important interview topic.

### Anonymous Inner Class

Inside an anonymous inner class:

```java
this
```

refers to the anonymous class instance.

### Lambda Expression

Inside a lambda:

```java
this
```

refers to the enclosing instance.

A lambda does not introduce a new `this` scope.

### Why Important?

Because lambda expressions behave differently from anonymous inner classes in this regard.

---

# 🧯 PART H — EXCEPTION HANDLING IN LAMBDAS

# 35. Can Lambda Expressions Throw Exceptions?

Yes.

Example:

```java
Function<String, Integer> parser =
    text -> Integer.parseInt(text);
```

For valid input:

```java
parser.apply("100");
```

Returns:

```text
100
```

For invalid input:

```java
parser.apply("abc");
```

Throws:

```text
NumberFormatException
```

### Checked Exception Problem

Consider:

```java
List<String> files =
    List.of("a.txt", "b.txt");
```

Suppose reading a file can throw IOException.

A standard Consumer does not declare IOException.

Therefore, directly throwing a checked exception from its lambda body is not allowed unless handled inside the lambda.

Example:

```java
Consumer<String> readFile = file -> {

    try {

        Files.readString(
            Path.of(file)
        );

    } catch (IOException exception) {

        throw new UncheckedIOException(exception);

    }

};
```

Imports:

```java
import java.io.*;
import java.nio.file.*;
```

### Professional Advice

- Handle expected failures appropriately.
- Do not silently swallow exceptions.
- Preserve the original cause.
- Avoid converting every exception into a generic RuntimeException without context.
- Use a custom functional interface if the checked exception is part of the intended API contract.

---

# 🏢 PART I — HYPOTHETICAL INDUSTRY REALITY CHECK

# 36. Industry Scenario — Student Result Processing System

Imagine a company is building an online examination platform.

It receives thousands of student results.

Requirements:

1. Identify passing students.
2. Calculate bonus marks.
3. Print result reports.
4. Sort students by marks.
5. Generate messages for failed students.

Let's build the logic using functional interfaces and lambdas.

### Step 1 — Student Class

```java
class Student {

    private final String name;

    private final int marks;

    Student(String name, int marks) {

        this.name = name;

        this.marks = marks;

    }

    public String getName() {

        return name;

    }

    public int getMarks() {

        return marks;

    }

    @Override
    public String toString() {

        return name + " - " + marks;

    }

}
```

### Step 2 — Create Student Records

```java
List<Student> students =
    new ArrayList<>();

students.add(new Student("Aman", 85));

students.add(new Student("Rahul", 35));

students.add(new Student("Sneha", 90));

students.add(new Student("Priya", 45));

students.add(new Student("Arjun", 25));
```

### Step 3 — Predicate for Passing Students

```java
Predicate<Student> passed =
    student -> student.getMarks() >= 40;
```

### Step 4 — Function for Bonus Marks

```java
Function<Student, Integer> bonusMarks =
    student -> student.getMarks() + 5;
```

### Step 5 — Consumer for Report

```java
Consumer<Student> printReport =
    student -> System.out.println(
        student.getName() +
        " : " +
        student.getMarks()
    );
```

### Step 6 — Filter Passing Students

```java
for (Student student : students) {

    if (passed.test(student)) {

        printReport.accept(student);

    }

}
```

Output:

```text
Aman : 85

Sneha : 90

Priya : 45
```

### Step 7 — Calculate Bonus

```java
for (Student student : students) {

    System.out.println(
        student.getName() +
        " → " +
        bonusMarks.apply(student)
    );

}
```

Output:

```text
Aman → 90

Rahul → 40

Sneha → 95

Priya → 50

Arjun → 30
```

### Step 8 — Sort Students by Marks

```java
students.sort(
    Comparator.comparingInt(
        Student::getMarks
    )
);
```

Display:

```java
students.forEach(
    System.out::println
);
```

Output:

```text
Arjun - 25

Rahul - 35

Priya - 45

Aman - 85

Sneha - 90
```

### Root Cause of Poor Traditional Design

Suppose the developer writes the same filtering, calculation and printing logic repeatedly.

Problems:

- Duplicate code.
- Difficult maintenance.
- Hard-to-reuse conditions.
- Business logic mixed with output logic.

### Engineering Solution

Represent reusable behavior using functional interfaces.

### Testing Strategy

Test:

1. Marks exactly 40.
2. Marks below 40.
3. Marks above 40.
4. Empty student list.
5. Null student handling.
6. Sorting with equal marks.
7. Bonus calculation.
8. Large student datasets.

### Trade-Offs

Lambdas make code expressive, but they are not automatically faster than loops.

They can introduce:

- More complex debugging.
- Hard-to-read nested expressions.
- Unexpected side effects.
- Allocation or performance costs depending on context.

Use them when they improve clarity.

### Career Connection

Lambda expressions and functional interfaces are commonly used in:

- Backend APIs.
- Java Streams.
- Android application code.
- Event handling.
- Data processing.
- Asynchronous programming.
- Callback-based APIs.

---

# 🛠️ PART J — PROFESSIONAL PRACTICES

# 37. Senior Developer Rules

### Rule 1 — Keep Lambdas Small

Good:

```java
number -> number * 2
```

Avoid unnecessarily complicated expressions.

### Rule 2 — Use Meaningful Names

Good:

```java
Predicate<Student> isEligible =
    student -> student.getMarks() >= 40;
```

Bad:

```java
Predicate<Student> p =
    x -> x.getMarks() >= 40;
```

The second example is not technically wrong, but the first communicates intent better.

### Rule 3 — Avoid Side Effects

Prefer:

```java
Function<Integer, Integer> square =
    number -> number * number;
```

Be careful with shared mutable state.

### Rule 4 — Use Built-in Functional Interfaces

Prefer:

```java
Predicate<Integer>
```

when it fits the requirement instead of creating a new interface unnecessarily.

### Rule 5 — Use Method References When Clear

Good:

```java
names.forEach(System.out::println);
```

### Rule 6 — Don't Force Lambdas Everywhere

A normal method may be clearer than a complex lambda.

### Rule 7 — Respect Effectively Final Rules

Do not try to reassign captured local variables.

### Rule 8 — Handle Exceptions Properly

Never silently ignore exceptions inside lambda expressions.

### Rule 9 — Avoid Shared Mutable State in Parallel Processing

Parallel operations require careful concurrency design.

### Rule 10 — Test Behavior, Not Just Syntax

Test:

- Empty input.
- Null input.
- Boundary conditions.
- Invalid data.
- Unexpected exceptions.

---

# 🎓 PART K — AKTU SEMESTER EXAM PREPARATION

# 38. Important 2-Mark Questions

1. Define Functional Programming.
2. What is a Lambda Expression?
3. What is the lambda operator?
4. Define Functional Interface.
5. What is SAM?
6. What is @FunctionalInterface?
7. What is Predicate?
8. What is Function?
9. What is Consumer?
10. What is Supplier?
11. What is BiFunction?
12. What is UnaryOperator?
13. What is BinaryOperator?
14. What is Method Reference?
15. What is Variable Capture?
16. Define Effectively Final Variable.
17. Differentiate compare() and compareTo().
18. What is Constructor Reference?

# 39. Important 5-Mark Questions

1. Explain Lambda Expressions with syntax and examples.
2. Explain Functional Interfaces.
3. Differentiate Lambda Expressions and Anonymous Inner Classes.
4. Explain Predicate with an example.
5. Explain Function with an example.
6. Explain Consumer and Supplier.
7. Explain BiFunction and BiPredicate.
8. Explain UnaryOperator and BinaryOperator.
9. Explain Lambda Expressions with Collections.
10. Explain Method References.
11. Explain Variable Capture.
12. Explain effectively final variables.
13. Explain the use of Comparator with Lambda.
14. Explain exception handling in Lambda Expressions.

# 40. Important 10-Mark Questions

1. Explain Lambda Expressions and Functional Interfaces in Java with suitable examples.
2. Explain built-in functional interfaces of java.util.function.
3. Explain Predicate, Function, Consumer and Supplier with programs.
4. Explain method references and their different types.
5. Compare Lambda Expressions and Anonymous Inner Classes.
6. Explain variable capture and effectively final variables.
7. Explain how Lambda Expressions are used with Collections.
8. Explain Comparable and Comparator using Lambda Expressions.
9. Develop a Student Result Processing System using functional interfaces.
10. Discuss the advantages and limitations of functional programming in Java.

### AKTU Answer-Writing Strategy

For Lambda Expressions:

1. Definition.
2. Syntax.
3. Explanation of parameters and arrow operator.
4. Simple example.
5. Block lambda.
6. Advantages.

For Functional Interfaces:

1. Definition.
2. SAM concept.
3. @FunctionalInterface.
4. Default/static method support.
5. Example.

For Built-in Functional Interfaces:

1. Predicate.
2. Function.
3. Consumer.
4. Supplier.
5. BiFunction.
6. Examples.

For Method References:

1. Definition.
2. Syntax.
3. Four common forms.
4. Suitable program.

---

# 🧪 PART L — INTERNSHIP ASSIGNMENTS

# 41. Beginner Assignment — Smart Calculator

Create a calculator using functional interfaces.

Requirements:

1. Addition.
2. Subtraction.
3. Multiplication.
4. Division.
5. Square.
6. Check even or odd.
7. Check positive or negative.

Suggested interfaces:

```java
BiFunction<Integer, Integer, Integer>
```

```java
UnaryOperator<Integer>
```

```java
Predicate<Integer>
```

Skills tested:

- Lambda syntax.
- Functional interfaces.
- Return values.
- Multiple parameters.

---

# 42. Intermediate Assignment — Student Result Analyzer

Create a Student class.

Fields:

```java
String name;

int marks;
```

Requirements:

1. Store at least 10 students.
2. Use Predicate to filter passing students.
3. Use Function to calculate grades.
4. Use Consumer to print reports.
5. Use Comparator to sort by marks.
6. Use method references where suitable.
7. Use Supplier to generate a report heading.

Skills tested:

- Predicate.
- Function.
- Consumer.
- Supplier.
- Comparator.
- Method references.

---

# 43. Engineering Challenge — Functional Processing Engine

Build a reusable data-processing system.

Requirements:

1. Accept a List of Student objects.
2. Accept a Predicate to filter students.
3. Accept a Function to transform student data.
4. Accept a Consumer to process results.
5. Accept a Comparator for sorting.
6. Support multiple sorting strategies.
7. Handle exceptions.
8. Avoid unnecessary shared mutable state.
9. Write unit tests.
10. Document the design.

### Expected Architecture

```text
       FUNCTIONAL PROCESSING ENGINE
                    |
        ┌───────────┼───────────┐
        |           |           |
     Predicate   Function    Consumer
        |           |           |
      Filter    Transform     Process
        |           |           |
        └───────────┼───────────┘
                    |
                Comparator
                    |
                 Sorting
                    |
                 Reports
```

---

# 🧠 PART M — FINAL KNOWLEDGE CHECK

Try answering without looking at the notes.

### Functional Programming

1. What is a programming paradigm?
2. What is functional programming?
3. Differentiate imperative and declarative programming.
4. What is a pure function?
5. What is immutability?
6. Is Java a purely functional language?

### Lambda Expressions

7. What is a Lambda Expression?
8. Explain lambda syntax.
9. What is the arrow operator?
10. What is an expression lambda?
11. What is a block lambda?
12. Can a lambda have multiple parameters?
13. What is target typing?

### Functional Interfaces

14. Define Functional Interface.
15. What is SAM?
16. Explain @FunctionalInterface.
17. Can a functional interface contain default methods?
18. Can it contain static methods?
19. Differentiate Lambda and Anonymous Inner Class.

### Built-in Functional Interfaces

20. Explain Predicate.
21. Explain Function.
22. Explain Consumer.
23. Explain Supplier.
24. Explain BiFunction.
25. Explain BiPredicate.
26. Explain BiConsumer.
27. Differentiate UnaryOperator and Function.
28. Differentiate BinaryOperator and BiFunction.

### Method References

29. What is Method Reference?
30. Explain static method reference.
31. Explain instance method reference.
32. Explain constructor reference.
33. Differentiate Lambda and Method Reference.

### Scope and Practical Engineering

34. What is Variable Capture?
35. What is Effectively Final?
36. What does `this` mean inside a lambda?
37. How do you handle checked exceptions in lambdas?
38. Explain Lambda with forEach().
39. Explain Lambda with removeIf().
40. Explain Lambda with Comparator.
41. What are the advantages of functional interfaces?
42. What are the limitations of Lambda Expressions?

---

# 🏁 44. Internship Day 26 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Functional Programming | Understand functional style |
| Lambda | Write lambda expressions |
| Lambda Syntax | Understand parameters and body |
| Block Lambda | Write multi-statement lambdas |
| Functional Interface | Understand SAM |
| @FunctionalInterface | Use compiler validation |
| Predicate | Test conditions |
| Function | Transform data |
| Consumer | Process input |
| Supplier | Produce output |
| BiFunction | Process two inputs |
| BiPredicate | Test two inputs |
| BiConsumer | Consume two inputs |
| UnaryOperator | Transform same type |
| BinaryOperator | Combine same type |
| Method Reference | Refer to existing methods |
| Constructor Reference | Create objects through references |
| Variable Capture | Understand captured variables |
| Effectively Final | Follow lambda scope rules |
| Collection Integration | Use lambda with collections |
| Comparator | Sort using lambdas |
| Exception Handling | Handle failures correctly |
| Engineering | Design reusable behavior |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how Java represents behavior using functional interfaces and lambda expressions.

Remember these patterns:

### Predicate — Judge

```java
Predicate<Integer> isEven =
    number -> number % 2 == 0;
```

### Function — Transformer

```java
Function<Integer, Integer> square =
    number -> number * number;
```

### Consumer — Receiver

```java
Consumer<String> printer =
    System.out::println;
```

### Supplier — Provider

```java
Supplier<String> message =
    () -> "Hello Java";
```

### BiFunction — Two Inputs, One Output

```java
BiFunction<Integer, Integer, Integer> add =
    (a, b) -> a + b;
```

### Method Reference

```java
names.forEach(System.out::println);
```

### Comparator with Lambda

```java
students.sort(
    (a, b) -> Integer.compare(
        a.getMarks(),
        b.getMarks()
    )
);
```

---

# 🧠 Senior Engineer's Final Advice

A beginner says:

"I need to print all students."

A programmer says:

"I will use a for loop."

A modern Java developer says:

"I can use forEach with a Consumer."

An engineer asks:

- Can the behavior be reused?
- Can the operation be expressed as a function?
- Is the lambda readable?
- Does it introduce side effects?
- Can I compose smaller operations?
- Is the functional interface appropriate?
- Will the design be easy to test?
- Will concurrency introduce shared-state problems?

**Lambda Expressions are not about writing fewer characters. They are about expressing behavior cleanly and composing reusable operations.**

That is the real power of functional programming. 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 27 — Stream API, Method References & Optional

Next, we will explore how Java processes collections through pipelines.

### Upcoming Topics

1. What is Stream API?
2. Stream vs Collection.
3. Creating Streams.
4. Intermediate Operations.
5. Terminal Operations.
6. filter().
7. map().
8. flatMap().
9. distinct().
10. sorted().
11. limit() and skip().
12. reduce().
13. collect().
14. Collectors.
15. Grouping and Partitioning.
16. Primitive Streams.
17. Lazy Evaluation.
18. Short-Circuit Operations.
19. Parallel Streams.
20. Optional.
21. Optional creation.
22. Optional methods.
23. Avoiding NullPointerException.
24. Practical Student Analytics Engine.

**Next mission: Process thousands of student records without writing a giant jungle of loops!** 😂🌊
