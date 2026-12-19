# Chapter 28 — File Handling, I/O Streams, Serialization & NIO

### ☕ Java Programming Internship — Day 28

**Role:** Junior Java Developer Intern  
**Department:** Java Backend & File Systems Engineering  
**Level:** Beginner → Intermediate → Engineering Challenge

---

# 🎯 1. Learning Objectives

By the end of this chapter, you will understand:

| No. | Topic |
|---|---|
| 1 | File Handling Fundamentals |
| 2 | Why File Handling Is Needed |
| 3 | Files and Directories |
| 4 | Java File Class |
| 5 | File Creation |
| 6 | Reading Text Files |
| 7 | Writing Text Files |
| 8 | Byte Streams |
| 9 | Character Streams |
| 10 | FileInputStream |
| 11 | FileOutputStream |
| 12 | FileReader |
| 13 | FileWriter |
| 14 | BufferedReader |
| 15 | BufferedWriter |
| 16 | Try-with-Resources |
| 17 | Exception Handling in File Operations |
| 18 | Serialization |
| 19 | Deserialization |
| 20 | Serializable Interface |
| 21 | transient Keyword |
| 22 | ObjectOutputStream |
| 23 | ObjectInputStream |
| 24 | Java NIO |
| 25 | Path and Paths |
| 26 | Files Utility Class |
| 27 | ByteBuffer |
| 28 | Channels |
| 29 | File Copying and Moving |
| 30 | File Metadata |
| 31 | File Management System Project |

---

# 🧸 PART A — FILE HANDLING FUNDAMENTALS

# 2. What Is File Handling?

Imagine tumhare paas ek notebook hai. 📒

Tum usmein likhte ho:

```text
Name: Aman
Course: B.Tech CSE
Semester: 3
```

Notebook band karne ke baad bhi information usmein safe rehti hai.

Computer mein bhi hum information ko files mein store kar sakte hain.

Example:

```text
student.txt
```

Content:

```text
Name: Aman
Course: B.Tech CSE
Semester: 3
```

Java ke through hum:

- Files create kar sakte hain.
- Files read kar sakte hain.
- Files write kar sakte hain.
- Files update kar sakte hain.
- Files delete kar sakte hain.
- Files copy kar sakte hain.
- Files move kar sakte hain.

### Definition

File Handling is the process of creating, reading, writing, updating, copying and managing files through a programming language.

Java provides file-handling capabilities through:

```java
java.io
```

and:

```java
java.nio.file
```

### Real-Life Applications

File handling is used in:

- Student Management Systems.
- Banking applications.
- Log management.
- Configuration files.
- Image processing.
- Document management.
- Backup systems.
- Data import/export.
- Android applications.

---

# 3. Why Do We Need File Handling?

Imagine:

```java
int marks = 90;
```

This variable stores information in memory while the program is running.

When the program terminates, that variable's value is no longer available to the next execution.

Now imagine storing it in:

```text
marks.txt
```

Content:

```text
90
```

The file can remain available after the application terminates.

### Memory vs File Storage

| RAM | File Storage |
|---|---|
| Temporary working memory | Persistent storage |
| Generally volatile | Generally survives application termination |
| Very fast | Depends on storage and I/O |
| Data associated with process memory | Data stored through filesystem |
| Used for active computation | Used for persistence and exchange |

### Important

File storage is not automatically a database.

A file can store data, but databases provide additional capabilities such as:

- Transactions.
- Concurrent access control.
- Indexing.
- Structured queries.
- Data constraints.
- Recovery mechanisms.

---

# 4. What Is a File?

A file is a named collection of data stored in a filesystem.

Examples:

```text
student.txt
photo.jpg
document.pdf
program.java
data.csv
```

A file has properties such as:

- Name.
- Extension.
- Location.
- Size.
- Creation time.
- Modification time.
- Permissions.

### What Is a File Extension?

The extension generally indicates the file format.

Examples:

| Extension | Common Purpose |
|---|---|
| .txt | Text |
| .java | Java source code |
| .class | Java bytecode |
| .pdf | Portable document |
| .jpg | Image |
| .png | Image |
| .csv | Tabular data |
| .json | Structured data |
| .dat | Generic data file |

Important: An extension is not proof of the file's actual content or format.

A file named `photo.jpg` does not necessarily contain a valid JPEG image.

---

# 5. What Is a Directory?

A directory is a filesystem container used to organize files and other directories.

It is commonly called a folder.

Example:

```text
JavaProject/
│
├── src/
│   └── Main.java
│
├── data/
│   ├── students.txt
│   └── marks.txt
│
└── output/
    └── report.txt
```

Here:

- `JavaProject` is the main directory.
- `src`, `data`, and `output` are subdirectories.
- `.java` and `.txt` files are files.

### Absolute Path

An absolute path identifies a location from the filesystem root or drive.

Windows:

```text
C:\Users\Aman\Documents\students.txt
```

Linux:

```text
/home/aman/Documents/students.txt
```

### Relative Path

A relative path is interpreted from a working directory or another defined base path.

Example:

```text
data/students.txt
```

### Important

Relative paths depend on the application's current working directory.

The project directory and working directory are not always the same.

---

# 🧩 PART B — JAVA FILE CLASS

# 6. What Is the File Class?

Java provides:

```java
java.io.File
```

The File class represents a pathname of a file or directory.

It provides methods to inspect and perform certain filesystem operations.

### Important

Creating a File object does not automatically create a physical file.

Example:

```java
File file = new File("student.txt");
```

This creates a Java object representing a pathname.

It does not necessarily create the file on disk.

### Example

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        File file = new File("student.txt");

        System.out.println(file.exists());

    }

}
```

Possible output:

```text
false
```

If the file does not exist.

---

# 7. Important File Class Methods

| Method | Purpose |
|---|---|
| exists() | Checks whether path exists |
| createNewFile() | Creates a new empty file |
| mkdir() | Creates one directory |
| mkdirs() | Creates missing parent directories too |
| isFile() | Checks whether path is a regular file |
| isDirectory() | Checks whether path is a directory |
| getName() | Returns file or directory name |
| getPath() | Returns stored pathname |
| getAbsolutePath() | Returns absolute pathname |
| length() | Returns file length in bytes |
| delete() | Attempts to delete file or empty directory |
| list() | Lists names inside a directory |
| listFiles() | Returns File objects for entries |
| canRead() | Checks readability |
| canWrite() | Checks writability |
| lastModified() | Returns modification timestamp |

### Example

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        File file = new File("student.txt");

        System.out.println("Name: " + file.getName());

        System.out.println("Path: " + file.getPath());

        System.out.println(
            "Absolute: " + file.getAbsolutePath()
        );

        System.out.println(
            "Exists: " + file.exists()
        );

        System.out.println(
            "Is File: " + file.isFile()
        );

    }

}
```

---

# 8. Creating a File

Java provides:

```java
createNewFile()
```

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            File file = new File("student.txt");

            boolean created = file.createNewFile();

            if (created) {

                System.out.println("File created!");

            } else {

                System.out.println("File already exists!");

            }

        } catch (IOException e) {

            System.out.println("Error: " + e.getMessage());

        }

    }

}
```

### Output

If file does not exist:

```text
File created!
```

If it already exists:

```text
File already exists!
```

### Important

`createNewFile()`:

- Creates an empty file if the path does not exist.
- Returns false if the file already exists.
- Can throw IOException.
- Does not automatically create missing parent directories.

---

# 9. Creating Directories

### mkdir()

Creates one directory.

```java
File directory = new File("JavaFiles");

boolean created = directory.mkdir();

System.out.println(created);
```

### mkdirs()

Creates missing parent directories as needed.

```java
File directory =
    new File("JavaFiles/Students/Reports");

boolean created = directory.mkdirs();

System.out.println(created);
```

### Difference

| mkdir() | mkdirs() |
|---|---|
| Creates one directory | Creates missing parent directories too |
| Parent must already exist | Can create parent hierarchy |
| Returns boolean | Returns boolean |

---

# 🛠️ PART C — READING AND WRITING FILES

# 10. What Is File Reading?

Imagine file mein ye content hai:

```text
Hello Java
Welcome to File Handling
```

Tum Java ko bolte ho:

"File ke andar jo likha hai, mujhe dikhao."

This is file reading.

### Definition

File reading is the process of retrieving stored data from a file.

---

# 11. What Is File Writing?

Suppose tum ek empty file mein likhna chahte ho:

```text
Welcome to Java Internship!
```

Java file mein data write karegi.

This is file writing.

### Definition

File writing is the process of storing data into a file.

---

# 12. Understanding I/O

I/O stands for:

**Input / Output**

Input means data enters a program.

Output means data leaves a program.

Example:

```text
       FILE
         |
         | Read
         ▼
       JAVA
         |
         | Write
         ▼
       FILE
```

Java provides different I/O classes for different data types and use cases.

Two major categories:

1. Byte Streams.
2. Character Streams.

---

# 🔵 PART D — BYTE STREAMS

# 13. What Is a Byte?

A byte consists of 8 bits.

A byte can represent 256 different bit patterns.

Computers store files as bytes.

Example:

```text
01001000
```

This is one byte.

When interpreted using ASCII-compatible encoding, it represents `H`.

But bytes are not necessarily text.

An image, PDF, audio file and video file are also stored as bytes.

---

# 14. What Is a Byte Stream?

A Byte Stream reads and writes raw 8-bit bytes.

Java provides abstract base classes:

```java
InputStream
```

and:

```java
OutputStream
```

### InputStream

Reads bytes from a source.

### OutputStream

Writes bytes to a destination.

### Common Byte Stream Classes

| Class | Purpose |
|---|---|
| FileInputStream | Reads file bytes |
| FileOutputStream | Writes file bytes |
| BufferedInputStream | Buffers byte input |
| BufferedOutputStream | Buffers byte output |
| DataInputStream | Reads Java primitive values |
| DataOutputStream | Writes Java primitive values |
| ObjectInputStream | Reads serialized objects |
| ObjectOutputStream | Writes serialized objects |

---

# 15. FileInputStream

It reads bytes from a file.

### Syntax

```java
FileInputStream input =
    new FileInputStream("photo.jpg");
```

### Example — Reading a Text File as Bytes

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            FileInputStream input =
                new FileInputStream("student.txt");

            int data;

            while ((data = input.read()) != -1) {

                System.out.print((char) data);

            }

            input.close();

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

### Output

If file contains:

```text
Hello Java
```

Output:

```text
Hello Java
```

### Understanding read()

```java
input.read()
```

Returns:

- A byte value from 0 to 255.
- `-1` when the end of the stream is reached.

The result is returned as an int so that `-1` can represent end-of-stream without conflicting with valid byte values.

### Important

This example casts bytes directly to characters.

That is suitable only for simple ASCII-compatible text.

For general Unicode text, use character streams or explicitly decode bytes using the correct charset.

---

# 16. FileOutputStream

It writes bytes into a file.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            FileOutputStream output =
                new FileOutputStream("student.txt");

            String message =
                "Hello Java File Handling!";

            byte[] data =
                message.getBytes();

            output.write(data);

            output.close();

            System.out.println("Data written!");

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

Output:

```text
Data written!
```

File content:

```text
Hello Java File Handling!
```

### Important: Overwrite vs Append

By default:

```java
new FileOutputStream("student.txt")
```

opens the file for writing and truncates existing content.

To append:

```java
new FileOutputStream("student.txt", true)
```

Example:

```java
FileOutputStream output =
    new FileOutputStream("student.txt", true);
```

The second argument `true` enables append mode.

---

# 17. Copying a File Using Byte Streams

Imagine tumhe image copy karni hai.

Source:

```text
photo.jpg
```

Destination:

```text
backup.jpg
```

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            FileInputStream input =
                new FileInputStream("photo.jpg");

            FileOutputStream output =
                new FileOutputStream("backup.jpg");

            int data;

            while ((data = input.read()) != -1) {

                output.write(data);

            }

            input.close();

            output.close();

            System.out.println("File copied!");

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

### Important

This demonstrates the concept.

For production code, use buffering or Java NIO `Files.copy()` instead of copying one byte at a time.

---

# 🟢 PART E — CHARACTER STREAMS

# 18. What Is a Character Stream?

Imagine tum ek text file read kar rahe ho:

```text
नमस्ते
Hello
こんにちは
```

Text can contain characters from many languages.

Reading raw bytes and directly casting each byte to char is not generally correct for Unicode text.

Java provides character streams to work with text.

Main abstract classes:

```java
Reader
```

and:

```java
Writer
```

### Reader

Reads characters.

### Writer

Writes characters.

### Common Character Stream Classes

| Class | Purpose |
|---|---|
| FileReader | Reads text characters from files |
| FileWriter | Writes text characters to files |
| BufferedReader | Buffers character input |
| BufferedWriter | Buffers character output |
| InputStreamReader | Converts bytes into characters |
| OutputStreamWriter | Converts characters into bytes |

---

# 19. FileReader

Reads text from a file.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            FileReader reader =
                new FileReader("student.txt");

            int character;

            while ((character = reader.read()) != -1) {

                System.out.print((char) character);

            }

            reader.close();

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

### Output

```text
Hello Java
```

### Character Encoding

Modern Java versions support charset-aware constructors.

Example:

```java
FileReader reader =
    new FileReader(
        "student.txt",
        java.nio.charset.StandardCharsets.UTF_8
    );
```

Using an explicit charset makes the expected text encoding clear.

---

# 20. FileWriter

Writes text into a file.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            FileWriter writer =
                new FileWriter("student.txt");

            writer.write("Welcome to Java!");

            writer.close();

            System.out.println("Text saved!");

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

File content:

```text
Welcome to Java!
```

### Append Mode

```java
FileWriter writer =
    new FileWriter("student.txt", true);
```

This appends text instead of truncating existing content.

### Charset-Aware Constructor

```java
FileWriter writer =
    new FileWriter(
        "student.txt",
        StandardCharsets.UTF_8
    );
```

This constructor is available in modern Java releases.

---

# 21. Byte Stream vs Character Stream

Very important AKTU question.

| Byte Stream | Character Stream |
|---|---|
| Processes bytes | Processes characters |
| Uses InputStream and OutputStream | Uses Reader and Writer |
| Suitable for binary data | Suitable for text |
| Does not itself decode text | Performs character encoding/decoding |
| Example: FileInputStream | Example: FileReader |

### When to Use What?

| Requirement | Recommended Approach |
|---|---|
| Copy image | Byte stream or Files.copy() |
| Copy PDF | Byte stream or Files.copy() |
| Read text file | Reader |
| Write text file | Writer |
| Read UTF-8 text | Reader with explicit UTF-8 |
| Transfer raw binary data | InputStream / OutputStream |

---

# 🚀 PART F — BUFFERED I/O

# 22. What Is Buffering?

Imagine tumhe 1,000 pages print karne hain.

Printer ko har single letter ke liye alag command doge?

Printer bolega:

"Bhai, ek saath bhej do!" 😂

Buffering mein data temporarily memory mein collect kiya jaata hai.

Then data is processed in larger chunks.

### Definition

Buffering is a technique in which data is temporarily stored in memory before being read or written.

### Benefits

- Reduces expensive I/O operations.
- Improves throughput in many workloads.
- Allows convenient line-based reading.
- Reduces repeated interaction with the underlying source or destination.

---

# 23. BufferedReader

It reads text efficiently using a character buffer.

It also provides:

```java
readLine()
```

### Example

File:

```text
Aman
Rahul
Sneha
```

Program:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            BufferedReader reader =
                new BufferedReader(
                    new FileReader("students.txt")
                );

            String line;

            while ((line = reader.readLine()) != null) {

                System.out.println(line);

            }

            reader.close();

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

Output:

```text
Aman
Rahul
Sneha
```

### Important

`readLine()`:

- Returns a String for a line.
- Does not include the line terminator.
- Returns null at end-of-file.

---

# 24. BufferedWriter

Writes text using a character buffer.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            BufferedWriter writer =
                new BufferedWriter(
                    new FileWriter("students.txt")
                );

            writer.write("Aman");

            writer.newLine();

            writer.write("Rahul");

            writer.newLine();

            writer.write("Sneha");

            writer.close();

            System.out.println("Data saved!");

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

File content:

```text
Aman
Rahul
Sneha
```

### Important

`newLine()` writes the platform's line separator.

---

# 25. BufferedInputStream and BufferedOutputStream

These classes provide buffering for byte streams.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try (

            BufferedInputStream input =
                new BufferedInputStream(
                    new FileInputStream("source.jpg")
                );

            BufferedOutputStream output =
                new BufferedOutputStream(
                    new FileOutputStream("copy.jpg")
                )

        ) {

            byte[] buffer = new byte[8192];

            int bytesRead;

            while (
                (bytesRead = input.read(buffer)) != -1
            ) {

                output.write(buffer, 0, bytesRead);

            }

            System.out.println("Copy completed!");

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Understanding the Buffer

```java
byte[] buffer = new byte[8192];
```

Creates an 8 KB buffer.

Instead of processing one byte per loop, we process chunks of bytes.

### Important

The exact optimal buffer size depends on workload and environment.

---

# 🧹 PART G — TRY-WITH-RESOURCES

# 26. Why Do We Need Resource Management?

Imagine tumne file open ki:

```java
FileReader reader =
    new FileReader("student.txt");
```

Then an exception occurs.

You forget to close the reader.

Now resources may remain open longer than necessary.

This can cause:

- Resource leaks.
- Locked files on some platforms.
- File descriptor exhaustion.
- Unexpected application behavior.

### Traditional Approach

```java
FileReader reader = null;

try {

    reader = new FileReader("student.txt");

    // Read file

} catch (IOException e) {

    e.printStackTrace();

} finally {

    if (reader != null) {

        try {

            reader.close();

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

This works but requires a lot of code.

### Better Approach — Try-with-Resources

Introduced in Java 7.

```java
try (
    FileReader reader =
        new FileReader("student.txt")
) {

    int data;

    while ((data = reader.read()) != -1) {

        System.out.print((char) data);

    }

} catch (IOException e) {

    e.printStackTrace();

}
```

Java automatically closes the resource when the try block finishes.

### Definition

Try-with-resources is a Java construct that automatically closes resources implementing AutoCloseable.

### Multiple Resources

```java
try (

    BufferedReader reader =
        new BufferedReader(
            new FileReader("input.txt")
        );

    BufferedWriter writer =
        new BufferedWriter(
            new FileWriter("output.txt")
        )

) {

    String line;

    while ((line = reader.readLine()) != null) {

        writer.write(line);

        writer.newLine();

    }

} catch (IOException e) {

    e.printStackTrace();

}
```

Resources are closed automatically in reverse order of their declaration.

### Important

A resource must implement:

```java
AutoCloseable
```

`Closeable` extends AutoCloseable.

---

# 27. What Are Suppressed Exceptions?

Imagine:

1. File reading fails.
2. Closing the resource also fails.

Which exception should Java preserve?

Java preserves the primary exception and records exceptions thrown during automatic closing as suppressed exceptions.

You can inspect them:

```java
try {

    // Resource operations

} catch (Exception e) {

    for (Throwable suppressed : e.getSuppressed()) {

        System.out.println(suppressed);

    }

}
```

This is a useful advanced debugging concept.

---

# ⚠️ PART H — EXCEPTION HANDLING IN FILE OPERATIONS

# 28. Common File Exceptions

| Exception | Meaning |
|---|---|
| IOException | General I/O failure |
| FileNotFoundException | File cannot be found or opened as requested |
| EOFException | Unexpected end of input in certain data streams |
| SecurityException | Security restriction prevents an operation |
| NoSuchFileException | Path does not exist |
| AccessDeniedException | Access is denied |

### Example

```java
try {

    FileReader reader =
        new FileReader("missing.txt");

} catch (FileNotFoundException e) {

    System.out.println("File not found!");

}
```

### Professional Practice

Never assume a file always exists.

Always consider:

- Invalid path.
- Missing directory.
- Permission restrictions.
- Disk errors.
- Invalid encoding.
- Unexpected file content.
- Concurrent modifications.

---

# 📦 PART I — SERIALIZATION

# 29. What Is Serialization?

Imagine tumhare paas ek Student object hai.

```java
Student student =
    new Student(101, "Aman", 90);
```

You want to store this object's state in a file.

Instead of manually writing each field, Java provides object serialization.

### Definition

Serialization is the process of converting an object's state into a byte representation that can be stored or transmitted.

Simple language:

Object ko bytes mein convert karna, taaki uski state save ya transfer ki ja sake.

### Visual

```text
        JAVA OBJECT
             |
             |
             ▼
       SERIALIZATION
             |
             |
             ▼
          BYTES
             |
             |
             ▼
           FILE
```

### Applications

- Saving object state.
- Data exchange between Java applications.
- Certain caching systems.
- Legacy communication protocols.

### Important Security Warning

Java native serialization can be dangerous when deserializing untrusted data.

Do not deserialize arbitrary files or network input without a strong trust boundary and appropriate filtering.

For many modern applications, formats such as JSON or Protocol Buffers are preferable.

---

# 30. Serializable Interface

Java provides:

```java
java.io.Serializable
```

It is a marker interface.

### What Is a Marker Interface?

An interface with no abstract methods that marks a class as having a particular characteristic.

Example:

```java
class Student implements Serializable {

}
```

It tells Java that instances of this class are eligible for default serialization, subject to serialization rules.

### Important

`Serializable` does not provide serialization methods itself.

Java's serialization mechanism uses the object's class metadata and fields.

---

# 31. Creating a Serializable Class

```java
import java.io.*;

class Student implements Serializable {

    private static final long serialVersionUID = 1L;

    int rollNumber;

    String name;

    int marks;

    Student(int rollNumber, String name, int marks) {

        this.rollNumber = rollNumber;

        this.name = name;

        this.marks = marks;

    }

}
```

### Understanding serialVersionUID

It is a version identifier for a serializable class.

It helps Java determine whether a serialized object is compatible with the current class definition.

Declaring it explicitly is a good practice when native serialization is used.

---

# 32. ObjectOutputStream

It writes objects to an output stream.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        Student student =
            new Student(101, "Aman", 90);

        try (

            ObjectOutputStream output =
                new ObjectOutputStream(
                    new FileOutputStream("student.dat")
                )

        ) {

            output.writeObject(student);

            System.out.println("Object saved!");

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

Output:

```text
Object saved!
```

File:

```text
student.dat
```

The file contains a serialized binary representation, not ordinary readable text.

---

# 33. Deserialization

Serialization:

```text
Object → Bytes
```

Deserialization:

```text
Bytes → Object
```

### Definition

Deserialization is the process of reconstructing an object from its serialized representation.

### ObjectInputStream

It reads serialized objects.

Example:

```java
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try (

            ObjectInputStream input =
                new ObjectInputStream(
                    new FileInputStream("student.dat")
                )

        ) {

            Student student =
                (Student) input.readObject();

            System.out.println(student.name);

            System.out.println(student.rollNumber);

            System.out.println(student.marks);

        } catch (IOException | ClassNotFoundException e) {

            e.printStackTrace();

        }

    }

}
```

Possible output:

```text
Aman
101
90
```

### Important

`readObject()` returns Object.

Therefore, we cast it to Student.

`readObject()` can throw ClassNotFoundException if the class required for reconstruction cannot be found.

---

# 34. Complete Serialization and Deserialization Example

```java
import java.io.*;

class Student implements Serializable {

    private static final long serialVersionUID = 1L;

    int rollNumber;

    String name;

    int marks;

    Student(int rollNumber, String name, int marks) {

        this.rollNumber = rollNumber;

        this.name = name;

        this.marks = marks;

    }

}

public class Main {

    public static void main(String[] args) {

        Student original =
            new Student(101, "Aman", 90);

        // Serialization

        try (

            ObjectOutputStream output =
                new ObjectOutputStream(
                    new FileOutputStream("student.dat")
                )

        ) {

            output.writeObject(original);

            System.out.println("Serialization successful!");

        } catch (IOException e) {

            e.printStackTrace();

        }

        // Deserialization

        try (

            ObjectInputStream input =
                new ObjectInputStream(
                    new FileInputStream("student.dat")
                )

        ) {

            Student restored =
                (Student) input.readObject();

            System.out.println("Deserialization successful!");

            System.out.println(restored.name);

            System.out.println(restored.marks);

        } catch (IOException | ClassNotFoundException e) {

            e.printStackTrace();

        }

    }

}
```

Output:

```text
Serialization successful!

Deserialization successful!

Aman

90
```

---

# 35. What Is transient Keyword?

Imagine Student class mein password bhi stored hai.

```java
String password;
```

You don't want this field to be included in default serialization.

Java provides:

```java
transient
```

### Definition

The transient keyword marks an instance field to be excluded from default serialization.

Example:

```java
class Student implements Serializable {

    private static final long serialVersionUID = 1L;

    String name;

    transient String password;

}
```

When deserialized, the transient field receives its default value.

For a String reference:

```text
null
```

For an int:

```text
0
```

For a boolean:

```text
false
```

### Important

Transient is not encryption.

It does not secure data during normal runtime.

It only affects default Java serialization.

Also, static fields are class-level fields and are not serialized as part of an individual object's default instance state.

### Security Practice

Never treat native serialization as a secure way to store passwords or secrets.

Use proper password hashing and secure secret management.

---

# 36. Important Serialization Rules

1. The class must implement Serializable for ordinary default serialization.
2. Non-serializable fields can cause NotSerializableException unless handled appropriately.
3. Static fields are not part of default serialized instance state.
4. Transient fields are excluded from default serialization.
5. serialVersionUID helps with class version compatibility.
6. ObjectInputStream reconstructs objects.
7. ObjectOutputStream writes objects.
8. Deserializing untrusted data is dangerous.
9. Object graphs can include references to other objects.
10. Serialization preserves object-reference relationships within a serialized object graph.

---

# 🧠 PART J — JAVA NIO

# 37. What Is Java NIO?

NIO stands for:

**New I/O**

Java NIO was introduced in Java 1.4.

It provides a different approach to input/output operations.

Its major concepts include:

- Buffers.
- Channels.
- Selectors.
- Paths.
- Files.

Java 7 introduced NIO.2, which significantly expanded filesystem support through the `java.nio.file` package.

### Traditional I/O vs NIO

| Traditional I/O | NIO |
|---|---|
| Stream-oriented | Buffer and channel-oriented |
| Commonly processes data through streams | Channels transfer data through buffers |
| Often simpler for straightforward operations | Offers additional I/O abstractions |
| Uses java.io | Uses java.nio |
| Example: FileInputStream | Example: FileChannel |

### Important

NIO does not simply mean asynchronous I/O.

NIO provides several capabilities, including blocking and non-blocking operations.

---

# 38. What Is Path?

Java provides:

```java
java.nio.file.Path
```

Path represents a filesystem path.

Example:

```java
import java.nio.file.*;

public class Main {

    public static void main(String[] args) {

        Path path =
            Paths.get("students.txt");

        System.out.println(path);

    }

}
```

Output:

```text
students.txt
```

### Modern Alternative

You can also use:

```java
Path path =
    Path.of("students.txt");
```

`Path.of()` was introduced in Java 11.

### Important Path Methods

| Method | Purpose |
|---|---|
| getFileName() | Returns final path component |
| getParent() | Returns parent path |
| getRoot() | Returns root component |
| toAbsolutePath() | Converts to absolute path |
| normalize() | Removes redundant path elements |
| resolve() | Combines paths |
| relativize() | Creates relative path between paths |
| startsWith() | Checks path prefix |
| endsWith() | Checks path suffix |

Example:

```java
Path path =
    Path.of("data/students.txt");

System.out.println(path.getFileName());

System.out.println(path.getParent());

System.out.println(path.toAbsolutePath());
```

---

# 39. What Is Paths?

Java provides:

```java
java.nio.file.Paths
```

It provides factory methods to create Path objects.

Example:

```java
Path path =
    Paths.get("data", "students.txt");
```

This builds a path using filesystem-aware path components.

### Paths.get() vs Path.of()

Both can create Path objects.

Modern Java code can prefer:

```java
Path.of("data", "students.txt");
```

`Path.of()` was added in Java 11.

---

# 40. Files Utility Class

Java provides:

```java
java.nio.file.Files
```

It contains static utility methods for filesystem operations.

Important methods:

| Method | Purpose |
|---|---|
| exists() | Checks whether path exists |
| notExists() | Checks whether path definitely does not exist |
| createFile() | Creates file |
| createDirectory() | Creates directory |
| createDirectories() | Creates directory hierarchy |
| readString() | Reads complete text file |
| writeString() | Writes text |
| readAllBytes() | Reads all file bytes |
| readAllLines() | Reads all lines |
| write() | Writes bytes or lines |
| copy() | Copies file |
| move() | Moves file |
| delete() | Deletes file |
| deleteIfExists() | Deletes if present |
| size() | Returns size in bytes |
| list() | Lists directory entries as a Stream |
| walk() | Traverses directory trees as a Stream |

---

# 41. Creating Files Using NIO

```java
import java.nio.file.*;

public class Main {

    public static void main(String[] args) {

        try {

            Path path =
                Path.of("student.txt");

            Files.createFile(path);

            System.out.println("File created!");

        } catch (FileAlreadyExistsException e) {

            System.out.println("File already exists!");

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Creating Directories

```java
Path path =
    Path.of("data/students/reports");

Files.createDirectories(path);
```

This creates missing parent directories as needed.

---

# 42. Reading a Text File Using Files.readString()

Available since Java 11.

```java
import java.nio.file.*;
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            String content =
                Files.readString(
                    Path.of("student.txt")
                );

            System.out.println(content);

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Explicit UTF-8

```java
String content =
    Files.readString(
        Path.of("student.txt"),
        StandardCharsets.UTF_8
    );
```

This makes the encoding explicit.

### Important

`readString()` reads the complete file into memory.

Avoid using it blindly for very large files.

---

# 43. Writing a Text File Using Files.writeString()

Available since Java 11.

```java
import java.nio.file.*;

public class Main {

    public static void main(String[] args) {

        try {

            Files.writeString(
                Path.of("student.txt"),
                "Welcome to Java NIO!"
            );

            System.out.println("File written!");

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Appending Content

```java
Files.writeString(

    Path.of("student.txt"),

    "New Student\n",

    StandardOpenOption.CREATE,

    StandardOpenOption.APPEND

);
```

This creates the file if needed and appends the content.

---

# 44. Reading All Lines

```java
List<String> lines =
    Files.readAllLines(
        Path.of("students.txt"),
        StandardCharsets.UTF_8
    );
```

Display:

```java
lines.forEach(System.out::println);
```

### Important

`readAllLines()` loads all lines into memory.

For large files, consider streaming the lines:

```java
try (
    Stream<String> lines =
        Files.lines(Path.of("students.txt"))
) {

    lines.forEach(System.out::println);

}
```

Important: `Files.lines()` returns a Stream backed by an open file resource, so it should be closed. Try-with-resources handles this.

---

# 45. Reading All Bytes

```java
byte[] data =
    Files.readAllBytes(
        Path.of("photo.jpg")
    );
```

Useful when the entire file is reasonably small and needs to be loaded into memory.

For large files, prefer streaming or channel-based approaches.

---

# 46. File Copying Using NIO

```java
import java.nio.file.*;

public class Main {

    public static void main(String[] args) {

        try {

            Files.copy(
                Path.of("source.txt"),
                Path.of("backup.txt")
            );

            System.out.println("File copied!");

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Replace Existing File

```java
Files.copy(

    Path.of("source.txt"),

    Path.of("backup.txt"),

    StandardCopyOption.REPLACE_EXISTING

);
```

### Important

Without `REPLACE_EXISTING`, copying to an existing target normally fails.

---

# 47. Moving Files Using NIO

```java
Files.move(

    Path.of("old.txt"),

    Path.of("new.txt")

);
```

This moves or renames a file.

### Replace Existing Destination

```java
Files.move(

    Path.of("old.txt"),

    Path.of("new.txt"),

    StandardCopyOption.REPLACE_EXISTING

);
```

### Atomic Move

```java
Files.move(

    Path.of("old.txt"),

    Path.of("new.txt"),

    StandardCopyOption.ATOMIC_MOVE

);
```

An atomic move is requested, but support depends on the filesystem and provider.

If unsupported, an AtomicMoveNotSupportedException can occur.

---

# 48. Deleting Files Using NIO

```java
Files.delete(
    Path.of("student.txt")
);
```

If the file does not exist, this throws an exception.

Alternative:

```java
boolean deleted =
    Files.deleteIfExists(
        Path.of("student.txt")
    );
```

Returns:

- true if deleted.
- false if it did not exist.

### Important

`Files.delete()` does not recursively delete a non-empty directory.

Recursive directory deletion requires visiting and deleting its contents safely.

---

# 📊 PART K — FILE METADATA

# 49. What Is File Metadata?

Metadata means information about a file.

Examples:

- File size.
- Creation time.
- Modification time.
- Last access time.
- File type.
- Permissions.
- Owner.

### Example

```java
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.io.*;

public class Main {

    public static void main(String[] args) {

        try {

            Path path =
                Path.of("student.txt");

            BasicFileAttributes attributes =
                Files.readAttributes(
                    path,
                    BasicFileAttributes.class
                );

            System.out.println(
                "Size: " + attributes.size()
            );

            System.out.println(
                "Directory: " + attributes.isDirectory()
            );

            System.out.println(
                "Regular File: " + attributes.isRegularFile()
            );

            System.out.println(
                "Creation Time: " + attributes.creationTime()
            );

            System.out.println(
                "Modified Time: " + attributes.lastModifiedTime()
            );

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Important

Not every filesystem provides every metadata field with identical precision or support.

---

# ⚡ PART L — BYTEBUFFER AND CHANNELS

# 50. What Is ByteBuffer?

Java NIO uses buffers.

A buffer is a container for data.

One important buffer is:

```java
ByteBuffer
```

It stores bytes.

### Definition

ByteBuffer is a buffer used to read, write and manipulate byte data.

Example:

```java
import java.nio.*;

public class Main {

    public static void main(String[] args) {

        ByteBuffer buffer =
            ByteBuffer.allocate(10);

        buffer.put((byte) 65);

        buffer.put((byte) 66);

        buffer.put((byte) 67);

        buffer.flip();

        while (buffer.hasRemaining()) {

            System.out.println(buffer.get());

        }

    }

}
```

Output:

```text
65
66
67
```

### Understanding the Operations

```java
ByteBuffer.allocate(10);
```

Creates a buffer with capacity 10.

```java
buffer.put((byte) 65);
```

Writes a byte into the buffer.

```java
buffer.flip();
```

Switches the buffer from writing mode to reading mode.

```java
buffer.get();
```

Reads a byte.

```java
buffer.hasRemaining();
```

Checks whether unread data remains.

---

# 51. Understanding Buffer Properties

A Buffer has four important properties:

| Property | Meaning |
|---|---|
| Capacity | Maximum number of elements |
| Position | Current read/write position |
| Limit | Boundary for reading or writing |
| Mark | Saved position for reset |

### Example

```java
ByteBuffer buffer =
    ByteBuffer.allocate(10);
```

Initially:

```text
Capacity = 10

Position = 0

Limit = 10
```

After:

```java
buffer.put((byte) 65);
```

Conceptually:

```text
Capacity = 10

Position = 1

Limit = 10
```

After:

```java
buffer.flip();
```

Conceptually:

```text
Capacity = 10

Position = 0

Limit = 1
```

Now the buffer is ready for reading the one written byte.

### Other Important Methods

```java
clear()
rewind()
mark()
reset()
remaining()
hasRemaining()
compact()
```

### clear()

Prepares the buffer for writing again.

It does not erase the underlying bytes.

### rewind()

Moves position back to zero for rereading within the current limit.

### compact()

Preserves unread data and prepares the buffer for further writing.

---

# 52. What Is a Channel?

A Channel represents a connection to an I/O entity.

Examples:

- FileChannel.
- SocketChannel.
- ServerSocketChannel.
- DatagramChannel.

Unlike streams, channels work with buffers.

### Definition

A Channel is an abstraction for reading data from or writing data to an I/O source or destination.

### FileChannel Example

```java
import java.io.*;
import java.nio.*;
import java.nio.channels.*;
import java.nio.file.*;

public class Main {

    public static void main(String[] args) {

        try (

            FileChannel channel =
                FileChannel.open(
                    Path.of("student.txt"),
                    StandardOpenOption.READ
                )

        ) {

            ByteBuffer buffer =
                ByteBuffer.allocate(1024);

            while (channel.read(buffer) != -1) {

                buffer.flip();

                while (buffer.hasRemaining()) {

                    System.out.print(
                        (char) buffer.get()
                    );

                }

                buffer.clear();

            }

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

This example reads file bytes and displays them as characters.

As with byte-stream examples, direct byte-to-char conversion is suitable only for simple ASCII-compatible text. Use a CharsetDecoder for general Unicode text.

---

# 53. What Is Selector?

A Selector is an important NIO component for multiplexed non-blocking I/O.

It allows one thread to monitor multiple selectable channels.

Commonly used with:

- SocketChannel.
- ServerSocketChannel.
- DatagramChannel.

### Simple Understanding

Imagine one security guard monitoring multiple gates.

Instead of creating a separate guard for every gate, one guard checks which gates are ready for activity.

That is the basic idea of Selector-based I/O.

### Important

FileChannel is not generally selectable through the Selector mechanism.

Selector is primarily useful for network channels.

---

# 🏢 PART M — HYPOTHETICAL INDUSTRY REALITY CHECK

# 54. Industry Scenario — Document Management System

Imagine a company builds a document management application.

Users upload:

- PDF files.
- Text documents.
- Images.
- Reports.

Requirements:

1. Save uploaded files.
2. Read text documents.
3. Copy files into backup directories.
4. Move processed documents.
5. Record file metadata.
6. Generate reports.
7. Avoid resource leaks.
8. Handle large files safely.

### Hypothetical Production Problem

Suppose users report that large document uploads sometimes fail.

Possible root causes:

- Reading the entire file into memory.
- Insufficient disk space.
- Invalid paths.
- Permission issues.
- Network interruption.
- Unclosed resources.
- Concurrent writes to the same destination.
- Incorrect handling of file names.

### Engineering Solution

1. Use streaming for large data.
2. Validate destination paths.
3. Use safe resource management.
4. Handle partial failures.
5. Avoid loading large files entirely into RAM.
6. Use temporary files where appropriate.
7. Move completed files into their final location.
8. Log meaningful error details.
9. Apply upload size limits.
10. Enforce authorization and access controls.

### Example — Large File Copy

```java
import java.io.*;
import java.nio.file.*;

public class Main {

    public static void main(String[] args) {

        Path source =
            Path.of("large-document.pdf");

        Path destination =
            Path.of("backup/large-document.pdf");

        try {

            Files.createDirectories(
                destination.getParent()
            );

            Files.copy(

                source,

                destination,

                StandardCopyOption.REPLACE_EXISTING

            );

            System.out.println("Backup completed!");

        } catch (IOException e) {

            e.printStackTrace();

        }

    }

}
```

### Testing Strategy

| Test | Expected Result |
|---|---|
| Small file | Successfully copied |
| Large file | No unnecessary whole-file memory loading |
| Missing source | Appropriate error |
| Existing destination | Replacement according to policy |
| Read-only destination | Access failure handled |
| Empty file | Correctly handled |
| Unicode text | Correct encoding |
| Invalid path | Error handled |
| Disk full | Failure reported |
| Concurrent uploads | No unintended overwrites |

### Engineering Trade-Offs

| Approach | Advantage | Limitation |
|---|---|---|
| FileInputStream | Simple byte input | Manual resource handling unless wrapped |
| Buffered streams | Convenient buffered processing | Extra buffer management |
| Reader/Writer | Character-oriented text handling | Encoding must be considered |
| Files.readString() | Very convenient | Loads entire file into memory |
| Files.copy() | Simple filesystem copy | Less control over custom transformation |
| FileChannel | Buffer and channel control | More complex API |

### Career Connection

File handling is important in:

- Backend engineering.
- Android application development.
- Linux systems programming.
- Document management.
- Log processing.
- Backup systems.
- Data migration.
- File upload services.

---

# 🔐 PART N — FILE SECURITY & PROFESSIONAL PRACTICES

# 55. Senior Developer Rules

### Rule 1 — Never Trust User-Supplied Paths

A malicious user may try path traversal.

Example:

```text
../../secret.txt
```

This attempts to access a file outside the intended directory.

Validate and constrain paths.

### Rule 2 — Avoid Hardcoded Absolute Paths

Bad:

```java
"C:\\Users\\Aman\\Desktop\\student.txt"
```

Better:

```java
Path.of("data", "student.txt");
```

### Rule 3 — Use Explicit Character Encoding

Prefer:

```java
StandardCharsets.UTF_8
```

when UTF-8 is the required encoding.

### Rule 4 — Use Try-with-Resources

Avoid leaking file handles.

### Rule 5 — Do Not Load Huge Files Completely

Avoid:

```java
Files.readAllBytes(path);
```

for arbitrarily large files.

Prefer streaming.

### Rule 6 — Do Not Deserialize Untrusted Input

Native Java deserialization can execute dangerous gadget-chain behavior in vulnerable environments.

Use trusted sources and appropriate deserialization filters, or choose safer data formats.

### Rule 7 — Validate File Types

Do not trust extensions alone.

Inspect content where appropriate.

### Rule 8 — Protect Sensitive Data

Do not store passwords or secret keys as plain text.

### Rule 9 — Handle Concurrent Access

Multiple threads or processes may access the same file.

Consider locking, atomic operations and coordination where needed.

### Rule 10 — Test Failure Scenarios

Test permissions, disk errors, missing files and unexpected content.

---

# 🧪 PART O — COMPLETE INTERNSHIP PROJECT

# 56. Project — Student File Management System

Now we will combine the concepts learned in this chapter.

### Project Requirements

Create an application that can:

1. Create a student data directory.
2. Save student records.
3. Read student records.
4. Append new records.
5. Create backup files.
6. Display file metadata.
7. Handle missing files.
8. Use UTF-8 encoding.
9. Use try-with-resources.
10. Handle exceptions properly.

### Folder Structure

```text
StudentFileSystem/
│
├── src/
│   └── Main.java
│
└── data/
    ├── students.txt
    └── backup/
        └── students-backup.txt
```

### Complete Program

```java
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.*;

public class Main {

    private static final Path DATA_DIRECTORY =
        Path.of("data");

    private static final Path STUDENT_FILE =
        DATA_DIRECTORY.resolve("students.txt");

    private static final Path BACKUP_DIRECTORY =
        DATA_DIRECTORY.resolve("backup");

    private static final Path BACKUP_FILE =
        BACKUP_DIRECTORY.resolve("students-backup.txt");


    // Create required directories

    public static void initialize() throws IOException {

        Files.createDirectories(BACKUP_DIRECTORY);

        if (Files.notExists(STUDENT_FILE)) {

            Files.createFile(STUDENT_FILE);

        }

    }


    // Add a student

    public static void addStudent(
        String name,
        int rollNumber,
        int marks
    ) throws IOException {

        String record =
            rollNumber + "," +
            name + "," +
            marks;

        Files.writeString(

            STUDENT_FILE,

            record + System.lineSeparator(),

            StandardCharsets.UTF_8,

            StandardOpenOption.CREATE,

            StandardOpenOption.APPEND

        );

    }


    // Display all students

    public static void displayStudents() throws IOException {

        System.out.println("\nSTUDENT RECORDS");

        try (
            BufferedReader reader =
                Files.newBufferedReader(
                    STUDENT_FILE,
                    StandardCharsets.UTF_8
                )
        ) {

            String line;

            while ((line = reader.readLine()) != null) {

                System.out.println(line);

            }

        }

    }


    // Create backup

    public static void createBackup() throws IOException {

        Files.copy(

            STUDENT_FILE,

            BACKUP_FILE,

            StandardCopyOption.REPLACE_EXISTING

        );

        System.out.println("\nBackup created!");

    }


    // Display file information

    public static void displayFileInformation()
        throws IOException {

        BasicFileAttributes attributes =
            Files.readAttributes(

                STUDENT_FILE,

                BasicFileAttributes.class

            );

        System.out.println("\nFILE INFORMATION");

        System.out.println(
            "Name: " + STUDENT_FILE.getFileName()
        );

        System.out.println(
            "Size: " + attributes.size() + " bytes"
        );

        System.out.println(
            "Last Modified: " + attributes.lastModifiedTime()
        );

        System.out.println(
            "Regular File: " + attributes.isRegularFile()
        );

    }


    public static void main(String[] args) {

        try {

            initialize();

            addStudent("Aman", 101, 90);

            addStudent("Rahul", 102, 75);

            addStudent("Sneha", 103, 95);

            displayStudents();

            createBackup();

            displayFileInformation();

        } catch (IOException e) {

            System.out.println(
                "File operation failed: " + e.getMessage()
            );

        }

    }

}
```

### Expected Output

```text
STUDENT RECORDS

101,Aman,90
102,Rahul,75
103,Sneha,95

Backup created!

FILE INFORMATION

Name: students.txt

Size: 42 bytes

Last Modified: [Timestamp]

Regular File: true
```

The exact file size and timestamp depend on the actual contents and environment.

### Important Project Limitations

This is an educational project.

A production student-management system should also consider:

- CSV escaping rules.
- Input validation.
- Duplicate roll numbers.
- Atomic file updates.
- Concurrent access.
- Data integrity.
- Backup rotation.
- Error recovery.
- Database persistence for larger applications.

Also, this example appends records every time it runs. Running it repeatedly will create duplicate records.

---

# 🎓 PART P — AKTU SEMESTER EXAM PREPARATION

# 57. Important 2-Mark Questions

1. Define File Handling.
2. What is a File?
3. What is a Directory?
4. Define Input and Output.
5. What is File Class?
6. What is FileInputStream?
7. What is FileOutputStream?
8. Define Byte Stream.
9. Define Character Stream.
10. What is FileReader?
11. What is FileWriter?
12. What is BufferedReader?
13. What is BufferedWriter?
14. What is Serialization?
15. What is Deserialization?
16. What is Serializable Interface?
17. What is transient keyword?
18. Define Java NIO.
19. What is Path?
20. What is ByteBuffer?
21. What is FileChannel?
22. What is Try-with-Resources?
23. What is EOF?
24. What is serialVersionUID?

# 58. Important 5-Mark Questions

1. Explain File Handling in Java.
2. Explain File class and its important methods.
3. Differentiate Byte Streams and Character Streams.
4. Explain FileInputStream and FileOutputStream.
5. Explain FileReader and FileWriter.
6. Explain BufferedReader and BufferedWriter.
7. Explain Try-with-Resources.
8. Explain Serialization and Deserialization.
9. Explain Serializable Interface.
10. Explain transient keyword.
11. Explain Java NIO.
12. Differentiate traditional I/O and NIO.
13. Explain Path and Paths.
14. Explain Files utility class.
15. Explain ByteBuffer and its methods.
16. Explain FileChannel.

# 59. Important 10-Mark Questions

1. Explain Java File Handling with suitable programs.
2. Explain Byte Streams and Character Streams in detail.
3. Explain FileInputStream and FileOutputStream with programs.
4. Explain FileReader, FileWriter, BufferedReader and BufferedWriter.
5. Explain Serialization and Deserialization with a complete Java program.
6. Explain Serializable interface and transient keyword.
7. Explain Java NIO architecture and its components.
8. Explain ByteBuffer and Channel with suitable examples.
9. Differentiate Java I/O and NIO.
10. Develop a Student File Management System using Java File Handling.

### AKTU Answer-Writing Strategy

For File Handling:

1. Definition.
2. File class.
3. Important methods.
4. File creation.
5. Reading and writing program.

For Byte and Character Streams:

1. Definition.
2. Class hierarchy.
3. Difference table.
4. Example programs.
5. Applications.

For Serialization:

1. Definition.
2. Serializable interface.
3. ObjectOutputStream.
4. ObjectInputStream.
5. transient keyword.
6. Complete program.

For Java NIO:

1. Definition.
2. Difference from traditional I/O.
3. Path.
4. Files.
5. Buffer.
6. Channel.
7. Applications.

---

# 🧪 PART Q — INTERNSHIP ASSIGNMENTS

# 60. Beginner Assignment — Text File Manager

Build a program that:

1. Creates a text file.
2. Writes a message.
3. Reads the message.
4. Appends additional text.
5. Counts the number of lines.
6. Displays file size.
7. Checks whether the file exists.
8. Deletes the file.

**Skills Tested:**

- File class.
- FileReader.
- FileWriter.
- BufferedReader.
- BufferedWriter.
- Files API.

---

# 61. Intermediate Assignment — Image Backup System

Build a file backup application.

Requirements:

1. Accept a source file path.
2. Accept a destination path.
3. Copy the file.
4. Check whether the destination exists.
5. Display file size.
6. Display modification time.
7. Handle missing source files.
8. Handle permission errors.
9. Support replacement.
10. Use try-with-resources where appropriate.

**Skills Tested:**

- Byte Streams.
- NIO.
- Path.
- Files.copy().
- File Metadata.
- Exception Handling.

---

# 62. Engineering Challenge — Document Management Engine

Build a reusable file-management system.

Requirements:

1. Create directories.
2. Save documents.
3. Read documents.
4. Copy documents.
5. Move documents.
6. Delete documents.
7. Generate metadata reports.
8. Support UTF-8 text.
9. Support large-file streaming.
10. Handle concurrent access.
11. Validate paths.
12. Write automated tests.
13. Implement backup recovery.
14. Document failure-handling behavior.

**Skills Tested:**

- Java I/O.
- Java NIO.
- Buffering.
- File Metadata.
- Resource Management.
- Security.
- System Design.

---

# 🧠 PART R — FINAL KNOWLEDGE CHECK

Try answering without looking at the notes.

### File Fundamentals

1. What is File Handling?
2. What is a File?
3. What is a Directory?
4. Differentiate Absolute Path and Relative Path.
5. Why is File Handling needed?
6. What is File Class?
7. Differentiate mkdir() and mkdirs().

### I/O Streams

8. What is I/O?
9. What is Byte Stream?
10. What is Character Stream?
11. Differentiate InputStream and OutputStream.
12. Explain FileInputStream.
13. Explain FileOutputStream.
14. Explain FileReader.
15. Explain FileWriter.
16. Differentiate Byte Streams and Character Streams.
17. What is EOF?
18. What is Buffering?

### Buffered I/O

19. Explain BufferedReader.
20. Explain BufferedWriter.
21. Differentiate FileReader and BufferedReader.
22. What is readLine()?
23. Explain BufferedInputStream.
24. Explain BufferedOutputStream.

### Resource Management

25. What is Try-with-Resources?
26. What is AutoCloseable?
27. What is Closeable?
28. What are Suppressed Exceptions?
29. Why should resources be closed?

### Serialization

30. Define Serialization.
31. Define Deserialization.
32. What is Serializable?
33. What is a Marker Interface?
34. Explain ObjectOutputStream.
35. Explain ObjectInputStream.
36. What is serialVersionUID?
37. Explain transient.
38. Why is native deserialization risky?

### Java NIO

39. What is Java NIO?
40. What is Path?
41. What is Paths?
42. What is Files?
43. Differentiate File and Path.
44. Explain Files.readString().
45. Explain Files.writeString().
46. Explain Files.copy().
47. Explain Files.move().
48. What is ByteBuffer?
49. Explain Capacity, Position and Limit.
50. What is Channel?
51. What is FileChannel?
52. What is Selector?

### Engineering

53. Why should large files not always be loaded into memory?
54. Why is explicit UTF-8 encoding useful?
55. What is Path Traversal?
56. How can Try-with-Resources prevent resource leaks?
57. When should we use Files.copy()?
58. What is the difference between file storage and database storage?
59. How should a file upload system handle invalid input?
60. Why is deserializing untrusted input dangerous?

---

# 🏁 63. INTERNSHIP DAY 28 — COMPLETION CHECKLIST

| Skill | Expected Ability |
|---|---|
| File Fundamentals | Understand files and directories |
| File Class | Create and inspect files |
| Paths | Understand file locations |
| FileInputStream | Read bytes |
| FileOutputStream | Write bytes |
| FileReader | Read text |
| FileWriter | Write text |
| BufferedReader | Read buffered text |
| BufferedWriter | Write buffered text |
| Byte Streams | Process binary data |
| Character Streams | Process text |
| Try-with-Resources | Manage resources safely |
| Exception Handling | Handle I/O errors |
| Serialization | Save object state |
| Deserialization | Restore object state |
| Serializable | Understand marker interface |
| transient | Exclude fields from default serialization |
| NIO | Understand modern I/O APIs |
| Path | Work with filesystem paths |
| Files | Perform filesystem operations |
| ByteBuffer | Understand buffer operations |
| Channel | Understand channel-based I/O |
| Metadata | Inspect file properties |
| Security | Handle unsafe paths and untrusted data |
| Engineering | Build file-management applications |

---

# 🎉 CONGRATULATIONS, JUNIOR JAVA DEVELOPER!

Aaj tumne Java ko files ke saath communicate karna sikha diya. 😂

Remember these important concepts:

### File Creation

```java
Files.createFile(path);
```

### Reading Text

```java
Files.readString(path);
```

### Writing Text

```java
Files.writeString(path, "Hello Java");
```

### Copying Files

```java
Files.copy(source, destination);
```

### Moving Files

```java
Files.move(source, destination);
```

### Deleting Files

```java
Files.deleteIfExists(path);
```

### Reading Lines

```java
Files.lines(path)
```

### Buffered Reading

```java
BufferedReader reader =
    Files.newBufferedReader(path);
```

### Serialization

```java
output.writeObject(student);
```

### Deserialization

```java
Student student =
    (Student) input.readObject();
```

### Resource Management

```java
try (BufferedReader reader = ...) {

    // Work with file

}
```

---

# 🧠 SENIOR ENGINEER'S FINAL ADVICE

A beginner says:

"I want to save some text."

A programmer says:

"I will use FileWriter."

A modern Java developer says:

"I can use Files.writeString() with an explicit charset."

An engineer asks:

- What happens if the file does not exist?
- What happens if the disk is full?
- Is the file large?
- Am I loading everything into RAM?
- Is the encoding correct?
- Can two users write simultaneously?
- What if the application crashes halfway through?
- Is the path safe?
- Are sensitive values protected?
- Can the file be recovered from a backup?

**File Handling is not merely reading and writing files. It is about managing persistent data, resources, failures and filesystem security.**

That is the mindset of a systems engineer. 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 29 — JDBC, Database Connectivity & SQL Integration

Next, we will teach Java how to communicate with databases.

### Upcoming Topics

1. Introduction to Databases.
2. File Storage vs Database.
3. Relational Database Concepts.
4. SQL Fundamentals.
5. Tables, Rows and Columns.
6. Primary Keys.
7. Foreign Keys.
8. JDBC Architecture.
9. JDBC Drivers.
10. JDBC Connection.
11. DriverManager.
12. Connection Interface.
13. Statement.
14. PreparedStatement.
15. ResultSet.
16. CRUD Operations.
17. INSERT.
18. SELECT.
19. UPDATE.
20. DELETE.
21. SQL Injection.
22. Transactions.
23. Commit and Rollback.
24. Batch Processing.
25. Connection Pooling.
26. Database Integration Project.

**Next mission: Java ko database se connect karenge, taaki student records sirf files mein nahi, proper database mein bhi store ho sakein!** 😂🗄️
