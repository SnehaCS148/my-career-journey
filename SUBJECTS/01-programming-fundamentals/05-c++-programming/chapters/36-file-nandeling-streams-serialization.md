# 🚀 Chapter 36 — File Handling, Streams & Serialization Basics

> **Engineering mindset:** A program becomes more useful when it can preserve information beyond its execution. File handling connects in-memory computation with persistent storage. 🧠

---

# 🎯 1. Chapter Mission

Until now, most of our C++ programs have worked with data stored in memory.

For example:

```cpp
int marks = 95;
```

Or:

```cpp
std::vector<int> numbers = {
    10, 20, 30, 40
};
```

But ordinary in-memory data does not automatically survive program termination.

If we want information to remain available after an application closes, we need persistent storage.

Files provide one common way to achieve this.

### Learning Outcomes

By the end of this chapter, you should be able to:

1. Explain file handling in C++.
2. Understand input and output streams.
3. Use `ifstream`, `ofstream` and `fstream`.
4. Open and close files.
5. Understand file opening modes.
6. Read and write text files.
7. Work with `getline()`.
8. Understand stream states and error handling.
9. Read and write binary files.
10. Understand file pointers and positioning.
11. Explain serialization and deserialization.
12. Design a basic persistent data storage system.
13. Understand common file handling errors.

### Chapter Roadmap

| Part | Topic |
|---|---|
| A | Understanding file handling |
| B | Streams in C++ |
| C | Opening and closing files |
| D | File opening modes |
| E | Writing text files |
| F | Reading text files |
| G | Stream state and error handling |
| H | File positioning |
| I | Binary file handling |
| J | Serialization and deserialization |
| K | Industry Reality Check |
| L | Practical Engineering Laboratory |

---

# 🧩 PART A — UNDERSTANDING FILE HANDLING

## 2. What Is File Handling?

File handling is the process of creating, opening, reading, writing, modifying and closing files through a program.

A file allows information to be stored on persistent storage such as an SSD or HDD.

### Example

Suppose a program stores:

```cpp
int marks = 95;
```

When the program terminates, this ordinary local variable no longer exists.

But if we write the value into a file:

```text
marks.txt
```

The information can be read again during another execution.

### Basic File Handling Operations

| Operation | Meaning |
|---|---|
| Create | Create a new file |
| Open | Establish access to a file |
| Read | Retrieve stored information |
| Write | Store information |
| Append | Add information at the end |
| Modify | Update existing information |
| Close | Release the file resource |

### Real-World Applications

File handling is used in:

- Configuration files.
- Application logs.
- Student management systems.
- Save-game systems.
- CSV data processing.
- Report generation.
- Local databases and data exports.
- Device configuration storage.

### Important Observation

File handling is different from ordinary variable storage.

A variable stores data in memory, whereas file handling allows information to be persisted outside the normal lifetime of the program's objects.

---

# 🌊 PART B — STREAMS IN C++

## 3. What Is a Stream?

A stream is an abstraction representing a flow of data between a program and an input or output source.

Think of it as a communication channel.

For example:

```text
Keyboard ---------> Program
```

This is an input flow.

```text
Program ----------> Screen
```

This is an output flow.

Similarly:

```text
File -------------> Program
```

Reading from a file.

```text
Program ----------> File
```

Writing to a file.

### C++ Stream Library

C++ provides stream classes through the standard library.

Important headers:

```cpp
#include <iostream>
#include <fstream>
#include <sstream>
```

For this chapter, our main focus is `<fstream>`.

### Important Stream Classes

| Class | Purpose |
|---|---|
| `istream` | Input stream abstraction |
| `ostream` | Output stream abstraction |
| `iostream` | Input and output stream abstraction |
| `ifstream` | File input stream |
| `ofstream` | File output stream |
| `fstream` | File input and output stream |
| `istringstream` | Input from a string |
| `ostringstream` | Output into a string |
| `stringstream` | Input and output using a string |

### Understanding the Relationship

```text
                 C++ Streams
                      |
          +-----------+-----------+
          |           |           |
        Input       Output      Both
          |           |           |
       ifstream     ofstream    fstream
```

### Engineering Takeaway

Streams provide a common interface for data transfer.

You can use familiar operations such as:

```cpp
cin >> value;
cout << value;
```

and similar stream operations for files.

---

# 📁 PART C — FILE STREAM CLASSES

## 4. `ifstream` — Input File Stream

`ifstream` is used to read data from files.

Header:

```cpp
#include <fstream>
```

Example:

```cpp
std::ifstream file("data.txt");
```

This creates an input file stream and attempts to open the file.

### Example Program

```cpp
#include <iostream>
#include <fstream>

int main() {

    std::ifstream file("data.txt");

    if (!file) {

        std::cout << "Unable to open file";

        return 1;

    }

    std::cout << "File opened successfully";

    return 0;
}
```

### Important Point

An input stream normally attempts to open an existing file for reading.

If the file does not exist or cannot be accessed, opening fails.

---

## 5. `ofstream` — Output File Stream

`ofstream` is used to write data into files.

Example:

```cpp
std::ofstream file("output.txt");
```

### Program

```cpp
#include <iostream>
#include <fstream>

int main() {

    std::ofstream file("output.txt");

    if (!file) {

        std::cout << "File opening failed";

        return 1;

    }

    file << "Hello Modern C++";

    std::cout << "Data written successfully";

    return 0;
}
```

After successful execution, the file contains:

```text
Hello Modern C++
```

### Important Behaviour

Opening an existing file using the default output mode generally truncates its previous contents.

For example, if `output.txt` already contains:

```text
Old Information
```

Opening it using the default `ofstream` mode generally replaces the previous contents with newly written data.

Be careful! ⚠️

---

## 6. `fstream` — Input and Output File Stream

`fstream` supports both reading and writing.

Example:

```cpp
std::fstream file;
```

You can open a file with appropriate modes:

```cpp
file.open(
    "data.txt",
    std::ios::in | std::ios::out
);
```

This requests both input and output access.

The exact behaviour also depends on the file's existence and the selected open modes.

### Comparison

| Class | Reading | Writing |
|---|---|---|
| `ifstream` | Yes | No |
| `ofstream` | No | Yes |
| `fstream` | Yes | Yes |

---

# 🔓 PART D — OPENING AND CLOSING FILES

## 7. Opening a File

There are two common ways to open a file.

### Method 1 — Open During Construction

```cpp
std::ofstream file("data.txt");
```

The stream attempts to open the file during object construction.

### Method 2 — Open Using `open()`

```cpp
std::ofstream file;

file.open("data.txt");
```

This creates the stream first and opens the file afterward.

### Checking Whether Opening Succeeded

```cpp
if (!file.is_open()) {

    std::cout << "File is not open";

}
```

You can also use:

```cpp
if (!file) {

    std::cout << "File operation failed";

}
```

These checks are related but not identical:

- `is_open()` checks whether the stream has an associated open file.
- `operator bool()` checks whether the stream is in a usable state.

A file can be open while an earlier operation has placed the stream into an error state.

---

## 8. Closing a File

Use:

```cpp
file.close();
```

Example:

```cpp
#include <iostream>
#include <fstream>

int main() {

    std::ofstream file("data.txt");

    if (!file) {
        return 1;
    }

    file << "Learning File Handling";

    file.close();

    std::cout << "File closed";

    return 0;
}
```

### Is Explicit Closing Always Necessary?

Not always.

File streams manage their associated file resources through RAII.

When the stream object is destroyed, its destructor closes the associated file if it is still open.

Example:

```cpp
{
    std::ofstream file("data.txt");

    file << "Hello";
}

// Stream object destroyed.
// Associated file is closed.
```

### Engineering Rule

Use explicit `close()` when you need to close the file at a particular point or inspect the result of closing.

Otherwise, automatic cleanup through RAII is generally sufficient.

---

# ⚙️ PART E — FILE OPENING MODES

## 9. What Are File Opening Modes?

Opening modes determine how a file is accessed.

C++ provides several standard file mode flags.

### Important Modes

| Mode | Meaning |
|---|---|
| `std::ios::in` | Open for reading |
| `std::ios::out` | Open for writing |
| `std::ios::app` | Append output at the end |
| `std::ios::ate` | Initially position at the end |
| `std::ios::trunc` | Truncate existing contents when opening, when applicable |
| `std::ios::binary` | Perform binary rather than text-mode I/O |

### A. Input Mode

```cpp
std::ifstream file(
    "data.txt",
    std::ios::in
);
```

### B. Output Mode

```cpp
std::ofstream file(
    "data.txt",
    std::ios::out
);
```

### C. Append Mode

```cpp
std::ofstream file(
    "log.txt",
    std::ios::app
);
```

New output is written at the end.

Existing contents are preserved.

### D. Truncate Mode

```cpp
std::ofstream file(
    "data.txt",
    std::ios::trunc
);
```

Existing contents are discarded when opening succeeds with this mode.

### E. Binary Mode

```cpp
std::ofstream file(
    "data.bin",
    std::ios::binary
);
```

This requests binary-mode file operations.

### F. Combining Modes

You can combine flags using the bitwise OR operator:

```cpp
std::fstream file(
    "data.bin",
    std::ios::in |
    std::ios::out |
    std::ios::binary
);
```

### Important Difference: `app` vs `ate`

These two modes are not identical.

| `app` | `ate` |
|---|---|
| Every output operation is forced to the end | Initially positions the stream at the end |
| Output remains append-oriented | Position can subsequently be changed |
| Useful for logs | Useful when initially starting at the end |

### Practical Example: Application Logging

```cpp
#include <fstream>
#include <iostream>

int main() {

    std::ofstream log(
        "application.log",
        std::ios::app
    );

    if (!log) {
        std::cout << "Unable to open log";
        return 1;
    }

    log << "Application started\n";

    return 0;
}
```

Every execution appends a new entry.

---

# ✍️ PART F — WRITING TEXT FILES

## 10. Writing Data Using `ofstream`

The insertion operator `<<` is used to write formatted data into an output stream.

Example:

```cpp
#include <fstream>
#include <iostream>
#include <string>

int main() {

    std::ofstream file("student.txt");

    if (!file) {
        std::cout << "Unable to open file";
        return 1;
    }

    std::string name = "Aman";

    int roll = 101;

    double marks = 92.5;

    file << "Name: " << name << '\n';

    file << "Roll: " << roll << '\n';

    file << "Marks: " << marks << '\n';

    return 0;
}
```

File contents:

```text
Name: Aman
Roll: 101
Marks: 92.5
```

### What Happened?

1. File stream created.
2. File opened.
3. Variables written into the stream.
4. Stream object destroyed.
5. File closed automatically.

### Writing Multiple Records

```cpp
#include <fstream>
#include <string>
#include <vector>

struct Student {

    int roll;

    std::string name;

    double marks;

};

int main() {

    std::vector<Student> students = {

        {101, "Aman", 85.5},
        {102, "Rahul", 78.0},
        {103, "Priya", 92.5}

    };

    std::ofstream file("students.txt");

    if (!file) {
        return 1;
    }

    for (const auto& student : students) {

        file << student.roll << ' '
             << student.name << ' '
             << student.marks << '\n';

    }

}
```

File contents:

```text
101 Aman 85.5
102 Rahul 78
103 Priya 92.5
```

---

# 📖 PART G — READING TEXT FILES

## 11. Reading Using `ifstream`

The extraction operator `>>` reads formatted input.

Example:

```cpp
#include <iostream>
#include <fstream>

int main() {

    std::ifstream file("data.txt");

    if (!file) {
        std::cout << "Unable to open file";
        return 1;
    }

    int number;

    file >> number;

    std::cout << number;

    return 0;
}
```

Suppose `data.txt` contains:

```text
100
```

Output:

```text
100
```

### Reading Multiple Values

```cpp
#include <iostream>
#include <fstream>

int main() {

    std::ifstream file("numbers.txt");

    int number;

    while (file >> number) {

        std::cout << number << '\n';

    }

}
```

If the file contains:

```text
10 20 30 40 50
```

Output:

```text
10
20
30
40
50
```

### Why Is This Loop Preferred?

```cpp
while (file >> number)
```

The extraction operation is attempted first.

The loop continues only when extraction succeeds.

This handles normal end-of-file and invalid formatted input more reliably than checking `eof()` before reading.

---

## 12. Reading Text Using `getline()`

The extraction operator stops at whitespace.

Consider a file containing:

```text
Aman Singh
Computer Science Engineering
```

Using:

```cpp
file >> name;
```

Only the first word is extracted.

To read an entire line, use:

```cpp
std::getline(file, name);
```

### Example

```cpp
#include <iostream>
#include <fstream>
#include <string>

int main() {

    std::ifstream file("student.txt");

    if (!file) {
        std::cout << "File not found";
        return 1;
    }

    std::string line;

    while (std::getline(file, line)) {

        std::cout << line << '\n';

    }

    return 0;
}
```

### Important Difference

| `>>` | `getline()` |
|---|---|
| Formatted extraction | Reads a line |
| Normally stops at whitespace | Reads until delimiter |
| Useful for tokens and numbers | Useful for sentences and records |

### Common Input Problem

Consider:

```cpp
int age;
std::string name;

std::cin >> age;

std::getline(std::cin, name);
```

After reading `age`, the newline remains in the input stream.

The next `getline()` may immediately consume that newline and return an empty string.

### Solution

```cpp
std::cin >> age;

std::getline(std::cin >> std::ws, name);
```

`std::ws` consumes leading whitespace before `getline()` starts.

Use this intentionally: it also removes leading whitespace from the text being read.

---

# 🚦 PART H — STREAM STATE AND ERROR HANDLING

## 13. Understanding Stream States

C++ streams maintain state information describing whether operations are succeeding or failing.

Important stream state functions:

- `good()`
- `eof()`
- `fail()`
- `bad()`

### A. `good()`

Returns true when the stream is in a good state.

```cpp
if (file.good()) {
    std::cout << "Stream is good";
}
```

### B. `eof()`

Returns true when the end-of-file state flag is set.

```cpp
if (file.eof()) {
    std::cout << "End of file reached";
}
```

Important: EOF is generally detected by an input operation attempting to read beyond available input.

### C. `fail()`

Indicates that an input/output operation failed in a way that sets the fail state.

For example, trying to extract an integer from text that is not a valid integer.

### D. `bad()`

Indicates a serious stream error.

### Comparison

| Function | Purpose |
|---|---|
| `good()` | No error state flags are set |
| `eof()` | End-of-file flag is set |
| `fail()` | Failure or format error state is set |
| `bad()` | Serious stream error |

---

## 14. Why `while (!file.eof())` Is Dangerous

A common beginner mistake:

```cpp
while (!file.eof()) {

    file >> number;

    std::cout << number << '\n';

}
```

This can process stale or invalid data after a failed extraction.

### Better Approach

```cpp
while (file >> number) {

    std::cout << number << '\n';

}
```

### Why?

The extraction operation itself determines whether valid input was obtained.

This is the preferred pattern for formatted extraction.

### Handling Invalid Input

Suppose a file contains:

```text
10
20
Hello
30
```

Code:

```cpp
while (file >> number) {
    std::cout << number << '\n';
}
```

The loop stops when extraction of an integer fails at `Hello`.

The stream enters a failure state.

To continue reading after a recoverable format error, you would need an explicit recovery strategy.

Simply clearing the stream without consuming or handling the offending input can produce an infinite loop.

---

# 🔍 PART I — FILE POSITIONING

## 15. File Pointers

C++ streams maintain positions for reading and writing.

Important functions:

- `seekg()`
- `tellg()`
- `seekp()`
- `tellp()`

The suffixes mean:

- `g` — get position, used for input.
- `p` — put position, used for output.

### A. `tellg()`

Returns the current input position.

```cpp
auto position = file.tellg();
```

### B. `seekg()`

Changes the input position.

```cpp
file.seekg(0);
```

Moves the input position to the beginning.

### C. `tellp()`

Returns the current output position.

### D. `seekp()`

Changes the output position.

```cpp
file.seekp(0);
```

Moves the output position to the beginning.

### Example

```cpp
#include <fstream>
#include <iostream>

int main() {

    std::ifstream file("data.txt");

    if (!file) {
        return 1;
    }

    std::cout << "Initial position: "
              << file.tellg() << '\n';

    file.seekg(5);

    std::cout << "New position: "
              << file.tellg() << '\n';

    return 0;
}
```

The exact positions and behaviour can depend on the file and stream mode.

### Seeking Relative to a Position

```cpp
file.seekg(0, std::ios::beg);
```

Beginning of the file.

```cpp
file.seekg(0, std::ios::cur);
```

Current position.

```cpp
file.seekg(0, std::ios::end);
```

End of the file.

### Important Note

For text-mode streams, arbitrary byte-position arithmetic is not generally portable.

Use the positioning rules appropriate to the stream and file mode.

Binary streams are more suitable for byte-oriented positioning.

---

# 💾 PART J — BINARY FILE HANDLING

## 16. What Is a Binary File?

A binary file stores data as bytes without requiring a human-readable text representation.

Examples include:

- Images.
- Audio files.
- Compiled programs.
- Binary application data.
- Some custom storage formats.

### Text vs Binary Files

| Text File | Binary File |
|---|---|
| Human-readable representation | Raw byte-oriented representation |
| Often stores numbers as characters | Can store encoded numeric data |
| Easier to inspect manually | Often more compact or efficient for particular formats |
| Requires parsing | Requires a defined binary layout |

### Example

Text representation:

```text
100 200 300
```

Binary representation stores bytes according to the chosen data format.

Binary files are not automatically portable between systems.

---

## 17. Writing Binary Data

C++ provides:

```cpp
write()
```

for writing blocks of bytes.

Example:

```cpp
#include <fstream>
#include <iostream>

int main() {

    int number = 100;

    std::ofstream file(
        "data.bin",
        std::ios::binary
    );

    if (!file) {
        std::cout << "Unable to open file";
        return 1;
    }

    file.write(
        reinterpret_cast<const char*>(&number),
        sizeof(number)
    );

    if (!file) {
        std::cout << "Write failed";
        return 1;
    }

    return 0;
}
```

### Understand the Arguments

```cpp
reinterpret_cast<const char*>(&number)
```

Obtains a pointer to the object's byte representation.

```cpp
sizeof(number)
```

Determines how many bytes are written.

### Important Warning

This example writes the native representation of an integer.

It does not define a portable interchange format.

Different systems can differ in:

- Integer representation.
- Byte order.
- Type sizes.
- Alignment.
- Object representation.

For portable storage, define an explicit format.

---

## 18. Reading Binary Data

Use:

```cpp
read()
```

Example:

```cpp
#include <fstream>
#include <iostream>

int main() {

    int number = 0;

    std::ifstream file(
        "data.bin",
        std::ios::binary
    );

    if (!file) {
        std::cout << "Unable to open file";
        return 1;
    }

    file.read(
        reinterpret_cast<char*>(&number),
        sizeof(number)
    );

    if (!file) {
        std::cout << "Read failed";
        return 1;
    }

    std::cout << number;

    return 0;
}
```

If the file contains the matching representation written by the previous program, the expected output is:

```text
100
```

### Important Engineering Rule

Before interpreting binary data, verify that enough bytes were read.

Do not assume that a file contains a complete object representation.

---

# 🧬 PART K — SERIALIZATION AND DESERIALIZATION

## 19. What Is Serialization?

Serialization is the process of converting data or an object into a representation that can be stored or transmitted.

Deserialization is the process of reconstructing data from that representation.

### Basic Flow

```text
          In-Memory Object
                 |
                 v
            Serialization
                 |
                 v
          Stored Representation
                 |
                 v
             File / Network
                 |
                 v
           Deserialization
                 |
                 v
          Reconstructed Data
```

### Example

Suppose we have:

```cpp
struct Student {

    int roll;

    std::string name;

    double marks;

};
```

An object:

```cpp
Student student{
    101,
    "Aman",
    92.5
};
```

We want to store it so that the program can reconstruct the student later.

That process is serialization.

---

## 20. Text-Based Serialization

A simple approach is storing fields in a text format.

Example:

```text
101,Aman,92.5
```

### Writing a Student Record

```cpp
#include <fstream>
#include <string>

struct Student {

    int roll;

    std::string name;

    double marks;

};

int main() {

    Student student{
        101,
        "Aman",
        92.5
    };

    std::ofstream file("student.txt");

    if (!file) {
        return 1;
    }

    file << student.roll << ','
         << student.name << ','
         << student.marks << '\n';

    return 0;
}
```

File contents:

```text
101,Aman,92.5
```

### Limitations

What if a student's name contains a comma?

Example:

```text
Aman, Singh
```

Simple comma-separated serialization becomes ambiguous unless escaping or quoting rules are defined.

This is why production data formats require clear specifications.

---

## 21. Text-Based Deserialization

We can reconstruct the fields using formatted input when the format is simple and well-defined.

For example, if records use whitespace-separated fields and names contain no spaces:

```cpp
#include <fstream>
#include <iostream>
#include <string>

struct Student {

    int roll;

    std::string name;

    double marks;

};

int main() {

    std::ifstream file("student.txt");

    if (!file) {
        return 1;
    }

    Student student{};

    if (file >> student.roll
             >> student.name
             >> student.marks) {

        std::cout << student.roll << '\n';
        std::cout << student.name << '\n';
        std::cout << student.marks << '\n';

    } else {

        std::cout << "Invalid student record";

    }

}
```

This example expects a whitespace-separated record such as:

```text
101 Aman 92.5
```

### Important Lesson

Serialization requires agreement between the writer and reader.

If the writer changes the data format but the reader still expects the old format, deserialization may fail or interpret data incorrectly.

---

## 22. Why Directly Writing a Struct Can Be Dangerous

Consider:

```cpp
file.write(
    reinterpret_cast<const char*>(&student),
    sizeof(student)
);
```

This may appear convenient.

But it is not a general-purpose serialization technique.

Why?

The `Student` object contains:

```cpp
std::string name;
```

A `std::string` object may contain pointers, sizes, capacities and implementation-specific internal state.

Writing its raw object representation does not serialize the characters of the string into a portable format.

It can also capture padding and implementation-dependent details.

### Important Rule

Do not assume that an arbitrary C++ object can be safely serialized by writing its memory representation.

For portable serialization, serialize each field according to an explicit format.

---

## 23. Designing a Simple Binary Serialization Format

Suppose we want to store:

- Student ID.
- Marks.

We can define a format with fixed-width integer fields.

Example:

```cpp
#include <cstdint>
#include <fstream>

struct StudentRecord {

    std::uint32_t id;

    std::uint32_t marks;

};
```

We could write each field separately.

However, for true portability, we must also define:

- Byte order.
- Field widths.
- Version.
- Validation rules.
- Encoding.
- Error handling.

For example, we might define all integers as unsigned 32-bit little-endian values.

That is a format specification.

The implementation must explicitly encode and decode the values into those bytes.

### Engineering Takeaway

Binary serialization is not simply writing memory to disk.

It is designing a stable representation that different program versions and potentially different systems can understand.

---

# 🏢 PART L — INDUSTRY REALITY CHECK

## 24. Hypothetical Scenario: Student Management Application

Imagine you are developing a Student Management System.

The application supports:

- Adding students.
- Displaying records.
- Updating marks.
- Searching by roll number.
- Saving data before closing.

### Initial Problem

The application stores everything in memory:

```cpp
std::vector<Student> students;
```

When the application terminates, the data disappears.

### Step 1 — Define the Persistence Requirement

We need to store records so they can be restored during the next execution.

### Step 2 — Define a Data Format

For a beginner implementation, use a simple line-based text format:

```text
101|Aman Singh|85.5
102|Rahul Kumar|78.0
103|Priya Sharma|92.5
```

The separator is `|`.

A production format must also define escaping for names containing the separator.

### Step 3 — Save Records

```cpp
#include <fstream>
#include <vector>
#include <string>

struct Student {

    int roll;

    std::string name;

    double marks;

};

bool saveStudents(
    const std::vector<Student>& students
) {

    std::ofstream file(
        "students.txt",
        std::ios::trunc
    );

    if (!file) {
        return false;
    }

    for (const auto& student : students) {

        file << student.roll << '|'
             << student.name << '|'
             << student.marks << '\n';

        if (!file) {
            return false;
        }

    }

    file.close();

    return static_cast<bool>(file);

}
```

This illustrates basic saving, but it is not a complete production persistence implementation.

### Step 4 — Restore Records

Implement a reader that:

1. Opens the file.
2. Reads each record.
3. Validates the field count.
4. Parses the roll number.
5. Parses marks.
6. Reconstructs the `Student`.
7. Rejects malformed records.

### Step 5 — Handle Failure Cases

Test:

- File does not exist.
- File is empty.
- Invalid marks.
- Missing fields.
- Duplicate roll numbers.
- Corrupted record.
- Permission denied.
- Disk write failure.

### Step 6 — Consider Data Integrity

What happens if the application crashes halfway through writing?

The file may contain incomplete data.

A stronger design could:

1. Write a new temporary file.
2. Check that all writes succeeded.
3. Flush and close it.
4. Replace the old file using an appropriate filesystem strategy.
5. Consider durability requirements where critical.

A simple rename strategy can improve replacement behaviour, but crash durability and atomicity depend on the operating system and filesystem.

### Engineering Takeaway

Persistent storage introduces new problems beyond simply calling `ofstream`.

A reliable system must consider format design, validation, error recovery and data integrity.

---

# 🧪 PART M — HANDS-ON CODING LAB

## 25. Level 1 — Beginner

### Problem 1: Create a File

Write a program that creates:

```text
hello.txt
```

Write:

```text
I am learning C++ File Handling.
```

### Problem 2: Read a File

Read the contents of `hello.txt` and display them.

### Problem 3: Append Data

Create a file named:

```text
application.log
```

Append a new log entry every time the program executes.

### Problem 4: Count Lines

Read a text file and count the number of lines.

Hint:

```cpp
std::getline(file, line);
```

---

## 26. Level 2 — Intermediate

### Problem 5: Student Record Storage

Create a Student structure.

Requirements:

- Roll number.
- Name.
- Marks.

Store five student records in a file.

### Problem 6: Student Record Retrieval

Read all saved records and display them.

Validate input before constructing each object.

### Problem 7: File Statistics

Write a program that calculates:

- Total characters.
- Total words.
- Total lines.

Define clearly how your program treats whitespace and empty lines.

### Problem 8: Binary Integer Storage

Write an array of integers to a binary file.

Read the values back.

Verify that the expected number of bytes was successfully transferred.

---

## 27. Level 3 — Engineering Challenge 🔥

### Project: Persistent Student Management System

Build a small application that stores student information permanently.

Features:

1. Add student.
2. Display students.
3. Search by roll number.
4. Update marks.
5. Delete a student.
6. Save records to a file.
7. Load records during startup.
8. Validate malformed input.
9. Handle missing files.
10. Handle file operation errors.

### Suggested Project Structure

```text
StudentManagement/
|
|-- main.cpp
|-- Student.h
|-- Student.cpp
|-- FileManager.h
|-- FileManager.cpp
|
|-- data/
    |
    |-- students.txt
```

### Bonus Challenges

- Add a backup file.
- Introduce a file format version.
- Reject duplicate student IDs.
- Add a recovery strategy for malformed records.
- Implement a temporary-file save strategy.
- Compare text and binary storage.

### Difficulty Assessment

| Level | Expected Skill |
|---|---|
| Beginner | Read and write files |
| Intermediate | Parse and validate records |
| Engineering | Design persistent storage |

---

# 📝 PART N — AKTU EXAM PREPARATION

## 28. Important Short Questions

1. What is file handling?
2. Define stream in C++.
3. What is `ifstream`?
4. What is `ofstream`?
5. What is `fstream`?
6. What is the purpose of `close()`?
7. Explain `ios::app`.
8. Differentiate `ios::app` and `ios::ate`.
9. What is binary file handling?
10. What is `getline()`?
11. What is serialization?
12. What is deserialization?
13. Explain `seekg()` and `seekp()`.
14. What are stream state functions?

## 29. Important Long Questions

1. Explain file handling in C++ with suitable examples.
2. Discuss different file stream classes.
3. Explain file opening modes.
4. Explain reading and writing operations in text files.
5. Discuss binary file handling with examples.
6. Explain file positioning functions.
7. Differentiate text and binary files.
8. Explain serialization and deserialization.
9. Discuss error handling during file operations.
10. Design a program to store and retrieve student records.

## 30. Programming Questions

1. Write a program to create and write a text file.
2. Write a program to read a file line by line.
3. Write a program to append data to a file.
4. Count characters and lines in a file.
5. Demonstrate `ifstream`, `ofstream` and `fstream`.
6. Write and read integer data in binary format.
7. Create a student record persistence program.

---

# 🎤 PART O — INTERVIEW QUESTIONS

## 31. Test Your Understanding

**Q1. What is file handling?**

File handling is the process of creating, opening, reading, writing and closing files through a program.

**Q2. What is a stream?**

A stream represents a flow of data between a program and an input or output source.

**Q3. What is the difference between `ifstream` and `ofstream`?**

`ifstream` is primarily used for file input, while `ofstream` is primarily used for file output.

**Q4. What is the difference between `app` and `ate`?**

`app` forces output operations to the end of the file, whereas `ate` initially positions the stream at the end but permits repositioning.

**Q5. Why use `getline()`?**

It reads a complete line instead of stopping at whitespace.

**Q6. Why is `while (!file.eof())` problematic?**

EOF is generally set only after an attempted read reaches the end. The loop may therefore process stale or invalid data.

**Q7. What is binary file handling?**

It performs file operations in binary mode, treating data as bytes rather than applying text-mode transformations.

**Q8. What is serialization?**

Converting data into a representation suitable for storage or transmission.

**Q9. What is deserialization?**

Reconstructing data from a previously stored or transmitted representation.

**Q10. Can we directly serialize every C++ object using `write()`?**

No. Many objects contain pointers, internal state or implementation-specific representations. Portable serialization requires an explicit format.

**Q11. What is `seekg()`?**

It changes the input position of a stream.

**Q12. What is `tellp()`?**

It reports the current output position.

**Q13. Why should file operations be checked?**

Opening, reading, writing and closing can fail because of missing files, permissions, disk errors or malformed input.

**Q14. Why is RAII important in file handling?**

File streams automatically release associated resources when their objects are destroyed.

---

# 📌 32. Chapter Summary

| Concept | Purpose |
|---|---|
| File Handling | Persistent data operations |
| Stream | Data flow abstraction |
| `ifstream` | File input |
| `ofstream` | File output |
| `fstream` | File input and output |
| `ios::in` | Reading mode |
| `ios::out` | Writing mode |
| `ios::app` | Append output |
| `ios::ate` | Initially seek to end |
| `ios::binary` | Binary file mode |
| `getline()` | Read a line |
| `read()` | Read bytes |
| `write()` | Write bytes |
| `seekg()` | Change input position |
| `seekp()` | Change output position |
| Serialization | Convert data into a stored representation |
| Deserialization | Reconstruct data |

### Essential Engineering Principles

- Check whether a file opened successfully.
- Check read and write operations.
- Use RAII for file resources.
- Understand truncation and append behaviour.
- Validate input before constructing objects.
- Define serialization formats explicitly.
- Do not assume raw object memory is portable.
- Handle corrupted and incomplete records.
- Consider data integrity during updates.

---

# 🧠 33. Final Engineering Mindset

Yaar, ab tumhari programming understanding ek aur important stage par pahunch gayi hai. ❤️

Ab tak humne programs ke andar data create kiya, process kiya aur memory manage ki.

Aaj tumne seekha ki program apne data ko external storage mein preserve bhi kar sakta hai.

Ye ek major step hai because almost every useful application needs some form of persistence.

Imagine karo:

- Student Management System ko student records save karne hain.
- Android native application ko configuration preserve karni hai.
- A command-line tool ko logs maintain karne hain.
- A game ko player progress save karni hai.
- A system utility ko previous execution ki information read karni hai.

In sab applications mein persistent data handling important hai.

### Career Connection

File handling aur serialization useful hain:

- Systems programming.
- Android native applications.
- Configuration management.
- Logging systems.
- Data processing tools.
- Embedded applications.
- Game development.
- Database and storage engineering.

### Chapter Completion Checklist

- [ ] File handling understood.
- [ ] Streams understood.
- [ ] `ifstream` practised.
- [ ] `ofstream` practised.
- [ ] `fstream` practised.
- [ ] File opening modes understood.
- [ ] Text writing implemented.
- [ ] Text reading implemented.
- [ ] `getline()` practised.
- [ ] Stream state handling understood.
- [ ] File positioning understood.
- [ ] Binary reading and writing practised.
- [ ] Serialization and deserialization understood.
- [ ] Student Management System attempted.

---

# ⏭️ NEXT CHAPTER 37 — NAMESPACES, HEADER FILES & MULTI-FILE PROGRAMMING

Next chapter mein hum seekhenge ki real C++ projects ko multiple files aur logical modules mein kaise organise karte hain.

Topics:

- Namespaces.
- Namespace conflicts.
- Header files.
- Source files.
- Header guards.
- `#pragma once`.
- Declaration vs definition.
- Multiple translation units.
- Linking.
- Modular project architecture.
- Practical multi-file application.

**Chapter 36 taught you how to preserve application data. Chapter 37 will teach you how to organise a growing C++ codebase professionally.** 🚀
