# 🐍 Chapter 18 — File Handling

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 18 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Files, File Modes, Reading, Writing, Appending, File Pointers, Encoding, Binary Files & File Operations

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎🔥

Chapter 17 mein humne exception handling seekhi. Ab hum ek bahut important programming concept explore karenge: **File Handling**.

Imagine karo tum ek student management application bana rahe ho.

Application mein:

- Student names hain.
- Roll numbers hain.
- Marks hain.
- Attendance records hain.
- Examination results hain.

Ab application close hone ke baad bhi ye information available rehni chahiye.

Kya har baar program run hone par manually data enter karoge? 💀

Bilkul nahi!

Hum data ko files mein store karenge.

## By the End of This Chapter

You will understand:

- What is file handling?
- Why files are required.
- Types of files.
- Text files and binary files.
- File paths.
- Absolute and relative paths.
- Opening files using `open()`.
- File modes.
- Reading file contents.
- Writing data.
- Appending data.
- Closing files.
- `with` statement.
- File pointers.
- `seek()` and `tell()`.
- Reading and writing line by line.
- Encoding and decoding.
- UTF-8.
- File exceptions.
- File management using `pathlib`.
- Practical file-processing applications.

---

# 💾 2. What Is File Handling?

## 2.1 Understanding the Problem

Consider this program:

```python
student_name = "Aman"
student_marks = 90

print(student_name)
print(student_marks)
```

Output:

```text
Aman
90
```

Everything works perfectly.

Lekin program terminate hone ke baad variables ka runtime state normally available nahi rahega.

Next time program run karoge toh data dobara create karna padega.

Ye problem solve karne ke liye persistent storage use karte hain.

## 2.2 Definition

**File handling is the process of creating, opening, reading, writing, appending, and managing files through a programming language.**

Python built-in file operations provide karta hai.

Example:

```python
file = open("student.txt", "w")

file.write("Aman")

file.close()
```

Ab `"Aman"` text file mein store ho gaya.

Program terminate hone ke baad bhi file disk par available rahegi.

## 2.3 Why Is File Handling Required?

| Requirement | Example |
|---|---|
| Data persistence | Student records |
| Configuration | Application settings |
| Logging | Error logs |
| Data exchange | CSV and JSON files |
| Reports | Examination reports |
| Backup | Important documents |
| Automation | Processing multiple files |

### Industry Connection 🏢

Almost every software application kisi na kisi form mein persistent storage use karti hai.

Examples:

- Operating systems configuration files maintain karte hain.
- Applications logs generate karti hain.
- Development tools source files read aur write karte hain.
- Data processing systems CSV files process karte hain.
- Servers configuration files load karte hain.

**File handling is one of the foundations of practical software engineering.**

---

# 🧠 3. Understanding Files and Storage

Before coding, ek important concept samjho.

## 3.1 What Is a File?

A file is a named collection of data stored on a storage device.

Examples:

```text
student.txt
marks.csv
config.json
photo.png
report.pdf
```

Har file ka:

- Name.
- Extension (often).
- Content.
- Location.
- Metadata.

ho sakta hai.

Extension file format ka useful indicator hai, lekin sirf extension se actual file contents guarantee nahi hote.

## 3.2 File vs Variable

| Variable | File |
|---|---|
| Program ke runtime memory state ka part | Persistent storage par stored data |
| Usually execution ke context mein available | Program terminate hone ke baad bhi available |
| Directly file storage nahi hota | Data store kar sakti hai |
| Example: `name = "Aman"` | Example: `student.txt` |

## 3.3 File Handling Flow

```text
          Python Program
                |
                v
           open(file)
                |
                v
         File Object Created
                |
       ┌────────┼────────┐
       |        |        |
       v        v        v
      Read    Write    Append
       |        |        |
       └────────┼────────┘
                |
                v
           close(file)
                |
                v
         Data on Storage
```

Python file operations operating system ke file interfaces ke through perform karta hai.

---

# 📂 4. Types of Files

Programming mein commonly two broad categories discuss ki jaati hain:

1. Text Files.
2. Binary Files.

## 4.1 Text Files

Text files mein data characters ke form mein represent hota hai, jo kisi character encoding ke through bytes mein store kiya jata hai.

Examples:

```text
student.txt
notes.md
config.json
data.csv
```

Example content:

```text
Name: Aman
Age: 20
Course: CSE
```

Python text mode mein file read/write karte waqt decoding aur encoding operations handle karta hai.

## 4.2 Binary Files

Binary files mein data bytes ke form mein process hota hai.

Examples:

```text
image.png
audio.mp3
video.mp4
program.exe
archive.zip
```

Binary mode mein Python data ko bytes ke form mein read/write karta hai.

Example:

```python
file = open("image.png", "rb")

data = file.read()

print(type(data))

file.close()
```

Output:

```text
<class 'bytes'>
```

## 4.3 Text vs Binary Files

| Feature | Text File | Binary File |
|---|---|---|
| Data handling | Text characters | Bytes |
| Read mode | `r` | `rb` |
| Write mode | `w` | `wb` |
| Encoding | Applicable | Not automatically applied |
| Example | `.txt`, `.csv` | `.png`, `.mp3` |

### Important Concept

Binary ka matlab necessarily unreadable ya encrypted data nahi hota.

Binary file mein structured data, compressed data, images, executable instructions aur many other formats ho sakte hain.

---

# 📍 5. Understanding File Paths

Ab ek practical question.

Python ko kaise pata chalega ki file kahaan stored hai?

Example:

```python
open("student.txt", "r")
```

Python current execution context ke relative path ke according file locate karega.

Is location ko samajhne ke liye file paths important hain.

## 5.1 What Is a File Path?

A file path identifies the location of a file or directory in a filesystem.

Example:

```text
C:\Users\Aman\Documents\student.txt
```

Linux example:

```text
/home/aman/Documents/student.txt
```

## 5.2 Absolute Path

An absolute path filesystem ke root ya drive location se complete path specify karta hai.

Windows:

```text
C:\Users\Aman\Documents\student.txt
```

Linux:

```text
/home/aman/Documents/student.txt
```

Example:

```python
file = open(
    "C:/Users/Aman/Documents/student.txt",
    "r",
    encoding="utf-8"
)

file.close()
```

Windows par Python strings mein backslashes escape sequences introduce kar sakte hain.

Alternative:

```python
path = r"C:\Users\Aman\Documents\student.txt"
```

Raw string convenient option hai.

## 5.3 Relative Path

Relative path current working directory ke reference mein specify hota hai.

Suppose structure:

```text
python_project/
│
├── main.py
│
└── data/
    └── student.txt
```

Relative path:

```python
file = open("data/student.txt", "r", encoding="utf-8")
```

## 5.4 Current Working Directory

Python ka `os` module current working directory display kar sakta hai.

```python
import os

print(os.getcwd())
```

Output example:

```text
H:\python_project
```

Important:

**Current working directory aur Python script ki directory necessarily same nahi hoti.**

Ye distinction file-related bugs ka common reason hai.

---

# 🔓 6. Opening Files Using open()

Ab actual file handling start karte hain! 💻🔥

Python ka built-in `open()` function file open karne ke liye use hota hai.

## 6.1 Syntax

```python
open(file, mode="r", encoding=None)
```

Conceptually important parameters:

| Parameter | Purpose |
|---|---|
| `file` | File path |
| `mode` | Operation mode |
| `encoding` | Text encoding |
| `newline` | Text newline handling |
| `errors` | Encoding/decoding error handling |

Additional parameters bhi available hain.

## 6.2 Basic Example

```python
file = open("student.txt", "r", encoding="utf-8")

print(file.read())

file.close()
```

Yahan:

- `open()` file open karta hai.
- `"r"` reading mode specify karta hai.
- `read()` content read karta hai.
- `close()` file object close karta hai.

## 6.3 What Is a File Object?

`open()` function ek file object return karta hai.

Example:

```python
file = open("student.txt", "w", encoding="utf-8")

print(type(file))

file.close()
```

Output:

```text
<class '_io.TextIOWrapper'>
```

Text mode mein commonly `TextIOWrapper` object return hota hai.

Binary mode mein different file object type mil sakta hai.

---

# 🎛️ 7. Understanding File Modes

File mode determine karta hai ki file par kaunsa operation perform hoga.

Ye chapter ka most important examination topic hai! 📚🔥

## 7.1 Common File Modes

| Mode | Meaning |
|---|---|
| `r` | Read |
| `w` | Write |
| `a` | Append |
| `x` | Exclusive creation |
| `t` | Text mode |
| `b` | Binary mode |
| `r+` | Read and write |
| `w+` | Write and read |
| `a+` | Append and read |

## 7.2 Read Mode — `r`

```python
file = open("student.txt", "r", encoding="utf-8")
```

Purpose:

Existing file read karna.

Important:

- File exist honi chahiye.
- Missing file par `FileNotFoundError` raise hota hai.
- Existing content modify nahi hota merely by opening in read mode.

## 7.3 Write Mode — `w`

```python
file = open("student.txt", "w", encoding="utf-8")
```

Purpose:

File mein new content write karna.

Important:

- File missing hai toh create ho sakti hai.
- File already exist karti hai toh existing content truncate ho jata hai.
- Existing data overwrite ho sakta hai.

⚠️ Bhai, ye mode carefully use karna!

## 7.4 Append Mode — `a`

```python
file = open("student.txt", "a", encoding="utf-8")
```

Purpose:

Existing file ke end mein new data add karna.

Important:

- File missing hai toh create ho sakti hai.
- Existing content normally preserve hota hai.
- New writes end par append hoti hain.

## 7.5 Exclusive Creation — `x`

```python
file = open("student.txt", "x", encoding="utf-8")
```

Purpose:

New file exclusively create karna.

Important:

- File already exist karti hai toh `FileExistsError` raise hota hai.
- Existing file accidentally overwrite nahi hoti.

## 7.6 Binary Modes

Examples:

```python
open("image.png", "rb")
open("backup.bin", "wb")
open("archive.bin", "ab")
```

`b` binary mode indicate karta hai.

## 7.7 Combined Modes

Example:

```python
file = open("student.txt", "r+", encoding="utf-8")
```

`r+` reading aur writing allow karta hai, but file existing honi chahiye.

Important difference:

| Mode | Existing Content |
|---|---|
| `r+` | Preserved initially |
| `w+` | Truncated |
| `a+` | Preserved; writes append |

`a+` mein reads aur writes ke liye file position handling carefully karni padti hai.

---

# 📖 8. Reading Files

Ab maan lo file mein content already stored hai.

Python us content ko read kaise karega?

Three important methods:

- `read()`
- `readline()`
- `readlines()`

## 8.1 read() Method

`read()` file ka content read karta hai.

Example:

```python
file = open("student.txt", "r", encoding="utf-8")

content = file.read()

print(content)

file.close()
```

Suppose file content:

```text
Aman
Rahul
Sneha
```

Output:

```text
Aman
Rahul
Sneha
```

## 8.2 Reading a Specific Number of Characters

```python
file = open("student.txt", "r", encoding="utf-8")

content = file.read(4)

print(content)

file.close()
```

Agar starting content `"Aman Singh"` hai:

Output:

```text
Aman
```

Text mode mein `read(size)` characters read karta hai, bytes nahi.

Binary mode mein size bytes represent karta hai.

## 8.3 readline() Method

`readline()` ek line read karta hai.

Example:

```python
file = open("student.txt", "r", encoding="utf-8")

line = file.readline()

print(line)

file.close()
```

Agar file:

```text
Aman
Rahul
Sneha
```

Output:

```text
Aman
```

Generally returned line mein newline character `\n` bhi ho sakta hai.

## 8.4 Reading Multiple Lines

```python
file = open("student.txt", "r", encoding="utf-8")

print(file.readline())
print(file.readline())
print(file.readline())

file.close()
```

Output:

```text
Aman
Rahul
Sneha
```

## 8.5 readlines() Method

`readlines()` remaining lines ko list mein return karta hai.

```python
file = open("student.txt", "r", encoding="utf-8")

lines = file.readlines()

print(lines)

file.close()
```

Output:

```python
['Aman\n', 'Rahul\n', 'Sneha']
```

Actual newline representation file contents par depend karegi.

## 8.6 Reading Using a Loop

Large ya line-oriented text files process karne ke liye iteration useful hai.

```python
file = open("student.txt", "r", encoding="utf-8")

for line in file:
    print(line.strip())

file.close()
```

Output:

```text
Aman
Rahul
Sneha
```

### Comparison

| Method | Purpose |
|---|---|
| `read()` | Read entire remaining content or specified size |
| `readline()` | Read one line |
| `readlines()` | Read remaining lines into a list |
| `for line in file` | Iterate line by line |

### Engineering Insight

Bahut large files ke liye `read()` ya `readlines()` se poori file memory mein load karna expensive ho sakta hai.

Line-by-line iteration generally more memory-efficient approach hai.

---

# ✍️ 9. Writing Files

Ab hum file mein data store karenge.

Python ka `write()` method data write karne ke liye use hota hai.

## 9.1 write() Method

Example:

```python
file = open("student.txt", "w", encoding="utf-8")

file.write("Aman Singh")

file.close()
```

Ab `student.txt` ke andar:

```text
Aman Singh
```

store ho jayega.

## 9.2 Writing Multiple Lines

```python
file = open("student.txt", "w", encoding="utf-8")

file.write("Aman\n")
file.write("Rahul\n")
file.write("Sneha\n")

file.close()
```

File content:

```text
Aman
Rahul
Sneha
```

`\n` newline character represent karta hai.

## 9.3 write() Returns a Value

```python
file = open("student.txt", "w", encoding="utf-8")

count = file.write("Python Programming")

print(count)

file.close()
```

Output:

```text
18
```

Text mode mein `write()` written characters ki count return karta hai.

Binary mode mein written bytes ki count return hoti hai.

## 9.4 writelines() Method

`writelines()` iterable of strings ko file mein write karta hai.

```python
file = open("student.txt", "w", encoding="utf-8")

students = [
    "Aman\n",
    "Rahul\n",
    "Sneha\n"
]

file.writelines(students)

file.close()
```

Important:

`writelines()` automatically newline characters add nahi karta.

Agar separate lines chahiye toh strings mein `\n` include karo.

---

# ➕ 10. Appending Data to Files

Suppose file mein already students stored hain.

```text
Aman
Rahul
```

Ab Sneha add karni hai without deleting previous content.

Use append mode.

```python
file = open("student.txt", "a", encoding="utf-8")

file.write("\nSneha")

file.close()
```

Updated content:

```text
Aman
Rahul
Sneha
```

## 10.1 Practical Example — Attendance Records

```python
file = open("attendance.txt", "a", encoding="utf-8")

student = input("Enter student name: ")

file.write(student + " - Present\n")

file.close()
```

Each execution new record append karega.

### Important Difference

```python
open("attendance.txt", "w")
```

Existing content truncate kar sakta hai.

While:

```python
open("attendance.txt", "a")
```

Existing content preserve karke end par writes append karta hai.

**Production applications mein data loss avoid karne ke liye correct file mode select karna extremely important hai.**

---

# 🔒 11. Closing Files

Ab ek important question:

File open karne ke baad close karna kyun zaroori hai?

## 11.1 What Is close()?

`close()` file object ko close karta hai.

Example:

```python
file = open("student.txt", "r", encoding="utf-8")

content = file.read()

file.close()
```

## 11.2 Why Close Files?

- Operating system resources release hote hain.
- File handles unnecessarily open nahi rehte.
- Buffered data properly flush ho sakta hai.
- Other processes ke saath resource conflicts reduce ho sakte hain.

## 11.3 Checking File Status

```python
file = open("student.txt", "r", encoding="utf-8")

print(file.closed)

file.close()

print(file.closed)
```

Output:

```text
False
True
```

### Important

Python garbage collection par rely karke file closing manage karna good programming practice nahi hai.

Explicit cleanup ya context manager use karo.

---

# ⭐ 12. The with Statement — Professional File Handling

Ab bhai, ye concept bahut important hai! 🔥

Har baar:

```python
file = open(...)
```

Aur manually:

```python
file.close()
```

likhna tedious ho sakta hai.

Agar exception aa gayi toh?

File close karna miss ho sakta hai.

Python ka `with` statement context management provide karta hai.

## 12.1 Syntax

```python
with open("student.txt", "r", encoding="utf-8") as file:

    content = file.read()

    print(content)
```

File context se exit karte waqt automatically close ho jaati hai.

## 12.2 Why Is with Better?

Compare:

### Without with

```python
file = open("student.txt", "r", encoding="utf-8")

try:
    content = file.read()
    print(content)

finally:
    file.close()
```

### With with

```python
with open("student.txt", "r", encoding="utf-8") as file:

    content = file.read()

    print(content)
```

Second approach cleaner hai.

## 12.3 How Does It Work?

Context manager protocol ke through `with` statement resource management perform karta hai.

File context manager:

- Entry par file open karta hai.
- Block execute hota hai.
- Exit par file close karta hai.

Even if an exception occurs inside the block, the file context manager closes the file.

## 12.4 Writing Using with

```python
with open("student.txt", "w", encoding="utf-8") as file:

    file.write("Aman\n")
    file.write("Python Developer\n")
```

## 12.5 Appending Using with

```python
with open("student.txt", "a", encoding="utf-8") as file:

    file.write("New Student\n")
```

### Golden Rule 🏆

**Prefer `with open(...)` for normal file operations.**

Professional Python code mein ye standard practice hai.

---

# 📍 13. Understanding File Pointers

Ab ek interesting concept!

Jab file read karte ho, Python ko kaise pata hota hai ki next character kahaan se read karna hai?

File object current position maintain karta hai.

Isse commonly file pointer ya file position kaha jata hai.

## 13.1 What Is a File Pointer?

A file pointer represents the current position used by file operations.

Example file:

```text
PYTHON
```

Initial position:

```text
| P Y T H O N
  ^
```

After reading two characters:

```text
P Y | T H O N
      ^
```

Next read current position se continue karega.

## 13.2 tell() Method

`tell()` current file position return karta hai.

Example:

```python
with open("student.txt", "r", encoding="utf-8") as file:

    print(file.tell())

    data = file.read(4)

    print(data)

    print(file.tell())
```

Suppose content:

```text
Python Programming
```

Typical output:

```text
0
Pyth
4
```

Text files mein `tell()` ka returned value opaque position marker ki tarah treat karna best hai; ise universally character count samajhna correct nahi.

## 13.3 seek() Method

`seek()` file position change karne ke liye use hota hai.

Syntax:

```python
file.seek(offset, whence)
```

Important values:

| whence | Meaning |
|---|---|
| `0` | Beginning of file |
| `1` | Current position |
| `2` | End of file |

Example:

```python
with open("student.txt", "r", encoding="utf-8") as file:

    print(file.read(4))

    file.seek(0)

    print(file.read(4))
```

Output:

```text
Pyth
Pyth
```

`seek(0)` beginning par return kar gaya.

### Important Technical Detail

Text mode mein arbitrary byte offsets use karna safe nahi hota. Text streams mein `seek()` ke supported positions more restricted hote hain; `seek(0)` and previously returned `tell()` positions are common safe patterns.

Binary files mein offsets bytes ke basis par handle kiye jaate hain.

---

# 🔤 14. Character Encoding

Ab ek bahut important topic!

Suppose file mein English text hai:

```text
Hello Python
```

Sab fine.

Lekin Hindi text store karna hai:

```text
नमस्ते दुनिया
```

Computer characters ko directly magical way mein store nahi karta.

Text ko bytes mein represent karne ke liye character encoding use hoti hai.

## 14.1 What Is Character Encoding?

**Character encoding is a system that maps characters to byte representations.**

Example:

```text
Text Characters
       |
       v
Character Encoding
       |
       v
      Bytes
       |
       v
File Storage
```

Reading ke time reverse process hota hai:

```text
Bytes
  |
  v
Decoding
  |
  v
Text Characters
```

## 14.2 UTF-8

UTF-8 widely used Unicode encoding hai.

Python mein explicitly use karna recommended hai:

```python
with open("student.txt", "w", encoding="utf-8") as file:

    file.write("नमस्ते दुनिया")
    file.write("\n")
    file.write("Hello Python")
```

Read:

```python
with open("student.txt", "r", encoding="utf-8") as file:

    content = file.read()

    print(content)
```

Output:

```text
नमस्ते दुनिया
Hello Python
```

## 14.3 Encoding Errors

Agar file wrong encoding ke saath read karoge toh decoding error aa sakta hai.

Example:

```python
with open("student.txt", "r", encoding="ascii") as file:

    print(file.read())
```

Agar file mein non-ASCII characters hain, toh:

```text
UnicodeDecodeError
```

raise ho sakta hai.

## 14.4 Why Explicit Encoding Matters

Different systems ke default encodings different ho sakte hain.

Explicit encoding use karne se portability aur predictability improve hoti hai.

Recommended:

```python
open("student.txt", "r", encoding="utf-8")
```

---

# 🧱 15. Binary File Handling

Ab text files samajh aa gayi.

Lekin images, audio aur other binary data kaise handle karenge?

Binary mode use karke.

## 15.1 Reading Binary Files

```python
with open("image.png", "rb") as file:

    data = file.read()

    print(type(data))
    print(len(data))
```

Output:

```text
<class 'bytes'>
```

## 15.2 Writing Binary Files

```python
data = b"Python Binary Data"

with open("data.bin", "wb") as file:

    file.write(data)
```

Yahan:

```python
b"Python Binary Data"
```

bytes literal hai.

## 15.3 Copying Binary Files

```python
with open("source.bin", "rb") as source:

    with open("destination.bin", "wb") as destination:

        while True:

            chunk = source.read(4096)

            if not chunk:
                break

            destination.write(chunk)
```

### How Does This Work?

- Source file binary mode mein open hui.
- 4096-byte chunks read hue.
- Empty chunk means end of file.
- Each chunk destination mein write hua.

### Why Chunk-Based Reading?

Large files ko entirely memory mein load karne ki requirement avoid hoti hai.

Ye approach large file copying ke liye useful hai.

Python standard library mein `shutil.copyfile()` jaise higher-level utilities bhi available hain.

---

# 📄 16. Reading and Processing Files Line by Line

Ab ek practical problem.

Suppose file mein 10,000 student records hain.

Har record ko process karna hai.

File ko complete memory mein load karna necessary nahi.

Example:

```python
with open("students.txt", "r", encoding="utf-8") as file:

    for line_number, line in enumerate(file, start=1):

        student_name = line.strip()

        print(line_number, student_name)
```

File:

```text
Aman
Rahul
Sneha
```

Output:

```text
1 Aman
2 Rahul
3 Sneha
```

## 16.1 Why Use strip()?

File lines mein newline characters ho sakte hain.

```python
line.strip()
```

Leading/trailing whitespace remove karta hai.

Careful:

`strip()` spaces aur other whitespace characters bhi remove karta hai. Agar original formatting preserve karni ho toh blindly use mat karo.

## 16.2 Counting Lines

```python
count = 0

with open("students.txt", "r", encoding="utf-8") as file:

    for line in file:
        count += 1

print("Total records:", count)
```

## 16.3 Searching in a File

```python
search_name = "Aman"

with open("students.txt", "r", encoding="utf-8") as file:

    for line_number, line in enumerate(file, start=1):

        if search_name.lower() in line.lower():

            print("Found at line:", line_number)
```

Ye basic text search implementation hai.

Large-scale searching ke liye more specialised indexing and search approaches useful ho sakte hain.

---

# 🛠️ 17. File Operations Using pathlib

Python standard library mein `pathlib` module modern filesystem path handling provide karta hai.

Abhi tak hum paths ko strings ki tarah use kar rahe the.

`pathlib` se paths ko objects ki tarah handle kar sakte hain.

## 17.1 Creating a Path

```python
from pathlib import Path

file_path = Path("student.txt")

print(file_path)
```

## 17.2 Checking File Existence

```python
from pathlib import Path

file_path = Path("student.txt")

print(file_path.exists())
```

## 17.3 Checking File or Directory

```python
print(file_path.is_file())
print(file_path.is_dir())
```

## 17.4 Reading Text

```python
from pathlib import Path

file_path = Path("student.txt")

content = file_path.read_text(encoding="utf-8")

print(content)
```

## 17.5 Writing Text

```python
from pathlib import Path

file_path = Path("student.txt")

file_path.write_text(
    "Python Programming",
    encoding="utf-8"
)
```

## 17.6 Creating Directories

```python
from pathlib import Path

folder = Path("reports")

folder.mkdir(exist_ok=True)
```

Nested directories:

```python
folder.mkdir(parents=True, exist_ok=True)
```

## 17.7 Joining Paths

```python
from pathlib import Path

folder = Path("data")

file_path = folder / "student.txt"

print(file_path)
```

`/` operator path components combine karta hai.

### Industry Recommendation

New Python applications mein filesystem paths handle karne ke liye `pathlib` often cleaner approach hoti hai.

---

# ⚠️ 18. File Handling Exceptions

File operations mein unexpected errors common hain.

Chapter 17 mein humne exception handling seekhi thi.

Ab us knowledge ko apply karenge.

## 18.1 FileNotFoundError

```python
try:

    with open("missing.txt", "r", encoding="utf-8") as file:

        print(file.read())

except FileNotFoundError:

    print("File does not exist.")
```

## 18.2 PermissionError

```python
try:

    with open("protected.txt", "r", encoding="utf-8") as file:

        print(file.read())

except PermissionError:

    print("Permission denied.")
```

## 18.3 IsADirectoryError

Agar directory ko normal file ki tarah open karne ki attempt karoge, toh appropriate conditions mein `IsADirectoryError` raise ho sakta hai.

## 18.4 UnicodeDecodeError

Wrong text encoding use karne par decoding error aa sakta hai.

```python
try:

    with open("student.txt", "r", encoding="ascii") as file:

        print(file.read())

except UnicodeDecodeError:

    print("Unable to decode file using ASCII.")
```

## 18.5 Safe File Reading

```python
def read_file(path):

    try:

        with open(path, "r", encoding="utf-8") as file:

            return file.read()

    except FileNotFoundError:

        print("File not found.")

    except PermissionError:

        print("Permission denied.")

    except UnicodeDecodeError:

        print("Invalid text encoding.")

    return None
```

### Engineering Advice

Specific exceptions handle karo aur unexpected failures ko silently ignore mat karo.

---

# 🏢 19. Industry Reality Check — Student Record Storage System

Ab ek realistic engineering simulation! 😂🔥

**Scenario: Hypothetical Student Management Application**

Imagine karo tum ek application bana rahe ho jo student records maintain karti hai.

Requirements:

- Student registration.
- Record storage.
- Record retrieval.
- Attendance updates.
- Report generation.

Abhi database integration available nahi hai.

Prototype ke liye text file use karenge.

## Step 1 — Project Structure

```text
student_app/
│
├── main.py
├── student.py
└── students.txt
```

## Step 2 — student.py

```python
def create_student(name, roll_number, marks):

    if not name.strip():
        raise ValueError("Student name is required.")

    if not roll_number.strip():
        raise ValueError("Roll number is required.")

    if not 0 <= marks <= 100:
        raise ValueError("Marks must be between 0 and 100.")

    return {
        "name": name.strip(),
        "roll_number": roll_number.strip(),
        "marks": marks
    }
```

## Step 3 — Saving Records

```python
def save_student(student):

    record = (
        f"{student['name']},"
        f"{student['roll_number']},"
        f"{student['marks']}\n"
    )

    with open("students.txt", "a", encoding="utf-8") as file:

        file.write(record)
```

## Step 4 — Reading Records

```python
def read_students():

    try:

        with open("students.txt", "r", encoding="utf-8") as file:

            for line in file:

                print(line.strip())

    except FileNotFoundError:

        print("No student records found.")
```

## Step 5 — Application

```python
from student import create_student, save_student, read_students


def main():

    student = create_student(
        "Aman",
        "CSE101",
        90
    )

    save_student(student)

    print("Student saved successfully!")

    print("\nStudent Records:")

    read_students()


if __name__ == "__main__":
    main()
```

## Step 6 — Expected Output

```text
Student saved successfully!

Student Records:
Aman,CSE101,90
```

## Step 7 — Production Limitations

Bhai, ab important engineering discussion! 🧠

Ye prototype educational purpose ke liye useful hai, lekin production-ready database replacement nahi hai.

Problems:

| Problem | Possible Solution |
|---|---|
| Duplicate roll numbers | Uniqueness validation |
| Concurrent writes | Database or file locking strategy |
| Data corruption | Transactional storage |
| Difficult searching | Indexed database |
| Unstructured records | CSV/JSON schema or database |
| Partial writes | Robust persistence strategy |
| Sensitive information | Access control and encryption where appropriate |

### Industry Lesson

Files small applications, configuration, logs aur data exchange ke liye useful hain.

Lekin complex concurrent applications mein database systems often better choice hote hain.

**Storage technology requirements ke according select hoti hai, habit ke according nahi.**

---

# 🧪 20. Practical Programming Laboratory

Ab hands-on practice! 💻🔥

## Lab 1 — Create and Read a File

Program banao jo:

1. `student.txt` create kare.
2. Student name write kare.
3. File read kare.
4. Content display kare.

## Lab 2 — Append Records

Student names ko append mode mein store karo.

Har execution par new name add hona chahiye.

## Lab 3 — Count Characters

File read karke total characters count karo.

Newline characters include karne hain ya nahi, clearly define karo.

## Lab 4 — Count Words

Text file mein total words count karo.

Hint:

```python
text.split()
```

## Lab 5 — Count Lines

File mein total lines count karo.

## Lab 6 — Search a Word

User se search word lo.

File mein uski occurrence identify karo.

## Lab 7 — Copy a Binary File

Ek binary file ko another file mein copy karo.

Chunk-based reading use karo.

## Lab 8 — Student Record System

Features:

- Add student.
- Display students.
- Search student.
- Append records.
- Handle missing files.

## Lab 9 — Log File Generator

Application ke operations ko `application.log` mein store karo.

Example:

```text
Application started
Student added
Report generated
Application closed
```

## Lab 10 — File Statistics Tool

Program banao jo calculate kare:

- Total lines.
- Total words.
- Total characters.
- File size.

---

# ⚠️ 21. Common Mistakes and Debugging

## Mistake 1 — Forgetting to Close Files

Avoid:

```python
file = open("student.txt", "r")
```

without cleanup.

Prefer:

```python
with open("student.txt", "r", encoding="utf-8") as file:
    content = file.read()
```

## Mistake 2 — Using Write Mode Accidentally

Dangerous:

```python
open("students.txt", "w")
```

Existing content truncate ho sakta hai.

Append required hai toh:

```python
open("students.txt", "a")
```

use karo.

## Mistake 3 — Reading a Missing File

```python
with open("missing.txt", "r") as file:
    print(file.read())
```

File missing hui toh exception raise hogi.

Handle `FileNotFoundError`.

## Mistake 4 — Forgetting Encoding

Prefer:

```python
open("student.txt", "r", encoding="utf-8")
```

## Mistake 5 — Expecting writelines() to Add Newlines

Incorrect assumption:

```python
file.writelines(["Aman", "Rahul"])
```

Output may become:

```text
AmanRahul
```

Correct:

```python
file.writelines(["Aman\n", "Rahul\n"])
```

## Mistake 6 — Confusing Working Directory and Script Directory

Current working directory inspect karo:

```python
import os

print(os.getcwd())
```

## Mistake 7 — Loading Huge Files Completely

Avoid unnecessarily:

```python
content = file.read()
```

For large text files, iterate line by line where appropriate.

## Mistake 8 — Incorrect File Pointer Assumptions

Text-mode file positions ko simple character offsets samajhkar arbitrary `seek()` operations mat karo.

Use valid positions returned by `tell()` or seek to the beginning.

---

# 🎓 22. AKTU Examination Preparation

Exam preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define file handling.
2. What is a file?
3. Differentiate text and binary files.
4. What is a file path?
5. Differentiate absolute and relative paths.
6. Explain the `open()` function.
7. What are file modes?
8. What is the difference between `r` and `w`?
9. What is append mode?
10. Explain `read()` method.
11. Explain `readline()` method.
12. Explain `readlines()` method.
13. What is `write()`?
14. What is `writelines()`?
15. Why is `close()` required?
16. Explain the `with` statement.
17. What is a file pointer?
18. Explain `seek()` and `tell()`.
19. What is UTF-8?
20. What is binary mode?

## Important Long Answer Questions

1. Explain file handling in Python with suitable examples.
2. Explain different file opening modes.
3. Explain reading methods with examples.
4. Explain writing and appending operations.
5. Differentiate text and binary file handling.
6. Explain the use of `with` statement.
7. Explain file pointers and their operations.
8. Explain character encoding and UTF-8.
9. Explain exception handling during file operations.
10. Explain file processing using loops.

## Important Programming Questions

1. Write a program to create and write a text file.
2. Write a program to read a file.
3. Write a program to append data.
4. Write a program to count words in a file.
5. Write a program to count lines and characters.
6. Write a program to copy one file into another.
7. Write a program to search a word in a file.
8. Write a program to handle `FileNotFoundError`.
9. Write a program demonstrating `seek()` and `tell()`.
10. Write a program to read and write binary files.

---

# 🎤 23. Interview Preparation

### Q1. What is file handling?

File handling is the process of creating, reading, writing, appending and managing files using programming operations.

### Q2. What does open() return?

It returns a file object that provides methods for interacting with the opened file.

### Q3. What is the difference between `r` and `w`?

`r` opens an existing file for reading, whereas `w` opens a file for writing and truncates existing content.

### Q4. What is the difference between `w` and `a`?

`w` truncates existing content, while `a` preserves existing content and appends new writes.

### Q5. What is the difference between read() and readline()?

`read()` reads the requested amount of remaining content, whereas `readline()` reads one line.

### Q6. What is the difference between readlines() and line iteration?

`readlines()` loads remaining lines into a list, whereas iteration processes lines one at a time.

### Q7. Why is with preferred?

It automatically manages the file resource and closes the file when leaving the context.

### Q8. What does tell() do?

It returns the current file position marker.

### Q9. What does seek() do?

It changes the file position according to the specified offset and reference point.

### Q10. What is UTF-8?

UTF-8 is a Unicode character encoding that represents text using one to four bytes per Unicode code point.

### Q11. What is the difference between text and binary mode?

Text mode performs character encoding and decoding, while binary mode works directly with bytes.

### Q12. What is FileNotFoundError?

It is an exception raised when an operation requiring a file cannot find the specified file.

---

# 🧩 24. Knowledge Check — MCQs

**Q1. Which function opens a file in Python?**

A. `file()`  
B. `open()`  
C. `read()`  
D. `create()`

**Q2. Which mode is used for reading a file?**

A. `w`  
B. `a`  
C. `r`  
D. `x`

**Q3. Which mode truncates an existing file?**

A. `r`  
B. `w`  
C. `a`  
D. `x`

**Q4. Which mode appends data?**

A. `r`  
B. `w`  
C. `a`  
D. `rb`

**Q5. Which method reads one line?**

A. `read()`  
B. `readline()`  
C. `readlines()`  
D. `write()`

**Q6. Which method returns remaining lines as a list?**

A. `read()`  
B. `readline()`  
C. `readlines()`  
D. `tell()`

**Q7. Which statement automatically manages file closing?**

A. `if`  
B. `for`  
C. `with`  
D. `import`

**Q8. Which method returns the current file position marker?**

A. `seek()`  
B. `tell()`  
C. `read()`  
D. `close()`

**Q9. Which mode is used for reading binary data?**

A. `r`  
B. `w`  
C. `rb`  
D. `rt`

**Q10. Which exception is raised when a required file does not exist?**

A. `ValueError`  
B. `IndexError`  
C. `FileNotFoundError`  
D. `TypeError`

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | B |
| Q4 | C |
| Q5 | B |
| Q6 | C |
| Q7 | C |
| Q8 | B |
| Q9 | C |
| Q10 | C |

---

# 🚀 25. Engineering Challenges

Ab independent engineering practice! 🧠🔥

## Challenge 1 — Personal Diary Application

Build a program that:

- Accepts diary entries.
- Stores entries in a text file.
- Displays previous entries.
- Appends new entries.

## Challenge 2 — Student Record Manager

Implement:

- Add record.
- Search record.
- Display records.
- Count records.

## Challenge 3 — File Analyzer

Create a tool that calculates:

- Lines.
- Words.
- Characters.
- File size.

## Challenge 4 — Log Analyzer

Read an application log file.

Count:

- INFO entries.
- WARNING entries.
- ERROR entries.

## Challenge 5 — Binary File Copier

Copy large binary files using chunks.

Measure the copied file size and verify that source and destination contents match.

## Challenge 6 — Configuration File Manager

Create a simple text-based configuration manager.

Support:

- Reading configuration.
- Updating values.
- Handling missing files.
- Handling invalid content.

## Challenge 7 — Reliable File Processor

Build an application that processes multiple input files and records failures without silently ignoring them.

---

# 🏁 26. Chapter Mastery Checklist

Before moving to Chapter 19, confirm that you can:

- [ ] Explain file handling.
- [ ] Differentiate text and binary files.
- [ ] Understand file paths.
- [ ] Differentiate absolute and relative paths.
- [ ] Use `open()`.
- [ ] Understand file modes.
- [ ] Read files using `read()`.
- [ ] Read lines using `readline()`.
- [ ] Read multiple lines using `readlines()`.
- [ ] Iterate over files.
- [ ] Write data using `write()`.
- [ ] Write multiple strings using `writelines()`.
- [ ] Append records.
- [ ] Close files correctly.
- [ ] Use the `with` statement.
- [ ] Understand file pointers.
- [ ] Use `seek()` and `tell()`.
- [ ] Understand UTF-8.
- [ ] Read and write binary files.
- [ ] Handle file-related exceptions.
- [ ] Use `pathlib`.
- [ ] Process files efficiently.

---

# 🔗 27. References & Further Learning

1. [Python Official Documentation — Reading and Writing Files](https://docs.python.org/3/tutorial/inputoutput.html#reading-and-writing-files)
2. [Python Official Documentation — open()](https://docs.python.org/3/library/functions.html#open)
3. [Python Official Documentation — File Objects](https://docs.python.org/3/glossary.html#term-file-object)
4. [Python Official Documentation — pathlib](https://docs.python.org/3/library/pathlib.html)
5. [Python Official Documentation — Unicode HOWTO](https://docs.python.org/3/howto/unicode.html)
6. [Python Official Documentation — shutil](https://docs.python.org/3/library/shutil.html)

---

# 🎉 Chapter 18 Complete!

BHAIIII! 😂🔥

Aaj humne Python programs ko persistent storage ke saath interact karna sikha.

Quick revision:

| Concept | Purpose |
|---|---|
| `open()` | File open karna |
| `r` | Reading |
| `w` | Writing and truncation |
| `a` | Appending |
| `x` | Exclusive creation |
| `read()` | Content read karna |
| `readline()` | Single line read karna |
| `readlines()` | Lines as list |
| `write()` | Content write karna |
| `writelines()` | Iterable of strings write karna |
| `close()` | File close karna |
| `with` | Automatic resource management |
| `tell()` | Current position marker |
| `seek()` | File position change karna |
| `UTF-8` | Text encoding |
| `rb` / `wb` | Binary reading/writing |
| `pathlib` | Modern filesystem path handling |

## 🧠 Today's Engineering Takeaway

**A program processes data. Persistent storage allows that data to survive beyond a single execution.**

File handling is a foundational skill for:

- Automation.
- Backend development.
- Operating system tools.
- Data processing.
- Configuration management.
- Logging.
- Software engineering.

Aur ek baat yaad rakhna...

`w` mode se pehle do baar sochna. Warna purana data gaya toh director nahi, tum khud responsible hoge! 😂💀

---

# ⏭️ Coming Next: Chapter 19 — Advanced File Operations & Context Managers

Next chapter mein hum file handling ko next level par le jayenge.

Topics:

- File metadata.
- File size.
- File permissions.
- Directory traversal.
- Creating and deleting files.
- Renaming and moving files.
- Temporary files.
- Context manager internals.
- `__enter__()` and `__exit__()`.
- Custom context managers.
- `contextlib`.
- Safe resource management.
- Practical filesystem automation.

Abhi tak humne files read aur write karna seekha.

Next chapter mein hum filesystem ko professionally manage karna seekhenge! 🗂️🔥

**Keep coding, keep experimenting, and never let your data disappear because of a careless file mode!** ❤️🐍
