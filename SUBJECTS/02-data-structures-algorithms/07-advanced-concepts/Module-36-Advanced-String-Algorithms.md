# Module 36 — Advanced String Algorithms 🔤

> **Teaching computers to understand, search, compare and process sequences of characters efficiently.**

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 36 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Arrays, Strings, Hashing, Recursion, Trees, Sorting and Complexity Analysis |
| Main Focus | Pattern Matching, String Indexing, Suffix Structures, Palindromes and Advanced Text Processing |

---

# 0. Welcome to the World of Advanced String Algorithms 🧠

Imagine opening a 500-page book and searching for a particular sentence. 📖

You type:

```text
"computer science"
```

The computer must find where this sequence of characters occurs inside a much larger sequence of text. 🔍

Now imagine searching through:

- Millions of documents. 📚
- Source-code repositories. 💻
- DNA sequences. 🧬
- Search-engine indexes. 🌐
- Large log files. 📊
- Text messages and conversations. 💬

Searching character by character without a clever strategy can become expensive. 😭

This is why advanced string algorithms exist. 🚀

## 0.1 What Is a String?

A string is a sequence of characters. 🔤

Example:

```text
"HELLO"
```

Its characters are:

```text
Index:    0   1   2   3   4
          |   |   |   |   |
String:   H   E   L   L   O
```

A string can be treated as an array of characters. 🧠

In C++:

```cpp
std::string text = "HELLO";
```

## 0.2 What Makes String Algorithms Special?

Suppose we have:

```text
Text:     ABABCABAB
Pattern:  ABAB
```

We want to find every position where the pattern occurs. 🔍

A straightforward algorithm repeatedly compares characters. 🐢

An advanced algorithm remembers useful information from previous comparisons. ⚡

That is the central idea of this module. ❤️

## 0.3 Learning Map

```text
                 ADVANCED STRING ALGORITHMS
                            |
          +-----------------+-----------------+
          |                 |                 |
          v                 v                 v
      MATCHING           STRUCTURES        MATHEMATICS
          |                 |                 |
          v                 v                 v
      KMP               Trie              String Hashing
      Z Algorithm       Suffix Array       Prefix Function
      Aho-Corasick      Suffix Tree        Z Function
          |                 |                 |
          +-----------------+-----------------+
                            |
                            v
                     SPECIAL PATTERNS
                            |
                +-----------+-----------+
                |           |           |
                v           v           v
             Manacher   Palindromes   LCP
```

---

# 1. Mathematical Foundations of Strings 📐

Before learning algorithms, understand the mathematical language used to describe strings. 🧠

## 1.1 Length of a String

The length of a string is the number of characters it contains. 🔢

Example:

```text
String = "APPLE"
```

Therefore:

\[
|S|=5
\]

Here, \(|S|\) means the length of string \(S\). 📌

## 1.2 Prefix

A prefix is a sequence of characters starting from the beginning of a string. 🔤

Consider:

```text
STRING = "COMPUTER"
```

Its prefixes include:

```text
C
CO
COM
COMP
COMPU
COMPUT
COMPUTE
COMPUTER
```

The empty string is also conventionally considered a prefix. 🧠

## 1.3 Suffix

A suffix is a sequence of characters ending at the end of a string. 🔤

For:

```text
STRING = "COMPUTER"
```

Its suffixes include:

```text
R
ER
TER
UTER
PUTER
MPUTER
OMPUTER
COMPUTER
```

## 1.4 Substring

A substring is a continuous sequence of characters inside a string. 📍

Example:

```text
STRING = "COMPUTER"
```

Valid substrings:

```text
COMP
PUT
TER
COMPUTER
```

But:

```text
COT
```

is not a substring because its characters are not consecutive. ⚠️

## 1.5 Subsequence

A subsequence is created by deleting zero or more characters without changing the relative order of the remaining characters. 🔄

Example:

```text
STRING = "COMPUTER"
```

The sequence:

```text
COT
```

is a subsequence because C, O and T appear in the original order. ✅

However, it is not a substring. ❌

### Important Difference

| Concept | Characters Must Be Consecutive? |
|---|---|
| Prefix | Yes, starting from index 0 |
| Suffix | Yes, ending at the final index |
| Substring | Yes |
| Subsequence | No |

## 1.6 Lexicographical Ordering

Lexicographical ordering is similar to dictionary ordering. 📚

Example:

```text
APPLE
APPLICATION
BANANA
CAT
```

Strings are compared character by character until a difference appears. 🔍

In C++, `std::string` comparison follows lexicographical ordering based on character values. 📌

## 1.7 Alphabet and Character Set

An alphabet is the collection of symbols that may appear in a string. 🔤

Example:

\[
\Sigma=\{A,B,C,D\}
\]

A string over this alphabet might be:

```text
ABACDB
```

The alphabet size is:

\[
|\Sigma|=4
\]

Many string algorithms use the alphabet size when calculating memory or time complexity. 📊

---

# 2. String Matching — Finding a Pattern Inside Text 🔍

String matching is the process of finding occurrences of a pattern inside a larger text. 🧠

Suppose:

```text
Text:     ABABCABAB
Pattern:  ABAB
```

The task is to identify every valid starting position. 🎯

## 2.1 Naive String Matching

The simplest approach compares the pattern at every possible starting position. 🐢

Example:

```text
Text:     A B A B C A B A B
Pattern:  A B A B
```

At index 0:

```text
A B A B C A B A B
A B A B
```

All four characters match. ✅

At index 1:

```text
A B A B C A B A B
  A B A B
```

The first character does not match. ❌

Continue until every valid position has been checked. 🔍

### C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> naiveSearch(
    const std::string& text,
    const std::string& pattern
) {
    std::vector<int> positions;

    int n = static_cast<int>(text.size());
    int m = static_cast<int>(pattern.size());

    if (m == 0) {
        return positions;
    }

    for (int i = 0; i + m <= n; ++i) {
        int j = 0;

        while (
            j < m &&
            text[i + j] == pattern[j]
        ) {
            ++j;
        }

        if (j == m) {
            positions.push_back(i);
        }
    }

    return positions;
}

int main() {
    std::string text = "ABABCABAB";
    std::string pattern = "ABAB";

    auto result = naiveSearch(text, pattern);

    for (int index : result) {
        std::cout << index << " ";
    }
}
```

Output:

```text
0 5
```

### Complexity

Let:

- \(N\) = text length. 🔢
- \(M\) = pattern length. 🔢

Worst-case time complexity:

\[
\boxed{O(NM)}
\]

Auxiliary space, excluding the returned positions:

\[
O(1)
\]

This approach is simple but can repeat many comparisons. ⚠️

---

# 3. Prefix Function — The Foundation of KMP 🧩

Now we learn one of the most important ideas in advanced string matching. 🚀

Imagine comparing two strings and discovering that part of the pattern already matches the beginning of itself. 🧠

Can we reuse that information instead of starting from zero? 🤔

YES. 😭

That is the idea behind the prefix function. ❤️

## 3.1 What Is the Prefix Function?

For every position \(i\), define:

\[
\pi[i]
\]

as the length of the longest proper prefix of the substring \(S[0\ldots i]\) that is also its suffix. 📐

Let's break down that sentence. 🧠

- Prefix starts from the beginning. 📍
- Suffix ends at the end. 📍
- Proper means the entire string itself is not allowed. 🚫
- We want the longest sequence appearing in both positions. 🎯

## 3.2 Example

Consider:

```text
S = "ABABC"
```

For the prefix ending at index 3:

```text
ABAB
```

Its prefixes:

```text
A
AB
ABA
```

Its proper suffixes:

```text
B
AB
BAB
```

The longest common prefix and suffix is:

```text
AB
```

Therefore:

\[
\pi[3]=2
\]

## 3.3 Complete Prefix Function Table

For:

```text
S = "ABABCABAB"
```

| Index | Character | Prefix Ending Here | Prefix Function |
|---:|---|---|---:|
| 0 | A | A | 0 |
| 1 | B | AB | 0 |
| 2 | A | ABA | 1 |
| 3 | B | ABAB | 2 |
| 4 | C | ABABC | 0 |
| 5 | A | ABABCA | 1 |
| 6 | B | ABABCAB | 2 |
| 7 | A | ABABCABA | 3 |
| 8 | B | ABABCABAB | 4 |

Thus:

```text
Prefix Function:

[0, 0, 1, 2, 0, 1, 2, 3, 4]
```

## 3.4 Visual Understanding

```text
String: A B A B C A B A B
Index:  0 1 2 3 4 5 6 7 8

At index 8:

A B A B C A B A B
|-------|       |
    ABAB        |
        |-------|
           ABAB
```

The longest proper prefix matching the suffix is:

```text
ABAB
```

Its length is 4. 🎯

## 3.5 C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> prefixFunction(
    const std::string& s
) {
    int n = static_cast<int>(s.size());

    std::vector<int> pi(n, 0);

    for (int i = 1; i < n; ++i) {
        int j = pi[i - 1];

        while (
            j > 0 &&
            s[i] != s[j]
        ) {
            j = pi[j - 1];
        }

        if (s[i] == s[j]) {
            ++j;
        }

        pi[i] = j;
    }

    return pi;
}

int main() {
    std::string s = "ABABCABAB";

    auto pi = prefixFunction(s);

    for (int x : pi) {
        std::cout << x << " ";
    }
}
```

Output:

```text
0 0 1 2 0 1 2 3 4
```

Complexity:

\[
\boxed{O(N)\text{ time}}
\]

\[
\boxed{O(N)\text{ space}}
\]

The fallback operation:

```cpp
j = pi[j - 1];
```

is the heart of this algorithm. ❤️

---

# 4. KMP Algorithm — Knuth-Morris-Pratt 🔍

Now combine the prefix function with pattern matching. 🚀

KMP stands for:

- Knuth. 👨‍💻
- Morris. 👨‍💻
- Pratt. 👨‍💻

It searches for a pattern without repeatedly examining characters that have already been matched. 🧠

## 4.1 The Problem

Consider:

```text
Text:     ABABABAC
Pattern:  ABABAC
```

Suppose we have already matched:

```text
ABABA
```

Then the next character mismatches. 😭

A naive algorithm might move forward and restart comparisons. 🐢

KMP asks:

**How much of the already matched prefix can still be useful?** 🤔

The prefix function tells us. 🎯

## 4.2 KMP Visualisation

Imagine the pattern as a train moving across the text. 🚆

When one carriage mismatches, we do not send the entire train back to the beginning. 😭

We reposition it so that an already matching prefix aligns with a suffix of the matched portion. 🔄

```text
Previously Matched:

A B A B A
|       |
A B A B A

Mismatch occurs

Reuse:

A B A B A
      A B A C
```

The exact shift is determined by the prefix function. 🧠

## 4.3 KMP Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>

std::vector<int> prefixFunction(
    const std::string& pattern
) {
    int m = static_cast<int>(pattern.size());

    std::vector<int> pi(m, 0);

    for (int i = 1; i < m; ++i) {
        int j = pi[i - 1];

        while (
            j > 0 &&
            pattern[i] != pattern[j]
        ) {
            j = pi[j - 1];
        }

        if (pattern[i] == pattern[j]) {
            ++j;
        }

        pi[i] = j;
    }

    return pi;
}

std::vector<int> kmpSearch(
    const std::string& text,
    const std::string& pattern
) {
    std::vector<int> result;

    if (pattern.empty()) {
        return result;
    }

    int n = static_cast<int>(text.size());
    int m = static_cast<int>(pattern.size());

    std::vector<int> pi =
        prefixFunction(pattern);

    int j = 0;

    for (int i = 0; i < n; ++i) {
        while (
            j > 0 &&
            text[i] != pattern[j]
        ) {
            j = pi[j - 1];
        }

        if (text[i] == pattern[j]) {
            ++j;
        }

        if (j == m) {
            result.push_back(i - m + 1);

            j = pi[j - 1];
        }
    }

    return result;
}

int main() {
    std::string text = "ABABCABAB";
    std::string pattern = "ABAB";

    auto positions = kmpSearch(text, pattern);

    for (int x : positions) {
        std::cout << x << " ";
    }
}
```

Output:

```text
0 5
```

## 4.4 Why Does KMP Work?

KMP maintains the invariant that \(j\) represents the number of pattern characters currently matched. 🧠

When a mismatch occurs, the prefix function identifies the longest shorter prefix that could still match the suffix of the already matched portion. 📐

This avoids comparing the same text characters repeatedly from scratch. ⚡

## 4.5 Complexity

Prefix function construction:

\[
O(M)
\]

Pattern search:

\[
O(N)
\]

Total:

\[
\boxed{O(N+M)}
\]

Auxiliary space:

\[
\boxed{O(M)}
\]

## 4.6 Applications

- Text editors. 📝
- Search tools. 🔍
- Pattern detection. 📊
- DNA sequence matching. 🧬
- Log analysis. 📁

---

# 5. Z Algorithm — Matching Against the Beginning of a String ⚡

The Z Algorithm is another powerful linear-time string technique. 🚀

Instead of asking about prefixes and suffixes, it calculates how much of the string beginning at each position matches the prefix of the entire string. 🧠

## 5.1 Definition

For a string \(S\), define:

\[
Z[i]
\]

as the length of the longest substring starting at index \(i\) that matches a prefix of \(S\). 📐

Conventionally:

\[
Z[0]=0
\]

## 5.2 Example

Consider:

```text
S = "ABABAB"
```

At index 2:

```text
Original Prefix: A B A B A B
Substring:           A B A B
```

The substring beginning at index 2 matches the first four characters. 🎯

Therefore:

\[
Z[2]=4
\]

## 5.3 Z-Box

The algorithm maintains a matching interval:

\[
[L,R]
\]

called the Z-box. 📦

It represents a substring matching the prefix of the original string. 🧠

```text
String:

A B A B A B C

      |-------|
      L       R
```

When the next index lies inside the Z-box, previous matching information can be reused. 🔄

When it lies outside, we compare characters directly. 🔍

## 5.4 C++20 Implementation

```cpp
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

std::vector<int> zFunction(
    const std::string& s
) {
    int n = static_cast<int>(s.size());

    std::vector<int> z(n, 0);

    int left = 0;
    int right = 0;

    for (int i = 1; i < n; ++i) {
        if (i <= right) {
            z[i] = std::min(
                right - i + 1,
                z[i - left]
            );
        }

        while (
            i + z[i] < n &&
            s[z[i]] == s[i + z[i]]
        ) {
            ++z[i];
        }

        if (i + z[i] - 1 > right) {
            left = i;
            right = i + z[i] - 1;
        }
    }

    return z;
}

int main() {
    std::string s = "ABABAB";

    auto z = zFunction(s);

    for (int x : z) {
        std::cout << x << " ";
    }
}
```

Output:

```text
0 0 4 0 2 0
```

## 5.5 Pattern Matching Using Z

To find pattern \(P\) in text \(T\), construct:

```text
P + separator + T
```

Example:

```text
Pattern: AB
Text:    ABABAC

Combined:

AB#ABABAC
```

Choose a separator that cannot occur in either input. 🔒

Whenever:

\[
Z[i]=|P|
\]

the pattern occurs at the corresponding position in the text. 🎯

## 5.6 Complexity

\[
\boxed{O(N)}
\]

for Z-function construction on a string of length \(N\). ⚡

Pattern matching takes:

\[
O(|P|+|T|)
\]

time. 🚀

---

# 6. Aho-Corasick — Searching Many Patterns Together 🕸️

Imagine searching for 10,000 different words inside one huge document. 😭

Running KMP independently for every word may perform unnecessary repeated work. ⚠️

Aho-Corasick solves the multiple-pattern matching problem using a Trie and failure links. 🚀

## 6.1 The Main Idea

Suppose our dictionary contains:

```text
HE
SHE
HIS
HERS
```

We want to find every occurrence of these patterns inside a text. 🔍

Instead of building four unrelated search processes, organise all patterns in one Trie. 🌳

## 6.2 Trie Visualisation

```text
                 ROOT
                /    \
               H      S
              /        \
             E          H
            /            \
           R              E
          /                \
         S                  ...
```

Shared prefixes use shared paths. 🔗

## 6.3 Failure Links

Suppose the current Trie path cannot continue because the next character does not match. 😭

Instead of restarting at the root every time, use a failure link to move to the longest useful suffix that is also a Trie prefix. 🔄

This resembles KMP's fallback logic, but works across multiple patterns. 🧠

## 6.4 Core Components

An Aho-Corasick automaton contains:

1. Trie transitions. 🌳
2. Failure links. 🔗
3. Output information. 📦
4. Breadth-first construction. 🚶

## 6.5 High-Level Construction

```text
Insert all patterns
       |
       v
Build Trie
       |
       v
Initialize Root Children
       |
       v
Run BFS
       |
       v
Calculate Failure Links
       |
       v
Search Text
       |
       v
Report Matches
```

## 6.6 Complexity

Let:

- \(S\) = total length of all patterns. 🔢
- \(N\) = text length. 🔢
- \(Z\) = number of reported matches. 🔢

With suitable transition representation, a common complexity bound is:

\[
\boxed{O(S+N+Z)}
\]

The exact transition cost depends on the alphabet and implementation. 📌

## 6.7 Applications

- Spam detection. 📩
- Antivirus signature scanning. 🛡️
- Content filtering. 🔍
- Multiple keyword detection. 📚
- Network traffic inspection. 🌐

---

# 7. Rolling Hash — Comparing Strings Using Numbers 🔢

Imagine comparing two strings of one million characters. 😭

Directly comparing every character can be expensive. ⚠️

What if we convert a string into a numerical fingerprint? 🤔

That is the intuition behind string hashing. 🧠

## 7.1 Basic Idea

A string is converted into a number using a polynomial expression. 📐

For example:

```text
ABC
```

Assign numerical values:

```text
A = 1
B = 2
C = 3
```

A polynomial hash can be written as:

\[
H(S)=
(s_0p^{n-1}
+s_1p^{n-2}
+\cdots+s_{n-1})
\bmod M
\]

Where:

- \(p\) is a chosen base. 🔢
- \(M\) is a modulus. 📐
- \(s_i\) represents the numerical value of a character. 🔤

## 7.2 Why Use Modulo?

Numbers grow extremely quickly when repeatedly multiplied. 😭

Modulo keeps the result inside a manageable range. 📦

\[
H(S)\bmod M
\]

## 7.3 Rolling Hash

A rolling hash allows us to move a fixed-size window across text while updating the hash efficiently. 🔄

Suppose:

```text
Text: ABCDEFG
Window: ABC
```

Move the window:

```text
ABC → BCD
```

Instead of recomputing the entire hash, remove the contribution of A and add D. ⚡

## 7.4 Polynomial Rolling Hash

A common recurrence is:

\[
H_{i+1}
=
(H_i\cdot p+c_{i+1})\bmod M
\]

The exact indexing convention determines whether the first character is incorporated separately. 📌

## 7.5 C++20 Implementation — Prefix Hash

```cpp
#include <iostream>
#include <string>
#include <vector>

class StringHash {
private:
    static constexpr long long MOD =
        1'000'000'007LL;

    static constexpr long long BASE = 31;

    std::vector<long long> prefix;
    std::vector<long long> power;

public:
    explicit StringHash(const std::string& s) {
        int n = static_cast<int>(s.size());

        prefix.assign(n + 1, 0);
        power.assign(n + 1, 1);

        for (int i = 0; i < n; ++i) {
            long long value = s[i] - 'a' + 1;

            prefix[i + 1] =
                (prefix[i] * BASE + value) % MOD;

            power[i + 1] =
                (power[i] * BASE) % MOD;
        }
    }

    long long getHash(int left, int right) const {
        long long result =
            (
                prefix[right + 1]
                -
                prefix[left] * power[right - left + 1]
                % MOD
                +
                MOD
            ) % MOD;

        return result;
    }
};

int main() {
    StringHash hash("abracadabra");

    std::cout << hash.getHash(0, 2) << '\n';
    std::cout << hash.getHash(7, 9) << '\n';
}
```

The selected substrings are both:

```text
"abr"
```

Therefore their hashes match. 🎯

## 7.6 Hash Collisions

Two different strings can produce the same hash value. ⚠️

This is called a collision. 🧠

Therefore:

\[
H(A)=H(B)
\]

does not mathematically guarantee:

\[
A=B
\]

For important applications, use suitable collision mitigation, such as two independent moduli, and verify actual characters when correctness requires certainty. 🛡️

## 7.7 Applications

- Substring comparison. 🔍
- Duplicate detection. 📚
- Rabin-Karp matching. 🎯
- Plagiarism detection. 📝
- Competitive programming. 🏆

---

# 8. Trie — Prefix-Based String Storage 🌳

A Trie is a tree-like data structure used to store strings by their prefixes. 🔤

Imagine a dictionary containing:

```text
CAT
CAR
CARE
CARD
DOG
```

Rather than storing every word as an unrelated sequence, share common prefixes. 🔗

## 8.1 Visualisation

```text
                    ROOT
                   /    \
                  C      D
                  |      |
                  A      O
                 / \     |
                T   R    G
                    |
                    E
```

Words sharing the same prefix share part of the tree. 🌳

## 8.2 Important Properties

- Each edge represents a character. 🔤
- A path represents a prefix. 🛤️
- Terminal markers indicate complete words. 🎯
- A prefix is not necessarily a complete word. ⚠️

## 8.3 Complexity

For a word of length \(L\):

| Operation | Complexity |
|---|---:|
| Insert | O(L) |
| Search | O(L) |
| Prefix Search | O(L) |
| Delete | O(L), excluding implementation-dependent cleanup costs |

## 8.4 Applications

- Autocomplete. ⌨️
- Dictionary search. 📚
- Spell checking. ✍️
- Prefix filtering. 🔍
- Command completion. 💻

A Trie is an important bridge between basic string algorithms and more advanced structures such as Aho-Corasick and suffix trees. 🌉

---

# 9. Suffix Array — Organising Every Suffix 📚

Now we enter a more advanced concept. 😭

Imagine taking a string and generating every suffix. 🧠

For:

```text
BANANA
```

The suffixes are:

| Starting Index | Suffix |
|---:|---|
| 0 | BANANA |
| 1 | ANANA |
| 2 | NANA |
| 3 | ANA |
| 4 | NA |
| 5 | A |

A Suffix Array stores the starting positions of these suffixes after sorting them lexicographically. 🔤

## 9.1 Sorted Suffixes

```text
A       → 5
ANA     → 3
ANANA   → 1
BANANA  → 0
NA      → 4
NANA    → 2
```

Therefore:

\[
\boxed{SA=[5,3,1,0,4,2]}
\]

## 9.2 Why Is This Useful?

All suffixes beginning with a particular pattern appear consecutively in lexicographical order. 📚

This makes binary-search-based pattern lookup possible. 🔍

## 9.3 Basic Construction

A simple educational implementation sorts all suffix starting positions using a string comparator. 🧠

```cpp
#include <iostream>
#include <vector>
#include <string>
#include <numeric>
#include <algorithm>

std::vector<int> buildSuffixArray(
    const std::string& s
) {
    int n = static_cast<int>(s.size());

    std::vector<int> sa(n);

    std::iota(sa.begin(), sa.end(), 0);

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

    auto sa = buildSuffixArray(s);

    for (int x : sa) {
        std::cout << x << " ";
    }
}
```

Output:

```text
5 3 1 0 4 2
```

This is a straightforward teaching implementation, not an optimal suffix-array construction algorithm. ⚠️

Creating temporary suffix strings and repeatedly comparing them can be expensive. 🐢

## 9.4 Efficient Construction — Doubling Technique

A common efficient approach repeatedly sorts suffixes according to progressively longer prefixes. 🔄

Initially, sort by one character. 🔤

Then sort by two-character blocks. 📦

Then four-character blocks. 📚

Then eight-character blocks. 🚀

The length approximately doubles each round. 🧠

```text
1 → 2 → 4 → 8 → 16 → ...
```

The standard doubling approach can achieve:

\[
O(N\log N)
\]

time with suitable sorting and ranking implementation. 📊

## 9.5 Applications

- Substring search. 🔍
- Longest repeated substring. 🏆
- Text indexing. 📚
- Compression-related algorithms. 📦
- DNA sequence analysis. 🧬

---

# 10. LCP Array — Longest Common Prefix Between Neighbouring Suffixes 🔗

A Suffix Array sorts suffixes. 📚

But we can extract even more information by calculating how many initial characters neighbouring suffixes share. 🧠

That is the purpose of the LCP Array. 🚀

LCP means Longest Common Prefix. 🔤

## 10.1 Example

Consider:

```text
BANANA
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

Compare neighbouring suffixes:

| First Suffix | Second Suffix | LCP |
|---|---|---:|
| A | ANA | 1 |
| ANA | ANANA | 3 |
| ANANA | BANANA | 0 |
| BANANA | NA | 0 |
| NA | NANA | 2 |

Therefore:

```text
LCP = [1, 3, 0, 0, 2]
```

## 10.2 Kasai's Algorithm

Kasai's Algorithm constructs the LCP array from the original string and its Suffix Array in linear time. ⚡

Its key observation is that the LCP information between neighbouring suffixes can be reused as we move between starting positions. 🔄

The algorithm maintains a variable \(k\) representing the current common-prefix length. 🧠

After processing one suffix, the useful lower bound for the next comparison decreases by at most one. 📉

## 10.3 Complexity

Given a Suffix Array:

\[
\boxed{O(N)}
\]

time and:

\[
\boxed{O(N)}
\]

space. 📊

## 10.4 Applications

- Longest repeated substring. 🔁
- Distinct substring counting. 🔢
- Pattern search. 🔍
- Text analytics. 📚

---

# 11. Suffix Tree — A Compressed Tree of Suffixes 🌳

A Suffix Tree is a compressed Trie containing all suffixes of a string. 🧬

Instead of storing every suffix separately, common paths are compressed into longer edge labels. 🔗

## 11.1 Basic Idea

Consider:

```text
BANANA
```

Its suffixes:

```text
BANANA
ANANA
NANA
ANA
NA
A
```

A Trie could store these suffixes, but it might contain many unnecessary intermediate nodes. 📦

A Suffix Tree compresses chains of single-child nodes. 🌳

## 11.2 Why Compress?

Imagine:

```text
A → B → C → D → E
```

If these nodes do not branch, we can represent the path using one edge:

```text
ABCDE
```

This reduces structural overhead. ⚡

## 11.3 Important Applications

- Fast substring searching. 🔍
- Longest repeated substring. 🏆
- Longest common substring. 🔗
- Biological sequence analysis. 🧬
- Text indexing. 📚

## 11.4 Construction

Ukkonen's algorithm constructs a Suffix Tree online in linear time under the standard assumptions and suitable implementation. 🚀

Its concepts include:

- Active point. 📍
- Suffix links. 🔗
- Edge splitting. ✂️
- Implicit suffix trees. 🌳
- Rule-based extension. 🔄

This is a substantial advanced topic and should be studied after understanding suffix arrays and LCP. 🧠

---

# 12. Manacher's Algorithm — Finding Palindromes in Linear Time 🪞

A palindrome reads the same forward and backward. ❤️

Examples:

```text
MADAM
LEVEL
RACECAR
```

Now imagine finding the longest palindromic substring in a very long string. 🔍

A straightforward centre-expansion method can take:

\[
O(N^2)
\]

in the worst case. ⚠️

Manacher's Algorithm solves the problem in:

\[
\boxed{O(N)}
\]

time. 🚀

## 12.1 Palindrome Centre

Every palindrome has a centre. 🎯

For an odd-length palindrome:

```text
R A C E C A R
      ^
    Centre
```

For an even-length palindrome:

```text
A B B A
  ^ ^
Centre Between Characters
```

Manacher's Algorithm handles both using a transformed representation or separate radius arrays. 🧠

## 12.2 Transformed String

Insert separators between characters. 🔄

Example:

```text
Original:

A B B A

Transformed:

# A # B # B # A #
```

This allows odd- and even-length palindromes to be handled uniformly. 🎯

A special separator must not collide with the original input alphabet, or the implementation must handle that possibility explicitly. ⚠️

## 12.3 Radius Array

Define:

\[
P[i]
\]

as the palindrome radius around transformed position \(i\), according to the chosen indexing convention. 📐

The algorithm maintains the rightmost palindrome discovered so far. 🧠

If a new position falls inside that palindrome, previously computed information can be reused. 🔄

This is the key to linear complexity. ⚡

## 12.4 Applications

- Longest palindromic substring. 🏆
- Text analysis. 📚
- Pattern recognition. 🔍
- Competitive programming. 💻

---

# 13. Longest Common Prefix and Longest Common Substring 🔗

These are two different problems that are easy to confuse. ⚠️

## 13.1 Longest Common Prefix

Given:

```text
APPLE
APPLICATION
APPLY
```

The common prefix is:

```text
APP
```

Therefore:

\[
LCP=\text{"APP"}
\]

This is useful in:

- Autocomplete. ⌨️
- Dictionary organisation. 📚
- Trie applications. 🌳

## 13.2 Longest Common Substring

Given:

```text
String A: ABCDE
String B: XBCDY
```

The longest common substring is:

```text
BCD
```

Characters must be consecutive in both strings. 📌

## 13.3 Longest Common Subsequence

Now compare:

```text
String A: ABCDE
String B: AXCYD
```

One common subsequence is:

```text
ACD
```

Characters need not be consecutive, but their relative order must remain the same. 🔄

## 13.4 Comparison

| Problem | Consecutive Characters Required? |
|---|---|
| Common Prefix | Yes, from the beginning |
| Common Substring | Yes |
| Common Subsequence | No |

## 13.5 Algorithms

| Problem | Common Techniques |
|---|---|
| Longest Common Prefix | Direct comparison, Trie |
| Longest Common Substring | DP, Suffix Array |
| Longest Common Subsequence | Dynamic Programming |
| Longest Common Substring of Multiple Strings | Suffix structures and specialised algorithms |

---

# 14. Advanced String Hashing and Rabin-Karp 🎯

Rabin-Karp combines rolling hashes with pattern matching. 🔍

Instead of comparing every possible substring character by character, calculate a hash for the pattern and each candidate window. 🔢

If the hashes differ, the strings definitely differ. 🚫

If the hashes match, verify the characters when exact correctness is required. 🛡️

## 14.1 Basic Workflow

```text
Calculate Pattern Hash
          |
          v
Calculate First Window Hash
          |
          v
Compare Hashes
          |
     +----+----+
     |         |
 Different   Equal
     |         |
     v         v
   Skip      Verify
               |
               v
            Report
```

## 14.2 Complexity

Expected performance can be efficient with a suitable hash design. ⚡

However, collisions can lead to extra character comparisons. ⚠️

Worst-case performance can therefore degrade. 📉

## 14.3 Important Security Note

Polynomial rolling hashes are useful algorithmic fingerprints, not cryptographic security primitives. 🔐

Do not use them as password hashes or authentication mechanisms. 🛡️

---

# 15. Advanced String Algorithms in Real Systems 🌍

String algorithms are not only competitive-programming tricks. 💻

They are foundational techniques used across software systems. 🚀

## 15.1 Search Engines

Search engines must locate text patterns in large collections of documents. 🌐

Suffix structures, indexing methods, tries and hashing ideas can help support efficient retrieval. 🔍

## 15.2 Compilers

Compilers process source-code characters and tokens. 🧑‍💻

String processing supports:

- Lexical analysis. 🔤
- Token recognition. 🧩
- Identifier handling. 🏷️
- Keyword detection. 📚

## 15.3 DNA Analysis

DNA is represented using a small alphabet:

\[
\{A,C,G,T\}
\]

String algorithms help identify patterns in biological sequences. 🧬

## 15.4 Text Editors

Text editors need to support:

- Search. 🔍
- Find and replace. 🔄
- Syntax highlighting. 🎨
- Autocomplete. ⌨️
- Word indexing. 📚

## 15.5 Log Processing

Large applications generate huge log files. 📊

Pattern matching can identify errors, warnings and suspicious sequences. 🚨

## 15.6 Linux and Systems Engineering

String processing is important in:

- Shell utilities. 🐧
- Configuration parsing. ⚙️
- File-path processing. 📁
- Command interpreters. 💻
- Search utilities. 🔍
- Protocol parsing. 🌐

For Android and Linux development, efficient parsing and text handling are especially useful in build tools, system services, logs and configuration processing. 📱

---

# 16. UTF-8, Unicode and Real-World String Engineering 🌍

This section is extremely important because real-world text is not always simple ASCII. ⚠️

## 16.1 ASCII

ASCII represents a limited set of characters using numerical codes. 🔢

For example:

```text
A → 65
B → 66
C → 67
```

Many beginner string algorithms assume one byte per character. 🧠

## 16.2 Unicode

Unicode assigns code points to characters across many writing systems. 🌍

Examples include:

- English characters. 🔤
- Hindi characters. 🇮🇳
- Chinese characters. 🈶
- Arabic characters. 🕌
- Emoji. 😀 

## 16.3 UTF-8

UTF-8 is a variable-length encoding. 📦

A Unicode code point can occupy between one and four bytes. 🔢

Therefore:

```cpp
std::string text = "नमस्ते";
```

The number returned by:

```cpp
text.size()
```

is the number of bytes, not necessarily the number of displayed characters. ⚠️

## 16.4 Important Distinctions

| Concept | Meaning |
|---|---|
| Byte | Unit of encoded storage |
| Code Unit | Unit used by an encoding |
| Unicode Code Point | Numerical Unicode value |
| Grapheme Cluster | User-perceived character |

One visible character may contain multiple Unicode code points. 🧠

## 16.5 Engineering Rule

Before implementing a string algorithm, establish what a character means in the problem. 📌

It might mean:

- A byte. 🔢
- An ASCII character. 🔤
- A Unicode code point. 🌍
- A grapheme cluster. ❤️

For byte-oriented algorithms, `std::string` is often sufficient. 💻

For Unicode-aware processing, decoding and normalisation may be required. 🛡️

---

# 17. Algorithm Comparison Table 📊

| Algorithm | Primary Purpose | Typical Complexity |
|---|---|---|
| Naive Matching | Single pattern search | O(NM) worst case |
| Prefix Function | Prefix/suffix information | O(N) |
| KMP | Single pattern matching | O(N+M) |
| Z Algorithm | Prefix matching at every position | O(N) |
| Aho-Corasick | Multiple pattern matching | O(S+N+Z) with suitable transitions |
| Rolling Hash | Fast substring fingerprints | O(1) per substring hash after preprocessing |
| Trie | Prefix-based storage/search | O(L) per word operation |
| Suffix Array | Sorted suffix indexing | O(N log N) with doubling |
| LCP / Kasai | Common prefixes of adjacent suffixes | O(N) |
| Suffix Tree | Compressed suffix indexing | O(N) construction with suitable algorithm |
| Manacher | All palindrome radii | O(N) |
| Rabin-Karp | Hash-based pattern matching | Expected efficient matching; collisions possible |

Here:

- \(N\) is text or string length. 🔢
- \(M\) is pattern length. 🔢
- \(S\) is total pattern length. 📚
- \(Z\) is the number of reported matches. 🎯
- \(L\) is the length of an individual word. 🔤

These are representative bounds, and implementation details matter. 📌

---

# 18. Common Mistakes and Debugging 🐛

## Mistake 1 — Confusing Substring and Subsequence

A substring must be continuous. 📌

A subsequence does not need to be continuous. 🔄

## Mistake 2 — Forgetting Overlapping Matches

For:

```text
Text:     AAAAA
Pattern:  AAA
```

The valid starting positions are:

```text
0, 1, 2
```

After a match, KMP must fall back using the prefix function rather than always resetting to zero. 🔄

## Mistake 3 — Incorrect Prefix Function Fallback

The correct fallback is:

```cpp
j = pi[j - 1];
```

Not:

```cpp
j--;
```

The prefix function preserves the longest valid border. 🧠

## Mistake 4 — Ignoring Hash Collisions

Equal hashes do not guarantee equal strings. ⚠️

## Mistake 5 — Forgetting the Empty Pattern

Define how empty patterns should behave in your API. 📌

The implementations in this module return no matches for an empty pattern as an explicit design choice. 🧠

## Mistake 6 — Assuming One Byte Equals One Character

UTF-8 is variable-length. 🌍

## Mistake 7 — Using Naive Suffix Sorting for Large Inputs

The educational suffix-array implementation is not designed for very large strings. 🐢

Use a proper doubling or specialised suffix-array algorithm for performance-sensitive applications. ⚡

## Mistake 8 — Confusing Longest Common Substring and Subsequence

Substring means continuous. 📍

Subsequence means order-preserving. 🔄

---

# 19. AKTU Examination Preparation 🎓

Important theory questions:

1. Define string matching. 🔍
2. Explain naive pattern matching. 📝
3. Define prefix function with an example. 📐
4. Explain the KMP algorithm. 🚀
5. Explain the Z Algorithm. ⚡
6. Differentiate KMP and Z Algorithm. ⚖️
7. Explain Trie and its applications. 🌳
8. Explain Rabin-Karp string matching. 🎯
9. Explain rolling hash. 🔢
10. Explain Aho-Corasick algorithm. 🕸️
11. Explain Suffix Array construction. 📚
12. Define LCP Array. 🔗
13. Explain Manacher's Algorithm. 🪞
14. Differentiate substring and subsequence. 🧠
15. Explain Unicode and UTF-8. 🌍

## Important Complexity Questions

- Derive KMP complexity. 📐
- Derive Z Algorithm complexity. 🧮
- Explain Suffix Array doubling complexity. 📊
- Explain Kasai's linear-time LCP construction. ⚡
- Analyse Trie operations. 🌳
- Explain Aho-Corasick complexity. 🕸️

---

# 20. GATE Preparation 🧠

Focus on conceptual understanding and mathematical reasoning. 📐

Important areas:

- Prefix and suffix relationships. 🔤
- Borders of strings. 📏
- Prefix function construction. 🧩
- KMP fallback transitions. 🔄
- Z-box maintenance. 📦
- Rolling hash mathematics. 🔢
- Trie complexity. 🌳
- Lexicographical suffix ordering. 📚
- LCP relationships. 🔗
- Palindrome properties. 🪞

## Mathematical Thinking Questions

1. How many non-empty substrings can a string of length \(N\) contain? 🔢

   \[
   \frac{N(N+1)}{2}
   \]

2. What is the maximum length of a prefix of a string that is also its proper suffix? 📐

   \[
   N-1
   \]

   for a non-empty string of length \(N\). 🧠

3. Why is KMP linear? ⚡

   Because prefix-function fallback avoids repeated work, and the total progress and fallback operations are bounded linearly. 📊

4. Why can rolling hashes collide? 🤔

   Because multiple possible strings are mapped into a finite hash-value space. 🔢

5. Why is suffix-array binary searching possible? 🔍

   Because suffixes are arranged in lexicographical order, making matching prefixes form a contiguous group. 📚

---

# 21. Industry and LeetCode Preparation 💼

Recommended problem families:

## Pattern Matching

- Find the First Occurrence of a Pattern. 🔍
- Repeated Substring Pattern. 🔁
- Implement KMP. 🚀
- String Matching with Overlapping Occurrences. 📊

## Prefix and Z Algorithms

- Longest Prefix That Is Also a Suffix. 📐
- Pattern Matching Using Z Function. ⚡
- Periodicity of Strings. 🔄

## Trie and Multiple Patterns

- Implement Trie. 🌳
- Prefix Search. 🔍
- Word Search. 📚
- Multiple Pattern Matching. 🕸️

## Hashing

- Repeated DNA Sequences. 🧬
- Longest Duplicate Substring. 🔁
- Substring Equality Queries. 🎯

## Suffix Structures

- Longest Repeated Substring. 🏆
- Distinct Substrings. 🔢
- Longest Common Substring. 🔗
- Kth Lexicographical Substring. 📚

## Palindromes

- Longest Palindromic Substring. 🪞
- Count Palindromic Substrings. ❤️
- Palindrome Radius Queries. 🔍

---

# 22. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| String Fundamentals | 10 |
| Naive and KMP Matching | 15 |
| Prefix Function | 10 |
| Z Algorithm | 10 |
| Aho-Corasick | 10 |
| Rolling Hash and Rabin-Karp | 15 |
| Trie | 10 |
| Suffix Array | 12 |
| LCP and Kasai | 8 |
| Suffix Tree | 5 |
| Manacher | 10 |
| Unicode and Text Engineering | 5 |
| **Total** | **120** |

These are suggested learning targets rather than an exhaustive list of every possible string problem. 📌

---

# 23. Engineering Project — StringCore 🔤

## Project Name

**StringCore — Advanced Text Processing and Pattern Search Engine**

## Objective

Build a reusable C++20 library for advanced string processing. 🚀

### Component 1 — Pattern Matching Engine

Implement:

- Naive Search. 🔍
- KMP. 🚀
- Z Algorithm. ⚡
- Rabin-Karp. 🎯

### Component 2 — Multiple Pattern Engine

Implement:

- Trie. 🌳
- Aho-Corasick. 🕸️
- Multiple keyword detection. 📚
- Match position reporting. 📍

### Component 3 — String Indexing Engine

Implement:

- Suffix Array. 📚
- LCP Array. 🔗
- Kasai's Algorithm. ⚡
- Longest repeated substring. 🔁

### Component 4 — Palindrome Engine

Implement:

- Centre Expansion. 🪞
- Manacher's Algorithm. ❤️
- Longest palindromic substring. 🏆
- Palindrome occurrence statistics. 📊

### Component 5 — String Hashing Engine

Implement:

- Polynomial Hashing. 🔢
- Prefix Hash. 📐
- Rolling Hash. 🔄
- Collision-aware verification. 🛡️

### Component 6 — Text Engineering

Implement:

- UTF-8-aware input handling. 🌍
- Input validation. 🛡️
- Large-file processing. 📁
- Benchmarking. 📊

## Project Evaluation

| Component | Weight |
|---|---:|
| Algorithm Correctness | 25% |
| Complexity Analysis | 20% |
| C++ Implementation | 15% |
| Testing | 15% |
| Performance | 15% |
| Documentation | 10% |

---

# 24. Testing and Benchmarking Laboratory 🧪

Test your implementations with different types of strings. 🔍

| Dataset | Purpose |
|---|---|
| Random Characters | General performance |
| Repeated Characters | Worst-case matching behaviour |
| Empty String | Boundary testing |
| Single Character | Smallest valid input |
| Long Pattern | Pattern-length handling |
| Pattern Longer Than Text | No-match handling |
| Overlapping Patterns | Correct occurrence reporting |
| Unicode Text | Encoding awareness |
| Large Text | Performance testing |

## Differential Testing

Compare advanced implementations against a simple brute-force solution. 🧠

```text
Generate Random Text
        |
        v
Generate Random Pattern
        |
        v
Run Naive Matching
        |
        v
Run KMP
        |
        v
Compare Match Positions
        |
     +--+--+
     |     |
   Equal  Different
     |     |
     v     v
   Pass   Debug
```

If both algorithms return different positions, inspect the implementation. 🐛

---

# 25. Thinking Skills Laboratory 🧠

## Challenge 1 — Prefix or Suffix?

Given:

```text
ABABC
```

Is `ABA` a prefix? 🤔

**Answer:** Yes, because it starts at index 0. ✅

Is `ABC` a suffix? 🤔

**Answer:** Yes, because it ends at the final index. ✅

## Challenge 2 — Substring or Subsequence?

Given:

```text
COMPUTER
```

Is `COT` a substring? 🤔

**Answer:** No, because the characters are not consecutive. ❌

Is `COT` a subsequence? 🤔

**Answer:** Yes, because the character order is preserved. ✅

## Challenge 3 — KMP Fallback

Why does KMP use:

```cpp
j = pi[j - 1];
```

instead of resetting `j` to zero? 🤔

**Answer:** Because a shorter prefix may already match the suffix of the previously matched characters, so we can reuse that information. 🧠

## Challenge 4 — Multiple Patterns

You need to search for 50,000 keywords inside one document. 🔍

Which algorithm is particularly suitable? 🤔

**Answer:** Aho-Corasick, because it combines patterns into one automaton. 🕸️

## Challenge 5 — Historical Text Search

You want to index every suffix of a text and perform lexicographical substring searches. 📚

Which structure is useful? 🤔

**Answer:** Suffix Array. 🏆

## Challenge 6 — Palindrome Search

You need the longest palindromic substring in linear time. 🪞

Which algorithm should you study? 🤔

**Answer:** Manacher's Algorithm. 🚀

## Challenge 7 — Hashing Reliability

Two different strings have equal rolling hashes. 🤔

Does that prove the strings are identical? 🧐

**Answer:** No, hash collisions are possible. ⚠️

---

# 26. Mini Assessment 📝

### Q1

What is a substring? 🔤

A. Any collection of characters  
B. A continuous sequence of characters  
C. Only the first character  
D. A sorted sequence  

### Q2

What does the KMP algorithm use to avoid repeated comparisons? 🧠

A. Prefix Function  
B. Heap  
C. Stack only  
D. Binary Search Tree  

### Q3

What does \(Z[i]\) represent? 📐

A. Number of vowels  
B. Longest match between the prefix and the substring beginning at i  
C. Number of suffixes  
D. Hash value  

### Q4

Which algorithm searches for multiple patterns using a Trie and failure links? 🕸️

A. Manacher  
B. Aho-Corasick  
C. Heap Sort  
D. Dijkstra  

### Q5

What is the main purpose of a Suffix Array? 📚

A. Store sorted suffix starting positions  
B. Sort individual characters only  
C. Store graph edges  
D. Calculate prefix sums  

### Q6

What is a hash collision? 🔢

A. Two different inputs producing the same hash  
B. Two equal strings having different lengths  
C. An array update  
D. A sorting operation  

### Q7

Which algorithm finds palindrome radii in linear time? 🪞

A. KMP  
B. Manacher  
C. Prim  
D. Floyd-Warshall  

### Q8

What does LCP stand for? 🔗

A. Longest Common Prefix  
B. Lowest Character Position  
C. Linear Compression Process  
D. Largest Character Pattern  

### Q9

What is the typical complexity of KMP pattern matching? ⚡

A. O(NM)  
B. O(N+M)  
C. O(N²M)  
D. O(2^N)  

### Q10

Does `std::string::size()` always return the number of visible Unicode characters? 🌍

A. Yes  
B. No  

## Answer Key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | A |
| Q3 | B |
| Q4 | B |
| Q5 | A |
| Q6 | A |
| Q7 | B |
| Q8 | A |
| Q9 | B |
| Q10 | B |

---

# 27. Module 36 Completion Checklist ✅

## Foundations

- [ ] Understand strings as character sequences. 🔤
- [ ] Understand prefix, suffix and substring. 📐
- [ ] Understand subsequences. 🔄
- [ ] Understand lexicographical ordering. 📚
- [ ] Understand alphabet and character sets. 🧠

## Pattern Matching

- [ ] Implement Naive Search. 🔍
- [ ] Construct Prefix Function. 🧩
- [ ] Implement KMP. 🚀
- [ ] Implement Z Algorithm. ⚡
- [ ] Understand Aho-Corasick. 🕸️

## Hashing

- [ ] Understand Polynomial Hashing. 🔢
- [ ] Implement Prefix Hash. 📐
- [ ] Implement Rolling Hash. 🔄
- [ ] Understand Rabin-Karp. 🎯
- [ ] Understand collisions. 🛡️

## Advanced Structures

- [ ] Implement Trie. 🌳
- [ ] Understand Suffix Array. 📚
- [ ] Understand LCP Array. 🔗
- [ ] Study Kasai's Algorithm. ⚡
- [ ] Understand Suffix Tree. 🌳
- [ ] Study Manacher's Algorithm. 🪞

## Engineering

- [ ] Understand Unicode and UTF-8. 🌍
- [ ] Test overlapping matches. 🔍
- [ ] Perform differential testing. 🧪
- [ ] Analyse time and space complexity. 📊
- [ ] Complete StringCore. 💻

---

# 28. Final Mental Model — The String Algorithm Universe 🧠

```text
                      STRING ALGORITHMS
                             |
           +-----------------+-----------------+
           |                 |                 |
           v                 v                 v
       MATCHING           INDEXING          STRUCTURES
           |                 |                 |
           v                 v                 v
          KMP           Suffix Array          Trie
       Z Algorithm          LCP           Suffix Tree
     Aho-Corasick        Kasai
           |                 |                 |
           +-----------------+-----------------+
                             |
                             v
                       HASHING & SPECIAL
                             |
                 +-----------+-----------+
                 |           |           |
                 v           v           v
             Rolling      Manacher    Rabin-Karp
               Hash      Palindromes
```

## The Most Important Mental Models ❤️

| Algorithm | Remember It As |
|---|---|
| Prefix Function | Discover reusable prefix/suffix information |
| KMP | Never unnecessarily restart pattern matching |
| Z Algorithm | Measure prefix matches at every position |
| Aho-Corasick | Search many patterns using one automaton |
| Rolling Hash | Represent a substring using a numerical fingerprint |
| Trie | Share common prefixes |
| Suffix Array | Sort all suffixes |
| LCP Array | Measure common beginnings of neighbouring suffixes |
| Suffix Tree | Compress a Trie of suffixes |
| Manacher | Reuse palindrome information around centres |

The biggest lesson is this: **Advanced string algorithms are about discovering relationships between character sequences and reusing previously calculated information instead of repeatedly solving the same comparison problem.** 🧠

---

# Module 36 — Advanced String Algorithms 🔤

**Stage:** VII — Advanced Concepts  
**Track:** Advanced Algorithmic Concepts  
**Previous Module:** Module 35 — Advanced Range Query Structures 📊  
**Next Module:** Module 37 — Advanced Number Theory & Mathematical Algorithms 🔢  

> **Your next engineering challenge:** Build a text-processing engine capable of searching patterns, indexing suffixes, detecting palindromes and processing large text datasets efficiently. 🚀
