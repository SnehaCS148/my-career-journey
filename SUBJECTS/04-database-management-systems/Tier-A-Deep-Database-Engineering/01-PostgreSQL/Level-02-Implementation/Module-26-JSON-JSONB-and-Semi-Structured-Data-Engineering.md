# 🧩 Module 26 — JSON, JSONB and Semi-Structured Data Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `26-postgresql-json-jsonb-and-semi-structured-data-engineering.md`

---

# 🎯 1. Mission Brief — When Every Record Is Different!

Imagine DHritii is a learning platform with 10,000 students. 🎓

Every student has basic information:

- Student ID.
- Name.
- Email.
- Department.

These details are predictable, so relational columns work perfectly. 🧱

But now consider student preferences. 🤔

One student prefers dark mode, another prefers light mode, and another has custom editor settings.

```json
{
  "theme": "dark",
  "font_size": 16,
  "editor": "monaco"
}
```

Another student might have:

```json
{
  "theme": "light",
  "font_size": 14,
  "editor": "vscode",
  "animations": false,
  "language": "en"
}
```

Notice something interesting? 👀

Both records describe student preferences, but their structures are not identical.

Should we create a new database column every time a new preference appears? 😵

That would quickly become difficult to maintain.

**JSON and JSONB allow PostgreSQL to store and query semi-structured data inside database columns.** 🚀

## 🧠 Our visual learning map

```text
                 DHritii DATABASE
                        |
              ┌─────────┴─────────┐
              |                   |
              v                   v
        STRUCTURED DATA     FLEXIBLE DATA
              |                   |
              v                   v
        RELATIONAL TABLES      JSON / JSONB
              |                   |
              v                   v
        FIXED COLUMNS       VARIABLE STRUCTURE
              |                   |
              └─────────┬─────────┘
                        |
                        v
                 POSTGRESQL ENGINE
```

## 🎯 Module objectives

By the end of this module, you should be able to:

- Understand semi-structured data.
- Understand JSON syntax and structure.
- Differentiate JSON and JSONB.
- Store JSON documents in PostgreSQL.
- Extract JSON objects and values.
- Navigate nested JSON structures.
- Query JSON arrays.
- Modify JSON documents.
- Convert relational rows into JSON.
- Convert JSON into relational rows.
- Validate JSON documents.
- Create JSONB indexes.
- Understand GIN indexing.
- Use generated columns with JSON data.
- Compare relational and document modelling.
- Build a practical DHritii learning-event database.

---

# 🧠 2. First Understand — Structured vs Semi-Structured Data

Let's understand this using a school admission form. 🏫

Every student must provide:

- Roll number.
- Name.
- Date of birth.
- Department.

These fields are predictable.

We can create a table:

| student_id | student_name | department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Riya | ECE |
| 103 | Rahul | IT |

This is structured data because the database schema defines the expected columns. 🧱

Now imagine students can customise their learning dashboards.

Some may provide:

- Preferred theme.
- Font size.
- Favourite programming language.
- Editor preferences.
- Accessibility settings.
- Optional learning preferences.

Not every student needs every setting.

This is a good example of semi-structured data.

## 📦 Three common data categories

| Data category | Meaning | Example |
|---|---|---|
| Structured | Predefined fields and organisation | Relational tables |
| Semi-structured | Flexible structure with identifiable organisation | JSON, XML |
| Unstructured | No fixed tabular structure | Images, audio, videos, free-form documents |

### Visualisation

```text
STRUCTURED
┌───────────┬───────────┐
│ ID        │ NAME      │
├───────────┼───────────┤
│ 101       │ Aman      │
│ 102       │ Riya      │
└───────────┴───────────┘

SEMI-STRUCTURED
┌────────────────────────────┐
│ {                          │
│   "theme": "dark",          │
│   "font_size": 16           │
│ }                          │
└────────────────────────────┘

UNSTRUCTURED
┌────────────────────────────┐
│                            │
│      IMAGE / AUDIO         │
│      VIDEO / DOCUMENT      │
│                            │
└────────────────────────────┘
```

### Important distinction

JSON is structured text representing data, but its schema can be flexible.

It does not mean that JSON has no structure.

JSON has defined syntax and data types.

---

# 🧩 3. What Is JSON?

JSON stands for **JavaScript Object Notation**.

Despite its name, JSON is not limited to JavaScript.

It is a language-independent data-interchange format widely used by APIs, applications and databases. 🌐

### Example

```json
{
  "student_id": 101,
  "student_name": "Aman",
  "department": "CSE",
  "active": true
}
```

This JSON object contains four key-value pairs.

Let's understand every component.

| Component | Meaning |
|---|---|
| `{}` | JSON object |
| `"student_id"` | Key |
| `101` | Number value |
| `"student_name"` | String key |
| `"Aman"` | String value |
| `true` | Boolean value |

### JSON data types

JSON supports six basic value categories:

1. String.
2. Number.
3. Boolean.
4. Null.
5. Object.
6. Array.

## 3.1 String

```json
{
  "name": "Aman"
}
```

Strings use double quotes.

## 3.2 Number

```json
{
  "age": 19,
  "percentage": 87.5
}
```

JSON has one general number category rather than separate integer and floating-point syntax categories.

## 3.3 Boolean

```json
{
  "active": true,
  "blocked": false
}
```

JSON Boolean values are `true` and `false`.

## 3.4 Null

```json
{
  "middle_name": null
}
```

JSON `null` represents an explicit null value.

It is not the same thing as a missing key.

## 3.5 Object

```json
{
  "student": {
    "name": "Aman",
    "department": "CSE"
  }
}
```

An object contains key-value pairs.

## 3.6 Array

```json
{
  "skills": [
    "C",
    "C++",
    "Python",
    "SQL"
  ]
}
```

An array contains an ordered sequence of values.

---

# 🪆 4. Nested JSON — Data Inside Data!

JSON objects can contain other objects and arrays.

Imagine a student profile containing personal information, academic information and preferences.

```json
{
  "student_id": 101,
  "profile": {
    "name": "Aman",
    "department": "CSE"
  },
  "learning": {
    "languages": [
      "C",
      "C++",
      "Python"
    ],
    "current_module": "Database Engineering"
  },
  "preferences": {
    "theme": "dark",
    "notifications": true
  }
}
```

### Visualise the structure as a tree

```text
                  ROOT OBJECT
                       |
        ┌──────────────┼──────────────┐
        |              |              |
        v              v              v
      PROFILE        LEARNING     PREFERENCES
        |              |              |
     ┌──┴──┐       ┌───┴────┐     ┌───┴──────┐
     |     |       |        |     |          |
    NAME DEPT   LANGUAGES MODULE THEME   NOTIFICATIONS
                   |
             ┌─────┼─────┐
             |     |     |
             v     v     v
             C    C++  PYTHON
```

This tree structure is extremely important.

When we query nested JSON, we follow a path through this structure. 🧭

---

# 🧠 5. JSON vs JSONB — The Most Important Difference

PostgreSQL provides two JSON-related data types:

- `JSON`
- `JSONB`

Both can store valid JSON data, but their internal representations differ.

## 5.1 JSON

The `JSON` type stores an exact copy of the input JSON text.

It preserves:

- Original whitespace.
- Object key order.
- Duplicate object keys in the stored text.

PostgreSQL validates the JSON syntax when the value is inserted.

## 5.2 JSONB

The `JSONB` type stores JSON data in a decomposed binary representation.

It does not preserve:

- Original whitespace.
- Original object key order.
- Duplicate object keys as separate entries.

When duplicate object keys occur, the last value is retained in the JSONB representation.

JSONB is generally preferable for applications that frequently query, filter and index JSON documents.

### Visual comparison

```text
                 INPUT JSON
                      |
          ┌───────────┴───────────┐
          |                       |
          v                       v
        JSON                    JSONB
          |                       |
          v                       v
     TEXT STORAGE          BINARY REPRESENTATION
          |                       |
          v                       v
    PRESERVES INPUT        NORMALISED STRUCTURE
       FORMATTING          FOR DATABASE OPERATIONS
```

### Comparison table

| Feature | JSON | JSONB |
|---|---|---|
| Storage representation | Text | Decomposed binary |
| Validates JSON syntax | Yes | Yes |
| Preserves whitespace | Yes | No |
| Preserves object key order | Yes | No |
| Preserves duplicate keys | Yes | No |
| Supports indexing | Limited practical use compared with JSONB | Extensive indexing support |
| Repeated document processing | Can require reparsing | Generally more efficient |
| Typical application choice | Preserve original JSON text | Queryable JSON documents |

### Important engineering principle

Choose JSON when preserving the original JSON text representation matters.

Choose JSONB when querying, indexing and manipulating structured JSON values is the main requirement.

JSONB is not automatically faster for every possible operation.

Measure the workload.

---

# 🛠️ 6. Create Your First JSON and JSONB Columns

Let's create a simple practice table.

```sql
CREATE TABLE student_preferences (
    student_id BIGINT PRIMARY KEY,
    preferences_json JSON,
    preferences_jsonb JSONB
);
```

Insert a record:

```sql
INSERT INTO student_preferences (
    student_id,
    preferences_json,
    preferences_jsonb
)
VALUES (
    101,
    '{"theme":"dark","font_size":16}',
    '{"theme":"dark","font_size":16}'
);
```

Retrieve:

```sql
SELECT *
FROM student_preferences;
```

Now you have stored JSON documents inside relational table columns.

### Important observation

The table still has a normal relational structure.

JSONB is simply one of its column data types.

PostgreSQL remains a relational database.

---

# 🔍 7. JSON Operators — How to Open the JSON Box

PostgreSQL provides operators for extracting information from JSON and JSONB values.

The two most important operators are:

- `->`
- `->>`

Let's understand them.

## 7.1 The `->` operator

It extracts a JSON object field or array element as a JSON value.

Example:

```sql
SELECT preferences_jsonb -> 'theme'
FROM student_preferences;
```

Result:

```json
"dark"
```

Notice that the result is still a JSON value.

## 7.2 The `->>` operator

It extracts a JSON object field or array element as text.

Example:

```sql
SELECT preferences_jsonb ->> 'theme'
FROM student_preferences;
```

Result:

```text
dark
```

The result is SQL text, not JSON.

### Visual comparison

```text
JSONB DOCUMENT
      |
      v
"theme": "dark"
      |
   ┌──┴──┐
   |     |
   v     v
  ->    ->>
   |     |
   v     v
 JSON   TEXT
```

### Remember this trick

- `->` means JSON result.
- `->>` means text result.

This distinction matters when comparing values or performing calculations.

---

# 🧭 8. Access Nested JSON Objects

Consider this document:

```json
{
  "student": {
    "name": "Aman",
    "department": "CSE"
  },
  "preferences": {
    "theme": "dark"
  }
}
```

Suppose we want the student's name.

We can use:

```sql
SELECT
    document -> 'student' -> 'name'
FROM json_lab;
```

The result is JSON:

```json
"Aman"
```

To get text:

```sql
SELECT
    document -> 'student' ->> 'name'
FROM json_lab;
```

Result:

```text
Aman
```

### Path visualisation

```text
DOCUMENT
   |
   v
student
   |
   v
name
   |
   v
"Aman"
```

Each `->` follows one level deeper into the JSON object.

---

# 🔢 9. Access JSON Array Elements

Consider:

```json
{
  "languages": [
    "C",
    "C++",
    "Python",
    "Java"
  ]
}
```

JSON arrays use zero-based indexing.

That means:

| Index | Value |
|---:|---|
| 0 | C |
| 1 | C++ |
| 2 | Python |
| 3 | Java |

Extract Python:

```sql
SELECT
    document -> 'languages' -> 2
FROM json_lab;
```

Extract as text:

```sql
SELECT
    document -> 'languages' ->> 2
FROM json_lab;
```

### Visualisation

```text
       LANGUAGES ARRAY
       ┌───────────────┐
       │ 0 → C         │
       │ 1 → C++       │
       │ 2 → Python    │
       │ 3 → Java      │
       └───────────────┘
               |
               v
          INDEX = 2
               |
               v
            PYTHON
```

### Important distinction

JSON array indexing starts at zero.

This differs from some PostgreSQL SQL-array operations, where ordinary arrays commonly use one-based indexing by default.

Do not confuse the two.

---

# 🔑 10. JSONB Navigation with Path Operators

PostgreSQL also provides path operators.

The two useful operators are:

- `#>`
- `#>>`

They allow navigation through multiple nested levels using a text array path.

Example document:

```json
{
  "student": {
    "profile": {
      "name": "Aman"
    }
  }
}
```

Extract the JSON value:

```sql
SELECT
    document #> '{student,profile,name}'
FROM json_lab;
```

Extract as text:

```sql
SELECT
    document #>> '{student,profile,name}'
FROM json_lab;
```

### Comparison

| Operator | Result |
|---|---|
| `->` | JSON/JSONB value |
| `->>` | Text |
| `#>` | JSON/JSONB value from a path |
| `#>>` | Text from a path |

### Visualisation

```text
DOCUMENT
   |
   v
student
   |
   v
profile
   |
   v
name
   |
   v
Aman
```

The path operator lets you describe the complete navigation path in one expression.

---

# 🔍 11. JSONB Existence and Containment Operators

Now let's make our queries more powerful.

PostgreSQL provides several JSONB operators.

## 11.1 Key existence: `?`

Check whether an object contains a key.

```sql
SELECT
    '{"theme":"dark","font_size":16}'::JSONB
    ? 'theme';
```

Result:

```text
true
```

## 11.2 Any key exists: `?|`

```sql
SELECT
    '{"theme":"dark","font_size":16}'::JSONB
    ?| ARRAY['theme', 'language'];
```

This returns true if at least one listed key exists at the top level.

## 11.3 All keys exist: `?&`

```sql
SELECT
    '{"theme":"dark","font_size":16}'::JSONB
    ?& ARRAY['theme', 'font_size'];
```

This returns true if every listed key exists at the top level.

## 11.4 Containment: `@>`

Check whether one JSONB value contains another.

```sql
SELECT
    '{"theme":"dark","font_size":16}'::JSONB
    @> '{"theme":"dark"}'::JSONB;
```

Result:

```text
true
```

The left document contains the requested key-value structure.

## 11.5 Contained by: `<@`

This is the reverse containment relationship.

```sql
SELECT
    '{"theme":"dark"}'::JSONB
    <@ '{"theme":"dark","font_size":16}'::JSONB;
```

Result:

```text
true
```

### Visualisation

```text
       LARGE JSONB OBJECT
       ┌───────────────────┐
       │ theme: dark       │
       │ font_size: 16     │
       │ editor: monaco    │
       └───────────────────┘
                 |
                 v
       CONTAINS SMALL OBJECT?
                 |
                 v
       {"theme":"dark"}
                 |
                 v
               TRUE
```

### Important caveat

The `?`, `?|` and `?&` operators test top-level keys or string array elements, not arbitrary nested keys throughout a document.

For nested structures, navigate to the relevant object first or use appropriate JSONPath operations.

---

# 🧠 12. JSON Functions — Beyond Simple Extraction

Operators are useful, but PostgreSQL also provides functions for JSON processing.

Let's explore important ones.

## 12.1 jsonb_typeof()

Find the JSON value type.

```sql
SELECT jsonb_typeof(
    '{"name":"Aman"}'::JSONB
);
```

Result:

```text
object
```

Example:

```sql
SELECT
    jsonb_typeof('["C","Python"]'::JSONB),
    jsonb_typeof('true'::JSONB),
    jsonb_typeof('25'::JSONB);
```

Expected categories:

```text
array | boolean | number
```

## 12.2 jsonb_array_length()

Find the number of elements in an array.

```sql
SELECT jsonb_array_length(
    '["C","C++","Python","Java"]'::JSONB
);
```

Result:

```text
4
```

## 12.3 jsonb_object_keys()

Extract the top-level keys of an object.

```sql
SELECT jsonb_object_keys(
    '{"name":"Aman","department":"CSE"}'::JSONB
);
```

Result:

```text
name
department
```

## 12.4 jsonb_each()

Expand a JSONB object into key-value rows.

```sql
SELECT *
FROM jsonb_each(
    '{"name":"Aman","department":"CSE"}'::JSONB
);
```

Conceptual result:

| key | value |
|---|---|
| name | `"Aman"` |
| department | `"CSE"` |

## 12.5 jsonb_each_text()

Similar to `jsonb_each`, but returns values as text.

```sql
SELECT *
FROM jsonb_each_text(
    '{"name":"Aman","department":"CSE"}'::JSONB
);
```

## 12.6 jsonb_array_elements()

Expand an array into separate rows.

```sql
SELECT *
FROM jsonb_array_elements(
    '["C","C++","Python"]'::JSONB
);
```

Result:

```text
"C"
"C++"
"Python"
```

## 12.7 jsonb_array_elements_text()

Return array elements as text.

```sql
SELECT *
FROM jsonb_array_elements_text(
    '["C","C++","Python"]'::JSONB
);
```

Result:

```text
C
C++
Python
```

### Important lesson

JSON functions can transform one document into multiple relational rows.

This is extremely useful for reporting and analytics.

---

# 🧩 13. JSONB Mutation — Modify Existing Documents

Imagine a student changes their theme from dark to light.

We do not necessarily need to replace the entire document.

PostgreSQL provides JSONB modification functions.

## 13.1 jsonb_set()

Example document:

```json
{
  "theme": "dark",
  "font_size": 16
}
```

Update the theme:

```sql
SELECT jsonb_set(
    '{"theme":"dark","font_size":16}'::JSONB,
    '{theme}',
    '"light"'::JSONB
);
```

Result:

```json
{
  "theme": "light",
  "font_size": 16
}
```

### Understand the arguments

```sql
jsonb_set(
    target,
    path,
    new_value
)
```

| Argument | Meaning |
|---|---|
| Target | Original JSONB document |
| Path | Location to modify |
| New value | Replacement JSONB value |

## 13.2 Add a nested preference

```sql
SELECT jsonb_set(
    '{"preferences":{"theme":"dark"}}'::JSONB,
    '{preferences,animations}',
    'true'::JSONB,
    true
);
```

The final argument controls whether missing target keys can be created along the specified path.

It does not automatically create every missing intermediate object.

## 13.3 Remove a key using `-`

```sql
SELECT
    '{"theme":"dark","font_size":16}'::JSONB
    - 'font_size';
```

Result:

```json
{
  "theme": "dark"
}
```

## 13.4 Remove a nested path using `#-`

```sql
SELECT
    '{"preferences":{"theme":"dark","font_size":16}}'::JSONB
    #- '{preferences,font_size}';
```

## 13.5 Concatenate JSONB using `||`

```sql
SELECT
    '{"theme":"dark"}'::JSONB
    ||
    '{"font_size":16}'::JSONB;
```

Result:

```json
{
  "theme": "dark",
  "font_size": 16
}
```

### Important caveat

For JSONB objects, concatenation is a top-level merge, not a recursive deep merge.

If both objects contain the same key, the right-hand value takes precedence.

Arrays are concatenated as arrays.

Do not assume `||` intelligently merges nested documents.

---

# 🔄 14. Convert Relational Data into JSON

PostgreSQL is a relational database, but it can generate JSON output directly.

This is especially useful when building APIs.

Imagine your application stores students in a normal table.

```sql
CREATE TABLE students_json_lab (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO students_json_lab VALUES
(101, 'Aman', 'CSE'),
(102, 'Riya', 'ECE'),
(103, 'Rahul', 'IT');
```

## 14.1 row_to_json()

Convert a row into JSON.

```sql
SELECT row_to_json(s)
FROM students_json_lab AS s;
```

Each row becomes a JSON object.

## 14.2 to_jsonb()

Convert a PostgreSQL value into JSONB.

```sql
SELECT to_jsonb(s)
FROM students_json_lab AS s;
```

## 14.3 json_agg()

Aggregate multiple values into a JSON array.

```sql
SELECT json_agg(s)
FROM students_json_lab AS s;
```

## 14.4 jsonb_agg()

Aggregate multiple values into a JSONB array.

```sql
SELECT jsonb_agg(s)
FROM students_json_lab AS s;
```

## 14.5 jsonb_build_object()

Build a JSONB object from explicit key-value pairs.

```sql
SELECT jsonb_build_object(
    'student_id', 101,
    'name', 'Aman',
    'department', 'CSE'
);
```

## 14.6 jsonb_build_array()

Build a JSONB array.

```sql
SELECT jsonb_build_array(
    'C',
    'C++',
    'Python'
);
```

### API response visualisation

```text
          RELATIONAL TABLE
                 |
                 v
          JSON GENERATION
                 |
                 v
          APPLICATION API
                 |
                 v
          JSON RESPONSE
                 |
                 v
          FRONTEND CLIENT
```

This allows PostgreSQL to generate structured API response fragments without requiring every transformation to happen in application code.

---

# 🔄 15. Convert JSON into Relational Rows

Now let's perform the opposite operation.

Suppose an API sends this JSON document:

```json
{
  "student_id": 101,
  "student_name": "Aman",
  "department": "CSE"
}
```

We want to extract its fields into relational columns.

PostgreSQL provides functions such as:

- `json_to_record()`
- `jsonb_to_record()`
- `json_to_recordset()`
- `jsonb_to_recordset()`

## 15.1 jsonb_to_record()

```sql
SELECT *
FROM jsonb_to_record(
    '{
        "student_id": 101,
        "student_name": "Aman",
        "department": "CSE"
    }'::JSONB
)
AS student(
    student_id BIGINT,
    student_name TEXT,
    department TEXT
);
```

Result:

| student_id | student_name | department |
|---:|---|---|
| 101 | Aman | CSE |

### Important observation

You must provide the expected output column definitions.

PostgreSQL converts the JSON values into those declared SQL types where possible.

## 15.2 jsonb_to_recordset()

Suppose the JSON contains multiple students:

```json
[
  {
    "student_id": 101,
    "student_name": "Aman",
    "department": "CSE"
  },
  {
    "student_id": 102,
    "student_name": "Riya",
    "department": "ECE"
  }
]
```

Convert the array into rows:

```sql
SELECT *
FROM jsonb_to_recordset(
    '[
        {
            "student_id": 101,
            "student_name": "Aman",
            "department": "CSE"
        },
        {
            "student_id": 102,
            "student_name": "Riya",
            "department": "ECE"
        }
    ]'::JSONB
)
AS students(
    student_id BIGINT,
    student_name TEXT,
    department TEXT
);
```

### Visualisation

```text
              JSON ARRAY
                  |
          ┌───────┴───────┐
          |               |
          v               v
       OBJECT 1        OBJECT 2
          |               |
          v               v
       SQL ROW 1       SQL ROW 2
          |               |
          └───────┬───────┘
                  |
                  v
            RELATIONAL RESULT
```

This is extremely useful for importing API payloads.

---

# 🧭 16. JSONPath — Query Deeply Nested Documents

As documents become larger, manually navigating each field can become inconvenient.

PostgreSQL supports SQL/JSON path expressions through JSONPath.

JSONPath provides a way to describe paths and filters inside JSON documents.

Consider:

```json
{
  "students": [
    {
      "name": "Aman",
      "marks": 85
    },
    {
      "name": "Riya",
      "marks": 92
    },
    {
      "name": "Rahul",
      "marks": 65
    }
  ]
}
```

Suppose we want students whose marks are greater than 80.

PostgreSQL provides:

- `jsonb_path_exists()`
- `jsonb_path_query()`
- `jsonb_path_query_array()`
- `jsonb_path_query_first()`

## 16.1 Check whether a matching value exists

```sql
SELECT jsonb_path_exists(
    '{
        "students": [
            {"name":"Aman","marks":85},
            {"name":"Riya","marks":92},
            {"name":"Rahul","marks":65}
        ]
    }'::JSONB,
    '$.students[*] ? (@.marks > 80)'
);
```

Result:

```text
true
```

## 16.2 Extract matching elements

```sql
SELECT jsonb_path_query(
    '{
        "students": [
            {"name":"Aman","marks":85},
            {"name":"Riya","marks":92},
            {"name":"Rahul","marks":65}
        ]
    }'::JSONB,
    '$.students[*] ? (@.marks > 80)'
);
```

The query returns matching student objects.

### Understand JSONPath symbols

| Symbol | Meaning |
|---|---|
| `$` | Root document |
| `.` | Access object property |
| `[*]` | All array elements |
| `?()` | Filter expression |
| `@` | Current item |

### Visualisation

```text
ROOT $
  |
  v
students
  |
  v
[*] ALL STUDENTS
  |
  v
FILTER: marks > 80
  |
  ├── Aman 85  ✅
  ├── Riya 92  ✅
  └── Rahul 65 ❌
```

### Important caveat

JSONPath provides powerful querying, but it is not a replacement for a carefully designed relational schema.

Use it when flexible document navigation is actually useful.

---

# 🧱 17. JSON Validation — Flexible Does Not Mean Careless

Now let's discuss an important industry problem.

Suppose an application inserts:

```json
{
  "theme": "dark",
  "font_size": "sixteen"
}
```

But the application expects `font_size` to be a number.

The JSON syntax is valid.

However, the business data is incorrect.

This reveals an important distinction:

**Valid JSON does not automatically mean valid application data.**

## 17.1 Basic type validation

PostgreSQL provides `jsonb_typeof()`.

Example:

```sql
SELECT jsonb_typeof(
    '{"font_size":16}'::JSONB -> 'font_size'
);
```

Result:

```text
number
```

## 17.2 Validate required keys

Suppose a learning event must contain:

- `event_type`
- `student_id`
- `timestamp`

We can use a CHECK constraint.

```sql
CREATE TABLE learning_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payload JSONB NOT NULL,

    CONSTRAINT event_payload_object
        CHECK (jsonb_typeof(payload) = 'object'),

    CONSTRAINT event_type_required
        CHECK (payload ? 'event_type'),

    CONSTRAINT student_id_required
        CHECK (payload ? 'student_id')
);
```

This ensures the document is an object and contains the required top-level keys.

But it does not yet validate all their types.

## 17.3 Validate field types

```sql
ALTER TABLE learning_events
ADD CONSTRAINT event_student_id_number
CHECK (
    jsonb_typeof(payload -> 'student_id') = 'number'
);
```

### Important NULL behaviour

SQL CHECK constraints reject FALSE, but accept TRUE or UNKNOWN.

Therefore, if a key is missing, an expression involving it may evaluate to SQL NULL and accidentally pass a CHECK constraint.

The separate required-key constraints above prevent that particular issue.

### Professional lesson

Use explicit constraints for required fields and types.

For complex validation, application-level schema validation or a carefully designed database validation function may be appropriate.

---

# 🧩 18. JSON Null vs Missing Key vs SQL NULL

This is a subtle but extremely important topic.

Consider three situations.

### Situation A — JSON key is missing

```json
{
  "name": "Aman"
}
```

There is no `age` key.

### Situation B — JSON key exists with JSON null

```json
{
  "name": "Aman",
  "age": null
}
```

The key exists, but its value is JSON null.

### Situation C — SQL column is NULL

```sql
INSERT INTO student_preferences (
    student_id,
    preferences_jsonb
)
VALUES (101, NULL);
```

The entire SQL column value is NULL.

These are three different states.

### Comparison

| Situation | Meaning |
|---|---|
| Missing key | Key does not exist |
| JSON null | Key exists with JSON null value |
| SQL NULL | Entire database column has no SQL value |

### Test missing key

```sql
SELECT
    '{}'::JSONB ? 'age';
```

Result:

```text
false
```

### Test JSON null

```sql
SELECT
    '{"age":null}'::JSONB ? 'age';
```

Result:

```text
true
```

### Extract JSON null

```sql
SELECT
    '{"age":null}'::JSONB -> 'age';
```

This returns a JSONB null value.

### Extract as text

```sql
SELECT
    '{"age":null}'::JSONB ->> 'age';
```

This returns SQL NULL.

### Test the entire SQL column

```sql
SELECT
    preferences_jsonb IS NULL
FROM student_preferences;
```

This checks whether the database column itself is SQL NULL.

### Important lesson

Never treat missing keys, JSON null and SQL NULL as interchangeable.

---

# ⚡ 19. JSONB Indexing — Make Document Searches Faster

Imagine DHritii stores 10 million learning events.

Each event contains:

```json
{
  "event_type": "lesson_completed",
  "student_id": 101,
  "course_id": 201
}
```

Now the application frequently executes:

```sql
SELECT *
FROM learning_events
WHERE payload @> '{"event_type":"lesson_completed"}';
```

Without a suitable index, PostgreSQL may need to scan many rows.

We need JSONB indexing.

## 19.1 GIN index

GIN stands for **Generalized Inverted Index**.

Think of a book index.

Instead of reading the entire book to find a topic, you look at the index and find where the topic appears.

GIN follows a similar indexing idea.

It indexes components extracted from composite values such as JSONB documents.

Create:

```sql
CREATE INDEX idx_learning_events_payload
ON learning_events
USING GIN (payload);
```

This uses the default JSONB GIN operator class.

It supports several JSONB containment and existence operations.

## 19.2 JSONB operator classes

PostgreSQL provides two important JSONB GIN operator classes:

- `jsonb_ops`
- `jsonb_path_ops`

### Default jsonb_ops

```sql
CREATE INDEX idx_payload_ops
ON learning_events
USING GIN (payload jsonb_ops);
```

It supports a broad range of JSONB operators, including:

- `?`
- `?|`
- `?&`
- `@>`
- `@?`
- `@@`

### jsonb_path_ops

```sql
CREATE INDEX idx_payload_path
ON learning_events
USING GIN (payload jsonb_path_ops);
```

It supports a more specialised set of operators, notably:

- `@>`
- `@?`
- `@@`

It can be more compact and efficient for supported containment and JSONPath workloads, but it does not support the top-level key-existence operators `?`, `?|` and `?&`.

### Comparison

| Feature | jsonb_ops | jsonb_path_ops |
|---|---|---|
| Key existence | Yes | No |
| Containment | Yes | Yes |
| JSONPath operators | Yes | Yes |
| Index structure | General-purpose | More specialised |
| Typical use | Diverse JSONB operations | Containment-heavy workload |

### Important warning

Do not create both index types automatically.

Choose according to the operators your application actually uses.

---

# 🔍 20. Expression Indexes on JSONB Fields

Suppose the application frequently filters by `student_id`.

Example:

```sql
SELECT *
FROM learning_events
WHERE (payload ->> 'student_id') = '101';
```

A general GIN index may not be the best index for this exact text-extraction query.

We can create an expression index.

```sql
CREATE INDEX idx_learning_events_student_id
ON learning_events (
    (payload ->> 'student_id')
);
```

Now the index matches the expression used in the query.

### Numeric comparison

Suppose `student_id` is stored as a JSON number.

You may query:

```sql
SELECT *
FROM learning_events
WHERE (payload ->> 'student_id')::BIGINT = 101;
```

The corresponding expression index could be:

```sql
CREATE INDEX idx_learning_events_student_id_num
ON learning_events (
    ((payload ->> 'student_id')::BIGINT)
);
```

### Important caution

The cast can fail if some documents contain non-numeric values.

Validate the data before relying on this expression.

### Engineering lesson

Index the expression your query actually uses.

An index on the JSONB document does not automatically accelerate every possible expression involving that document.

---

# 🧱 21. Generated Columns — Combine JSON Flexibility with Relational Structure

Imagine learning events are stored in JSONB.

But `student_id` is searched frequently.

We want flexible event payloads while keeping frequently accessed fields easy to query.

Generated columns can help.

Example:

```sql
CREATE TABLE learning_event_store (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payload JSONB NOT NULL,

    student_id BIGINT
        GENERATED ALWAYS AS (
            (payload ->> 'student_id')::BIGINT
        ) STORED
);
```

Insert:

```sql
INSERT INTO learning_event_store (payload)
VALUES (
    '{"student_id":101,"event_type":"lesson_completed"}'
);
```

Query:

```sql
SELECT *
FROM learning_event_store
WHERE student_id = 101;
```

Create an index:

```sql
CREATE INDEX idx_learning_event_store_student
ON learning_event_store(student_id);
```

### Visualisation

```text
            JSONB PAYLOAD
                  |
                  v
       {"student_id":101,...}
                  |
                  v
          GENERATED COLUMN
                  |
                  v
            student_id
                  |
                  v
             B-TREE INDEX
```

### Why is this useful?

You retain flexible document storage while exposing important fields as typed relational columns.

### Important caveats

- PostgreSQL generated columns must follow the version-specific generation rules.
- Stored generated expressions must use immutable functions.
- The generated column cannot be directly assigned a normal inserted value.
- A malformed value can cause the generated expression to fail.
- Generated columns do not eliminate the need for good schema design.

---

# 🧠 22. JSONB vs Relational Modelling

Now we reach one of the most important architecture decisions.

Should we store everything in JSONB?

Absolutely not. 😄

Imagine a university system.

It contains:

- Students.
- Teachers.
- Courses.
- Enrolments.
- Attendance.
- Results.
- User preferences.

Should we place the entire university inside one enormous JSON document?

That would create serious problems.

## Relational modelling

Use relational tables for stable entities and relationships.

```text
STUDENTS
   |
   v
ENROLMENTS
   |
   v
COURSES
```

Advantages:

- Strong constraints.
- Foreign keys.
- Clear relationships.
- Efficient relational joins.
- Structured reporting.
- Explicit data types.

## JSONB modelling

Use JSONB for appropriate flexible attributes and documents.

Examples:

- User preferences.
- External API payloads.
- Variable configuration.
- Event metadata.
- Optional feature settings.

### Comparison

| Requirement | Relational columns | JSONB |
|---|---|---|
| Stable business entities | Excellent | Usually unnecessary |
| Foreign-key relationships | Native support | Not automatically enforced inside documents |
| Variable optional attributes | Possible but can become awkward | Often useful |
| Strong typed constraints | Native | Requires additional validation |
| Flexible nested documents | Less natural | Excellent |
| Complex joins | Native relational operations | Often requires expansion or extraction |
| Indexing | Many index types | JSONB GIN and expression indexes |
| Frequent individual field updates | Often straightforward | Usually involves a new row version and document update |

### Golden rule

**Use relational modelling for core business entities and JSONB for genuinely flexible document-like information.**

Do not use JSONB merely to avoid designing tables.

---

# 🏭 23. Industry Case Study — DHritii Learning Event Engine

Imagine DHritii tracks student learning activity.

Events include:

- Lesson opened.
- Quiz attempted.
- Code executed.
- Course completed.
- Learning reel watched.
- AI tutor interaction completed.

Each event may contain different metadata.

Example 1:

```json
{
  "event_type": "quiz_attempted",
  "student_id": 101,
  "course_id": 201,
  "score": 85,
  "attempt_number": 2
}
```

Example 2:

```json
{
  "event_type": "code_executed",
  "student_id": 101,
  "language": "Python",
  "execution_time_ms": 145,
  "success": true
}
```

Example 3:

```json
{
  "event_type": "learning_reel_watched",
  "student_id": 102,
  "reel_id": "R-501",
  "watch_duration_seconds": 45
}
```

These events share a common identity but have different metadata.

## Proposed schema

```sql
CREATE TABLE dhritii_learning_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL,
    event_type TEXT NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    payload JSONB NOT NULL
);
```

### Why store student_id and event_type separately?

Because they are common, important fields.

They are likely to be used frequently for:

- Filtering.
- Joins.
- Aggregation.
- Indexing.
- Reporting.
- Data integrity.

The flexible event-specific fields can remain inside JSONB.

## Create indexes

```sql
CREATE INDEX idx_dhritii_events_student
ON dhritii_learning_events(student_id);
```

```sql
CREATE INDEX idx_dhritii_events_type
ON dhritii_learning_events(event_type);
```

```sql
CREATE INDEX idx_dhritii_events_payload
ON dhritii_learning_events
USING GIN(payload);
```

## Insert events

```sql
INSERT INTO dhritii_learning_events (
    student_id,
    event_type,
    payload
)
VALUES
(
    101,
    'quiz_attempted',
    '{
        "course_id": 201,
        "score": 85,
        "attempt_number": 2
    }'
),
(
    101,
    'code_executed',
    '{
        "language": "Python",
        "execution_time_ms": 145,
        "success": true
    }'
);
```

## Query quiz events

```sql
SELECT *
FROM dhritii_learning_events
WHERE event_type = 'quiz_attempted';
```

## Find successful Python executions

```sql
SELECT *
FROM dhritii_learning_events
WHERE event_type = 'code_executed'
  AND payload @> '{"language":"Python","success":true}'::JSONB;
```

## Calculate average quiz score

```sql
SELECT
    AVG((payload ->> 'score')::NUMERIC) AS average_score
FROM dhritii_learning_events
WHERE event_type = 'quiz_attempted';
```

### Important engineering warning

The last query assumes every matching quiz event has a valid numeric `score`.

In a production system, enforce this through validation or a more strongly typed event design.

---

# ⚡ 24. JSONB Performance Engineering

JSONB is powerful, but poor document design can create performance problems.

### Common performance issues

1. Very large JSON documents.
2. Missing indexes.
3. Incorrect GIN operator-class selection.
4. Repeated casting in queries.
5. Frequently updated large documents.
6. Excessive nested-document traversal.
7. Duplicating relational information inside JSON.
8. Using JSONB for highly relational workloads.

### Understand MVCC implications

PostgreSQL uses MVCC.

When a row is updated, PostgreSQL generally creates a new row version.

Updating a JSONB field is not the same as modifying one tiny byte inside a document in place.

The update can create a new row version and involve substantial work, especially for large documents.

### Practical recommendations

- Keep documents reasonably sized.
- Extract frequently queried fields into relational columns or generated columns where appropriate.
- Create only workload-justified indexes.
- Avoid unnecessary document rewrites.
- Use `EXPLAIN (ANALYZE, BUFFERS)` to investigate performance.
- Consider partitioning very large event tables based on their actual lifecycle and query patterns.
- Validate documents before inserting them.

---

# 🧪 25. Advanced Laboratory — JSONB Query and Index Benchmark

Let's build a small experiment.

## Step 1 — Create a test table

```sql
CREATE TABLE jsonb_benchmark (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payload JSONB NOT NULL
);
```

## Step 2 — Generate sample records

```sql
INSERT INTO jsonb_benchmark(payload)
SELECT jsonb_build_object(
    'student_id',
    (g % 10000) + 1,
    'event_type',
    CASE
        WHEN g % 3 = 0 THEN 'quiz_attempted'
        WHEN g % 3 = 1 THEN 'code_executed'
        ELSE 'lesson_completed'
    END,
    'score',
    (g % 101),
    'success',
    (g % 2 = 0)
)
FROM generate_series(1, 200000) AS g;
```

## Step 3 — Analyse the table

```sql
ANALYZE jsonb_benchmark;
```

## Step 4 — Run a containment query

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM jsonb_benchmark
WHERE payload @> '{"event_type":"quiz_attempted"}'::JSONB;
```

## Step 5 — Create a GIN index

```sql
CREATE INDEX idx_jsonb_benchmark_payload
ON jsonb_benchmark
USING GIN(payload);
```

## Step 6 — Run the query again

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM jsonb_benchmark
WHERE payload @> '{"event_type":"quiz_attempted"}'::JSONB;
```

## Step 7 — Compare execution plans

Observe:

- Sequential scan vs index scan.
- Estimated rows.
- Actual rows.
- Planning time.
- Execution time.
- Shared buffer hits.
- Shared buffer reads.

### Important warning

A sequential scan may still be faster for some queries.

For example, if the query matches a large percentage of the table, scanning the table sequentially can be cheaper than using an index.

Do not force index usage simply to prove that an index exists.

---

# 🔐 26. JSONB Security and Application Validation

JSONB does not automatically make application input safe.

Imagine an API accepts:

```json
{
  "student_id": 101,
  "role": "admin"
}
```

Should the application trust the submitted role?

No.

The database must not blindly accept security-sensitive attributes supplied by an untrusted client.

### Important security practices

- Validate incoming JSON against an application schema.
- Enforce important constraints inside PostgreSQL too.
- Never trust client-provided role or permission fields.
- Avoid storing secrets in ordinary JSONB configuration documents.
- Apply appropriate database privileges.
- Parameterise SQL queries.
- Avoid constructing SQL by concatenating JSON values.
- Limit access to sensitive payloads.
- Audit changes to important settings.

### Example: parameterised application query

A Python application using psycopg should pass JSON data as a query parameter rather than constructing SQL by string concatenation.

Conceptually:

```python
query = """
    INSERT INTO dhritii_learning_events
        (student_id, event_type, payload)
    VALUES (%s, %s, %s)
"""

cursor.execute(
    query,
    (101, "quiz_attempted", payload)
)
```

The exact Python representation and adaptation of `payload` depends on the psycopg version and the application's JSON adapter configuration.

---

# 🧠 27. Common JSON and JSONB Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Assuming JSON and JSONB are identical | Incorrect expectations about storage | Understand their representations |
| Using JSONB for everything | Weak relational modelling | Separate stable entities from flexible metadata |
| Confusing `->` and `->>` | Wrong output types | Remember JSON vs text |
| Forgetting zero-based JSON array indexing | Wrong array element | Start JSON indexing at 0 |
| Treating missing key as JSON null | Incorrect business logic | Test key existence separately |
| Assuming valid JSON means valid business data | Invalid application state | Add validation |
| Creating GIN indexes everywhere | Unnecessary storage and write overhead | Index real workloads |
| Using the wrong operator class | Required operators may not be supported | Match index class to queries |
| Casting arbitrary JSON text blindly | Runtime conversion errors | Validate before casting |
| Storing all relationships in JSON | Difficult joins and integrity | Use relational tables |
| Updating large documents frequently | Extra storage and write work | Keep frequently updated data appropriately structured |
| Assuming JSONB merge is recursive | Unexpected document contents | Understand top-level `||` behaviour |

---

# 📝 28. AKTU Examination Preparation

## Important theory questions

**Q1. What is JSON?**

JSON is a language-independent text-based data-interchange format used to represent structured data through objects, arrays and primitive values.

**Q2. What is JSONB?**

JSONB is PostgreSQL's binary decomposed representation of JSON data, designed for efficient processing and indexing.

**Q3. Differentiate JSON and JSONB.**

JSON stores the input text representation, whereas JSONB stores a decomposed binary representation and does not preserve original formatting or key order.

**Q4. What is a JSON object?**

A JSON object is a collection of key-value pairs enclosed in curly braces.

**Q5. What is a JSON array?**

A JSON array is an ordered collection of values enclosed in square brackets.

**Q6. Differentiate `->` and `->>`.**

`->` returns a JSON or JSONB value, whereas `->>` returns text.

**Q7. What are `#>` and `#>>`?**

They are JSON path extraction operators that return JSON/JSONB and text respectively.

**Q8. What is the purpose of `jsonb_set()`?**

It updates or creates a value at a specified path within a JSONB document, subject to its path and creation rules.

**Q9. What is GIN indexing?**

GIN stands for Generalized Inverted Index and is useful for indexing composite values such as JSONB documents.

**Q10. What is JSONPath?**

JSONPath is a path-expression language used to navigate and filter JSON document structures.

**Q11. What is `jsonb_array_elements()`?**

It expands a JSONB array into a set of rows.

**Q12. What is the difference between missing JSON keys and JSON null?**

A missing key does not exist in the object, whereas JSON null is an explicit value associated with an existing key.

---

# 🧠 29. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL type stores a decomposed binary representation of JSON?

Answer: JSONB.

**Q2.** Which operator extracts a JSON object field as text?

Answer: `->>`.

**Q3.** What is the first index of a JSON array?

Answer: 0.

**Q4.** Which operator checks whether a JSONB object contains a key?

Answer: `?`.

**Q5.** Which operator checks JSONB containment?

Answer: `@>`.

**Q6.** Which function expands a JSONB array into rows?

Answer: `jsonb_array_elements()`.

**Q7.** Which function converts a JSONB object into a record?

Answer: `jsonb_to_record()`.

**Q8.** Which index access method is commonly used for JSONB containment?

Answer: GIN.

**Q9.** Does JSONB preserve object key order?

Answer: No.

**Q10.** Does JSONB preserve duplicate object keys as separate entries?

Answer: No.

**Q11.** Can a valid JSON document contain invalid business data?

Answer: Yes.

**Q12.** Does using JSONB eliminate the need for relational database design?

Answer: No.

---

# 🧪 30. Knowledge Check

### Question 1

What does JSON stand for?

A. Java Standard Object Network  
B. JavaScript Object Notation  
C. Joint Structured Object Notation  
D. Java Storage Object Network

### Question 2

Which PostgreSQL type stores JSON in a decomposed binary representation?

A. TEXT  
B. JSON  
C. JSONB  
D. XML

### Question 3

Which operator returns JSONB?

A. `->>`  
B. `->`  
C. `=`  
D. `LIKE`

### Question 4

Which operator returns text?

A. `->`  
B. `@>`  
C. `->>`  
D. `#>`

### Question 5

What is the first JSON array index?

A. 0  
B. 1  
C. -1  
D. 10

### Question 6

Which operator checks whether a JSONB object contains another JSONB structure?

A. `+`  
B. `@>`  
C. `LIKE`  
D. `BETWEEN`

### Question 7

Which function expands JSONB arrays into rows?

A. `jsonb_set()`  
B. `jsonb_array_elements()`  
C. `jsonb_typeof()`  
D. `jsonb_object_keys()`

### Question 8

Which index type is commonly used for JSONB indexing?

A. GIN  
B. Heap  
C. HashMap  
D. Sequential

### Question 9

Which is a valid distinction between missing keys and JSON null?

A. They are identical  
B. Missing key does not exist; JSON null is an explicit value  
C. JSON null means SQL table deletion  
D. Missing keys always cause errors

### Question 10

Should every relational table be replaced by JSONB?

A. Yes  
B. No

**Answer key:** 1-B, 2-C, 3-B, 4-C, 5-A, 6-B, 7-B, 8-A, 9-B, 10-B.

---

# 🏆 31. Independent Engineering Challenges

## Beginner Challenges

1. Create a table with JSON and JSONB columns.
2. Insert simple JSON objects.
3. Insert nested JSON objects.
4. Insert JSON arrays.
5. Extract values using `->`.
6. Extract text using `->>`.
7. Access nested keys.
8. Access array elements.
9. Check JSONB key existence.
10. Compare JSON and JSONB output.

## Intermediate Challenges

11. Use `jsonb_set()`.
12. Remove JSONB keys.
13. Concatenate JSONB objects.
14. Expand JSON arrays into rows.
15. Convert relational rows into JSON.
16. Convert JSON arrays into relational rows.
17. Query nested data with JSONPath.
18. Add JSON validation constraints.
19. Create GIN indexes.
20. Create expression indexes.
21. Compare `jsonb_ops` and `jsonb_path_ops`.

## Advanced Challenges

22. Create generated columns from JSONB fields.
23. Benchmark JSONB queries with and without indexes.
24. Design an event-storage schema.
25. Compare relational and JSONB modelling.
26. Handle missing keys and JSON null safely.
27. Design application-level JSON validation.
28. Investigate large-document update costs.
29. Build a JSONB reporting query.
30. Document a production JSONB indexing strategy.

## Professional Challenge — DHritii Learning Event Engine

Build a practical event-storage system using PostgreSQL.

### Requirements

- Store student learning events.
- Use relational columns for common identifiers.
- Use JSONB for event-specific metadata.
- Validate required fields.
- Query nested event properties.
- Extract JSON arrays.
- Generate JSON API responses.
- Import JSON arrays as relational rows.
- Create appropriate indexes.
- Benchmark query plans.
- Document data-modelling decisions.

### Required evidence

- Schema design.
- SQL DDL.
- Sample event documents.
- Validation constraints.
- JSONB queries.
- GIN and expression indexes.
- EXPLAIN ANALYZE output.
- Performance comparison.
- Application integration example.
- Architecture decision record.

---

# 📋 32. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Semi-structured data | Explain structured vs semi-structured data |
| JSON syntax | Create objects and arrays |
| JSON vs JSONB | Explain storage differences |
| JSON extraction | Use `->` and `->>` |
| Nested navigation | Use `#>` and `#>>` |
| Array operations | Extract and expand JSON arrays |
| JSONB operators | Use existence and containment |
| JSONB mutation | Use `jsonb_set()` and removal operators |
| JSON generation | Convert relational rows to JSON |
| JSON record conversion | Convert JSON into relational rows |
| JSONPath | Query nested structures |
| Validation | Enforce required keys and data types |
| Indexing | Build GIN and expression indexes |
| Generated columns | Expose frequently queried fields |
| Data modelling | Select relational or JSONB representation |
| Performance | Analyse JSONB execution plans |
| Security | Validate and protect incoming documents |

### L2 completion standard

You should be able to design a hybrid relational-and-JSONB schema, store semi-structured data, query and modify it, enforce appropriate validation and select indexes based on actual application workloads.

---

# 🔗 33. Knowledge Bridge — Module 27

Congratulations! 🎉

You can now store and query flexible JSON documents inside PostgreSQL. 🧠

But imagine DHritii starts collecting millions of events every day.

The system needs to support:

- High-volume event ingestion.
- Time-based reporting.
- Historical analytics.
- Large-scale data retention.
- Efficient aggregation.
- Integration with analytics systems.

A normal application database and an analytical database do not always have the same workload requirements.

This leads us to the next module.

## 🚀 Next Module 27 — PostgreSQL Full-Text Search and Search Engineering

We will explore:

- Full-text search fundamentals.
- Lexemes and tokenisation.
- Text search configurations.
- `tsvector`.
- `tsquery`.
- `to_tsvector()`.
- `plainto_tsquery()`.
- `websearch_to_tsquery()`.
- Ranking search results.
- Highlighting matches.
- GIN full-text indexes.
- Multilingual search considerations.
- PostgreSQL search vs trigram similarity.
- Practical DHritii course and documentation search engine.

---

# ❤️ Final Engineering Reminder

JSONB allows PostgreSQL to work with flexible document-like data without abandoning relational database capabilities. 🧩

Remember these principles:

1. **JSON represents structured data using objects, arrays and primitive values.** 📦
2. **JSONB stores a decomposed binary representation of JSON data.** ⚙️
3. **`->` returns JSON/JSONB, while `->>` returns text.** 🔍
4. **JSON arrays use zero-based indexing.** 🔢
5. **JSONB supports powerful containment and existence operators.** 🧠
6. **JSON functions can transform documents into relational rows.** 🔄
7. **GIN indexes can accelerate suitable JSONB queries.** ⚡
8. **Generated columns can expose frequently queried document fields.** 🧱
9. **Valid JSON does not guarantee valid business data.** 🛡️
10. **JSONB complements relational modelling; it does not replace it.** ❤️

Your goal is not to put the entire application inside one JSON document. 😄

Your goal is to understand which information deserves relational structure, which information benefits from flexible documents and how to make both work together efficiently. 🚀
