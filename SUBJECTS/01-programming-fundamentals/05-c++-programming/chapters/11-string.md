# 💬 Chapter 11 — C++ Strings and String Processing

> From Individual Characters to Real-World Text Processing — Learning How C++ Handles Human Language 🧠💻

---

# 🎯 1. Welcome to the World of Strings!

Hey programmer! 👋

Ek chhota sa thought experiment karte hain.

Imagine tum ek student registration application bana rahe ho.

Application ko ye information store karni hai:

```text
Name: Aman Singh
Email: aman@example.com
Branch: Computer Science
City: Kanpur
```

Ab tak humne variables aur arrays padhe hain.

Numbers ke liye:

```cpp
int age = 20;
double percentage = 85.5;
```

But what about:

```text
Aman Singh
Computer Science
Kanpur
```

Kya hum har character ke liye separate variable banayenge? 😂

```cpp
char c1 = 'A';
char c2 = 'm';
char c3 = 'a';
char c4 = 'n';
```

Bilkul nahi!

Humein characters ke collection ko handle karne ka mechanism chahiye.

**That mechanism is called a STRING.** 💙

## 🧠 Learning Outcomes

By the end of this chapter, you will understand:

- What strings are and why they are required.
- How characters are represented in C++.
- Character arrays and C-style strings.
- Null terminators.
- String declaration and initialisation.
- `std::string` and its advantages.
- String input and output.
- String concatenation.
- String comparison.
- String length and capacity.
- Character access and modification.
- String traversal.
- Searching and extracting substrings.
- Common string-processing operations.
- Practical text-processing applications.
- Common string-related programming errors.

Let's begin! 🚀

---

# 2. What Is a String?

### Definition

A string is a sequence of characters used to represent text.

Examples:

```text
Hello
Aman Singh
Computer Science
India
Hello World!
```

In C++, we commonly work with strings using two approaches:

1. Character arrays, also called C-style strings.
2. `std::string`, provided by the C++ Standard Library.

Let's understand both.

### Individual Character vs String

An individual character:

```cpp
char grade = 'A';
```

A string:

```cpp
std::string name = "Aman";
```

Notice the quotation marks!

| Data | C++ Representation |
|---|---|
| Character | `'A'` |
| String | `"Aman"` |
| Character | `'B'` |
| String | `"Computer Science"` |

A character literal uses single quotes, while a string literal uses double quotes.

### Why Are Strings Important?

Strings are used in:

| Application | String Usage |
|---|---|
| Chat Applications | Messages |
| Authentication | Usernames |
| Search Engines | Search queries |
| Web Browsers | URLs |
| Operating Systems | File paths |
| Compilers | Source code tokens |
| Databases | Text records |
| Text Editors | Document content |
| Networking | Protocol text fields |

**Industry Connection:** Almost every software application processes text in some form. Understanding strings is essential for application development, systems programming and security engineering. 🔥

---

# 3. Understanding Characters in C++

Before strings, we need to understand their smallest building block: characters.

C++ provides the `char` data type.

Example:

```cpp
char letter = 'A';

std::cout << letter;
```

Output:

```text
A
```

A `char` object represents a character-sized integer value.

In common environments, characters in the basic execution character set use encodings such as ASCII-compatible representations.

For example, in ASCII:

| Character | Decimal Value |
|---|---:|
| A | 65 |
| B | 66 |
| C | 67 |
| a | 97 |
| b | 98 |
| 0 | 48 |
| 1 | 49 |

Example:

```cpp
#include <iostream>

int main() {

    char letter = 'A';

    std::cout << letter << '\n';

    std::cout << static_cast<int>(letter);

    return 0;
}
```

Possible output on an ASCII-compatible system:

```text
A
65
```

### Important Concept

A character is not necessarily represented by the same numeric value in every character encoding.

ASCII values are useful for understanding basic character representations, but modern software must also handle Unicode text.

We will discuss Unicode later in this chapter.

---

# 4. Character Arrays — The Foundation of C-Style Strings

Remember Chapter 10?

We learned that arrays can store multiple elements of the same type.

A character array stores multiple characters.

Example:

```cpp
char name[5] = {'A', 'm', 'a', 'n', '\0'};
```

Visual representation:

```text
Index:    0    1    2    3    4
        +----+----+----+----+----+
Value:  | A  | m  | a  | n  | \0 |
        +----+----+----+----+----+
```

Here:

- `name` is the array name.
- Each element stores a character.
- `\0` is the null character.
- The null character marks the end of a C-style string.

### What Is a Null Character?

The null character is written as:

```cpp
'\0'
```

It has numeric value zero.

It is different from the character `'0'`.

| Expression | Meaning |
|---|---|
| `'\0'` | Null character |
| `'0'` | Character zero |
| `0` | Integer zero |

### Why Do We Need `\0`?

Imagine a program receives this character array:

```text
H E L L O
```

How will it know where the string ends?

C-style strings use the null character as a termination marker.

```text
H E L L O \0
```

The null terminator tells string-processing functions where the text ends.

**Remember:** A C-style string requires sufficient storage for all characters plus its terminating null character. 💡

---

# 5. C-Style String Declaration and Initialisation

Let's explore different ways to create character arrays.

## 5.1 Character-by-Character Initialisation

```cpp
char name[5] = {'A', 'm', 'a', 'n', '\0'};
```

This creates a valid C-style string.

## 5.2 String Literal Initialisation

```cpp
char name[] = "Aman";
```

The compiler automatically includes the terminating null character.

Storage:

```text
'A' 'm' 'a' 'n' '\0'
```

Total array size = 5 characters.

## 5.3 Explicit Array Size

```cpp
char city[20] = "Kanpur";
```

The remaining elements are zero-initialised.

## 5.4 Important Incorrect Example

```cpp
char name[4] = "Aman";
```

Why is this problematic?

The string literal requires five elements:

```text
'A' 'm' 'a' 'n' '\0'
```

But the array has capacity for only four.

It cannot store the complete null-terminated string.

### Practical Rule

For a C-style string:

```text
Required storage = Number of characters + 1
```

That extra character is reserved for `'\0'`.

---

# 6. Input and Output of C-Style Strings

Let's create a simple program.

```cpp
#include <iostream>

int main() {

    char name[30];

    std::cout << "Enter your name: ";

    std::cin >> name;

    std::cout << "Hello, " << name;

    return 0;
}
```

Input:

```text
Aman
```

Output:

```text
Hello, Aman
```

### But There Is a Problem!

What if the user enters:

```text
Aman Singh
```

Using:

```cpp
std::cin >> name;
```

Formatted extraction stops when it encounters whitespace.

The program reads only:

```text
Aman
```

The remaining input is not part of the extracted name.

### Solution: `std::cin.getline()`

```cpp
#include <iostream>

int main() {

    char name[50];

    std::cout << "Enter your full name: ";

    std::cin.getline(name, 50);

    std::cout << "Hello, " << name;

    return 0;
}
```

Input:

```text
Aman Singh
```

Output:

```text
Hello, Aman Singh
```

### Understanding the Syntax

```cpp
std::cin.getline(name, 50);
```

- `name` is the destination character array.
- `50` is the maximum buffer size.
- The function reads a line and appends a null terminator when successful.

### Important Safety Note

Never assume an input buffer is large enough for arbitrary user input.

For more flexible text input, `std::string` with `std::getline()` is generally preferable.

---

# 7. Introduction to `std::string`

Now let's meet the modern C++ approach! 😎

C++ provides a string class called:

```cpp
std::string
```

It is available through the `<string>` header.

Example:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name = "Aman Singh";

    std::cout << name;

    return 0;
}
```

Output:

```text
Aman Singh
```

Notice something?

We didn't need to manually allocate an array of characters or write a null terminator.

`std::string` manages its own storage.

### Why Is `std::string` Useful?

It provides:

- Dynamic resizing.
- Convenient input and output.
- String concatenation.
- Comparison operations.
- Searching.
- Substring extraction.
- Character access.
- Standard library integration.

### Built-In Character Array vs `std::string`

| Feature | Character Array | `std::string` |
|---|---|---|
| Storage | Fixed-size built-in array | Dynamically managed |
| Resizing | Not automatic | Supported |
| Null terminator | Required for C-style string | Managed internally |
| Concatenation | Requires manual operations or library functions | `+` and `+=` |
| Length | Often `strlen()` | `.length()` or `.size()` |
| Comparison | Requires string functions | Comparison operators |
| Memory management | Programmer manages array capacity | String manages its storage |

### Engineering Recommendation

For ordinary C++ application development, prefer `std::string` unless you specifically need a C-style string for interoperability or low-level work.

---

# 8. Declaration and Initialisation of `std::string`

Let's explore the common ways.

## 8.1 Empty String

```cpp
std::string name;
```

Creates an empty string.

## 8.2 Direct Initialisation

```cpp
std::string name("Aman");
```

## 8.3 Copy Initialisation

```cpp
std::string name = "Aman";
```

## 8.4 Initialisation with Spaces

```cpp
std::string course = "Computer Science Engineering";
```

## 8.5 Repeated Characters

```cpp
std::string stars(5, '*');
```

Result:

```text
*****
```

### Complete Example

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name = "Aman";

    std::string city = "Kanpur";

    std::string course = "Computer Science";

    std::cout << name << '\n';

    std::cout << city << '\n';

    std::cout << course << '\n';

    return 0;
}
```

---

# 9. Input and Output Using `std::string`

This is an important practical concept.

## 9.1 Using `std::cin`

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name;

    std::cout << "Enter your name: ";

    std::cin >> name;

    std::cout << "Hello " << name;

    return 0;
}
```

Input:

```text
Aman Singh
```

Output:

```text
Hello Aman
```

Again, formatted extraction stops at whitespace.

## 9.2 Using `std::getline()`

To read a complete line:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name;

    std::cout << "Enter your full name: ";

    std::getline(std::cin, name);

    std::cout << "Hello " << name;

    return 0;
}
```

Input:

```text
Aman Singh
```

Output:

```text
Hello Aman Singh
```

### Important Difference

| Function | Behaviour |
|---|---|
| `std::cin >> name` | Reads until whitespace |
| `std::getline(std::cin, name)` | Reads the complete line |

### Common Input Bug

Consider:

```cpp
int age;

std::string name;

std::cin >> age;

std::getline(std::cin, name);
```

Why might `name` appear empty?

Because `std::cin >> age` leaves the newline character in the input stream.

Then `std::getline()` immediately encounters that newline and reads an empty line.

### Correct Solution

```cpp
#include <iostream>
#include <limits>
#include <string>

int main() {

    int age;

    std::string name;

    std::cout << "Enter age: ";

    std::cin >> age;

    std::cin.ignore(
        std::numeric_limits<std::streamsize>::max(),
        '\n'
    );

    std::cout << "Enter full name: ";

    std::getline(std::cin, name);

    std::cout << "Name: " << name << '\n';

    std::cout << "Age: " << age << '\n';

    return 0;
}
```

### Engineering Lesson

Input handling is not just about accepting data.

You must understand the state of the input stream and how different extraction operations interact with it.

---

# 10. String Length

Suppose:

```cpp
std::string name = "Aman";
```

How do we calculate the number of characters?

Using:

```cpp
name.length()
```

or:

```cpp
name.size()
```

Both return the number of `char` elements in the string.

Example:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name = "Aman";

    std::cout << name.length();

    return 0;
}
```

Output:

```text
4
```

### Another Example

```cpp
std::string course = "Computer Science";

std::cout << course.size();
```

Output:

```text
16
```

The space is also counted.

### Important Unicode Note

For `std::string`, `.size()` counts `char` elements, which are bytes in the string's storage representation.

It does not necessarily count human-perceived characters.

For example, a Unicode character encoded using UTF-8 may occupy multiple bytes.

We will discuss this in Section 22.

---

# 11. String Concatenation

Concatenation means joining two or more strings.

Example:

```cpp
std::string first = "Hello";

std::string second = "World";
```

We can join them using `+`.

```cpp
std::string result = first + second;
```

Result:

```text
HelloWorld
```

To insert a space:

```cpp
std::string result = first + " " + second;
```

Output:

```text
Hello World
```

### Using `+=`

```cpp
std::string message = "Hello";

message += " ";

message += "Aman";
```

Output:

```text
Hello Aman
```

### Practical Example — Full Name Generator

```cpp
#include <iostream>
#include <string>

int main() {

    std::string firstName;

    std::string lastName;

    std::cout << "Enter first name: ";

    std::cin >> firstName;

    std::cout << "Enter last name: ";

    std::cin >> lastName;

    std::string fullName =
        firstName + " " + lastName;

    std::cout << "Full Name: "
              << fullName;

    return 0;
}
```

Input:

```text
Aman
Singh
```

Output:

```text
Full Name: Aman Singh
```

### Practical Use

Concatenation is useful when building:

- Greeting messages.
- File paths.
- User-facing notifications.
- Dynamic text.
- Application logs.

For complex path handling, prefer filesystem-aware facilities rather than blindly joining path strings.

---

# 12. String Comparison

Suppose we want to compare two usernames.

```cpp
std::string user1 = "aman";

std::string user2 = "aman";
```

We can use:

```cpp
if (user1 == user2) {

    std::cout << "Same";

}
```

Output:

```text
Same
```

### Comparison Operators

| Operator | Meaning |
|---|---|
| `==` | Equal |
| `!=` | Not equal |
| `<` | Lexicographically smaller |
| `>` | Lexicographically greater |
| `<=` | Smaller than or equal |
| `>=` | Greater than or equal |

Example:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string a = "Apple";

    std::string b = "Banana";

    if (a < b) {

        std::cout << "Apple comes before Banana";

    }

    return 0;
}
```

Output:

```text
Apple comes before Banana
```

### What Is Lexicographical Comparison?

It compares strings character by character according to their character traits.

For ordinary basic-character strings, this is often similar to dictionary ordering, but it is not the same as language-aware alphabetical sorting.

### Important

String comparison is case-sensitive.

```cpp
std::string a = "Aman";

std::string b = "aman";

std::cout << (a == b);
```

Output:

```text
0
```

They are not equal because uppercase and lowercase characters differ.

---

# 13. Accessing Individual Characters

Just like arrays, strings support indexing.

Example:

```cpp
std::string name = "Aman";
```

Visual representation:

```text
Index:     0    1    2    3
         +----+----+----+----+
Value:   | A  | m  | a  | n  |
         +----+----+----+----+
```

Access:

```cpp
std::cout << name[0];
```

Output:

```text
A
```

```cpp
std::cout << name[2];
```

Output:

```text
a
```

### Modifying a Character

```cpp
std::string name = "Aman";

name[0] = 'R';

std::cout << name;
```

Output:

```text
Rman
```

### Using `.at()`

`std::string` also provides checked element access:

```cpp
std::string name = "Aman";

std::cout << name.at(2);
```

Output:

```text
a
```

If the index is outside the valid range, `.at()` throws `std::out_of_range`.

By contrast, `operator[]` does not perform equivalent bounds checking.

### Important

Valid indexes for a non-empty string are:

```text
0 to size() - 1
```

Always validate indexes before accessing characters.

---

# 14. Traversing a String

Remember array traversal?

Same concept!

We visit each character using a loop.

Example:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name = "Aman";

    for (std::size_t i = 0; i < name.size(); i++) {

        std::cout << name[i] << '\n';

    }

    return 0;
}
```

Output:

```text
A
m
a
n
```

### Range-Based Loop

Modern C++ makes this even simpler:

```cpp
for (char ch : name) {

    std::cout << ch << " ";

}
```

Output:

```text
A m a n
```

### Modifying Characters

Use a reference:

```cpp
for (char& ch : name) {

    ch = '*';

}
```

Result:

```text
****
```

Without a reference, the loop variable would be a copy.

---

# 15. Useful String Functions

`std::string` provides several useful member functions.

Let's explore them.

| Function | Purpose |
|---|---|
| `length()` | Returns string length |
| `size()` | Returns string size |
| `empty()` | Checks whether string is empty |
| `clear()` | Removes all characters |
| `append()` | Appends text |
| `push_back()` | Adds one character at the end |
| `pop_back()` | Removes the last character |
| `substr()` | Extracts a substring |
| `find()` | Searches for a substring or character |
| `replace()` | Replaces part of a string |
| `insert()` | Inserts text |
| `erase()` | Removes characters |
| `at()` | Provides checked character access |

### Example 1 — `empty()`

```cpp
std::string name;

if (name.empty()) {

    std::cout << "String is empty";

}
```

Output:

```text
String is empty
```

### Example 2 — `append()`

```cpp
std::string message = "Hello";

message.append(" World");

std::cout << message;
```

Output:

```text
Hello World
```

### Example 3 — `push_back()`

```cpp
std::string name = "Ama";

name.push_back('n');

std::cout << name;
```

Output:

```text
Aman
```

### Example 4 — `pop_back()`

```cpp
std::string name = "Aman";

name.pop_back();

std::cout << name;
```

Output:

```text
Ama
```

Do not call `pop_back()` on an empty string.

### Example 5 — `clear()`

```cpp
std::string name = "Aman";

name.clear();

std::cout << name.size();
```

Output:

```text
0
```

---

# 16. Substring Extraction

Sometimes we need only a portion of a string.

For example:

```text
Computer Science Engineering
```

We may want to extract:

```text
Computer
```

This is called substring extraction.

### Syntax

```cpp
string.substr(start_position, length);
```

Example:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string course = "Computer Science";

    std::string result = course.substr(0, 8);

    std::cout << result;

    return 0;
}
```

Output:

```text
Computer
```

### Another Example

```cpp
std::string text = "Programming";

std::cout << text.substr(3, 4);
```

Output:

```text
gram
```

Explanation:

- Starting index = 3.
- Number of characters = 4.

### Practical Use

Substring extraction is useful in:

- Parsing text.
- Extracting identifiers.
- Processing file names.
- Handling structured input.
- Splitting simple text formats.

For complex structured formats, use a proper parser instead of relying on fragile substring positions.

---

# 17. Searching Inside a String

Imagine a search application.

User enters:

```text
Computer Science Engineering
```

We want to check whether the word `"Science"` exists.

C++ provides the `find()` member function.

### Example

```cpp
#include <iostream>
#include <string>

int main() {

    std::string text =
        "Computer Science Engineering";

    std::size_t position = text.find("Science");

    if (position != std::string::npos) {

        std::cout << "Found at index "
                  << position;

    }
    else {

        std::cout << "Not Found";

    }

    return 0;
}
```

Output:

```text
Found at index 9
```

### What Is `std::string::npos`?

`npos` is a special constant representing the maximum value of `std::string::size_type`.

It is commonly used to indicate that a search operation did not find a match.

Example:

```cpp
std::string text = "Hello World";

if (text.find("Python") == std::string::npos) {

    std::cout << "Python not found";

}
```

Output:

```text
Python not found
```

### Important

Do not assume that a successful search always returns a positive number.

A match may begin at index zero.

That's why this is incorrect:

```cpp
if (text.find("Hello")) {
    // Incorrect search-result check
}
```

Instead, compare against `std::string::npos`.

---

# 18. Replacing Text

Suppose we have:

```text
I love Python
```

We want:

```text
I love C++
```

We can use `replace()`.

### Example

```cpp
#include <iostream>
#include <string>

int main() {

    std::string language = "I love Python";

    language.replace(7, 6, "C++");

    std::cout << language;

    return 0;
}
```

Output:

```text
I love C++
```

Explanation:

```cpp
language.replace(7, 6, "C++");
```

- Start position = 7.
- Number of characters replaced = 6.
- Replacement text = `"C++"`.

### Practical Use

Text replacement can be used in:

- Basic text editors.
- Template processing.
- Configuration manipulation.
- Search-and-replace functionality.

---

# 19. Inserting and Erasing Text

## 19.1 Insert

```cpp
#include <iostream>
#include <string>

int main() {

    std::string text = "HelloWorld";

    text.insert(5, " ");

    std::cout << text;

    return 0;
}
```

Output:

```text
Hello World
```

The text `" "` is inserted at index 5.

## 19.2 Erase

```cpp
#include <iostream>
#include <string>

int main() {

    std::string text = "Hello World";

    text.erase(5, 1);

    std::cout << text;

    return 0;
}
```

Output:

```text
HelloWorld
```

Explanation:

- Starting index = 5.
- Number of characters removed = 1.

---

# 20. Character Classification and Conversion

Sometimes we need to determine whether a character is:

- A letter.
- A digit.
- A whitespace character.
- Uppercase.
- Lowercase.

C++ provides functions through the `<cctype>` header.

| Function | Purpose |
|---|---|
| `std::isalpha()` | Checks alphabetic character |
| `std::isdigit()` | Checks decimal digit |
| `std::isspace()` | Checks whitespace |
| `std::isupper()` | Checks uppercase |
| `std::islower()` | Checks lowercase |
| `std::toupper()` | Converts to uppercase where applicable |
| `std::tolower()` | Converts to lowercase where applicable |

### Example — Character Classification

```cpp
#include <iostream>
#include <cctype>

int main() {

    char ch = 'A';

    if (std::isalpha(static_cast<unsigned char>(ch))) {

        std::cout << "Alphabet";

    }

    return 0;
}
```

Output:

```text
Alphabet
```

### Example — Uppercase Conversion

```cpp
#include <iostream>
#include <cctype>

int main() {

    char ch = 'a';

    char result = static_cast<char>(
        std::toupper(static_cast<unsigned char>(ch))
    );

    std::cout << result;

    return 0;
}
```

Output:

```text
A
```

### Important Engineering Detail

When passing a possibly negative plain `char` to these functions, convert it to `unsigned char` first.

This avoids undefined behaviour for values that are not representable as `unsigned char` after integer promotion.

Also, these functions are not full Unicode case-conversion tools. They are intended for individual characters in the current C locale.

---

# 21. Practical Project — Username Validator

Let's build something that resembles a real application! 🔥

### Problem Statement

Create a program that:

1. Accepts a username.
2. Checks whether it is empty.
3. Checks its minimum length.
4. Allows only letters, digits and underscores.
5. Displays whether the username is valid.

### Rules

- Minimum length: 5.
- Allowed characters: A–Z, a–z, 0–9 and `_`.

### Implementation

```cpp
#include <iostream>
#include <string>
#include <cctype>

int main() {

    std::string username;

    std::cout << "Enter username: ";

    std::getline(std::cin, username);

    bool valid = true;

    if (username.empty()) {

        valid = false;

    }

    if (username.size() < 5) {

        valid = false;

    }

    for (char ch : username) {

        unsigned char value =
            static_cast<unsigned char>(ch);

        if (!std::isalnum(value) && ch != '_') {

            valid = false;

            break;

        }

    }

    if (valid) {

        std::cout << "Username is valid";

    }
    else {

        std::cout << "Username is invalid";

    }

    return 0;
}
```

### Example 1

Input:

```text
Aman_123
```

Output:

```text
Username is valid
```

### Example 2

Input:

```text
Aman@123
```

Output:

```text
Username is invalid
```

### Engineering Analysis

This program demonstrates:

- String input.
- String length.
- String traversal.
- Character classification.
- Conditional logic.
- Input validation.

### Important Security Note

This is only a basic format validator.

A real authentication system must also consider normalisation, identity rules, storage, rate limiting and secure credential handling.

A username validator is not an authentication system.

---

# 22. Unicode and UTF-8 — Understanding Real-World Text

Now let's discuss something important for modern software engineering.

So far, our examples have mostly used basic English characters.

But what happens when a user types:

```text
नमस्ते
こんにちは
你好
😊
```

These characters belong to different writing systems and character sets.

Modern applications need Unicode support.

### What Is Unicode?

Unicode is a universal character encoding standard that assigns code points to characters across many writing systems.

Examples:

- Latin letters.
- Devanagari.
- Japanese scripts.
- Chinese characters.
- Emoji.

### What Is UTF-8?

UTF-8 is a variable-length encoding for Unicode code points.

A character can occupy between one and four bytes in UTF-8.

### Important Difference

Consider:

```cpp
std::string text = "A";
```

For this simple ASCII character, the string contains one byte.

But a non-ASCII Unicode character may occupy multiple bytes.

Therefore:

```cpp
text.size()
```

does not necessarily count the number of visible characters.

It counts the number of stored `char` elements.

### Example

For a UTF-8 encoded string containing a multi-byte character:

```cpp
std::string text = "é";
```

Its byte length depends on the encoding of the source and execution environment. In UTF-8, the precomposed character `é` uses two bytes.

### What Does This Mean for Engineers?

A text-processing program must distinguish between:

1. Bytes.
2. Unicode code points.
3. Grapheme clusters — what users generally perceive as individual characters.

These are not always the same.

For example, some visible characters are formed using multiple Unicode code points.

### Where Does This Matter?

- Chat applications.
- Search engines.
- Internationalised websites.
- Text editors.
- Mobile applications.
- Messaging protocols.
- User profile systems.

**Career Connection:** If you work on Android, Linux or communication software, understanding Unicode and encoding is extremely valuable.

---

# 23. C-Style String Functions — Introduction

The C library provides functions for handling null-terminated character arrays.

These functions are available through:

```cpp
#include <cstring>
```

Common functions:

| Function | Purpose |
|---|---|
| `std::strlen()` | Calculates C-style string length |
| `std::strcpy()` | Copies a C-style string |
| `std::strcat()` | Concatenates C-style strings |
| `std::strcmp()` | Compares C-style strings |
| `std::strchr()` | Finds a character |
| `std::strstr()` | Finds a substring |

### Example — `strlen()`

```cpp
#include <iostream>
#include <cstring>

int main() {

    char name[] = "Aman";

    std::cout << std::strlen(name);

    return 0;
}
```

Output:

```text
4
```

The terminating null character is not counted.

### Example — `strcmp()`

```cpp
#include <iostream>
#include <cstring>

int main() {

    char first[] = "Aman";

    char second[] = "Aman";

    int result = std::strcmp(first, second);

    if (result == 0) {

        std::cout << "Strings are equal";

    }

    return 0;
}
```

Output:

```text
Strings are equal
```

### Important Safety Warning

Functions such as `strcpy()` and `strcat()` do not automatically know the destination buffer's capacity.

Incorrect buffer handling can cause memory corruption.

Prefer `std::string` for ordinary C++ text processing.

When interoperability requires C-style strings, carefully validate buffer sizes and null termination.

---

# 24. Industry Reality Check — The Input Buffer Problem

Let's simulate a hypothetical engineering scenario. 🏢

### Context

A student registration system accepts a user's full name.

The developer writes:

```cpp
char name[10];

std::cin >> name;
```

A user enters a very long input:

```text
AmanSinghComputerScienceStudent
```

### What Can Go Wrong?

Formatted extraction into a raw character array without an appropriate field width does not automatically protect against oversized input.

If the extracted text exceeds the available storage, the program can write outside the array's bounds.

This can cause undefined behaviour and memory corruption.

### Root-Cause Analysis

The engineering team investigates:

1. How much storage was allocated?
2. How much input was received?
3. Was input length limited?
4. Was the destination buffer large enough?
5. Was a safer string abstraction available?

### Better Design

Use `std::string`:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name;

    std::cout << "Enter full name: ";

    std::getline(std::cin, name);

    std::cout << "Name: " << name;

    return 0;
}
```

This avoids fixed-size destination-buffer overflow in ordinary string input.

However, production applications should still enforce sensible input-size limits to prevent resource-exhaustion problems.

### Testing Strategy

Test:

- Empty input.
- One-character input.
- Normal input.
- Input containing spaces.
- Very long input.
- Non-ASCII input.

### Trade-Off

`std::string` simplifies memory management, but it does not eliminate every possible input-validation or resource-exhaustion problem.

**Industry Lesson:** Good engineering is not only about making the expected input work. It is also about designing for unexpected input. 🛡️

---

# 25. Practical Engineering Project — Text Analyzer

Let's build a slightly bigger application now.

### Problem Statement

Create a text analyzer that:

1. Accepts a complete line.
2. Counts characters.
3. Counts vowels.
4. Counts consonants.
5. Counts digits.
6. Counts spaces.
7. Counts other characters.

### Implementation

```cpp
#include <iostream>
#include <string>
#include <cctype>

int main() {

    std::string text;

    int vowels = 0;

    int consonants = 0;

    int digits = 0;

    int spaces = 0;

    int others = 0;

    std::cout << "Enter text: ";

    std::getline(std::cin, text);

    for (char ch : text) {

        unsigned char value =
            static_cast<unsigned char>(ch);

        if (std::isalpha(value)) {

            char lower = static_cast<char>(
                std::tolower(value)
            );

            if (
                lower == 'a' ||
                lower == 'e' ||
                lower == 'i' ||
                lower == 'o' ||
                lower == 'u'
            ) {

                vowels++;

            }
            else {

                consonants++;

            }

        }
        else if (std::isdigit(value)) {

            digits++;

        }
        else if (std::isspace(value)) {

            spaces++;

        }
        else {

            others++;

        }

    }

    std::cout << "\nText Analysis\n";

    std::cout << "Total bytes: "
              << text.size() << '\n';

    std::cout << "Vowels: "
              << vowels << '\n';

    std::cout << "Consonants: "
              << consonants << '\n';

    std::cout << "Digits: "
              << digits << '\n';

    std::cout << "Spaces: "
              << spaces << '\n';

    std::cout << "Other characters: "
              << others << '\n';

    return 0;
}
```

### Example Input

```text
Hello Aman 123!
```

### Expected Output

```text
Text Analysis

Total bytes: 15
Vowels: 5
Consonants: 5
Digits: 3
Spaces: 2
Other characters: 1
```

### What Did You Build?

A basic text-processing application.

It uses:

- Strings.
- Loops.
- Character classification.
- Conditional statements.
- Counters.
- Input/output.

### Important Limitation

This beginner implementation classifies basic single-byte English characters.

It is not a complete Unicode-aware text analyzer.

That distinction matters when building applications for international users.

---

# 26. String Processing — Algorithmic Thinking

Let's understand how to approach string problems.

Suppose the problem says:

"Count the number of vowels in a string."

Don't immediately start writing code.

First build the logic.

### Step 1 — Understand the Input

```text
Hello World
```

### Step 2 — Identify the Required Output

```text
Vowels = 3
```

### Step 3 — Identify the Operation

We need to inspect each character.

### Step 4 — Design the Algorithm

```text
1. Read the string.
2. Initialise vowel count to zero.
3. Traverse every character.
4. Convert the character to lowercase.
5. Check whether it is a, e, i, o or u.
6. If yes, increment the counter.
7. Display the result.
```

### Step 5 — Convert Logic into Code

```cpp
int count = 0;

for (char ch : text) {

    char lower = static_cast<char>(
        std::tolower(static_cast<unsigned char>(ch))
    );

    if (
        lower == 'a' ||
        lower == 'e' ||
        lower == 'i' ||
        lower == 'o' ||
        lower == 'u'
    ) {

        count++;

    }

}
```

### Step 6 — Analyse Complexity

If the string contains `n` characters:

Time complexity:

```text
O(n)
```

Why?

Because we inspect every character once.

Space complexity for this counting logic:

```text
O(1)
```

We use a fixed number of extra variables.

**This is how programmers develop problem-solving ability: understand → break down → design → implement → test → analyse.** 🧠

---

# 27. Practical Laboratory — Build Your String Skills

Ab tumhari turn! 😂💙

Don't rush through these problems.

Try solving each one independently before looking at a solution.

## Beginner Level 🟢

### Lab 01 — String Input and Output

Accept a full name and display it.

### Lab 02 — String Length

Calculate and display the length of a string.

### Lab 03 — String Concatenation

Accept first name and last name, then combine them.

### Lab 04 — Character Access

Display the first and last character of a non-empty string.

### Lab 05 — String Comparison

Accept two strings and check whether they are equal.

### Lab 06 — Count Vowels

Count vowels in a string.

### Lab 07 — Count Spaces

Count whitespace characters in a line.

## Intermediate Level 🟡

### Lab 08 — Reverse a String

Input:

```text
HELLO
```

Output:

```text
OLLEH
```

### Lab 09 — Palindrome Checker

Check whether a string reads the same forward and backward.

Examples:

```text
madam
level
radar
```

### Lab 10 — Count Words

Count words in a line, defining a word as a sequence of non-whitespace characters.

### Lab 11 — Count Uppercase and Lowercase Letters

Analyse character categories.

### Lab 12 — Remove Spaces

Input:

```text
Hello World
```

Output:

```text
HelloWorld
```

### Lab 13 — Find a Substring

Search for a word inside a sentence.

### Lab 14 — Replace a Word

Replace a selected substring with another.

### Lab 15 — Character Frequency

Count how many times a selected character appears.

## Advanced Beginner Level 🔴

### Lab 16 — Anagram Checker

Check whether two strings contain the same character frequencies.

Define whether spaces and letter case should be ignored.

### Lab 17 — Remove Duplicate Characters

Input:

```text
programming
```

Design a solution that removes repeated characters while preserving the first occurrence.

### Lab 18 — Word Frequency Counter

Count how many times each word appears in a sentence.

### Lab 19 — Email Format Checker

Build a basic format validator.

Remember: this is not a complete email validation or verification system.

### Lab 20 — Mini Text Editor

Implement:

- Add text.
- Append text.
- Search text.
- Replace text.
- Display text.
- Clear text.

---

# 28. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define a string.
2. What is a character array?
3. What is a C-style string?
4. What is a null character?
5. Differentiate between `'A'` and `"A"`.
6. What is `std::string`?
7. What is the purpose of the `<string>` header?
8. Differentiate between `std::cin` and `std::getline()`.
9. What is string concatenation?
10. What is substring extraction?
11. Explain the `length()` function.
12. What is the purpose of `find()`?
13. What is `std::string::npos`?
14. What is the difference between `size()` and `length()`?
15. What is Unicode?
16. What is UTF-8?
17. Explain the difference between character arrays and `std::string`.

## Important Long Questions

1. Explain character arrays and C-style strings with examples.
2. Explain the null character and its importance.
3. Explain string declaration and initialisation.
4. Explain input and output operations on strings.
5. Differentiate between C-style strings and `std::string`.
6. Explain string concatenation and comparison.
7. Explain important string member functions.
8. Explain substring extraction and searching.
9. Explain character classification functions.
10. Discuss common string-processing applications.

## Important Programming Questions

- Find the length of a string.
- Reverse a string.
- Check palindrome.
- Count vowels and consonants.
- Count words in a sentence.
- Compare two strings.
- Concatenate two strings.
- Search for a substring.
- Replace a word.
- Count character frequency.
- Remove duplicate characters.

---

# 29. GATE-Oriented Conceptual Questions 🧠

### Q1. What is the null terminator in a C-style string?

**Answer:** The character `'\0'`, which marks the end of the null-terminated character sequence.

### Q2. Is the null terminator included in `std::strlen()`?

**Answer:** No.

### Q3. What does `std::string::length()` return?

**Answer:** The number of `char` elements in the string.

### Q4. Does `std::cin >> name` read spaces?

**Answer:** No. Formatted extraction stops at whitespace.

### Q5. Which function reads a complete line into a `std::string`?

**Answer:** `std::getline()`.

### Q6. What does `std::string::find()` return when a match is not found?

**Answer:** `std::string::npos`.

### Q7. Is `std::string` dynamically resizable?

**Answer:** Yes.

### Q8. Does `std::string::size()` necessarily return the number of visible Unicode characters?

**Answer:** No. It returns the number of stored `char` elements.

### Q9. What is the purpose of `std::strcmp()`?

**Answer:** It compares two null-terminated C-style strings.

### Q10. What is the difference between `'\0'` and `'0'`?

**Answer:** `'\0'` is the null character; `'0'` is the character representing the digit zero.

---

# 30. Interview Questions 💼

**Q1. What is a string?**

A sequence of characters used to represent text.

**Q2. What is the difference between a character and a string?**

A character represents one character value; a string represents a sequence of characters.

**Q3. Why is `std::string` preferred in modern C++?**

It provides convenient string operations and manages its own dynamically allocated storage.

**Q4. What is a null terminator?**

A zero-valued character used to mark the end of a C-style string.

**Q5. What happens when we use `std::cin` to read a string containing spaces?**

Formatted extraction stops at whitespace.

**Q6. How can we read a full sentence?**

Use `std::getline()`.

**Q7. What is string concatenation?**

Joining multiple strings into one string.

**Q8. What is the difference between `size()` and `length()`?**

For `std::string`, both return the same size value.

**Q9. What is Unicode?**

A standard for representing characters from many writing systems.

**Q10. Why is string processing important in systems engineering?**

Operating systems and applications process file paths, command-line arguments, configuration text, logs and communication data.

---

# 🏆 31. Chapter Completion Checklist

Before moving to Chapter 12, make sure you can:

- [ ] Define strings.
- [ ] Understand individual characters.
- [ ] Declare character arrays.
- [ ] Initialise C-style strings.
- [ ] Explain null termination.
- [ ] Use `std::cin` for string input.
- [ ] Use `std::getline()`.
- [ ] Explain input-buffer behaviour.
- [ ] Declare and initialise `std::string`.
- [ ] Calculate string length.
- [ ] Concatenate strings.
- [ ] Compare strings.
- [ ] Access individual characters.
- [ ] Traverse strings.
- [ ] Use `append()`, `clear()` and `empty()`.
- [ ] Extract substrings.
- [ ] Search using `find()`.
- [ ] Replace text.
- [ ] Use character classification functions.
- [ ] Understand basic Unicode and UTF-8 concepts.
- [ ] Differentiate C-style strings and `std::string`.
- [ ] Build a username validator.
- [ ] Build a text analyzer.
- [ ] Understand common string-related bugs.

---

# ❤️ 32. Final Takeaway — You Can Now Process Text!

Yaar, ek baar dekho humne kya achieve kiya! 😭💙

Initially, we could store numbers and characters.

Now we can:

- Store complete names.
- Read sentences.
- Combine text.
- Compare words.
- Search for content.
- Replace text.
- Extract substrings.
- Count characters.
- Validate input.
- Build a text analyzer.

This is a significant step forward.

### 🧠 One Important Mental Model

Remember these three layers:

```text
CHARACTER
    ↓
CHARACTER ARRAY
    ↓
STRING PROCESSING
    ↓
REAL-WORLD TEXT APPLICATION
```

A character is an individual unit.

A character array is a collection of character elements.

A string abstraction provides convenient operations for manipulating text.

Understanding these layers helps you debug real-world text-processing problems instead of simply memorising functions.

### Golden Engineering Principle

> **Text is data too. A good engineer understands not only how to store it, but also how to validate, represent, search and process it safely.**

And remember: tumhe har function ek din mein yaad nahi karna.

Concept samjho, small programs likho, errors debug karo aur gradually complexity increase karo.

That's how actual programming confidence develops. ❤️🚀

---

# 🚀 NEXT CHAPTER

# Chapter 12 — Pointers and Pointer Arithmetic

Ab hum C++ ke ek extremely important concept ki taraf badhenge.

**POINTERS!** 🧠

Pointers tumhe memory addresses ke saath directly work karna sikhayenge.

Next chapter mein:

- What is a pointer?
- Memory addresses.
- Address-of operator `&`.
- Dereference operator `*`.
- Pointer declaration and initialisation.
- Null pointers.
- Pointer arithmetic.
- Pointers and arrays.
- Pointer-to-pointer.
- Common pointer errors.
- Practical memory diagrams.
- Debugging memory-related problems.

This chapter is especially important for your future journey into C++, operating systems, Linux internals and Android native development.

**Next stop: Pointers — where programming starts becoming a little closer to how the computer actually works!** 💻🔥
