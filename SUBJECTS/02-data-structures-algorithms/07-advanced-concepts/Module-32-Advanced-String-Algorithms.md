# Module 32 — Advanced String Algorithms 🔤

> **From character comparison to intelligent string-processing engines.**

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Track | A — Advanced Algorithmic Concepts |
| Module | 32 |
| Difficulty | Advanced |
| Priority | High 🔴 |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Strings, Arrays, Hashing, Sorting, Binary Search and Basic DSA |
| Main Focus | Pattern Matching, Suffix Structures and Advanced String Processing |

---

# 0. Welcome to the World of Advanced Strings! 🧠

Imagine you open a search engine and type:

```text
data structures
```

Within milliseconds, the search engine identifies documents containing those words. 🔍

Now imagine a DNA research system searching for a particular genetic sequence inside millions of characters. 🧬

Or imagine a text editor highlighting every occurrence of a word while you type. ✍️

Or a plagiarism detection system comparing documents to identify matching passages. 📄

All these systems work with one fundamental type of information:

**Strings.** 🔤

A string is simply a sequence of characters, but processing strings efficiently can become surprisingly complicated when the input becomes enormous. 😭

Consider this text:

```text
ABABABCABABABC
```

Suppose we want to find:

```text
ABABC
```

A straightforward algorithm compares characters one by one. 🔍

But what happens when the text contains millions of characters and we need to search thousands of different patterns? 🤔

Repeatedly checking every character becomes inefficient. ⚠️

This is where advanced string algorithms become important. 🚀

They use mathematical observations, preprocessing, clever data structures and specialised matching techniques to avoid unnecessary work. 🧠

## 0.1 What Will You Master? 🎯

By completing this module, you should be able to:

1. Understand the internal representation and properties of strings. 🔤
2. Analyse the complexity of string-processing algorithms. 📊
3. Understand and implement the KMP algorithm. 🔍
4. Understand and implement the Z Algorithm. ⚡
5. Understand Rabin-Karp and rolling hash. 🎲
6. Understand string-hashing collisions and verification. 🔐
7. Understand Manacher's Algorithm for palindrome detection. 🪞
8. Construct suffix arrays. 📚
9. Construct LCP arrays using Kasai's Algorithm. 🧮
10. Understand suffix trees and their applications. 🌳
11. Understand the Aho-Corasick algorithm for multiple-pattern matching. 🔎
12. Design an advanced string-search engine. 💻
13. Compare algorithms based on their complexity and practical trade-offs. 📈
14. Connect string algorithms with search engines, compilers, bioinformatics and systems engineering. 🐧

---

# 1. Understanding Strings from Zero 🔤

Before studying advanced algorithms, let's understand what a string actually is. 🧠

## 1.1 What Is a String?

A string is a sequence of characters arranged in a particular order. 📚

For example:

```text
"HELLO"
```

contains five characters:

```text
H   E   L   L   O
```

We can represent it mathematically as:

\[
S=s_0s_1s_2\ldots s_{n-1}
\]

Where:

- \(S\) represents the complete string. 📌
- \(s_i\) represents the character at position \(i\). 📍
- \(n\) represents the string length. 🔢

For:

```text
S = "HELLO"
```

We have:

| Index | Character |
|---:|---|
| 0 | H |
| 1 | E |
| 2 | L |
| 3 | L |
| 4 | O |

Therefore:

\[
|S|=5
\]

Here, \(|S|\) means the length of string \(S\). 🧮

## 1.2 Why Does Indexing Start at Zero?

In C++, arrays and strings use zero-based indexing. 💻

That means the first character is at index 0. 📍

```cpp
#include <iostream>
#include <string>

int main() {
    std::string text = "HELLO";

    std::cout << text[0] << '\n';
    std::cout << text[1] << '\n';
    std::cout << text[4] << '\n';

    return 0;
}
```

Output:

```text
H
E
O
```

The final valid index is:

\[
n-1
\]

For a string of length 5:

\[
5-1=4
\]

## 1.3 Important String Terminology

| Term | Meaning | Example |
|---|---|---|
| Character | One individual symbol | A |
| String | Sequence of characters | ABCD |
| Prefix | Beginning portion of a string | ABC |
| Suffix | Ending portion of a string | BCD |
| Substring | Contiguous portion | BC |
| Subsequence | Characters selected in original order, not necessarily contiguous | ACD |
| Pattern | String we want to find | ABC |
| Text | String in which we search | XABCY |

### Important Difference: Substring vs Subsequence ⚠️

Consider:

```text
STRING = ABCDE
```

Substring:

```text
BCD
```

It is contiguous. 📌

Subsequence:

```text
ACE
```

Its characters appear in the original order, but they are not contiguous. 🧠

This distinction matters in advanced string problems, especially when working with suffix structures and dynamic programming. ⚡

---

# 2. The String Problem Universe 🌍

String algorithms solve several different categories of problems. 🧠

```text
                  STRING ALGORITHMS
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   MATCHING          STRUCTURES        PALINDROMES
       |                 |                 |
       v                 v                 v
      KMP            Suffix Array       Manacher
   Z Algorithm       Suffix Tree
   Rabin-Karp
   Aho-Corasick
```

Let's understand the main problems. 🔍

## 2.1 Single Pattern Matching

Find one pattern inside a text. 🔎

Example:

```text
TEXT    = "ABABABCAB"
PATTERN = "ABC"
```

The pattern begins at index 4. 📍

Expected result:

```text
Match found at index 4
```

## 2.2 Multiple Pattern Matching

Find multiple patterns inside the same text. 🔍

Example:

```text
TEXT = "AHISHERS"
```

Patterns:

```text
HE
SHE
HIS
HERS
```

Aho-Corasick can find all these patterns efficiently after preprocessing the pattern collection. 🚀

## 2.3 Palindrome Detection

A palindrome reads the same forwards and backwards. 🪞

Examples:

```text
MADAM
LEVEL
ABBA
RACECAR
```

Manacher's Algorithm finds longest palindromic substrings in linear time. ⚡

## 2.4 Suffix-Based Searching

A suffix is a substring extending from some position to the end of the original string. 📚

For:

```text
BANANA
```

The suffixes are:

```text
BANANA
ANANA
NANA
ANA
NA
A
```

Suffix arrays and suffix trees organise these suffixes to support efficient string queries. 🌳

---

# 3. Mathematical Foundations of String Algorithms 🧮

Advanced string algorithms use a few important mathematical ideas. 📐

## 3.1 String Length

For:

```text
S = "COMPUTER"
```

We have:

\[
|S|=8
\]

## 3.2 Prefixes

For:

```text
S = ABCD
```

Its non-empty prefixes are:

```text
A
AB
ABC
ABCD
```

Including the empty prefix:

```text
ε
A
AB
ABC
ABCD
```

Here, \(\varepsilon\) represents the empty string. 📌

## 3.3 Suffixes

For:

```text
S = ABCD
```

Its non-empty suffixes are:

```text
D
CD
BCD
ABCD
```

## 3.4 Lexicographical Ordering

Lexicographical ordering means dictionary-style ordering. 📖

Consider:

```text
APPLE
APPLICATION
BANANA
```

Their lexicographical order is:

```text
APPLE
APPLICATION
BANANA
```

Characters are compared from left to right until a difference is found or one string ends. 🔍

A shorter string comes first when it is a complete prefix of a longer string. 📌

For example:

```text
APP < APPLE
```

This ordering is essential when constructing suffix arrays. 🧠

## 3.5 Time Complexity Notation

Let:

- \(n\) = text length. 📏
- \(m\) = pattern length. 📏
- \(k\) = number of patterns. 🔢
- \(L\) = total length of all patterns. 📚

Common complexities:

| Complexity | Interpretation |
|---|---|
| O(1) | Constant |
| O(log n) | Logarithmic |
| O(n) | Linear |
| O(n log n) | Linearithmic |
| O(n²) | Quadratic |

For string algorithms, always distinguish preprocessing cost from query cost. ⚠️

An algorithm may spend time building a structure once and then answer many queries efficiently. 🚀

---

# 4. Naive String Matching — Our Starting Point 🔍

Before learning clever algorithms, let's understand the straightforward approach. 🧠

Suppose:

```text
TEXT    = "ABABABC"
PATTERN = "ABC"
```

We try matching the pattern at every possible starting position. 🔎

## 4.1 Visualisation

```text
TEXT:     A B A B A B C
PATTERN:  A B C
          ─────

          A B A B A B C
            A B C
            ─────

          A B A B A B C
              A B C
              ─────

          A B A B A B C
                A B C
                ─────

          A B A B A B C
                  A B C
                  ─────
                  MATCH!
```

The pattern matches at index 4. 🎯

## 4.2 Algorithm

1. Start from the first text position. 📍
2. Compare the pattern with the text. 🔍
3. If every character matches, report the position. 🎯
4. Otherwise, shift the pattern one position to the right. ➡️
5. Repeat until no valid starting positions remain. 🔄

## 4.3 C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> naiveSearch(
    const std::string& text,
    const std::string& pattern
) {
    std::vector<int> result;

    int n = static_cast<int>(text.size());
    int m = static_cast<int>(pattern.size());

    if (m == 0) {
        for (int i = 0; i <= n; ++i) {
            result.push_back(i);
        }
        return result;
    }

    if (m > n) {
        return result;
    }

    for (int i = 0; i <= n - m; ++i) {
        int j = 0;

        while (j < m && text[i + j] == pattern[j]) {
            ++j;
        }

        if (j == m) {
            result.push_back(i);
        }
    }

    return result;
}

int main() {
    std::string text = "ABABABC";
    std::string pattern = "ABC";

    auto positions = naiveSearch(text, pattern);

    for (int position : positions) {
        std::cout << position << " ";
    }

    return 0;
}
```

Output:

```text
4
```

## 4.4 Complexity Analysis

There are at most:

\[
n-m+1
\]

possible starting positions. 📊

At each position, we may compare up to \(m\) characters. 🔍

Therefore:

\[
T(n,m)=O((n-m+1)m)
\]

A simpler upper bound is:

\[
\boxed{O(nm)}
\]

Auxiliary space excluding the output:

\[
\boxed{O(1)}
\]

## 4.5 The Problem

Imagine the following text:

```text
AAAAAAAAAAAAAAAAAB
```

And pattern:

```text
AAAAAB
```

The algorithm repeatedly compares several matching characters before discovering a mismatch. 😭

It does not remember useful information from previous comparisons. ⚠️

Advanced algorithms solve this problem by reusing information. 🧠

---

# 5. KMP — Knuth-Morris-Pratt Algorithm 🔍

KMP is one of the most important string-matching algorithms. 🚀

Its main idea is simple:

**When a mismatch happens, do not throw away all the matching information you already discovered.** 🧠

Instead, use the pattern's internal structure to determine where matching should continue. ⚡

## 5.1 Why Is KMP Needed?

Consider:

```text
TEXT    = "ABABABABC"
PATTERN = "ABABC"
```

Suppose we have matched:

```text
ABAB
```

But the next characters do not match. 😵

A naive algorithm may restart from the next text position. 🔄

KMP asks:

**Does the matched part contain a suffix that is also a prefix of the pattern?** 🤔

If yes, we can reuse that information. 💡

## 5.2 Understanding Prefix and Suffix

Consider:

```text
PATTERN = ABAB
```

Prefixes:

```text
A
AB
ABA
ABAB
```

Suffixes:

```text
B
AB
BAB
ABAB
```

Common proper prefix and suffix:

```text
AB
```

Therefore, the longest proper prefix that is also a suffix has length 2. 🎯

This length is stored in the LPS array. 📊

## 5.3 What Is LPS?

LPS means:

**Longest Proper Prefix which is also a Suffix.** 🧠

A proper prefix cannot be the complete string itself. 📌

For each position \(i\), the LPS array stores the length of the longest proper prefix of the substring:

\[
P[0\ldots i]
\]

that is also its suffix. 📚

## 5.4 LPS Example

Pattern:

```text
A B A B C
```

Let's calculate LPS values. 🔍

| Index | Prefix | Longest Proper Prefix = Suffix | LPS |
|---:|---|---|---:|
| 0 | A | None | 0 |
| 1 | AB | None | 0 |
| 2 | ABA | A | 1 |
| 3 | ABAB | AB | 2 |
| 4 | ABABC | None | 0 |

Therefore:

```text
Pattern: A B A B C
Index:   0 1 2 3 4
LPS:     0 0 1 2 0
```

## 5.5 How KMP Uses LPS

Suppose the pattern is:

```text
ABABC
```

And the text contains:

```text
ABABABABC
```

We match the first four characters:

```text
TEXT:     A B A B A B A B C
PATTERN:  A B A B C
          ✓ ✓ ✓ ✓
```

At the fifth pattern character, a mismatch occurs. ❌

Instead of restarting from zero, we consult:

\[
LPS[3]=2
\]

That tells us that two characters of the pattern can remain matched. 💡

We shift the pattern logically, without moving backwards in the text. 🚀

```text
TEXT:       A B A B A B A B C
PATTERN:          A B A B C
                 ✓ ✓ ✓ ✓ ✓
```

The important point is that KMP avoids rechecking text characters unnecessarily. 🧠

## 5.6 Building the LPS Array

The LPS construction algorithm uses two indices:

- `i` scans the pattern. 🔍
- `len` tracks the current matching prefix length. 📏

### Rules

**Case 1:** Characters match.

Increase the current prefix length and store it. ➕

**Case 2:** Characters mismatch and `len > 0`.

Fall back to:

\[
len=LPS[len-1]
\]

**Case 3:** Characters mismatch and `len = 0`.

Store zero and move forward. 📌

## 5.7 C++20 — LPS Construction

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> buildLPS(const std::string& pattern) {
    int m = static_cast<int>(pattern.size());

    std::vector<int> lps(m, 0);

    int len = 0;
    int i = 1;

    while (i < m) {
        if (pattern[i] == pattern[len]) {
            ++len;
            lps[i] = len;
            ++i;
        }
        else if (len > 0) {
            len = lps[len - 1];
        }
        else {
            lps[i] = 0;
            ++i;
        }
    }

    return lps;
}

int main() {
    std::string pattern = "ABABC";

    auto lps = buildLPS(pattern);

    for (int value : lps) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
0 0 1 2 0
```

## 5.8 Complete KMP Search

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> buildLPS(const std::string& pattern) {
    int m = static_cast<int>(pattern.size());

    std::vector<int> lps(m, 0);

    int len = 0;
    int i = 1;

    while (i < m) {
        if (pattern[i] == pattern[len]) {
            lps[i] = ++len;
            ++i;
        }
        else if (len > 0) {
            len = lps[len - 1];
        }
        else {
            ++i;
        }
    }

    return lps;
}

std::vector<int> kmpSearch(
    const std::string& text,
    const std::string& pattern
) {
    std::vector<int> result;

    int n = static_cast<int>(text.size());
    int m = static_cast<int>(pattern.size());

    if (m == 0) {
        for (int i = 0; i <= n; ++i) {
            result.push_back(i);
        }
        return result;
    }

    if (m > n) {
        return result;
    }

    std::vector<int> lps = buildLPS(pattern);

    int i = 0;
    int j = 0;

    while (i < n) {
        if (text[i] == pattern[j]) {
            ++i;
            ++j;
        }

        if (j == m) {
            result.push_back(i - j);
            j = lps[j - 1];
        }
        else if (i < n && text[i] != pattern[j]) {
            if (j > 0) {
                j = lps[j - 1];
            }
            else {
                ++i;
            }
        }
    }

    return result;
}

int main() {
    std::string text = "ABABABABC";
    std::string pattern = "ABABC";

    auto result = kmpSearch(text, pattern);

    for (int index : result) {
        std::cout << index << " ";
    }

    return 0;
}
```

Output:

```text
4
```

## 5.9 Complexity

Building LPS:

\[
O(m)
\]

Searching:

\[
O(n)
\]

Total:

\[
\boxed{O(n+m)}
\]

Auxiliary space:

\[
\boxed{O(m)}
\]

### KMP Mental Model 🧠

```text
MISMATCH
    |
    v
Do not restart from zero
    |
    v
Check LPS
    |
    v
Reuse previously matched information
    |
    v
Continue searching
```

---

# 6. Z Algorithm ⚡

The Z Algorithm is another linear-time string-processing technique. 🚀

It calculates how much of the string matches the substring beginning at each position. 🔍

## 6.1 What Is the Z Array?

For a string \(S\), the value \(Z[i]\) represents the length of the longest substring beginning at position \(i\) that matches a prefix of \(S\). 📚

Formally:

\[
Z[i]=LCP(S,S[i\ldots n-1])
\]

Here, LCP means Longest Common Prefix. 🧠

A common convention is:

\[
Z[0]=0
\]

## 6.2 Example

Consider:

```text
S = A B A B A
```

Index positions:

```text
    0 1 2 3 4
S = A B A B A
```

At index 2:

```text
Original prefix: A B A
Suffix at 2:     A B A
```

They match for three characters. 🎯

Therefore:

\[
Z[2]=3
\]

At index 4:

```text
Original prefix: A
Suffix at 4:     A
```

Therefore:

\[
Z[4]=1
\]

The complete Z array is:

```text
Index: 0 1 2 3 4
Z:     0 0 3 0 1
```

## 6.3 The Z-Box

An important optimisation uses a window called the Z-box. 📦

It is represented by:

\[
[L,R]
\]

The Z-box stores a segment of the string that matches the prefix. 🔍

When processing position \(i\):

- If \(i>R\), begin a new comparison. 🆕
- If \(i\leq R\), reuse information from the existing Z-box. ♻️

This avoids unnecessary character comparisons. ⚡

## 6.4 C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

std::vector<int> buildZ(const std::string& s) {
    int n = static_cast<int>(s.size());

    std::vector<int> z(n, 0);

    int L = 0;
    int R = 0;

    for (int i = 1; i < n; ++i) {
        if (i <= R) {
            z[i] = std::min(R - i + 1, z[i - L]);
        }

        while (
            i + z[i] < n &&
            s[z[i]] == s[i + z[i]]
        ) {
            ++z[i];
        }

        if (i + z[i] - 1 > R) {
            L = i;
            R = i + z[i] - 1;
        }
    }

    return z;
}

int main() {
    std::string s = "ABABA";

    auto z = buildZ(s);

    for (int value : z) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
0 0 3 0 1
```

## 6.5 Pattern Matching Using Z

Suppose:

```text
TEXT    = ABABABC
PATTERN = ABC
```

Create a combined string:

```text
PATTERN + SEPARATOR + TEXT
```

For example:

```text
ABC#ABABABC
```

The separator must not occur in either input string. ⚠️

Now calculate the Z array. 🧮

Whenever:

\[
Z[i]=|P|
\]

a complete pattern match has been found. 🎯

The corresponding text position is:

\[
i-|P|-1
\]

for a one-character separator. 📍

## 6.6 Complete Z-Based Search

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

std::vector<int> buildZ(const std::string& s) {
    int n = static_cast<int>(s.size());

    std::vector<int> z(n, 0);

    int L = 0;
    int R = 0;

    for (int i = 1; i < n; ++i) {
        if (i <= R) {
            z[i] = std::min(R - i + 1, z[i - L]);
        }

        while (
            i + z[i] < n &&
            s[z[i]] == s[i + z[i]]
        ) {
            ++z[i];
        }

        if (i + z[i] - 1 > R) {
            L = i;
            R = i + z[i] - 1;
        }
    }

    return z;
}

std::vector<int> zSearch(
    const std::string& text,
    const std::string& pattern
) {
    std::vector<int> result;

    if (pattern.empty()) {
        for (int i = 0; i <= static_cast<int>(text.size()); ++i) {
            result.push_back(i);
        }
        return result;
    }

    std::string combined = pattern + "#"
                         + text;

    auto z = buildZ(combined);

    int m = static_cast<int>(pattern.size());

    for (
        int i = m + 1;
        i < static_cast<int>(combined.size());
        ++i
    ) {
        if (z[i] >= m) {
            result.push_back(i - m - 1);
        }
    }

    return result;
}

int main() {
    std::string text = "ABABABC";
    std::string pattern = "ABC";

    auto positions = zSearch(text, pattern);

    for (int position : positions) {
        std::cout << position << " ";
    }

    return 0;
}
```

Output:

```text
4
```

For arbitrary byte strings, choose a separator representation that cannot collide with the input, such as an integer sequence with a distinct separator value. 🔐

## 6.7 Complexity

Z-array construction:

\[
O(n)
\]

Pattern matching:

\[
\boxed{O(n+m)}
\]

Auxiliary space:

\[
\boxed{O(n+m)}
\]

---

# 7. Rabin-Karp and Rolling Hash 🎲

Now let's learn an algorithm that uses mathematics to compare strings quickly. 🧠

Imagine you have two long documents. 📄

Instead of comparing every character immediately, what if you calculate a compact numerical fingerprint for each string? 🤔

If the fingerprints differ, the strings are definitely different. 🔍

If fingerprints match, the strings might be equal, but we may need to verify the characters because collisions are possible. ⚠️

This is the idea behind hashing. 🔐

## 7.1 What Is a Hash?

A hash function maps data to a numerical value. 🧮

For a string:

```text
ABC
```

A simple illustrative encoding could be:

```text
A = 1
B = 2
C = 3
```

But simply adding character values is weak because different strings may produce the same sum. ⚠️

For example:

```text
ABC = 1 + 2 + 3 = 6
BAC = 2 + 1 + 3 = 6
```

A polynomial rolling hash incorporates character positions. 📐

## 7.2 Polynomial Rolling Hash

A common polynomial hash is:

\[
H(S)=
(s_0b^{n-1}+s_1b^{n-2}+\cdots+s_{n-1})\bmod p
\]

Where:

- \(s_i\) represents an encoded character. 🔤
- \(b\) is the base. 📌
- \(p\) is the modulus. 🔢
- \(n\) is the string length. 📏

For example:

```text
STRING = ABC
```

Using:

\[
A=1,\quad B=2,\quad C=3
\]

\[
b=31
\]

Then:

\[
H(ABC)=(1\cdot31^2+2\cdot31+3)\bmod p
\]

The modulus keeps the result within a manageable range. 🧮

## 7.3 What Is Rolling Hash?

Suppose we need to calculate hashes of all substrings of length 3. 🔍

A slow method recalculates each substring hash from scratch. 😵

A rolling hash updates the previous window's hash to obtain the next window's hash. 🔄

Visualisation:

```text
TEXT = A B C D E F

WINDOW 1:
[A B C] D E F

WINDOW 2:
 A [B C D] E F

WINDOW 3:
 A B [C D E] F

WINDOW 4:
 A B C [D E F]
```

The next window overlaps heavily with the previous one. 🧠

We exploit that overlap to avoid recalculating everything. ⚡

## 7.4 Rolling Hash Formula

Using a left-to-right polynomial hash:

\[
H_1=
(s_0b^{m-1}+\cdots+s_{m-1})\bmod p
\]

The next window hash is:

\[
H_{\text{next}}
=
\left(
(H_{\text{current}}-s_{\text{out}}b^{m-1})b
+s_{\text{in}}
\right)\bmod p
\]

Where:

- \(s_{\text{out}}\) is the character leaving the window. ⬅️
- \(s_{\text{in}}\) is the new character entering the window. ➡️

In implementation, use a sufficiently wide integer type and carefully normalise negative modular results. 🔐

## 7.5 Rabin-Karp Algorithm

Rabin-Karp uses rolling hashes for pattern matching. 🔍

Steps:

1. Calculate the pattern hash. 🧮
2. Calculate the first text-window hash. 📊
3. Compare the hashes. 🔍
4. If hashes match, verify the actual characters when exact matching is required. 🔐
5. Roll the hash to the next window. 🔄
6. Repeat. 🚀

## 7.6 C++20 Implementation

The following version uses a fixed-width unsigned hash and verifies every hash match against the actual characters. 🔐

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <cstdint>

std::vector<int> rabinKarp(
    const std::string& text,
    const std::string& pattern
) {
    std::vector<int> result;

    const std::uint64_t BASE = 31;

    int n = static_cast<int>(text.size());
    int m = static_cast<int>(pattern.size());

    if (m == 0) {
        for (int i = 0; i <= n; ++i) {
            result.push_back(i);
        }
        return result;
    }

    if (m > n) {
        return result;
    }

    std::uint64_t patternHash = 0;
    std::uint64_t windowHash = 0;
    std::uint64_t highestPower = 1;

    for (int i = 0; i < m - 1; ++i) {
        highestPower *= BASE;
    }

    for (int i = 0; i < m; ++i) {
        patternHash =
            patternHash * BASE +
            static_cast<unsigned char>(pattern[i]);

        windowHash =
            windowHash * BASE +
            static_cast<unsigned char>(text[i]);
    }

    for (int i = 0; i <= n - m; ++i) {
        if (patternHash == windowHash) {
            bool equal = true;

            for (int j = 0; j < m; ++j) {
                if (text[i + j] != pattern[j]) {
                    equal = false;
                    break;
                }
            }

            if (equal) {
                result.push_back(i);
            }
        }

        if (i < n - m) {
            std::uint64_t outgoing =
                static_cast<unsigned char>(text[i]);

            std::uint64_t incoming =
                static_cast<unsigned char>(text[i + m]);

            windowHash =
                (windowHash - outgoing * highestPower)
                * BASE + incoming;
        }
    }

    return result;
}

int main() {
    std::string text = "ABABABC";
    std::string pattern = "ABC";

    auto positions = rabinKarp(text, pattern);

    for (int position : positions) {
        std::cout << position << " ";
    }

    return 0;
}
```

This implementation uses unsigned 64-bit overflow as arithmetic modulo \(2^{64}\). ⚙️

Because it verifies actual characters after a hash match, collisions cannot cause false positive results. 🔐

However, collisions may still increase the verification work. ⚠️

## 7.7 Complexity

Hash calculation:

\[
O(n+m)
\]

Rolling through the text:

\[
O(n-m+1)
\]

With character verification, worst-case complexity can become:

\[
\boxed{O(nm)}
\]

Under suitable hashing assumptions and typical inputs, expected behaviour can be much better. 📈

Auxiliary space:

\[
\boxed{O(1)}
\]

excluding the output. 📌

## 7.8 Hash Collisions

A collision occurs when different strings produce the same hash value. ⚠️

```text
STRING A → HASH 12345
STRING B → HASH 12345
```

Even though:

```text
STRING A ≠ STRING B
```

Their hashes match. 😭

To reduce collision risk:

- Use a large modulus. 🔐
- Use two independent hash parameters when probabilistic collision resistance is important. 🛡️
- Verify actual characters when exact correctness is required. 🔍

A matching hash alone is not a mathematical proof of string equality. ⚠️

---

# 8. Manacher's Algorithm — Palindrome Master 🪞

Now we enter one of the most visually interesting string algorithms. 😎

A palindrome reads the same from both directions. 🪞

Examples:

```text
MADAM
LEVEL
ABBA
NOON
```

Suppose:

```text
STRING = ABACABA
```

The entire string is a palindrome. 🎯

The straightforward way is to check every possible substring. 🔍

But that approach can take quadratic time. 😵

Manacher's Algorithm finds the longest palindromic substring in linear time. 🚀

## 8.1 Why Are Palindromes Special?

A palindrome has symmetry. 🪞

Consider:

```text
A B C B A
```

The centre is:

```text
    C
```

The left and right sides mirror each other. 🔄

```text
A B C B A
↑ ↑   ↑ ↑
| |   | |
Matching mirrored characters
```

This symmetry allows us to reuse previously discovered palindrome information. 💡

## 8.2 Two Types of Palindromes

### Odd-Length Palindrome

Example:

```text
R A C E C A R
      ↑
    CENTER
```

Its centre is a character. 📍

### Even-Length Palindrome

Example:

```text
A B B A
  ↑ ↑
CENTRE
```

Its centre lies between two characters. 📍

Manacher's Algorithm handles both types through a transformation. ⚡

## 8.3 Transforming the String

We insert a separator between characters and at both ends. 🔄

Original:

```text
ABBA
```

Transformed:

```text
#A#B#B#A#
```

Now even-length and odd-length palindromes can be processed using a common radius representation. 🧠

The separator must be distinct from the input alphabet, or the implementation must use a representation that avoids ambiguity. ⚠️

## 8.4 Radius Array

Let:

\[
T
\]

be the transformed string. 📌

Define:

\[
P[i]
\]

as the palindrome radius around position \(i\) in the transformed string, measured in transformed-string positions. 📏

For example:

```text
T = # A # B # B # A #
```

A large radius indicates a large palindrome around that centre. 🪞

## 8.5 The Centre and Right Boundary

Manacher maintains:

- `center`: centre of the rightmost palindrome discovered so far. 🎯
- `right`: right boundary of that palindrome. 📍

For a new position \(i\), if it lies inside the current right boundary, we can reuse mirrored information. 🔄

The mirror position is:

\[
mirror=2\cdot center-i
\]

An initial radius estimate is:

\[
P[i]=\min(right-i,P[mirror])
\]

The algorithm then expands while the characters on both sides match. 🔍

When the palindrome extends beyond the previous right boundary, update the centre and boundary. 📈

## 8.6 C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

std::string longestPalindrome(const std::string& s) {
    if (s.empty()) {
        return "";
    }

    std::string t = "#";

    for (char ch : s) {
        t += ch;
        t += '#';
    }

    int n = static_cast<int>(t.size());

    std::vector<int> p(n, 0);

    int center = 0;
    int right = 0;

    int bestCenter = 0;
    int bestRadius = 0;

    for (int i = 0; i < n; ++i) {
        int mirror = 2 * center - i;

        if (i < right) {
            p[i] = std::min(right - i, p[mirror]);
        }

        while (
            i - p[i] - 1 >= 0 &&
            i + p[i] + 1 < n &&
            t[i - p[i] - 1] == t[i + p[i] + 1]
        ) {
            ++p[i];
        }

        if (i + p[i] > right) {
            center = i;
            right = i + p[i];
        }

        if (p[i] > bestRadius) {
            bestRadius = p[i];
            bestCenter = i;
        }
    }

    int start = (bestCenter - bestRadius) / 2;

    return s.substr(start, bestRadius);
}

int main() {
    std::string s = "ABACABA";

    std::cout << longestPalindrome(s);

    return 0;
}
```

Output:

```text
ABACABA
```

The code uses `#` as a separator, so for arbitrary input data a distinct-symbol or integer-sequence implementation is safer. 🔐

## 8.7 Complexity

Transformation:

\[
O(n)
\]

Manacher processing:

\[
O(n)
\]

Total:

\[
\boxed{O(n)}
\]

Auxiliary space:

\[
\boxed{O(n)}
\]

## 8.8 Important Applications

- Longest palindromic substring. 🪞
- Text analysis. 📄
- Pattern recognition. 🔍
- Bioinformatics research. 🧬
- String-processing challenges. 💻

---

# 9. Suffixes — The Foundation of Suffix Structures 🌳

Now we move towards more advanced structures. 🚀

A suffix is a substring that begins at a particular position and continues until the end of the original string. 📚

Consider:

```text
S = BANANA
```

Its suffixes are:

| Starting Index | Suffix |
|---:|---|
| 0 | BANANA |
| 1 | ANANA |
| 2 | NANA |
| 3 | ANA |
| 4 | NA |
| 5 | A |

There are exactly \(n\) non-empty suffixes in a string of length \(n\). 📌

## 9.1 Why Are Suffixes Useful?

Suppose you need to answer:

- Does a particular pattern occur in the string? 🔍
- How many times does it occur? 🔢
- What is the longest repeated substring? 📏
- What is the longest common substring of two strings? 🧩
- Which suffix comes first lexicographically? 📚

Suffix structures make many such problems easier. 🧠

The two major structures are:

1. Suffix Array. 📊
2. Suffix Tree. 🌳

---

# 10. Suffix Array 📊

A suffix array stores the starting positions of suffixes in lexicographical order. 🧠

It does not normally store every suffix as a separate string. 📌

Instead, it stores integer positions into the original text. 🔢

## 10.1 Example — BANANA

Original string:

```text
BANANA
```

All suffixes:

```text
Index 0: BANANA
Index 1: ANANA
Index 2: NANA
Index 3: ANA
Index 4: NA
Index 5: A
```

Now sort the suffixes lexicographically. 📚

| Sorted Rank | Starting Index | Suffix |
|---:|---:|---|
| 0 | 5 | A |
| 1 | 3 | ANA |
| 2 | 1 | ANANA |
| 3 | 0 | BANANA |
| 4 | 4 | NA |
| 5 | 2 | NANA |

Therefore:

```text
Suffix Array:

[5, 3, 1, 0, 4, 2]
```

This is the suffix array. 🎯

## 10.2 Visual Representation

```text
Original Text:

B A N A N A
0 1 2 3 4 5

          SUFFIXES
             |
             v

        Lexicographical Sort
             |
             v

Rank 0 → Position 5 → A
Rank 1 → Position 3 → ANA
Rank 2 → Position 1 → ANANA
Rank 3 → Position 0 → BANANA
Rank 4 → Position 4 → NA
Rank 5 → Position 2 → NANA

             |
             v

Suffix Array:

[5, 3, 1, 0, 4, 2]
```

## 10.3 Naive Suffix Array Construction

The simplest approach is:

1. Generate all suffix starting positions. 🔢
2. Sort the suffixes lexicographically. 📚
3. Store their starting positions. 📊

A direct implementation may compare long suffixes repeatedly. ⚠️

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

std::vector<int> buildSuffixArrayNaive(
    const std::string& s
) {
    int n = static_cast<int>(s.size());

    std::vector<int> sa(n);

    for (int i = 0; i < n; ++i) {
        sa[i] = i;
    }

    std::sort(
        sa.begin(),
        sa.end(),
        [&](int a, int b) {
            return s.substr(a) < s.substr(b);
        }
    );

    return sa;
}

int main() {
    std::string s = "BANANA";

    auto sa = buildSuffixArrayNaive(s);

    for (int index : sa) {
        std::cout << index << " ";
    }

    return 0;
}
```

Output:

```text
5 3 1 0 4 2
```

### Why Is This Naive?

The implementation constructs temporary suffix strings and repeatedly compares them. 😵

The sorting operation performs \(O(n\log n)\) comparisons, but each comparison may inspect \(O(n)\) characters. 🔍

A straightforward upper bound is:

\[
\boxed{O(n^2\log n)}
\]

The temporary suffix construction also consumes additional memory. 💾

We need a better construction algorithm. 🚀

---

# 11. Efficient Suffix Array — Prefix Doubling ⚡

Prefix doubling is a standard approach to constructing suffix arrays efficiently. 🧠

The key idea is to sort suffixes using progressively longer prefixes. 📏

Instead of comparing complete suffixes immediately, we first compare short portions and then double their length. 🔄

## 11.1 The Doubling Idea

Suppose the original string is:

```text
BANANA
```

Initially, classify suffixes by their first character. 🔤

Then compare prefixes of length 2. 📏

Then length 4. 📏

Then length 8. 📏

And continue until enough characters have been considered. 🚀

```text
Round 1: Compare 1 character
Round 2: Compare 2 characters
Round 3: Compare 4 characters
Round 4: Compare 8 characters
```

The length doubles every round. ⚡

## 11.2 Rank Pairs

Suppose we already know the rank of a substring of length \(k\). 🧠

To compare a substring of length \(2k\), combine:

\[
(rank[i],rank[i+k])
\]

The first component represents the first half. 📌

The second component represents the second half. 📌

Comparing these pairs lets us sort longer prefixes without comparing every character individually. 🚀

## 11.3 Efficient C++20 Implementation

The following implementation uses sorting of rank pairs and a sentinel rank for positions beyond the end of the string. 📊

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

std::vector<int> buildSuffixArray(
    const std::string& s
) {
    int n = static_cast<int>(s.size());

    std::vector<int> sa(n);
    std::vector<int> rank(n);
    std::vector<int> nextRank(n);

    for (int i = 0; i < n; ++i) {
        sa[i] = i;
        rank[i] = static_cast<unsigned char>(s[i]);
    }

    for (int k = 1; k < n; k *= 2) {
        auto secondRank = [&](int i) {
            return i + k < n ? rank[i + k] : -1;
        };

        std::sort(
            sa.begin(),
            sa.end(),
            [&](int a, int b) {
                if (rank[a] != rank[b]) {
                    return rank[a] < rank[b];
                }

                return secondRank(a) < secondRank(b);
            }
        );

        nextRank[sa[0]] = 0;

        for (int i = 1; i < n; ++i) {
            int a = sa[i - 1];
            int b = sa[i];

            bool different =
                rank[a] != rank[b] ||
                secondRank(a) != secondRank(b);

            nextRank[b] =
                nextRank[a] + (different ? 1 : 0);
        }

        rank.swap(nextRank);

        if (rank[sa.back()] == n - 1) {
            break;
        }

        if (k > n / 2) {
            break;
        }
    }

    return sa;
}

int main() {
    std::string s = "BANANA";

    auto sa = buildSuffixArray(s);

    for (int index : sa) {
        std::cout << index << " ";
    }

    return 0;
}
```

Output:

```text
5 3 1 0 4 2
```

## 11.4 Complexity

Each doubling round performs a comparison sort. 📊

The number of rounds is:

\[
O(\log n)
\]

Each round sorts \(n\) elements:

\[
O(n\log n)
\]

Therefore:

\[
\boxed{O(n\log^2n)}
\]

Auxiliary space:

\[
\boxed{O(n)}
\]

More advanced suffix-array construction algorithms can achieve linear or near-linear complexity under suitable models and assumptions. 🧠

## 11.5 Why Is Suffix Array Useful?

Once suffixes are sorted, many string queries become structured searching problems. 🔍

For example, searching for a pattern can be performed using binary search over the sorted suffixes. 📊

A pattern of length \(m\) can require up to \(O(m)\) character comparisons per binary-search step. ⚠️

A straightforward bound is:

\[
O(m\log n)
\]

Additional LCP information can support more advanced query optimisations. 🚀

---

# 12. LCP Array and Kasai's Algorithm 🧮

Now we introduce a companion to the suffix array. 🧠

LCP means:

**Longest Common Prefix.** 📚

Given two strings, their LCP is the longest prefix they share. 🔍

Example:

```text
STRING A = BANANA
STRING B = BAND
```

Common prefix:

```text
BAN
```

Therefore:

\[
LCP=3
\]

## 12.1 LCP Array

For a suffix array:

\[
SA[0],SA[1],\ldots,SA[n-1]
\]

define:

\[
LCP[i]
=
LCP(S[SA[i-1]\ldots],S[SA[i]\ldots])
\]

for \(i>0\). 📌

We usually define:

\[
LCP[0]=0
\]

For `BANANA`, the suffix array is:

```text
SA = [5, 3, 1, 0, 4, 2]
```

Sorted suffixes:

```text
A
ANA
ANANA
BANANA
NA
NANA
```

Adjacent comparisons:

| Pair | Common Prefix | LCP |
|---|---|---:|
| A, ANA | A | 1 |
| ANA, ANANA | ANA | 3 |
| ANANA, BANANA | None | 0 |
| BANANA, NA | None | 0 |
| NA, NANA | NA | 2 |

Therefore:

```text
LCP = [0, 1, 3, 0, 0, 2]
```

## 12.2 Why Is LCP Useful?

It helps solve:

- Longest repeated substring. 🔁
- Longest common substring. 🧩
- Repeated-pattern analysis. 🔍
- Suffix-array query optimisation. ⚡
- Text similarity problems. 📄

## 12.3 Kasai's Algorithm

A naive implementation compares adjacent suffixes from the beginning each time. 😵

Kasai's Algorithm uses previously computed LCP information to reduce repeated work. 🧠

Its central observation is that when moving from suffix position \(i\) to \(i+1\), the previously known common prefix can decrease by at most one character. 📉

This lets us reuse the previous matching length. ♻️

## 12.4 C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> buildLCP(
    const std::string& s,
    const std::vector<int>& sa
) {
    int n = static_cast<int>(s.size());

    std::vector<int> rank(n);
    std::vector<int> lcp(n, 0);

    for (int i = 0; i < n; ++i) {
        rank[sa[i]] = i;
    }

    int h = 0;

    for (int i = 0; i < n; ++i) {
        int r = rank[i];

        if (r == 0) {
            h = 0;
            continue;
        }

        int j = sa[r - 1];

        while (
            i + h < n &&
            j + h < n &&
            s[i + h] == s[j + h]
        ) {
            ++h;
        }

        lcp[r] = h;

        if (h > 0) {
            --h;
        }
    }

    return lcp;
}

int main() {
    std::string s = "BANANA";

    std::vector<int> sa = {5, 3, 1, 0, 4, 2};

    auto lcp = buildLCP(s, sa);

    for (int value : lcp) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
0 1 3 0 0 2
```

## 12.5 Complexity

Building the inverse suffix ranks:

\[
O(n)
\]

Kasai's traversal:

\[
O(n)
\]

Total:

\[
\boxed{O(n)}
\]

Auxiliary space:

\[
\boxed{O(n)}
\]

---

# 13. Suffix Tree 🌳

A suffix tree is a compressed trie containing all suffixes of a string. 🧠

Let's unpack that sentence because it contains two important concepts. 😭

## 13.1 What Is a Trie?

A trie is a tree used to store strings by sharing common prefixes. 🌳

Suppose we insert:

```text
CAT
CAR
CARE
```

Their shared prefix is:

```text
CA
```

A trie shares the common beginning instead of storing it repeatedly. 🔗

Conceptual structure:

```text
ROOT
  |
  C
  |
  A
 / \
T   R
    |
    E
```

This diagram is schematic; a complete trie would also distinguish terminal word positions. 📌

## 13.2 What Is a Compressed Trie?

Suppose a trie contains a chain of nodes with only one child. 🌳

Those nodes can sometimes be compressed into one edge labelled with multiple characters. 🔄

For example:

```text
A → N → A → N → A
```

can be represented as:

```text
ANANA
```

on a single edge. ⚡

## 13.3 Suffix Tree Construction

A suffix tree represents every suffix of the original string. 📚

To make suffix termination unambiguous, a unique terminal symbol is commonly appended. 🔐

Example:

```text
BANANA$
```

The symbol `$` must not occur in the original string. ⚠️

Suffixes:

```text
BANANA$
ANANA$
NANA$
ANA$
NA$
A$
$
```

The suffix tree compresses the trie of these suffixes. 🌳

## 13.4 Why Is a Suffix Tree Powerful?

It can support many queries in time proportional to the pattern length, after construction. 🚀

Examples:

| Problem | Typical Suffix Tree Approach |
|---|---|
| Pattern existence | Traverse pattern characters |
| Pattern occurrence count | Examine descendant leaves |
| Longest repeated substring | Find deepest internal node with multiple leaves |
| Longest common substring | Use a generalised suffix tree |
| Substring analysis | Traverse compressed edges |

## 13.5 Suffix Tree Construction Algorithms

Two important construction approaches are:

- Ukkonen's Algorithm. ⚡
- McCreight's Algorithm. 🧠

Ukkonen's Algorithm constructs a suffix tree online in linear time under the standard alphabet and implementation assumptions. 🚀

It uses sophisticated concepts such as:

- Active point. 📍
- Suffix links. 🔗
- Implicit suffix trees. 🌳
- Edge splitting. ✂️
- Remainder tracking. 🔢

These concepts deserve a detailed implementation chapter rather than being treated as a few lines of code. 📚

## 13.6 Suffix Array vs Suffix Tree

| Property | Suffix Array | Suffix Tree |
|---|---|---|
| Representation | Sorted suffix positions | Compressed trie |
| Storage | Usually compact arrays | Node and edge structures |
| Construction | Prefix doubling and other methods | Ukkonen, McCreight and others |
| Pattern searching | Binary search over suffixes | Tree traversal |
| Implementation | Generally simpler | More complicated |
| Memory behaviour | Often cache-friendly | Pointer-heavy in common implementations |
| Advanced applications | Text indexing and LCP queries | Rich substring queries |

A suffix array is often more memory-efficient in practical implementations, while suffix trees provide a powerful structural representation for many string queries. 📊

---

# 14. Aho-Corasick — Searching Multiple Patterns at Once 🔎

Imagine searching a book for one word. 📖

Now imagine searching the same book for 10,000 different words. 😭

Running KMP independently for every pattern may repeat a huge amount of work. ⚠️

Aho-Corasick solves this by building one combined pattern-matching structure. 🚀

## 14.1 The Basic Idea

Aho-Corasick combines:

- Trie. 🌳
- Failure links. 🔗
- Pattern terminal information. 🎯

It builds a trie containing all patterns and then adds failure links to handle mismatches efficiently. ⚡

## 14.2 Example

Patterns:

```text
HE
SHE
HIS
HERS
```

Text:

```text
AHISHERS
```

The goal is to find every pattern occurrence in the text. 🔍

## 14.3 Step 1 — Build a Trie

Insert every pattern into a common trie. 🌳

Conceptually:

```text
ROOT
 |
 H
 | \
 E  I
 |   |
   S
```

The complete trie contains separate paths for the patterns and shares common prefixes where possible. 🧠

## 14.4 Step 2 — Failure Links

A failure link tells us where to continue when the current trie path cannot be extended by the next character. 🔄

It points to the longest suffix of the current trie state that is also a trie prefix. 📌

This is conceptually related to the prefix/suffix reuse idea in KMP. 💡

## 14.5 Step 3 — Search the Text

Process the text character by character. 🔍

When the current state reaches a terminal node, one or more patterns have been found. 🎯

Failure links also allow matches ending at suffix states to be reported. ⚡

## 14.6 Important Complexity

Let:

- \(L\) = total length of all patterns. 📚
- \(n\) = text length. 📏
- \(z\) = number of reported pattern occurrences. 🔢
- \(\sigma\) = alphabet size. 🔤

For a trie implemented with dense transition arrays, building and failure-link construction typically take:

\[
O(L\sigma)
\]

A text scan with constant-time transitions takes:

\[
O(n+z)
\]

So total:

\[
\boxed{O(L\sigma+n+z)}
\]

For sparse transition representations, memory and transition costs differ. ⚠️

The output term \(z\) is necessary because reporting many matches itself requires time. 📊

## 14.7 C++20 Implementation — Lowercase English Alphabet

This implementation uses a dense transition array for 26 lowercase English letters. 🔤

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <string>
#include <stdexcept>

class AhoCorasick {
private:
    struct Node {
        int next[26];
        int link;
        std::vector<int> output;

        Node() : link(0) {
            for (int i = 0; i < 26; ++i) {
                next[i] = -1;
            }
        }
    };

    std::vector<Node> trie;

public:
    AhoCorasick() {
        trie.emplace_back();
    }

    void addPattern(const std::string& pattern, int id) {
        int state = 0;

        for (char ch : pattern) {
            if (ch < 'a' || ch > 'z') {
                throw std::invalid_argument(
                    "Only lowercase English letters are supported"
                );
            }

            int c = ch - 'a';

            if (trie[state].next[c] == -1) {
                trie[state].next[c] =
                    static_cast<int>(trie.size());

                trie.emplace_back();
            }

            state = trie[state].next[c];
        }

        trie[state].output.push_back(id);
    }

    void build() {
        std::queue<int> q;

        for (int c = 0; c < 26; ++c) {
            int child = trie[0].next[c];

            if (child == -1) {
                trie[0].next[c] = 0;
            }
            else {
                trie[child].link = 0;
                q.push(child);
            }
        }

        while (!q.empty()) {
            int v = q.front();
            q.pop();

            int failure = trie[v].link;

            for (int id : trie[failure].output) {
                trie[v].output.push_back(id);
            }

            for (int c = 0; c < 26; ++c) {
                int child = trie[v].next[c];

                if (child == -1) {
                    trie[v].next[c] =
                        trie[failure].next[c];
                }
                else {
                    trie[child].link =
                        trie[failure].next[c];

                    q.push(child);
                }
            }
        }
    }

    std::vector<std::pair<int, int>> search(
        const std::string& text
    ) const {
        std::vector<std::pair<int, int>> result;

        int state = 0;

        for (int i = 0; i < static_cast<int>(text.size()); ++i) {
            char ch = text[i];

            if (ch < 'a' || ch > 'z') {
                throw std::invalid_argument(
                    "Only lowercase English letters are supported"
                );
            }

            int c = ch - 'a';

            state = trie[state].next[c];

            for (int id : trie[state].output) {
                result.push_back({i, id});
            }
        }

        return result;
    }
};

int main() {
    AhoCorasick ac;

    std::vector<std::string> patterns = {
        "he",
        "she",
        "his",
        "hers"
    };

    for (int i = 0; i < static_cast<int>(patterns.size()); ++i) {
        ac.addPattern(patterns[i], i);
    }

    ac.build();

    std::string text = "ahishers";

    auto matches = ac.search(text);

    for (auto [endPosition, id] : matches) {
        std::cout
            << patterns[id]
            << " found at index "
            << endPosition
                   - static_cast<int>(patterns[id].size())
                   + 1
            << '\n';
    }

    return 0;
}
```

Possible output:

```text
his found at index 1
she found at index 3
he found at index 4
hers found at index 4
```

## 14.8 Important Implementation Details

The trie uses a dense array of 26 transitions per node. 🔤

This makes transitions constant-time for the supported alphabet. ⚡

The implementation copies failure-state outputs into the current node during construction. 🔄

This is convenient for learning, but output storage can become larger when many suffix patterns overlap. 📊

For large production workloads, output links or other compressed output representations may reduce duplication. 🧠

The implementation assumes non-empty lowercase English patterns and text. ⚠️

For Unicode text, character encoding and alphabet representation require a more general design. 🌍

---

# 15. Comparing Advanced String Algorithms ⚖️

Now let's bring the main algorithms together. 🧠

| Algorithm | Main Purpose | Preprocessing | Search / Processing | Auxiliary Space |
|---|---|---:|---:|---:|
| Naive Matching | Single pattern search | O(1) | O(nm) worst case | O(1) |
| KMP | Single pattern search | O(m) | O(n) | O(m) |
| Z Algorithm | Prefix matching and pattern search | O(n+m) | O(n+m) total | O(n+m) |
| Rabin-Karp | Hash-based matching | O(m) | Expected O(n+m), worst O(nm) with verification | O(1) |
| Manacher | Longest palindromic substring | O(n) | O(n) total | O(n) |
| Suffix Array | Suffix ordering and substring queries | O(n log² n) for the shown doubling implementation | O(m log n) straightforward search | O(n) |
| Suffix Tree | Rich substring queries | O(n) with suitable linear-time construction assumptions | O(m) pattern traversal | O(n) nodes/edges under standard assumptions |
| Aho-Corasick | Multiple-pattern matching | O(Lσ) dense transitions | O(n+z) | O(Lσ) dense representation |

Here:

- \(n\) = text length. 📏
- \(m\) = pattern length. 📏
- \(L\) = total pattern length. 📚
- \(z\) = number of matches reported. 🔢
- \(\sigma\) = alphabet size. 🔤

Complexities depend on the implementation, alphabet representation and query requirements. ⚠️

---

# 16. Advanced String Problem-Solving Patterns 🧠

Knowing an algorithm is useful, but recognising when to use it is even more important. 🎯

| Problem Type | Recommended Technique |
|---|---|
| Find one pattern | KMP or Z Algorithm |
| Search many patterns | Aho-Corasick |
| Fast substring fingerprints | Rolling Hash |
| Longest palindrome | Manacher |
| Sort all suffixes | Suffix Array |
| Longest repeated substring | Suffix Array + LCP |
| Complex substring queries | Suffix Tree or Suffix Array |
| Longest common substring | Suffix Array/LCP or Generalised Suffix Tree |
| Prefix-based matching | Trie, KMP or Z |
| Text similarity | Rolling Hash and other specialised methods |

## 16.1 Pattern Recognition Exercise

Suppose the question says:

**"Find all occurrences of a pattern inside a text in linear time."** 🔍

Think:

```text
KMP or Z Algorithm
```

Suppose the question says:

**"Find thousands of patterns in one text."** 📚

Think:

```text
Aho-Corasick
```

Suppose the question says:

**"Find the longest palindromic substring."** 🪞

Think:

```text
Manacher
```

Suppose the question says:

**"Find the longest repeated substring."** 🔁

Think:

```text
Suffix Array + LCP
```

This pattern recognition becomes valuable in interviews and competitive programming. 🚀

---

# 17. Real-World Applications 🌍

Advanced string algorithms appear in many engineering domains. 💻

## 17.1 Search Engines

Search engines process large text collections and use indexing techniques to locate matching content efficiently. 🔍

Suffix structures, inverted indexes, tokenisation and other retrieval structures solve different parts of the search problem. 📚

## 17.2 Text Editors and IDEs

Editors search for text, highlight patterns and perform code analysis. ✍️

String matching algorithms help power efficient search operations. ⚡

## 17.3 Bioinformatics

DNA sequences are represented using strings over a small alphabet. 🧬

String algorithms help identify patterns, repetitions and sequence similarities. 🔬

## 17.4 Plagiarism Detection

Document comparison systems identify matching text fragments across documents. 📄

Rolling hashes and specialised fingerprinting techniques can help locate candidate matching regions. 🔍

## 17.5 Compilers

Compilers and interpreters process source-code text using lexical analysis and other string-processing techniques. ⚙️

Pattern matching is essential when recognising tokens and language constructs. 🧠

## 17.6 Network Security

Pattern-matching systems may inspect data streams to identify known signatures. 🔐

Aho-Corasick is useful when matching many signatures against one stream. 🛡️

## 17.7 Android and Linux Engineering 🐧

String processing appears in:

- Log searching and analysis. 📄
- Configuration parsing. ⚙️
- Command-line tools. 💻
- Source-code analysis. 🧠
- Package metadata processing. 📦
- Text indexing. 🔍
- Security signature matching. 🔐

Large systems also require careful attention to character encoding, memory allocation, cache behaviour and streaming input. 💾

---

# 18. Unicode and Character Encoding 🌍

There is one important engineering detail that beginners often miss. ⚠️

A C++ `std::string` stores a sequence of `char` objects, commonly representing UTF-8 bytes when used for UTF-8 text. 🔤

A byte is not necessarily a complete human-visible character. 🧠

For example:

```text
A
```

usually occupies one byte in UTF-8. 📌

But many other Unicode characters require multiple bytes. 🌍

An emoji such as:

```text
😊
```

may occupy several UTF-8 bytes. 😭

Therefore:

```cpp
std::string text = "😊";
```

does not mean:

```text
text.size() == 1
```

The size is measured in bytes, not Unicode grapheme clusters. ⚠️

### Three Different Concepts

| Concept | Meaning |
|---|---|
| Byte | Unit stored in the UTF-8 byte sequence |
| Unicode Code Point | Abstract encoded character value |
| Grapheme Cluster | User-perceived character, which may contain multiple code points |

For basic ASCII string algorithms, byte-based processing is straightforward. 🔤

For general Unicode processing, decide whether the algorithm should operate on bytes, code points or grapheme clusters. 🧠

This decision affects indexing, matching and complexity. ⚙️

---

# 19. Correctness, Testing and Debugging 🧪

Advanced string algorithms are particularly vulnerable to indexing mistakes. 😭

Always test:

### Empty Inputs

```text
TEXT = ""
PATTERN = "A"
```

### Pattern Longer Than Text

```text
TEXT = "ABC"
PATTERN = "ABCDE"
```

### Repeated Characters

```text
TEXT = "AAAAAAAA"
PATTERN = "AAA"
```

### Overlapping Matches

```text
TEXT = "AAAAA"
PATTERN = "AA"
```

Expected starting positions:

```text
0 1 2 3
```

### Pattern Equals Text

```text
TEXT = "ABC"
PATTERN = "ABC"
```

Expected:

```text
0
```

### No Match

```text
TEXT = "ABCDEFG"
PATTERN = "XYZ"
```

Expected:

```text
No match
```

### Unicode Inputs

Test multibyte UTF-8 characters if the implementation claims Unicode-aware behaviour. 🌍

## 19.1 Differential Testing

One useful testing technique is to compare an optimised algorithm against a simple trusted implementation. 🔍

For example:

1. Generate random text and patterns. 🎲
2. Run naive matching. 🧪
3. Run KMP. ⚡
4. Compare the result positions. 🔍
5. Repeat with thousands of generated cases. 🔄

If the outputs differ, you have discovered a bug. 🐛

This is especially useful for advanced algorithms with complicated indexing logic. 🧠

---

# 20. AKTU Examination Preparation 🎓

Although this is an advanced module, several foundational concepts are important for university-level understanding. 📚

## Important Theory Questions

1. Define string matching and explain the naive algorithm. 📝
2. Explain the KMP algorithm with an example. 🔍
3. Define the LPS array and explain its construction. 📊
4. Explain the Z Algorithm and Z-box. ⚡
5. Explain Rabin-Karp using rolling hash. 🎲
6. What is a hash collision? 🔐
7. Explain Manacher's Algorithm. 🪞
8. Define suffix array and explain its construction. 📚
9. What is an LCP array? 🧮
10. Explain suffix trees and their applications. 🌳
11. Explain the Aho-Corasick algorithm. 🔎
12. Compare KMP, Rabin-Karp and Z Algorithm. ⚖️

## Important Complexity Questions

| Algorithm | Important Complexity |
|---|---|
| Naive Matching | O(nm) |
| KMP | O(n+m) |
| Z Algorithm | O(n+m) |
| Rabin-Karp | Expected O(n+m), worst O(nm) with verification |
| Manacher | O(n) |
| Prefix-Doubling Suffix Array | O(n log² n) |
| Kasai LCP | O(n) |
| Aho-Corasick | O(Lσ+n+z) with dense transitions |

### Examination Writing Strategy

For an algorithm question, present:

1. Definition. 📝
2. Main idea. 💡
3. Algorithm steps. 🔢
4. Example or diagram. 📊
5. Pseudocode or C++ implementation where requested. 💻
6. Time complexity. ⏱️
7. Space complexity. 💾
8. Applications. 🌍

---

# 21. GATE and Competitive Programming Preparation 🧠

Focus on understanding the mathematical structure of each algorithm rather than memorising source code. 📚

| Topic | Required Skill |
|---|---|
| KMP | LPS construction and fallback reasoning |
| Z Algorithm | Z-box invariants |
| Rolling Hash | Polynomial hashing and collision analysis |
| Manacher | Symmetry and palindrome radius |
| Suffix Array | Lexicographical suffix ordering |
| LCP | Kasai's linear-time construction |
| Suffix Tree | Compressed trie and suffix links |
| Aho-Corasick | Failure links and multiple-pattern matching |

### Advanced Practice Problems

1. Find all occurrences of a pattern in a text. 🔍
2. Find the longest prefix that is also a suffix. 🧮
3. Find the longest palindromic substring. 🪞
4. Find the longest repeated substring. 🔁
5. Find the longest common substring of two strings. 🧩
6. Count distinct substrings using suffix-array and LCP ideas. 📚
7. Find all occurrences of multiple patterns. 🔎
8. Detect repeated patterns using rolling hashes. 🎲
9. Find the lexicographically smallest suffix. 📊
10. Build an efficient substring-query engine. 🚀

---

# 22. Coding Problem Bank 💻

Organise your practice into the following categories. 🎯

| Category | Suggested Practice |
|---|---:|
| String Fundamentals | 10 |
| Naive Matching | 5 |
| KMP and LPS | 15 |
| Z Algorithm | 10 |
| Rolling Hash and Rabin-Karp | 10 |
| Manacher | 10 |
| Suffix Array | 15 |
| LCP and Kasai | 10 |
| Suffix Tree | 10 |
| Aho-Corasick | 10 |
| Integration Challenges | 5 |
| **Total** | **120** |

These are suggested practice targets, not a claim that every possible problem is covered. 📌

### Difficulty Distribution

| Difficulty | Focus |
|---|---|
| Easy | String fundamentals and direct matching |
| Medium | KMP, Z, hashing and palindrome problems |
| Hard | Suffix arrays, LCP and complex substring problems |
| Advanced | Suffix trees, Aho-Corasick and integrated string engines |

---

# 23. Engineering Project — Advanced String Search Engine 🔬

Now let's connect all these algorithms into one practical project. 🚀

## Project Name

**StringCore — Advanced String Processing Engine**

## Objective

Develop a reusable C++20 library that supports multiple string-processing operations. 💻

## Required Components

### Component 1 — Pattern Matcher

Implement:

- Naive Matching. 🔍
- KMP. ⚡
- Z Algorithm. 📊
- Rabin-Karp. 🎲

### Component 2 — Palindrome Engine

Implement:

- Palindrome checking. 🪞
- Longest palindromic substring. 🧠
- Manacher's Algorithm. ⚡

### Component 3 — Suffix Index

Implement:

- Suffix Array. 📚
- Prefix-Doubling Construction. 🔄
- LCP Array. 🧮
- Kasai's Algorithm. 📊
- Pattern searching using suffix-array binary search. 🔍

### Component 4 — Multiple Pattern Matcher

Implement:

- Trie. 🌳
- Failure links. 🔗
- Aho-Corasick search. 🔎
- Pattern occurrence reporting. 🎯

### Component 5 — Performance Laboratory

Measure:

- Preprocessing time. ⏱️
- Search time. ⚡
- Memory consumption. 💾
- Number of character comparisons where measurable. 🔍
- Behaviour on repeated-character inputs. 📊

## Suggested Project Interface

```cpp
class StringCore {
public:
    std::vector<int> kmpSearch(
        const std::string& text,
        const std::string& pattern
    );

    std::vector<int> zSearch(
        const std::string& text,
        const std::string& pattern
    );

    std::vector<int> rabinKarp(
        const std::string& text,
        const std::string& pattern
    );

    std::string longestPalindrome(
        const std::string& text
    );

    std::vector<int> buildSuffixArray(
        const std::string& text
    );

    std::vector<int> buildLCP(
        const std::string& text,
        const std::vector<int>& suffixArray
    );
};
```

This interface is a project-design starting point, not a complete implementation. 📌

## Suggested Test Suite

```text
StringCore Tests
│
├── Pattern Matching
│   ├── Empty Pattern
│   ├── Pattern Not Found
│   ├── Overlapping Matches
│   └── Repeated Characters
│
├── Palindrome
│   ├── Odd Length
│   ├── Even Length
│   ├── Single Character
│   └── Entire String
│
├── Suffix Array
│   ├── Repeated Characters
│   ├── Unique Characters
│   ├── Lexicographical Ordering
│   └── Empty String
│
└── Multiple Pattern Matching
    ├── One Pattern
    ├── Multiple Patterns
    ├── Nested Patterns
    └── Overlapping Matches
```

## Project Evaluation

| Component | Weight |
|---|---:|
| Algorithm Correctness | 25% |
| Complexity and Optimisation | 20% |
| Code Quality | 20% |
| Testing | 15% |
| Documentation | 10% |
| Benchmarking | 10% |

---

# 24. Thinking Skills Laboratory 🧠

Let's test whether you actually understand these algorithms. 😈

## Challenge 1 — LPS Calculation

Given:

```text
PATTERN = A B A B A
```

Find its LPS array. 🤔

**Answer:**

```text
Index: 0 1 2 3 4
LPS:   0 0 1 2 3
```

The longest proper prefix that is also a suffix grows as the pattern repeats its `ABA` structure. 🧠

## Challenge 2 — Pattern Matching

Given:

```text
TEXT    = AAAAA
PATTERN = AAA
```

Find all matching starting positions. 🔍

**Answer:**

```text
0 1 2
```

Overlapping matches must be included. 📌

## Challenge 3 — Palindrome Detection

Given:

```text
STRING = ABBA
```

Is it a palindrome? 🪞

**Answer:**

Yes, because reversing it produces the same string. 🎯

```text
ABBA = ABBA
```

## Challenge 4 — Suffix Array

Construct the suffix array for:

```text
S = CAB
```

Suffixes:

```text
0 → CAB
1 → AB
2 → B
```

Sorted:

```text
AB  → 1
B   → 2
CAB → 0
```

Answer:

```text
[1, 2, 0]
```

## Challenge 5 — Aho-Corasick

Suppose the pattern collection is:

```text
HE
SHE
HERS
```

Why is a trie useful? 🤔

**Answer:**

The patterns share the suffix or prefix structure that can be represented using common trie paths where applicable, and failure links help the matcher transition between useful states without restarting. 🔗

## Challenge 6 — Hash Collision

Two different strings have the same hash. 🔐

Can we conclude that they are equal? 🤔

**Answer:**

No. ❌

A hash collision means the hash function mapped two different strings to the same value. ⚠️

For exact equality, verify the original characters or use another exact comparison mechanism. 🔍

---

# 25. Mini Assessment 📝

### Q1

Which algorithm uses the LPS array? 🔍

A. Manacher  
B. KMP  
C. Aho-Corasick  
D. Suffix Array

### Q2

What does the Z value represent? 📊

A. Number of distinct characters  
B. Longest common prefix with the original string prefix  
C. Number of suffixes  
D. Length of the longest palindrome

### Q3

Which algorithm finds the longest palindromic substring in linear time? 🪞

A. KMP  
B. Rabin-Karp  
C. Manacher  
D. Aho-Corasick

### Q4

What does a suffix array store? 📚

A. Every substring as a separate object  
B. Starting positions of suffixes in sorted order  
C. Only the longest suffix  
D. Hash values of characters

### Q5

Which algorithm is designed for multiple-pattern matching? 🔎

A. Aho-Corasick  
B. Manacher  
C. Binary Search  
D. Heap Sort

### Q6

What is the construction complexity of the prefix-doubling suffix-array implementation in this module? 📊

A. O(n)  
B. O(n log n)  
C. O(n log² n)  
D. O(n²)

### Q7

What is the purpose of failure links in Aho-Corasick? 🔗

A. Delete patterns  
B. Continue matching from the longest useful suffix state  
C. Sort patterns  
D. Reverse the input text

### Answer Key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | C |
| Q4 | B |
| Q5 | A |
| Q6 | C |
| Q7 | B |

---

# 26. Module 32 Completion Checklist ✅

## Conceptual Understanding

- [ ] Understand strings, prefixes and suffixes.
- [ ] Distinguish substrings from subsequences.
- [ ] Understand lexicographical ordering.
- [ ] Understand single-pattern and multiple-pattern matching.
- [ ] Understand the purpose of advanced string structures.

## Pattern Matching

- [ ] Implement naive string matching.
- [ ] Construct the LPS array.
- [ ] Implement KMP.
- [ ] Understand Z-box boundaries.
- [ ] Implement the Z Algorithm.
- [ ] Understand Rabin-Karp.
- [ ] Understand rolling hashes and collisions.

## Palindrome Algorithms

- [ ] Understand odd and even palindromes.
- [ ] Understand transformed strings.
- [ ] Understand palindrome radius.
- [ ] Implement Manacher's Algorithm.

## Suffix Structures

- [ ] Generate suffixes.
- [ ] Understand lexicographical suffix sorting.
- [ ] Construct a suffix array.
- [ ] Understand prefix doubling.
- [ ] Construct an LCP array.
- [ ] Implement Kasai's Algorithm.
- [ ] Understand compressed suffix trees.
- [ ] Understand Ukkonen's construction principles.

## Multiple Pattern Matching

- [ ] Understand tries.
- [ ] Understand failure links.
- [ ] Construct an Aho-Corasick automaton.
- [ ] Implement multiple-pattern matching.
- [ ] Analyse output-sensitive complexity.

## Engineering

- [ ] Complete StringCore.
- [ ] Write automated tests.
- [ ] Perform differential testing.
- [ ] Benchmark the algorithms.
- [ ] Document complexity and assumptions.
- [ ] Understand Unicode-related limitations.

---

# 27. Final Mental Model 🧠

Let's compress the entire module into one visual map. 🚀

```text
                   ADVANCED STRINGS
                         |
       +-----------------+------------------+
       |                 |                  |
       v                 v                  v
   MATCHING          PALINDROMES        SUFFIXES
       |                 |                  |
   +---+---+             |              +---+---+
   |   |   |             |              |       |
  KMP  Z  R-K          Manacher      Suffix   Suffix
                                    Array     Tree
       |
       v
 MULTIPLE PATTERNS
       |
       v
 AHO-CORASICK
       |
       v
 ADVANCED SEARCH ENGINE
```

### Remember the Main Algorithms

| Algorithm | One-Line Mental Model |
|---|---|
| KMP | Reuse prefix-suffix information after a mismatch |
| Z Algorithm | Compare every position with the original prefix efficiently |
| Rabin-Karp | Compare numerical fingerprints of strings |
| Manacher | Reuse palindrome symmetry to find the longest palindrome |
| Suffix Array | Sort all suffixes using their starting positions |
| Kasai | Build adjacent suffix LCP values efficiently |
| Suffix Tree | Store all suffixes in a compressed trie |
| Aho-Corasick | Search many patterns using one trie and failure links |

The most important shift in thinking is this:

**A beginner compares characters repeatedly, while an advanced algorithm designer discovers and reuses structure that has already been computed.** 🧠

That is the real power of advanced string algorithms. 🚀

---

# Module 32 — Advanced String Algorithms 🔤

**Stage:** VII — Advanced Concepts  
**Track:** Advanced Algorithmic Concepts  
**Next Module:** Module 33 — Advanced Tree Algorithms 🌳

> **Your next engineering challenge:** Build systems that understand the structure of text instead of repeatedly reading the same characters. 🚀
