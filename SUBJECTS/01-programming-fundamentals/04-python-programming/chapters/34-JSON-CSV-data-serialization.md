# 🐍 Chapter 34 — JSON, CSV & Data Serialization

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Practical Engineering  
> **Chapter:** 34 of 42  
> **Level:** Beginner → Intermediate → Professional  
> **Focus:** Data Serialization, JSON, CSV, Python `json` Module, Python `csv` Module, Encoding, Decoding, Data Validation and Structured Data Exchange

---

# 🎯 1. Chapter Mission — Data Ko Applications Ke Beech Transfer Kaise Karenge?

Yaar, ek situation imagine karo! 😂

Tumne Python mein ek Student Management System develop kiya hai.

Application student information store karti hai:

```python
student = {
    "name": "Aman",
    "roll_number": 101,
    "branch": "CSE",
    "marks": [85, 90, 88]
}
```

Ab Director sahab bolte hain:

*"Beta, ye student data mujhe Excel mein chahiye. Aur ek doosri application ko bhi bhejna hai. Kya karoge?"* 😭

Tum bolte ho: "Sir, Python dictionary bhej deta hoon!"

Director: "Aur agar doosri application Python mein nahi bani ho toh?" 💀

Exactly! Problem yahi hai.

Python dictionary Python application ke andar useful hai, lekin different programming languages aur systems ke beech data exchange ke liye standardised formats ki zaroorat hoti hai.

Isi purpose ke liye hum JSON aur CSV jaise formats use karte hain.

## 📌 What Is Data Serialization?

**Serialization is the process of converting data structures or objects into a representation that can be stored or transmitted.**

Simple language mein:

Python object → transferable format.

**Deserialization** iska reverse process hai.

Transferable format → Python object.

### Basic Flow

```text
       PYTHON OBJECT
             |
             v
        SERIALIZATION
             |
             v
       JSON / CSV / OTHER
             |
             v
       STORE OR TRANSFER
             |
             v
       RECEIVE DATA
             |
             v
       DESERIALIZATION
             |
             v
       PYTHON OBJECT
```

## 🎓 Learning Outcomes

Chapter complete karne ke baad tum:

- Serialization aur deserialization explain kar paoge.
- JSON structure understand kar paoge.
- Python `json` module use kar paoge.
- JSON files read aur write kar paoge.
- JSON encoding aur decoding perform kar paoge.
- CSV format understand kar paoge.
- Python `csv` module use kar paoge.
- CSV files read, write aur append kar paoge.
- `DictReader` aur `DictWriter` use kar paoge.
- Unicode aur character encoding understand kar paoge.
- Data validation perform kar paoge.
- Invalid and malformed data handle kar paoge.
- Practical data exchange pipelines build kar paoge. 🚀

---

# 🧠 2. Why Do We Need Data Serialization?

Imagine karo tumhari application Python mein hai, lekin payment service Java mein developed hai.

Dono systems ko customer information exchange karni hai.

Python dictionary directly Java application ko pass nahi ki ja sakti as an ordinary in-memory Python object.

Dono systems ko ek mutually understood representation chahiye.

Example JSON:

```json
{
  "customer_id": 101,
  "name": "Aman",
  "active": true
}
```

Python, JavaScript, Java aur many other programming languages JSON support karti hain.

### Real-World Applications

| Application | Data Serialization Use |
|---|---|
| REST APIs | Client-server communication |
| Databases | Structured data storage |
| Mobile Applications | Backend communication |
| Data Engineering | Data pipelines |
| Machine Learning | Configuration and metadata |
| E-commerce | Orders and product data |
| Cloud Systems | Service-to-service communication |
| Analytics | CSV data exchange |

### Why Standard Formats Matter

- Interoperability.
- Data portability.
- Persistent storage.
- Network communication.
- Application integration.
- Structured data exchange.

**Engineering Insight:** Serialization systems ke beech data ko portable banati hai, lekin data ka meaning aur validation application ki responsibility rehti hai. ❤️

---

# 🔄 3. Serialization vs Deserialization

Dono terms ko clearly understand karte hain.

## 3.1 Serialization

Python dictionary:

```python
student = {
    "name": "Aman",
    "marks": 90
}
```

JSON string:

```json
{
  "name": "Aman",
  "marks": 90
}
```

Python object ko JSON representation mein convert karna serialization hai.

## 3.2 Deserialization

JSON string:

```json
{
  "name": "Aman",
  "marks": 90
}
```

Python dictionary:

```python
{
    "name": "Aman",
    "marks": 90
}
```

JSON representation ko Python object mein convert karna deserialization hai.

### Comparison

| Serialization | Deserialization |
|---|---|
| Object → Data representation | Data representation → Object |
| Encoding process | Decoding process |
| `json.dumps()` | `json.loads()` |
| `json.dump()` | `json.load()` |

### Remember This

```text
SERIALIZATION
Python Object → JSON Text

DESERIALIZATION
JSON Text → Python Object
```

😂 Bas bhai, direction yaad rakhna!

---

# 📦 4. Understanding JSON

JSON ka full form hai:

**JavaScript Object Notation**

JSON ek lightweight, text-based data interchange format hai.

Originally JavaScript object notation se inspired tha, lekin JSON language-independent data format hai.

### JSON Example

```json
{
  "name": "Aman",
  "age": 20,
  "is_student": true,
  "marks": [85, 90, 88],
  "address": {
    "city": "Kanpur",
    "country": "India"
  }
}
```

### JSON Structure

JSON mainly two structural concepts use karta hai:

1. Objects.
2. Arrays.

### 4.1 JSON Object

JSON object key-value pairs ka collection hota hai.

```json
{
  "name": "Aman",
  "age": 20
}
```

JSON object:

- Curly braces `{}` use karta hai.
- Keys strings honi chahiye.
- Key-value pairs comma-separated hote hain.
- Key aur value ke beech colon `:` hota hai.

### 4.2 JSON Array

JSON array ordered values ka collection hota hai.

```json
[
  "Python",
  "C",
  "C++",
  "Java"
]
```

Arrays square brackets `[]` use karte hain.

### Nested JSON

```json
{
  "student": {
    "name": "Aman",
    "roll_number": 101
  },
  "subjects": [
    {
      "name": "Python",
      "marks": 90
    },
    {
      "name": "DSA",
      "marks": 85
    }
  ]
}
```

Yahan object ke andar object aur array dono present hain.

**Real-world JSON frequently nested structures use karta hai.** 🌍

---

# 🔢 5. JSON Data Types

JSON limited set of data types support karta hai.

| JSON Type | Example |
|---|---|
| String | `"Aman"` |
| Number | `100`, `98.5` |
| Boolean | `true`, `false` |
| Null | `null` |
| Object | `{ "name": "Aman" }` |
| Array | `[10, 20, 30]` |

### Important Differences: Python vs JSON

| Python | JSON |
|---|---|
| `dict` | Object |
| `list` | Array |
| `str` | String |
| `int` | Number |
| `float` | Number |
| `True` | `true` |
| `False` | `false` |
| `None` | `null` |
| `tuple` | Array when serialised |
| `set` | No direct equivalent |
| `bytes` | No direct equivalent |

### Example

Python:

```python
student = {
    "name": "Aman",
    "active": True,
    "address": None
}
```

JSON:

```json
{
  "name": "Aman",
  "active": true,
  "address": null
}
```

Notice:

Python uses `True`, `False`, `None`.

JSON uses `true`, `false`, `null`.

### Important

JSON standard mein object keys strings hoti hain.

Python dictionary mein other hashable key types possible hain, lekin JSON conversion mein key handling different ho sakti hai.

Example:

```python
data = {
    1: "One",
    2: "Two"
}
```

JSON serialization generally keys ko strings mein convert kar sakti hai.

Therefore, round-trip conversion mein original dictionary exactly preserve hona guaranteed nahi hai.

---

# 🐍 6. Python json Module

Python standard library mein `json` module available hai.

Iska use JSON data encode aur decode karne ke liye hota hai.

Import:

```python
import json
```

No separate installation required! 😂

### Four Important Functions

| Function | Purpose |
|---|---|
| `json.dumps()` | Python object → JSON string |
| `json.loads()` | JSON string → Python object |
| `json.dump()` | Python object → JSON file |
| `json.load()` | JSON file → Python object |

Inhe detail mein samajhte hain.

---

# 🔄 7. json.dumps() — Python Object to JSON String

`json.dumps()` Python object ko JSON-formatted string mein convert karta hai.

### Syntax

```python
json.dumps(object)
```

### Example

```python
import json

student = {
    "name": "Aman",
    "age": 20,
    "marks": 90
}

json_data = json.dumps(student)

print(json_data)
print(type(json_data))
```

Output:

```text
{"name": "Aman", "age": 20, "marks": 90}
<class 'str'>
```

Notice:

Result Python string hai, dictionary nahi.

### Pretty Printing

JSON output ko readable format mein display karne ke liye `indent` parameter use kar sakte ho.

```python
import json

student = {
    "name": "Aman",
    "age": 20,
    "marks": [85, 90, 88]
}

json_data = json.dumps(
    student,
    indent=4
)

print(json_data)
```

Output:

```json
{
    "name": "Aman",
    "age": 20,
    "marks": [
        85,
        90,
        88
    ]
}
```

### Sorting Keys

```python
json_data = json.dumps(
    student,
    indent=4,
    sort_keys=True
)
```

`sort_keys=True` object keys ko sorted order mein output karne mein help karta hai.

### Compact JSON

```python
json_data = json.dumps(
    student,
    separators=(",", ":")
)
```

Output compact ho sakta hai:

```json
{"name":"Aman","age":20,"marks":[85,90,88]}
```

### When to Use?

- API payload creation.
- Data transfer.
- Configuration generation.
- JSON string creation.
- Logging structured information.

---

# 🔄 8. json.loads() — JSON String to Python Object

`json.loads()` JSON-formatted string ko Python object mein convert karta hai.

### Example

```python
import json

json_data = """
{
    "name": "Aman",
    "age": 20,
    "active": true,
    "marks": [85, 90, 88]
}
"""

student = json.loads(json_data)

print(student)
print(type(student))
```

Output:

```text
{'name': 'Aman', 'age': 20, 'active': True, 'marks': [85, 90, 88]}
<class 'dict'>
```

JSON values Python values mein convert ho gayi.

### Access Values

```python
print(student["name"])
print(student["marks"])
print(student["active"])
```

Output:

```text
Aman
[85, 90, 88]
True
```

### Handle Invalid JSON

Invalid JSON parse karne par `json.JSONDecodeError` raise hota hai.

```python
import json

invalid_data = '{"name": "Aman", "age": }'

try:
    student = json.loads(invalid_data)

except json.JSONDecodeError as error:
    print("Invalid JSON:", error)
```

Output:

```text
Invalid JSON: ...
```

Exact error message parser details ke according vary karega.

**Engineering Rule:** External JSON data ko blindly trust mat karo. Parsing ke baad application-level validation bhi required hoti hai. 🚨

---

# 📁 9. json.dump() — Python Object to JSON File

Ab maan lo humein JSON data file mein save karna hai.

`json.dump()` Python object ko file-like object mein JSON format ke through write karta hai.

### Example

```python
import json

student = {
    "name": "Aman",
    "age": 20,
    "marks": [85, 90, 88]
}

with open(
    "student.json",
    "w",
    encoding="utf-8"
) as file:

    json.dump(
        student,
        file,
        indent=4
    )
```

Generated file:

`student.json`

```json
{
    "name": "Aman",
    "age": 20,
    "marks": [
        85,
        90,
        88
    ]
}
```

### Explanation

| Code | Meaning |
|---|---|
| `open()` | File open |
| `"w"` | Write mode |
| `encoding="utf-8"` | Text encoding |
| `json.dump()` | JSON data write |
| `indent=4` | Pretty formatting |
| `with` | Automatic resource cleanup |

### Why UTF-8?

UTF-8 widely used Unicode text encoding hai.

It supports characters from many writing systems.

Example:

```python
student = {
    "name": "Aman",
    "city": "कानपुर"
}
```

JSON file mein non-ASCII characters preserve karne ke liye `ensure_ascii=False` use kar sakte ho.

```python
with open(
    "student.json",
    "w",
    encoding="utf-8"
) as file:

    json.dump(
        student,
        file,
        indent=4,
        ensure_ascii=False
    )
```

---

# 📂 10. json.load() — JSON File to Python Object

Ab saved JSON file read karte hain.

`json.load()` file-like object se JSON data read karke Python object return karta hai.

### Example

```python
import json

with open(
    "student.json",
    "r",
    encoding="utf-8"
) as file:

    student = json.load(file)

print(student)
print(type(student))
```

Output:

```text
{'name': 'Aman', 'age': 20, 'marks': [85, 90, 88]}
<class 'dict'>
```

### Complete JSON File Workflow

```text
        PYTHON DICTIONARY
                |
                v
          json.dump()
                |
                v
          student.json
                |
                v
           json.load()
                |
                v
         PYTHON DICTIONARY
```

### dumps vs dump

| `json.dumps()` | `json.dump()` |
|---|---|
| Returns JSON string | Writes to file-like object |
| String output | File output |
| No file argument required | File object required |

### loads vs load

| `json.loads()` | `json.load()` |
|---|---|
| Accepts JSON string | Accepts file-like object |
| Returns Python object | Returns Python object |
| String input | File input |

**Memory Trick:** `s` means string. 😂

---

# 🧩 11. Custom JSON Serialization

Ab ek slightly advanced problem!

Suppose tumhare paas custom Python class hai.

```python
class Student:

    def __init__(self, name, marks):
        self.name = name
        self.marks = marks
```

Object:

```python
student = Student("Aman", 90)
```

Agar directly:

```python
import json

json.dumps(student)
```

Toh generally `TypeError` raise hoga.

Why?

Because standard JSON encoder automatically arbitrary custom Python objects ko serialize nahi karta.

### Solution 1 — Convert to Dictionary

```python
student_data = {
    "name": student.name,
    "marks": student.marks
}

json_data = json.dumps(student_data)

print(json_data)
```

Output:

```json
{"name": "Aman", "marks": 90}
```

### Solution 2 — Custom Encoder

```python
import json


class Student:

    def __init__(self, name, marks):
        self.name = name
        self.marks = marks


class StudentEncoder(json.JSONEncoder):

    def default(self, obj):

        if isinstance(obj, Student):

            return {
                "name": obj.name,
                "marks": obj.marks
            }

        return super().default(obj)


student = Student("Aman", 90)

json_data = json.dumps(
    student,
    cls=StudentEncoder
)

print(json_data)
```

### Important

Custom encoder arbitrary objects ko automatically fully reconstruct nahi karta.

Deserialization ke liye separate reconstruction logic ya schema-based validation required ho sakti hai.

**Engineering Insight:** Serialization format aur object reconstruction policy separate design decisions hain. 🧠

---

# 📊 12. Understanding CSV

Ab JSON se CSV ki taraf move karte hain! 😂

CSV ka full form hai:

**Comma-Separated Values**

CSV ek simple text-based tabular data format hai.

Iska use rows aur columns ke form mein data represent karne ke liye hota hai.

### Example

```csv
name,roll_number,branch,marks
Aman,101,CSE,90
Rahul,102,IT,85
Sneha,103,ECE,92
```

### CSV Structure

| name | roll_number | branch | marks |
|---|---:|---|---:|
| Aman | 101 | CSE | 90 |
| Rahul | 102 | IT | 85 |
| Sneha | 103 | ECE | 92 |

### CSV Components

1. Header row.
2. Data rows.
3. Fields.
4. Delimiter.
5. Quoting rules.

### Where Is CSV Used?

- Excel exports.
- Data analytics.
- Banking reports.
- Student records.
- Inventory management.
- Data migration.
- Machine learning datasets.

### CSV vs JSON

| CSV | JSON |
|---|---|
| Tabular format | Structured hierarchical format |
| Rows and columns | Objects and arrays |
| Simple flat datasets | Nested data structures |
| Common in spreadsheets | Common in APIs |
| Usually text fields | Supports multiple JSON value types |

### Example

CSV:

```csv
name,marks
Aman,90
Rahul,85
```

JSON:

```json
[
    {
        "name": "Aman",
        "marks": 90
    },
    {
        "name": "Rahul",
        "marks": 85
    }
]
```

**Important:** CSV itself has no universal built-in type system. Python's basic CSV reader returns field values as strings.

---

# 🐍 13. Python csv Module

Python standard library mein `csv` module available hai.

Import:

```python
import csv
```

Iska use CSV files read aur write karne ke liye hota hai.

### Important Classes and Functions

| Name | Purpose |
|---|---|
| `csv.reader()` | Read CSV rows |
| `csv.writer()` | Write CSV rows |
| `csv.DictReader()` | Read rows as dictionaries |
| `csv.DictWriter()` | Write dictionaries |
| `csv.Sniffer()` | Detect probable CSV dialect |
| `csv.QUOTE_MINIMAL` | Quote fields when required |
| `csv.QUOTE_ALL` | Quote all fields |

### Why Use csv Module?

Manually comma split karna safe nahi hota.

Example:

```csv
name,address
Aman,"Kanpur, Uttar Pradesh"
```

Agar simple `split(",")` use karoge, toh address field incorrectly split ho sakti hai.

CSV module quoting aur delimiter rules correctly handle karta hai.

---

# 📖 14. Reading CSV Files — csv.reader()

Suppose `students.csv` file hai:

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
Sneha,103,92
```

### Python Code

```python
import csv

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.reader(file)

    for row in reader:
        print(row)
```

Output:

```text
['name', 'roll_number', 'marks']
['Aman', '101', '90']
['Rahul', '102', '85']
['Sneha', '103', '92']
```

Notice:

Each row is returned as a list of strings.

### Skip Header

```python
import csv

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.reader(file)

    header = next(reader)

    print("Columns:", header)

    for row in reader:
        print(row)
```

### Access Individual Columns

```python
for row in reader:
    name = row[0]
    roll_number = row[1]
    marks = row[2]
```

### Convert Data Types

```python
marks = int(row[2])
```

CSV reader automatically numeric conversion nahi karta in its default mode.

Application ko required type conversion perform karni hoti hai.

---

# ✍️ 15. Writing CSV Files — csv.writer()

Ab CSV file create karte hain.

```python
import csv

students = [
    ["Aman", 101, 90],
    ["Rahul", 102, 85],
    ["Sneha", 103, 92]
]

with open(
    "students.csv",
    "w",
    newline="",
    encoding="utf-8"
) as file:

    writer = csv.writer(file)

    writer.writerow(
        ["name", "roll_number", "marks"]
    )

    writer.writerows(students)
```

Generated CSV:

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
Sneha,103,92
```

### Important Methods

| Method | Purpose |
|---|---|
| `writerow()` | Write one row |
| `writerows()` | Write multiple rows |

### Why `newline=""`?

Python documentation recommends opening CSV files with `newline=""`.

Isse CSV module newline handling correctly manage kar sakta hai, especially different operating systems par.

### Why UTF-8?

Text data ko consistent encoding ke saath read/write karne ke liye.

---

# 📚 16. DictReader — CSV Rows as Dictionaries

Ab ek convenient method!

`csv.DictReader()` each row ko dictionary ke form mein provide karta hai.

### CSV File

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
Sneha,103,92
```

### Python Code

```python
import csv

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.DictReader(file)

    for row in reader:

        print(row["name"])
        print(row["marks"])
```

Output:

```text
Aman
90
Rahul
85
Sneha
92
```

Actually, `row["marks"]` default `DictReader` mode mein string hogi.

### Convert to Integer

```python
for row in reader:

    name = row["name"]
    marks = int(row["marks"])

    print(name, marks)
```

### Why DictReader?

- Column names se access.
- Index dependency reduce.
- Readability improve.
- Data processing easier.

**Engineering Tip:** Column names use karna often positional indexes se more maintainable hota hai. 😎

---

# 📝 17. DictWriter — Writing Dictionaries to CSV

Agar data dictionaries ke form mein available hai, toh `DictWriter` convenient hai.

### Example

```python
import csv

students = [
    {
        "name": "Aman",
        "roll_number": 101,
        "marks": 90
    },
    {
        "name": "Rahul",
        "roll_number": 102,
        "marks": 85
    }
]

fieldnames = [
    "name",
    "roll_number",
    "marks"
]

with open(
    "students.csv",
    "w",
    newline="",
    encoding="utf-8"
) as file:

    writer = csv.DictWriter(
        file,
        fieldnames=fieldnames
    )

    writer.writeheader()

    writer.writerows(students)
```

Output:

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
```

### Important Methods

| Method | Purpose |
|---|---|
| `writeheader()` | Write header row |
| `writerow()` | Write one dictionary |
| `writerows()` | Write multiple dictionaries |

### Extra Fields

By default, unexpected extra keys can raise an error.

`extrasaction="ignore"` use karke extra keys ignore kar sakte ho.

```python
writer = csv.DictWriter(
    file,
    fieldnames=fieldnames,
    extrasaction="ignore"
)
```

Missing fields are generally represented using the configured rest value, which defaults to an empty string.

---

# ➕ 18. Appending Data to CSV

Suppose existing CSV file mein new student add karna hai.

Write mode `"w"` existing file overwrite kar deta hai.

Append mode `"a"` existing content ke end mein data add karta hai.

### Example

```python
import csv

new_student = [
    "Karan",
    104,
    88
]

with open(
    "students.csv",
    "a",
    newline="",
    encoding="utf-8"
) as file:

    writer = csv.writer(file)

    writer.writerow(new_student)
```

### File Modes

| Mode | Purpose |
|---|---|
| `r` | Read |
| `w` | Write and truncate existing file |
| `a` | Append |
| `x` | Create new file; fail if it exists |

### Important

Append operation mein header dobara automatically add nahi hota.

Header handling application logic ki responsibility hai.

Concurrent writes ke case mein additional coordination required ho sakti hai.

---

# 🧩 19. CSV Delimiters and Quoting

CSV mein comma default delimiter hota hai.

Lekin different files different delimiters use kar sakti hain.

Examples:

Comma-separated:

```csv
name,marks
Aman,90
```

Semicolon-separated:

```csv
name;marks
Aman;90
```

Tab-separated:

```text
name    marks
Aman    90
```

### Custom Delimiter

```python
import csv

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.reader(
        file,
        delimiter=";"
    )

    for row in reader:
        print(row)
```

### Quoting

Suppose address mein comma present hai:

```csv
name,address
Aman,"Kanpur, Uttar Pradesh"
```

CSV parser quoted field ko single field ke roop mein read karta hai.

### Quoting Options

| Constant | Purpose |
|---|---|
| `csv.QUOTE_MINIMAL` | Quote only when necessary |
| `csv.QUOTE_ALL` | Quote every field |
| `csv.QUOTE_NONNUMERIC` | Quote non-numeric fields; unquoted fields are converted to floats when reading |
| `csv.QUOTE_NONE` | Disable special quoting |

`QUOTE_NONE` use karte waqt delimiter aur special characters ke handling ke liye escaping configuration important ho sakti hai.

### Example

```python
writer = csv.writer(
    file,
    quoting=csv.QUOTE_ALL
)
```

---

# 🔤 20. Character Encoding — UTF-8 and Unicode

Ab ek important topic jo real-world file processing mein frequently problems create karta hai! ⚠️

Suppose tum file mein Hindi text store karte ho:

```python
student = {
    "name": "अमन",
    "city": "कानपुर"
}
```

Agar file encoding correctly handle nahi hui, toh text corrupted ya unreadable ho sakta hai.

### Unicode Kya Hai?

Unicode ek standard hai jo characters ko code points assign karta hai.

Example:

```python
print(ord("A"))
print(ord("अ"))
```

`ord()` character ka Unicode code point return karta hai.

### Encoding Kya Hai?

Encoding Unicode characters ko bytes mein represent karne ka method hai.

Common encodings:

- UTF-8.
- UTF-16.
- UTF-32.
- ASCII.

### UTF-8

UTF-8 variable-length encoding hai.

It can represent the full Unicode character range.

Python file operations mein:

```python
with open(
    "data.txt",
    "w",
    encoding="utf-8"
) as file:

    file.write("नमस्ते Aman!")
```

Read:

```python
with open(
    "data.txt",
    "r",
    encoding="utf-8"
) as file:

    content = file.read()

print(content)
```

### Encoding vs Decoding

```python
text = "Hello Aman"

encoded = text.encode("utf-8")

print(encoded)
```

Output:

```text
b'Hello Aman'
```

Decode:

```python
decoded = encoded.decode("utf-8")

print(decoded)
```

Output:

```text
Hello Aman
```

### Important

- Encoding: string → bytes.
- Decoding: bytes → string.

JSON serialization and character encoding are related but different operations.

`json.dumps()` returns a Python string.

UTF-8 encoding converts that string into bytes when needed for binary transmission or storage.

---

# 🛡️ 21. Data Validation — Never Trust External Data

Yaar, ek golden engineering rule! 🚨

**External data should be treated as untrusted input.**

Chahe data JSON se aaye, CSV se aaye, REST API se aaye ya user upload kare.

Data parse successfully ho jana means data valid hai, aisa nahi hota.

### Example JSON

```json
{
    "name": "Aman",
    "age": -5
}
```

Yeh syntactically valid JSON hai.

Lekin application ke business rules ke according age invalid ho sakti hai.

### Validation Example

```python
def validate_student(data):

    if not isinstance(data, dict):
        raise TypeError("Student data must be an object")

    if "name" not in data:
        raise ValueError("Name is required")

    if not isinstance(data["name"], str):
        raise TypeError("Name must be a string")

    if "age" not in data:
        raise ValueError("Age is required")

    if (
        isinstance(data["age"], bool)
        or not isinstance(data["age"], int)
    ):
        raise TypeError("Age must be an integer")

    if data["age"] < 0:
        raise ValueError("Age cannot be negative")

    return True
```

### Use Validation

```python
student = {
    "name": "Aman",
    "age": 20
}

validate_student(student)
```

### Validation Categories

| Validation | Example |
|---|---|
| Type Validation | Age must be integer |
| Range Validation | Marks 0–100 |
| Required Fields | Name must exist |
| Format Validation | Email format |
| Business Validation | Valid student status |
| Size Validation | Maximum file size |

### JSON Schema

Complex JSON structures ke liye JSON Schema use kiya ja sakta hai.

JSON Schema ek vocabulary hai jo JSON data ke expected structure aur constraints describe karti hai.

Example conceptual schema:

```json
{
    "type": "object",
    "required": ["name", "age"],
    "properties": {
        "name": {
            "type": "string"
        },
        "age": {
            "type": "integer",
            "minimum": 0
        }
    }
}
```

Actual validation ke liye compatible JSON Schema validator use karna hota hai.

**Remember:** Parsing validates syntax; application validation checks meaning and business rules. ❤️

---

# 🚨 22. Handling Invalid and Malformed Data

Real-world files hamesha perfect nahi hoti.

Possible issues:

- Invalid JSON syntax.
- Missing CSV columns.
- Incorrect number formats.
- Missing values.
- Unexpected encoding.
- Corrupted files.
- Duplicate records.

### JSON Error Handling

```python
import json

try:

    with open(
        "student.json",
        "r",
        encoding="utf-8"
    ) as file:

        data = json.load(file)

except FileNotFoundError:

    print("File not found")

except json.JSONDecodeError:

    print("Invalid JSON format")

except OSError as error:

    print("File operation failed:", error)
```

### CSV Conversion Error

```python
marks = "ninety"

try:

    numeric_marks = int(marks)

except ValueError:

    print("Invalid marks value")
```

### Robust CSV Processing

```python
import csv

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.DictReader(file)

    for row_number, row in enumerate(reader, start=2):

        try:

            name = row["name"]
            marks = int(row["marks"])

            if not 0 <= marks <= 100:
                raise ValueError("Marks out of range")

            print(name, marks)

        except (KeyError, ValueError) as error:

            print(
                f"Invalid record at row {row_number}: {error}"
            )
```

### Engineering Insight

Ek invalid row ke kaaran poori data-processing pipeline fail karni chahiye ya nahi, yeh application requirements par depend karta hai.

Possible strategies:

- Reject entire file.
- Skip invalid rows.
- Store rejected rows separately.
- Produce an error report.
- Retry recoverable failures.

---

# ⚡ 23. JSON vs CSV — Which One Should You Choose?

Ab Director sahab ka favourite question! 😂

*"Beta, JSON use karna chahiye ya CSV?"*

Answer: It depends on the data and use case.

### JSON Choose When

- Nested structures required hain.
- API communication karni hai.
- Different data types represent karne hain.
- Configuration files maintain karni hain.
- Hierarchical data exchange karna hai.

### CSV Choose When

- Data tabular hai.
- Spreadsheet compatibility important hai.
- Rows and columns represent karne hain.
- Analytics datasets exchange karne hain.
- Simple exports required hain.

### Comparison

| Feature | JSON | CSV |
|---|---|---|
| Structure | Hierarchical | Tabular |
| Nested Data | Supported | Not naturally supported |
| Data Types | Multiple JSON types | Basic text fields |
| Human Readability | High | High |
| API Communication | Common | Also possible |
| Spreadsheet Use | Possible with import | Very common |
| Metadata | Structured objects | Usually limited |
| Standard Python Module | `json` | `csv` |

### Practical Decision

| Scenario | Recommended Starting Point |
|---|---|
| REST API response | JSON |
| Student marks spreadsheet | CSV |
| Application configuration | JSON |
| Sales report export | CSV |
| Nested user profile | JSON |
| Simple analytics dataset | CSV |

**Important:** Neither format is universally better. Select based on data structure, interoperability and application requirements. 🎯

---

# 🏭 24. Industry Reality Check — Student Data Import Pipeline

Ab ek hypothetical industry engineering simulation! 🏢

Ek university application ko thousands of student records CSV file se import karne hain.

Input file:

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
Sneha,103,invalid
Karan,104,88
```

Third record mein marks invalid hain.

Director sahab bolte hain:

*"Beta, ek invalid row hai. Kya poori import process fail kar doge?"* 😂

Let's design a robust solution.

### Step 1 — Understand Requirements

- Valid records import hone chahiye.
- Invalid records identify hone chahiye.
- Error report generate honi chahiye.
- Original file preserve rehni chahiye.

### Step 2 — Read CSV

```python
import csv

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.DictReader(file)

    for row in reader:
        print(row)
```

### Step 3 — Validate Records

```python
def validate_record(row):

    name = row["name"].strip()

    if not name:
        raise ValueError("Name cannot be empty")

    roll_number = int(row["roll_number"])

    marks = int(row["marks"])

    if not 0 <= marks <= 100:
        raise ValueError("Marks must be between 0 and 100")

    return {
        "name": name,
        "roll_number": roll_number,
        "marks": marks
    }
```

### Step 4 — Process Valid and Invalid Records

```python
import csv

valid_records = []
invalid_records = []

with open(
    "students.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.DictReader(file)

    for row_number, row in enumerate(reader, start=2):

        try:

            record = validate_record(row)

            valid_records.append(record)

        except (ValueError, KeyError) as error:

            invalid_records.append({
                "row_number": row_number,
                "error": str(error),
                "record": row
            })
```

### Step 5 — Save Valid Records as JSON

```python
import json

with open(
    "valid_students.json",
    "w",
    encoding="utf-8"
) as file:

    json.dump(
        valid_records,
        file,
        indent=4
    )
```

### Step 6 — Save Invalid Records as CSV

```python
import csv

with open(
    "invalid_records.csv",
    "w",
    newline="",
    encoding="utf-8"
) as file:

    fieldnames = [
        "row_number",
        "error",
        "record"
    ]

    writer = csv.DictWriter(
        file,
        fieldnames=fieldnames
    )

    writer.writeheader()
    writer.writerows(invalid_records)
```

### Step 7 — Analyse Results

```text
Total Records: 4
Valid Records: 3
Invalid Records: 1
```

### Architecture

```text
          CSV INPUT
              |
              v
         CSV READER
              |
              v
        DATA VALIDATION
              |
        -------------
        |           |
        v           v
      VALID       INVALID
        |           |
        v           v
      JSON       ERROR CSV
      OUTPUT      REPORT
```

### Root-Cause and Engineering Decisions

| Concern | Solution |
|---|---|
| Invalid numeric value | Type conversion and validation |
| Missing column | Key validation |
| Empty student name | Business validation |
| Partial import | Separate valid and invalid records |
| Auditability | Error report |
| Data portability | JSON output |

### Important Production Considerations

Real production systems mein:

- Duplicate roll numbers handle karne honge.
- File size limits enforce karne honge.
- Data privacy protect karni hogi.
- Atomic database transactions consider karne honge.
- Import results log karne honge.
- Maliciously crafted files safely handle karni hongi.

**Engineering Lesson:** Data processing pipeline ka kaam sirf file read karna nahi, data integrity preserve karna bhi hai. ❤️

---

# 🧪 25. Complete Practical Project — Student Data Converter

Ab ek mini-project build karte hain! 😎🔥

Project:

**JSON ↔ CSV Student Data Converter**

Goal:

- CSV se student data read karna.
- Validate karna.
- JSON mein convert karna.
- JSON se data read karna.
- CSV export generate karna.

### Project Structure

```text
student-data-converter/
│
├── main.py
├── students.csv
├── students.json
├── requirements.txt
└── README.md
```

Is project ke liye external dependency required nahi hai. Python standard library sufficient hai.

### Step 1 — Input CSV

`students.csv`

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
Sneha,103,92
```

### Step 2 — main.py

```python
import csv
import json


def read_students_csv(filename):

    students = []

    with open(
        filename,
        "r",
        newline="",
        encoding="utf-8"
    ) as file:

        reader = csv.DictReader(file)

        required_columns = {
            "name",
            "roll_number",
            "marks"
        }

        if not required_columns.issubset(
            reader.fieldnames or []
        ):
            raise ValueError("Missing required CSV columns")

        for row in reader:

            name = row["name"].strip()
            roll_number = int(row["roll_number"])
            marks = int(row["marks"])

            if not name:
                raise ValueError("Student name is required")

            if not 0 <= marks <= 100:
                raise ValueError("Invalid marks")

            students.append({
                "name": name,
                "roll_number": roll_number,
                "marks": marks
            })

    return students


def write_json(filename, data):

    with open(
        filename,
        "w",
        encoding="utf-8"
    ) as file:

        json.dump(
            data,
            file,
            indent=4,
            ensure_ascii=False
        )


def read_json(filename):

    with open(
        filename,
        "r",
        encoding="utf-8"
    ) as file:

        return json.load(file)


def write_csv(filename, students):

    fieldnames = [
        "name",
        "roll_number",
        "marks"
    ]

    with open(
        filename,
        "w",
        newline="",
        encoding="utf-8"
    ) as file:

        writer = csv.DictWriter(
            file,
            fieldnames=fieldnames
        )

        writer.writeheader()
        writer.writerows(students)


def main():

    students = read_students_csv("students.csv")

    write_json("students.json", students)

    loaded_students = read_json("students.json")

    write_csv(
        "exported_students.csv",
        loaded_students
    )

    print("Conversion completed successfully!")


if __name__ == "__main__":
    main()
```

### Step 3 — Execute

```bash
python main.py
```

Output:

```text
Conversion completed successfully!
```

### Step 4 — Generated JSON

`students.json`

```json
[
    {
        "name": "Aman",
        "roll_number": 101,
        "marks": 90
    },
    {
        "name": "Rahul",
        "roll_number": 102,
        "marks": 85
    },
    {
        "name": "Sneha",
        "roll_number": 103,
        "marks": 92
    }
]
```

### Step 5 — Generated CSV

`exported_students.csv`

```csv
name,roll_number,marks
Aman,101,90
Rahul,102,85
Sneha,103,92
```

### What Did You Build?

- CSV reader.
- Data validation.
- JSON serializer.
- JSON deserializer.
- CSV writer.
- Complete data conversion workflow.

Bhaiiiii! 😂🎉 Ab tum ek format se doosre format mein structured data transfer kar sakte ho!

---

# ⚠️ 26. Common Mistakes and Best Practices

Yeh mistakes real projects mein bhi problems create kar sakti hain. 🚨

| Mistake | Better Practice |
|---|---|
| JSON syntax manually generate karna | `json.dumps()` use karo |
| CSV ko `split(",")` se parse karna | `csv` module use karo |
| External JSON trust karna | Validate structure and values |
| CSV numbers ko automatically numeric samajhna | Explicit conversion |
| Encoding ignore karna | Explicit UTF-8 where appropriate |
| Large files fully load karna | Stream rows when practical |
| JSON parsing errors ignore karna | Handle `JSONDecodeError` |
| Missing fields ignore karna | Validate required columns |
| `json.dump()` and `json.dumps()` confuse karna | File vs string difference yaad rakho |
| Sensitive data export karna | Apply data minimisation and access controls |

### Large File Processing

CSV reader row-by-row iteration support karta hai.

```python
with open(
    "large_dataset.csv",
    "r",
    newline="",
    encoding="utf-8"
) as file:

    reader = csv.reader(file)

    for row in reader:
        process(row)
```

Isse complete CSV file ko ek large list mein load karne ki necessity avoid ho sakti hai.

JSON files ke standard `json.load()` approach mein generally complete JSON document memory mein parse hota hai.

Very large JSON streams ke liye streaming-oriented formats or specialised parsers consider karne pad sakte hain.

### Security Warning

JSON technically data format hai, executable Python object format nahi.

Untrusted data deserialize karne ke liye `pickle` ko blindly use mat karna. Untrusted pickle input arbitrary code execution risk create kar sakta hai.

**JSON and CSV are generally safer interchange choices, but they still require validation and resource limits.**

---

# 🎓 27. AKTU Semester Examination Preparation

Ab exam mode ON! 📚🔥

## Important Short Questions

**Q1. What is data serialization?**

Serialization is the process of converting data structures into a representation suitable for storage or transmission.

**Q2. What is deserialization?**

Deserialization converts serialized data back into an object or data structure.

**Q3. What is JSON?**

JSON is a lightweight, text-based data interchange format.

**Q4. What is the full form of JSON?**

JavaScript Object Notation.

**Q5. What is CSV?**

CSV stands for Comma-Separated Values. It is a text-based tabular data format.

**Q6. Which Python module handles JSON?**

The standard library `json` module.

**Q7. What does `json.dumps()` do?**

It converts a Python object into a JSON-formatted string.

**Q8. What does `json.loads()` do?**

It converts a JSON-formatted string into a Python object.

**Q9. What does `json.dump()` do?**

It serializes a Python object and writes the JSON representation to a file-like object.

**Q10. What does `json.load()` do?**

It reads JSON data from a file-like object and returns the corresponding Python object.

**Q11. Which Python module handles CSV files?**

The standard library `csv` module.

**Q12. What is UTF-8?**

UTF-8 is a variable-length Unicode character encoding.

**Q13. What is the purpose of `csv.DictReader()`?**

It reads CSV rows as dictionaries using column names as keys.

**Q14. What is the purpose of `csv.DictWriter()`?**

It writes dictionaries as CSV rows.

## Important Long Questions

1. Explain data serialization and deserialization.
2. Explain JSON structure and data types with examples.
3. Explain the Python `json` module and its functions.
4. Differentiate between `dump()` and `dumps()`.
5. Differentiate between `load()` and `loads()`.
6. Explain CSV file handling using Python.
7. Explain `csv.reader()` and `csv.writer()`.
8. Explain `DictReader` and `DictWriter`.
9. Differentiate between JSON and CSV.
10. Explain Unicode and UTF-8 encoding.
11. Discuss data validation in JSON and CSV processing.
12. Explain a practical CSV-to-JSON conversion application.

---

# 🎤 28. Interview Questions and Answers

### Q1. What is serialization?

Converting an object or data structure into a representation suitable for storage or transmission.

### Q2. What is the difference between `dump()` and `dumps()`?

`dump()` writes JSON data to a file-like object. `dumps()` returns JSON as a string.

### Q3. What is the difference between `load()` and `loads()`?

`load()` reads from a file-like object. `loads()` parses a JSON string.

### Q4. Can JSON store Python sets directly?

No. Standard JSON has no set type. A set must be converted into a supported representation, such as a list, with an agreed application-level interpretation.

### Q5. Does JSON support comments?

Standard JSON syntax does not support comments.

### Q6. Why should CSV files be opened with `newline=""`?

It allows the CSV module to handle newline processing correctly.

### Q7. Does csv.reader convert numeric values automatically?

In its default mode, it returns fields as strings.

### Q8. What is the purpose of DictReader?

It maps CSV rows to dictionaries using header names as keys.

### Q9. What is UTF-8?

A variable-length encoding for Unicode characters.

### Q10. Is valid JSON always valid application data?

No. JSON syntax can be valid while violating application-level requirements.

### Q11. Why is JSON commonly used in REST APIs?

It is text-based, widely supported and capable of representing structured data.

### Q12. What is the danger of deserializing untrusted pickle data?

Pickle deserialization can execute arbitrary code, so untrusted pickle data should never be loaded.

---

# 🧠 29. Multiple Choice Questions

**Q1. What is the full form of JSON?**

A. Java Standard Object Notation  
B. JavaScript Object Notation  
C. Java Source Object Network  
D. Java System Object Name

**Answer:** B — JavaScript Object Notation ✅

**Q2. Which Python function converts a Python object into a JSON string?**

A. `json.loads()`  
B. `json.dumps()`  
C. `json.load()`  
D. `json.read()`

**Answer:** B — `json.dumps()` ✅

**Q3. Which function reads JSON data from a file-like object?**

A. `json.dump()`  
B. `json.dumps()`  
C. `json.load()`  
D. `json.loads()`

**Answer:** C — `json.load()` ✅

**Q4. Which JSON value represents Python None?**

A. `None`  
B. `NULL`  
C. `null`  
D. `none`

**Answer:** C — `null` ✅

**Q5. Which module is used for CSV processing?**

A. `json`  
B. `csv`  
C. `os`  
D. `math`

**Answer:** B — `csv` ✅

**Q6. Which CSV function reads rows as dictionaries?**

A. `csv.reader()`  
B. `csv.DictReader()`  
C. `csv.writer()`  
D. `csv.DictWriter()`

**Answer:** B — `csv.DictReader()` ✅

**Q7. Which encoding is widely used for Unicode text?**

A. ASCII only  
B. UTF-8  
C. Binary-only  
D. Decimal

**Answer:** B — UTF-8 ✅

**Q8. What does `csv.writerows()` do?**

A. Reads all rows  
B. Writes multiple rows  
C. Deletes rows  
D. Sorts rows

**Answer:** B — Writes multiple rows ✅

**Q9. Which exception is raised for invalid JSON syntax?**

A. `KeyError`  
B. `IndexError`  
C. `JSONDecodeError`  
D. `NameError`

**Answer:** C — `JSONDecodeError` ✅

**Q10. Which format naturally represents nested objects and arrays?**

A. CSV  
B. JSON  
C. Plain integer  
D. Fixed-width text

**Answer:** B — JSON ✅

---

# 🏗️ 30. Engineering Challenges

Ab tumhari practical engineering skills ka test! 😂🔥

### Challenge 1 — JSON Student Database

Create a JSON file containing at least five students.

Each student should have:

- Name.
- Roll number.
- Branch.
- Marks.
- Active status.

Read the file and calculate the average marks.

### Challenge 2 — CSV Marks Analyzer

Create a CSV file with student records.

Calculate:

- Highest marks.
- Lowest marks.
- Average marks.
- Total number of students.

### Challenge 3 — JSON to CSV Converter

Read a JSON array of student objects.

Convert it into a CSV file.

### Challenge 4 — CSV to JSON Converter

Read a CSV file.

Validate records and export valid data into JSON.

### Challenge 5 — Invalid Data Handler

Create a file containing:

- Missing values.
- Invalid marks.
- Duplicate roll numbers.
- Incorrect numeric formats.

Build an error-reporting system.

### Challenge 6 — Unicode Data Exchange

Store Hindi and English text in JSON and CSV files.

Verify that both formats preserve the text correctly using UTF-8.

### Challenge 7 — Large CSV Processor

Process a large CSV file row-by-row.

Avoid loading the complete dataset into memory unnecessarily.

---

# 📋 31. Chapter Summary

Aaj humne Python data serialization aur structured data exchange cover kiya! 🚀

| Concept | Key Learning |
|---|---|
| Serialization | Object to transferable representation |
| Deserialization | Representation to object |
| JSON | Structured text interchange format |
| JSON Object | Key-value structure |
| JSON Array | Ordered values |
| `json.dumps()` | Object to string |
| `json.loads()` | String to object |
| `json.dump()` | Object to file |
| `json.load()` | File to object |
| CSV | Tabular text format |
| `csv.reader()` | Read rows |
| `csv.writer()` | Write rows |
| `DictReader` | Rows as dictionaries |
| `DictWriter` | Dictionaries to CSV |
| UTF-8 | Unicode text encoding |
| Validation | Verify data requirements |
| Error Handling | Handle malformed data |
| Data Pipeline | Read, validate, transform and export |

### Final Checklist

- [ ] Serialization explain kar sakta hoon.
- [ ] Deserialization explain kar sakta hoon.
- [ ] JSON objects and arrays understand karta hoon.
- [ ] Python `json` module use kar sakta hoon.
- [ ] `dump()` and `dumps()` differentiate kar sakta hoon.
- [ ] `load()` and `loads()` differentiate kar sakta hoon.
- [ ] JSON files create aur read kar sakta hoon.
- [ ] CSV files read aur write kar sakta hoon.
- [ ] `DictReader` and `DictWriter` use kar sakta hoon.
- [ ] UTF-8 encoding understand karta hoon.
- [ ] External data validate kar sakta hoon.
- [ ] Invalid data safely handle kar sakta hoon.
- [ ] CSV-to-JSON conversion build kar sakta hoon.

---

# 🌍 32. Career Connection — Data Is the Language of Software Systems

Aman bhai, ek important baat! ❤️

Modern software applications isolated nahi hoti.

Ek application database se communicate karti hai, doosri API se, teesri mobile application se aur fourth analytics platform se.

In systems ko data exchange karna padta hai.

### Industry Applications

| Domain | Serialization Application |
|---|---|
| Backend Engineering | API request and response |
| Android Development | Backend data exchange |
| Data Engineering | ETL pipelines |
| AI/ML Engineering | Dataset and model metadata |
| DevOps | Configuration management |
| Systems Engineering | Structured configuration |
| Analytics | CSV exports |
| Cloud Engineering | Service communication |

### Connection to Android and Systems Engineering

Android applications frequently backend services ke saath structured data exchange karti hain.

JSON-based API responses application layer par data represent karne ka common approach hain.

Linux applications aur system utilities bhi structured configuration formats use kar sakti hain.

Data representation ko understand karna tumhe application integration aur systems communication ke concepts samajhne mein help karega.

### Career Takeaway

**An engineer should know not only how to process data, but also how to represent, validate, transfer and preserve it correctly.** 🚀❤️

---

# 📚 33. Official References

1. Python JSON Documentation:  
   https://docs.python.org/3/library/json.html

2. Python CSV Documentation:  
   https://docs.python.org/3/library/csv.html

3. JSON Official Website:  
   https://www.json.org/json-en.html

4. Python Unicode HOWTO:  
   https://docs.python.org/3/howto/unicode.html

5. Python Standard Library:  
   https://docs.python.org/3/library/

6. JSON Schema Documentation:  
   https://json-schema.org/

7. RFC 8259 — The JSON Data Interchange Format:  
   https://www.rfc-editor.org/rfc/rfc8259

---

# 🎉 CHAPTER 34 COMPLETED!

AREYYYYYYYY BHAIIII! 😂🔥📊

Aaj tumne Python applications ko structured data ke saath communicate karna seekh liya.

Ab tum:

- JSON generate kar sakte ho.
- JSON files read/write kar sakte ho.
- CSV datasets process kar sakte ho.
- Unicode text preserve kar sakte ho.
- Invalid records identify kar sakte ho.
- Different formats ke beech data convert kar sakte ho.

Yeh skills backend development, data engineering, automation aur Android application integration mein useful hain. 🚀

### ❤️ One Final Engineering Principle

**Correct data representation is not enough. Data must also be validated, interpreted and handled safely.**

---

# ⏭️ NEXT CHAPTER 35 — Networking & HTTP Fundamentals

Director sahab next meeting mein internet ka connection lekar aayenge! 😂🌐

Unka sawaal hoga:

*"Beta, JSON aur CSV samajh liya. Ab batao ek application doosri application ko internet ke through data bhejti kaise hai? HTTP kya hai? Client-server architecture kaise work karta hai?"*

Agli class mein:

- Computer networking fundamentals.
- Client-server architecture.
- IP addresses and ports.
- DNS basics.
- TCP and UDP.
- HTTP and HTTPS.
- Request-response model.
- HTTP methods.
- Status codes.
- Headers and body.
- Networking in Python.

**Keep Coding! 🐍 Keep Exploring! 🌍 Keep Building! 🔥❤️**
