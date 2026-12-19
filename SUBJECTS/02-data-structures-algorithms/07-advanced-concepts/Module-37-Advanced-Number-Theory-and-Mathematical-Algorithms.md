# Module 37 — Advanced Number Theory & Mathematical Algorithms 🔢

> **Teaching computers to reason about numbers, discover mathematical structures and solve computationally expensive problems efficiently.** 🧠

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 37 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Mathematics, Complexity Analysis, Recursion, Bit Manipulation and Basic Number Theory |
| Main Focus | Prime Numbers, Modular Arithmetic, GCD, CRT, Number-Theoretic Algorithms, Fast Exponentiation and Mathematical Optimisation |

---

# 0. Welcome to the Mathematical Algorithm Laboratory 🧪

Imagine your computer receives this problem. 💻

```text
Calculate:

2^1,000,000
```

You might think:

"Easy, just multiply 2 one million times!" 😭

But there is a problem. ⚠️

The answer contains approximately 301,030 decimal digits. 🤯

A normal C++ `int` or `long long` cannot store it. 📦

Even calculating it through one million ordinary multiplication operations would be unnecessarily expensive. 🐢

So how do professional algorithms approach this problem? 🤔

They use mathematical properties to reduce the amount of work. ⚡

For example, instead of:

\[
2^{1000000}
\]

being calculated through one million sequential multiplications, we can repeatedly square the base. 🚀

\[
2^2=4
\]

\[
2^4=16
\]

\[
2^8=256
\]

\[
2^{16}=65536
\]

The exponent doubles at every step. 🧠

This is the intuition behind **Binary Exponentiation**, which we will study in detail. ❤️

## 0.1 What Is Number Theory?

Number Theory is the branch of mathematics concerned with integers and their properties. 🔢

It studies:

- Divisibility. ➗
- Prime numbers. 🔍
- Factors and multiples. 🧩
- Greatest Common Divisor. 📐
- Modular arithmetic. 🔄
- Congruences. 🎯
- Integer equations. 🧮
- Number patterns. 🧠

## 0.2 What Are Mathematical Algorithms?

Mathematical algorithms use mathematical observations to solve computational problems efficiently. 💻

For example:

| Problem | Mathematical Tool |
|---|---|
| Find prime numbers | Sieve of Eratosthenes |
| Find GCD | Euclidean Algorithm |
| Calculate huge powers | Binary Exponentiation |
| Solve modular equations | Modular Arithmetic |
| Solve simultaneous congruences | Chinese Remainder Theorem |
| Test large numbers for primality | Miller-Rabin |
| Factor large integers | Pollard's Rho |
| Multiply large polynomials efficiently | FFT / NTT |
| Count combinations | Combinatorics |

## 0.3 The Mathematical Algorithm Universe 🌌

```text
                 ADVANCED NUMBER THEORY
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
   DIVISIBILITY          MODULAR            PRIMES
       |                 ARITHMETIC             |
       v                   |                   v
      GCD                  v                 SIEVE
      LCM              CONGRUENCES          MILLER-RABIN
  EUCLIDEAN                 |              POLLARD RHO
       |                   v
       +----------->  CRT & INVERSES
                           |
                           v
                   MATHEMATICAL POWER
                           |
             +-------------+-------------+
             |                           |
             v                           v
        EXPONENTIATION              COMBINATORICS
             |                           |
             v                           v
         FFT / NTT                  CATALAN NUMBERS
```

---

# 1. Integer Mathematics — Understanding the Building Blocks 🔢

Before advanced algorithms, let's understand the numbers we are working with. 🧠

## 1.1 Natural Numbers

Natural numbers are used for counting. 🔢

Depending on mathematical convention, zero may or may not be included. 📌

For this module, we will use:

\[
\mathbb{N}_0=\{0,1,2,3,4,\ldots\}
\]

## 1.2 Integers

Integers include positive numbers, negative numbers and zero. ➕

\[
\mathbb{Z}=\{\ldots,-3,-2,-1,0,1,2,3,\ldots\}
\]

Number theory primarily studies integer relationships. 🧠

## 1.3 Divisibility

A number \(a\) divides another number \(b\) if \(b\) can be expressed as an integer multiple of \(a\). ➗

We write:

\[
a\mid b
\]

Example:

\[
3\mid 12
\]

Because:

\[
12=3\times4
\]

But:

\[
5\nmid12
\]

Because 12 is not an integer multiple of 5. ❌

## 1.4 Factors

Factors are integers that divide a number exactly. 🧩

Example:

```text
Number = 12

Factors:

1, 2, 3, 4, 6, 12
```

## 1.5 Multiples

Multiples are obtained by multiplying a number by integers. 🔄

Example:

```text
Multiples of 5:

5, 10, 15, 20, 25, 30...
```

## 1.6 Prime Numbers

A prime number is an integer greater than 1 that has exactly two positive divisors:

1. 1
2. The number itself.

Examples:

```text
2, 3, 5, 7, 11, 13, 17, 19
```

Important:

**2 is the only even prime number.** 😭

Every other even integer greater than 2 is divisible by 2 and therefore is not prime. 🧠

## 1.7 Composite Numbers

A composite number is an integer greater than 1 with more than two positive divisors. 🔢

Examples:

```text
4, 6, 8, 9, 10, 12, 15
```

Important distinction:

- 1 is neither prime nor composite. 📌
- 0 is neither prime nor composite. 📌

---

# 2. Divisibility Rules and Prime Factorisation 🧩

Prime factorisation means expressing a positive integer as a product of prime numbers. 🔍

Example:

\[
60=2\times2\times3\times5
\]

Or:

\[
60=2^2\times3\times5
\]

This is useful because every integer greater than 1 has a unique prime factorisation, apart from the ordering of factors. 🧠

## 2.1 Factorisation Tree

Let's factorise 60. 🌳

```text
                  60
                 /  \
                2    30
                    /  \
                   2    15
                       /  \
                      3    5
```

Leaves:

```text
2, 2, 3, 5
```

Therefore:

\[
60=2^2\times3\times5
\]

## 2.2 Why Prime Factorisation Matters

It helps us calculate:

- GCD. 📐
- LCM. 🔄
- Number of divisors. 🔢
- Sum of divisors. ➕
- Coprime relationships. 🧠

## 2.3 Number of Divisors

Suppose:

\[
N=p_1^{a_1}p_2^{a_2}\cdots p_k^{a_k}
\]

Then the number of positive divisors is:

\[
\boxed{d(N)=(a_1+1)(a_2+1)\cdots(a_k+1)}
\]

Why? 🤔

Each prime factor can be selected with an exponent ranging from zero to its maximum exponent. 🧩

Example:

\[
60=2^2\times3^1\times5^1
\]

Therefore:

\[
d(60)=(2+1)(1+1)(1+1)
\]

\[
\boxed{d(60)=12}
\]

## 2.4 Sum of Divisors

For the same prime factorisation:

\[
N=p_1^{a_1}p_2^{a_2}\cdots p_k^{a_k}
\]

The sum of positive divisors is:

\[
\boxed{
\sigma(N)=
\prod_{i=1}^{k}
\left(
1+p_i+p_i^2+\cdots+p_i^{a_i}
\right)
}
\]

Example:

\[
60=2^2\times3\times5
\]

Therefore:

\[
\sigma(60)
=
(1+2+4)(1+3)(1+5)
\]

\[
=7\times4\times6
\]

\[
\boxed{168}
\]

## 2.5 C++20 — Generate All Divisors

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

std::vector<long long> getDivisors(long long n) {
    std::vector<long long> divisors;

    for (long long i = 1; i <= n / i; ++i) {
        if (n % i == 0) {
            divisors.push_back(i);

            if (i != n / i) {
                divisors.push_back(n / i);
            }
        }
    }

    std::sort(divisors.begin(), divisors.end());

    return divisors;
}

int main() {
    long long n = 60;

    auto divisors = getDivisors(n);

    for (long long x : divisors) {
        std::cout << x << " ";
    }
}
```

Output:

```text
1 2 3 4 5 6 10 12 15 20 30 60
```

Complexity:

\[
O(\sqrt N+\tau(N)\log\tau(N))
\]

Where \(\tau(N)\) is the number of divisors. 📊

The loop checks only up to the square root because divisors appear in pairs. 🧠

---

# 3. Greatest Common Divisor — GCD 📐

Imagine two ropes:

```text
Rope A = 24 metres
Rope B = 36 metres
```

You want to cut both ropes into equal-sized pieces without leaving any remainder. ✂️

What is the largest possible piece length? 🤔

The answer is:

\[
\boxed{12}
\]

This is the Greatest Common Divisor. ❤️

## 3.1 Definition

The GCD of two integers is the largest positive integer that divides both numbers exactly. 📐

We write:

\[
\gcd(a,b)
\]

Example:

\[
\gcd(24,36)=12
\]

## 3.2 Finding GCD Using Factors

Factors of 24:

```text
1, 2, 3, 4, 6, 8, 12, 24
```

Factors of 36:

```text
1, 2, 3, 4, 6, 9, 12, 18, 36
```

Common factors:

```text
1, 2, 3, 4, 6, 12
```

Largest:

\[
12
\]

This works, but checking every factor is inefficient for large numbers. 🐢

## 3.3 Euclidean Algorithm

The Euclidean Algorithm uses an important mathematical property:

\[
\boxed{\gcd(a,b)=\gcd(b,a\bmod b)}
\]

Why? 🤔

Suppose:

\[
a=qb+r
\]

Every common divisor of \(a\) and \(b\) also divides:

\[
r=a-qb
\]

Likewise, every common divisor of \(b\) and \(r\) divides \(a\). 🧠

Therefore, both pairs have exactly the same common divisors. 🎯

## 3.4 Visual Dry Run

Find:

\[
\gcd(48,18)
\]

```text
Step 1:

48 = 18 × 2 + 12

Therefore:

gcd(48,18) = gcd(18,12)


Step 2:

18 = 12 × 1 + 6

Therefore:

gcd(18,12) = gcd(12,6)


Step 3:

12 = 6 × 2 + 0

Therefore:

gcd(12,6) = 6
```

Final answer:

\[
\boxed{6}
\]

## 3.5 C++20 Implementation

```cpp
#include <iostream>
#include <numeric>

int main() {
    long long a = 48;
    long long b = 18;

    std::cout << std::gcd(a, b);
}
```

Output:

```text
6
```

C++ provides `std::gcd` in the `<numeric>` header. 📌

### Manual Implementation

```cpp
long long gcdManual(long long a, long long b) {
    while (b != 0) {
        long long remainder = a % b;

        a = b;
        b = remainder;
    }

    return a;
}
```

### Complexity

The Euclidean Algorithm has:

\[
\boxed{O(\log(\min(a,b)))}
\]

time complexity for positive inputs, up to constant-factor details. ⚡

---

# 4. Least Common Multiple — LCM 🔄

The LCM is the smallest positive integer divisible by both given positive integers. 🧠

Example:

```text
Multiples of 4:

4, 8, 12, 16, 20, 24...


Multiples of 6:

6, 12, 18, 24, 30...
```

The smallest common multiple is:

\[
\boxed{12}
\]

Therefore:

\[
LCM(4,6)=12
\]

## 4.1 GCD-LCM Relationship

An important formula is:

\[
\boxed{
LCM(a,b)=\frac{|a\times b|}{GCD(a,b)}
}
\]

For positive integers:

\[
LCM(4,6)=\frac{4\times6}{2}
\]

\[
=12
\]

## 4.2 Why Divide Before Multiplying?

This expression:

```cpp
a * b / gcd(a, b)
```

may overflow before division occurs. ⚠️

A safer ordering is:

```cpp
(a / gcd(a, b)) * b
```

But even this multiplication can overflow if the true LCM exceeds the available integer type. 📌

## 4.3 C++20 Implementation

```cpp
#include <iostream>
#include <numeric>
#include <limits>
#include <stdexcept>

long long safeLcm(long long a, long long b) {
    if (a == 0 || b == 0) {
        return 0;
    }

    // This implementation handles positive inputs.
    if (a < 0 || b < 0) {
        throw std::invalid_argument(
            "Inputs must be non-negative"
        );
    }

    long long g = std::gcd(a, b);
    long long reduced = a / g;

    if (reduced >
        std::numeric_limits<long long>::max() / b) {
        throw std::overflow_error("LCM overflow");
    }

    return reduced * b;
}

int main() {
    std::cout << safeLcm(12, 18);
}
```

Output:

```text
36
```

---

# 5. Coprime Numbers and Euler's Totient Function 🔐

Two integers are coprime if their GCD is 1. 🧠

Example:

\[
\gcd(8,15)=1
\]

Therefore, 8 and 15 are coprime. ✅

They do not need to be prime individually. 📌

## 5.1 Euler's Totient Function

Euler's Totient Function, written as:

\[
\phi(n)
\]

counts the positive integers from 1 to \(n\) that are coprime with \(n\). 🔢

Example:

For:

\[
n=8
\]

Numbers from 1 to 8:

```text
1, 2, 3, 4, 5, 6, 7, 8
```

Numbers coprime with 8:

```text
1, 3, 5, 7
```

Therefore:

\[
\boxed{\phi(8)=4}
\]

## 5.2 Totient Formula

If:

\[
n=p_1^{a_1}p_2^{a_2}\cdots p_k^{a_k}
\]

Then:

\[
\boxed{
\phi(n)=
n\prod_{i=1}^{k}
\left(1-\frac{1}{p_i}\right)
}
\]

Only distinct prime factors are included in the product. 📌

Example:

\[
12=2^2\times3
\]

Therefore:

\[
\phi(12)=12
\left(1-\frac12\right)
\left(1-\frac13\right)
\]

\[
=12\times\frac12\times\frac23
\]

\[
\boxed{\phi(12)=4}
\]

## 5.3 Applications

Euler's Totient Function appears in:

- Modular arithmetic. 🔄
- Euler's theorem. 📐
- Number-theoretic algorithms. 🧠
- Foundations of RSA cryptography. 🔐

---

# 6. Sieve of Eratosthenes — Finding Many Prime Numbers 🔍

Suppose you want all prime numbers up to one million. 😭

Testing every number independently using trial division is not the most efficient approach. 🐢

The Sieve of Eratosthenes solves this using a clever marking process. 🚀

## 6.1 The Basic Idea

Imagine a classroom containing numbers from 2 to 30. 🏫

We want to remove every number that is definitely composite. 🧹

Start with 2:

```text
2, 3, 4, 5, 6, 7, 8, 9, 10...
```

2 is prime. Cross out its multiples:

```text
4, 6, 8, 10, 12...
```

Move to 3. Cross out its unmarked multiples:

```text
9, 15, 21, 27...
```

Continue with the next unmarked number. 🔄

Numbers that remain are prime. 🎯

## 6.2 Visualisation

```text
Numbers:

 2  3  4  5  6  7  8  9 10
 P  P  X  P  X  P  X  X  X

11 12 13 14 15 16 17 18 19
 P  X  P  X  X  X  P  X  P

20 21 22 23 24 25 26 27 28
 X  X  X  P  X  X  X  X  X

29 30
 P  X
```

P = Prime.  
X = Composite. 📌

## 6.3 Why Start Crossing from \(i^2\)?

When processing prime \(i\), begin from:

\[
i^2
\]

Why? 🤔

Every smaller multiple:

\[
2i,3i,\ldots,(i-1)i
\]

has already been marked by a smaller prime factor. 🧠

Therefore, starting at \(i^2\) avoids duplicate work. ⚡

## 6.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>

std::vector<bool> sieve(int n) {
    std::vector<bool> isPrime(n + 1, true);

    if (n >= 0) {
        isPrime[0] = false;
    }

    if (n >= 1) {
        isPrime[1] = false;
    }

    for (int i = 2; i <= n / i; ++i) {
        if (isPrime[i]) {
            for (long long j =
                     1LL * i * i;
                 j <= n;
                 j += i) {

                isPrime[static_cast<int>(j)] = false;
            }
        }
    }

    return isPrime;
}

int main() {
    int n = 50;

    auto prime = sieve(n);

    for (int i = 2; i <= n; ++i) {
        if (prime[i]) {
            std::cout << i << " ";
        }
    }
}
```

Output:

```text
2 3 5 7 11 13 17 19 23 29 31 37 41 43 47
```

## 6.5 Complexity

Time:

\[
\boxed{O(N\log\log N)}
\]

Space:

\[
\boxed{O(N)}
\]

## 6.6 Segmented Sieve

What if you want prime numbers between:

```text
1,000,000,000 and 1,000,001,000
```

Creating a normal sieve up to the upper endpoint may waste memory. 😭

A Segmented Sieve solves this by processing only a selected interval. 🎯

### Core Idea

1. Generate primes up to \(\sqrt R\). 🔍
2. Create a marking array for \([L,R]\). 📦
3. Use the small primes to mark composites inside the interval. 🧹
4. Remaining unmarked values are prime. 🎯

For interval length \(K=R-L+1\), the working interval storage is:

\[
O(K)
\]

in addition to the base-prime storage. 📊

This is particularly useful for large-range prime queries. 🚀

---

# 7. Prime Factorisation Algorithms 🧩

Prime factorisation is the process of breaking a number into prime factors. 🔍

For small numbers, trial division is sufficient. 🧠

For very large integers, more advanced techniques are required. ⚡

## 7.1 Trial Division

Example:

\[
84
\]

Divide by 2:

\[
84/2=42
\]

Divide by 2 again:

\[
42/2=21
\]

Divide by 3:

\[
21/3=7
\]

Finally:

\[
\boxed{84=2^2\times3\times7}
\]

### C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <utility>

std::vector<std::pair<long long, int>>
factorize(long long n) {

    std::vector<std::pair<long long, int>> factors;

    if (n < 1) {
        return factors;
    }

    for (long long p = 2; p <= n / p; ++p) {
        if (n % p == 0) {
            int count = 0;

            while (n % p == 0) {
                n /= p;
                ++count;
            }

            factors.push_back({p, count});
        }
    }

    if (n > 1) {
        factors.push_back({n, 1});
    }

    return factors;
}

int main() {
    auto factors = factorize(84);

    for (auto [prime, exponent] : factors) {
        std::cout << prime << "^" << exponent << " ";
    }
}
```

Output:

```text
2^2 3^1 7^1
```

Worst-case trial-division complexity:

\[
O(\sqrt N)
\]

for an integer \(N\). 📊

## 7.2 Pollard's Rho Algorithm

Trial division becomes impractical for large integers. 😭

Pollard's Rho is a probabilistic factorisation algorithm that can find non-trivial factors of large composite integers much more efficiently in many cases. 🚀

### The Intuition

Imagine two runners moving around a circular track. 🏃

They travel using different speeds and eventually their positions may reveal a useful mathematical relationship. 🔄

Pollard's Rho uses a related idea with modular sequences. 🧠

A common sequence is:

\[
f(x)=(x^2+c)\bmod n
\]

We generate values and calculate GCDs of differences:

\[
\gcd(|x-y|,n)
\]

If the result is a non-trivial factor, we have discovered useful information. 🎯

### Important Components

- Modular polynomial sequence. 🔄
- Floyd or Brent cycle detection. 🐢
- GCD computation. 📐
- Randomised starting values. 🎲
- Recursive factorisation. 🧩

### Important Caveat

Pollard's Rho is not a deterministic guarantee of fast factorisation for every input. ⚠️

Its expected practical behaviour depends on the factors of the input and implementation choices. 📌

### Applications

- Competitive programming. 🏆
- Integer factorisation. 🔍
- Mathematical computation. 🧮

---

# 8. Modular Arithmetic — Mathematics with Remainders 🔄

Imagine a clock. 🕒

After 12 o'clock, the next hour is 1, not 13. 😭

Why? 🤔

Because clocks operate cyclically. 🔄

This is a simple example of modular arithmetic. ❤️

## 8.1 Definition

When an integer \(a\) is divided by positive integer \(m\), the remainder is:

\[
a\bmod m
\]

Example:

\[
17\bmod5=2
\]

Because:

\[
17=5\times3+2
\]

## 8.2 Congruence

Two integers are congruent modulo \(m\) if they leave the same remainder when divided by \(m\). 📐

We write:

\[
\boxed{a\equiv b\pmod m}
\]

Example:

\[
17\equiv2\pmod5
\]

Because:

\[
17\bmod5=2
\]

and:

\[
2\bmod5=2
\]

## 8.3 Modular Addition

\[
(a+b)\bmod m
\]

Example:

\[
(8+9)\bmod7
\]

\[
17\bmod7=3
\]

## 8.4 Modular Subtraction

\[
(a-b)\bmod m
\]

Example:

\[
(4-9)\bmod7
\]

The mathematical result is:

\[
-5\bmod7=2
\]

In C++, the `%` operator may produce a negative remainder for negative operands. ⚠️

A normalisation function is useful:

```cpp
long long normalizeMod(long long x, long long mod) {
    return ((x % mod) + mod) % mod;
}
```

This assumes `mod > 0` and that the intermediate addition does not overflow. 📌

## 8.5 Modular Multiplication

\[
(a\times b)\bmod m
\]

Example:

\[
(8\times9)\bmod7
\]

\[
72\bmod7=2
\]

## 8.6 Modular Properties

Addition:

\[
(a+b)\bmod m
=
((a\bmod m)+(b\bmod m))\bmod m
\]

Multiplication:

\[
(ab)\bmod m
=
((a\bmod m)(b\bmod m))\bmod m
\]

These properties let us keep intermediate values smaller. 🧠

However, multiplying two reduced `long long` values can still overflow before taking the modulus. ⚠️

For sufficiently large moduli, use a safe multiplication technique, such as a wider integer type where supported or repeated doubling. 🛡️

---

# 9. Modular Exponentiation — Calculating Huge Powers ⚡

Now return to our earlier challenge. 😭

Calculate:

\[
2^{1000000}\bmod1000000007
\]

Calculating the complete power first would be impractical. 📦

Instead, repeatedly square and reduce modulo the given number. 🚀

## 9.1 Binary Exponentiation

Suppose:

\[
a^n
\]

If \(n\) is even:

\[
a^n=(a^{n/2})^2
\]

If \(n\) is odd:

\[
a^n=a\times a^{n-1}
\]

This allows us to reduce the exponent quickly. 🧠

## 9.2 Example

Calculate:

\[
3^{13}
\]

Write 13 in binary:

\[
13=(1101)_2
\]

Therefore:

\[
13=8+4+1
\]

So:

\[
3^{13}=3^8\times3^4\times3
\]

We only need to generate powers by repeated squaring. ⚡

```text
3^1
 |
 v
3^2
 |
 v
3^4
 |
 v
3^8
```

## 9.3 C++20 Implementation

```cpp
#include <iostream>

long long modPow(
    long long base,
    long long exponent,
    long long mod
) {
    if (mod <= 0 || exponent < 0) {
        throw std::invalid_argument("Invalid input");
    }

    long long result = 1 % mod;
    base %= mod;

    while (exponent > 0) {
        if (exponent & 1LL) {
            result = (result * base) % mod;
        }

        base = (base * base) % mod;
        exponent >>= 1;
    }

    return result;
}

int main() {
    std::cout << modPow(
        3, 13, 1000000007
    );
}
```

Output:

```text
1594323
```

**Important:** This implementation is safe only when the intermediate products fit in `long long`. ⚠️

For a modulus near \(10^9\), the product of two reduced residues is generally within the signed 64-bit range. 📌

For larger moduli, replace multiplication with an overflow-safe modular multiplication routine. 🛡️

## 9.4 Complexity

Each iteration approximately halves the exponent. 🔄

Therefore:

\[
\boxed{O(\log n)}
\]

time complexity and:

\[
\boxed{O(1)}
\]

auxiliary space. 🚀

---

# 10. Extended Euclidean Algorithm — Finding Mathematical Relationships 📐

The ordinary Euclidean Algorithm finds GCD. 🔍

The Extended Euclidean Algorithm finds something more powerful. 🧠

It finds integers \(x\) and \(y\) such that:

\[
\boxed{ax+by=\gcd(a,b)}
\]

This is called Bézout's Identity. ❤️

## 10.1 Example

Find \(x\) and \(y\) satisfying:

\[
30x+18y=6
\]

Euclidean Algorithm:

\[
30=18+12
\]

\[
18=12+6
\]

\[
12=2\times6
\]

Now work backwards:

\[
6=18-12
\]

Substitute:

\[
12=30-18
\]

Therefore:

\[
6=18-(30-18)
\]

\[
6=-30+2(18)
\]

Thus:

\[
\boxed{x=-1,\quad y=2}
\]

## 10.2 C++20 Implementation

```cpp
#include <iostream>
#include <tuple>

std::tuple<long long, long long, long long>
extendedGCD(long long a, long long b) {

    if (b == 0) {
        long long g = (a >= 0 ? a : -a);

        long long x = (a >= 0 ? 1 : -1);

        return {g, x, 0};
    }

    auto [g, x1, y1] =
        extendedGCD(b, a % b);

    long long x = y1;
    long long y = x1 - (a / b) * y1;

    return {g, x, y};
}

int main() {
    auto [g, x, y] = extendedGCD(30, 18);

    std::cout << "GCD: " << g << '\n';
    std::cout << "x: " << x << '\n';
    std::cout << "y: " << y << '\n';
}
```

One valid output:

```text
GCD: 6
x: -1
y: 2
```

This implementation assumes intermediate arithmetic fits in `long long`; extreme inputs require overflow-aware handling. 📌

## 10.3 Applications

- Modular inverse. 🔐
- Linear Diophantine equations. 🧮
- Chinese Remainder Theorem. 📐
- Cryptographic mathematics. 🔒

---

# 11. Modular Multiplicative Inverse 🔐

A normal reciprocal of 5 is:

\[
\frac15
\]

But modular arithmetic does not use ordinary fractions in the same way. 🧠

Instead, we search for an integer \(x\) satisfying:

\[
\boxed{ax\equiv1\pmod m}
\]

This \(x\) is called the modular multiplicative inverse of \(a\) modulo \(m\). 🔐

## 11.1 Example

Find the inverse of 3 modulo 7. 🤔

We want:

\[
3x\equiv1\pmod7
\]

Try:

\[
x=5
\]

Because:

\[
3\times5=15
\]

And:

\[
15\bmod7=1
\]

Therefore:

\[
\boxed{3^{-1}\equiv5\pmod7}
\]

## 11.2 When Does an Inverse Exist?

An inverse exists exactly when:

\[
\boxed{\gcd(a,m)=1}
\]

Why? 🤔

Because an inverse requires integers \(x\) and \(k\) satisfying:

\[
ax-km=1
\]

By Bézout's Identity, this is possible exactly when the GCD is 1. 🧠

## 11.3 Inverse Using Extended GCD

```cpp
#include <iostream>
#include <numeric>
#include <optional>

long long extendedGCD(
    long long a,
    long long b,
    long long& x,
    long long& y
) {
    if (b == 0) {
        x = 1;
        y = 0;
        return a;
    }

    long long x1, y1;

    long long g = extendedGCD(
        b, a % b, x1, y1
    );

    x = y1;
    y = x1 - (a / b) * y1;

    return g;
}

std::optional<long long> modInverse(
    long long a,
    long long mod
) {
    if (mod <= 1) {
        return std::nullopt;
    }

    long long x, y;

    long long g = extendedGCD(
        a, mod, x, y
    );

    if (g != 1) {
        return std::nullopt;
    }

    return ((x % mod) + mod) % mod;
}

int main() {
    auto inverse = modInverse(3, 7);

    if (inverse) {
        std::cout << *inverse;
    } else {
        std::cout << "Inverse does not exist";
    }
}
```

Output:

```text
5
```

This compact implementation assumes the extended-GCD intermediates fit in `long long`. 📌

## 11.4 Fermat's Little Theorem

If \(p\) is prime and \(a\) is not divisible by \(p\):

\[
a^{p-1}\equiv1\pmod p
\]

Therefore:

\[
\boxed{a^{-1}\equiv a^{p-2}\pmod p}
\]

This provides another way to calculate modular inverses when the modulus is prime. ⚡

---

# 12. Euler's Theorem and Fermat's Little Theorem 📐

These theorems reveal deep relationships between modular powers and coprime numbers. 🧠

## 12.1 Fermat's Little Theorem

If \(p\) is prime and:

\[
p\nmid a
\]

Then:

\[
\boxed{a^{p-1}\equiv1\pmod p}
\]

Example:

\[
2^6=64
\]

For \(p=7\):

\[
64\bmod7=1
\]

Therefore:

\[
2^6\equiv1\pmod7
\]

## 12.2 Euler's Theorem

Euler's theorem generalises Fermat's theorem. 🚀

If:

\[
\gcd(a,n)=1
\]

Then:

\[
\boxed{a^{\phi(n)}\equiv1\pmod n}
\]

Where:

\[
\phi(n)
\]

is Euler's Totient Function. 📌

## 12.3 Relationship

When \(n=p\) is prime:

\[
\phi(p)=p-1
\]

Therefore, Euler's theorem becomes Fermat's Little Theorem. 🧠

---

# 13. Chinese Remainder Theorem — Solving Several Remainder Conditions 🧩

Imagine a mysterious number. 🕵️

You know:

```text
When divided by 3, remainder = 2

When divided by 5, remainder = 3

When divided by 7, remainder = 2
```

Can you find the number? 🤔

This is a Chinese Remainder Theorem problem. 🚀

## 13.1 Mathematical Form

We have:

\[
x\equiv a_1\pmod{m_1}
\]

\[
x\equiv a_2\pmod{m_2}
\]

\[
\cdots
\]

The theorem provides conditions for solving these simultaneous congruences. 📐

## 13.2 Pairwise Coprime Moduli

When the moduli are pairwise coprime, there is a unique solution modulo their product. 🎯

For our example:

\[
x\equiv2\pmod3
\]

\[
x\equiv3\pmod5
\]

\[
x\equiv2\pmod7
\]

Try:

\[
x=23
\]

Check:

\[
23\bmod3=2
\]

\[
23\bmod5=3
\]

\[
23\bmod7=2
\]

Therefore:

\[
\boxed{x\equiv23\pmod{105}}
\]

All solutions are:

\[
x=23+105k
\]

for integer \(k\). 🧠

## 13.3 Why Is It Useful?

It combines multiple remainder conditions into one mathematical solution. 🔗

Applications include:

- Modular arithmetic problems. 🔄
- Competitive programming. 🏆
- Scheduling mathematics. 📅
- Cryptographic constructions. 🔐
- Large integer calculations. 🔢

## 13.4 Important Non-Coprime Case

The moduli do not always need to be pairwise coprime for a solution to exist. 📌

For two congruences:

\[
x\equiv a\pmod m
\]

\[
x\equiv b\pmod n
\]

A solution exists exactly when:

\[
\boxed{\gcd(m,n)\mid(b-a)}
\]

When a solution exists, it is unique modulo:

\[
\operatorname{lcm}(m,n)
\]

This generalised form is important in advanced implementations. 🧠

---

# 14. Linear Diophantine Equations 🧮

A Diophantine equation is an equation where we seek integer solutions. 🔢

Example:

\[
3x+5y=17
\]

We need integer values of \(x\) and \(y\). 🧠

## 14.1 Existence Condition

For:

\[
ax+by=c
\]

An integer solution exists exactly when:

\[
\boxed{\gcd(a,b)\mid c}
\]

Example:

\[
6x+9y=20
\]

Here:

\[
\gcd(6,9)=3
\]

But:

\[
3\nmid20
\]

Therefore, there is no integer solution. ❌

Now consider:

\[
6x+9y=21
\]

Since:

\[
3\mid21
\]

Integer solutions exist. ✅

## 14.2 Applications

- Integer optimisation. 📐
- Coin problems. 🪙
- Mathematical programming. 💻
- Modular equations. 🔄

---

# 15. Miller-Rabin — Probabilistic Primality Testing 🔬

The Sieve of Eratosthenes works well when we need many primes up to a manageable limit. 🔍

But what if someone gives us a huge integer and asks:

"Is this number prime?" 🤔

Testing every possible divisor can be too slow. 🐢

Miller-Rabin provides a much faster primality-testing approach. 🚀

## 15.1 Core Mathematical Idea

For an odd integer \(n>2\), express:

\[
n-1=d\cdot2^s
\]

where \(d\) is odd. 📐

Then test whether selected bases satisfy particular modular conditions. 🔍

For an odd prime \(n\), a base \(a\) coprime to \(n\) satisfies:

\[
a^d\equiv1\pmod n
\]

or, for some \(r\) with \(0\le r<s\):

\[
a^{d2^r}\equiv-1\pmod n
\]

If neither condition holds, \(n\) is definitely composite. ❌

## 15.2 Visual Workflow

```text
             Input n
                |
                v
          Handle Small Cases
                |
                v
        Write n - 1 = d × 2^s
                |
                v
          Choose Base a
                |
                v
       Calculate a^d mod n
                |
          +-----+-----+
          |           |
          v           v
         1 or       Other Value
         -1             |
          |             v
          |        Repeated Squaring
          |             |
          +------+------+ 
                 |
                 v
          Test Conditions
                 |
          +------+------+
          |             |
          v             v
        Pass          Fail
          |             |
          v             v
     Try More Bases   Composite
```

## 15.3 Deterministic and Probabilistic Versions

The standard Miller-Rabin test is probabilistic when bases are chosen randomly. 🎲

However, for unsigned 64-bit integers, there are known finite witness sets that make the test deterministic over that bounded domain. 📌

The correctness of a particular witness set depends on its exact documented range. 🧠

## 15.4 Complexity

Each witness test uses modular exponentiation:

\[
O(\log n)
\]

modular multiplications, with the arithmetic cost depending on the integer size and multiplication implementation. 📊

With \(k\) bases, the high-level operation count is:

\[
O(k\log n)
\]

modular multiplications. ⚡

## 15.5 Applications

- Large-integer primality testing. 🔍
- Cryptographic mathematics. 🔐
- Competitive programming. 🏆
- Mathematical computation. 🧮

---

# 16. Pollard's Rho — Advanced Integer Factorisation 🌀

Now let's go one step beyond primality testing. 🚀

Suppose we know that a huge integer is composite. 🧠

We want to discover its non-trivial factors. 🔍

Pollard's Rho is a widely studied algorithm for this task. 🌀

## 16.1 The Basic Idea

Consider a sequence:

\[
x_{i+1}=(x_i^2+c)\bmod n
\]

Because there are only finitely many possible residues modulo \(n\), the sequence eventually repeats. 🔄

Cycle-detection techniques can detect relationships between sequence values. 🐢

Then we calculate:

\[
\gcd(|x-y|,n)
\]

A non-trivial GCD can reveal a factor of \(n\). 🎯

## 16.2 Why Does GCD Help?

Suppose:

\[
n=pq
\]

If two sequence values become equal modulo \(p\), then:

\[
p\mid(x-y)
\]

Therefore:

\[
\gcd(x-y,n)
\]

may reveal \(p\). 🧠

## 16.3 Floyd's Cycle Detection

The algorithm can use:

- Slow pointer: advances once. 🐢
- Fast pointer: advances twice. 🏃

This is similar to cycle detection in linked lists. 🔗

## 16.4 Important Limitations

- Randomisation affects practical performance. 🎲
- A run may fail to find a factor and need restarting. 🔄
- Arithmetic must be overflow-safe. 🛡️
- Pollard's Rho is not a replacement for cryptographically secure factorisation. 🔐

---

# 17. Combinatorics — Counting Without Generating Everything 🧮

Combinatorics studies counting arrangements and selections. 🔢

Instead of listing every possibility, we use mathematical formulas to count them. 🧠

## 17.1 Factorial

Factorial is the product of positive integers up to a given number. ✖️

\[
n!=n(n-1)(n-2)\cdots1
\]

Example:

\[
5!=5\times4\times3\times2\times1
\]

\[
\boxed{120}
\]

By convention:

\[
\boxed{0!=1}
\]

## 17.2 Permutations

Permutation means arranging objects where order matters. 🔄

Suppose we have:

```text
A, B, C
```

Possible arrangements:

```text
ABC
ACB
BAC
BCA
CAB
CBA
```

Total:

\[
3!=6
\]

For selecting \(r\) ordered objects from \(n\) distinct objects:

\[
\boxed{
{}^nP_r=\frac{n!}{(n-r)!}
}
\]

## 17.3 Combinations

Combination means selecting objects where order does not matter. 🧩

For selecting 2 students from 4:

```text
A, B, C, D
```

Possible selections:

```text
AB
AC
AD
BC
BD
CD
```

Total:

\[
\boxed{
{}^nC_r=\frac{n!}{r!(n-r)!}
}
\]

For the example:

\[
{}^4C_2=\frac{4!}{2!2!}=6
\]

## 17.4 Pascal's Identity

One of the most useful identities is:

\[
\boxed{
{}^nC_r=
{}^{n-1}C_{r-1}
+
{}^{n-1}C_r
}
\]

This forms the mathematical foundation of Pascal's Triangle. 🔺

## 17.5 Pascal's Triangle

```text
             1
           1   1
         1   2   1
       1   3   3   1
     1   4   6   4   1
   1   5  10  10   5   1
```

Every interior value is the sum of the two values above it. 🧠

## 17.6 C++20 — Binomial Coefficient Using DP

```cpp
#include <iostream>
#include <vector>

long long nCr(int n, int r) {
    if (r < 0 || r > n) {
        return 0;
    }

    r = std::min(r, n - r);

    std::vector<long long> dp(r + 1, 0);

    dp[0] = 1;

    for (int i = 1; i <= n; ++i) {
        for (int j = std::min(i, r); j >= 1; --j) {
            dp[j] += dp[j - 1];
        }
    }

    return dp[r];
}

int main() {
    std::cout << nCr(5, 2);
}
```

Output:

```text
10
```

This implementation is suitable only when intermediate and final values fit in `long long`. ⚠️

For large combinations, use arbitrary-precision integers or modular combinatorics. 🔢

## 17.7 Applications

- Counting problems. 🔢
- Probability. 🎲
- Dynamic Programming. 🧠
- Competitive programming. 🏆
- Graph counting. 🌐

---

# 18. Catalan Numbers — Counting Special Structures 🌳

Catalan numbers appear in many combinatorial problems. 🧠

The first few are:

```text
1, 1, 2, 5, 14, 42, 132...
```

## 18.1 Formula

The \(n\)-th Catalan number is:

\[
\boxed{
C_n=\frac{1}{n+1}\binom{2n}{n}
}
\]

## 18.2 Where Do They Appear?

Catalan numbers count:

- Valid balanced parenthesis sequences. 🪄
- Different binary tree structures. 🌳
- Certain polygon triangulations. 🔺
- Valid stack operation sequences. 📚
- Paths that stay on one side of a boundary. 🛤️

## 18.3 Example — Balanced Parentheses

For two pairs of parentheses:

```text
(())
()()
```

There are exactly two valid sequences. 🎯

Therefore:

\[
C_2=2
\]

For three pairs:

```text
((()))
(()())
(())()
()(())
()()()
```

Therefore:

\[
C_3=5
\]

## 18.4 Recurrence

\[
\boxed{
C_0=1
}
\]

\[
\boxed{
C_{n+1}=
\sum_{i=0}^{n}
C_iC_{n-i}
}
\]

This recurrence is useful in dynamic programming. 🧠

---

# 19. Modular Combinatorics — Huge Combinations with Modulo 🔄

Competitive programming frequently asks:

\[
\binom{n}{r}\bmod p
\]

where \(n\) may be very large. 😭

Calculating factorials directly can overflow. ⚠️

Modular combinatorics provides a solution. 🚀

## 19.1 Factorial Precomputation

Define:

\[
fact[i]=i!\bmod p
\]

Then:

\[
\binom{n}{r}
=
\frac{n!}{r!(n-r)!}
\]

Modulo a prime \(p\), when the denominators are non-zero modulo \(p\), division is replaced by modular multiplication with inverses. 🔐

Therefore:

\[
\boxed{
\binom{n}{r}
\equiv
fact[n]\cdot invFact[r]\cdot invFact[n-r]
\pmod p
}
\]

## 19.2 Important Conditions

The standard factorial and inverse-factorial technique requires:

- A prime modulus \(p\). 📌
- \(n<p\). 📌
- Factorials and inverses precomputed within valid bounds. 📌

For \(n\ge p\), more advanced methods such as Lucas's Theorem or factorial algorithms designed for the modulus are needed. 🧠

## 19.3 Applications

- Huge combination calculations. 🔢
- Probability problems. 🎲
- Counting paths. 🛤️
- Competitive programming. 🏆

---

# 20. Fast Fourier Transform — Multiplying Polynomials Quickly 🌊

Now we enter a major advanced algorithm. 🤯

Suppose we need to multiply two large polynomials. 🧮

Example:

\[
A(x)=1+2x+3x^2
\]

\[
B(x)=4+5x
\]

Ordinary multiplication:

\[
A(x)B(x)
\]

\[
=4+13x+22x^2+15x^3
\]

For small polynomials, this is easy. 😊

For enormous polynomials, naive multiplication can become expensive. 😭

## 20.1 Polynomial Multiplication

Represent polynomials by coefficient arrays. 📦

```text
A = [1, 2, 3]

B = [4, 5]
```

The result is:

```text
C = [4, 13, 22, 15]
```

Naive multiplication requires:

\[
O(NM)
\]

coefficient multiplications for polynomial lengths \(N\) and \(M\). 📊

## 20.2 FFT's Big Idea

FFT stands for Fast Fourier Transform. 🌊

It efficiently computes a Discrete Fourier Transform using a divide-and-conquer strategy. 🧠

Instead of directly performing many calculations, it separates the polynomial into even-indexed and odd-indexed coefficients. 🔄

```text
Polynomial
    |
    +------+
    |      |
    v      v
  Even    Odd
    |      |
    +------+
       |
       v
 Combine Results
       |
       v
 Fourier Transform
```

## 20.3 The DFT

For a sequence \(a_0,a_1,\ldots,a_{n-1}\), the Discrete Fourier Transform is:

\[
A_k=
\sum_{j=0}^{n-1}
a_j\omega_n^{jk}
\]

where:

\[
\omega_n=e^{-2\pi i/n}
\]

is a primitive \(n\)-th root of unity under the chosen convention. 📐

## 20.4 FFT Complexity

A well-implemented radix-2 FFT requires:

\[
\boxed{O(N\log N)}
\]

time for a transform of length \(N\), assuming the length is a power of two. ⚡

Polynomial multiplication then uses:

1. Transform both coefficient arrays. 🔄
2. Multiply corresponding transformed values. ✖️
3. Apply the inverse transform. 🔙

This gives approximately:

\[
\boxed{O(N\log N)}
\]

time after padding to a sufficient transform length. 🚀

## 20.5 Why Is FFT Important?

- Large polynomial multiplication. 🧮
- Signal processing. 🎵
- Convolution. 🔗
- Scientific computing. 🔬
- Image processing. 🖼️

---

# 21. Number Theoretic Transform — FFT Using Modular Arithmetic 🔢

FFT commonly uses complex numbers and floating-point arithmetic. 🌊

But sometimes we need exact modular arithmetic. 🧠

That is where the Number Theoretic Transform comes in. 🚀

## 21.1 Basic Idea

The NTT performs a Fourier-like transform using modular roots of unity rather than complex roots. 🔄

Instead of:

\[
e^{-2\pi i/n}
\]

we use an appropriate modular root of unity. 📐

## 21.2 Why Is It Useful?

Floating-point FFT may introduce rounding errors. ⚠️

NTT can perform exact calculations modulo a suitable prime. 🎯

A commonly used modulus is:

\[
998244353
\]

It supports radix-2 transforms up to a large power-of-two length because:

\[
998244353-1=119\times2^{23}
\]

## 21.3 Requirements

For a standard NTT of length \(N\), the modulus \(p\) must provide a suitable primitive \(N\)-th root of unity. 📌

Typically:

\[
N\mid(p-1)
\]

when working in the prime field modulo \(p\). 🧠

## 21.4 Applications

- Fast polynomial multiplication. 🧮
- Competitive programming. 🏆
- Exact modular convolution. 🔗
- Large combinatorial calculations. 🔢

---

# 22. Matrix Exponentiation — Fast Repeated Transformations 🧮

Suppose you want to calculate the Fibonacci number:

\[
F_{1000000}
\]

The basic recursive method is hopelessly slow. 😭

Even ordinary linear iteration requires one million steps. 🐢

Matrix exponentiation can reduce repeated transformations to logarithmic exponentiation. 🚀

## 22.1 Fibonacci Recurrence

\[
F_n=F_{n-1}+F_{n-2}
\]

With:

\[
F_0=0,\quad F_1=1
\]

This can be represented using:

\[
\begin{bmatrix}
F_n\\
F_{n-1}
\end{bmatrix}
=
\begin{bmatrix}
1&1\\
1&0
\end{bmatrix}
\begin{bmatrix}
F_{n-1}\\
F_{n-2}
\end{bmatrix}
\]

Therefore:

\[
\boxed{
\begin{bmatrix}
F_n\\
F_{n-1}
\end{bmatrix}
=
\begin{bmatrix}
1&1\\
1&0
\end{bmatrix}^{n-1}
\begin{bmatrix}
1\\
0
\end{bmatrix}
}
\]

## 22.2 Why Does This Help?

We can calculate a matrix power using binary exponentiation. ⚡

The number of matrix multiplications becomes:

\[
O(\log n)
\]

For a fixed \(2\times2\) matrix, each multiplication takes constant time. 📊

## 22.3 Applications

- Fibonacci calculations. 🔢
- Linear recurrence relations. 📐
- Transition systems. 🔄
- Counting paths in graphs. 🌐
- Dynamic programming optimisation. 🧠

---

# 23. Advanced Mathematical Optimisation 🧠

Mathematical observations often transform an apparently expensive problem into a much simpler one. ⚡

## 23.1 Symmetry

If two parts of a problem are mathematically identical, avoid calculating both independently. 🔄

Example:

\[
\binom{n}{r}=\binom{n}{n-r}
\]

Therefore, when calculating combinations, use:

\[
r=\min(r,n-r)
\]

to reduce work. 🚀

## 23.2 Precomputation

If a value will be needed many times, calculate it once and reuse it. 📦

Example:

- Prime sieve. 🔍
- Factorial arrays. 🔢
- Inverse factorials. 🔐
- Prefix products. 📊

## 23.3 Mathematical Reduction

Sometimes a problem looks like it requires exploring every possible value. 😭

But divisibility, parity, modular constraints or bounds may eliminate most possibilities. 🧠

## 23.4 Meet in the Middle

For some exponential problems, split the input into two halves. ✂️

If the original complexity is:

\[
O(2^N)
\]

a meet-in-the-middle approach may reduce it to approximately:

\[
O(2^{N/2})
\]

per half, plus sorting or lookup costs. ⚡

This technique connects directly with Module 28. 🔗

---

# 24. Mathematical Algorithms in Cryptography 🔐

Number theory forms an important mathematical foundation of public-key cryptography. 🧠

## 24.1 RSA Overview

RSA is a public-key cryptographic algorithm based on properties of modular arithmetic and the computational difficulty of factoring suitably chosen large integers. 🔐

Its mathematical foundation includes:

- Prime numbers. 🔢
- GCD. 📐
- Euler's Totient Function. 🧮
- Modular inverses. 🔄
- Modular exponentiation. ⚡

## 24.2 Simplified Mathematical Structure

Choose two distinct large primes:

\[
p,\ q
\]

Calculate:

\[
n=pq
\]

Then:

\[
\phi(n)=(p-1)(q-1)
\]

Choose an exponent \(e\) satisfying:

\[
\gcd(e,\phi(n))=1
\]

Calculate \(d\) such that:

\[
ed\equiv1\pmod{\phi(n)}
\]

This is a simplified mathematical outline, not a complete secure RSA implementation. 🛡️

Real cryptographic systems require carefully specified padding, key generation, validation and implementation protections. ⚠️

## 24.3 Important Engineering Lesson

Understanding modular arithmetic does not automatically make a cryptographic implementation secure. 🔐

Never invent your own cryptographic protocol for production systems. 🛡️

Use established, audited cryptographic libraries. 💻

---

# 25. C++20 Mathematical Engineering Practices 💻

Mathematical algorithms are especially sensitive to integer overflow, signedness and invalid assumptions. ⚠️

## 25.1 Integer Types

| Type | Typical Purpose |
|---|---|
| `int` | Small integer calculations |
| `long long` | Larger integer calculations |
| `unsigned long long` | Non-negative 64-bit integer calculations |
| `__int128` | Wider intermediate arithmetic on supported compilers |
| Arbitrary Precision | Integers larger than built-in types |

The exact widths of standard integer types depend on the implementation, except for their specified minimum ranges. 📌

## 25.2 Integer Overflow

Consider:

```cpp
long long a = 9'000'000'000LL;
long long b = 9'000'000'000LL;

long long result = a * b;
```

The mathematical result exceeds the range of signed 64-bit integers. ⚠️

Signed overflow in C++ is undefined behaviour. 🚨

## 25.3 Wider Intermediate Arithmetic

On compilers supporting GNU/Clang `__int128`:

```cpp
__int128 product =
    static_cast<__int128>(a) * b;
```

This can protect intermediate multiplication when the result fits in the wider type. 🛡️

However, `__int128` is a compiler extension, not standard C++20. 📌

## 25.4 Arbitrary-Precision Integers

When integers can become extremely large, use a suitable arbitrary-precision library. 🔢

For example, Boost Multiprecision provides:

```cpp
#include <boost/multiprecision/cpp_int.hpp>

using boost::multiprecision::cpp_int;
```

Then:

```cpp
cpp_int value = 1;

for (int i = 0; i < 1000; ++i) {
    value *= 2;
}
```

The value can grow beyond the built-in integer limits. 🚀

## 25.5 Testing Mathematical Algorithms

Always test:

- Zero. 0️⃣
- One. 1️⃣
- Negative inputs where supported. ➖
- Equal values. ⚖️
- Coprime values. 🔗
- Very large values. 🔢
- Overflow boundaries. ⚠️
- Invalid moduli. 🚫
- Prime and composite inputs. 🔍

---

# 26. Algorithm Complexity Reference 📊

| Algorithm | Time Complexity | Auxiliary Space |
|---|---:|---:|
| Trial Division Primality | O(√N) | O(1) |
| Divisor Enumeration | O(√N) | O(τ(N)) for stored output |
| Euclidean GCD | O(log min(a,b)) | O(1) iterative |
| Extended GCD | O(log min(a,b)) | O(log min(a,b)) recursive |
| Sieve of Eratosthenes | O(N log log N) | O(N) |
| Segmented Sieve | Interval-dependent | O(√R + R-L+1) including base primes |
| Binary Exponentiation | O(log exponent) | O(1) iterative |
| Modular Inverse | O(log m) | Implementation-dependent |
| Miller-Rabin | O(k log n) modular multiplications | O(1) auxiliary |
| Pollard's Rho | Input-dependent expected behaviour | Implementation-dependent |
| Pascal DP | O(nr) | O(r) |
| Fast Fourier Transform | O(N log N) | O(N) |
| Number Theoretic Transform | O(N log N) | O(N) |
| Matrix Exponentiation | O(d³ log n) | O(d²) for straightforward fixed-matrix storage |

Here:

- \(N\) represents an integer limit or sequence length depending on the algorithm. 🔢
- \(k\) is the number of Miller-Rabin bases. 🔍
- \(d\) is matrix dimension. 📐
- \(\tau(N)\) is the number of divisors. 🧩
- FFT/NTT transform size is usually padded to a suitable length. 📦

These bounds describe common implementations and assumptions rather than every possible implementation. 📌

---

# 27. AKTU Examination Preparation 🎓

Important theoretical questions:

1. Define prime and composite numbers. 🔢
2. Explain prime factorisation. 🧩
3. Explain the Euclidean Algorithm with an example. 📐
4. Derive the relationship between GCD and LCM. 🔄
5. Explain the Sieve of Eratosthenes. 🔍
6. Explain modular arithmetic. 📊
7. Explain Binary Exponentiation. ⚡
8. Explain Extended Euclidean Algorithm. 🧠
9. Define modular multiplicative inverse. 🔐
10. State Fermat's Little Theorem. 📐
11. Explain Euler's Totient Function. 🔢
12. State and explain the Chinese Remainder Theorem. 🧩
13. Explain Miller-Rabin primality testing. 🔬
14. Explain Pollard's Rho factorisation. 🌀
15. Explain Fast Fourier Transform. 🌊
16. Explain Number Theoretic Transform. 🔢
17. Explain permutations and combinations. 🧮
18. Explain Catalan numbers. 🌳
19. Explain matrix exponentiation. 📐
20. Discuss mathematical algorithm complexity. 📊

## Important Numerical Problems

- Calculate GCD and LCM. 🧮
- Find prime factors. 🔍
- Calculate the number of divisors. 🔢
- Calculate modular powers. ⚡
- Find modular inverses. 🔐
- Solve simultaneous congruences. 🧩
- Calculate binomial coefficients. 🎯
- Calculate Fibonacci numbers using matrices. 🌳

---

# 28. GATE Preparation 🧠

Focus on mathematical reasoning rather than memorising formulas. 📐

Important concepts:

- Divisibility and prime factorisation. 🔢
- Euclidean Algorithm. 📏
- Modular congruences. 🔄
- Coprime integers. 🔗
- Fermat's Little Theorem. 📐
- Euler's Totient Function. 🧮
- Chinese Remainder Theorem. 🧩
- Modular inverses. 🔐
- Combinatorial identities. 📚
- Recurrence relations. 🔄
- Complexity analysis. 📊

### Thinking Questions

**Q1.** If:

\[
\gcd(a,b)=1
\]

what does this tell us? 🤔

**Answer:** The two integers are coprime and share no positive common divisor other than 1. 🧠

**Q2.** Why does binary exponentiation require logarithmic iterations? 🤔

**Answer:** Because each iteration approximately halves the remaining exponent. ⚡

**Q3.** Does every integer greater than 1 have a prime factorisation? 🤔

**Answer:** Yes, and the factorisation is unique apart from the ordering of prime factors. 📌

**Q4.** When does a modular inverse exist? 🤔

**Answer:**

\[
\gcd(a,m)=1
\]

**Q5.** Why does the Sieve begin marking multiples at \(p^2\)? 🤔

**Answer:** Smaller multiples have already been marked by smaller prime factors. 🧠

---

# 29. Industry, Competitive Programming and Engineering Applications 💼

Advanced mathematical algorithms appear in many engineering domains. 🚀

## 29.1 Competitive Programming

Common applications:

- Prime queries. 🔍
- Modular arithmetic. 🔄
- Fast exponentiation. ⚡
- Combinatorics. 🧮
- Number factorisation. 🧩
- Polynomial multiplication. 🌊

## 29.2 Cryptography

Number-theoretic concepts support:

- RSA mathematics. 🔐
- Modular exponentiation. ⚡
- Prime generation. 🔍
- GCD and modular inverses. 📐

## 29.3 Signal Processing

FFT is widely used for:

- Frequency analysis. 🎵
- Digital signal processing. 📊
- Convolution. 🔗
- Filtering. 🎛️

## 29.4 Scientific Computing

Mathematical algorithms support:

- Numerical simulation. 🔬
- Polynomial calculations. 🧮
- Large integer computation. 🔢
- Optimisation. 📈

## 29.5 Systems Engineering

These ideas can appear in:

- Cryptographic libraries. 🔐
- Performance-sensitive mathematical code. ⚡
- Scientific software. 🔬
- Data processing pipelines. 📊
- Secure communication systems. 🌐

---

# 30. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Divisibility and Factors | 10 |
| Prime Numbers and Sieve | 15 |
| GCD, LCM and Euclidean Algorithm | 10 |
| Modular Arithmetic | 15 |
| Binary Exponentiation | 10 |
| Modular Inverse and CRT | 10 |
| Miller-Rabin and Factorisation | 10 |
| Combinatorics | 15 |
| FFT and NTT | 10 |
| Matrix Exponentiation | 10 |
| **Total** | **115** |

For every major problem, practise:

1. Understanding the problem. 🧠
2. Developing a brute-force approach. 🐢
3. Identifying mathematical properties. 📐
4. Designing an optimised algorithm. ⚡
5. Proving correctness. 📚
6. Implementing in C++20. 💻
7. Analysing complexity. 📊
8. Testing edge cases. 🧪

---

# 31. Engineering Project — NumberCore 🔢

## Project Name

**NumberCore — Advanced Mathematical Algorithm Toolkit**

## Objective

Build a reusable C++20 mathematical library. 🚀

## Component 1 — Prime Engine

Implement:

- Prime testing. 🔍
- Sieve of Eratosthenes. 🧹
- Segmented Sieve. 📦
- Prime factorisation. 🧩
- Divisor enumeration. 🔢

## Component 2 — GCD Engine

Implement:

- Euclidean Algorithm. 📐
- Extended Euclidean Algorithm. 🧠
- LCM. 🔄
- Modular inverse. 🔐
- Linear Diophantine equations. 🧮

## Component 3 — Modular Mathematics

Implement:

- Modular addition. ➕
- Modular multiplication. ✖️
- Modular exponentiation. ⚡
- Modular inverse. 🔐
- Chinese Remainder Theorem. 🧩

## Component 4 — Advanced Prime Engine

Implement:

- Miller-Rabin. 🔬
- Pollard's Rho. 🌀
- Recursive factorisation. 🌳
- Large integer testing. 🔢

## Component 5 — Combinatorics Engine

Implement:

- Factorials. 🧮
- Permutations. 🔄
- Combinations. 🧩
- Pascal's Triangle. 🔺
- Catalan numbers. 🌳
- Modular combinations. 🔐

## Component 6 — Polynomial Engine

Implement:

- Naive polynomial multiplication. ✖️
- FFT multiplication. 🌊
- NTT multiplication. 🔢
- Convolution. 🔗

## Component 7 — Mathematical Benchmarking

Compare:

- Trial division versus Sieve. ⚖️
- Ordinary exponentiation versus Binary Exponentiation. 🚀
- Naive polynomial multiplication versus FFT. 🌊
- Different modular multiplication strategies. 📊

## Evaluation

| Component | Weight |
|---|---:|
| Mathematical Correctness | 25% |
| Algorithm Implementation | 20% |
| Complexity Analysis | 15% |
| Testing | 15% |
| Performance | 15% |
| Documentation | 10% |

---

# 32. Testing and Debugging Laboratory 🧪

Mathematical algorithms can fail in ways that are difficult to notice. ⚠️

A program may produce the correct answer for small inputs but fail for large values because of overflow. 😭

Use a systematic testing strategy. 🧠

## 32.1 Prime Testing

Test:

```text
0
1
2
3
4
9
17
25
97
```

Check both prime and composite cases. 🔍

## 32.2 GCD Testing

Test:

```text
gcd(48, 18)
gcd(7, 13)
gcd(100, 10)
gcd(0, 12)
gcd(12, 12)
```

## 32.3 Modular Arithmetic Testing

Test:

- Negative values. ➖
- Zero. 0️⃣
- Modulus 1. 🔢
- Invalid modulus. 🚫
- Large operands. 📦
- Overflow boundaries. ⚠️

## 32.4 Differential Testing

Compare an advanced algorithm against a simpler trusted implementation. 🧪

Example:

```text
Generate Random Integer
         |
         v
Trial Division
         |
         v
Miller-Rabin
         |
         v
Compare Results
         |
     +---+---+
     |       |
   Match   Mismatch
     |       |
     v       v
   Pass    Investigate
```

## 32.5 Performance Testing

Measure:

- Runtime. ⏱️
- Memory consumption. 📦
- Input size. 🔢
- Compiler configuration. ⚙️
- Number of repetitions. 🔄

Never compare algorithms using inconsistent testing conditions. 📌

---

# 33. Thinking Skills Laboratory 🧠

## Challenge 1 — Prime Recognition

Is 91 prime? 🤔

**Solution:**

\[
91=7\times13
\]

Therefore, 91 is composite. ❌

## Challenge 2 — GCD Reasoning

Find:

\[
\gcd(84,30)
\]

Solution:

\[
84=30\times2+24
\]

\[
30=24+6
\]

\[
24=6\times4
\]

Therefore:

\[
\boxed{6}
\]

## Challenge 3 — Modular Arithmetic

Calculate:

\[
37\bmod8
\]

Solution:

\[
37=8\times4+5
\]

Therefore:

\[
\boxed{5}
\]

## Challenge 4 — Modular Power

Calculate:

\[
2^{10}\bmod7
\]

Solution:

\[
2^{10}=1024
\]

\[
1024\bmod7=2
\]

Therefore:

\[
\boxed{2}
\]

## Challenge 5 — Modular Inverse

Find the inverse of 4 modulo 9. 🤔

We need:

\[
4x\equiv1\pmod9
\]

Try:

\[
x=7
\]

Because:

\[
4\times7=28
\]

\[
28\bmod9=1
\]

Therefore:

\[
\boxed{4^{-1}\equiv7\pmod9}
\]

## Challenge 6 — Divisor Counting

Given:

\[
72=2^3\times3^2
\]

Number of divisors:

\[
(3+1)(2+1)
\]

\[
\boxed{12}
\]

## Challenge 7 — CRT

Given:

\[
x\equiv1\pmod3
\]

\[
x\equiv2\pmod5
\]

Find the smallest non-negative solution. 🤔

Check:

\[
7\bmod3=1
\]

\[
7\bmod5=2
\]

Therefore:

\[
\boxed{x=7}
\]

## Challenge 8 — Algorithm Selection

You need to generate every prime number up to 10 million. 🔍

Which algorithm is more appropriate than testing each integer independently? 🤔

**Answer:** Sieve of Eratosthenes. 🚀

## Challenge 9 — Large Exponent

You need to calculate:

\[
7^{10^{12}}\bmod m
\]

What is the appropriate technique? 🤔

**Answer:** Binary Modular Exponentiation, with overflow-safe modular multiplication. ⚡

## Challenge 10 — Polynomial Multiplication

You must multiply two very large polynomials. 🧮

Which algorithm can reduce the complexity compared with naive multiplication? 🤔

**Answer:** FFT or NTT, depending on the required numerical representation and exactness. 🌊

---

# 34. Mini Assessment 📝

### Q1

Which number is neither prime nor composite? 🔢

A. 2  
B. 1  
C. 3  
D. 5  

### Q2

What does GCD represent? 📐

A. Greatest Common Divisor  
B. General Counting Division  
C. Greatest Common Difference  
D. General Common Data  

### Q3

What is the time complexity of the Sieve of Eratosthenes? 🔍

A. O(N²)  
B. O(N log log N)  
C. O(2^N)  
D. O(N!)  

### Q4

Which algorithm efficiently calculates large powers using repeated squaring? ⚡

A. Bubble Sort  
B. Binary Exponentiation  
C. Linear Search  
D. DFS  

### Q5

When does a modular inverse of \(a\) modulo \(m\) exist? 🔐

A. Always  
B. When gcd(a,m)=1  
C. Only when a is prime  
D. Only when m is even  

### Q6

Which theorem is a generalisation of Fermat's Little Theorem? 📐

A. Euler's Theorem  
B. Pythagoras' Theorem  
C. Bayes' Theorem  
D. Master Theorem  

### Q7

What is the primary purpose of CRT? 🧩

A. Sorting  
B. Solving simultaneous congruences  
C. Searching arrays  
D. Tree traversal  

### Q8

Which algorithm is commonly used for probabilistic primality testing? 🔬

A. Miller-Rabin  
B. Merge Sort  
C. Prim  
D. KMP  

### Q9

Which algorithm is used for fast polynomial multiplication? 🌊

A. FFT  
B. BFS  
C. Binary Search  
D. Kruskal  

### Q10

What is the complexity of binary exponentiation in terms of exponent \(n\)? ⚡

A. O(n²)  
B. O(n)  
C. O(log n)  
D. O(2^n)  

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | A |
| Q3 | B |
| Q4 | B |
| Q5 | B |
| Q6 | A |
| Q7 | B |
| Q8 | A |
| Q9 | A |
| Q10 | C |

---

# 35. Module 37 Completion Checklist ✅

## Mathematical Foundations

- [ ] Understand integers and divisibility. 🔢
- [ ] Understand prime and composite numbers. 🔍
- [ ] Understand prime factorisation. 🧩
- [ ] Calculate divisor count and divisor sum. 📐
- [ ] Understand coprime numbers. 🔗
- [ ] Understand Euler's Totient Function. 🧠

## Number-Theoretic Algorithms

- [ ] Implement Euclidean GCD. 📐
- [ ] Implement LCM safely. 🔄
- [ ] Implement Sieve of Eratosthenes. 🔍
- [ ] Understand Segmented Sieve. 📦
- [ ] Implement Trial Division. 🧩
- [ ] Understand Pollard's Rho. 🌀
- [ ] Understand Miller-Rabin. 🔬

## Modular Mathematics

- [ ] Understand modular arithmetic. 🔄
- [ ] Implement modular exponentiation. ⚡
- [ ] Understand Extended Euclidean Algorithm. 📐
- [ ] Calculate modular inverses. 🔐
- [ ] Understand Fermat's Little Theorem. 🧠
- [ ] Understand Euler's Theorem. 📚
- [ ] Understand Chinese Remainder Theorem. 🧩
- [ ] Solve linear Diophantine equations. 🧮

## Combinatorics

- [ ] Understand factorials. 🔢
- [ ] Understand permutations. 🔄
- [ ] Understand combinations. 🧩
- [ ] Understand Pascal's Triangle. 🔺
- [ ] Understand Catalan numbers. 🌳
- [ ] Implement modular combinations. 🔐

## Advanced Mathematics

- [ ] Understand FFT. 🌊
- [ ] Understand NTT. 🔢
- [ ] Understand convolution. 🔗
- [ ] Understand matrix exponentiation. 🧮
- [ ] Understand mathematical optimisation. 🧠

## Engineering

- [ ] Implement NumberCore. 💻
- [ ] Test overflow boundaries. 🛡️
- [ ] Perform differential testing. 🧪
- [ ] Benchmark mathematical algorithms. 📊
- [ ] Document mathematical assumptions. 📚

---

# 36. Final Mental Model — The Number Theory Universe 🌌

```text
                     NUMBER THEORY
                           |
            +--------------+--------------+
            |              |              |
            v              v              v
        DIVISIBILITY     PRIME          MODULAR
            |           NUMBERS        ARITHMETIC
            |              |              |
            v              v              v
          GCD            SIEVE          CONGRUENCES
          LCM          FACTORISATION       |
            |              |              v
            |              v             CRT
            |          MILLER-RABIN       |
            |          POLLARD RHO        v
            |                         INVERSES
            +--------------+--------------+
                           |
                           v
                  MATHEMATICAL POWER
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
         COMBINATORICS    FFT/NTT     MATRICES
             |             |             |
             v             v             v
          CATALAN       CONVOLUTION   RECURRENCES
```

## The Most Important Mental Models ❤️

| Concept | Remember It As |
|---|---|
| GCD | Largest shared divisor |
| LCM | Smallest shared multiple |
| Prime Factorisation | Breaking a number into prime building blocks |
| Sieve | Eliminate multiples to discover primes |
| Euclidean Algorithm | Replace a pair with a smaller equivalent GCD problem |
| Modular Arithmetic | Mathematics with repeating remainders |
| Binary Exponentiation | Repeated squaring instead of repeated multiplication |
| Extended GCD | Find coefficients that construct the GCD |
| Modular Inverse | Multiplicative undo operation under a modulus |
| CRT | Combine multiple remainder conditions |
| Miller-Rabin | Efficient primality testing |
| Pollard's Rho | Discover factors using modular sequences and GCD |
| Combinatorics | Count possibilities without generating everything |
| FFT | Transform polynomial multiplication into faster pointwise multiplication |
| NTT | Fourier-like multiplication in modular arithmetic |
| Matrix Exponentiation | Accelerate repeated linear transformations |

---

# Module 37 — Advanced Number Theory & Mathematical Algorithms 🔢

**Stage:** VII — Advanced Concepts  
**Track:** Advanced Mathematical and Algorithmic Concepts  
**Previous Module:** Module 36 — Advanced String Algorithms 🔤  
**Next Module:** Module 38 — Advanced Computational Geometry & Spatial Algorithms 📐  

> **Final engineering challenge:** Build NumberCore, a reusable mathematical toolkit capable of solving prime-number problems, modular equations, large exponentiation, combinatorial calculations and polynomial multiplication efficiently. 🚀

Remember: the strongest programmers do not merely calculate faster. 🧠

They discover mathematical properties that make unnecessary calculations disappear. ⚡
