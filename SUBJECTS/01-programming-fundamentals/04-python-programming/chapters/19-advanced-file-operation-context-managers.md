# 🐍 Chapter 19 — Advanced File Operations & Context Managers

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 19 of 42  
> **Level:** Intermediate → Professional Foundations  
> **Focus:** Filesystem Management, Metadata, Directories, File Permissions, Temporary Files, Context Managers & Resource Management

---

# 🎯 1. Learning Objectives

Welcome back, Python engineers! 😂🔥

Pichhle chapter mein humne file handling ke fundamentals cover kiye:

- `open()`
- `read()`
- `write()`
- `append()`
- File modes.
- Binary files.
- File pointers.
- Encoding.
- `pathlib`.

Ab next level par jaana hai.

Socho tumhare paas ek project directory hai:

```text
my_project/
│
├── main.py
├── config.json
├── logs/
│   ├── application.log
│   └── error.log
│
├── data/
│   ├── students.csv
│   └── backup.csv
│
└── reports/
    └── result.txt
```

Ab application ko:

1. Files identify karni hain.
2. File size check karni hai.
3. Directories create karni hain.
4. Files rename karni hain.
5. Files move karni hain.
6. Old files delete karni hain.
7. Temporary files manage karni hain.
8. Resources safely release karne hain.

Ye sab filesystem management ke parts hain.

## By the End of This Chapter

You will understand:

- File metadata.
- File size and timestamps.
- File permissions.
- Filesystem operations using `pathlib`.
- Creating and deleting directories.
- Renaming and moving files.
- Directory traversal.
- Recursive directory scanning.
- File filtering using glob patterns.
- Temporary files and directories.
- Context manager internals.
- `__enter__()` and `__exit__()`.
- Custom context managers.
- Class-based context managers.
- Generator-based context managers.
- `contextlib`.
- Exception-safe resource management.
- Atomic file replacement fundamentals.
- Practical filesystem automation.

---

# 🧠 2. Understanding Filesystem Management

## 2.1 What Is a Filesystem?

A filesystem is a system used by an operating system to organise, store, retrieve and manage data on storage devices.

Examples:

- NTFS — Commonly used on Windows.
- ext4 — Commonly used on Linux.
- FAT32 — Used in various removable storage devices.
- exFAT — Commonly used for removable storage.

A filesystem manages information such as:

- File names.
- Directory structures.
- File contents.
- Metadata.
- Permissions.
- Storage allocation.

## 2.2 What Is Filesystem Management?

Filesystem management means performing operations on files and directories programmatically.

Example:

```python
from pathlib import Path

folder = Path("project_data")

folder.mkdir(exist_ok=True)
```

This creates a directory if it does not already exist.

## 2.3 Why Is It Important?

Imagine tum ek backup automation application bana rahe ho.

Every day application ko:

- New backup directory create karni hai.
- Previous backup identify karna hai.
- Old backups clean karne hain.
- File sizes calculate karni hain.
- Reports generate karni hain.

Manually thousands of files manage karna practical nahi hai.

Python automation se ye operations efficiently perform ho sakte hain.

### Industry Applications 🏢

| Domain | Filesystem Usage |
|---|---|
| DevOps | Deployment files |
| Backend | Uploaded files |
| Cybersecurity | File inspection |
| Operating Systems | System utilities |
| Data Engineering | Dataset processing |
| Automation | Bulk file operations |
| Software Testing | Temporary test files |
| Application Development | Configuration management |

---

# 📊 3. Understanding File Metadata

Ab maan lo tumhare paas ek file hai:

```text
report.pdf
```

Tumhe uska content read nahi karna.

Bas information chahiye:

- File size kitni hai?
- File kab modify hui?
- File exist karti hai?
- Ye file hai ya directory?

Ye information **file metadata** kehlati hai.

## 3.1 What Is File Metadata?

File metadata is information describing a file or directory beyond its actual content.

Examples:

- File size.
- Modification time.
- Access time.
- Creation time, where supported.
- File type information.
- Permissions.

## 3.2 Using stat()

Python ka `Path.stat()` method filesystem metadata return karta hai.

```python
from pathlib import Path

file_path = Path("report.txt")

if file_path.exists():

    information = file_path.stat()

    print("Size:", information.st_size)
    print("Modified:", information.st_mtime)
```

Possible output:

```text
Size: 1024
Modified: 1790000000.0
```

Values actual file aur system ke according different hongi.

## 3.3 Important Metadata Attributes

| Attribute | Meaning |
|---|---|
| `st_size` | File size in bytes |
| `st_mtime` | Last modification timestamp |
| `st_atime` | Last access timestamp |
| `st_ctime` | Platform-dependent change/creation-related timestamp |
| `st_mode` | File mode and permission information |

⚠️ Important:

`st_ctime` ka meaning operating system ke according differ karta hai.

Unix-like systems par generally metadata change time hota hai. Windows par commonly creation time ke meaning mein use hota hai.

Isliye ise universally creation timestamp assume mat karna.

## 3.4 Converting File Size into KB and MB

```python
from pathlib import Path

file_path = Path("report.pdf")

if file_path.exists():

    size_bytes = file_path.stat().st_size

    size_kb = size_bytes / 1024

    size_mb = size_kb / 1024

    print("Bytes:", size_bytes)
    print("KB:", size_kb)
    print("MB:", size_mb)
```

Example:

```text
Bytes: 1048576
KB: 1024.0
MB: 1.0
```

## 3.5 Understanding Timestamps

Filesystem timestamps commonly Unix epoch seconds ke form mein represent kiye ja sakte hain.

Unix epoch:

```text
1970-01-01 00:00:00 UTC
```

Human-readable timestamp:

```python
from pathlib import Path
from datetime import datetime, timezone

file_path = Path("report.txt")

if file_path.exists():

    timestamp = file_path.stat().st_mtime

    readable_time = datetime.fromtimestamp(
        timestamp,
        tz=timezone.utc
    )

    print(readable_time)
```

Output example:

```text
2026-12-19 08:30:00+00:00
```

Actual timestamp system par depend karega.

---

# 🔐 4. File Permissions

Ab ek important security concept!

Har user ko har file access karne ki permission nahi honi chahiye.

Example:

```text
system_config.txt
```

Is file ko read karne ki permission kisi user ke paas ho sakti hai, lekin modify karne ki nahi.

## 4.1 What Are File Permissions?

File permissions define karti hain ki users ya processes file ke saath kaunse operations perform kar sakte hain.

Common permissions:

| Permission | Meaning |
|---|---|
| Read | File content read karna |
| Write | File modify karna |
| Execute | File execute karna, where applicable |

Unix-like systems mein permissions commonly owner, group aur others ke liye define hoti hain.

Example:

```text
-rw-r--r--
```

Simplified interpretation:

```text
Owner:  Read + Write
Group:  Read
Others: Read
```

## 4.2 Checking Permissions with os.access()

```python
import os

file_path = "report.txt"

print("Readable:", os.access(file_path, os.R_OK))
print("Writable:", os.access(file_path, os.W_OK))
print("Executable:", os.access(file_path, os.X_OK))
```

Possible output:

```text
Readable: True
Writable: True
Executable: False
```

Important:

`os.access()` permission-related information check karta hai, lekin check aur actual operation ke beech permissions change ho sakti hain.

Isliye security-sensitive applications mein sirf `os.access()` par rely mat karo. Actual operation attempt karo aur exceptions handle karo.

## 4.3 Changing Permissions

Unix-like systems par `chmod()` use kar sakte hain.

```python
import os

os.chmod("report.txt", 0o644)
```

`0o644` octal permission representation hai.

Simplified:

```text
Owner:  Read + Write
Group:  Read
Others: Read
```

Platform support aur filesystem semantics ke according behaviour differ kar sakta hai.

---

# 📁 5. Creating Directories

Ab hum files ke saath directories manage karenge.

## 5.1 Creating a Single Directory

```python
from pathlib import Path

folder = Path("reports")

folder.mkdir()
```

Ye `reports` directory create karega.

Agar directory already exist karti hai, toh normally `FileExistsError` raise hoga.

## 5.2 Avoiding Existing Directory Errors

```python
from pathlib import Path

folder = Path("reports")

folder.mkdir(exist_ok=True)
```

`exist_ok=True` existing directory ke case mein error avoid karta hai.

## 5.3 Creating Nested Directories

Suppose required structure:

```text
project/
    data/
        processed/
            reports/
```

Ek hi operation mein create kar sakte hain:

```python
from pathlib import Path

folder = Path("project/data/processed/reports")

folder.mkdir(
    parents=True,
    exist_ok=True
)
```

Parameters:

| Parameter | Purpose |
|---|---|
| `parents=True` | Missing parent directories create karta hai |
| `exist_ok=True` | Existing directory par error avoid karta hai |

## 5.4 Checking Directories

```python
from pathlib import Path

folder = Path("reports")

print(folder.exists())
print(folder.is_dir())
print(folder.is_file())
```

---

# 🗑️ 6. Deleting Files and Directories

Ab ek dangerous but necessary operation.

Deletion! 💀

Programming mein files delete karna easy hai, lekin wrong file delete kar dena serious problem ho sakta hai.

## 6.1 Deleting a File

```python
from pathlib import Path

file_path = Path("old_report.txt")

if file_path.exists():

    file_path.unlink()

    print("File deleted.")
```

`unlink()` file ko remove karta hai.

## 6.2 Deleting an Empty Directory

```python
from pathlib import Path

folder = Path("old_folder")

if folder.exists() and folder.is_dir():

    folder.rmdir()
```

Important:

`rmdir()` only empty directory remove karta hai.

Non-empty directory par error raise hoga.

## 6.3 Removing a Non-Empty Directory

`shutil` module directory trees remove karne ki functionality provide karta hai.

```python
import shutil
from pathlib import Path

folder = Path("old_project")

if folder.exists() and folder.is_dir():

    shutil.rmtree(folder)
```

⚠️ WARNING:

`shutil.rmtree()` directory aur uske contents recursively delete karta hai.

Is operation ko blindly execute mat karna.

Production code mein:

- Correct target verify karo.
- User confirmation consider karo.
- Important data ka backup rakho.
- Untrusted paths ko validate karo.

### Engineering Rule

**Deletion operations should be deliberate, validated and recoverable where possible.**

---

# 🔄 7. Renaming and Moving Files

Suppose:

```text
old_report.txt
```

ko rename karke:

```text
final_report.txt
```

karna hai.

## 7.1 Renaming a File

```python
from pathlib import Path

old_file = Path("old_report.txt")

new_file = Path("final_report.txt")

old_file.rename(new_file)
```

## 7.2 Moving a File

```python
from pathlib import Path

source = Path("report.txt")

destination = Path("reports/report.txt")

source.replace(destination)
```

`replace()` destination par existing file ko replace kar sakta hai.

Use carefully.

Alternative:

```python
import shutil

shutil.move("report.txt", "reports/report.txt")
```

`shutil.move()` files aur directories move karne ke liye useful high-level operation hai.

Cross-filesystem moves mein implementation copy-and-delete strategy use kar sakti hai.

## 7.3 Renaming Multiple Files

Suppose directory:

```text
images/
│
├── photo1.jpg
├── photo2.jpg
└── photo3.jpg
```

Sab files ko systematically rename karna hai.

```python
from pathlib import Path

folder = Path("images")

for index, file_path in enumerate(
    folder.glob("*.jpg"),
    start=1
):

    new_name = folder / f"image_{index}.jpg"

    file_path.rename(new_name)

    print("Renamed:", new_name)
```

Expected structure:

```text
images/
│
├── image_1.jpg
├── image_2.jpg
└── image_3.jpg
```

Note: Real applications mein destination name collision, ordering and existing files ko handle karna zaroori hai.

---

# 🔍 8. Directory Traversal

Ab maan lo tumhare paas thousands of files hain.

Tumhe har file ka naam collect karna hai.

One-by-one manually inspect karoge? 😂

No!

Python directory traversal provide karta hai.

## 8.1 Using iterdir()

```python
from pathlib import Path

folder = Path("project")

for item in folder.iterdir():

    print(item)
```

Ye directory ke immediate contents iterate karta hai.

## 8.2 Filtering Files

```python
from pathlib import Path

folder = Path("project")

for item in folder.iterdir():

    if item.is_file():

        print("File:", item.name)
```

## 8.3 Filtering Directories

```python
from pathlib import Path

folder = Path("project")

for item in folder.iterdir():

    if item.is_dir():

        print("Directory:", item.name)
```

## 8.4 Using glob()

`glob()` pattern-based file matching provide karta hai.

Example:

```python
from pathlib import Path

folder = Path("project")

for file_path in folder.glob("*.txt"):

    print(file_path)
```

Ye `.txt` files match karega.

Other patterns:

```python
folder.glob("*.py")
folder.glob("*.jpg")
folder.glob("report_*.csv")
```

## 8.5 Recursive Traversal Using rglob()

Agar nested directories bhi scan karni hain:

```python
from pathlib import Path

folder = Path("project")

for file_path in folder.rglob("*.py"):

    print(file_path)
```

`rglob()` recursively matching files search karta hai.

## 8.6 Directory Tree Example

```text
project/
│
├── main.py
│
├── data/
│   ├── input.csv
│   └── output.csv
│
└── modules/
    ├── auth.py
    └── database.py
```

Code:

```python
from pathlib import Path

project = Path("project")

for file_path in project.rglob("*.py"):

    print(file_path)
```

Output:

```text
project/main.py
project/modules/auth.py
project/modules/database.py
```

---

# 🧹 9. File Filtering and Automation

Ab filesystem traversal ko practical automation ke saath combine karte hain.

Suppose tumhare project mein hundreds of log files hain.

Tumhe only `.log` files identify karni hain.

```python
from pathlib import Path

project = Path("project")

log_files = list(project.rglob("*.log"))

print("Total log files:", len(log_files))

for file_path in log_files:

    print(file_path)
```

## 9.1 Filtering by File Size

```python
from pathlib import Path

folder = Path("data")

for file_path in folder.iterdir():

    if file_path.is_file():

        size = file_path.stat().st_size

        if size > 1024 * 1024:

            print("Large file:", file_path)
```

Ye 1 MiB se larger files identify karega.

## 9.2 Filtering by Extension

```python
from pathlib import Path

folder = Path("downloads")

allowed_extensions = {
    ".pdf",
    ".txt",
    ".csv"
}

for file_path in folder.iterdir():

    if file_path.is_file():

        if file_path.suffix.lower() in allowed_extensions:

            print(file_path.name)
```

## 9.3 Counting Files by Extension

```python
from pathlib import Path

folder = Path("downloads")

counts = {}

for file_path in folder.iterdir():

    if file_path.is_file():

        extension = file_path.suffix.lower()

        counts[extension] = counts.get(extension, 0) + 1

print(counts)
```

Possible output:

```text
{
    '.pdf': 5,
    '.jpg': 8,
    '.txt': 3
}
```

Ye practical automation aur data organisation ka foundation hai.

---

# 🧪 10. Temporary Files and Directories

Ab ek interesting engineering requirement.

Suppose tum PDF processing application bana rahe ho.

Application ko:

1. Input PDF read karni hai.
2. Intermediate data generate karna hai.
3. Processing perform karni hai.
4. Final output save karna hai.

Intermediate files permanently store karne ki requirement nahi hai.

Temporary storage useful hoti hai.

## 10.1 What Is a Temporary File?

A temporary file is a file created for short-term processing or intermediate operations.

Examples:

- Intermediate calculations.
- Test data.
- Temporary downloads.
- Processing buffers.
- Conversion output.

## 10.2 Using tempfile Module

Python ka `tempfile` module temporary files aur directories create karne ke liye functionality provide karta hai.

```python
import tempfile

with tempfile.TemporaryFile(mode="w+t", encoding="utf-8") as file:

    file.write("Temporary Python Data")

    file.seek(0)

    print(file.read())
```

Output:

```text
Temporary Python Data
```

Temporary file context exit hone par cleanup ho jaati hai.

Exact behaviour platform aur temporary file type ke according differ kar sakta hai.

## 10.3 NamedTemporaryFile

```python
import tempfile

with tempfile.NamedTemporaryFile(
    mode="w+t",
    encoding="utf-8"
) as file:

    print("Temporary path:", file.name)

    file.write("Processing data")
```

Named temporary file ka path available hota hai.

Platform-specific reopening behaviour ka dhyan rakhna, especially Windows par.

## 10.4 Temporary Directory

```python
import tempfile
from pathlib import Path

with tempfile.TemporaryDirectory() as temp_dir:

    folder = Path(temp_dir)

    file_path = folder / "data.txt"

    file_path.write_text(
        "Temporary data",
        encoding="utf-8"
    )

    print(file_path.read_text(encoding="utf-8"))
```

Context exit hone par temporary directory aur uske contents clean up ho jaate hain.

## 10.5 Why Temporary Storage Matters

| Use Case | Benefit |
|---|---|
| Testing | Isolated test environment |
| Data processing | Intermediate files |
| Conversion | Temporary output |
| Downloads | Short-term storage |
| Automation | Cleanup after execution |

### Security Note

Temporary file names khud generate karne ke bajaye `tempfile` APIs use karo.

Secure temporary-file creation race conditions aur predictable-name problems avoid karne mein help karti hai.

---

# ⭐ 11. Understanding Context Managers

Ab chapter ka most important concept! 🔥

Chapter 18 mein tumne ye code dekha tha:

```python
with open("student.txt", "r", encoding="utf-8") as file:

    content = file.read()

    print(content)
```

Question:

`with` statement automatically file close kaise karta hai?

Iske peeche **Context Manager Protocol** work karta hai.

## 11.1 What Is a Context Manager?

A context manager is an object that manages setup and cleanup actions around a block of code.

Examples:

- Opening and closing files.
- Acquiring and releasing locks.
- Managing database transactions.
- Managing temporary directories.
- Controlling resource lifetimes.

## 11.2 Why Do We Need Context Managers?

Suppose:

```python
file = open("student.txt", "r", encoding="utf-8")

content = file.read()

file.close()
```

Problem:

Agar `read()` ke during exception aa gayi, toh normal sequential execution mein `close()` line execute nahi hogi.

Manual cleanup ko `try-finally` se solve kar sakte hain:

```python
file = open("student.txt", "r", encoding="utf-8")

try:

    content = file.read()

finally:

    file.close()
```

Lekin ye repeated pattern hai.

Context managers is pattern ko reusable aur cleaner banate hain.

```python
with open("student.txt", "r", encoding="utf-8") as file:

    content = file.read()
```

---

# ⚙️ 12. Context Manager Protocol

Python context managers two special methods implement karte hain:

1. `__enter__()`
2. `__exit__()`

Ye methods Python ke `with` statement ke saath interact karte hain.

## 12.1 The __enter__() Method

`__enter__()` context enter karte waqt execute hota hai.

Iska return value optional `as` variable ko assign hota hai.

Example:

```python
class Demo:

    def __enter__(self):

        print("Entering context")

        return "Hello Python"
```

## 12.2 The __exit__() Method

`__exit__()` context block exit karte waqt execute hota hai.

Its method signature:

```python
def __exit__(self, exc_type, exc_value, traceback):
    ...
```

Parameters:

| Parameter | Meaning |
|---|---|
| `exc_type` | Exception class, or `None` |
| `exc_value` | Exception object, or `None` |
| `traceback` | Traceback object, or `None` |

Agar block normally complete hota hai toh teeno values `None` hoti hain.

Agar exception occur hoti hai toh exception details pass hoti hain.

## 12.3 Complete Example

```python
class Demo:

    def __enter__(self):

        print("Entering context")

        return "Hello Python"

    def __exit__(self, exc_type, exc_value, traceback):

        print("Exiting context")

        print("Exception:", exc_type)

        return False


with Demo() as message:

    print(message)
```

Output:

```text
Entering context
Hello Python
Exiting context
Exception: None
```

### Execution Flow

```text
       with Demo()
            |
            v
       __enter__()
            |
            v
       as variable assigned
            |
            v
       Context Block
            |
            v
       __exit__()
            |
            v
       Context Finished
```

---

# 🚨 13. Exception Handling Inside Context Managers

Ab ek important detail.

Suppose context block ke andar exception aa gayi.

```python
class Demo:

    def __enter__(self):

        print("Context started")

        return self

    def __exit__(self, exc_type, exc_value, traceback):

        print("Context cleanup")

        return False


with Demo():

    print("Executing")

    raise ValueError("Something went wrong")
```

Output:

```text
Context started
Executing
Context cleanup
Traceback ...
ValueError: Something went wrong
```

`__exit__()` execute hota hai.

## 13.1 What Does __exit__ Return?

`__exit__()` ka return value exception handling behaviour influence karta hai.

| Return Value | Behaviour |
|---|---|
| `True` | Exception suppress ho sakti hai |
| `False` | Exception propagate hoti hai |
| `None` | Exception propagate hoti hai |

Example:

```python
class Demo:

    def __enter__(self):

        return self

    def __exit__(self, exc_type, exc_value, traceback):

        if exc_type is ValueError:

            print("ValueError handled")

            return True

        return False


with Demo():

    raise ValueError("Invalid value")

print("Program continues")
```

Output:

```text
ValueError handled
Program continues
```

⚠️ Engineering warning:

Exceptions ko suppress karna carefully design karo.

Agar unexpected errors silently suppress kar doge toh debugging extremely difficult ho sakti hai.

---

# 🏗️ 14. Creating a Custom Context Manager

Ab theory ko practical implementation mein convert karte hain.

Suppose tum ek resource manager create karna chahte ho jo execution start aur finish log kare.

## 14.1 Class-Based Context Manager

```python
class ResourceManager:

    def __enter__(self):

        print("Resource acquired")

        return self

    def __exit__(self, exc_type, exc_value, traceback):

        print("Resource released")

        return False


with ResourceManager():

    print("Working with resource")
```

Output:

```text
Resource acquired
Working with resource
Resource released
```

## 14.2 Custom File Manager

Ab ek simple custom file context manager implement karte hain.

```python
class FileManager:

    def __init__(self, filename, mode):

        self.filename = filename
        self.mode = mode
        self.file = None

    def __enter__(self):

        self.file = open(
            self.filename,
            self.mode,
            encoding="utf-8"
        )

        return self.file

    def __exit__(self, exc_type, exc_value, traceback):

        if self.file is not None:

            self.file.close()

        return False


with FileManager("student.txt", "w") as file:

    file.write("Aman Singh")
```

### What Happened?

1. `FileManager` object create hua.
2. `__enter__()` execute hua.
3. File open hui.
4. File object `file` variable mein assign hua.
5. Context block execute hua.
6. `__exit__()` execute hua.
7. File close ho gayi.

Important:

Ye educational implementation hai. Production-grade file manager mein `open()` ke complete parameter behaviour, binary mode, exception safety aur other edge cases handle karne honge.

---

# 🧬 15. Generator-Based Context Managers

Python mein context manager create karne ka ek alternative approach bhi hai.

`contextlib` module ka `@contextmanager` decorator use kar sakte hain.

Is approach mein generator function context manager provide karta hai.

## 15.1 Basic Example

```python
from contextlib import contextmanager


@contextmanager
def demo_context():

    print("Entering context")

    try:

        yield "Python"

    finally:

        print("Exiting context")


with demo_context() as value:

    print(value)
```

Output:

```text
Entering context
Python
Exiting context
```

## 15.2 How Does yield Work Here?

Flow:

```text
Generator Function
        |
        v
   Setup Code
        |
        v
      yield
        |
        v
   Context Block
        |
        v
   Cleanup Code
```

`yield` ke before setup code execute hota hai.

`yield` ke baad context block execute hota hai.

Context exit hone par generator resume hota hai, aur cleanup code execute hota hai.

Agar context block exception raise karta hai, toh exception generator ke `yield` point par propagate hoti hai. Isliye cleanup ko `finally` mein rakhna important hai.

## 15.3 Practical Timer Context Manager

```python
from contextlib import contextmanager
from time import perf_counter


@contextmanager
def timer():

    start = perf_counter()

    try:

        yield

    finally:

        end = perf_counter()

        print("Execution time:", end - start, "seconds")


with timer():

    total = sum(range(1_000_000))
```

Output example:

```text
Execution time: 0.03 seconds
```

Actual execution time machine aur workload par depend karega.

### Industry Usage

Generator-based context managers useful hain jab setup-cleanup logic relatively simple ho.

Class-based context managers more suitable ho sakte hain jab resource manager ko state maintain karni ho ya multiple methods expose karne hon.

---

# 🧰 16. The contextlib Module

Python ka `contextlib` module context managers create aur manage karne ke liye useful utilities provide karta hai.

Important tools:

| Tool | Purpose |
|---|---|
| `contextmanager` | Generator-based context manager |
| `closing` | Object par `close()` automatically call karna |
| `suppress` | Selected exceptions suppress karna |
| `ExitStack` | Multiple context managers dynamically manage karna |
| `redirect_stdout` | Standard output redirect karna |
| `redirect_stderr` | Standard error redirect karna |
| `nullcontext` | Optional context manager behaviour |

## 16.1 Using closing()

Agar object context manager support nahi karta, lekin `close()` method provide karta hai, toh `closing()` useful ho sakta hai.

```python
from contextlib import closing

class Demo:

    def close(self):

        print("Resource closed")


with closing(Demo()) as resource:

    print("Using resource")
```

Output:

```text
Using resource
Resource closed
```

## 16.2 Using suppress()

```python
from contextlib import suppress

with suppress(FileNotFoundError):

    open("missing.txt", "r", encoding="utf-8")
```

Agar specified exception raise hoti hai toh suppress ho jaati hai.

Important:

`suppress()` only explicitly selected exception types ko suppress karta hai.

Iska use tabhi karo jab exception genuinely expected aur safely ignorable ho.

## 16.3 Using ExitStack()

Suppose multiple files open karni hain, aur number of files runtime par decide hota hai.

`ExitStack` useful hai.

```python
from contextlib import ExitStack

filenames = [
    "file1.txt",
    "file2.txt",
    "file3.txt"
]

with ExitStack() as stack:

    files = [
        stack.enter_context(
            open(name, "r", encoding="utf-8")
        )
        for name in filenames
    ]

    for file in files:

        print(file.read())
```

Agar kisi later operation mein failure hota hai, `ExitStack` already-entered contexts ko properly unwind karta hai.

---

# 🔐 17. Resource Management and Engineering Safety

Ab ek important software engineering discussion.

Resources limited hote hain.

Examples:

- Open files.
- Network connections.
- Database connections.
- Locks.
- Memory mappings.
- Temporary directories.

Agar resources release nahi karoge toh problems aa sakti hain.

## 17.1 What Is Resource Leakage?

Resource leakage occurs when an application fails to release resources that it no longer needs.

Example:

```python
def process_files():

    for i in range(10000):

        file = open(
            f"data_{i}.txt",
            "r",
            encoding="utf-8"
        )

        content = file.read()

        # File close nahi ki!
```

Repeated resource acquisition without proper cleanup can exhaust available file descriptors or handles.

## 17.2 Better Implementation

```python
def process_file(filename):

    with open(filename, "r", encoding="utf-8") as file:

        return file.read()
```

Har function call ke context exit par file close ho jaati hai.

## 17.3 Why Resource Management Matters

| Problem | Consequence |
|---|---|
| Open file handles accumulate | Resource exhaustion |
| Unreleased locks | Other tasks blocked |
| Unclosed connections | Connection pool exhaustion |
| Temporary files remain | Storage waste |
| Missing cleanup | Inconsistent system state |

### Engineering Principle

**Every acquired resource should have a clearly defined cleanup strategy.**

---

# 🛡️ 18. Safe File Operations and Path Security

Ab security ki baat karte hain.

Suppose tum ek web application bana rahe ho jahan user filename provide karta hai.

User input:

```text
report.txt
```

Normal lag raha hai.

Lekin malicious input ho sakta hai:

```text
../../sensitive.txt
```

Ye path traversal attempt ho sakta hai.

## 18.1 What Is Path Traversal?

Path traversal is a security vulnerability in which untrusted path input is used to access files outside an intended directory.

## 18.2 Unsafe Example

```python
from pathlib import Path

base = Path("uploads")

user_filename = "../../sensitive.txt"

target = base / user_filename

print(target)
```

Simple joining alone does not guarantee that the final path remains inside the intended directory.

## 18.3 Safer Path Validation

```python
from pathlib import Path

base = Path("uploads").resolve()

user_filename = "report.txt"

target = (base / user_filename).resolve()

if not target.is_relative_to(base):

    raise ValueError("Invalid file path")

print(target)
```

`Path.is_relative_to()` Python 3.9+ mein available hai.

Ye check resolved target ko base directory ke andar verify karta hai.

However, security-sensitive applications mein symlink changes aur time-of-check/time-of-use race conditions bhi consider karni hoti hain.

High-security implementations platform-specific secure file-opening mechanisms use kar sakti hain.

## 18.4 Other Safety Practices

- Untrusted filenames validate karo.
- File size limits enforce karo.
- File type verify karo.
- Sensitive files ko public directories mein expose mat karo.
- Overwrite operations carefully handle karo.
- Temporary files securely create karo.
- File operations ke errors log karo.
- Permissions minimum required rakho.

---

# ⚡ 19. Atomic File Replacement

Ab ek advanced but useful concept!

Suppose application configuration update kar rahi hai.

Existing file:

```json
{
    "theme": "dark",
    "language": "en"
}
```

Application update ke beech crash ho gayi.

Possible problem: file incomplete ya corrupted state mein reh sakti hai.

Ek strategy hai:

1. New content temporary file mein write karo.
2. Temporary file flush karo.
3. File data synchronize karne ka attempt karo.
4. Temporary file ko destination par replace karo.

Isse atomic replacement approach kaha jata hai.

## 19.1 Example

```python
import os
import tempfile
from pathlib import Path


def safe_write(path, content):

    destination = Path(path)

    destination.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    temporary_path = None

    try:

        with tempfile.NamedTemporaryFile(
            mode="w",
            encoding="utf-8",
            dir=destination.parent,
            delete=False
        ) as file:

            temporary_path = Path(file.name)

            file.write(content)

            file.flush()

            os.fsync(file.fileno())

        os.replace(
            temporary_path,
            destination
        )

        temporary_path = None

    finally:

        if temporary_path is not None:

            temporary_path.unlink(missing_ok=True)
```

Usage:

```python
safe_write(
    "config/settings.txt",
    "theme=dark\nlanguage=en"
)
```

## 19.2 Why Same Directory?

Temporary file ko destination ke same directory mein create karna useful hai.

Isse same filesystem par replacement possible hone ki probability improve hoti hai.

`os.replace()` destination ko replace kar sakta hai.

Important:

Atomic replacement guarantees filesystem aur platform semantics par depend karti hain. `fsync()` file data synchronize karne mein help karta hai, lekin full crash durability ke liye directory metadata synchronization aur filesystem-specific considerations bhi ho sakti hain.

**Atomic replacement and full transactional durability are not identical.**

---

# 🏢 20. Industry Reality Check — Automated Backup Manager

Ab ek hypothetical engineering simulation! 😂🔥

Imagine karo tum ek software company mein Python automation tool develop kar rahe ho.

Application ke paas daily reports generate hoti hain:

```text
reports/
│
├── report_01.txt
├── report_02.txt
├── report_03.txt
└── report_04.txt
```

Requirement:

- Reports identify karo.
- File sizes calculate karo.
- Backup directory create karo.
- Reports backup location mein copy karo.
- Old reports identify karo.
- Failures log karo.

## Step 1 — Project Structure

```text
backup_tool/
│
├── main.py
├── reports/
│   ├── report_01.txt
│   └── report_02.txt
│
├── backups/
│
└── logs/
```

## Step 2 — Backup Manager

```python
from pathlib import Path
import shutil


def create_backup(source_dir, backup_dir):

    source = Path(source_dir)
    backup = Path(backup_dir)

    if not source.is_dir():

        raise NotADirectoryError(
            f"Source directory missing: {source}"
        )

    backup.mkdir(
        parents=True,
        exist_ok=True
    )

    for file_path in source.glob("*.txt"):

        if not file_path.is_file():

            continue

        destination = backup / file_path.name

        shutil.copy2(
            file_path,
            destination
        )

        print("Backed up:", file_path.name)


create_backup(
    "reports",
    "backups"
)
```

## Step 3 — File Metadata Report

```python
from pathlib import Path


def generate_report(folder):

    folder = Path(folder)

    for file_path in folder.iterdir():

        if file_path.is_file():

            info = file_path.stat()

            print(
                file_path.name,
                info.st_size,
                "bytes"
            )


generate_report("backups")
```

## Step 4 — Failure Handling

```python
from pathlib import Path
import shutil


def create_backup(source_dir, backup_dir):

    source = Path(source_dir)
    backup = Path(backup_dir)

    backup.mkdir(
        parents=True,
        exist_ok=True
    )

    for file_path in source.glob("*.txt"):

        destination = backup / file_path.name

        try:

            shutil.copy2(
                file_path,
                destination
            )

            print("Success:", file_path.name)

        except OSError as error:

            print(
                "Failed:",
                file_path.name,
                error
            )
```

## Step 5 — Root-Cause Analysis

Suppose backup tool report karta hai:

```text
Failed: report_02.txt
Permission denied
```

Possible root causes:

- Insufficient permissions.
- File locked by another process.
- Destination directory restrictions.
- Filesystem issue.
- Security software interference.

Engineer ka job sirf exception print karna nahi hai.

Engineer ko root cause identify karna hota hai.

## Step 6 — Testing Strategy

Test cases:

| Test | Expected Behaviour |
|---|---|
| Source exists | Backup starts |
| Source missing | Clear error |
| Backup directory missing | Directory created |
| No `.txt` files | No files copied |
| Destination permission denied | Failure reported |
| Large file | Copy completes |
| Existing destination file | Defined overwrite policy applied |

### Industry Lesson

Reliable automation ka matlab sirf successful execution nahi.

Reliable automation ka matlab:

- Correct results.
- Safe resource management.
- Predictable failures.
- Recoverability.
- Observability.
- Testability.

---

# 🧪 21. Practical Programming Laboratory

Ab tumhari engineering practice! 💻🔥

## Lab 1 — File Metadata Inspector

Create a program that displays:

- File name.
- File size.
- Modification time.
- File extension.
- Whether it is a file or directory.

## Lab 2 — Directory Creator

Program banao jo nested directory structure create kare.

Example:

```text
project/data/raw/
project/data/processed/
project/reports/
```

## Lab 3 — File Organizer

Extensions ke basis par files organise karo.

Example:

```text
downloads/
│
├── documents/
├── images/
├── videos/
└── archives/
```

## Lab 4 — Recursive File Scanner

Directory aur uske subdirectories mein `.py` files count karo.

## Lab 5 — Duplicate Filename Detector

Directory mein duplicate filenames identify karo.

Different directories mein same filename ko handle karna bhi seekho.

## Lab 6 — Temporary Processing Tool

Temporary directory create karo.

Data process karo.

Context exit hone par cleanup verify karo.

## Lab 7 — Custom Context Manager

Aisa context manager implement karo jo:

- Start time record kare.
- Context block execute kare.
- End time record kare.
- Execution duration display kare.

## Lab 8 — Resource Manager

Custom context manager create karo jo resource acquisition aur cleanup demonstrate kare.

## Lab 9 — Backup Manager

Files copy karo aur metadata preserve karne ke liye suitable operation use karo.

## Lab 10 — Safe File Writer

Temporary file ke through destination file replace karne wala utility implement karo.

---

# ⚠️ 22. Common Mistakes and Debugging

## Mistake 1 — Deleting Non-Empty Directories with rmdir()

Incorrect assumption:

```python
folder.rmdir()
```

Ye non-empty directory recursively delete nahi karta.

## Mistake 2 — Blindly Using shutil.rmtree()

```python
shutil.rmtree(folder)
```

Wrong path select ho gaya toh significant data loss ho sakta hai.

## Mistake 3 — Assuming ctime Always Means Creation Time

`st_ctime` platform-dependent hai.

## Mistake 4 — Treating os.access() as a Security Guarantee

Permission check aur actual operation ke beech state change ho sakti hai.

## Mistake 5 — Ignoring Context Manager Exceptions

`__exit__()` cleanup ke liye hai.

Unexpected exceptions ko unnecessarily suppress mat karo.

## Mistake 6 — Creating Temporary Files with Predictable Names

Predictable filenames security risks create kar sakte hain.

Use `tempfile`.

## Mistake 7 — Assuming Path Joining Prevents Traversal

`base / user_input` alone secure containment guarantee nahi karta.

Validate resolved paths and consider symlink/race conditions.

## Mistake 8 — Assuming os.replace() Guarantees Complete Crash Durability

Atomic replacement and crash durability different concepts hain.

Filesystem and platform behaviour understand karo.

---

# 🎓 23. AKTU Examination Preparation

Exam mode activated! 📚🔥

## Important Short Answer Questions

1. What is filesystem management?
2. Define file metadata.
3. Explain `stat()` method.
4. What is `st_size`?
5. What are file permissions?
6. Explain `chmod()`.
7. How can we create a directory in Python?
8. Differentiate `mkdir()` and `rmdir()`.
9. Explain `unlink()`.
10. Explain `rename()` operation.
11. What is directory traversal?
12. Explain `glob()` and `rglob()`.
13. What is a temporary file?
14. What is a context manager?
15. Explain `__enter__()`.
16. Explain `__exit__()`.
17. What is the context manager protocol?
18. What is `contextlib`?
19. Explain generator-based context managers.
20. What is resource leakage?

## Important Long Answer Questions

1. Explain filesystem management using Python.
2. Explain file metadata and permissions.
3. Explain directory creation, deletion and traversal.
4. Explain file renaming and moving operations.
5. Explain temporary file management.
6. Explain context managers with suitable examples.
7. Explain `__enter__()` and `__exit__()` methods.
8. Create a custom context manager using a class.
9. Explain generator-based context managers using `contextlib`.
10. Explain resource management and exception safety.

## Important Programming Questions

1. Write a program to display file metadata.
2. Write a program to create nested directories.
3. Write a program to rename files.
4. Write a program to recursively list `.py` files.
5. Write a program to delete an empty directory.
6. Write a program to create a temporary file.
7. Write a custom context manager.
8. Write a context manager using `@contextmanager`.
9. Write a program to calculate execution time using a context manager.
10. Write a backup utility using `pathlib` and `shutil`.

---

# 🎤 24. Interview Preparation

### Q1. What is a context manager?

A context manager manages setup and cleanup operations around a block of code using Python's context management protocol.

### Q2. Which methods define the basic context manager protocol?

`__enter__()` and `__exit__()`.

### Q3. What does __enter__() return?

It returns the value assigned to the optional variable specified after `as`.

### Q4. What are the parameters of __exit__()?

`exc_type`, `exc_value`, and `traceback`.

### Q5. What happens if __exit__() returns True?

The exception raised inside the context block is suppressed.

### Q6. What is contextlib?

It is a standard library module that provides utilities for working with context managers.

### Q7. What is @contextmanager?

It is a decorator that converts a generator function into a context manager.

### Q8. What is ExitStack?

It dynamically manages multiple context managers and their cleanup operations.

### Q9. What is tempfile?

It is a standard library module for creating temporary files and directories.

### Q10. What is the difference between unlink() and rmdir()?

`unlink()` removes a file or symbolic link, while `rmdir()` removes an empty directory.

### Q11. What is directory traversal?

It is the process of visiting files and directories within a filesystem hierarchy.

### Q12. What is resource leakage?

It occurs when resources are not properly released after use.

### Q13. What is path traversal?

It is a vulnerability where untrusted path input can cause access outside an intended directory.

### Q14. What is atomic file replacement?

It is a strategy that writes new content separately and then replaces the destination through an atomic replacement operation where supported.

---

# 🧩 25. Knowledge Check — MCQs

**Q1. Which method returns file metadata?**

A. `read()`  
B. `stat()`  
C. `write()`  
D. `append()`

**Q2. Which attribute represents file size in bytes?**

A. `st_time`  
B. `st_name`  
C. `st_size`  
D. `st_file`

**Q3. Which method creates nested directories?**

A. `unlink()`  
B. `mkdir(parents=True)`  
C. `rmdir()`  
D. `read()`

**Q4. Which method removes an empty directory?**

A. `unlink()`  
B. `rmdir()`  
C. `rename()`  
D. `stat()`

**Q5. Which method recursively searches matching files?**

A. `iterdir()`  
B. `read()`  
C. `rglob()`  
D. `write()`

**Q6. Which module manages temporary files?**

A. `tempfile`  
B. `random`  
C. `math`  
D. `string`

**Q7. Which methods implement the basic context manager protocol?**

A. `__start__()` and `__stop__()`  
B. `__open__()` and `__close__()`  
C. `__enter__()` and `__exit__()`  
D. `__init__()` and `__del__()`

**Q8. Which decorator creates generator-based context managers?**

A. `@property`  
B. `@staticmethod`  
C. `@contextmanager`  
D. `@classmethod`

**Q9. Which module contains ExitStack?**

A. `os`  
B. `contextlib`  
C. `pathlib`  
D. `tempfile`

**Q10. What is resource leakage?**

A. File compression  
B. Resource not properly released  
C. File renaming  
D. Data encoding

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | B |
| Q4 | B |
| Q5 | C |
| Q6 | A |
| Q7 | C |
| Q8 | C |
| Q9 | B |
| Q10 | B |

---

# 🚀 26. Engineering Challenges

Ab independent engineering skills test karte hain! 😎

## Challenge 1 — Filesystem Explorer

Aisa CLI tool build karo jo:

- Current directory display kare.
- Files list kare.
- Directories list kare.
- File sizes show kare.
- Extension filters support kare.

## Challenge 2 — Download Folder Organizer

Downloads directory ko automatically organise karo.

Categories:

- Documents.
- Images.
- Videos.
- Archives.
- Other.

Existing filename conflicts handle karna.

## Challenge 3 — Automated Backup System

Create a backup utility that:

- Source directory scan kare.
- Files copy kare.
- Metadata preserve kare.
- Errors log kare.
- Backup report generate kare.

## Challenge 4 — Context Manager Library

Apni custom context manager library create karo.

Implement:

- Timer.
- File manager.
- Temporary workspace manager.
- Resource tracker.

## Challenge 5 — Safe File Replacement

A utility create karo jo:

- Temporary file generate kare.
- Content write kare.
- Flush and synchronize kare.
- Destination replace kare.
- Failed operation par cleanup kare.

## Challenge 6 — Filesystem Audit Tool

Aisa utility build karo jo directory scan karke report kare:

- Total files.
- Total directories.
- Total storage size.
- Large files.
- Empty files.
- Extension distribution.

---

# 🏁 27. Chapter Mastery Checklist

Chapter 20 par jaane se pehle ensure karo:

- [ ] Explain filesystem management.
- [ ] Understand file metadata.
- [ ] Use `stat()`.
- [ ] Understand file permissions.
- [ ] Use `chmod()`.
- [ ] Create directories.
- [ ] Delete files and directories safely.
- [ ] Rename files.
- [ ] Move files.
- [ ] Traverse directories.
- [ ] Use `glob()` and `rglob()`.
- [ ] Filter files by extension.
- [ ] Create temporary files.
- [ ] Create temporary directories.
- [ ] Understand context managers.
- [ ] Implement `__enter__()`.
- [ ] Implement `__exit__()`.
- [ ] Create class-based context managers.
- [ ] Create generator-based context managers.
- [ ] Use `contextlib`.
- [ ] Understand resource leakage.
- [ ] Implement cleanup strategies.
- [ ] Understand path traversal.
- [ ] Understand atomic file replacement.

---

# 🔗 28. References & Further Learning

1. [Python Official Documentation — pathlib](https://docs.python.org/3/library/pathlib.html)
2. [Python Official Documentation — os](https://docs.python.org/3/library/os.html)
3. [Python Official Documentation — shutil](https://docs.python.org/3/library/shutil.html)
4. [Python Official Documentation — tempfile](https://docs.python.org/3/library/tempfile.html)
5. [Python Official Documentation — contextlib](https://docs.python.org/3/library/contextlib.html)
6. [Python Official Documentation — Context Manager Types](https://docs.python.org/3/library/stdtypes.html#typecontextmanager)

---

# 🎉 Chapter 19 Complete!

BHAIIII! 😂🔥

Ab tum sirf files read/write karne wale Python programmer nahi rahe.

Tumne filesystem ko programmatically manage karna seekha, resources safely handle karna seekha aur custom context managers implement karna seekha.

## Quick Revision

| Concept | Purpose |
|---|---|
| `stat()` | File metadata |
| `st_size` | File size |
| `chmod()` | Permissions modify |
| `mkdir()` | Directory create |
| `rmdir()` | Empty directory remove |
| `unlink()` | File remove |
| `rename()` | Rename |
| `shutil.move()` | Move files/directories |
| `iterdir()` | Directory contents |
| `glob()` | Pattern matching |
| `rglob()` | Recursive pattern matching |
| `tempfile` | Temporary storage |
| `__enter__()` | Context entry |
| `__exit__()` | Context cleanup |
| `contextmanager` | Generator-based context manager |
| `ExitStack` | Multiple context managers |
| `suppress` | Selected exceptions suppress |
| `os.replace()` | Replace destination |

## 🧠 Industry Reality Takeaway

Software engineering mein resource acquisition ke saath resource cleanup bhi equally important hai.

Agar tum file open kar sakte ho, toh use safely close karna bhi aana chahiye.

Agar tum file create kar sakte ho, toh uski permissions aur lifecycle bhi samajhni chahiye.

Agar tum automation build kar sakte ho, toh failure handling aur recovery bhi design karni chahiye.

**Good programmers write working code. Good engineers write code that handles resources, failures and edge cases responsibly.** ❤️

---

# ⏭️ Coming Next: Chapter 20 — Introduction to Object-Oriented Programming

Ab Python ka ek major programming paradigm start hone wala hai! 🚀

Next chapter mein:

- What is OOP?
- Why OOP exists.
- Procedural vs Object-Oriented Programming.
- Classes and Objects.
- Attributes and Methods.
- Object creation.
- `self`.
- Real-world modelling.
- Encapsulation introduction.
- Industry-level OOP design examples.

Ab tak tum functions aur modules se programs organise kar rahe the.

Next chapter mein hum **classes aur objects ke through software architecture organise karna** seekhenge.

Aur bhai, OOP ko ratna nahi hai — samajhna hai. Ek baar classes aur objects click ho gaye, toh Python ka next level unlock! 😂🔓
