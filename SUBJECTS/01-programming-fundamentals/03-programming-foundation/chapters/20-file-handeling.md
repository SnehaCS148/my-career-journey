# Chapter 20 — File Handling and File Processing 💾💻

> **Module 03 — C Programming Foundations**  
> **Part 05 — System-Level C Programming**

---

# 1. Learning Objectives 🎯

Bhai, is chapter ke end tak tu:

- File handling ka concept aur importance samjhega.
- Temporary memory aur persistent storage ka difference samjhega.
- Text files aur binary files differentiate kar payega.
- `FILE` pointer understand karega.
- `fopen()` aur `fclose()` use kar payega.
- Different file-opening modes samjhega.
- `fprintf()` aur `fscanf()` se formatted file I/O karega.
- `fgetc()` aur `fputc()` se character-based file processing karega.
- `fgets()` aur `fputs()` use karega.
- `fread()` aur `fwrite()` se binary data process karega.
- `fseek()`, `ftell()` aur `rewind()` use karega.
- EOF aur file-error handling samjhega.
- File-based record management system develop karega.
- Real-world persistent storage applications understand karega.

**Engineering objective:** C standard I/O facilities ka use karke persistent file storage aur reliable data-processing systems implement karna.

---

# 2. Why Do We Need File Handling? 🤔

Ek situation imagine kar.

Tu ek Student Management System develop kar raha hai.

User enters:

```text
Student ID: 101
Name: Aman
Marks: 92
```

Program data ko variables mein store kar leta hai:

```c
int id = 101;
char name[30] = "Aman";
float marks = 92.0f;
```

Ab program terminate ho gaya.

Next time run kiya…

```text
Student ID: ?
Name: ?
Marks: ?
```

😂 Bhai, students toh college mein hain, lekin unka record program se retire ho gaya!

## Problem

Ordinary local variables and dynamically allocated objects generally program execution ke dauran data hold karte hain.

Program terminate hone par un objects ki lifetime end ho jaati hai.

Agar data future execution ke liye preserve karna hai, toh persistent storage chahiye.

## Solution: File Handling

File handling allows a program to:

- Create files.
- Open existing files.
- Write data.
- Read data.
- Append new data.
- Process stored information.
- Close files.

### Visualization

```text
       C PROGRAM
           |
           |
           v
    FILE HANDLING
           |
           v
   +----------------+
   |   FILE SYSTEM  |
   +----------------+
           |
           v
   +----------------+
   |   student.txt  |
   +----------------+
           |
           v
     Persistent Data
```

Ab program close hone ke baad bhi file mein stored data available reh sakta hai.

**Important:** Actual persistence depends on successful I/O operations, filesystem behaviour and storage-system guarantees. `fclose()` flushes buffered output, but it does not universally guarantee physical-media durability after sudden power failure.

---

# 3. What Is File Handling? 📂

## Definition

**File handling is the process of creating, opening, reading, writing, updating and closing files through a program.**

C provides standard input/output functions through the `<stdio.h>` header.

```c
#include <stdio.h>
```

Important file-handling functions:

| Function | Purpose |
|---|---|
| `fopen()` | Opens a file |
| `fclose()` | Closes a file |
| `fprintf()` | Writes formatted data |
| `fscanf()` | Reads formatted data |
| `fgetc()` | Reads one character |
| `fputc()` | Writes one character |
| `fgets()` | Reads a line or bounded character sequence |
| `fputs()` | Writes a string |
| `fread()` | Reads binary data |
| `fwrite()` | Writes binary data |
| `fseek()` | Changes file position |
| `ftell()` | Reports file position |
| `rewind()` | Returns to beginning |
| `feof()` | Tests EOF indicator |
| `ferror()` | Tests error indicator |

---

# 4. Understanding FILE Pointer 🧠

Bhai, ye concept bahut important hai!

C standard library file operations ko manage karne ke liye `FILE` type provide karti hai.

Example:

```c
FILE *fp;
```

Yahan:

- `FILE` → Standard I/O stream type.
- `fp` → Pointer to a `FILE` object.

The `FILE` type is defined by the standard library.

### Why Do We Need It?

File operations ke liye program ko stream ka state manage karna padta hai.

For example:

- Current file position.
- End-of-file indicator.
- Error indicator.
- Buffering information.
- Other implementation-specific stream state.

The implementation manages these details through the stream abstraction.

### Conceptual Diagram

```text
          C PROGRAM

             |
             v
       +-------------+
       |  FILE *fp   |
       +-------------+
             |
             v
       +-------------+
       | FILE Stream |
       |-------------|
       | Position    |
       | EOF State   |
       | Error State |
       | Buffering   |
       +-------------+
             |
             v
       +-------------+
       | File System |
       +-------------+
             |
             v
       +-------------+
       | student.txt |
       +-------------+
```

**Remember:** `FILE` is not the file's entire contents. It represents a stream through which the program performs I/O.

---

# 5. Opening a File — fopen() 🚀

Ab actual file handling start!

## Definition

`fopen()` opens a file and associates it with a stream.

### Syntax

```c
FILE *fopen(const char *filename, const char *mode);
```

Parameters:

- `filename` → File path or name.
- `mode` → Opening mode.

Return:

- Valid `FILE *` on success.
- Null pointer on failure.

### Example

```c
FILE *fp = fopen("student.txt", "w");
```

This opens `student.txt` in write mode.

If the file does not exist, it is created.

If it already exists, its previous contents are discarded.

### Important: Always Check fopen()

Incorrect:

```c
FILE *fp = fopen("student.txt", "r");

fprintf(fp, "Hello");
```

What if the file doesn't exist?

`fopen()` may return NULL.

Using that invalid stream can cause undefined behaviour.

Correct:

```c
FILE *fp = fopen("student.txt", "r");

if (fp == NULL)
{
    printf("Unable to open file.\n");
    return 1;
}
```

### Professional Rule 🛡️

Never assume that opening a file will always succeed.

Possible reasons for failure:

- File doesn't exist.
- Permission denied.
- Invalid path.
- Directory doesn't exist.
- Storage or resource limitations.
- Other filesystem errors.

---

# 6. File Opening Modes 📚

Bhai, modes bahut important hain. AKTU mein direct question aa sakta hai!

## 6.1 Text File Modes

| Mode | Meaning |
|---|---|
| `"r"` | Open existing file for reading |
| `"w"` | Open for writing; create or truncate |
| `"a"` | Open for appending; create if needed |
| `"r+"` | Open existing file for reading and writing |
| `"w+"` | Open for reading and writing; create or truncate |
| `"a+"` | Open for reading and appending; create if needed |

## 6.2 Binary File Modes

Binary mode adds `b`:

| Mode | Meaning |
|---|---|
| `"rb"` | Read binary file |
| `"wb"` | Write binary file |
| `"ab"` | Append binary file |
| `"rb+"` | Read and write binary file |
| `"wb+"` | Read and write; truncate or create |
| `"ab+"` | Read and append binary file |

### Understand Each Mode

**`r` — Read**

```c
FILE *fp = fopen("data.txt", "r");
```

File must already exist.

**`w` — Write**

```c
FILE *fp = fopen("data.txt", "w");
```

Creates file if necessary.

Existing contents are discarded.

**`a` — Append**

```c
FILE *fp = fopen("data.txt", "a");
```

New output is written at the end of the file.

Existing contents remain.

**`r+` — Read and Write**

```c
FILE *fp = fopen("data.txt", "r+");
```

Existing file required.

**`w+` — Read and Write**

```c
FILE *fp = fopen("data.txt", "w+");
```

Creates or truncates the file.

**`a+` — Read and Append**

```c
FILE *fp = fopen("data.txt", "a+");
```

Creates file if necessary.

Writes are directed to the end of the file.

### Important Difference: `w` vs `a`

Suppose existing file contains:

```text
Hello World
```

Opening with `"w"`:

```text
File becomes empty initially.
```

Opening with `"a"`:

```text
Hello World
```

New data is added at the end.

😂 `"w"` is the destructive editor, `"a"` is the add-more-content editor! 🤣

---

# 7. Closing a File — fclose() 🔒

File operations complete hone ke baad stream close karna important hai.

## Definition

`fclose()` closes a stream.

### Syntax

```c
fclose(fp);
```

Return value:

- `0` on success.
- `EOF` on failure.

### Example

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "w");

    if (fp == NULL)
    {
        printf("File opening failed.\n");
        return 1;
    }

    fprintf(fp, "Hello World");

    if (fclose(fp) == EOF)
    {
        printf("File closing failed.\n");
        return 1;
    }

    return 0;
}
```

### Why Is fclose() Important?

It:

- Closes the stream.
- Flushes unwritten buffered output as part of closing.
- Releases stream-associated resources.
- Reports certain output errors.

### Important

Do not use a stream after successfully closing it.

Also, don't close the same stream twice.

---

# 8. Writing Formatted Data — fprintf() ✍️

Ab file ke andar data write karna seekhte hain.

`fprintf()` works like `printf()`, but sends formatted output to a specified stream.

### Syntax

```c
fprintf(FILE *stream, const char *format, ...);
```

### Example

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("student.txt", "w");

    if (fp == NULL)
    {
        printf("File opening failed.\n");
        return 1;
    }

    fprintf(fp, "Name: Aman\n");
    fprintf(fp, "Marks: 95\n");

    fclose(fp);

    return 0;
}
```

File content:

```text
Name: Aman
Marks: 95
```

### Line-by-Line Explanation

```c
FILE *fp = fopen("student.txt", "w");
```

File opens in write mode.

```c
fprintf(fp, "Name: Aman\n");
```

Formatted text file mein write hota hai.

```c
fprintf(fp, "Marks: 95\n");
```

Next line write hoti hai.

```c
fclose(fp);
```

Stream close hota hai.

### printf() vs fprintf()

| printf() | fprintf() |
|---|---|
| Writes to standard output | Writes to specified stream |
| `printf("Hello");` | `fprintf(fp, "Hello");` |

---

# 9. Reading Formatted Data — fscanf() 📖

Ab file se formatted information read karenge.

`fscanf()` is similar to `scanf()`, but reads from a specified stream.

### Syntax

```c
fscanf(FILE *stream, const char *format, ...);
```

### Example File

`student.txt`:

```text
101 Aman 95
```

### Program

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("student.txt", "r");

    if (fp == NULL)
    {
        printf("File opening failed.\n");
        return 1;
    }

    int id;
    char name[30];
    int marks;

    int result = fscanf(fp, "%d %29s %d",
                        &id, name, &marks);

    if (result == 3)
    {
        printf("ID: %d\n", id);
        printf("Name: %s\n", name);
        printf("Marks: %d\n", marks);
    }
    else
    {
        printf("Invalid file data.\n");
    }

    fclose(fp);

    return 0;
}
```

Output:

```text
ID: 101
Name: Aman
Marks: 95
```

### Why `%29s`?

```c
char name[30];
```

The array has capacity for 30 characters.

`%29s` limits input to 29 non-whitespace characters, leaving space for the terminating null character.

**Important:** `%s` stops at whitespace. Names containing spaces require line-based or another appropriate parsing strategy.

---

# 10. Character-Based File Handling 🔤

Now let's work with one character at a time.

Two important functions:

- `fgetc()`
- `fputc()`

## 10.1 fputc()

Writes one character to a stream.

### Syntax

```c
fputc(character, fp);
```

Example:

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "w");

    if (fp == NULL)
    {
        return 1;
    }

    fputc('A', fp);
    fputc('B', fp);
    fputc('C', fp);

    fclose(fp);

    return 0;
}
```

File content:

```text
ABC
```

## 10.2 fgetc()

Reads one character from a stream.

### Syntax

```c
int ch = fgetc(fp);
```

Returns:

- Character value converted to `unsigned char` and then to `int`.
- `EOF` when end-of-file is encountered or a read error occurs.

**Important:** Use `int`, not `char`, because the return type must represent every possible character value as well as EOF.

### Program: Read Character by Character

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "r");

    if (fp == NULL)
    {
        printf("Unable to open file.\n");
        return 1;
    }

    int ch;

    while ((ch = fgetc(fp)) != EOF)
    {
        putchar(ch);
    }

    if (ferror(fp))
    {
        printf("\nError while reading file.\n");
    }

    fclose(fp);

    return 0;
}
```

Output for the earlier file:

```text
ABC
```

### Dry Run

Suppose file contains:

```text
CAT
```

| Iteration | fgetc() | Output |
|---|---|---|
| 1 | `'C'` | C |
| 2 | `'A'` | A |
| 3 | `'T'` | T |
| 4 | `EOF` | Stop |

### Important

The loop checks the result of `fgetc()` directly.

This is better than:

```c
while (!feof(fp))
```

Why?

Because the EOF indicator is generally set only after an attempted read fails due to end-of-file.

---

# 11. String-Based File Handling 📝

Now we can process complete lines or strings.

Functions:

- `fgets()`
- `fputs()`

## 11.1 fputs()

Writes a string to a stream.

### Syntax

```c
fputs(string, fp);
```

Example:

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("message.txt", "w");

    if (fp == NULL)
    {
        return 1;
    }

    fputs("Hello Aman!\n", fp);

    fputs("Welcome to C File Handling.\n", fp);

    fclose(fp);

    return 0;
}
```

File content:

```text
Hello Aman!
Welcome to C File Handling.
```

`fputs()` does not automatically add a newline.

## 11.2 fgets()

Reads at most `n - 1` characters from a stream into a character array and adds a terminating null character when successful.

### Syntax

```c
fgets(buffer, size, fp);
```

Example:

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("message.txt", "r");

    if (fp == NULL)
    {
        return 1;
    }

    char line[100];

    while (fgets(line, sizeof line, fp) != NULL)
    {
        printf("%s", line);
    }

    if (ferror(fp))
    {
        printf("\nRead error.\n");
    }

    fclose(fp);

    return 0;
}
```

Output:

```text
Hello Aman!
Welcome to C File Handling.
```

### Why Prefer fgets() for Lines?

It:

- Limits the number of characters read.
- Prevents an unbounded input operation.
- Can preserve spaces.
- Retains a newline if one is read.

### Important Edge Case

If a line is longer than the buffer, `fgets()` may read only part of it.

The remaining characters stay in the stream.

Production applications must decide how to handle overlong lines.

---

# 12. Text Files vs Binary Files ⚖️

Bhai, ye AKTU ke liye bhi important hai aur real engineering ke liye bhi!

## Text File

A text file stores information as character-oriented text.

Example:

```text
101 Aman 95
102 Rahul 88
103 Riya 92
```

Common extensions:

- `.txt`
- `.csv`
- `.log`
- `.json`

## Binary File

A binary file stores data as bytes, interpreted according to an agreed format.

Examples:

- Image files.
- Audio files.
- Executable files.
- Custom binary records.

### Comparison Table

| Feature | Text File | Binary File |
|---|---|---|
| Representation | Character-oriented text | Byte-oriented data |
| Human readability | Usually easier | Often difficult without a format specification |
| Storage size | Depends on textual representation | Depends on binary representation |
| Editing | Easy with text editors | Usually needs suitable tools |
| I/O functions | `fprintf`, `fscanf`, `fgets` | `fread`, `fwrite` |
| Portability | Often easier when format is specified | Requires careful representation design |

### Example

Text representation:

```text
100
```

This contains three character digits.

Binary representation of an integer depends on the integer type, implementation and representation.

### Important Engineering Note

Binary does not automatically mean smaller, faster or portable.

A portable binary file format must define:

- Integer widths.
- Byte order.
- Field layout.
- Versioning.
- Encoding.
- Validation rules.

---

# 13. Binary File Handling — fread() and fwrite() 📦

Now we enter binary file processing.

Two important functions:

- `fread()`
- `fwrite()`

## 13.1 fwrite()

Writes data from memory to a stream.

### Syntax

```c
fwrite(ptr, size, count, fp);
```

Parameters:

- `ptr` → Address of data.
- `size` → Size of each item.
- `count` → Number of items.
- `fp` → File stream.

Return value:

Number of complete items successfully written.

### Example

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("numbers.bin", "wb");

    if (fp == NULL)
    {
        return 1;
    }

    int numbers[5] = {10, 20, 30, 40, 50};

    size_t written = fwrite(
        numbers,
        sizeof numbers[0],
        5,
        fp
    );

    if (written != 5)
    {
        printf("Write failed.\n");
        fclose(fp);
        return 1;
    }

    fclose(fp);

    return 0;
}
```

The five integer objects are written to the binary stream.

## 13.2 fread()

Reads data from a stream into memory.

### Syntax

```c
fread(ptr, size, count, fp);
```

Return value:

Number of complete items successfully read.

### Program

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("numbers.bin", "rb");

    if (fp == NULL)
    {
        return 1;
    }

    int numbers[5];

    size_t count = fread(
        numbers,
        sizeof numbers[0],
        5,
        fp
    );

    if (count != 5)
    {
        if (ferror(fp))
        {
            printf("Read error.\n");
        }
        else
        {
            printf("File contains fewer than 5 items.\n");
        }

        fclose(fp);
        return 1;
    }

    for (size_t i = 0; i < 5; i++)
    {
        printf("%d ", numbers[i]);
    }

    printf("\n");

    fclose(fp);

    return 0;
}
```

Output:

```text
10 20 30 40 50
```

### fread() vs fwrite()

| fread() | fwrite() |
|---|---|
| Reads bytes/items | Writes bytes/items |
| File → Memory | Memory → File |
| Returns items read | Returns items written |

### Important Engineering Warning

Writing a structure directly using `fwrite()` may store:

- Padding bytes.
- Implementation-specific representations.
- Native byte order.
- Implementation-specific type sizes.

Such files may not be portable across different systems or compiler configurations.

For long-term storage or network exchange, explicit serialization is usually better.

---

# 14. File Positioning — fseek(), ftell(), rewind() 🎯

Files maintain a position indicator for each stream.

This determines where the next read or write operation occurs.

C provides three important functions.

## 14.1 fseek()

Changes the file position indicator.

### Syntax

```c
fseek(fp, offset, origin);
```

Origins:

| Constant | Meaning |
|---|---|
| `SEEK_SET` | Beginning of file |
| `SEEK_CUR` | Current position |
| `SEEK_END` | End of file |

### Example

```c
fseek(fp, 0, SEEK_SET);
```

Moves to the beginning of the file.

```c
fseek(fp, 5, SEEK_SET);
```

Attempts to move five bytes from the beginning, subject to the stream's positioning rules.

## 14.2 ftell()

Returns the current file position indicator as a `long int`, or `-1L` on failure.

Example:

```c
long position = ftell(fp);

if (position == -1L)
{
    printf("Unable to determine position.\n");
}
else
{
    printf("Position: %ld\n", position);
}
```

## 14.3 rewind()

Moves the stream to the beginning and clears its EOF and error indicators.

Example:

```c
rewind(fp);
```

### Program

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "r");

    if (fp == NULL)
    {
        return 1;
    }

    if (fseek(fp, 0, SEEK_END) != 0)
    {
        printf("Seek failed.\n");
        fclose(fp);
        return 1;
    }

    long size = ftell(fp);

    if (size == -1L)
    {
        printf("Unable to determine position.\n");
        fclose(fp);
        return 1;
    }

    printf("Position at end: %ld\n", size);

    rewind(fp);

    printf("Position after rewind: %ld\n", ftell(fp));

    fclose(fp);

    return 0;
}
```

For a suitable ordinary byte-oriented text file, the first value may correspond to its byte length.

**Important:** Do not treat `fseek()` and `ftell()` as a universally portable way to calculate the physical size of every text file. Text streams have implementation-specific positioning rules.

---

# 15. EOF — End of File 🚩

EOF stands for End Of File.

It is a special negative integer constant returned by input functions when they encounter end-of-file or, depending on the function, an input error.

### Important Functions

```c
feof(fp);
```

Tests whether the stream's EOF indicator is set.

```c
ferror(fp);
```

Tests whether the stream's error indicator is set.

### Correct Reading Pattern

```c
int ch;

while ((ch = fgetc(fp)) != EOF)
{
    putchar(ch);
}
```

After the loop:

```c
if (ferror(fp))
{
    printf("An input error occurred.\n");
}
```

### Why Not This?

```c
while (!feof(fp))
{
    ch = fgetc(fp);
    printf("%c", ch);
}
```

This is a common bug.

The EOF indicator is set only after an input operation encounters EOF.

So the loop may execute one extra iteration.

### Remember

Check the return value of the input operation first.

Use `feof()` and `ferror()` to distinguish why reading stopped when necessary.

---

# 16. File Error Handling 🚨

Professional C programs must handle I/O failures.

Useful functions:

| Function | Purpose |
|---|---|
| `ferror()` | Checks stream error indicator |
| `feof()` | Checks EOF indicator |
| `perror()` | Prints message describing current `errno` |
| `clearerr()` | Clears EOF and error indicators |
| `fflush()` | Flushes output stream buffer |

### Example with perror()

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("missing.txt", "r");

    if (fp == NULL)
    {
        perror("Unable to open file");
        return 1;
    }

    fclose(fp);

    return 0;
}
```

Possible output:

```text
Unable to open file: No such file or directory
```

Exact message depends on the operating system and locale.

### fflush()

Example:

```c
fflush(stdout);
```

Flushes the output buffer for `stdout`.

For output streams, it attempts to deliver buffered data to the host environment.

Do not use `fflush(stdin)` as a portable way to clear keyboard input. Its behaviour is not defined for ordinary input streams by the C standard.

---

# 17. Updating Data in Files 🔄

Ab ek interesting question.

Suppose file contains:

```text
101 Aman 90
102 Rahul 85
103 Riya 92
```

User wants to change Rahul's marks from 85 to 95.

Can we directly replace any text in the middle of the file?

Not generally with a simple formatted text write.

Why?

Because the replacement may have a different length, which can shift subsequent file contents.

### Common Approaches

1. Read records into memory, modify and rewrite the file.
2. Write a new temporary file and replace the old file after successful completion.
3. Use fixed-size binary records and update at known positions.
4. Use a database when requirements become more complex.

### Professional Recommendation

For small text-based applications, rewriting through a temporary file is often a straightforward approach.

For larger structured data systems, a database or dedicated storage engine may be more suitable.

---

# 18. Complete Project — Student Record File System 🎓

Ab ek proper practical project banate hain!

## Project Requirements

Build a program that:

1. Accepts student records.
2. Saves records to a text file.
3. Reads saved records.
4. Displays all records.
5. Handles file errors.
6. Preserves data between program executions.

### Complete Program

```c
#include <stdio.h>
#include <stdlib.h>

typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;

int main(void)
{
    FILE *fp;

    Student s;

    int n;

    printf("Enter number of students: ");

    if (scanf("%d", &n) != 1 || n <= 0 || n > 1000)
    {
        printf("Invalid number of students.\n");
        return 1;
    }

    fp = fopen("students.txt", "w");

    if (fp == NULL)
    {
        perror("Unable to open file");
        return 1;
    }

    for (int i = 0; i < n; i++)
    {
        printf("\nEnter Student ID: ");

        if (scanf("%d", &s.id) != 1)
        {
            printf("Invalid ID.\n");
            fclose(fp);
            return 1;
        }

        printf("Enter Name (single word): ");

        if (scanf("%49s", s.name) != 1)
        {
            printf("Invalid name.\n");
            fclose(fp);
            return 1;
        }

        printf("Enter Marks: ");

        if (scanf("%f", &s.marks) != 1)
        {
            printf("Invalid marks.\n");
            fclose(fp);
            return 1;
        }

        if (fprintf(fp, "%d %s %.2f\n",
                    s.id, s.name, s.marks) < 0)
        {
            printf("File write failed.\n");
            fclose(fp);
            return 1;
        }
    }

    if (fclose(fp) == EOF)
    {
        printf("Error closing output file.\n");
        return 1;
    }

    printf("\nRecords saved successfully!\n");

    fp = fopen("students.txt", "r");

    if (fp == NULL)
    {
        perror("Unable to reopen file");
        return 1;
    }

    printf("\n----- STUDENT RECORDS -----\n");

    while (fscanf(fp, "%d %49s %f",
                  &s.id, s.name, &s.marks) == 3)
    {
        printf("ID: %d | Name: %s | Marks: %.2f\n",
               s.id, s.name, s.marks);
    }

    if (ferror(fp))
    {
        printf("Error while reading records.\n");
        fclose(fp);
        return 1;
    }

    if (fclose(fp) == EOF)
    {
        printf("Error closing input file.\n");
        return 1;
    }

    return 0;
}
```

### Sample Input

```text
Enter number of students: 2

Enter Student ID: 101
Enter Name (single word): Aman
Enter Marks: 92

Enter Student ID: 102
Enter Name (single word): Rahul
Enter Marks: 85
```

### Output

```text
Records saved successfully!

----- STUDENT RECORDS -----

ID: 101 | Name: Aman | Marks: 92.00
ID: 102 | Name: Rahul | Marks: 85.00
```

### Generated File: students.txt

```text
101 Aman 92.00
102 Rahul 85.00
```

### Engineering Limitations

This is an educational demonstration, not a production-ready database.

It assumes names contain no whitespace and uses a simple space-separated format.

A production implementation should consider:

- Names with spaces.
- Input-line validation.
- Malformed records.
- Duplicate IDs.
- File replacement safety.
- Data validation.
- File permissions.
- Concurrent access.
- Atomic update strategies.

---

# 19. File Handling with Dynamic Memory and Structures 🔥

Ab Chapter 18 + 19 + 20 combine karte hain!

We can:

1. Read records from a file.
2. Allocate memory dynamically.
3. Store records in an array of structures.
4. Process the records.
5. Release memory.

### Example Data Model

```c
typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;
```

### Conceptual Architecture

```text
         students.txt
               |
               v
           fopen()
               |
               v
          Read Records
               |
               v
        Dynamic Allocation
               |
               v
       Array of Structures
               |
               v
        Process Student Data
               |
               v
        Display / Update
               |
               v
         Write File
               |
               v
            fclose()
               |
               v
           free()
```

### Why Is This Important?

This architecture is a simplified foundation for:

- Record-processing systems.
- Inventory applications.
- Configuration managers.
- Data import/export tools.
- Small storage engines.

---

# 20. Random Access File Processing 🎯

Sequential access means processing data in order.

Random access means moving to a particular position in a file.

For fixed-size records, we can calculate offsets.

Suppose:

```c
typedef struct
{
    int id;
    int marks;
} Student;
```

If records are written in a compatible binary representation, the offset of record `i` can be calculated as:

```c
long offset = (long)i * (long)sizeof(Student);
```

Then:

```c
fseek(fp, offset, SEEK_SET);
```

### Example

```c
#include <stdio.h>

typedef struct
{
    int id;
    int marks;
} Student;

int main(void)
{
    FILE *fp = fopen("records.bin", "wb");

    if (fp == NULL)
    {
        return 1;
    }

    Student students[3] = {
        {101, 90},
        {102, 85},
        {103, 95}
    };

    if (fwrite(students, sizeof students[0], 3, fp) != 3)
    {
        printf("Write failed.\n");
        fclose(fp);
        return 1;
    }

    if (fclose(fp) == EOF)
    {
        return 1;
    }

    fp = fopen("records.bin", "rb");

    if (fp == NULL)
    {
        return 1;
    }

    Student s;

    long offset = 2L * (long)sizeof(Student);

    if (fseek(fp, offset, SEEK_SET) != 0)
    {
        printf("Seek failed.\n");
        fclose(fp);
        return 1;
    }

    if (fread(&s, sizeof s, 1, fp) == 1)
    {
        printf("ID: %d\n", s.id);
        printf("Marks: %d\n", s.marks);
    }
    else
    {
        printf("Record read failed.\n");
    }

    fclose(fp);

    return 0;
}
```

Output:

```text
ID: 103
Marks: 95
```

### Important Portability Warning

This example demonstrates random access on a compatible implementation.

Raw structure files are not guaranteed to be portable across different architectures, compilers or structure layouts.

Also, portable `fseek()` offsets use `long`; very large-file handling may require platform-specific APIs.

---

# 21. Common File Handling Errors 🐛

| Mistake | Problem | Correct Practice |
|---|---|---|
| Not checking `fopen()` | NULL stream dereference | Check pointer |
| Forgetting `fclose()` | Resource and buffered-output problems | Close opened streams |
| Wrong mode | Operation fails or truncates data | Select correct mode |
| Using `while (!feof(fp))` | Extra iteration or invalid processing | Check read result |
| Wrong `fscanf()` format | Invalid parsing | Match format and argument types |
| Missing buffer width | Possible overflow with `%s` | Specify maximum width |
| Ignoring `fwrite()` result | Partial write may go unnoticed | Check returned item count |
| Ignoring `fread()` result | Incomplete data may be processed | Check returned item count |
| Using closed stream | Invalid stream use | Close exactly once |
| Assuming text-file offsets are byte offsets | Portability problem | Follow text-stream positioning rules |
| Using `fflush(stdin)` | Non-portable/undefined behaviour | Use proper input handling |
| Assuming binary structure portability | Corrupted or incompatible data | Define explicit file format |

---

# 22. Debugging File Handling Programs 🔬

Compile with warnings:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -g main.c -o main
```

Run:

```bash
./main
```

For Linux, inspect files:

```bash
ls -l
```

Display text content:

```bash
cat students.txt
```

Inspect binary content:

```bash
xxd records.bin
```

On Windows PowerShell:

```powershell
Get-Content .\students.txt
```

Check file existence:

```powershell
Test-Path .\students.txt
```

### Debugging Checklist

1. Is the file path correct?
2. Is the file opening mode correct?
3. Did `fopen()` succeed?
4. Did the read/write operation succeed?
5. Is the format string correct?
6. Is the input buffer large enough?
7. Did `fclose()` succeed?
8. Is the file content what you expected?
9. Are text/binary assumptions correct?
10. Are errors being reported?

---

# 23. Industrial Applications of File Handling 🏭

## A. Operating Systems

Files are central to persistent storage and filesystem interfaces.

Applications use file I/O for:

- Configuration.
- Logs.
- Metadata.
- Persistent application data.

## B. Databases

Storage engines use file operations and specialized I/O mechanisms to manage:

- Database pages.
- Logs.
- Index files.
- Temporary data.
- Recovery information.

Production databases also need transactions, locking, durability and crash recovery beyond basic `fopen()` and `fwrite()`.

## C. Compilers

Compilers use files for:

- Reading source code.
- Writing object files.
- Generating executables.
- Processing configuration and build metadata.

## D. Networking

Applications use file I/O for:

- Packet captures.
- Configuration files.
- Certificates.
- Logs.
- Stored messages.

## E. Embedded Systems

File-like interfaces may be used with:

- SD cards.
- Flash storage.
- Configuration records.
- Sensor logs.

Embedded environments may provide custom storage APIs rather than a complete hosted C filesystem.

## F. Games

Game applications may use files for:

- Save games.
- Asset metadata.
- Configuration.
- Logs.
- Replay data.

---

# 24. AKTU Examination Preparation 🎓

## Important Definitions

**Q1. What is file handling?**

File handling is the process of creating, reading, writing, updating and closing files using program instructions.

**Q2. What is FILE pointer?**

A pointer to a `FILE` stream object used by the C standard I/O library.

**Q3. What is fopen()?**

`fopen()` opens a file and associates it with a stream.

**Q4. What is fclose()?**

`fclose()` closes a stream.

**Q5. What is fprintf()?**

`fprintf()` writes formatted output to a specified stream.

**Q6. What is fscanf()?**

`fscanf()` reads formatted input from a specified stream.

**Q7. What is EOF?**

EOF is a negative integer constant used by input functions to indicate end-of-file or, for some functions, an input failure.

**Q8. What is fseek()?**

`fseek()` changes the file position indicator.

**Q9. What is ftell()?**

`ftell()` returns the current file position indicator or `-1L` on failure.

**Q10. What is rewind()?**

`rewind()` moves the file position to the beginning and clears the EOF and error indicators.

## Important AKTU-Style Questions

These are practice questions, not claimed official previous-year questions.

### 2 Marks

1. Define file handling.
2. What is a FILE pointer?
3. What is fopen()?
4. What is fclose()?
5. Define EOF.
6. What is the use of fseek()?
7. What is the use of ftell()?
8. What is rewind()?
9. Differentiate between text and binary files.
10. What is fread()?

### 5 Marks

1. Explain file-opening modes.
2. Explain fopen() and fclose() with examples.
3. Explain fprintf() and fscanf().
4. Explain fgetc() and fputc().
5. Explain fgets() and fputs().
6. Differentiate between text and binary files.
7. Explain fread() and fwrite().
8. Explain EOF and file error handling.
9. Explain fseek(), ftell() and rewind().

### 10 Marks

1. Explain file handling in C with suitable examples.
2. Explain file-opening modes in detail.
3. Write a C program to read and write data using files.
4. Explain binary file processing using fread() and fwrite().
5. Explain random-access file processing.
6. Write a program to maintain student records using files.
7. Explain text and binary files with differences.

### AKTU Answer-Writing Strategy

For a 10-mark answer:

1. Define file handling.
2. Explain `FILE` pointer.
3. Give function syntax.
4. Explain opening modes.
5. Draw file-operation flowchart.
6. Write complete C program.
7. Show output and sample file content.
8. Explain error handling.
9. Mention applications.

---

# 25. GATE CSE and Interview Practice 🧠

## Question 1 — File Mode

Which mode opens an existing file for reading and writing without initially truncating it?

<details>
<summary>🤫 Reveal Answer</summary>

`r+`

The file must already exist.

</details>

## Question 2 — Predict the Output

Assume `data.txt` contains:

```text
ABC
```

Program:

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "r");

    if (fp == NULL)
    {
        return 1;
    }

    int ch = fgetc(fp);

    printf("%c", ch);

    fclose(fp);

    return 0;
}
```

<details>
<summary>🤫 Reveal Answer</summary>

```text
A
```

The first character is read.

</details>

## Question 3 — File Opening

What happens when an existing file is opened using `"w"`?

<details>
<summary>🤫 Reveal Answer</summary>

Its existing contents are discarded and the stream is opened for writing.

</details>

## Question 4 — Return Value

What does `fread()` return?

<details>
<summary>🤫 Reveal Answer</summary>

The number of complete items successfully read.

</details>

## Question 5 — EOF

Why is this pattern preferred?

```c
while ((ch = fgetc(fp)) != EOF)
```

<details>
<summary>🤫 Reveal Answer</summary>

It processes the actual return value of the read operation.

It avoids the common mistake of checking `feof()` before attempting the read.

</details>

## Question 6 — Binary Storage

Why might directly writing a structure using `fwrite()` create portability problems?

<details>
<summary>🤫 Reveal Answer</summary>

Structure padding, member representation, byte order and type sizes may differ between implementations.

</details>

---

# 26. Internship Simulation — Persistent Student Database 💼

## Project Name

**File-Based Student Record Management System**

### Problem Statement

Build a C application that stores student records persistently in a file.

The application must preserve records after program termination.

### Functional Requirements

1. Add student records.
2. Display all records.
3. Search by student ID.
4. Update student marks.
5. Store records persistently.
6. Load records on program startup.
7. Handle malformed records.
8. Handle file-opening failures.
9. Validate input.
10. Close all opened streams.

### Suggested Architecture

```text
student-database/
│
├── main.c
├── student.c
├── student.h
├── storage.c
├── storage.h
├── students.txt
├── tests/
│   └── test_cases.md
└── README.md
```

### Suggested Function Interfaces

```c
typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;

int save_student(const Student *student);

int display_students(void);

int find_student(int id, Student *result);

int update_student_marks(int id, float new_marks);
```

Define the return-value conventions and file ownership rules before implementation.

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Correct file creation and opening | 10 |
| Student record storage | 15 |
| Record reading | 10 |
| Search functionality | 10 |
| Update functionality | 15 |
| Error handling | 10 |
| Input validation | 10 |
| Resource cleanup | 5 |
| Testing | 5 |
| Documentation | 10 |
| Total | 100 |

### Required Test Cases

| Test | Expected Behaviour |
|---|---|
| New database | Create file |
| Add one student | Record saved |
| Add multiple students | All records preserved |
| Display records | Correct records displayed |
| Search existing ID | Matching record returned |
| Search missing ID | Not-found result |
| Missing file during read | Clear error or initialization |
| Malformed record | Invalid record handled |
| Invalid marks | Rejected |
| Program restart | Previous records available |

---

# 27. Ultimate File Handling Practice Bank 🏋️

## Level 1 — Beginner 🟢

1. Create a text file.
2. Write a message using fprintf().
3. Read a file using fscanf().
4. Display a file using fgetc().
5. Copy text using fgets() and fputs().
6. Append data to an existing file.
7. Count characters in a file.
8. Count lines in a file.
9. Count words in a file.
10. Check file-opening errors.

## Level 2 — Intermediate 🟡

1. Build a student record file.
2. Store employee records.
3. Read and display multiple records.
4. Search a record by ID.
5. Append new records.
6. Copy one file into another.
7. Count vowels and consonants in a file.
8. Compare two text files.
9. Read binary integer arrays.
10. Implement random-access records.

## Level 3 — Advanced 🔴

1. Build a file-based student database.
2. Implement record updates using a temporary file.
3. Build a log-file analyzer.
4. Implement a CSV parser.
5. Build a binary record store.
6. Design a versioned binary file format.
7. Implement a configuration-file parser.
8. Build a file-based inventory system.
9. Create a simple append-only log.
10. Build a mini persistent storage engine.

---

# 28. Chapter Assessment 🧪

## Part A — Conceptual Questions

**Q1.** Define file handling.

**Q2.** Explain FILE pointer.

**Q3.** Explain fopen() and fclose().

**Q4.** Explain all major file-opening modes.

**Q5.** Differentiate between fprintf() and fscanf().

**Q6.** Explain fgetc() and fputc().

**Q7.** Explain fgets() and fputs().

**Q8.** Differentiate between text and binary files.

**Q9.** Explain fread() and fwrite().

**Q10.** Explain fseek(), ftell() and rewind().

## Part B — Predict the Output

**Q11.**

Assume `data.txt` contains:

```text
HELLO
```

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "r");

    if (fp == NULL)
    {
        return 1;
    }

    int ch = fgetc(fp);

    printf("%c", ch);

    fclose(fp);

    return 0;
}
```

**Q12.**

```c
#include <stdio.h>

int main(void)
{
    FILE *fp = fopen("data.txt", "w");

    if (fp == NULL)
    {
        return 1;
    }

    fprintf(fp, "C Programming");

    fclose(fp);

    return 0;
}
```

What will the file contain after successful execution?

**Q13.**

What is the return value of:

```c
fseek(fp, 0, SEEK_SET);
```

when the operation succeeds?

## Part C — Coding Challenges

**Q14.** Write a program to create and write a text file.

**Q15.** Write a program to read a text file character by character.

**Q16.** Write a program to append data to an existing file.

**Q17.** Write a program to copy one text file into another.

**Q18.** Write a program using fread() and fwrite().

**Q19.** Implement random access to fixed-size records.

**Q20.** Build a persistent Student Database.

---

# 29. Hidden Answer Key 🔐

<details>
<summary>🎯 Reveal assessment answers</summary>

**Q11:**

```text
H
```

The first character is read.

**Q12:**

```text
C Programming
```

The file is opened in write mode and receives the specified text.

**Q13:**

```text
0
```

`fseek()` returns zero on success and a nonzero value on failure.

</details>

---

# 30. Mastery Checklist ✅

- [ ] Understand file handling.
- [ ] Understand persistent storage.
- [ ] Understand FILE streams.
- [ ] Open files using fopen().
- [ ] Close streams using fclose().
- [ ] Understand text-file modes.
- [ ] Understand binary-file modes.
- [ ] Write using fprintf().
- [ ] Read using fscanf().
- [ ] Use fgetc() and fputc().
- [ ] Use fgets() and fputs().
- [ ] Use fread() and fwrite().
- [ ] Understand EOF.
- [ ] Handle stream errors.
- [ ] Use fseek().
- [ ] Use ftell().
- [ ] Use rewind().
- [ ] Understand text vs binary files.
- [ ] Understand structure serialization limitations.
- [ ] Build persistent student records.
- [ ] Complete the File-Based Student Database project.

---

# 31. What's Next? 🚀

## Chapter 21 — Preprocessor, Macros, Header Files & Conditional Compilation

Bhai, ab tak humne C program ko compile aur execute karna seekha.

Ab hum compiler se pehle hone wali ek important stage ko deeply understand karenge.

**The C Preprocessor!** 🧠

Next chapter mein:

- Preprocessor directives.
- `#include`.
- `#define`.
- Object-like macros.
- Function-like macros.
- Macro expansion.
- `#if`, `#ifdef`, `#ifndef`.
- Conditional compilation.
- Header files.
- Include guards.
- `#undef`.
- `#pragma`.
- Multi-file project organization.
- Common macro pitfalls.
- Building reusable C modules.

Ab hum sirf programs likhna nahi, proper multi-file C projects organize karna seekhenge! 😂🔥

---

# Final Engineering Advice ❤️

File handling ka matlab sirf `fopen()` aur `fprintf()` likhna nahi hai.

Professional software mein file I/O ke saath error handling, data validation, resource management, file format design aur persistence guarantees bhi important hain.

Har file operation ke waqt ye questions pooch:

1. Kya file exist karti hai?
2. Kya correct mode use ho raha hai?
3. Kya operation successful hua?
4. Kya input valid hai?
5. Kya partial read/write handle hua?
6. Kya stream correctly close hui?
7. Kya data format portable hai?
8. Kya program restart ke baad data recover kar sakta hai?

**Open → Validate → Read/Write → Check Errors → Close.**

Yahi disciplined file handling hai. 🛡️💾

> Reliable software does not merely process data. It preserves and retrieves data correctly.

Keep building, mere future systems engineer! 😂🚀
