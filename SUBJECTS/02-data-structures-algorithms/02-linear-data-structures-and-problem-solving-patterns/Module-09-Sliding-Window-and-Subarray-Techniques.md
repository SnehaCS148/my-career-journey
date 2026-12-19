# 📘 Module 09 — Sliding Window & Subarray Techniques

> **Stage II — Linear Data Structures & Problem-Solving Patterns**  
> **Module Number:** 09  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Develop the ability to solve contiguous-range problems efficiently using sliding windows, subarray reasoning, running calculations, frequency tracking and optimisation techniques.

---

# 🧠 1. Welcome to the World of Sliding Windows

Imagine you have an array containing the daily temperatures recorded over several days.

```text
[25, 28, 30, 27, 32, 29, 31]
```

Your task is:

**Find the maximum sum of temperatures recorded over any 3 consecutive days.**

A simple approach would be:

1. Calculate the sum of the first three elements.
2. Move one position forward.
3. Calculate the next three elements from scratch.
4. Repeat until the array ends.

This works, but there is unnecessary work.

Let's see why.

### First Window

```text
[25, 28, 30]  27  32  29  31
```

Sum:

\[
25+28+30=83
\]

### Second Window

```text
25  [28, 30, 27]  32  29  31
```

Sum:

\[
28+30+27=85
\]

Notice something interesting.

The first window contained:

```text
25, 28, 30
```

The second window contains:

```text
28, 30, 27
```

Two elements are shared.

Why calculate `28 + 30` again?

We already know their sum.

Instead:

\[
NewSum=OldSum-OutgoingElement+IncomingElement
\]

Therefore:

\[
NewSum=83-25+27
\]

\[
\boxed{85}
\]

We have reused previous information.

This is the central idea behind the **Sliding Window Technique**.

```text
Window 1:

[25, 28, 30] 27 32 29 31
 └─────────┘

Window 2:

25 [28, 30, 27] 32 29 31
    └─────────┘

Window 3:

25 28 [30, 27, 32] 29 31
       └──────────┘
```

The window moves through the data while maintaining useful information about the elements currently inside it.

That is why it is called a sliding window. 🪟

---

# 🎯 2. What Will You Actually Learn?

This module develops five major dimensions of problem-solving ability.

| Perspective | What You Will Develop |
|---|---|
| AKTU 🎓 | Subarrays, algorithms, array traversal, complexity and programming questions |
| GATE 📐 | Mathematical reasoning, range calculations, complexity and algorithm tracing |
| Industry 💻 | Efficient range processing, streaming data, text processing and optimisation |
| Systems Engineering ⚙️ | Buffer processing, rolling calculations, memory-efficient data processing and stream analysis |
| Independent Thinking 🧩 | Recognising when repeated calculations can be replaced by maintained window state |

The goal is not merely to memorise a sliding-window template.

You must understand what information a window maintains, why its boundaries move and under which conditions the algorithm is correct.

---

# 🗺️ 3. Complete Chapter Roadmap

The module is organised into 18 chapters.

The progression starts with contiguous subarrays and basic range calculations before introducing fixed-size and variable-size windows, frequency-based techniques and advanced applications.

## 📖 Chapter 01 — Introduction to Subarrays and Contiguous Data Ranges

**Objective:** Understand the mathematical foundation of contiguous ranges.

Topics:

1. Introduction to sequential data.
2. What is an array?
3. What is a subarray?
4. Contiguous elements.
5. Starting and ending indices.
6. Subarray boundaries.
7. Difference between subarrays and subsequences.
8. Difference between subarrays and subsets.
9. Generating all possible subarrays.
10. Counting subarrays.
11. Number of subarrays in an array.
12. Single-element subarrays.
13. Empty subarray conventions.
14. Subarray length.
15. Subarray sum.
16. Subarray properties.
17. Real-world applications.

**Conceptual milestone:** You should understand exactly what makes a sequence of elements a subarray and how its boundaries are represented.

## 📖 Chapter 02 — Mathematical Foundations of Subarray Problems

**Objective:** Develop the mathematical reasoning needed to analyse contiguous ranges.

Topics:

1. Array indices and positions.
2. Range representation.
3. Inclusive and exclusive boundaries.
4. Subarray length calculation.
5. Number of possible starting positions.
6. Number of possible ending positions.
7. Derivation of the subarray-count formula.
8. Summation of contiguous ranges.
9. Range-based mathematical expressions.
10. Index constraints.
11. Prefix and suffix relationships.
12. Subarray enumeration.
13. Nested-loop counting.
14. Complexity of generating subarrays.
15. Mathematical problem-solving exercises.

For an array of length \(n\), the number of non-empty subarrays is:

\[
\boxed{\frac{n(n+1)}{2}}
\]

You will derive this formula instead of simply memorising it.

**Conceptual milestone:** You should be able to calculate how many contiguous ranges exist in an array and explain the mathematical reasoning.

## 📖 Chapter 03 — Brute-Force Subarray Algorithms

**Objective:** Understand straightforward solutions before learning optimisation.

Topics:

1. Introduction to brute-force problem solving.
2. Enumerating all subarrays.
3. Using nested loops.
4. Calculating subarray sums.
5. Finding maximum subarray sums.
6. Finding minimum subarray sums.
7. Calculating averages.
8. Finding subarrays of a particular length.
9. Counting subarrays satisfying conditions.
10. Finding maximum-length subarrays.
11. Finding minimum-length subarrays.
12. Complexity analysis.
13. Identifying repeated calculations.
14. Recognising optimisation opportunities.
15. Comparing alternative brute-force approaches.

**Conceptual milestone:** You should be able to develop a correct brute-force solution and identify its performance bottlenecks.

## 📖 Chapter 04 — Introduction to Sliding Window Technique

**Objective:** Understand the fundamental idea of maintaining a moving range.

Topics:

1. What is a sliding window?
2. Window boundaries.
3. Left and right boundaries.
4. Window size.
5. Window expansion.
6. Window contraction.
7. Incoming elements.
8. Outgoing elements.
9. Maintaining window state.
10. Reusing previous calculations.
11. Window movement.
12. Window termination.
13. Fixed versus variable windows.
14. Conditions for using sliding windows.
15. Advantages and limitations.

**Conceptual milestone:** You should understand how moving a range can avoid recalculating information from scratch.

## 📖 Chapter 05 — Fixed-Size Sliding Window

**Objective:** Master windows whose size remains constant.

Topics:

1. Fixed-size window fundamentals.
2. Understanding window size \(k\).
3. Initialising the first window.
4. Calculating the initial window sum.
5. Adding incoming elements.
6. Removing outgoing elements.
7. Maintaining a running sum.
8. Maximum sum of \(k\) consecutive elements.
9. Minimum sum of \(k\) consecutive elements.
10. Average of every window.
11. Counting elements satisfying conditions.
12. Maximum number of selected values.
13. Fixed-length substring problems.
14. Window boundary management.
15. Complexity analysis.
16. Common implementation mistakes.

**Conceptual milestone:** You should be able to solve fixed-length contiguous-range problems using a running window.

## 📖 Chapter 06 — Variable-Size Sliding Window

**Objective:** Learn how windows grow and shrink according to problem conditions.

Topics:

1. Variable-size window fundamentals.
2. Expanding the right boundary.
3. Contracting the left boundary.
4. Maintaining a valid window.
5. Understanding window constraints.
6. Longest valid subarray.
7. Shortest valid subarray.
8. Minimum-length subarray problems.
9. Longest subarray under a sum constraint.
10. Maintaining running calculations.
11. Window validity conditions.
12. When to expand.
13. When to shrink.
14. Termination conditions.
15. Correctness reasoning.
16. Complexity analysis.
17. Common mistakes.

**Conceptual milestone:** You should understand how to control window size dynamically while maintaining a required property.

**Important:** The standard expand-and-shrink technique relies on problem-specific properties. For example, ordinary positive-number sum constraints behave differently from arrays containing arbitrary negative numbers.

## 📖 Chapter 07 — Sliding Window with Running Calculations

**Objective:** Learn how to maintain useful information as the window changes.

Topics:

1. Running sum.
2. Running average.
3. Running minimum.
4. Running maximum.
5. Running frequency.
6. Running product.
7. Maintaining counts.
8. Updating window state.
9. Removing outgoing contributions.
10. Adding incoming contributions.
11. Maintaining multiple statistics.
12. Avoiding repeated calculations.
13. State-update equations.
14. Numerical overflow considerations.
15. Complexity analysis.

**Conceptual milestone:** You should be able to identify which information must be maintained and how it should be updated after every movement.

## 📖 Chapter 08 — Frequency-Based Sliding Window

**Objective:** Solve problems involving character and element frequencies.

Topics:

1. Introduction to frequency-based windows.
2. Character frequency arrays.
3. Hash-map-based frequency tracking.
4. Adding elements to a window.
5. Removing elements from a window.
6. Maintaining frequency counts.
7. Detecting duplicate elements.
8. Counting distinct elements.
9. Longest substring without repeating characters.
10. At-most-\(k\)-distinct elements.
11. Exactly-\(k\)-distinct elements.
12. Frequency matching.
13. Permutation detection.
14. Anagram detection inside windows.
15. Minimum-window substring introduction.
16. Complexity analysis.

**Conceptual milestone:** You should understand how a frequency table can represent the current contents of a moving window.

## 📖 Chapter 09 — Sliding Window in Strings

**Objective:** Apply window techniques to character sequences.

Topics:

1. String windows.
2. Fixed-length substring windows.
3. Variable-length substring windows.
4. Character-frequency windows.
5. Longest substring without repeating characters.
6. Longest substring with at most \(k\) distinct characters.
7. Minimum-window substring.
8. Finding permutations of a pattern.
9. Anagram substring detection.
10. Repeated character replacement problems.
11. Window validity.
12. Character frequency maintenance.
13. Unicode considerations.
14. Complexity analysis.
15. String-window debugging.

**Conceptual milestone:** You should be able to recognise string problems that can be solved by maintaining a moving range of characters.

## 📖 Chapter 10 — Maximum and Minimum Subarray Problems

**Objective:** Understand important contiguous-range optimisation problems.

Topics:

1. Maximum subarray sum.
2. Minimum subarray sum.
3. Brute-force maximum subarray.
4. Running-sum approaches.
5. Kadane's algorithm.
6. Understanding Kadane's recurrence.
7. Positive and negative values.
8. All-negative arrays.
9. Maximum subarray boundaries.
10. Maximum circular subarray introduction.
11. Maximum average subarray.
12. Minimum-length subarray.
13. Subarray optimisation.
14. Complexity comparisons.
15. Choosing an appropriate algorithm.

**Conceptual milestone:** You should distinguish between problems that require sliding windows and those better solved using other techniques such as Kadane's algorithm.

**Important:** Kadane's algorithm is a related subarray optimisation technique, not simply a standard sliding-window algorithm.

## 📖 Chapter 11 — Prefix Sums and Their Relationship with Subarrays

**Objective:** Understand how preprocessing can accelerate range calculations.

Topics:

1. Introduction to prefix sums.
2. Prefix-array construction.
3. Running prefix totals.
4. Prefix-sum formula.
5. Range-sum calculation.
6. Inclusive and exclusive boundaries.
7. Prefix sums with zero-based indexing.
8. Subarray-sum derivation.
9. Counting subarrays with a target sum.
10. Prefix sums with negative values.
11. Prefix sums and hash maps.
12. Frequency of prefix sums.
13. Prefix sums versus sliding windows.
14. Choosing between techniques.
15. Complexity analysis.

**Conceptual milestone:** You should understand when prefix sums are more appropriate than sliding windows.

**Scope note:** Foundational prefix-sum and difference-array concepts are introduced in Module 06; this chapter develops their relationship with contiguous-range problems.

## 📖 Chapter 12 — Subarray Counting and Constraint-Based Problems

**Objective:** Learn how to count ranges satisfying mathematical conditions.

Topics:

1. Counting all subarrays.
2. Counting fixed-length subarrays.
3. Counting subarrays with a target sum.
4. Counting subarrays with a bounded sum.
5. Counting subarrays with at most \(k\) distinct elements.
6. Counting subarrays with exactly \(k\) distinct elements.
7. Counting subarrays containing specified elements.
8. Counting subarrays with frequency conditions.
9. Counting subarrays with parity constraints.
10. Counting subarrays with divisibility conditions.
11. At-most versus exactly reasoning.
12. Prefix-sum-assisted counting.
13. Frequency-map-assisted counting.
14. Complexity analysis.
15. Common counting mistakes.

**Conceptual milestone:** You should understand how to count valid ranges without explicitly generating every possible subarray.

## 📖 Chapter 13 — Monotonic Queues and Deques for Window Problems

**Objective:** Understand how specialised data structures maintain window minimums and maximums efficiently.

Topics:

1. Introduction to deques.
2. Queue versus deque.
3. Double-ended insertion and deletion.
4. Monotonic data structures.
5. Increasing monotonic deque.
6. Decreasing monotonic deque.
7. Maintaining candidate elements.
8. Sliding window maximum.
9. Sliding window minimum.
10. Removing expired indices.
11. Maintaining index validity.
12. Why irrelevant candidates are removed.
13. Complexity analysis.
14. Implementation using `std::deque`.
15. Common mistakes.

**Conceptual milestone:** You should understand how a monotonic deque can answer window-extreme queries efficiently.

**Scope note:** Queues, deques and their broader implementations belong to Module 12. This chapter focuses on their application to sliding-window problems.

## 📖 Chapter 14 — Two Pointers and Sliding Window Relationships

**Objective:** Understand the relationship between two-pointer techniques and sliding windows.

Topics:

1. Introduction to overlapping techniques.
2. Left and right boundaries.
3. Same-direction pointer movement.
4. Expanding and shrinking a window.
5. Maintaining window state.
6. Differences between generic two pointers and sliding windows.
7. Fixed-size windows.
8. Variable-size windows.
9. When two pointers are sufficient.
10. When a window state is necessary.
11. When prefix sums are preferable.
12. Negative-value complications.
13. Combining frequency maps and pointers.
14. Selecting the right approach.
15. Problem classification.

**Conceptual milestone:** You should understand that sliding windows are a specialised family of boundary-management techniques closely related to two pointers.

## 📖 Chapter 15 — Advanced Sliding Window Optimisation

**Objective:** Explore complex problems involving multiple constraints and maintained information.

Topics:

1. Multiple window conditions.
2. Maintaining several frequencies.
3. Multiple simultaneous statistics.
4. Window transformations.
5. Monotonic deque optimisation.
6. Frequency-based optimisation.
7. Prefix-sum-assisted windows.
8. Binary search on window length.
9. Minimum and maximum valid ranges.
10. Circular array windows.
11. Streaming-window problems.
12. Offline versus online processing.
13. Optimisation under memory constraints.
14. Advanced complexity analysis.
15. Problem-solving trade-offs.

**Conceptual milestone:** You should be able to combine multiple techniques to solve complex range problems.

## 📖 Chapter 16 — Correctness, Complexity and Debugging

**Objective:** Develop the ability to prove and debug window-based algorithms.

Topics:

1. Algorithm correctness.
2. Window invariants.
3. Valid-window properties.
4. Initialisation.
5. Window expansion.
6. Window contraction.
7. Termination.
8. Proof of fixed-size sliding windows.
9. Proof of variable-size sliding windows.
10. Amortised pointer movement.
11. Why each element is processed a limited number of times.
12. Time complexity.
13. Auxiliary-space complexity.
14. Boundary errors.
15. Empty-window mistakes.
16. Off-by-one errors.
17. Integer overflow.
18. Debugging through dry runs.

**Conceptual milestone:** You should be able to explain why a sliding-window implementation is correct and identify its weaknesses.

## 📖 Chapter 17 — Sliding Windows in Real Systems and Applications

**Objective:** Connect window-based algorithms with practical engineering.

Topics:

1. Moving averages.
2. Temperature monitoring.
3. Sensor-data processing.
4. Network traffic analysis.
5. Rate-limiting concepts.
6. Log analysis.
7. Streaming data.
8. Rolling statistics.
9. Audio signal processing.
10. Time-series analysis.
11. Text processing.
12. Real-time monitoring.
13. Buffer management.
14. Memory-efficient computation.
15. Systems performance considerations.

**Conceptual milestone:** You should understand how sliding windows process continuous streams of information in real software systems.

## 📖 Chapter 18 — Sliding Window Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent understanding and implementation ability.

Activities:

1. Subarray fundamentals revision.
2. Brute-force subarray enumeration.
3. Fixed-size window implementation.
4. Variable-size window implementation.
5. Running-sum problems.
6. Frequency-based problems.
7. String-window problems.
8. Prefix-sum comparisons.
9. Maximum subarray problems.
10. Monotonic deque implementation.
11. Complexity analysis.
12. Correctness proofs.
13. Debugging exercises.
14. AKTU-style questions.
15. GATE-style questions.
16. Coding interview problems.
17. Performance comparison.
18. Engineering project.

**Conceptual milestone:** You should independently identify, design, implement and optimise contiguous-range algorithms.

---

# 🧩 4. Fundamental Concepts You Must Understand

Before learning advanced sliding-window algorithms, understand the basic mathematical structure of subarrays.

## 4.1 What Is a Subarray?

A subarray is a contiguous sequence of elements taken from an array.

Consider:

```text id="8pmkzj"
Array = [10, 20, 30, 40]
```

Valid non-empty subarrays include:

```text id="q0gv4g"
[10]
[20]
[30]
[40]

[10, 20]
[20, 30]
[30, 40]

[10, 20, 30]
[20, 30, 40]

[10, 20, 30, 40]
```

Notice that the elements must be consecutive in the original array.

`[10, 30]` is not a subarray because the element 20 lies between them.

## 4.2 Number of Possible Subarrays

For an array containing \(n\) elements:

\[
\boxed{\text{Number of non-empty subarrays}=\frac{n(n+1)}{2}}
\]

Why?

For an array of length 4:

- Starting at index 0: 4 possible ending positions.
- Starting at index 1: 3 possible ending positions.
- Starting at index 2: 2 possible ending positions.
- Starting at index 3: 1 possible ending position.

Therefore:

\[
4+3+2+1=10
\]

Using the arithmetic-series formula:

\[
\frac{n(n+1)}{2}
\]

For \(n=4\):

\[
\frac{4(5)}{2}=10
\]

This formula is important for understanding brute-force subarray enumeration.

## 4.3 What Is a Window?

A window is a selected contiguous region of an array or string.

Example:

```text id="8hsx41"
Array:

[10, 20, 30, 40, 50, 60]

Window:

     [20, 30, 40]
      └────────┘
```

The window has:

- A left boundary.
- A right boundary.
- A current size.
- A collection of elements.
- Some maintained information, depending on the problem.

A window can represent a fixed number of elements or a variable-length range.

---

# 🪟 5. Fixed-Size Sliding Window

A fixed-size window always contains the same number of elements.

Suppose:

```text id="nh1s3p"
Array = [2, 4, 6, 8, 10, 12]
Window size = 3
```

The possible windows are:

```text id="7xwkjf"
[2, 4, 6] 8 10 12

2 [4, 6, 8] 10 12

2 4 [6, 8, 10] 12

2 4 6 [8, 10, 12]
```

The window always contains three elements.

## 5.1 Brute-Force Approach

We can calculate every window sum independently.

```cpp id="f01h3z"
#include <iostream>
#include <vector>
using namespace std;

int main() {
    vector<int> arr = {2, 4, 6, 8, 10, 12};

    int k = 3;
    int n = static_cast<int>(arr.size());

    int maximumSum = 0;

    for (int i = 0; i <= n - k; i++) {
        int currentSum = 0;

        for (int j = i; j < i + k; j++) {
            currentSum += arr[j];
        }

        maximumSum = max(maximumSum, currentSum);
    }

    cout << maximumSum;

    return 0;
}
```

The inner loop calculates the sum of each window.

Time complexity:

\[
O(nk)
\]

## 5.2 Optimised Sliding Window

Instead of recalculating every window, maintain a running sum.

```cpp id="qprx9y"
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {
    vector<int> arr = {2, 4, 6, 8, 10, 12};

    int k = 3;
    int n = static_cast<int>(arr.size());

    if (k <= 0 || k > n) {
        cout << "Invalid window size";
        return 0;
    }

    int windowSum = 0;

    for (int i = 0; i < k; i++) {
        windowSum += arr[i];
    }

    int maximumSum = windowSum;

    for (int right = k; right < n; right++) {
        windowSum += arr[right];
        windowSum -= arr[right - k];

        maximumSum = max(maximumSum, windowSum);
    }

    cout << maximumSum;

    return 0;
}
```

Output:

```text id="3bhz0z"
30
```

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(1)
\]

## 5.3 Why Does the Optimisation Work?

The current window contains:

\[
[arr[right-k+1],\ldots,arr[right]]
\]

When the window moves one position:

- One old element leaves.
- One new element enters.

Therefore:

\[
\boxed{NewSum=OldSum-Outgoing+Incoming}
\]

This avoids repeatedly adding all \(k\) elements.

---

# 🔄 6. Variable-Size Sliding Window

Unlike a fixed-size window, a variable-size window can expand and contract.

Imagine:

```text id="uwxjif"
Array = [2, 3, 1, 2, 4, 3]
Target = 7
```

Your task is:

**Find the minimum length of a contiguous subarray whose sum is at least 7.**

A valid answer is:

```text id="f7b2rh"
[4, 3]
```

Its sum is:

\[
4+3=7
\]

Its length is 2.

## 6.1 Understanding the Movement

Start with an empty window.

Expand the right boundary until the sum reaches the target.

If the window satisfies the condition, attempt to shrink it from the left while keeping it valid.

This process searches for a shorter valid window.

## 6.2 C++ Implementation

```cpp id="j0o3lf"
#include <iostream>
#include <vector>
#include <algorithm>
#include <climits>
using namespace std;

int main() {
    vector<int> arr = {2, 3, 1, 2, 4, 3};

    int target = 7;
    int left = 0;

    int currentSum = 0;
    int minimumLength = INT_MAX;

    for (int right = 0; right < static_cast<int>(arr.size()); right++) {
        currentSum += arr[right];

        while (currentSum >= target) {
            int length = right - left + 1;

            minimumLength = min(minimumLength, length);

            currentSum -= arr[left];
            left++;
        }
    }

    if (minimumLength == INT_MAX) {
        cout << 0;
    } else {
        cout << minimumLength;
    }

    return 0;
}
```

Output:

```text id="17h59q"
2
```

**Important assumption:** This ordinary sum-based sliding-window solution requires non-negative array elements.

With negative values, expanding the window does not necessarily increase the sum, and shrinking it does not necessarily decrease the sum.

For arbitrary positive and negative values, other techniques such as prefix sums and specialised data structures may be required.

---

# 📊 7. Window State and Running Calculations

A sliding window is not just two boundaries.

It usually maintains information about the elements currently inside it.

This information is called the window state.

Examples:

| Problem | Information Maintained |
|---|---|
| Maximum window sum | Running sum |
| Average of window | Running sum and size |
| Distinct character count | Frequency map |
| Longest valid substring | Character frequencies or last-seen positions |
| Window maximum | Monotonic deque |
| Window minimum | Monotonic deque |

## 7.1 Running Sum

When an element enters:

\[
Sum=Sum+Incoming
\]

When an element leaves:

\[
Sum=Sum-Outgoing
\]

## 7.2 Running Frequency

When a character enters:

\[
freq[ch]++
\]

When a character leaves:

\[
freq[ch]--
\]

The frequency table must always describe the current window.

This is a critical invariant.

---

# 🔤 8. Sliding Window in Strings

Sliding windows are especially useful for string problems.

Consider:

```text id="p0j5ls"
String = "abcabcbb"
```

Find the length of the longest substring without repeating characters.

The answer is:

```text id="k6gk7a"
"abc"
```

Length:

\[
3
\]

Why not `"abca"`?

Because the character `a` appears twice.

The window must maintain the condition that all characters are unique.

## 8.1 Conceptual Movement

```text id="m5dhhb"
[ a b c ] a b c b b
  └─────┘

a [ b c a ] b c b b
  └───────┘

a b [ c a b ] c b b
    └───────┘
```

When a duplicate enters, move the left boundary until the window becomes valid again.

## 8.2 C++ Implementation

```cpp id="bnkq4e"
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>
using namespace std;

int main() {
    string text = "abcabcbb";

    vector<int> lastSeen(256, -1);

    int left = 0;
    int maximumLength = 0;

    for (int right = 0; right < static_cast<int>(text.size()); right++) {
        unsigned char ch = static_cast<unsigned char>(text[right]);

        left = max(left, lastSeen[ch] + 1);

        lastSeen[ch] = right;

        maximumLength = max(
            maximumLength,
            right - left + 1
        );
    }

    cout << maximumLength;

    return 0;
}
```

Output:

```text id="3d7xjz"
3
```

This implementation operates on byte values, so it is suitable for the ASCII-oriented example.

It is not a general Unicode-aware implementation.

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(1)
\]

The frequency/last-seen array has a fixed size of 256.

---

# 🧮 9. Prefix Sums and Sliding Windows

These two techniques are related because both solve range-based problems.

However, they are not interchangeable.

## 9.1 Prefix Sum

A prefix sum stores cumulative totals.

Consider:

```text id="s41u8v"
Array:      [2, 4, 6, 8]

Prefix Sum: [2, 6, 12, 20]
```

The prefix sum at an index represents the sum of all elements up to that position.

For an inclusive range \([L,R]\):

\[
RangeSum(L,R)=Prefix[R]-Prefix[L-1]
\]

When \(L=0\):

\[
RangeSum(0,R)=Prefix[R]
\]

An implementation often uses an additional leading zero to simplify boundary handling.

## 9.2 When Should You Use Which?

| Requirement | Suitable Technique |
|---|---|
| Maximum sum of every fixed-length window | Fixed sliding window |
| Minimum length with positive values and sum threshold | Variable sliding window |
| Many arbitrary range-sum queries | Prefix sums |
| Subarray sum equals target with negative values | Prefix sums with frequency map |
| Longest substring without repeated characters | Frequency-based sliding window |
| Maximum value in each window | Monotonic deque |

The most important skill is choosing the correct technique from the problem's mathematical properties.

---

# 📈 10. Kadane's Algorithm and Maximum Subarray Sum

Kadane's algorithm is an important contiguous-subarray optimisation technique.

It is related to this module, but it is not a standard fixed-size or variable-size sliding window.

Consider:

```text id="jxy5ft"
[-2, 1, -3, 4, -1, 2, 1, -5, 4]
```

The maximum-sum contiguous subarray is:

```text id="u9dqcd"
[4, -1, 2, 1]
```

Sum:

\[
4-1+2+1=6
\]

## Core Idea

At every position, decide whether to:

1. Extend the previous subarray.
2. Start a new subarray at the current element.

The recurrence is:

\[
CurrentMax=\max(a[i],CurrentMax+a[i])
\]

The global answer is:

\[
GlobalMax=\max(GlobalMax,CurrentMax)
\]

C++ implementation:

```cpp id="kgm8bn"
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int main() {
    vector<int> arr = {
        -2, 1, -3, 4, -1, 2, 1, -5, 4
    };

    int currentMax = arr[0];
    int globalMax = arr[0];

    for (int i = 1; i < static_cast<int>(arr.size()); i++) {
        currentMax = max(arr[i], currentMax + arr[i]);

        globalMax = max(globalMax, currentMax);
    }

    cout << globalMax;

    return 0;
}
```

Output:

```text id="j9qzya"
6
```

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(1)
\]

---

# 🔍 11. Monotonic Deques and Window Extremes

Sometimes a problem asks:

**Find the maximum element in every window of size \(k\).**

Consider:

```text id="s4twju"
Array = [1, 3, -1, -3, 5, 3, 6, 7]
Window size = 3
```

The maximum values are:

```text id="9otx4q"
[3, 3, 5, 5, 6, 7]
```

A brute-force solution checks every element inside every window.

A monotonic deque can reduce the complexity to linear time.

## Core Idea

Maintain candidate indices in decreasing order of their corresponding values.

When a new element enters:

- Remove indices outside the current window.
- Remove smaller values from the back.
- Insert the new index.

The front of the deque then identifies the maximum.

C++ implementation:

```cpp id="1y8fru"
#include <iostream>
#include <vector>
#include <deque>
using namespace std;

int main() {
    vector<int> arr = {1, 3, -1, -3, 5, 3, 6, 7};

    int k = 3;
    deque<int> dq;

    for (int i = 0; i < static_cast<int>(arr.size()); i++) {

        while (!dq.empty() && dq.front() <= i - k) {
            dq.pop_front();
        }

        while (!dq.empty() && arr[dq.back()] <= arr[i]) {
            dq.pop_back();
        }

        dq.push_back(i);

        if (i >= k - 1) {
            cout << arr[dq.front()] << " ";
        }
    }

    return 0;
}
```

Output:

```text id="j7wz7q"
3 3 5 5 6 7
```

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(k)
\]

Why is it linear?

Each index is inserted once and removed at most once.

Therefore, the total number of deque operations is proportional to \(n\).

---

# 📐 12. Complexity Analysis

Let:

- \(n\) = array or string length.
- \(k\) = fixed window size.

| Technique | Typical Time Complexity | Auxiliary Space |
|---|---:|---:|
| Brute-force fixed-window sum | O(nk) | O(1) |
| Fixed-size sliding sum | O(n) | O(1) |
| Variable-size window | O(n) under suitable conditions | O(1) |
| Frequency-based window | O(n) average with suitable hashing assumptions | O(k) or O(1) for a fixed alphabet |
| Prefix-sum construction | O(n) | O(n) |
| Prefix-sum range query | O(1) after preprocessing | O(n) total preprocessing space |
| Kadane's algorithm | O(n) | O(1) |
| Sliding-window maximum with deque | O(n) | O(k) |

Important observations:

- A variable-size window can still be linear even when the left and right pointers move different numbers of times.
- Each boundary generally moves forward at most \(n\) times.
- Nested loops are not automatically quadratic; amortised movement must be analysed.
- A sliding window does not automatically solve every subarray problem.
- Negative values can invalidate common sum-based shrinking rules.

---

# 💻 13. C++20 Programming Standards

C++20 is the primary implementation language.

Essential headers:

```cpp
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <unordered_map>
#include <unordered_set>
#include <deque>
#include <climits>
```

Use only the headers required by each implementation.

## Required Skills

You should become comfortable with:

- Arrays.
- `std::vector`.
- `std::string`.
- Loops.
- Functions.
- Two pointers.
- Hash maps.
- Hash sets.
- Prefix sums.
- `std::deque`.
- Standard algorithms.
- Complexity analysis.

## Implementation Requirements

Every significant problem should include:

1. Problem statement.
2. Input and output.
3. Constraints.
4. Brute-force intuition.
5. Brute-force algorithm.
6. Brute-force C++ implementation.
7. Complexity analysis.
8. Bottleneck identification.
9. Optimised approach.
10. Optimised C++ implementation.
11. Detailed dry run.
12. Correctness explanation.
13. Edge cases.
14. Common mistakes.
15. Related variations.
16. Independent challenge.

---

# 🐍 14. Python Reference Implementations

Python can help compare algorithmic reasoning across languages.

Example:

```python
arr = [2, 4, 6, 8, 10, 12]

k = 3

window_sum = sum(arr[:k])
maximum_sum = window_sum

for right in range(k, len(arr)):
    window_sum += arr[right]
    window_sum -= arr[right - k]

    maximum_sum = max(maximum_sum, window_sum)

print(maximum_sum)
```

Output:

```text
30
```

The underlying algorithm is identical to the C++ implementation.

Remember that the objective is to understand the technique rather than memorise language-specific syntax.

---

# 🎓 15. Four Integrated Learning Perspectives

## 15.1 AKTU Examination Preparation

Prepare:

- Define a subarray.
- Explain sliding-window technique.
- Differentiate fixed and variable windows.
- Explain subarray-count formulas.
- Write algorithms for maximum subarray sum.
- Explain prefix sums.
- Solve range-sum problems.
- Explain complexity of sliding-window algorithms.
- Trace pointer movement.
- Write C++ programs.

Focus on theory, algorithms, dry runs and complexity analysis.

## 15.2 GATE Preparation

Develop mathematical reasoning through:

- Subarray counting.
- Range calculations.
- Prefix sums.
- Algorithm complexity.
- Loop invariants.
- Pointer movement.
- Window-size calculations.
- Correctness analysis.
- Output-tracing problems.

Practise MCQ, MSQ and NAT formats.

## 15.3 Industry and LeetCode Preparation

Practise:

- Maximum sum subarray of size \(k\).
- Minimum size subarray sum.
- Longest substring without repeating characters.
- Maximum number of vowels in a substring of given length.
- Longest repeating character replacement.
- Permutation in string.
- Find all anagrams in a string.
- Minimum window substring.
- Sliding window maximum.
- Subarray sum equals \(k\).
- Maximum subarray.
- Count number of nice subarrays.

Progress through Easy, Medium and Hard problems.

## 15.4 Systems Engineering and Android Connections

Sliding-window techniques are useful in:

- Real-time sensor monitoring.
- Network traffic analysis.
- Audio signal processing.
- Streaming applications.
- Log analysis.
- Rolling averages.
- Resource monitoring.
- Buffer processing.
- Time-series analysis.
- Application performance monitoring.

For example, a monitoring system may calculate the average CPU utilisation over the last 60 seconds.

Instead of recalculating all historical samples repeatedly, it can maintain a rolling window of recent measurements.

This is a practical application of the same mathematical idea.

---

# 🧪 16. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Subarray fundamentals.
- Window boundaries.
- Fixed and variable windows.
- Window state.
- Prefix sums.
- Monotonic deque fundamentals.

## A2 — Mathematical Test

Evaluate:

- Subarray counting.
- Range calculations.
- Window-size equations.
- Complexity analysis.
- Prefix-sum derivations.
- Amortised pointer movement.

## A3 — Implementation Test

Evaluate:

- Fixed-size windows.
- Variable-size windows.
- Running sums.
- Frequency tracking.
- String windows.
- Prefix sums.
- Monotonic deque.

## A4 — Problem-Solving Test

Evaluate:

- Brute-force development.
- Technique selection.
- Window-state management.
- Optimisation.
- Negative-value reasoning.
- Edge-case handling.
- Unfamiliar problems.

## A5 — Engineering Challenge

Evaluate:

- Streaming-data processing.
- Rolling calculations.
- Memory efficiency.
- Algorithm correctness.
- Performance.
- Testing.
- Debugging.

---

# 📊 17. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied the concept |
| L1 | Concepts Understood | Can explain subarrays and windows |
| L2 | Implementation Completed | Can implement basic window algorithms |
| L3 | Standard Problems Solved | Can solve familiar problems independently |
| L4 | Unfamiliar Problems Solved | Can select and combine techniques independently |
| L5 | Advanced Mastery Demonstrated | Can design, prove, optimise and engineer complex range algorithms |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 18. Problem Bank and Practice Requirements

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

Every significant coding problem should include:

1. Problem identification.
2. Concept and pattern.
3. Problem statement.
4. Constraints.
5. Brute-force intuition.
6. Brute-force C++ implementation.
7. Complexity analysis.
8. Bottleneck identification.
9. Optimised approach.
10. Optimised C++ implementation.
11. Detailed dry run.
12. Correctness explanation.
13. Edge cases.
14. Common mistakes.
15. Related variations.
16. Independent challenge.

The problem bank should prioritise meaningful concept coverage instead of collecting superficial duplicates.

---

# 🏗️ 19. Engineering Challenge — Build a Real-Time Sliding Window Analytics Engine

**Project Name:** Rolling Data Analytics Engine

### Objective

Develop a C++ application that processes sequential measurements and maintains useful statistics over moving windows.

Imagine a monitoring system collecting measurements continuously.

Your program should analyse recent measurements without repeatedly processing the entire historical dataset.

### Required Features

1. Accept a sequence of numerical measurements.
2. Configure a fixed window size.
3. Calculate the sum of each window.
4. Calculate the average of each window.
5. Find the maximum value in each window.
6. Find the minimum value in each window.
7. Calculate the number of values satisfying a condition.
8. Support variable-size windows.
9. Detect the shortest range satisfying a specified condition under valid input assumptions.
10. Compare brute-force and optimised implementations.
11. Display time complexity.
12. Handle invalid window sizes.

### Advanced Features

1. Implement frequency-based windows.
2. Implement maximum and minimum windows using a deque.
3. Implement a rolling average.
4. Process data incrementally.
5. Read measurements from a file.
6. Handle streaming-style input.
7. Compare memory consumption.
8. Benchmark multiple algorithms.
9. Add automated tests.
10. Document algorithm correctness.

### Engineering Questions

After completing the project, answer:

- Why does a sliding window avoid repeated calculations?
- Why does a fixed-size window maintain constant length?
- Why can a variable-size window become invalid when negative numbers are introduced?
- What information must a window maintain?
- Why can a deque solve sliding-window maximum efficiently?
- Why is Kadane's algorithm not simply an ordinary sliding window?
- When should prefix sums be preferred?
- How can sliding windows process streaming data?
- How can memory usage be reduced when processing large sequences?
- How would you test the correctness of a rolling analytics system?

The objective is to demonstrate understanding of both algorithms and engineering trade-offs.

---

# 📁 20. Suggested Repository Organisation

```text
09-sliding-window-and-subarray-techniques/
│
├── README.md
│
├── concepts/
│   ├── subarray-fundamentals.md
│   ├── mathematical-foundations.md
│   ├── brute-force-subarray-algorithms.md
│   ├── sliding-window-fundamentals.md
│   ├── fixed-size-sliding-window.md
│   ├── variable-size-sliding-window.md
│   ├── window-state-and-running-calculations.md
│   ├── frequency-based-sliding-window.md
│   ├── string-sliding-window.md
│   ├── maximum-and-minimum-subarrays.md
│   ├── prefix-sums-and-subarrays.md
│   ├── subarray-counting.md
│   ├── monotonic-deque.md
│   ├── correctness-and-complexity.md
│   └── advanced-window-optimisation.md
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

Create documentation as the corresponding concepts are actually taught.

---

# 🧠 21. Independent Learning Rules

Follow these rules throughout the module.

1. Understand what a subarray actually represents.
2. Never confuse subarrays with subsequences.
3. Understand window boundaries before coding.
4. Identify whether the window is fixed-size or variable-size.
5. Learn brute-force approaches first.
6. Identify repeated calculations.
7. Understand what information the window maintains.
8. Never shrink a window without understanding why.
9. Understand the mathematical assumptions behind variable-size windows.
10. Do not blindly apply sum-based sliding windows to arrays containing negative values.
11. Understand prefix sums and their relationship with subarrays.
12. Learn the difference between Kadane's algorithm and sliding windows.
13. Understand frequency updates.
14. Handle empty and single-element inputs.
15. Check window boundaries.
16. Analyse amortised pointer movement.
17. Understand monotonic deque invariants.
18. Test your implementation using independent examples.
19. Explain the algorithm in your own words.
20. Develop the ability to select the correct technique without relying on memorised templates.

---

# 🏁 22. Module Completion Criteria

You can consider Module 09 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain subarrays.
- [ ] Distinguish subarrays and subsequences.
- [ ] Derive the number of possible subarrays.
- [ ] Explain sliding windows.
- [ ] Explain fixed-size windows.
- [ ] Explain variable-size windows.
- [ ] Understand window state.
- [ ] Explain frequency-based windows.

## Programming Ability

- [ ] Implement fixed-size sliding windows.
- [ ] Implement variable-size sliding windows.
- [ ] Maintain running sums.
- [ ] Solve maximum and minimum window problems.
- [ ] Solve string-window problems.
- [ ] Implement frequency-based windows.
- [ ] Use prefix sums.
- [ ] Implement a monotonic deque.

## Algorithmic Understanding

- [ ] Develop brute-force subarray solutions.
- [ ] Optimise repeated calculations.
- [ ] Solve subarray-sum problems.
- [ ] Understand Kadane's algorithm.
- [ ] Count valid subarrays.
- [ ] Recognise when sliding windows are inappropriate.
- [ ] Analyse time and auxiliary-space complexity.
- [ ] Explain correctness using window invariants.

## Engineering Ability

- [ ] Process sequential data efficiently.
- [ ] Implement rolling calculations.
- [ ] Handle large input safely.
- [ ] Understand memory trade-offs.
- [ ] Complete the engineering challenge.
- [ ] Demonstrate mastery through A1–A5 assessments.

---

# 🚀 23. Final Mission

Sliding Window is not merely an algorithmic trick.

It teaches you an important engineering principle:

**Do not repeat work when you can maintain and reuse useful information.**

A beginner recalculates everything.

A programmer recognises repeated work.

A computer scientist understands the mathematical properties that make incremental updates possible.

A systems engineer applies those properties to process real data efficiently.

Your objective is to develop all four levels of thinking.

Remember:

- Fixed window: The window size stays constant.
- Variable window: The window expands and contracts.
- Frequency window: Maintain information about the elements inside.
- Monotonic deque: Maintain useful candidates for window minimums or maximums.
- Prefix sums: Precompute cumulative information for efficient range queries.
- Kadane's algorithm: Optimise maximum contiguous-subarray sums using a different recurrence-based approach.

Do not force every subarray problem into a sliding window.

Understand the problem's mathematical properties and choose the correct technique.

**Observe the range. Maintain the information. Move intelligently. Optimise confidently.** 🚀
