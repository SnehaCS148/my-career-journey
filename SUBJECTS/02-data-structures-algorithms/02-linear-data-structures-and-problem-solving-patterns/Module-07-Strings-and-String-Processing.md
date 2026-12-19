# 📘 Module 07 — Strings & String Processing

> **Stage II — Linear Data Structures & Problem-Solving Patterns**  
> **Module Number:** 07  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand character representation, string storage, string operations, text-processing algorithms, pattern matching and efficient string problem-solving techniques.

---

# 🧠 1. Welcome to the World of Strings

Imagine you want to store your name inside a C++ program.

You already know how to store numbers:

```cpp
int age = 19;
```

But what if you want to store text?

```cpp
string name = "Aman";
```

Here, `name` stores a sequence of characters.

The sequence is:

```text
A → m → a → n
```

This sequence of characters is called a **string**.

A string is not just a word. It can represent:

- A name.
- A sentence.
- A paragraph.
- A password.
- A programming statement.
- A URL.
- A file path.
- A message.
- A document.
- A sequence of biological symbols.

For example:

```cpp
string message = "Hello, World!";
```

The string contains letters, punctuation and a space.

Now imagine searching for a word inside a 500-page document.

Or checking whether two strings are anagrams.

Or finding every occurrence of a pattern inside a large text file.

Or processing millions of characters in a search engine.

Suddenly, strings become a serious computer science subject. 😭

That is exactly what this module will teach you.

---

# 🎯 2. What Will You Actually Learn?

This module develops five important dimensions of computer science knowledge.

| Learning Perspective | Expected Development |
|---|---|
| AKTU 🎓 | String definitions, representations, operations, algorithms, complexity and programming questions |
| GATE 📐 | Character arrays, memory representation, pattern matching, complexity and analytical reasoning |
| Industry 💻 | Text processing, searching, validation, parsing, manipulation and string algorithms |
| Systems Engineering ⚙️ | Character encoding, buffers, memory management, compiler processing and system-level text handling |
| Independent Thinking 🧩 | Ability to analyse unfamiliar text-processing problems and design efficient algorithms |

By the end, you should understand both the mathematical structure of strings and their practical implementation.

---

# 🗺️ 3. Complete Chapter Roadmap

The module is organised into 18 chapters.

Each chapter builds on earlier concepts, moving from basic character representation to advanced string algorithms.

## 📖 Chapter 01 — Introduction to Strings and Character Sequences

**Objective:** Understand what strings are and why they are important.

Topics:

1. Introduction to textual data.
2. What is a character?
3. What is a character sequence?
4. What is a string?
5. Difference between a character and a string.
6. Strings as linear data structures.
7. String length.
8. String indexing.
9. Zero-based indexing.
10. Empty strings.
11. String literals.
12. String variables.
13. Case sensitivity.
14. Whitespace characters.
15. Special characters.
16. Real-world applications of strings.

**Conceptual milestone:** You should be able to explain how strings represent textual information and how individual characters are accessed.

## 📖 Chapter 02 — Character Representation and Encoding Fundamentals

**Objective:** Understand how computers represent characters internally.

Topics:

1. How computers store information.
2. Binary representation of characters.
3. Character codes.
4. ASCII character encoding.
5. ASCII uppercase and lowercase characters.
6. ASCII digits and special characters.
7. ASCII control characters.
8. Unicode introduction.
9. Unicode code points.
10. UTF-8 encoding.
11. UTF-16 encoding.
12. UTF-32 encoding.
13. Character encoding versus character representation.
14. Bytes and characters.
15. Multibyte characters.
16. Character encoding problems.
17. Encoding and decoding.
18. Practical encoding examples.

**Conceptual milestone:** You should understand why a visible character is not necessarily represented by exactly one byte.

## 📖 Chapter 03 — Character Arrays and C-Style Strings

**Objective:** Understand traditional string representation in C and C++.

Topics:

1. Introduction to character arrays.
2. Declaring character arrays.
3. Initialising character arrays.
4. Character-array memory representation.
5. Null terminator `'\0'`.
6. Difference between array size and string length.
7. C-style string representation.
8. String literals and character arrays.
9. Reading character arrays.
10. Printing character arrays.
11. Traversing C-style strings.
12. Finding string length.
13. Copying character arrays.
14. Comparing C-style strings.
15. Concatenating C-style strings.
16. Common C-string functions.
17. Buffer overflow.
18. Uninitialised character arrays.
19. Common memory-safety mistakes.

**Conceptual milestone:** You should understand how a traditional C-style string is represented and terminated in memory.

## 📖 Chapter 04 — C++ Strings and the `std::string` Class

**Objective:** Learn modern C++ string handling.

Topics:

1. Introduction to `std::string`.
2. Header file `<string>`.
3. Declaring strings.
4. Initialising strings.
5. Empty strings.
6. Assigning strings.
7. Accessing characters.
8. Modifying characters.
9. String length and size.
10. Capacity and storage.
11. String concatenation.
12. String comparison.
13. String copying.
14. String swapping.
15. String clearing.
16. String insertion.
17. String deletion.
18. String replacement.
19. String iteration.
20. `std::string` versus C-style strings.

**Conceptual milestone:** You should be comfortable using modern C++ strings while understanding the operations taking place internally.

## 📖 Chapter 05 — String Input, Output and Formatting

**Objective:** Learn how strings interact with input and output systems.

Topics:

1. Standard input and output.
2. Reading a single word.
3. Understanding `cin`.
4. Understanding `getline()`.
5. Reading complete sentences.
6. Whitespace handling.
7. Newline characters.
8. Input-buffer behaviour.
9. Mixing `cin` and `getline()`.
10. Reading multiple strings.
11. Reading multiple lines.
12. Formatted output.
13. Escape sequences.
14. Special characters.
15. Reading text from files.
16. Writing strings to files.
17. Common input-handling errors.

**Conceptual milestone:** You should be able to process individual words, complete sentences and multiline textual input correctly.

## 📖 Chapter 06 — Fundamental String Operations and Algorithms

**Objective:** Understand the basic operations performed on strings.

Topics:

1. String traversal.
2. Character access.
3. Character modification.
4. String concatenation.
5. String comparison.
6. String copying.
7. String reversal.
8. String insertion.
9. String deletion.
10. String replacement.
11. Finding string length.
12. Counting characters.
13. Counting vowels and consonants.
14. Counting words.
15. Counting digits and special characters.
16. Finding character frequency.
17. Removing whitespace.
18. Removing duplicate characters.
19. Converting case.
20. Checking string properties.

**Conceptual milestone:** You should be able to implement fundamental string operations without depending entirely on built-in library functions.

## 📖 Chapter 07 — Character Classification and Transformation

**Objective:** Understand how characters are classified and transformed.

Topics:

1. Alphabetic characters.
2. Numeric characters.
3. Alphanumeric characters.
4. Whitespace characters.
5. Uppercase characters.
6. Lowercase characters.
7. Punctuation.
8. Special symbols.
9. Character classification functions.
10. Character conversion.
11. ASCII-based transformations.
12. Case conversion.
13. Character frequency.
14. Character mapping.
15. Character replacement.
16. Character filtering.
17. Handling non-ASCII text.
18. Locale-related considerations.

**Conceptual milestone:** You should be able to analyse, classify and transform individual characters correctly.

## 📖 Chapter 08 — String Comparison, Searching and Matching Fundamentals

**Objective:** Learn how strings are compared and how patterns are located inside text.

Topics:

1. Lexicographical ordering.
2. Character-by-character comparison.
3. String equality.
4. Prefix comparison.
5. Suffix comparison.
6. Substring comparison.
7. Searching for a character.
8. Searching for a substring.
9. First occurrence.
10. Last occurrence.
11. Counting pattern occurrences.
12. Naive pattern matching.
13. Overlapping occurrences.
14. Case-sensitive matching.
15. Case-insensitive matching considerations.
16. Searching with standard library functions.
17. Complexity analysis.

**Conceptual milestone:** You should understand how to determine whether a string contains a particular character sequence.

## 📖 Chapter 09 — Substrings, Subsequences and String Relationships

**Objective:** Understand different ways of selecting characters from a string.

Topics:

1. What is a substring?
2. What is a subsequence?
3. What is a prefix?
4. What is a suffix?
5. What is a subsequence of a string?
6. Difference between substring and subsequence.
7. Contiguous character sequences.
8. Non-contiguous character selection.
9. Generating substrings.
10. Counting possible substrings.
11. Substring extraction.
12. Substring comparison.
13. Subsequence verification.
14. Common prefix problems.
15. Common suffix problems.
16. String relationship problems.

**Conceptual milestone:** You should never confuse a substring with a subsequence again.

## 📖 Chapter 10 — String Manipulation and Transformation Problems

**Objective:** Develop practical text-processing skills.

Topics:

1. Reversing a complete string.
2. Reversing words in a sentence.
3. Reversing individual words.
4. Removing duplicate characters.
5. Removing unwanted characters.
6. Replacing characters.
7. Replacing substrings.
8. Removing extra spaces.
9. Normalising whitespace.
10. Changing letter case.
11. Rotating strings.
12. Rearranging characters.
13. Sorting characters.
14. Checking balanced character frequencies.
15. Removing adjacent duplicates.
16. Compressing strings.
17. Expanding encoded strings.
18. Basic text normalisation.

**Conceptual milestone:** You should be able to transform textual data according to precise problem requirements.

## 📖 Chapter 11 — Palindromes, Anagrams and Frequency-Based Problems

**Objective:** Learn important string problem-solving patterns.

Topics:

1. What is a palindrome?
2. Palindrome verification.
3. Case-insensitive palindrome checking.
4. Ignoring whitespace and punctuation.
5. Palindromic substrings.
6. Longest palindromic substring introduction.
7. What is an anagram?
8. Anagram verification.
9. Character frequency arrays.
10. Frequency-based comparison.
11. Sorting-based anagram checking.
12. Hash-map-based frequency counting.
13. First non-repeating character.
14. First repeating character.
15. Most frequent character.
16. Least frequent character.
17. Grouping anagrams.
18. Frequency-based string optimisation.

**Conceptual milestone:** You should recognise when a string problem can be reduced to character-frequency analysis.

## 📖 Chapter 12 — String Hashing and Rolling Hash Fundamentals

**Objective:** Understand how strings can be represented using hash values for efficient comparison.

Topics:

1. Introduction to hashing.
2. Why string hashing is useful.
3. Hash functions.
4. Character-to-number mapping.
5. Polynomial rolling hash.
6. Base selection.
7. Modular arithmetic.
8. Hash collisions.
9. Collision handling concepts.
10. Prefix hashes.
11. Substring hash calculation.
12. Rolling hash.
13. Rabin–Karp algorithm.
14. Multiple-hash considerations.
15. Hashing limitations.
16. Applications of string hashing.

**Conceptual milestone:** You should understand how a sequence of characters can be mapped to a numerical hash representation.

**Important distinction:** String hashing and hash-table data structures are related but different subjects; general hash tables and collision-resolution structures are developed in Module 13.

## 📖 Chapter 13 — Efficient Pattern Matching Algorithms

**Objective:** Learn algorithms that search for patterns more efficiently than naive matching.

Topics:

1. Pattern matching fundamentals.
2. Text and pattern representation.
3. Naive pattern matching.
4. Repeated comparison problem.
5. Prefix and suffix relationships.
6. Longest proper prefix that is also a suffix.
7. KMP algorithm.
8. LPS array construction.
9. KMP preprocessing.
10. KMP pattern searching.
11. KMP dry runs.
12. Z-function fundamentals.
13. Z-array construction.
14. Z-algorithm pattern matching.
15. Rabin–Karp comparison.
16. Pattern matching complexity.
17. Choosing a pattern-matching algorithm.

**Conceptual milestone:** You should understand how efficient pattern matching avoids unnecessary character comparisons.

## 📖 Chapter 14 — Advanced String Algorithms and Techniques

**Objective:** Explore more demanding string-processing algorithms.

Topics:

1. Trie introduction.
2. Prefix trees.
3. Trie insertion.
4. Trie searching.
5. Trie deletion.
6. Prefix-based searching.
7. Longest common prefix.
8. Longest common substring.
9. Longest common subsequence.
10. Edit distance introduction.
11. Levenshtein distance.
12. String rotation problems.
13. Minimum-window substring introduction.
14. Manacher's algorithm introduction.
15. Suffix-array fundamentals.
16. Suffix-array applications.
17. Advanced string optimisation.

**Conceptual milestone:** You should understand the role of specialised algorithms and structures in complex text-processing problems.

**Scope note:** Full trie engineering belongs to Module 22, and dynamic-programming-heavy string problems receive deeper treatment in Module 27.

## 📖 Chapter 15 — String Parsing, Tokenisation and Text Processing

**Objective:** Understand how software systems interpret textual input.

Topics:

1. What is parsing?
2. What is tokenisation?
3. Tokens and delimiters.
4. Splitting strings.
5. Joining strings.
6. Processing comma-separated data.
7. Processing structured text.
8. Basic lexical analysis.
9. Identifiers and keywords.
10. Number extraction.
11. Expression tokenisation.
12. Introduction to regular expressions.
13. Pattern-based text validation.
14. URL processing.
15. File-path processing.
16. Log-file analysis.
17. Text cleaning.
18. Input validation.

**Conceptual milestone:** You should understand how raw text can be transformed into structured information.

## 📖 Chapter 16 — String Memory Management and Performance Engineering

**Objective:** Understand the internal performance characteristics of string operations.

Topics:

1. String memory representation.
2. String length and capacity.
3. Dynamic storage.
4. Memory allocation.
5. String reallocation.
6. Character access complexity.
7. Concatenation complexity.
8. Repeated concatenation.
9. String copying costs.
10. String movement.
11. Small String Optimisation (SSO).
12. String views.
13. Introduction to `std::string_view`.
14. Ownership and lifetime.
15. Dangling string views.
16. Cache locality.
17. Buffer management.
18. Performance benchmarking.
19. Avoiding unnecessary allocations.
20. Choosing appropriate string operations.

**Conceptual milestone:** You should be able to reason about the memory and performance consequences of string manipulation.

## 📖 Chapter 17 — Strings in Systems Engineering and Real Applications

**Objective:** Connect string algorithms to practical software engineering.

Topics:

1. Strings in operating systems.
2. Strings in command-line interfaces.
3. Strings in compilers.
4. Lexical analysis.
5. Parsing programming languages.
6. Strings in Android development.
7. Strings in application interfaces.
8. File and directory paths.
9. Networking protocols.
10. HTTP headers.
11. URL processing.
12. JSON processing.
13. XML processing.
14. Log processing.
15. Search engines.
16. Text editors.
17. Authentication and input validation.
18. Unicode and internationalisation.
19. Text-processing security.
20. Real-world engineering trade-offs.

**Conceptual milestone:** You should recognise strings as essential components of real software systems.

## 📖 Chapter 18 — String Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent understanding and practical implementation ability.

Activities:

1. String fundamentals revision.
2. Character representation exercises.
3. C-style string implementation.
4. Modern C++ string implementation.
5. String manipulation exercises.
6. Substring and subsequence problems.
7. Palindrome and anagram problems.
8. Pattern matching implementations.
9. Hashing exercises.
10. Parsing exercises.
11. Complexity analysis.
12. Memory-safety exercises.
13. AKTU-style questions.
14. GATE-style questions.
15. Coding interview problems.
16. Debugging exercises.
17. Performance comparison.
18. Engineering project.

**Conceptual milestone:** You should be able to design, implement, test and optimise string-processing solutions independently.

---

# 🧩 4. Fundamental Concepts You Must Understand

Before solving advanced string problems, build a strong understanding of the underlying concepts.

## 4.1 What Is a Character?

A character is a unit of textual information.

Examples:

```text
A
b
7
@
#
?
```

In C++, an individual character can be represented using the `char` type.

```cpp
char letter = 'A';
char digit = '7';
char symbol = '@';
```

Notice the single quotation marks.

A character literal uses single quotation marks, whereas a string literal uses double quotation marks.

```cpp
char letter = 'A';

string word = "A";
```

These are not the same thing.

The first represents a character.

The second represents a string containing one character.

## 4.2 What Is a String?

A string is a sequence of characters.

For example:

```cpp
string name = "AMAN";
```

Conceptual representation:

```text
Index:       0    1    2    3
           +----+----+----+----+
Character: | A  | M  | A  | N  |
           +----+----+----+----+
```

Access individual characters:

```cpp
cout << name[0]; // A
cout << name[1]; // M
cout << name[3]; // N
```

Change a character:

```cpp
name[0] = 'R';

cout << name;
```

Output:

```text
RAMAN
```

This demonstrates that `std::string` supports modification of its individual characters.

## 4.3 What Is String Length?

String length represents the number of characters in a string as measured by the string's `size()` operation.

```cpp
string name = "AMAN";

cout << name.length();
```

Output:

```text
4
```

The following operations return the same result:

```cpp
name.length();
name.size();
```

However, be careful when working with Unicode.

The number of bytes in a UTF-8 string may differ from the number of user-perceived characters.

For example, some visible characters require multiple bytes.

Therefore:

**Bytes, code points and user-perceived characters are not interchangeable concepts.**

## 4.4 What Is an Empty String?

An empty string contains no characters.

```cpp
string text = "";
```

Its length is:

\[
Length(text)=0
\]

An empty string is not the same as a string containing a space.

```cpp
string first = "";
string second = " ";
```

Their lengths are:

```text
first  → 0
second → 1
```

This distinction matters in input validation and string-processing problems.

---

# 💾 5. Character Representation and Memory

Computers do not directly store letters as visual shapes.

They store numerical representations using bits.

For example, in ASCII:

```text
Character: A
Decimal:   65
Binary:    01000001
```

Similarly:

```text
Character: a
Decimal:   97
Binary:    01100001
```

The ASCII values are different.

This allows computers to distinguish uppercase and lowercase letters.

## 5.1 ASCII

ASCII stands for American Standard Code for Information Interchange.

It defines numerical codes for a basic set of characters.

Some useful values:

| Character | Decimal ASCII |
|---|---:|
| A | 65 |
| B | 66 |
| Z | 90 |
| a | 97 |
| b | 98 |
| z | 122 |
| 0 | 48 |
| 9 | 57 |
| Space | 32 |

You can inspect character codes in C++:

```cpp
#include <iostream>
using namespace std;

int main() {
    char ch = 'A';

    cout << static_cast<int>(ch);

    return 0;
}
```

Output:

```text
65
```

## 5.2 Unicode

ASCII is insufficient for representing the writing systems and symbols used throughout the world.

Consider:

```text
A
अ
中
é
🙂
```

Unicode provides a universal character-repertoire model for representing text from different languages and symbol systems.

A Unicode code point identifies a character in that repertoire.

UTF-8, UTF-16 and UTF-32 are encoding forms used to represent Unicode code points.

Important distinctions:

- UTF-8 uses one to four bytes per code point.
- UTF-16 uses one or two 16-bit code units per code point.
- UTF-32 uses one 32-bit code unit per code point.
- A code point does not necessarily correspond to one user-perceived character.

This matters when developing internationalised software.

---

# 🔤 6. C-Style Strings and Modern C++ Strings

C++ offers more than one way to represent textual data.

Understanding the differences is essential.

## 6.1 C-Style Strings

A C-style string is traditionally represented using a character array terminated by a null character.

Example:

```cpp
char name[] = "AMAN";
```

Conceptually, its storage contains:

```text
+----+----+----+----+------+
| A  | M  | A  | N  | '\0' |
+----+----+----+----+------+
```

The null terminator marks the end of the string.

It is important to distinguish:

- Four visible characters.
- Five array elements, including the terminator.

The string length is four, but the array storage includes five character positions.

## 6.2 Modern C++ Strings

Modern C++ provides `std::string`.

```cpp
#include <iostream>
#include <string>
using namespace std;

int main() {
    string name = "AMAN";

    cout << name;

    return 0;
}
```

Unlike a raw C-style string, `std::string` manages its storage and length automatically.

It also supports convenient operations such as:

```cpp
name.length();
name.size();
name.append(" Singh");
name.push_back('!');
name.pop_back();
name.clear();
```

## 6.3 Comparison

| Feature | C-Style String | `std::string` |
|---|---|---|
| Representation | Character array | String class |
| Termination | Null terminator | Maintains its own size |
| Resizing | Manual management | Dynamic management |
| Concatenation | Library functions or manual work | `+` and `+=` |
| Memory management | Programmer-managed array | Managed by the class |
| Safety | Easy to misuse | Generally safer |
| Flexibility | More manual control | More convenient operations |

Neither should be treated as universally superior.

C-style strings remain important for interoperability with C APIs and low-level programming.

`std::string` is generally the preferred choice for ordinary modern C++ text handling.

---

# ⚙️ 7. Fundamental String Operations

You must understand what happens when a string is modified.

## 7.1 Traversal

Traversal means visiting each character.

```cpp
#include <iostream>
#include <string>
using namespace std;

int main() {
    string text = "HELLO";

    for (int i = 0; i < static_cast<int>(text.size()); i++) {
        cout << text[i] << " ";
    }

    return 0;
}
```

Output:

```text
H E L L O
```

Time complexity:

\[
O(n)
\]

Every character is visited once.

## 7.2 Concatenation

Concatenation means joining strings.

```cpp
string first = "Hello";
string second = "World";

string result = first + " " + second;
```

Result:

```text
Hello World
```

## 7.3 Reversal

Reversal changes the order of characters.

Original:

```text
COMPUTER
```

Reversed:

```text
RETUPMOC
```

A two-pointer approach can reverse a mutable string in place.

```cpp
#include <iostream>
#include <string>
#include <algorithm>
using namespace std;

int main() {
    string text = "COMPUTER";

    reverse(text.begin(), text.end());

    cout << text;

    return 0;
}
```

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(1)
\]

Ignoring implementation-specific internal details, the algorithm reverses the existing string without requiring a second string of equal size.

## 7.4 Character Frequency

Suppose:

```text
BANANA
```

Character frequencies:

```text
B → 1
A → 3
N → 2
```

For a restricted lowercase English alphabet, a frequency array is useful.

```cpp
#include <iostream>
#include <string>
using namespace std;

int main() {
    string text = "banana";

    int freq[26] = {0};

    for (char ch : text) {
        if (ch >= 'a' && ch <= 'z') {
            freq[ch - 'a']++;
        }
    }

    for (int i = 0; i < 26; i++) {
        if (freq[i] > 0) {
            cout << static_cast<char>('a' + i)
                 << " : " << freq[i] << '\n';
        }
    }

    return 0;
}
```

This implementation assumes the input consists of lowercase English letters for the frequency calculation.

Time complexity:

\[
O(n+26)=O(n)
\]

The fixed-size frequency array uses constant auxiliary space.

---

# 🔍 8. Substrings, Subsequences, Prefixes and Suffixes

These four concepts are extremely important.

And yes, they look similar enough to confuse everyone initially. 😭

Let's make them crystal clear.

Consider:

```text
STRING = ABCDE
```

## 8.1 Substring

A substring is a contiguous sequence of characters.

Examples:

```text
ABC
BCD
CDE
AB
DE
```

All these characters occupy consecutive positions in the original string.

`ACE` is not a substring because the selected characters are not contiguous.

## 8.2 Subsequence

A subsequence is formed by deleting zero or more characters without changing the relative order of the remaining characters.

Examples:

```text
ACE
BDE
ACD
ABCDE
```

Notice that `ACE` is a subsequence even though it is not a substring.

## 8.3 Prefix

A prefix begins at the first character.

Examples:

```text
A
AB
ABC
ABCD
ABCDE
```

## 8.4 Suffix

A suffix ends at the final character.

Examples:

```text
E
DE
CDE
BCDE
ABCDE
```

## 8.5 Comparison

| Concept | Contiguous? | Must Preserve Order? | Example |
|---|---|---|---|
| Substring | Yes | Yes | BCD |
| Subsequence | Not necessarily | Yes | ACE |
| Prefix | Yes | Yes | ABC |
| Suffix | Yes | Yes | CDE |

For a string of length \(n\), the number of non-empty substrings is:

\[
\frac{n(n+1)}{2}
\]

Including the empty substring:

\[
\frac{n(n+1)}{2}+1
\]

This is an important mathematical relationship for string problems.

---

# 🧠 9. Important String Problem-Solving Patterns

Do not approach every string problem as a completely new problem.

Learn to recognise repeated structures.

## Pattern 1 — Two Pointers

Useful for:

- Palindrome checking.
- Reversing strings.
- Comparing characters from opposite ends.
- Removing selected characters in place.

## Pattern 2 — Frequency Counting

Useful for:

- Anagram checking.
- Finding repeating characters.
- Finding non-repeating characters.
- Character-frequency comparison.

## Pattern 3 — Sliding Window

Useful for:

- Longest substring without repeating characters.
- Minimum-window substring.
- Fixed-size substring calculations.
- Frequency-constrained substring problems.

## Pattern 4 — Hashing

Useful for:

- Fast substring comparison.
- Repeated substring detection.
- Pattern matching.
- Grouping strings.

## Pattern 5 — Prefix and Suffix Reasoning

Useful for:

- Longest common prefix.
- KMP.
- String borders.
- Prefix-based matching.

## Pattern 6 — Dynamic Programming

Useful for:

- Longest common subsequence.
- Edit distance.
- Palindromic subsequence problems.
- String alignment.

**Important:** Two pointers and sliding windows receive dedicated, deeper treatment in Modules 08 and 09.

Dynamic programming receives dedicated treatment in Module 27.

---

# 📐 10. Complexity Analysis

String algorithms must be analysed carefully.

Let:

\[
n = \text{length of the string}
\]

A preliminary complexity reference:

| Operation | Typical Complexity |
|---|---:|
| Access character by index | O(1) |
| Traverse string | O(n) |
| Search for a character | O(n) |
| Compare two strings | O(min(n, m)) in the common-prefix case |
| Reverse a string | O(n) |
| Copy a string | O(n) |
| Count character frequencies | O(n) |
| Naive pattern matching | O(nm) worst case |
| KMP pattern matching | O(n + m) |
| Build a simple frequency array | O(n + k) |

Where:

- \(n\) = text length.
- \(m\) = pattern length.
- \(k\) = size of the character alphabet.

Always state your assumptions.

For example, an algorithm that uses a frequency array of size 26 assumes a restricted lowercase English alphabet.

It is not automatically a correct solution for arbitrary Unicode text.

---

# 💻 11. C++20 Programming Standards

C++20 is the primary language for this module.

## Essential Headers

```cpp
#include <iostream>
#include <string>
#include <algorithm>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <array>
#include <cctype>
```

Use only the headers required by your implementation.

## Required Skills

You should develop proficiency with:

- `std::string`
- `std::string_view`
- Character arrays.
- Pointers.
- References.
- Iterators.
- Functions.
- Standard algorithms.
- Containers.
- Hash maps.
- Hash sets.
- Input and output streams.

## Implementation Requirements

Every significant coding problem should contain:

1. Problem statement.
2. Input and output.
3. Constraints.
4. Brute-force intuition.
5. Brute-force algorithm.
6. Brute-force C++ implementation.
7. Complexity analysis.
8. Bottleneck identification.
9. Optimised algorithm.
10. Optimised C++ implementation.
11. Detailed dry run.
12. Correctness explanation.
13. Edge cases.
14. Common mistakes.
15. Related variations.
16. Independent challenge.

## Unicode Safety Rule

Do not assume that `std::string` automatically treats each visible Unicode character as one indexed element.

`std::string` stores a sequence of `char` code units, commonly used for UTF-8 data.

A single Unicode code point may occupy multiple bytes.

Some user-perceived characters may contain multiple Unicode code points.

Advanced Unicode-aware processing requires additional decoding and text-segmentation logic.

---

# 🐍 12. Python Reference Implementations

Python may be used to compare string-processing approaches.

Example:

```python
text = "HELLO"

print(len(text))
print(text[0])
print(text[::-1])
```

Output:

```text
5
H
OLLEH
```

Remember that Python strings are immutable.

This means individual characters cannot be modified directly.

For example:

```python
text = "HELLO"

# text[0] = "Y"  # Invalid
```

You must construct a new string instead.

Python and C++ also have different string representation and indexing characteristics.

Use Python as a reference language, but keep C++20 as your primary implementation language.

---

# 🎓 13. Four Integrated Learning Perspectives

## 13.1 AKTU Examination Preparation

Prepare the following:

- Define strings.
- Explain string representation.
- Explain character arrays.
- Explain null termination.
- Differentiate C-style strings and C++ strings.
- Explain string operations.
- Write string-manipulation algorithms.
- Explain pattern matching.
- Analyse string algorithm complexity.
- Solve character-array programming questions.

Your preparation should include theory, diagrams, algorithms, numerical complexity analysis and programming.

## 13.2 GATE Preparation

Develop strong analytical ability through:

- Character-array memory representation.
- Pointer and string relationships.
- Output-tracing questions.
- String indexing.
- Pattern matching.
- Algorithm complexity.
- Prefix and suffix reasoning.
- Recurrence and algorithm analysis where applicable.
- MCQ, MSQ and NAT questions.

## 13.3 Industry and LeetCode Preparation

Develop practical skills through:

- String manipulation.
- Palindrome problems.
- Anagram problems.
- Substring searching.
- Sliding windows.
- Frequency maps.
- String hashing.
- Pattern matching.
- Parsing.
- Advanced string algorithms.

Difficulty progression:

```text
Easy:
Understand characters and basic operations.

Medium:
Combine multiple string-processing techniques.

Hard:
Develop efficient solutions using mathematical
reasoning and specialised algorithms.
```

## 13.4 Systems Engineering and Android Connections

Strings are fundamental to systems engineering.

Explore their applications in:

- Compiler lexical analysis.
- Programming-language parsing.
- Operating-system command processing.
- Android application interfaces.
- File paths.
- Networking protocols.
- HTTP processing.
- Configuration files.
- Log analysis.
- Text editors.
- Authentication and input validation.

A compiler, for example, must process source code as textual data.

It identifies keywords, operators, identifiers and literals.

This is a practical application of character classification, tokenisation and parsing.

---

# 🧪 14. Five Assessment Levels

The module uses five independent assessment categories.

## A1 — Concept Test

Evaluate:

- String fundamentals.
- Character representation.
- Encoding concepts.
- String types.
- Substrings and subsequences.

## A2 — Mathematical Test

Evaluate:

- Character-code reasoning.
- String-length calculations.
- Substring counting.
- Complexity analysis.
- Pattern-matching comparisons.

## A3 — Implementation Test

Evaluate:

- Character arrays.
- C-style strings.
- `std::string`.
- String traversal.
- String manipulation.
- Searching and comparison.
- Frequency calculations.

## A4 — Problem-Solving Test

Evaluate:

- Brute-force approaches.
- Pattern recognition.
- Optimisation.
- Substring problems.
- Palindrome problems.
- Anagram problems.
- Pattern matching.

## A5 — Engineering Challenge

Evaluate:

- Practical text processing.
- Parsing.
- Memory safety.
- Performance.
- Testing.
- Implementation quality.

---

# 📊 15. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied the concept |
| L1 | Concepts Understood | Can explain the concept |
| L2 | Implementation Completed | Can implement standard operations |
| L3 | Standard Problems Solved | Can solve familiar problems independently |
| L4 | Unfamiliar Problems Solved | Can develop solutions without depending on memorised patterns |
| L5 | Advanced Mastery Demonstrated | Can design, optimise, test and explain complex string systems |

Documentation completion and learner mastery must be tracked separately.

---

# 🧩 16. Problem Bank and Practice Requirements

Target approximately 90 curated exercises.

| Category | Target |
|---|---:|
| Conceptual questions | 15 |
| Easy programming problems | 15 |
| Medium programming problems | 20 |
| Hard programming problems | 10 |
| GATE-style questions | 10 |
| AKTU-style questions | 15 |
| Independent thinking challenges | 5 |
| **Total** | **90** |

The objective is meaningful coverage, not simply collecting a large number of problems.

Avoid duplicate problems with only superficial changes.

Every significant programming problem should include brute-force reasoning, an optimised solution, dry runs, complexity analysis and independent practice.

---

# 🏗️ 17. Engineering Challenge — Build a Text Processing Engine

**Project Name:** Mini Text Processing and Search Engine

### Objective

Build a C++ application capable of analysing, transforming and searching textual data.

### Required Features

1. Accept a text document.
2. Display total character count.
3. Display word count.
4. Count vowels and consonants under a clearly stated character policy.
5. Count digits and special characters.
6. Calculate character frequencies.
7. Convert text to uppercase and lowercase where supported.
8. Reverse text.
9. Search for a word or pattern.
10. Count pattern occurrences.
11. Check whether a word is a palindrome.
12. Compare two strings.
13. Identify the most frequent character.
14. Remove unwanted whitespace.
15. Generate basic text statistics.

### Advanced Features

1. Implement naive pattern matching.
2. Implement KMP.
3. Implement Rabin–Karp.
4. Add case-insensitive ASCII search.
5. Implement basic text tokenisation.
6. Read and process text files.
7. Compare algorithm performance.
8. Handle input errors.
9. Add a Unicode-aware processing extension using a suitable decoding library.

### Engineering Questions

After implementation, answer:

- Why do C-style strings require null termination?
- Why does `std::string` maintain its own size?
- Why can a visible Unicode character occupy multiple bytes?
- Why can repeated string concatenation be expensive?
- What is the difference between a substring and a subsequence?
- Why is naive pattern matching inefficient in some cases?
- How does KMP avoid unnecessary comparisons?
- When is string hashing useful?
- Why can a `std::string_view` become invalid?
- How would you safely process untrusted textual input?

The project should demonstrate your understanding of string representation, algorithms, memory and practical software engineering.

---

# 📁 18. Suggested Repository Organisation

Keep the module organised and easy to navigate.

```text
07-strings-and-string-processing/
│
├── README.md
│
├── concepts/
│   ├── string-fundamentals.md
│   ├── character-representation-and-encoding.md
│   ├── c-style-strings.md
│   ├── cpp-strings.md
│   ├── string-operations.md
│   ├── substrings-and-subsequences.md
│   ├── string-patterns.md
│   ├── string-hashing.md
│   ├── pattern-matching.md
│   └── string-memory-and-performance.md
│
├── implementations/
│   ├── README.md
│   └── cpp/
│
├── practice/
│   ├── README.md
│   └── problem-solutions/
│
├── assessments/
│   ├── README.md
│   ├── A1-concept-test/
│   ├── A2-mathematical-test/
│   ├── A3-implementation-test/
│   ├── A4-problem-solving-test/
│   └── A5-engineering-challenge/
│
└── engineering-challenge/
    └── README.md
```

This is a suggested organisation, not a requirement to create every file immediately.

Add documentation as concepts are actually taught.

---

# 🧠 19. Independent Learning Rules

Follow these rules throughout the module.

1. Understand character representation before advanced string algorithms.
2. Never confuse bytes with characters.
3. Understand C-style strings before treating them as ordinary character arrays.
4. Learn the internal logic of `std::string` operations.
5. Always distinguish substrings from subsequences.
6. Develop brute-force solutions first.
7. Identify repeated comparisons and calculations.
8. Learn to use frequency arrays and hash maps appropriately.
9. Understand the mathematical logic behind KMP and rolling hash.
10. Analyse time and auxiliary-space complexity.
11. Test empty strings and single-character strings.
12. Test repeated characters.
13. Test uppercase and lowercase input.
14. Consider Unicode where the problem requires it.
15. Avoid unsafe buffer manipulation.
16. Write implementations independently.
17. Explain algorithms in your own words.
18. Never claim mastery merely because you completed a tutorial.

---

# 🏁 20. Module Completion Criteria

You can consider this module complete when you can demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain characters and strings.
- [ ] Explain character encoding.
- [ ] Understand ASCII and Unicode.
- [ ] Understand UTF-8 fundamentals.
- [ ] Explain C-style string representation.
- [ ] Explain null termination.
- [ ] Explain `std::string`.
- [ ] Distinguish substrings and subsequences.
- [ ] Explain prefixes and suffixes.

## Programming Ability

- [ ] Declare and initialise strings.
- [ ] Read complete sentences.
- [ ] Traverse strings.
- [ ] Compare strings.
- [ ] Concatenate strings.
- [ ] Reverse strings.
- [ ] Calculate character frequencies.
- [ ] Implement character transformations.
- [ ] Work with C-style strings.
- [ ] Use modern C++ string facilities.

## Algorithmic Understanding

- [ ] Solve palindrome problems.
- [ ] Solve anagram problems.
- [ ] Solve substring problems.
- [ ] Understand naive pattern matching.
- [ ] Implement KMP.
- [ ] Understand rolling hash.
- [ ] Apply string-processing patterns.
- [ ] Analyse algorithm complexity.

## Engineering Ability

- [ ] Understand string memory management.
- [ ] Understand buffer safety.
- [ ] Understand string views and object lifetimes.
- [ ] Process textual input.
- [ ] Implement a practical text-processing application.
- [ ] Complete A1–A5 assessments.

---

# 🚀 21. Final Mission

Strings may look like ordinary text, but underneath them are character encodings, memory layouts, algorithms and mathematical structures.

A beginner writes:

```cpp
string name = "Aman";
```

A programmer knows how to manipulate it.

A computer scientist understands character representation, encoding, indexing and algorithmic complexity.

A systems engineer understands memory ownership, text processing, performance, encoding boundaries and safe interaction with software systems.

**Your mission is to become the systems engineer who understands all three levels.** 🧠

Do not rush through this module just because printing a string looks easy.

Understand what happens inside the computer, experiment with different implementations, make mistakes, debug them and build your own solutions.

The goal is not to memorise string algorithms.

The goal is to develop the ability to solve text-processing problems that you have never encountered before.

**Understand the characters. Understand the memory. Master the algorithms. Build the engineer.** 🚀
