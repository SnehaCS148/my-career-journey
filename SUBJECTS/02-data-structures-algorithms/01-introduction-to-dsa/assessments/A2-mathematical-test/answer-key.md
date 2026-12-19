# 🔑 A2 — Mathematical Test Answer Key. 🎓

> 📚 **Module:** 01 — Introduction to Data Structures & Algorithms.  
> 🆔 **Assessment ID:** A2.  
> 🎯 **Maximum Marks:** 30.  
> 🧮 **Assessment Focus:** Mathematical Reasoning and Computational Applications.  
> 📊 **Sections:** Numerical Problems · Mathematical Reasoning · Computational Applications.

---

# ⚠️ 1. Instructions Before Checking Answers. 🧠

Attempt all questions independently before consulting this answer key. ✍️

Evaluate your mathematical reasoning, not merely whether your final numerical answer matches the expected result. 🎯

For computational questions, verify that you understand the algorithm, pseudocode, dry run and complexity analysis. 💻

---

# 🔢 2. Section A — Numerical and Mathematical Solutions. 🧮

**Questions:** 5 | **Maximum Marks:** 10. 🏆

## Q1. Number System Conversion. 🔢

**Question:** Convert the binary number \( (101101)_2 \) into decimal. 🧮

### ✅ Solution. 📐

In the binary number system, each digit represents a power of 2 according to its position, starting from the rightmost position with \(2^0\). 🧠

Given: 📥

\[
(101101)_2
\]

Expand using positional weights. 🔍

\[
=1(2^5)+0(2^4)+1(2^3)+1(2^2)+0(2^1)+1(2^0)
\]

Substitute the powers of 2. 🧮

\[
=1(32)+0(16)+1(8)+1(4)+0(2)+1(1)
\]

\[
=32+0+8+4+0+1
\]

\[
=45
\]

### 🏆 Final Answer. 🎯

\[
\boxed{(101101)_2=(45)_{10}}
\]

### 🧠 Concept Explanation. 📚

Binary is a base-2 number system, whereas decimal is a base-10 number system. 🔢

The positional-weight method converts a binary number into decimal by multiplying each binary digit by its corresponding power of 2 and adding the results. 📐

---

## Q2. Divisibility and Factors. 📐

**Question:** Find the positive factors of 36, check divisibility by 6 and calculate the number of positive factors. 🧮

### ✅ Solution. 🧠

**Part A — Finding the Factors. 🔍**

A positive factor of a number is a positive integer that divides the number exactly without leaving a remainder. 📚

For 36, the factor pairs are: 👇🏻

\[
1\times36=36
\]

\[
2\times18=36
\]

\[
3\times12=36
\]

\[
4\times9=36
\]

\[
6\times6=36
\]

Therefore, the positive factors are: 📋

\[
\boxed{1,2,3,4,6,9,12,18,36}
\]

**Part B — Divisibility by 6. 🔍**

A number is divisible by 6 if it is divisible by both 2 and 3. 🧠

Since 36 is even and its digit sum is \(3+6=9\), it is divisible by both 2 and 3. 🎯

Therefore: ✅

\[
36\div6=6
\]

The remainder is zero, so 36 is divisible by 6. 🟢

**Part C — Number of Positive Factors. 🧮**

The prime factorisation of 36 is: 📐

\[
36=2^2\times3^2
\]

For a positive integer with prime factorisation:

\[
N=p_1^{a_1}p_2^{a_2}\cdots p_k^{a_k}
\]

The number of positive factors is: 🧠

\[
d(N)=(a_1+1)(a_2+1)\cdots(a_k+1)
\]

Applying this formula: 🎯

\[
d(36)=(2+1)(2+1)
\]

\[
=3\times3
\]

\[
=9
\]

### 🏆 Final Answers. 🎯

- 📋 Positive factors: \(1,2,3,4,6,9,12,18,36\).
- ✅ 36 is divisible by 6.
- 🔢 Number of positive factors: \(9\).

---

## Q3. Factorial Calculation. ❗

**Question:** Calculate \(6!\) and define factorial. 🧮

### ✅ Solution. 🧠

The factorial of a non-negative integer \(n\) is the product of all positive integers from 1 through \(n\). 📚

It is represented by the symbol `!`. 🔢

For a non-negative integer \(n\): 📐

\[
n!=
\begin{cases}
1, & n=0\\
n\times(n-1)!, & n>0
\end{cases}
\]

For \(n=6\): 🎯

\[
6!=6\times5\times4\times3\times2\times1
\]

\[
=30\times4\times3\times2\times1
\]

\[
=120\times3\times2\times1
\]

\[
=720
\]

### 🏆 Final Answer. 🎯

\[
\boxed{6!=720}
\]

**Important Observation:** 🧠

By definition, \(0!=1\), which provides the base case for many mathematical and recursive algorithms. 🔍

---

## Q4. Greatest Common Divisor Using Euclidean Algorithm. 🧮

**Question:** Calculate the GCD of 48 and 18. 🔍

### ✅ Solution. 📐

The Greatest Common Divisor is the largest positive integer that divides both given integers without leaving a remainder. 🧠

The Euclidean algorithm repeatedly replaces a pair of positive integers with the smaller integer and their remainder. 🔄

The mathematical relationship is: 📚

\[
\gcd(a,b)=\gcd(b,a\bmod b)
\]

Given: 📥

\[
a=48,\quad b=18
\]

**Step 1. 🥇**

\[
48=18\times2+12
\]

Therefore: 🔍

\[
\gcd(48,18)=\gcd(18,12)
\]

**Step 2. 🥈**

\[
18=12\times1+6
\]

Therefore: 🔍

\[
\gcd(18,12)=\gcd(12,6)
\]

**Step 3. 🥉**

\[
12=6\times2+0
\]

The remainder is now zero, so the last non-zero remainder is the GCD. 🎯

### 🏆 Final Answer. 🎯

\[
\boxed{\gcd(48,18)=6}
\]

### 📊 Division Summary. 🧮

| Dividend. 🔢 | Divisor. ➗ | Quotient. 📐 | Remainder. 🎯 |
|---:|---:|---:|---:|
| 48 | 18 | 2 | 12 |
| 18 | 12 | 1 | 6 |
| 12 | 6 | 2 | 0 |

---

## Q5. Exponents and Powers. ⚡

**Question:** Evaluate \(2^5+3^3-4^2\). 🧮

### ✅ Solution. 🧠

Exponentiation represents repeated multiplication of a base by itself. 📚

Calculate each power independently. 🔍

\[
2^5=2\times2\times2\times2\times2=32
\]

\[
3^3=3\times3\times3=27
\]

\[
4^2=4\times4=16
\]

Substitute the results. 🎯

\[
=32+27-16
\]

\[
=59-16
\]

\[
=43
\]

### 🏆 Final Answer. 🎯

\[
\boxed{43}
\]

---

# 🧠 3. Section B — Mathematical Reasoning Solutions. 📐

**Questions:** 5 | **Maximum Marks:** 10. 🏆

## Q6. Prime and Composite Numbers. 🔢

**Question:** Determine whether 17, 21, 29 and 35 are prime or composite. 🔍

### 🧠 Concept. 📚

A prime number is a positive integer greater than 1 that has exactly two distinct positive factors: 1 and itself. 🎯

A composite number is a positive integer greater than 1 that has more than two positive factors. 📐

### ✅ Solution. 🧮

**Number 17. 🔍**

The only positive factors of 17 are 1 and 17. 📋

Therefore, 17 is a prime number. 🟢

**Number 21. 🔍**

\[
21=3\times7
\]

Its positive factors include 1, 3, 7 and 21. 📚

Therefore, 21 is a composite number. 🔴

**Number 29. 🔍**

The square root of 29 is approximately 5.39, so it is sufficient to test prime divisors 2, 3 and 5. 🧮

29 is not divisible by any of these numbers. 🎯

Therefore, 29 is a prime number. 🟢

**Number 35. 🔍**

\[
35=5\times7
\]

Its positive factors include 1, 5, 7 and 35. 📚

Therefore, 35 is a composite number. 🔴

### 🏆 Final Answer. 🎯

| Number. 🔢 | Classification. 🧠 | Reason. 🔍 |
|---:|---|---|
| 17 | Prime. 🟢 | Exactly two positive factors. |
| 21 | Composite. 🔴 | Divisible by 3 and 7. |
| 29 | Prime. 🟢 | No prime divisor up to its square root. |
| 35 | Composite. 🔴 | Divisible by 5 and 7. |

---

## Q7. Sequence Identification. 🔄

**Question:** Find the next two terms of the sequence \(3,6,12,24,48,\ldots\). 📊

### ✅ Solution. 🧠

Observe the relationship between consecutive terms. 🔍

\[
6=3\times2
\]

\[
12=6\times2
\]

\[
24=12\times2
\]

\[
48=24\times2
\]

Therefore, every term is twice the previous term. 🔄

**Next term. 🥇**

\[
48\times2=96
\]

**Following term. 🥈**

\[
96\times2=192
\]

### 🏆 Final Answer. 🎯

\[
\boxed{3,6,12,24,48,96,192}
\]

### 📐 Mathematical Relationship. 🧮

The sequence is a geometric progression with first term \(a=3\) and common ratio \(r=2\). 📚

Its general term is: 🧠

\[
a_n=ar^{n-1}
\]

Therefore: 🎯

\[
\boxed{a_n=3\times2^{n-1}}
\]

---

## Q8. Summation. ➕

**Question:** Evaluate \(\sum_{i=1}^{5}i\). 🧮

### ✅ Solution. 🧠

The summation symbol represents the addition of values generated by an expression over a specified index range. 📚

Expand the summation. 🔍

\[
\sum_{i=1}^{5}i
\]

\[
=1+2+3+4+5
\]

\[
=15
\]

The sum can also be calculated using the natural-number summation formula. 📐

\[
S_n=\frac{n(n+1)}{2}
\]

Substitute \(n=5\). 🎯

\[
S_5=\frac{5(5+1)}{2}
\]

\[
=\frac{5\times6}{2}
\]

\[
=15
\]

### 🏆 Final Answer. 🎯

\[
\boxed{15}
\]

Both methods produce the same result. ✅

---

## Q9. Mathematical Relationships. 🧩

**Question:** A program processes 8 records per iteration for 5 iterations, with no record processed more than once. 💻

### ✅ Solution. 🧠

The total number of processed records is calculated by multiplying the number of records processed per iteration by the number of iterations. 🔢

Given: 📥

\[
\text{Records per iteration}=8
\]

\[
\text{Number of iterations}=5
\]

Therefore: 🧮

\[
\text{Total records}=8\times5
\]

\[
=40
\]

### 🏆 Final Answer. 🎯

\[
\boxed{40\text{ records}}
\]

The program processes 40 distinct records in total. 📊

---

## Q10. Logical and Mathematical Reasoning. 🧠

**Question:** Evaluate the statement that every multiple of 10 is divisible by 5, but every multiple of 5 is not necessarily divisible by 10. 🔍

### ✅ Solution. 📐

The statement is true because every integer multiple of 10 can be represented as \(10k\), which is also divisible by 5. 🧮

Mathematically: 📚

\[
10k=5(2k)
\]

Therefore, every multiple of 10 is divisible by 5. 🟢

However, every multiple of 5 is not necessarily divisible by 10. ⚠️

For example: 👇🏻

\[
5=5\times1
\]

But 5 is not divisible by 10 without a remainder. 🔍

Similarly, 15 and 25 are multiples of 5 but are not multiples of 10. 🧠

### 🏆 Final Answer. 🎯

**The statement is TRUE.** ✅

Every multiple of 10 is a multiple of 5, but the reverse is not always true. 🔗

---

# 💻 4. Section C — Computational Applications. ⚙️

**Questions:** 2 | **Maximum Marks:** 10. 🏆

## Q11. Algorithm to Calculate Factorial. ❗

**Input:** \(n=5\). 📥

**Expected Output:** \(120\). 📤

### 1. Mathematical Definition. 🧮

The factorial of a non-negative integer \(n\) is the product of all positive integers from 1 through \(n\), with the special definition \(0!=1\). 📚

\[
n!=
\begin{cases}
1, & n=0\\
n\times(n-1)!, & n>0
\end{cases}
\]

For the given input: 🎯

\[
5!=5\times4\times3\times2\times1=120
\]

### 2. Algorithm. ⚙️

1. Start the algorithm. 🚀
2. Read the integer \(n\). 📥
3. Validate that \(n\) is non-negative and within the supported input range. 🛡️
4. Initialise `factorial = 1`. 🔢
5. Repeat from `i = 1` through `n`. 🔄
6. Multiply `factorial` by `i`. ✖️
7. Display the factorial. 📤
8. Stop. 🏁

### 3. Pseudocode. 📝

```text
ALGORITHM Factorial(n)

    IF n < 0 THEN
        PRINT "Invalid input"
        RETURN
    END IF

    factorial ← 1

    FOR i ← 1 TO n DO
        factorial ← factorial × i
    END FOR

    PRINT factorial

END ALGORITHM
```

### 4. Dry Run. 🔍

Given: 📥

\[
n=5
\]

Initialisation: 🎯

\[
factorial=1
\]

| Iteration. 🔄 | i. 🔢 | Calculation. 🧮 | Factorial. 📊 |
|---|---:|---|---:|
| Initial. 🟢 | — | Initial value. | 1 |
| 1. 🥇 | 1 | \(1\times1\) | 1 |
| 2. 🥈 | 2 | \(1\times2\) | 2 |
| 3. 🥉 | 3 | \(2\times3\) | 6 |
| 4. 🏅 | 4 | \(6\times4\) | 24 |
| 5. 🏆 | 5 | \(24\times5\) | 120 |

Final result: 🎯

\[
\boxed{5!=120}
\]

### 5. C++20 Implementation. 💻

```cpp
#include <iostream>
using namespace std;

int main() {
    int n;
    unsigned long long factorial = 1;

    cout << "Enter a non-negative integer: ";
    cin >> n;

    if (n < 0) {
        cout << "Invalid input";
        return 0;
    }

    if (n > 20) {
        cout << "Input exceeds the supported range";
        return 0;
    }

    for (int i = 1; i <= n; i++) {
        factorial *= i;
    }

    cout << "Factorial = " << factorial << '\n';

    return 0;
}
```

The implementation uses `unsigned long long`, which can represent \(20!\) but not \(21!\). ⚠️

### 6. Complexity Analysis. 📊

The loop executes \(n\) times for positive \(n\). 🔄

Therefore, the time complexity is: ⏱️

\[
\boxed{O(n)}
\]

The algorithm uses a fixed number of variables independent of \(n\). 💾

Therefore, its auxiliary-space complexity is: 🎯

\[
\boxed{O(1)}
\]

**Important:** The mathematical factorial grows rapidly, so fixed-width integer implementations require an explicit input-range restriction or arbitrary-precision arithmetic. 🧠

---

## Q12. Algorithm to Calculate the Sum of Digits. 🔢

**Input:** \(n=4729\). 📥

**Expected Output:** \(22\). 📤

### 1. Mathematical Approach. 🧠

The sum of digits of a non-negative decimal integer can be calculated by repeatedly extracting its last digit and adding that digit to an accumulator. 🔍

The last digit is obtained using the modulo operator `% 10`, while integer division by 10 removes that digit. 🧮

For example: 📚

\[
4729\mod10=9
\]

\[
4729/10=472
\]

Repeat this operation until the remaining number becomes zero. 🔄

### 2. Algorithm. ⚙️

1. Start the algorithm. 🚀
2. Read a non-negative integer \(n\). 📥
3. Initialise `sum = 0`. 🔢
4. Extract the last digit using `n % 10`. 🔍
5. Add the extracted digit to `sum`. ➕
6. Remove the last digit using integer division by 10. ➗
7. Repeat while \(n>0\). 🔄
8. Display the final sum. 📤
9. Stop. 🏁

### 3. Pseudocode. 📝

```text
ALGORITHM SumOfDigits(n)

    IF n < 0 THEN
        PRINT "Invalid input"
        RETURN
    END IF

    sum ← 0

    WHILE n > 0 DO

        digit ← n MOD 10

        sum ← sum + digit

        n ← n DIV 10

    END WHILE

    PRINT sum

END ALGORITHM
```

### 4. Dry Run. 🔍

Given: 📥

\[
n=4729
\]

Initialisation: 🎯

\[
sum=0
\]

| Iteration. 🔄 | Current n. 🔢 | Extracted Digit. 📍 | Updated Sum. ➕ | Remaining n. ➗ |
|---|---:|---:|---:|---:|
| 1. 🥇 | 4729 | 9 | 9 | 472 |
| 2. 🥈 | 472 | 2 | 11 | 47 |
| 3. 🥉 | 47 | 7 | 18 | 4 |
| 4. 🏅 | 4 | 4 | 22 | 0 |

The loop terminates because the remaining value of \(n\) becomes zero. 🏁

Final calculation: 🧮

\[
9+2+7+4=22
\]

### 🏆 Final Answer. 🎯

\[
\boxed{22}
\]

### 5. C++20 Implementation. 💻

```cpp
#include <iostream>
using namespace std;

int main() {
    long long n;
    int sum = 0;

    cout << "Enter a non-negative integer: ";
    cin >> n;

    if (n < 0) {
        cout << "Invalid input";
        return 0;
    }

    while (n > 0) {
        int digit = n % 10;

        sum += digit;

        n /= 10;
    }

    cout << "Sum of digits = " << sum << '\n';

    return 0;
}
```

For an input of zero, the loop executes zero times and the result remains zero, which is correct. ✅

### 6. Complexity Analysis. 📊

Let \(d\) represent the number of decimal digits in the input number. 🔢

Each iteration removes exactly one digit. 🔄

Therefore, the time complexity is: ⏱️

\[
\boxed{O(d)}
\]

The algorithm uses a fixed number of variables, so its auxiliary-space complexity is: 💾

\[
\boxed{O(1)}
\]

For a positive integer \(n\), the number of decimal digits is proportional to \(\log_{10}(n)\), so the time complexity can also be expressed as \(O(\log n)\). 🧮

---

# ⚠️ 5. Common Mathematical and Programming Mistakes. 🐛

Review these common mistakes before considering the assessment complete. 🔍

| Mistake. ❌ | Correct Understanding. ✅ |
|---|---|
| Treating binary as base 10. 🚫 | Binary uses base 2 positional weights. 🔢 |
| Forgetting \(0!=1\). ⚠️ | Zero factorial is defined as 1. ❗ |
| Stopping the Euclidean algorithm too early. 🛑 | Continue until the remainder becomes zero. 🧮 |
| Treating every multiple of 5 as a multiple of 10. 🚫 | Only multiples of 5 that are also even are multiples of 10. 🔍 |
| Confusing a sequence pattern with a guaranteed unique rule. ⚠️ | A finite sequence may admit multiple possible continuation rules. 🧠 |
| Forgetting integer division in digit extraction. 🐛 | Use integer division to remove the last decimal digit. ➗ |
| Ignoring integer overflow in factorial. 🚨 | Check the numeric type's supported range. 💻 |
| Assuming every logarithm has the same base. ⚠️ | Specify the base when it matters. 📐 |

---

# 📊 6. Detailed Evaluation Summary. 🏆

| Section. 📚 | Maximum Marks. 🎯 | Evaluation Focus. 🧠 |
|---|---:|---|
| Section A. 🔢 | 10 | Numerical accuracy and calculation. |
| Section B. 🧠 | 10 | Mathematical reasoning and explanation. |
| Section C. 💻 | 10 | Algorithm design and computational application. |
| **Total. 🏆** | **30** | **Mathematical and Computational Foundations.** |

### 🎓 Suggested Performance Interpretation. 📈

| Percentage. 📊 | Interpretation. 🧠 |
|---|---|
| 90–100%. 🟣 | Excellent mathematical understanding. 🌟 |
| 80–89%. 🟢 | Strong mathematical foundation. 🚀 |
| 70–79%. 🔵 | Good understanding. 💪 |
| 60–69%. 🟡 | Developing mathematical ability. 🌱 |
| 40–59%. 🟠 | Additional practice required. 🔧 |
| Below 40%. 🔴 | Revisit foundational mathematical concepts. 📚 |

These are internal learning benchmarks rather than official AKTU grading rules. 🎯

---

# 🏁 7. Final Self-Review Checklist. 🧠

Before progressing to the next assessment, verify that you can independently perform the following tasks. 🎯

- [ ] 🔢 Convert binary numbers into decimal.
- [ ] 🧮 Identify positive factors of an integer.
- [ ] ❗ Calculate factorial values.
- [ ] 🔍 Apply the Euclidean algorithm.
- [ ] ⚡ Evaluate exponential expressions.
- [ ] 🧠 Identify prime and composite numbers.
- [ ] 🔄 Recognise basic numerical sequences.
- [ ] ➕ Evaluate summations.
- [ ] 📐 Explain basic mathematical relationships.
- [ ] 💻 Develop an iterative factorial algorithm.
- [ ] 🔢 Develop a digit-summation algorithm.
- [ ] 📊 Analyse basic time and auxiliary-space complexity.

---

# 💗 8. Final Learning Principle. 🚀

Mathematics is not separate from programming; it provides the reasoning foundation used to construct and analyse computational solutions. 🧠

Every calculation should help you understand the underlying relationship, and every algorithm should demonstrate how that relationship can be executed systematically. 💻

> 🏆 **Do not memorise mathematical procedures blindly; understand the relationships, derive the operations and learn how to translate them into algorithms.** 🧮🚀
