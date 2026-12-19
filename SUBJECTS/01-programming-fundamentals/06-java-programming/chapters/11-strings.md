# 😂 Chapter 11 — Strings, StringBuilder & StringBuffer

### ☕ Java Programming Internship — Day 11

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Understand text storage, manipulation, comparison, immutability and efficient string processing.

---

# 🎬 1. Welcome to Your New Internship Task!

Imagine tum ek software company mein internship kar rahe ho.

Your senior developer gives you a task:

> "Build a messaging application. It should store messages, compare usernames, combine text and modify messages."

You open your laptop.

You write:

```java
public class Main {

    public static void main(String[] args) {

        char c1 = 'H';
        char c2 = 'e';
        char c3 = 'l';
        char c4 = 'l';
        char c5 = 'o';

        System.out.println(c1 + "" + c2 + c3 + c4 + c5);

    }

}
```

Output:

```text
Hello
```

**Senior:** Why are you storing every character separately?

**You:** Sir, text store karna tha. 😎

**Senior:** Java has something called String.

**You:** Matlab poora sentence ek variable mein?

**Senior:** Exactly!

**You:** Sir, Java toh kamaal hai! 😂

---

# 🎯 2. Learning Objectives

By the end of this chapter, you will understand:

1. What Strings are.
2. Character vs String.
3. String declaration and initialization.
4. String immutability.
5. String pool.
6. String comparison.
7. `==` vs `.equals()`.
8. Important String methods.
9. String concatenation.
10. String formatting.
11. String searching and extraction.
12. StringBuilder.
13. StringBuffer.
14. Mutable vs immutable objects.
15. Difference between String, StringBuilder and StringBuffer.
16. String performance.
17. Practical text-processing applications.
18. Common String-related errors.

---

# 🧸 3. What Is a String?

Imagine you want to store:

```text
Hello Java Developer!
```

This is text.

Java provides a class called `String` to represent text.

### Definition

A String is an object in Java that represents a sequence of characters.

Simple language:

**Characters ka group = String.** 💬

### Example

```java
public class Main {

    public static void main(String[] args) {

        String name = "Aman";

        System.out.println(name);

    }

}
```

Output:

```text
Aman
```

Here:

- `String` is the class.
- `name` is the reference variable.
- `"Aman"` is the String literal.
- `println()` displays the text.

### More Examples

```java
String firstName = "Aman";

String city = "Kanpur";

String language = "Java";

String message = "Welcome to Programming!";

String college = "ABC University";
```

A String can contain:

- Letters.
- Numbers represented as text.
- Spaces.
- Symbols.
- Special characters.
- Unicode characters.

Example:

```java
String passwordHint = "My code is @123!";

String emoji = "😊";

String message = "Hello\nWorld";
```

---

# 🔤 4. Difference Between char and String

This is very important.

Java has both `char` and `String`.

But they are different.

## 4.1 char

A `char` stores a single UTF-16 code unit.

Example:

```java
char grade = 'A';
```

Notice the single quotes.

## 4.2 String

A `String` represents a sequence of characters.

Example:

```java
String name = "Aman";
```

Notice the double quotes.

### Comparison

| char | String |
|---|---|
| Primitive data type | Reference type |
| Stores one UTF-16 code unit | Represents a sequence of characters |
| Uses single quotes | Uses double quotes |
| Example: `'A'` | Example: `"Aman"` |
| Cannot call String methods directly | Provides many useful methods |

### Example

```java
public class Main {

    public static void main(String[] args) {

        char letter = 'A';

        String name = "Aman";

        System.out.println(letter);

        System.out.println(name);

    }

}
```

Output:

```text
A
Aman
```

### Important Unicode Concept

Java `char` is 16 bits and represents a UTF-16 code unit.

Some Unicode characters, including many emojis, require two `char` values (a surrogate pair).

Therefore, a Java String's `length()` does not always equal the number of human-perceived characters.

Example:

```java
String emoji = "😊";

System.out.println(emoji.length());
```

Output:

```text
2
```

Why?

The emoji is represented using two UTF-16 code units.

This is an important detail in professional text processing.

---

# 🏗️ 5. String Declaration and Initialization

Let's learn how to create Strings.

## 5.1 Direct Initialization

```java
String name = "Aman";
```

This is the most common approach.

## 5.2 Using the new Keyword

```java
String name = new String("Aman");
```

This explicitly creates a new String object.

The String class is immutable, so its content cannot be changed after creation.

### Comparison

```java
String a = "Java";

String b = new String("Java");
```

Both represent the same text.

But they may refer to different objects.

We will understand this properly when we study the String pool.

## 5.3 Empty String

```java
String message = "";
```

This is a valid String containing zero characters.

## 5.4 Null String Reference

```java
String message = null;
```

This means the variable does not currently refer to a String object.

Important difference:

```java
String a = "";
String b = null;
```

- `a` refers to an empty String.
- `b` refers to no object.

### Comparison

| Empty String | Null Reference |
|---|---|
| `""` | `null` |
| Valid String object | No object reference |
| Length is 0 | Cannot call String methods |
| `isEmpty()` returns true | Calling `isEmpty()` causes NullPointerException |

---

# 🔒 6. String Immutability — The Most Important Concept!

Now comes one of Java's most important String concepts.

Imagine you write your name on a permanent school certificate.

Once printed, you cannot directly edit the existing printed certificate.

You need to create a new certificate.

Strings work similarly.

### Definition

String immutability means that once a String object is created, its character content cannot be changed.

Simple language:

**String object ke andar ka text create hone ke baad change nahi hota.** 🔒

### Example

```java
public class Main {

    public static void main(String[] args) {

        String name = "Aman";

        name.concat(" Singh");

        System.out.println(name);

    }

}
```

Output:

```text
Aman
```

You may be thinking:

"Sir, maine `concat()` use kiya tha. Singh kahan gaya?" 😭

Because `concat()` creates and returns a new String when concatenation is needed.

It does not modify the original String.

### Correct Code

```java
public class Main {

    public static void main(String[] args) {

        String name = "Aman";

        name = name.concat(" Singh");

        System.out.println(name);

    }

}
```

Output:

```text
Aman Singh
```

### Understand What Happened

Initially:

```java
String name = "Aman";
```

The variable refers to the String `"Aman"`.

Then:

```java
name.concat(" Singh");
```

A new String is produced.

But we do not store its reference.

Then:

```java
name = name.concat(" Singh");
```

Now `name` refers to the newly created String.

### Visual Explanation

```text
Initially:

name ─────► "Aman"

After concat():

name ─────► "Aman"

New String: "Aman Singh"

After assignment:

name ─────► "Aman Singh"
```

The original String object was not modified.

### Why Is String Immutable?

There are several important reasons:

1. **Security:** Strings are commonly used for file paths, URLs, configuration values and other sensitive data. Immutability prevents unexpected changes to a shared String object.
2. **String Pooling:** Immutable Strings can safely be shared.
3. **Thread Safety:** Multiple threads can read the same String without worrying about its content changing.
4. **Hash Code Stability:** A String's hash code remains consistent because its content cannot change.
5. **Reliability:** String values are easier to reason about.

### Real-World Example

Imagine two parts of an application share the same String:

```java
String role = "ADMIN";
```

If Strings were mutable, one part could accidentally change the shared content and affect the other part.

Immutability avoids this problem.

---

# 🏊 7. String Pool — Java's String Sharing System

Now imagine a school library.

If 100 students want to read the same book, the school does not necessarily need to purchase 100 identical books.

They can share the same book.

Java uses a similar idea with String literals.

### Definition

The String pool is a special area managed by the JVM where String literals and certain interned Strings can share canonical String objects.

### Example

```java
public class Main {

    public static void main(String[] args) {

        String a = "Java";

        String b = "Java";

        System.out.println(a == b);

    }

}
```

Output:

```text
true
```

Why?

Both variables refer to the same pooled String object in this example.

### Visual Representation

```text
       a ──────┐
               |
               ▼
          ┌────────┐
          │ "Java" │
          └────────┘
               ▲
               |
       b ──────┘
```

Both references point to the same object.

### Now Compare With new String()

```java
public class Main {

    public static void main(String[] args) {

        String a = "Java";

        String b = new String("Java");

        System.out.println(a == b);

    }

}
```

Output:

```text
false
```

Why?

- `a` refers to the pooled literal.
- `b` refers to a separately created String object.

They contain the same text but are different objects.

### Important

The String pool is not a replacement for normal heap memory.

String objects are objects, and the pool maintains references to canonical instances.

### Using intern()

Java provides:

```java
String a = new String("Java");

String b = a.intern();

System.out.println(b == "Java");
```

Output:

```text
true
```

`intern()` returns the canonical pooled representation of the String.

### Why Is String Pool Useful?

- Reduces duplicate String objects in suitable cases.
- Saves memory.
- Allows String literals to be shared.
- Supports efficient reuse of common text values.

---

# ⚖️ 8. String Comparison — == vs equals()

This is one of the most important Java interview questions.

Imagine two students have the same name.

Student A:

```text
Aman
```

Student B:

```text
Aman
```

Their names are the same.

But they are two different people.

Similarly, Java distinguishes between object identity and content equality.

## 8.1 == Operator

For reference variables, `==` checks whether both references point to the same object.

Example:

```java
String a = new String("Java");

String b = new String("Java");

System.out.println(a == b);
```

Output:

```text
false
```

Both objects contain `"Java"`, but they are separate objects.

## 8.2 equals() Method

The `equals()` method checks String content.

Example:

```java
String a = new String("Java");

String b = new String("Java");

System.out.println(a.equals(b));
```

Output:

```text
true
```

Because both Strings contain the same sequence of characters.

### Comparison Table

| `==` | `equals()` |
|---|---|
| Compares reference identity for objects | Compares String content |
| Does not perform String content comparison | Checks content equality |
| Operator | Method |
| Can return false for equal text | Returns true for equal text |

### Complete Example

```java
public class Main {

    public static void main(String[] args) {

        String a = "Java";

        String b = new String("Java");

        System.out.println(a == b);

        System.out.println(a.equals(b));

    }

}
```

Output:

```text
false
true
```

### Case-Insensitive Comparison

What if:

```text
Java
JAVA
java
```

You want to treat them as equal.

Use:

```java
String a = "Java";

String b = "JAVA";

System.out.println(a.equalsIgnoreCase(b));
```

Output:

```text
true
```

### Important Developer Rule

When comparing String content, generally use:

```java
a.equals(b);
```

Not:

```java
a == b;
```

### Null Safety

This may cause a NullPointerException:

```java
String name = null;

System.out.println(name.equals("Aman"));
```

A safer approach when comparing against a known literal is:

```java
String name = null;

System.out.println("Aman".equals(name));
```

Output:

```text
false
```

This works because the literal is not null.

You should still validate inputs according to the application's requirements.

---

# 🧰 9. Important String Methods

Java provides many useful methods in the String class.

Let's learn the most commonly used ones.

## 9.1 length()

Returns the number of UTF-16 code units in the String.

```java
String name = "Aman";

System.out.println(name.length());
```

Output:

```text
4
```

Remember: for some Unicode characters, this is not the same as the number of visible characters.

## 9.2 toUpperCase()

Converts text to uppercase.

```java
String name = "java";

System.out.println(name.toUpperCase());
```

Output:

```text
JAVA
```

## 9.3 toLowerCase()

Converts text to lowercase.

```java
String name = "JAVA";

System.out.println(name.toLowerCase());
```

Output:

```text
java
```

These methods return Strings; they do not modify the original String.

## 9.4 charAt()

Returns the character at a specified index.

```java
String name = "Aman";

System.out.println(name.charAt(0));
```

Output:

```text
A
```

Remember zero-based indexing!

Invalid indexes cause `StringIndexOutOfBoundsException`.

## 9.5 substring()

Extracts a part of a String.

Example:

```java
String name = "Programming";

System.out.println(name.substring(0, 7));
```

Output:

```text
Program
```

Important:

`substring(start, end)` includes the starting index but excludes the ending index.

Example:

```text
P r o g r a m m i n g
0 1 2 3 4 5 6 7 8 9 10
```

`substring(0, 7)` extracts indexes 0 through 6.

## 9.6 contains()

Checks whether a String contains a particular sequence.

```java
String message = "I love Java";

System.out.println(message.contains("Java"));
```

Output:

```text
true
```

## 9.7 startsWith()

Checks whether a String begins with specified text.

```java
String name = "Java Developer";

System.out.println(name.startsWith("Java"));
```

Output:

```text
true
```

## 9.8 endsWith()

Checks whether a String ends with specified text.

```java
String file = "notes.pdf";

System.out.println(file.endsWith(".pdf"));
```

Output:

```text
true
```

## 9.9 indexOf()

Returns the index of the first occurrence of a character or substring.

```java
String name = "Programming";

System.out.println(name.indexOf('g'));
```

Output:

```text
3
```

If the search value is not found, it returns `-1`.

## 9.10 lastIndexOf()

Returns the index of the last occurrence.

```java
String name = "Programming";

System.out.println(name.lastIndexOf('g'));
```

Output:

```text
10
```

## 9.11 replace()

Replaces matching characters or character sequences.

```java
String message = "I love Python";

System.out.println(message.replace("Python", "Java"));
```

Output:

```text
I love Java
```

## 9.12 trim()

Removes leading and trailing characters whose values are at most U+0020.

```java
String name = "   Aman   ";

System.out.println(name.trim());
```

Output:

```text
Aman
```

## 9.13 strip()

Removes leading and trailing Unicode whitespace as defined by Java's whitespace rules.

```java
String name = "   Aman   ";

System.out.println(name.strip());
```

Output:

```text
Aman
```

`strip()` was introduced in Java 11.

## 9.14 isEmpty()

Checks whether a String has length zero.

```java
String name = "";

System.out.println(name.isEmpty());
```

Output:

```text
true
```

## 9.15 isBlank()

Checks whether a String is empty or contains only whitespace characters recognized by Java's `Character.isWhitespace()` rules.

```java
String name = "   ";

System.out.println(name.isBlank());
```

Output:

```text
true
```

Introduced in Java 11.

## 9.16 concat()

Combines two Strings.

```java
String first = "Hello";

String second = " Java";

String result = first.concat(second);

System.out.println(result);
```

Output:

```text
Hello Java
```

## 9.17 repeat()

Repeats a String a specified number of times.

```java
String symbol = "*";

System.out.println(symbol.repeat(5));
```

Output:

```text
*****
```

Introduced in Java 11.

### Quick Reference Table

| Method | Purpose |
|---|---|
| `length()` | Gets String length |
| `toUpperCase()` | Converts to uppercase |
| `toLowerCase()` | Converts to lowercase |
| `charAt()` | Gets character at index |
| `substring()` | Extracts part of String |
| `contains()` | Checks whether text exists |
| `startsWith()` | Checks beginning |
| `endsWith()` | Checks ending |
| `indexOf()` | Finds first occurrence |
| `lastIndexOf()` | Finds last occurrence |
| `replace()` | Replaces matching text |
| `trim()` | Removes limited leading/trailing whitespace |
| `strip()` | Removes Unicode whitespace at boundaries |
| `isEmpty()` | Checks zero-length String |
| `isBlank()` | Checks empty or whitespace-only String |
| `concat()` | Joins Strings |
| `repeat()` | Repeats text |

---

# ➕ 10. String Concatenation

Concatenation means joining two or more Strings.

Imagine:

```text
Hello + Java
```

Result:

```text
HelloJava
```

### Using + Operator

```java
String firstName = "Aman";

String lastName = "Singh";

String fullName = firstName + " " + lastName;

System.out.println(fullName);
```

Output:

```text
Aman Singh
```

### Using concat()

```java
String first = "Hello";

String second = "World";

String result = first.concat(" ").concat(second);

System.out.println(result);
```

Output:

```text
Hello World
```

### Concatenation With Numbers

```java
int age = 20;

String message = "My age is " + age;

System.out.println(message);
```

Output:

```text
My age is 20
```

### Important: Evaluation Order

Look at this:

```java
System.out.println(10 + 20 + "Java");
```

Output:

```text
30Java
```

Why?

First, Java adds the two integers.

Then it joins the result with the String.

Now:

```java
System.out.println("Java" + 10 + 20);
```

Output:

```text
Java1020
```

Because String concatenation proceeds from left to right.

### Developer Tip

Use parentheses to make expressions clear.

```java
System.out.println("Total: " + (10 + 20));
```

Output:

```text
Total: 30
```

---

# 🎨 11. String Formatting

Sometimes we want neatly formatted output.

Example:

```text
Name: Aman
Age: 20
Percentage: 85.50%
```

Java provides formatting options.

## 11.1 String.format()

```java
public class Main {

    public static void main(String[] args) {

        String name = "Aman";

        int age = 20;

        double percentage = 85.5678;

        String result = String.format(
            "Name: %s | Age: %d | Percentage: %.2f%%",
            name,
            age,
            percentage
        );

        System.out.println(result);

    }

}
```

Output:

```text
Name: Aman | Age: 20 | Percentage: 85.57%
```

### Important Format Specifiers

| Specifier | Meaning |
|---|---|
| `%s` | String |
| `%d` | Integer |
| `%f` | Floating-point number |
| `%.2f` | Two digits after decimal |
| `%c` | Character |
| `%b` | Boolean |
| `%n` | Platform-specific line separator |
| `%%` | Literal percentage symbol |

### Example

```java
System.out.printf("Name: %s%n", "Aman");

System.out.printf("Age: %d%n", 20);

System.out.printf("Marks: %.2f%n", 85.5678);
```

Output:

```text
Name: Aman
Age: 20
Marks: 85.57
```

---

# 🔍 12. Searching and Extracting Text

Imagine a messaging application needs to search for a word in a message.

We can use String methods.

### Example

```java
public class Main {

    public static void main(String[] args) {

        String message = "Java is a powerful programming language";

        if (message.contains("Java")) {

            System.out.println("Java found!");

        }

        System.out.println(message.indexOf("powerful"));

        System.out.println(message.substring(10, 19));

    }

}
```

Output:

```text
Java found!
10
powerful
```

### Practical Example — Email Domain Extraction

Suppose:

```text
aman@example.com
```

We want to extract:

```text
example.com
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        String email = "aman@example.com";

        int position = email.indexOf('@');

        if (position != -1 && position < email.length() - 1) {

            String domain = email.substring(position + 1);

            System.out.println(domain);

        } else {

            System.out.println("Invalid email format");

        }

    }

}
```

Output:

```text
example.com
```

This is a basic extraction example, not a complete email-validation algorithm.

---

# 🔄 13. Why Do We Need StringBuilder?

Now imagine you are building a messaging application.

A user types a message character by character.

You need to keep appending new text.

You write:

```java
String message = "";

message = message + "Hello";

message = message + " ";

message = message + "Java";

message = message + "Developer";
```

Output:

```text
Hello JavaDeveloper
```

It works.

But there is a problem.

Every concatenation can produce a new String object because Strings are immutable.

Repeatedly creating new Strings can result in unnecessary object creation and copying.

For repeated modifications, Java provides **StringBuilder**.

### Definition

StringBuilder is a mutable sequence of characters that allows text to be modified without creating a new String object for every operation.

Simple language:

**String change nahi hota, StringBuilder ke andar text modify ho sakta hai.** ✨

### Example

```java
public class Main {

    public static void main(String[] args) {

        StringBuilder message = new StringBuilder("Hello");

        message.append(" Java");

        message.append(" Developer");

        System.out.println(message);

    }

}
```

Output:

```text
Hello Java Developer
```

### Important

Unlike String, StringBuilder is mutable.

Its character sequence can be changed.

---

# 🛠️ 14. Important StringBuilder Methods

Let's learn the most useful methods.

## 14.1 append()

Adds text at the end.

```java
StringBuilder sb = new StringBuilder("Hello");

sb.append(" Java");

System.out.println(sb);
```

Output:

```text
Hello Java
```

## 14.2 insert()

Inserts text at a specified position.

```java
StringBuilder sb = new StringBuilder("HelloWorld");

sb.insert(5, " ");

System.out.println(sb);
```

Output:

```text
Hello World
```

## 14.3 delete()

Deletes characters within a specified range.

```java
StringBuilder sb = new StringBuilder("Hello Java");

sb.delete(5, 10);

System.out.println(sb);
```

Output:

```text
Hello
```

The ending index is excluded.

## 14.4 deleteCharAt()

Removes a character at a specified index.

```java
StringBuilder sb = new StringBuilder("Hello");

sb.deleteCharAt(1);

System.out.println(sb);
```

Output:

```text
Hllo
```

## 14.5 replace()

Replaces characters in a specified range.

```java
StringBuilder sb = new StringBuilder("Hello Java");

sb.replace(6, 10, "World");

System.out.println(sb);
```

Output:

```text
Hello World
```

## 14.6 reverse()

Reverses the character sequence.

```java
StringBuilder sb = new StringBuilder("Java");

sb.reverse();

System.out.println(sb);
```

Output:

```text
avaJ
```

## 14.7 length()

Returns the number of UTF-16 code units.

```java
StringBuilder sb = new StringBuilder("Java");

System.out.println(sb.length());
```

Output:

```text
4
```

## 14.8 capacity()

Returns the current character storage capacity.

```java
StringBuilder sb = new StringBuilder();

System.out.println(sb.capacity());
```

Typical initial output:

```text
16
```

A default-constructed StringBuilder starts with capacity 16.

Capacity is not the same as length.

## 14.9 setCharAt()

Changes a character at a particular index.

```java
StringBuilder sb = new StringBuilder("Java");

sb.setCharAt(0, 'K');

System.out.println(sb);
```

Output:

```text
Kava
```

## 14.10 toString()

Converts the StringBuilder content into a String.

```java
StringBuilder sb = new StringBuilder("Hello Java");

String result = sb.toString();

System.out.println(result);
```

Output:

```text
Hello Java
```

### Quick Reference Table

| Method | Purpose |
|---|---|
| `append()` | Adds text at the end |
| `insert()` | Inserts text |
| `delete()` | Deletes a range |
| `deleteCharAt()` | Deletes one character |
| `replace()` | Replaces a range |
| `reverse()` | Reverses text |
| `length()` | Gets character count in UTF-16 code units |
| `capacity()` | Gets current capacity |
| `setCharAt()` | Changes a character |
| `toString()` | Converts to String |

---

# 🧠 15. StringBuilder vs String

Let's compare.

### String

```java
String message = "Hello";

message = message + " Java";
```

The original String object is not modified.

A new String is created for the concatenated result.

### StringBuilder

```java
StringBuilder message = new StringBuilder("Hello");

message.append(" Java");
```

The existing StringBuilder object is modified.

### Visual Explanation

```text
STRING

message ─────► "Hello"

After concatenation:

message ─────► "Hello Java"

New String object


STRINGBUILDER

message ─────► [Hello]

After append:

message ─────► [Hello Java]

Same StringBuilder object
```

### Comparison Table

| String | StringBuilder |
|---|---|
| Immutable | Mutable |
| Cannot modify existing content | Can modify content |
| Repeated changes may create more objects | Supports in-place modifications |
| Safe to share as immutable data | Not synchronized |
| Suitable for fixed text | Suitable for repeated text modification |

---

# 🔐 16. What Is StringBuffer?

Now imagine two employees are modifying a shared text document.

Both want to make changes.

You need a mechanism that coordinates access.

Java provides **StringBuffer**.

### Definition

StringBuffer is a mutable sequence of characters whose methods are synchronized.

Simple language:

StringBuffer allows text modification and provides synchronized methods for thread-safe individual operations.

### Example

```java
public class Main {

    public static void main(String[] args) {

        StringBuffer message = new StringBuffer("Hello");

        message.append(" Java");

        message.append(" Developer");

        System.out.println(message);

    }

}
```

Output:

```text
Hello Java Developer
```

### Important Characteristics

- Mutable.
- Synchronized methods.
- Supports append, insert, delete and replace.
- Suitable when synchronized access to the same buffer is required.

### Important Engineering Note

Synchronized methods do not automatically make an entire multi-step operation atomic.

If multiple threads perform a sequence of operations, additional synchronization may still be needed to protect the complete logical operation.

---

# ⚖️ 17. String vs StringBuilder vs StringBuffer

This is an extremely important comparison.

| Feature | String | StringBuilder | StringBuffer |
|---|---|---|---|
| Mutability | Immutable | Mutable | Mutable |
| Synchronization | Not needed for immutable content | Not synchronized | Synchronized methods |
| Thread Safety | Safe to share immutable content | Not thread-safe for concurrent mutation | Individual methods synchronized |
| Performance | Good for fixed text | Generally efficient for repeated modifications | Synchronization can add overhead |
| Best Use | Text that should not change | Repeated text modifications in one thread | Shared mutable text requiring synchronized method access |

### Which One Should You Use?

Use String when:

- Storing names.
- Storing messages.
- Storing fixed text.
- Comparing text.

Use StringBuilder when:

- Building large text.
- Repeatedly appending data.
- Generating reports.
- Constructing dynamic messages.

Use StringBuffer when:

- Multiple threads need coordinated access to the same mutable character sequence.
- Its synchronized methods fit the concurrency requirements.

### Professional Recommendation

For ordinary single-threaded text construction, StringBuilder is generally the preferred choice.

Do not automatically use StringBuffer just because your application has multiple threads. First determine whether the same mutable buffer is actually shared.

---

# ⚡ 18. Performance — Why StringBuilder Matters

Let's compare two approaches.

### Approach A — Using String

```java
public class Main {

    public static void main(String[] args) {

        String result = "";

        for (int i = 0; i < 5; i++) {

            result = result + i;

        }

        System.out.println(result);

    }

}
```

Output:

```text
01234
```

### Approach B — Using StringBuilder

```java
public class Main {

    public static void main(String[] args) {

        StringBuilder result = new StringBuilder();

        for (int i = 0; i < 5; i++) {

            result.append(i);

        }

        System.out.println(result);

    }

}
```

Output:

```text
01234
```

Both produce the same output.

But the second approach is generally better for repeated concatenation in a loop.

### Why?

String:

```java
result = result + i;
```

Repeatedly creates new String results.

StringBuilder:

```java
result.append(i);
```

Modifies the existing builder.

### Complexity Perspective

Repeatedly concatenating increasingly large immutable Strings in a loop can lead to quadratic total copying work in a typical implementation.

Using StringBuilder generally makes repeated appending amortized linear in the total output size.

The exact performance depends on the operation, JVM implementation and workload.

### Engineering Rule

Do not optimize blindly.

Use clear code first, then measure performance when it matters.

---

# 🔄 19. Converting Between String and StringBuilder

Sometimes your application needs both.

For example:

- Receive a String.
- Modify its content.
- Convert it back to String.

### String to StringBuilder

```java
String message = "Hello Java";

StringBuilder sb = new StringBuilder(message);
```

### StringBuilder to String

```java
String result = sb.toString();
```

### Complete Example

```java
public class Main {

    public static void main(String[] args) {

        String message = "Hello";

        StringBuilder sb = new StringBuilder(message);

        sb.append(" Developer");

        String finalMessage = sb.toString();

        System.out.println(finalMessage);

    }

}
```

Output:

```text
Hello Developer
```

### Important

`toString()` creates a String representation of the builder's current content.

The resulting String is immutable.

---

# 🔤 20. Character Processing Using Strings

Now let's perform some real programming tasks.

## 20.1 Count Vowels

Vowels:

```text
a, e, i, o, u
```

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        String text = "Hello Java Developer";

        int count = 0;

        for (int i = 0; i < text.length(); i++) {

            char ch = Character.toLowerCase(text.charAt(i));

            if (ch == 'a' || ch == 'e' || ch == 'i' ||
                ch == 'o' || ch == 'u') {

                count++;

            }

        }

        System.out.println("Vowels: " + count);

    }

}
```

Output:

```text
Vowels: 7
```

## 20.2 Count Characters

```java
String text = "Hello Java";

System.out.println(text.length());
```

Output:

```text
10
```

This counts UTF-16 code units, including spaces.

## 20.3 Reverse a String

Using StringBuilder:

```java
public class Main {

    public static void main(String[] args) {

        String text = "Java";

        String reversed = new StringBuilder(text).reverse().toString();

        System.out.println(reversed);

    }

}
```

Output:

```text
avaJ
```

## 20.4 Check Palindrome

A palindrome reads the same forward and backward.

Examples:

```text
madam
level
radar
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        String text = "madam";

        String reversed = new StringBuilder(text).reverse().toString();

        if (text.equals(reversed)) {

            System.out.println("Palindrome");

        } else {

            System.out.println("Not Palindrome");

        }

    }

}
```

Output:

```text
Palindrome
```

This checks exact character equality.

For a case-insensitive or punctuation-insensitive palindrome, you would first normalize the text.

---

# 🧪 21. Practical Internship Lab — Username Validator

Your senior developer gives you a task.

### Requirement

Create a basic username validator.

Rules:

1. Username must not be null.
2. Username must not be empty.
3. Username must contain at least 5 characters.
4. Username must not contain spaces.
5. Username must begin with a letter.

### Java Program

```java
public class Main {

    static boolean isValidUsername(String username) {

        if (username == null || username.isEmpty()) {

            return false;

        }

        if (username.length() < 5) {

            return false;

        }

        if (username.contains(" ")) {

            return false;

        }

        if (!Character.isLetter(username.charAt(0))) {

            return false;

        }

        return true;

    }

    public static void main(String[] args) {

        String username = "Aman123";

        if (isValidUsername(username)) {

            System.out.println("Valid Username");

        } else {

            System.out.println("Invalid Username");

        }

    }

}
```

Output:

```text
Valid Username
```

### Test Cases

| Username | Expected Result |
|---|---|
| `Aman123` | Valid |
| `abc` | Invalid |
| `123Aman` | Invalid |
| `Aman Singh` | Invalid |
| `""` | Invalid |
| `null` | Invalid |

### Engineering Note

This is a beginner-level validation example.

A production username policy should also define:

- Allowed characters.
- Maximum length.
- Unicode handling.
- Reserved usernames.
- Case sensitivity.
- Database uniqueness.
- Security requirements.

---

# 🧪 22. Practical Internship Lab — Message Builder

Now build a small message-generation tool.

### Requirement

The application should:

1. Accept a user's name.
2. Build a welcome message.
3. Append the programming language.
4. Append a learning message.
5. Display the final message.

### Java Program

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter your name: ");

        String name = sc.nextLine();

        StringBuilder message = new StringBuilder();

        message.append("Hello, ");

        message.append(name);

        message.append("! ");

        message.append("Welcome to Java Programming. ");

        message.append("Keep learning and building projects!");

        System.out.println("\nGenerated Message:");

        System.out.println(message);

        sc.close();

    }

}
```

### Sample Input

```text
Enter your name: Aman
```

### Output

```text
Generated Message:

Hello, Aman! Welcome to Java Programming. Keep learning and building projects!
```

### Why StringBuilder?

Because we are building the message through multiple modifications.

Instead of repeatedly creating new Strings, we modify one builder.

---

# 🏢 23. Industry Reality Check — Hypothetical Production Incident

## Scenario: Messaging Application Becomes Slow During Message Generation

Imagine your company develops a chat application.

The application creates a conversation preview by joining hundreds of text fragments.

A developer writes:

```java
String preview = "";

for (int i = 0; i < 1000; i++) {

    preview = preview + "Message " + i + " ";

}
```

The feature works.

But performance testing shows unnecessary allocation and copying during repeated String concatenation.

### Step 1 — Identify the Problem

Strings are immutable.

Each concatenation produces a new String result.

Repeatedly building a large String this way can be inefficient.

### Step 2 — Root Cause

The program repeatedly constructs larger String values inside a loop.

This can create substantial temporary objects and copying work.

### Step 3 — Improve the Implementation

```java
public class Main {

    public static void main(String[] args) {

        StringBuilder preview = new StringBuilder();

        for (int i = 0; i < 1000; i++) {

            preview.append("Message ");

            preview.append(i);

            preview.append(" ");

        }

        String finalPreview = preview.toString();

        System.out.println(finalPreview);

    }

}
```

### Step 4 — Why Is This Better?

- Reuses one mutable builder.
- Avoids repeated immutable String concatenation in the loop.
- Makes text generation more efficient in typical workloads.
- Keeps the code readable.

### Step 5 — Testing

Test:

1. Empty input.
2. One message.
3. Hundreds of messages.
4. Very large text.
5. Unicode messages.
6. Memory usage.
7. Execution time.

### Step 6 — Production Engineering Considerations

A real messaging application should also consider:

- Message length limits.
- Encoding.
- Unicode correctness.
- Memory consumption.
- Message ordering.
- Concurrent message updates.
- Data persistence.
- Privacy and security.

### 💼 Career Connection

String processing is important in:

- Android messaging applications.
- Backend APIs.
- Search systems.
- Log processing.
- Authentication.
- File processing.
- Data transformation.
- Compiler development.

**Text processing is everywhere in software engineering.**

---

# ⚠️ 24. Common String-Related Mistakes

Let's debug some beginner errors.

## Bug 01 — Expecting String to Change

Incorrect:

```java
String name = "Aman";

name.concat(" Singh");

System.out.println(name);
```

Output:

```text
Aman
```

Correct:

```java
name = name.concat(" Singh");
```

## Bug 02 — Using == for Content Comparison

Incorrect:

```java
String a = new String("Java");

String b = new String("Java");

System.out.println(a == b);
```

Output:

```text
false
```

Correct:

```java
System.out.println(a.equals(b));
```

Output:

```text
true
```

## Bug 03 — Calling Methods on Null

Incorrect:

```java
String name = null;

System.out.println(name.length());
```

This causes:

```text
NullPointerException
```

Correct:

```java
if (name != null) {

    System.out.println(name.length());

}
```

## Bug 04 — Invalid charAt Index

Incorrect:

```java
String name = "Java";

System.out.println(name.charAt(4));
```

Valid indexes are:

```text
0, 1, 2, 3
```

Correct:

```java
System.out.println(name.charAt(3));
```

## Bug 05 — Incorrect substring Range

Incorrect:

```java
String name = "Java";

System.out.println(name.substring(0, 5));
```

The String has length 4.

Correct:

```java
System.out.println(name.substring(0, 4));
```

## Bug 06 — Confusing StringBuilder With String

Incorrect:

```java
StringBuilder sb = new StringBuilder("Java");

String text = sb;
```

This causes a compilation error because StringBuilder is not a String.

Correct:

```java
String text = sb.toString();
```

## Bug 07 — Assuming StringBuilder Is Thread-Safe

Incorrect assumption:

"StringBuilder is mutable, so all threads can safely modify it."

No!

StringBuilder is not synchronized.

Concurrent modifications require an appropriate synchronization strategy.

Use StringBuffer when synchronized method-level access is suitable, or use another concurrency design.

---

# 🧰 25. Professional Coding Practices

### Rule 01 — Prefer String for Fixed Text

Example:

```java
String applicationName = "Companion OS";
```

### Rule 02 — Prefer StringBuilder for Repeated Modifications

Example:

```java
StringBuilder report = new StringBuilder();

report.append("Student Report");
```

### Rule 03 — Use equals() for Content Comparison

```java
if ("ADMIN".equals(role)) {

    System.out.println("Administrator");

}
```

### Rule 04 — Validate Null References

Before invoking String methods, consider whether the reference may be null.

### Rule 05 — Use Meaningful Variable Names

Bad:

```java
String s = "Java";
```

Better:

```java
String programmingLanguage = "Java";
```

### Rule 06 — Avoid Unnecessary String Creation

Repeatedly concatenating Strings inside loops may be inefficient.

Consider StringBuilder.

### Rule 07 — Handle Unicode Carefully

A String is not simply an array of visible letters.

Java uses UTF-16 code units.

Some Unicode characters require multiple code units, and some visible characters consist of multiple Unicode code points.

For advanced text processing, learn code points, grapheme clusters and normalization.

---

# 🎓 26. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define String in Java.
2. Differentiate between char and String.
3. What is String immutability?
4. What is the String pool?
5. Differentiate between `==` and `equals()`.
6. What is String concatenation?
7. What is StringBuilder?
8. What is StringBuffer?
9. What is the purpose of `length()`?
10. What is the purpose of `substring()`?
11. What is `intern()`?
12. Define mutable and immutable objects.

## Important 5-Mark Questions

1. Explain String declaration and initialization.
2. Explain String immutability with an example.
3. Explain the String pool.
4. Differentiate between `==` and `equals()`.
5. Explain important String methods.
6. Explain StringBuilder with examples.
7. Explain StringBuffer with examples.
8. Differentiate between String and StringBuilder.
9. Explain String concatenation.
10. Explain String conversion methods.

## Important 10-Mark Questions

1. Explain String in Java and its important methods.
2. Explain String immutability with a suitable program.
3. Explain the String pool and String object creation.
4. Differentiate between String, StringBuilder and StringBuffer.
5. Explain StringBuilder methods with examples.
6. Explain String comparison using `==`, `equals()` and `equalsIgnoreCase()`.
7. Write a Java program to reverse a String.
8. Write a Java program to check whether a String is a palindrome.
9. Write a Java program to count vowels in a String.
10. Explain the advantages of StringBuilder over repeated String concatenation.

### AKTU Answer-Writing Strategy

For a 10-mark String question:

1. Introduction.
2. Definition.
3. Syntax.
4. Explanation.
5. Program.
6. Output.
7. Advantages.
8. Applications.

For String immutability, include a clear example showing that `concat()` does not modify the original object.

For StringBuilder and StringBuffer, include a comparison table.

---

# 🧩 27. Internship Assignments

Your senior developer has assigned three tasks.

Don't immediately copy the solutions.

Understand the requirements and design your program first.

## 🟢 Assignment 01 — Beginner

### Task: Text Analyzer

Create a Java program that:

1. Accepts a sentence.
2. Counts characters.
3. Converts text to uppercase.
4. Converts text to lowercase.
5. Counts vowels.
6. Checks whether a word exists.
7. Reverses the sentence.

Requirements:

- Use String methods.
- Use loops.
- Use conditional statements.
- Handle empty input.

Skills tested:

- String operations.
- Character processing.
- Searching.
- Loops.

## 🟡 Assignment 02 — Intermediate

### Task: Username and Email Utility

Create a program that:

1. Accepts a username.
2. Validates username length.
3. Checks for spaces.
4. Checks whether it begins with a letter.
5. Accepts an email address.
6. Extracts the email domain.
7. Performs basic format checks.
8. Displays a validation report.

Requirements:

- Use String methods.
- Use methods from previous chapters.
- Handle null and empty values where applicable.
- Define clear validation rules.

Skills tested:

- String comparison.
- String searching.
- Substring extraction.
- Input validation.
- Method design.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Mini Chat Message Processor

Build a Java application that:

1. Accepts multiple messages.
2. Stores messages.
3. Combines them into a conversation.
4. Generates a conversation preview.
5. Counts words and characters.
6. Searches for specific keywords.
7. Replaces selected words.
8. Reverses a message.
9. Displays a formatted report.

Requirements:

- Use String.
- Use StringBuilder.
- Use methods.
- Use arrays to store messages.
- Handle Unicode text.
- Test large messages.
- Analyze memory and time complexity.

Skills tested:

- String processing.
- Mutable vs immutable data.
- Arrays.
- Methods.
- Data transformation.
- Testing.
- Software design.

---

# 🧠 28. Final Knowledge Check

Answer these without looking at the notes.

1. What is a String?
2. What is the difference between char and String?
3. Why is String immutable?
4. What is the String pool?
5. What is the difference between String literal and `new String()`?
6. What does `intern()` do?
7. Differentiate between `==` and `equals()`.
8. What is String concatenation?
9. What is the purpose of `substring()`?
10. What is the purpose of `indexOf()`?
11. What is the difference between `trim()` and `strip()`?
12. What does `isBlank()` do?
13. What is StringBuilder?
14. Why is StringBuilder mutable?
15. What does `append()` do?
16. What does `reverse()` do?
17. What is StringBuffer?
18. Differentiate between StringBuilder and StringBuffer.
19. Why is StringBuilder generally preferred for repeated single-threaded concatenation?
20. Why is `StringBuilder` not automatically thread-safe?
21. What is the difference between `length()` and the number of visible Unicode characters?
22. How do you convert StringBuilder into String?

---

# 🏁 29. Internship Day 11 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| String | Understand text representation |
| char vs String | Differentiate character and text |
| Initialization | Create Strings |
| Immutability | Understand unchangeable String content |
| String Pool | Understand shared canonical Strings |
| Comparison | Use `==` and `equals()` correctly |
| String Methods | Manipulate text |
| Concatenation | Combine Strings |
| Formatting | Generate readable output |
| Searching | Find text |
| Extraction | Extract substrings |
| StringBuilder | Build mutable text |
| StringBuffer | Understand synchronized mutable text |
| Conversion | Convert between String and StringBuilder |
| Unicode | Understand UTF-16 code units |
| Debugging | Identify String-related errors |
| Testing | Verify text-processing behavior |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned one of the most frequently used concepts in real-world programming.

You now understand:

- String.
- char vs String.
- String declaration.
- String immutability.
- String pool.
- `==` vs `.equals()`.
- String methods.
- Concatenation.
- Formatting.
- Searching.
- Substring extraction.
- StringBuilder.
- StringBuffer.
- Mutable vs immutable objects.
- Unicode basics.
- Practical text processing.

### 🏅 Remember This!

A beginner stores text.

A programmer manipulates text.

An engineer understands immutability, object identity, memory allocation, performance and thread safety.

**String is not just a Java data type. It is one of the most important building blocks of real-world software.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 12 — Varargs, Command-Line Arguments & Method Design

Imagine your application has a method that calculates the sum of numbers.

Sometimes you want to pass:

```java
add(10, 20);
```

Sometimes:

```java
add(10, 20, 30);
```

Sometimes:

```java
add(10, 20, 30, 40, 50);
```

Should you create five different overloaded methods? 😭

No!

Java gives us a feature called **Varargs**.

In the next chapter, we will learn:

- Variable-length arguments.
- Varargs syntax.
- Varargs internally and their array behavior.
- Varargs with method overloading.
- Varargs restrictions.
- Command-line arguments.
- The `String[] args` parameter.
- Passing arguments when launching Java programs.
- Method design principles.
- Practical command-line calculator.

**See you in Internship Day 12!** ☕💻
