# Chapter 15 — Strings and Character Array Processing 🧵💻

> **Module 03 — C Programming Foundations**  
> **Part 04 — Data Handling & Memory Management**

---

# 1. Learning Objectives 🎯

Is chapter ke end tak tu:

- Character arrays aur strings ka difference understand karega.
- C mein string representation samajh payega.
- Null character `'\0'` ka role explain kar payega.
- Strings declare, initialize aur access kar payega.
- `scanf()`, `fgets()` aur `puts()` use kar payega.
- `strlen()`, `strcpy()`, `strcat()` aur `strcmp()` implement kar payega.
- Standard library functions ke bina string operations implement kar payega.
- String reversal, palindrome aur character-frequency programs bana payega.
- String arrays aur arrays of strings understand kar payega.
- Buffer overflow aur unsafe string handling identify kar payega.
- Real-world text-processing applications develop kar payega.

**Engineering objective:** Character-based data ko safely store, process, validate aur manipulate karna. 🚀

---

# 2. String Kya Hoti Hai? 🤔

Bhai, ek simple question!

Agar humein kisi student ka naam store karna ho:

```text
Aman
```

Toh C mein kaise store karenge?

Pichhle chapter mein humne arrays seekhe the.

Character array use karenge:

```c
char name[5] = {'A', 'm', 'a', 'n', '\0'};
```

Lekin ye `'\0'` kya hai? 😏

Iska naam hai **Null Character**.

C mein string ko null character se terminate kiya jaata hai.

## Definition

**A string in C is a sequence of characters terminated by a null character (`'\0'`).**

Simple language:

C string ek character sequence hai jiska ending marker `'\0'` hota hai.

### Example

```c
char name[] = "Aman";
```

Internally:

```text
A   m   a   n   \0
```

Compiler automatically terminating null character include karta hai.

### Memory Representation

```text
String: "Aman"

Index       Character

  0             A
  1             m
  2             a
  3             n
  4            \0

       +----+----+----+----+------+
       | A  | m  | a  | n  | \0   |
       +----+----+----+----+------+
```

Notice:

String `"Aman"` mein 4 visible characters hain.

Lekin storage ke liye 5 characters chahiye because null terminator bhi store hota hai.

---

# 3. Does C Have a Built-in String Data Type? 🧠

Bahut important concept!

C mein Java ke `String`, Python ke `str` ya C++ ke `std::string` jaisa built-in string type nahi hota.

C strings character arrays ke through represent hoti hain.

Example:

```c
char name[20] = "Aman";
```

Yahan `name` ek character array hai.

Its declared capacity 20 characters hai.

String ke actual characters:

```text
A m a n \0
```

Remaining elements zero-initialized hain because initialization string literal se hui hai.

### Character vs String

| Character | String |
|---|---|
| Single character | Character sequence |
| Example: `'A'` | Example: `"Aman"` |
| Character constant | String literal |
| `char` object | Usually `char` array |
| No string terminator required | Requires `'\0'` |

### Example

```c
char ch = 'A';

char str[] = "A";
```

Memory:

```text
ch:

+----+
| A  |
+----+


str:

+----+------+
| A  | \0   |
+----+------+
```

Bhai, ek character aur ek string same cheez nahi hain! 😂

---

# 4. Null Character — `'\0'` 🛑

Ab string ka sabse important concept.

Null character:

```c
'\0'
```

Iska numeric value zero hota hai.

Ye string ke end ko indicate karta hai.

Example:

```c
char name[] = {'A', 'm', 'a', 'n', '\0'};
```

Agar hum null terminator remove kar dein:

```c
char name[] = {'A', 'm', 'a', 'n'};
```

Toh ye character array hai, lekin valid null-terminated C string nahi hai.

Aise array ko string functions ya `%s` ke saath use karna unsafe ho sakta hai because they may continue reading beyond the array until a zero byte is encountered.

### Visual Representation

```text
VALID STRING:

+----+----+----+----+------+
| A  | m  | a  | n  | \0   |
+----+----+----+----+------+
                     ^
                     |
               String ends


NOT NULL-TERMINATED:

+----+----+----+----+
| A  | m  | a  | n  |
+----+----+----+----+

No terminating null character!
```

### Important

`'\0'` aur `'0'` different hain.

| Expression | Meaning |
|---|---|
| `'\0'` | Null character, value 0 |
| `'0'` | Character digit zero |
| `0` | Integer zero |
| `"0"` | String containing digit zero and terminator |

Example:

```c
printf("%d\n", '\0');
printf("%d\n", '0');
```

Common ASCII-compatible systems par output:

```text
0
48
```

Character encoding implementation ka detail hai; C standard ASCII encoding universally require nahi karta.

---

# 5. String Declaration and Initialization 📝

C mein strings declare karne ke several methods hain.

## Method 1 — String Literal

```c
char name[] = "Aman";
```

Compiler size automatically determine karega.

Required size:

```text
4 visible characters + 1 null character = 5
```

## Method 2 — Explicit Size

```c
char name[20] = "Aman";
```

Array capacity 20 hai.

## Method 3 — Character-by-Character Initialization

```c
char name[] = {'A', 'm', 'a', 'n', '\0'};
```

## Method 4 — Empty String

```c
char name[20] = "";
```

Array ka first element null character hoga.

## Method 5 — Designated Initialization

```c
char text[5] = {
    [0] = 'H',
    [1] = 'i'
};
```

Remaining elements zero-initialized honge.

Result:

```text
H i \0 \0 \0
```

### Important Difference

```c
char a[] = "Hello";
```

Valid string.

```c
char b[5] = "Hello";
```

C mein valid character array initialization hai, lekin terminating null character ke liye space nahi hai. Isliye `b` null-terminated string nahi hai.

`printf("%s", b)` use karna safe nahi hai.

Correct:

```c
char b[6] = "Hello";
```

---

# 6. String Memory Representation 🧠

Ab memory ke andar jhaankte hain! 🔍

Consider:

```c
char name[] = "Aman";
```

Assume base address:

```text
2000
```

Character size:

```text
1 byte
```

Memory representation:

| Address | Character |
|---:|---|
| 2000 | A |
| 2001 | m |
| 2002 | a |
| 2003 | n |
| 2004 | `\0` |

Diagram:

```text
Address

2000   +------+
       |  A   |
       +------+

2001   +------+
       |  m   |
       +------+

2002   +------+
       |  a   |
       +------+

2003   +------+
       |  n   |
       +------+

2004   +------+
       | \0   |
       +------+
```

`sizeof(char)` always 1 C byte hota hai.

C byte necessarily 8 bits ho, ye language guarantee nahi karti. Common modern systems par 1 byte = 8 bits hota hai.

---

# 7. Accessing Individual Characters 🔤

Strings arrays hain, isliye indexing use kar sakte hain.

```c
#include <stdio.h>

int main(void)
{
    char name[] = "Aman";

    printf("%c\n", name[0]);

    printf("%c\n", name[1]);

    printf("%c\n", name[2]);

    printf("%c\n", name[3]);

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

### Modifying a Character

```c
char name[] = "Aman";

name[0] = 'R';
```

Now:

```text
Rman
```

Why is this valid?

Because `name` is a modifiable character array.

### Important: String Literal Modification

Incorrect:

```c
char *name = "Aman";

name[0] = 'R';
```

String literal modify karne ka attempt undefined behaviour hai.

Safer writable form:

```c
char name[] = "Aman";

name[0] = 'R';
```

Remember:

- Character array initialized from literal: modifiable.
- String literal itself: must not be modified.

---

# 8. String Input Using scanf() ⌨️

Ab user se string input lenge.

Example:

```c
#include <stdio.h>

int main(void)
{
    char name[30];

    printf("Enter your name: ");

    if (scanf("%29s", name) != 1)
    {
        printf("Input failed.\n");
        return 1;
    }

    printf("Hello, %s!\n", name);

    return 0;
}
```

Input:

```text
Aman
```

Output:

```text
Hello, Aman!
```

### Why `%29s`?

Array capacity 30 hai.

One character terminating `'\0'` ke liye reserve karna hai.

Therefore maximum 29 input characters.

### Important

`scanf("%s", name)` whitespace par stop karta hai.

Input:

```text
Aman Singh
```

Only:

```text
Aman
```

read hoga.

Because `%s` stops at whitespace.

### Common Mistake

Unsafe:

```c
scanf("%s", name);
```

Agar user array capacity se zyada characters enter kare, buffer overflow ho sakta hai.

Always appropriate width limit use karo.

---

# 9. Reading Complete Lines Using fgets() 📥

Bhai, ab actual practical string input!

Agar full name:

```text
Aman Singh
```

read karna ho toh `fgets()` use karenge.

## Syntax

```c
fgets(array_name, size, stdin);
```

Example:

```c
#include <stdio.h>

int main(void)
{
    char name[50];

    printf("Enter your full name: ");

    if (fgets(name, sizeof name, stdin) == NULL)
    {
        printf("Input failed.\n");
        return 1;
    }

    printf("Your name: %s", name);

    return 0;
}
```

Input:

```text
Aman Singh
```

Output:

```text
Your name: Aman Singh
```

### How fgets() Works

`fgets()`:

1. Maximum `size - 1` characters read karta hai.
2. Newline milne par usse retain kar sakta hai.
3. Null terminator append karta hai.
4. EOF ya read error par NULL return kar sakta hai.

### Memory Representation

Suppose:

```c
char name[20];
```

Input:

```text
Aman
```

Memory may contain:

```text
A m a n \n \0
```

Because Enter press karne par newline input mein hoti hai.

---

# 10. Removing the Newline Character ✂️

Ab ek common problem.

`fgets()` newline retain kar sakta hai.

Example:

```text
"Aman\n"
```

Agar newline remove karni ho toh `<string.h>` ka `strcspn()` use kar sakte hain.

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char name[50];

    printf("Enter name: ");

    if (fgets(name, sizeof name, stdin) == NULL)
    {
        return 1;
    }

    name[strcspn(name, "\n")] = '\0';

    printf("Name = %s\n", name);

    return 0;
}
```

### Explanation

```c
strcspn(name, "\n")
```

String mein first newline character ka index return karta hai, agar present ho.

Then:

```c
name[index] = '\0';
```

Newline replace ho jaati hai.

### Important Edge Case

Agar input line buffer se badi hai, `fgets()` sirf available capacity tak read karega.

Remaining characters input stream mein reh sakte hain.

Production programs mein overlong-line handling explicitly implement karni chahiye.

---

# 11. Output Functions — printf() and puts() 📤

## printf()

```c
char name[] = "Aman";

printf("%s\n", name);
```

`%s` null-terminated character sequence print karta hai.

## puts()

```c
puts(name);
```

`puts()` string print karta hai aur automatically newline append karta hai.

### Comparison

| Function | Behaviour |
|---|---|
| `printf("%s", str)` | String prints |
| `puts(str)` | String prints plus newline |
| `putchar(ch)` | Single character prints |

---

# 12. String Length — strlen() 📏

Ab aata hai famous string function!

Header:

```c
#include <string.h>
```

Function:

```c
strlen()
```

## Definition

`strlen()` returns the number of characters before the terminating null character.

Example:

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char name[] = "Aman";

    printf("Length = %zu\n", strlen(name));

    return 0;
}
```

Output:

```text
Length = 4
```

### Why 4, Not 5?

String:

```text
A m a n \0
```

Visible characters = 4.

Null terminator length mein count nahi hota.

### Important Difference

```c
char name[] = "Aman";

printf("%zu", strlen(name));
printf("%zu", sizeof(name));
```

Output:

```text
4
5
```

Why?

| Function/operator | Meaning |
|---|---|
| `strlen(name)` | Characters before null terminator |
| `sizeof(name)` | Total size of array in C bytes |

### Complexity

`strlen()` generally scans until the terminating null character.

Time Complexity: O(N).

---

# 13. Implementing strlen() Without Library Function 🛠️

Ab professional coding!

Standard function use kiye bina string length calculate karenge.

### Logic

1. Initialize counter = 0.
2. Traverse until `'\0'`.
3. Increment counter.
4. Return counter.

### C Program

```c
#include <stdio.h>

size_t my_strlen(const char str[])
{
    size_t length = 0;

    while (str[length] != '\0')
    {
        length++;
    }

    return length;
}

int main(void)
{
    char text[] = "Programming";

    printf("Length = %zu\n", my_strlen(text));

    return 0;
}
```

Output:

```text
Length = 11
```

Complexity: O(N).

Important: Function assumes that `str` points to a valid null-terminated string.

---

# 14. String Copy — strcpy() 📋

Suppose ek string ko doosre character array mein copy karna hai.

Use:

```c
strcpy()
```

Header:

```c
#include <string.h>
```

## Syntax

```c
strcpy(destination, source);
```

Example:

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char source[] = "Hello";

    char destination[20];

    strcpy(destination, source);

    printf("%s\n", destination);

    return 0;
}
```

Output:

```text
Hello
```

### Memory Visualization

Before:

```text
source:

H e l l o \0


destination:

? ? ? ? ? ? ? ...
```

After:

```text
source:

H e l l o \0


destination:

H e l l o \0
```

### Critical Safety Rule

Destination must have enough capacity for:

```text
Source length + 1
```

Because terminating null character bhi copy hota hai.

Unsafe:

```c
char destination[3];

strcpy(destination, "Hello");
```

Destination capacity insufficient hai.

This causes undefined behaviour.

---

# 15. Implementing String Copy Manually 🛠️

```c
#include <stdio.h>

void my_strcpy(char destination[], const char source[])
{
    int i = 0;

    while (source[i] != '\0')
    {
        destination[i] = source[i];

        i++;
    }

    destination[i] = '\0';
}

int main(void)
{
    char source[] = "Computer";

    char destination[30];

    my_strcpy(destination, source);

    printf("%s\n", destination);

    return 0;
}
```

Output:

```text
Computer
```

### Explanation

Each source character destination mein copy hota hai.

Jab source ka null character milta hai, destination mein bhi null character append karte hain.

### Complexity

Time: O(N).

Auxiliary Space: O(1).

Assumption: Destination sufficiently large hai aur source/destination overlapping regions nahi hain.

---

# 16. String Concatenation — strcat() ➕

Concatenation means two strings ko join karna.

Example:

```text
"Hello" + " World"

"Hello World"
```

C function:

```c
strcat(destination, source);
```

Example:

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char first[30] = "Hello";

    char second[] = " World";

    strcat(first, second);

    printf("%s\n", first);

    return 0;
}
```

Output:

```text
Hello World
```

### Important

Destination array mein combined string aur terminating null character ke liye sufficient capacity honi chahiye.

Here:

```text
"Hello World" = 11 characters
```

Terminator ke saath 12 bytes of char storage required on common 8-bit-byte systems; in C terms, 12 `char` elements.

### Manual Implementation

```c
#include <stdio.h>

void my_strcat(char destination[], const char source[])
{
    int i = 0;
    int j = 0;

    while (destination[i] != '\0')
    {
        i++;
    }

    while (source[j] != '\0')
    {
        destination[i] = source[j];

        i++;
        j++;
    }

    destination[i] = '\0';
}

int main(void)
{
    char first[30] = "Hello";

    char second[] = " World";

    my_strcat(first, second);

    printf("%s\n", first);

    return 0;
}
```

Output:

```text
Hello World
```

Complexity: O(N + M).

---

# 17. String Comparison — strcmp() ⚖️

Ab maan le do strings compare karni hain.

```text
Aman
Aman
```

Same hain.

Lekin:

```text
Aman
Rohan
```

Different hain.

Function:

```c
strcmp(str1, str2);
```

### Return Behaviour

| Result | Meaning |
|---|---|
| 0 | Strings equal |
| Negative | First string compares less than second |
| Positive | First string compares greater than second |

Exact nonzero return value portable code mein assume mat karna.

### C Program

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char first[] = "Aman";

    char second[] = "Aman";

    if (strcmp(first, second) == 0)
    {
        printf("Strings are equal.\n");
    }
    else
    {
        printf("Strings are different.\n");
    }

    return 0;
}
```

Output:

```text
Strings are equal.
```

### Important

Incorrect:

```c
if (first == second)
```

This compares pointer expressions, not string contents.

Correct:

```c
if (strcmp(first, second) == 0)
```

### Manual String Comparison

```c
#include <stdio.h>

int my_strcmp(const char a[], const char b[])
{
    int i = 0;

    while (a[i] != '\0' && a[i] == b[i])
    {
        i++;
    }

    return (unsigned char)a[i] - (unsigned char)b[i];
}

int main(void)
{
    char a[] = "Aman";
    char b[] = "Aman";

    if (my_strcmp(a, b) == 0)
    {
        printf("Equal\n");
    }
    else
    {
        printf("Not equal\n");
    }

    return 0;
}
```

Output:

```text
Equal
```

Complexity: O(N).

---

# 18. Important String Library Functions 📚

C standard library provides several string-related functions.

Header:

```c
#include <string.h>
```

| Function | Purpose |
|---|---|
| `strlen()` | Calculate string length |
| `strcpy()` | Copy string |
| `strncpy()` | Copy up to specified number of characters |
| `strcat()` | Concatenate strings |
| `strncat()` | Append up to specified number of characters |
| `strcmp()` | Compare strings |
| `strncmp()` | Compare limited number of characters |
| `strchr()` | Find character |
| `strrchr()` | Find last occurrence of character |
| `strstr()` | Find substring |
| `strspn()` | Count initial characters from accepted set |
| `strcspn()` | Count initial characters outside rejected set |
| `strtok()` | Tokenize a string |

### Important Warning: strncpy()

`strncpy()` does not always append a terminating null character.

Example:

```c
char destination[5];

strncpy(destination, "Hello", sizeof destination);
```

This can leave `destination` without a null terminator.

Do not assume `strncpy()` automatically produces a valid string in every situation.

### Important Warning: strtok()

`strtok()` modifies the input string by replacing delimiters with null characters.

It also maintains internal parsing state.

For simple single-threaded examples it is useful, but more complex programs may need a different parsing strategy.

---

# 19. String Reversal 🔄

Ab ek interesting coding problem!

Input:

```text
HELLO
```

Output:

```text
OLLEH
```

### Logic

1. Find string length.
2. Set left index to 0.
3. Set right index to last character.
4. Swap characters.
5. Move left forward and right backward.
6. Stop when left >= right.

### C Program

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char text[100];

    printf("Enter a string: ");

    if (fgets(text, sizeof text, stdin) == NULL)
    {
        return 1;
    }

    text[strcspn(text, "\n")] = '\0';

    size_t left = 0;
    size_t right = strlen(text);

    if (right > 0)
    {
        right--;
    }

    while (left < right)
    {
        char temp = text[left];

        text[left] = text[right];

        text[right] = temp;

        left++;
        right--;
    }

    printf("Reversed = %s\n", text);

    return 0;
}
```

Input:

```text
HELLO
```

Output:

```text
Reversed = OLLEH
```

Complexity:

Time: O(N).

Auxiliary Space: O(1).

### Engineering Note

This reverses bytes/characters in a C string.

UTF-8 text mein one visible Unicode character multiple bytes occupy kar sakta hai. Byte-wise reversal Unicode text ko corrupt kar sakta hai.

---

# 20. Palindrome String Checker 🔍

Palindrome means forward aur backward same.

Examples:

```text
MADAM
LEVEL
RADAR
```

### Logic

First and last character compare karenge.

Then second and second-last.

Agar all corresponding characters same hain, string palindrome hai.

### C Program

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char text[100];

    printf("Enter a string: ");

    if (fgets(text, sizeof text, stdin) == NULL)
    {
        return 1;
    }

    text[strcspn(text, "\n")] = '\0';

    size_t left = 0;
    size_t right = strlen(text);

    int palindrome = 1;

    if (right > 0)
    {
        right--;
    }

    while (left < right)
    {
        if (text[left] != text[right])
        {
            palindrome = 0;
            break;
        }

        left++;
        right--;
    }

    if (palindrome)
    {
        printf("Palindrome\n");
    }
    else
    {
        printf("Not a palindrome\n");
    }

    return 0;
}
```

Input:

```text
MADAM
```

Output:

```text
Palindrome
```

This version performs case-sensitive comparison and includes spaces and punctuation.

For example, `"Madam"` is not equal to `"madaM"`.

A case-insensitive, whitespace-ignoring palindrome checker would need preprocessing.

---

# 21. Counting Vowels and Consonants 🔤

Problem:

Given a string, count vowels and consonants.

Example:

```text
Programming
```

### C Program

```c
#include <stdio.h>
#include <string.h>
#include <ctype.h>

int main(void)
{
    char text[100];

    int vowels = 0;
    int consonants = 0;

    printf("Enter a string: ");

    if (fgets(text, sizeof text, stdin) == NULL)
    {
        return 1;
    }

    for (int i = 0; text[i] != '\0'; i++)
    {
        unsigned char ch = (unsigned char)text[i];

        if (isalpha(ch))
        {
            ch = (unsigned char)tolower(ch);

            if (ch == 'a' || ch == 'e' || ch == 'i' ||
                ch == 'o' || ch == 'u')
            {
                vowels++;
            }
            else
            {
                consonants++;
            }
        }
    }

    printf("Vowels = %d\n", vowels);

    printf("Consonants = %d\n", consonants);

    return 0;
}
```

Input:

```text
Programming
```

Output:

```text
Vowels = 3
Consonants = 8
```

### Important

`isalpha()` and `tolower()` use karte waqt character ko `unsigned char` mein convert kiya hai.

Ye important hai because `<ctype.h>` functions ko valid `unsigned char` value ya `EOF` dena hota hai.

---

# 22. Counting Words in a String 📝

Example:

```text
C programming is interesting
```

Word count:

```text
4
```

### Logic

A word begins when:

- Current character is non-whitespace.
- Previous state was outside a word.

Use `<ctype.h>` ka `isspace()` function.

### C Program

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    char text[200];

    int words = 0;
    int insideWord = 0;

    printf("Enter a sentence: ");

    if (fgets(text, sizeof text, stdin) == NULL)
    {
        return 1;
    }

    for (int i = 0; text[i] != '\0'; i++)
    {
        unsigned char ch = (unsigned char)text[i];

        if (isspace(ch))
        {
            insideWord = 0;
        }
        else if (!insideWord)
        {
            words++;
            insideWord = 1;
        }
    }

    printf("Word count = %d\n", words);

    return 0;
}
```

Input:

```text
C programming is interesting
```

Output:

```text
Word count = 4
```

This is a simplified whitespace-delimited word counter.

---

# 23. Character Frequency Counter 📊

Suppose:

```text
banana
```

Character frequency:

```text
b = 1
a = 3
n = 2
```

### C Program

```c
#include <stdio.h>

int main(void)
{
    char text[100];

    int frequency[256] = {0};

    printf("Enter a string: ");

    if (fgets(text, sizeof text, stdin) == NULL)
    {
        return 1;
    }

    for (int i = 0; text[i] != '\0'; i++)
    {
        unsigned char ch = (unsigned char)text[i];

        frequency[ch]++;
    }

    printf("Character frequencies:\n");

    for (int i = 0; i < 256; i++)
    {
        if (frequency[i] > 0)
        {
            printf("%c = %d\n", i, frequency[i]);
        }
    }

    return 0;
}
```

### Important Technical Detail

This example counts byte values.

It assumes the common 8-bit-byte environment where all `unsigned char` values fit into indices 0–255.

It is not a Unicode character-frequency implementation.

Complexity:

- Counting: O(N).
- Displaying the frequency table: O(256), which is constant for this implementation.

---

# 24. Arrays of Strings 📚

Ab ek interesting concept!

Agar 5 students ke names store karne hain:

```text
Aman
Rohan
Priya
Rahul
Neha
```

Toh two-dimensional character array use kar sakte hain.

Example:

```c
char names[5][20];
```

Meaning:

- 5 strings.
- Maximum 19 visible characters per string.
- One character reserved for `'\0'`.

### Visualization

```text
names[5][20]

+--------------------+
| A m a n \0 ...     |
+--------------------+
| R o h a n \0 ...   |
+--------------------+
| P r i y a \0 ...   |
+--------------------+
| R a h u l \0 ...   |
+--------------------+
| N e h a \0 ...     |
+--------------------+
```

### C Program

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char names[5][20] = {
        "Aman",
        "Rohan",
        "Priya",
        "Rahul",
        "Neha"
    };

    for (int i = 0; i < 5; i++)
    {
        printf("%s\n", names[i]);
    }

    return 0;
}
```

Output:

```text
Aman
Rohan
Priya
Rahul
Neha
```

### Important

`names` is a two-dimensional character array.

Each row provides storage for one string.

---

# 25. String Literals and Pointer Representation 🔗

Ab arrays aur pointers ke relationship ko thoda aur explore karte hain.

Example:

```c
char name[] = "Aman";
```

This creates a modifiable array initialized from a string literal.

Now:

```c
const char *name = "Aman";
```

This declares a pointer to const-qualified characters.

The pointer points to a string literal.

The string literal must not be modified.

### Comparison

| Declaration | Meaning |
|---|---|
| `char a[] = "Hello";` | Modifiable array |
| `const char *p = "Hello";` | Pointer to non-modifiable characters |
| `char *p = "Hello";` | Legacy declaration; modifying literal is undefined behaviour |

Prefer:

```c
const char *message = "Hello";
```

when pointing to a string literal.

### Memory Concept

```text
char name[] = "Aman";

name array:
+----+----+----+----+------+
| A  | m  | a  | n  | \0   |
+----+----+----+----+------+


const char *p = "Aman";

p:
+----------------+
| Address ------ | ----> String literal
+----------------+
```

A pointer variable and the string literal it points to are different objects.

---

# 26. Buffer Overflow — String Handling Ka Security Risk 🔐

Bhai, ab ek serious professional topic!

Suppose:

```c
char name[10];
```

Maximum 9 visible characters plus terminating null character fit ho sakte hain.

Agar program bina validation ke 100 characters copy kare, toh array boundaries cross ho sakti hain.

Example:

```c
char destination[5];

strcpy(destination, "Programming");
```

Destination capacity insufficient hai.

This invokes undefined behaviour.

Potential consequences include:

- Program crashes.
- Data corruption.
- Security vulnerabilities.
- Unpredictable execution.

### Safer Approach

```c
char destination[20];

const char source[] = "Programming";

if (sizeof destination >= strlen(source) + 1)
{
    strcpy(destination, source);
}
```

Even better, design interfaces that explicitly receive destination capacity and validate input length.

### Important Security Principle

**Never assume user-provided text will fit into a fixed-size character array.**

Always validate lengths and handle oversized input.

---

# 27. Safe String Handling Guidelines 🛡️

1. Always allocate enough space for `'\0'`.
2. Prefer `fgets()` for line-based input.
3. Use width limits with `%s`.
4. Check `fgets()` and `scanf()` return values.
5. Avoid unbounded copying into fixed-size arrays.
6. Do not modify string literals.
7. Ensure strings are null-terminated before using string library functions.
8. Check destination capacity before concatenation or copying.
9. Handle empty strings.
10. Consider encoding when processing international text.

### Why Does `gets()` Not Appear Here?

Old C programs sometimes used:

```c
gets(name);
```

But `gets()` was removed from the C standard in C11 because it cannot limit the number of characters read.

Never use it.

---

# 28. Real-World Applications of C Strings 🏭

Strings are used in almost every software system.

## A. Operating Systems

Strings represent:

- File paths.
- Environment variables.
- Command-line arguments.
- Error messages.
- Configuration values.

## B. Compilers

Compilers process:

- Variable names.
- Keywords.
- Operators.
- String literals.
- Source-code tokens.

## C. Networking

Strings may represent:

- Protocol headers.
- Domain names.
- Configuration values.
- Text-based commands.

Binary network data should not automatically be treated as null-terminated strings.

## D. Databases

Strings represent:

- Names.
- Addresses.
- Text columns.
- Query fragments.
- Identifiers.

## E. Security Engineering

String processing is important in:

- Input validation.
- Command parsing.
- Authentication-related interfaces.
- Log processing.
- Protocol validation.

**Engineering insight:** Incorrect string handling can become a serious security issue, especially in software written in C.

---

# 29. AKTU Examination Preparation 🎓

## Important Definitions

**Q1. Define a string in C.**

A string is a sequence of characters terminated by a null character `'\0'`.

**Q2. What is a null character?**

The null character is a character with value zero used to terminate C strings.

**Q3. What is the purpose of strlen()?**

It returns the number of characters before the terminating null character.

**Q4. What is string concatenation?**

Combining two strings into one string is called concatenation.

**Q5. What is strcmp()?**

It compares two null-terminated strings lexicographically.

**Q6. What is buffer overflow?**

Buffer overflow occurs when an operation accesses or writes beyond the bounds of a buffer.

## Important AKTU-Style Questions

These are practice questions, not claimed official previous-year questions.

### 2 Marks

1. Define string in C.
2. What is `'\0'`?
3. Differentiate between character and string.
4. What is the purpose of `strlen()`?
5. What is string concatenation?
6. What is the use of `strcmp()`?
7. What is the difference between `scanf()` and `fgets()`?
8. Why is `gets()` unsafe?

### 5 Marks

1. Explain string declaration and initialization.
2. Explain null character with memory representation.
3. Explain string library functions.
4. Write a C program to reverse a string.
5. Write a C program to check palindrome string.
6. Explain `strcpy()` and `strcat()` with examples.
7. Explain string input and output functions.

### 10 Marks

1. Explain string handling in C with suitable examples.
2. Explain standard string functions with syntax and programs.
3. Write a C program to check whether a string is palindrome.
4. Explain character arrays and null termination.
5. Explain string manipulation without library functions.
6. Discuss common string-handling errors and buffer overflow.

## AKTU Answer-Writing Strategy

Agar question aaye:

**"Explain string handling functions in C."**

Answer ka structure:

1. Definition of string.
2. Null terminator.
3. `<string.h>` header.
4. `strlen()`.
5. `strcpy()`.
6. `strcat()`.
7. `strcmp()`.
8. Programs and outputs.
9. Safety considerations.

---

# 30. GATE CSE and Interview Practice 🧠

## Question 1 — Predict the Output

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char str[] = "HELLO";

    printf("%zu", strlen(str));

    return 0;
}
```

<details>
<summary>🤫 Reveal Answer</summary>

```text
5
```

Null terminator length mein count nahi hota.

</details>

## Question 2 — sizeof vs strlen

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char str[] = "CAT";

    printf("%zu %zu", sizeof(str), strlen(str));

    return 0;
}
```

<details>
<summary>🤫 Reveal Answer</summary>

```text
4 3
```

`sizeof` includes terminating null character.

`strlen` does not.

</details>

## Question 3 — Predict the Output

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char str[20] = "Hello";

    strcat(str, " World");

    printf("%s", str);

    return 0;
}
```

<details>
<summary>🤫 Reveal Answer</summary>

```text
Hello World
```

</details>

## Question 4 — Identify the Problem

```c
char str[5] = "Hello";

printf("%s", str);
```

<details>
<summary>🤫 Reveal Answer</summary>

Array mein 5 characters hain but null terminator ke liye extra space nahi hai.

It is not a null-terminated string.

Using `%s` can read beyond the array, resulting in undefined behaviour.

Correct:

```c
char str[6] = "Hello";
```

</details>

## Question 5 — Complexity

What is the time complexity of `strlen()` for a string of length N?

<details>
<summary>🤫 Reveal Answer</summary>

O(N), because it scans characters until `'\0'`.

</details>

---

# 31. Internship Simulation — Text Processing Utility 💼

Ab ek professional assignment!

## Project Name

**C Text Analyzer**

### Problem Statement

Develop a command-line application that analyzes a user-provided line of text.

### Functional Requirements

1. Accept a line of text.
2. Calculate string length.
3. Count words.
4. Count vowels.
5. Count consonants.
6. Count digits.
7. Count whitespace characters.
8. Convert ASCII letters to uppercase.
9. Reverse the string.
10. Check whether the input is a palindrome.

### Technical Requirements

- Use character arrays.
- Use safe input handling.
- Validate input capacity.
- Use `<string.h>` and `<ctype.h>` where appropriate.
- Implement at least three operations manually without standard string functions.
- Handle empty input.
- Handle strings containing spaces and punctuation.

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Safe input handling | 15 |
| Correct length calculation | 10 |
| Word counting | 10 |
| Vowel/consonant counting | 15 |
| Digit and whitespace counting | 10 |
| String reversal | 10 |
| Palindrome checking | 10 |
| Edge-case testing | 10 |
| Documentation | 10 |
| Total | 100 |

### Deliverables

1. `main.c`
2. String utility functions.
3. Sample input/output.
4. Test cases.
5. Complexity analysis.
6. README.

**Engineering standard:** Avoid out-of-bounds access, ensure null termination and document whether text processing is ASCII-oriented or Unicode-aware.

---

# 32. Ultimate Practice Problem Bank 🏋️

## Level 1 — Beginner 🟢

1. Read and print a string.
2. Find string length without `strlen()`.
3. Count vowels.
4. Count consonants.
5. Count digits.
6. Count spaces.
7. Copy one string to another.
8. Compare two strings.
9. Concatenate two strings.
10. Convert lowercase letters to uppercase.

## Level 2 — Intermediate 🟡

1. Reverse a string.
2. Check palindrome.
3. Count words.
4. Find frequency of each character.
5. Remove spaces from a string.
6. Count occurrences of a character.
7. Find the first occurrence of a character.
8. Compare strings without library functions.
9. Remove duplicate characters.
10. Find the longest word in a sentence.

## Level 3 — Advanced 🔴

1. Implement a simple tokenizer.
2. Implement substring search.
3. Build a case-insensitive string comparator.
4. Implement a basic command parser.
5. Create a CSV-like line parser.
6. Build a text statistics utility.
7. Implement a simple lexical scanner.
8. Validate structured input formats.
9. Build a log analyzer.
10. Create a basic text search utility.

---

# 33. Chapter Assessment 🧪

## Part A — Conceptual Questions

**Q1.** What is a C string?

**Q2.** Why is the null character important?

**Q3.** What is the difference between `sizeof()` and `strlen()`?

**Q4.** Why should `gets()` never be used?

**Q5.** Why is `fgets()` generally preferable for reading lines?

**Q6.** What is the difference between `strcpy()` and `strcat()`?

**Q7.** Why should string literals not be modified?

**Q8.** What is a buffer overflow?

## Part B — Predict the Output

**Q9.**

```c
#include <stdio.h>

int main(void)
{
    char str[] = "CODE";

    printf("%c", str[2]);

    return 0;
}
```

**Q10.**

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char a[] = "Hello";
    char b[] = "World";

    printf("%d", strcmp(a, b) == 0);

    return 0;
}
```

**Q11.**

```c
#include <stdio.h>

int main(void)
{
    char str[] = "ABC";

    for (int i = 0; str[i] != '\0'; i++)
    {
        printf("%c ", str[i]);
    }

    return 0;
}
```

## Part C — Coding Challenges

**Q12.** Write a program to reverse a string without using `strrev()`.

**Q13.** Write a program to count the number of words in a sentence.

**Q14.** Write a program to compare two strings without using `strcmp()`.

**Q15.** Write a program to count the frequency of each character.

**Q16.** Write a program to check whether a string is palindrome.

**Q17.** Write a function to concatenate two strings without using `strcat()`.

---

# 34. Hidden Answer Key 🔐

<details>
<summary>🎯 Reveal output answers</summary>

**Q9:**

```text
D
```

**Q10:**

```text
0
```

The strings are different.

**Q11:**

```text
A B C
```

</details>

---

# 35. Mastery Checklist ✅

- [ ] Understand C string representation.
- [ ] Understand null character.
- [ ] Differentiate character and string.
- [ ] Declare and initialize strings.
- [ ] Access individual characters.
- [ ] Use `scanf()` safely with width limits.
- [ ] Use `fgets()` for line input.
- [ ] Remove newline characters.
- [ ] Use `strlen()`.
- [ ] Use `strcpy()`.
- [ ] Use `strcat()`.
- [ ] Use `strcmp()`.
- [ ] Implement manual string functions.
- [ ] Reverse a string.
- [ ] Check palindrome.
- [ ] Count vowels and consonants.
- [ ] Count words.
- [ ] Understand arrays of strings.
- [ ] Understand string literals and pointers.
- [ ] Identify buffer overflow risks.
- [ ] Complete C Text Analyzer.

---

# 36. What's Next? 🚀

## Chapter 16 — Pointers: Fundamentals, Addresses & Dereferencing

Bhai, ab tak hum arrays aur strings ke through memory ko indirectly explore kar rahe the.

Lekin next chapter mein hum directly memory addresses ke saath kaam karenge!

Imagine:

```c
int x = 10;
```

Normally hum `x` ki value access karte hain.

Lekin agar humein `x` ka memory address access karna ho toh?

Yahin entry hoti hai pointers ki! 😎

Next chapter:

- Memory addresses.
- Address-of operator `&`.
- Pointer declaration.
- Dereferencing operator `*`.
- Pointer initialization.
- NULL pointers.
- Pointer arithmetic introduction.
- Pointers and functions.
- Pass-by-value with pointers.
- Memory diagrams.
- Common pointer bugs.

Pointers samajh gaye toh C programming ki memory-level understanding ek naye level par pahunch jaayegi! 🔥

---

# Final Words — Senior Engineer Ki Advice ❤️

Bhai, strings ko sirf character arrays samajhkar mat chhodna.

C mein string processing memory safety ka important part hai.

Har string operation ke time ye questions pooch:

1. Is array ki capacity kitni hai?
2. String ka actual length kitna hai?
3. Null terminator present hai?
4. Destination mein enough space hai?
5. Input function safely data read kar raha hai?
6. Kya operation array boundaries cross kar sakta hai?
7. Kya input ASCII hai ya Unicode text?

**Understand → Represent → Validate → Process → Secure → Test.** 💻🔥

Aur yaad rakh:

> C mein ek missing null terminator ya incorrect buffer size chhoti si mistake nahi — production software mein serious memory-safety vulnerability ban sakti hai.

Keep coding, mere future engineer! 😂🚀
