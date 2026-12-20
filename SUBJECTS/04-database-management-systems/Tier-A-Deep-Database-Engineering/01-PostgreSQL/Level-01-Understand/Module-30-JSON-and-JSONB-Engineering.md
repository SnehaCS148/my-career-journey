# PostgreSQL L1 — Module 30: JSON and JSONB Engineering 🧩

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** 29 — Advanced DML, UPSERT and RETURNING  
> **Next Module:** 31 — Full-Text Search

---

# 🎯 1. Mission Briefing — When Tables Are Not Enough

Imagine you are developing a user profile system. 👨‍💻

A user has:

- Name.
- Email.
- Age.
- Skills.
- Learning preferences.
- Favourite technologies.
- Notification settings.
- Application configuration.

Some information is predictable.

Every user has a name and email.

But other information can vary.

For example:

```json
{
  "name": "Aman",
  "email": "aman@example.com",
  "skills": ["C", "C++", "Python"],
  "preferences": {
    "theme": "dark",
    "notifications": true
  }
}
```

Another user might have:

```json
{
  "name": "Riya",
  "email": "riya@example.com",
  "skills": ["Java", "JavaScript"],
  "preferences": {
    "theme": "light",
    "notifications": false,
    "language": "Hindi"
  }
}
```

Notice something interesting.

Both users have similar information, but their document structures can differ.

How can PostgreSQL store such information?

Meet JSON and JSONB.

They allow PostgreSQL to store structured document-like data inside database columns.

Our mission is to understand how this works without forgetting the relational database principles we have learned. 🧠

---

# 🌉 2. Knowledge Bridge — Relational Data vs Document Data

Before learning JSON, let's revisit relational database structure.

A traditional relational table looks like this:

| user_id | name | email |
|---:|---|---|
| 1 | Aman | aman@example.com |
| 2 | Riya | riya@example.com |
| 3 | Arjun | arjun@example.com |

Every row follows the same column structure.

This is useful because:

- Data is organised.
- Types can be enforced.
- Constraints can validate values.
- Relationships can be created using foreign keys.
- Queries can use indexes and relational operations.

But consider storing different user preferences.

One user has a theme.

Another has a theme and language.

A third has additional notification settings.

We could create many columns, but that may produce a wide and inflexible table.

Alternatively, we could store these flexible attributes in a JSON column.

## 2.1 The Hybrid Database Model

```text
                 USERS TABLE
              +----------------+
              | user_id        |
              | name           |
              | email          |
              | preferences    |
              +----------------+
                      |
               +------+------+
               |             |
               v             v
          RELATIONAL      JSON DOCUMENT
          STRUCTURE       FLEXIBLE DATA
               |             |
               v             v
          Strong schema   Flexible structure
          and constraints  and nested values
```

This is called a hybrid relational-document approach.

It combines structured relational data with flexible document storage.

**Important:** JSON does not replace relational modelling.

It provides another way to represent particular kinds of information.

---

# 🧩 3. What Is JSON?

JSON stands for **JavaScript Object Notation**.

Despite its name, JSON is language-independent.

It is widely used for exchanging structured information between applications.

For example, an API might return:

```json
{
  "user_id": 101,
  "name": "Aman",
  "active": true,
  "skills": ["C", "C++", "Python"],
  "profile": {
    "city": "Lucknow",
    "country": "India"
  }
}
```

JSON represents information using key-value pairs and arrays.

## 3.1 JSON Data Types

JSON supports six fundamental value categories.

| Type | Example | Meaning |
|---|---|---|
| String | `"Aman"` | Text |
| Number | `100` | Numeric value |
| Boolean | `true` | True or false |
| Object | `{"name":"Aman"}` | Collection of key-value pairs |
| Array | `["C","Python"]` | Ordered collection |
| Null | `null` | Explicit absence of a value |

### Visualising JSON Structure

```text
                   JSON DOCUMENT
                         |
             +-----------+-----------+
             |                       |
             v                       v
          OBJECT                  ARRAY
             |                       |
       +-----+------+           +----+----+
       |            |           |    |    |
       v            v           v    v    v
     STRING       NUMBER        C   C++ Python
       |
       v
     "Aman"
```

Objects contain keys and values.

Arrays contain ordered elements.

JSON objects can contain nested objects and arrays.

For example:

```json
{
  "student": {
    "name": "Aman",
    "education": {
      "degree": "B.Tech",
      "branch": "CSE"
    },
    "subjects": [
      "DBMS",
      "OS",
      "DSA"
    ]
  }
}
```

This is a nested JSON document.

---

# ⚖️ 4. JSON vs JSONB — The Most Important Distinction

PostgreSQL provides two JSON data types:

1. JSON
2. JSONB

Both store JSON-compatible data, but their internal behaviour differs.

## 4.1 JSON

JSON stores an exact copy of the input JSON text.

It preserves:

- Whitespace.
- Object key order.
- Duplicate object keys in the stored textual representation.

It must be parsed when PostgreSQL processes the document.

Example:

```sql
SELECT '{"name": "Aman", "age": 20}'::JSON;
```

## 4.2 JSONB

JSONB means JSON Binary.

It stores JSON data in a decomposed binary representation that PostgreSQL can process efficiently.

Unlike JSON, JSONB does not preserve:

- Original whitespace.
- Original object key order.
- Duplicate object keys.

When duplicate keys occur, the last value is retained.

Example:

```sql
SELECT '{"name": "Aman", "age": 20}'::JSONB;
```

## 4.3 Comparison Table

| Feature | JSON | JSONB |
|---|---|---|
| Storage representation | Text | Decomposed binary |
| Preserves whitespace | Yes | No |
| Preserves object key order | Yes | No |
| Preserves duplicate keys | Yes, in textual input | No, last value retained |
| Processing | Requires parsing | Optimised representation |
| Indexing | Limited practical support | Rich indexing support |
| Containment operators | Not directly supported | Supported |
| General application choice | Special cases | Often preferred |

### Visualisation

```text
             INPUT JSON
                 |
          +------+------+
          |             |
          v             v
        JSON          JSONB
          |             |
          v             v
     Preserve text   Parse and decompose
          |             |
          v             v
     Text storage    Binary representation
          |             |
          v             v
     Parse when      Efficient document
     processing      operations and indexing
```

### Which One Should You Use?

For many application workloads, JSONB is the practical default because it supports powerful operators and indexing.

Use JSON when preserving the exact original JSON text representation is important.

However, neither type should automatically replace properly modelled relational columns.

---

# 🧱 5. Creating JSON and JSONB Columns

Let's build a user profile database.

```sql
CREATE TABLE user_profiles (
    user_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    profile JSONB NOT NULL DEFAULT '{}'::JSONB
);
```

Understand the structure:

| Column | Type | Purpose |
|---|---|---|
| user_id | INTEGER | Unique identifier |
| username | TEXT | User's name |
| email | TEXT | User's email |
| profile | JSONB | Flexible profile information |

The profile column stores the document.

## 5.1 Insert JSONB Data

```sql
INSERT INTO user_profiles
    (username, email, profile)
VALUES
(
    'Aman',
    'aman@example.com',
    '{
        "age": 20,
        "skills": ["C", "C++", "Python"],
        "preferences": {
            "theme": "dark",
            "notifications": true
        }
    }'::JSONB
);
```

Another user:

```sql
INSERT INTO user_profiles
    (username, email, profile)
VALUES
(
    'Riya',
    'riya@example.com',
    '{
        "age": 21,
        "skills": ["Java", "JavaScript"],
        "preferences": {
            "theme": "light"
        }
    }'::JSONB
);
```

Inspect:

```sql
SELECT * FROM user_profiles;
```

PostgreSQL validates JSON syntax before accepting the value.

Invalid JSON cannot be stored in a JSON or JSONB column.

---

# 🔍 6. JSON Extraction Operators — Finding Information Inside Documents

Now comes the exciting part.

Suppose the profile contains:

```json
{
  "age": 20,
  "skills": ["C", "C++", "Python"],
  "preferences": {
    "theme": "dark"
  }
}
```

How do we extract the age?

How do we retrieve the theme?

How do we access the second skill?

PostgreSQL provides JSON extraction operators.

There are four important operators to understand.

| Operator | Purpose | Result |
|---|---|---|
| `->` | Extract JSON object field or array element | JSON/JSONB |
| `->>` | Extract field or array element as text | TEXT |
| `#>` | Extract nested JSON path | JSON/JSONB |
| `#>>` | Extract nested path as text | TEXT |

## 6.1 The `->` Operator

Extracts a field while preserving its JSON type.

```sql
SELECT
    profile -> 'age'
FROM user_profiles;
```

Result:

```text
20
```

The result is JSONB, not ordinary SQL INTEGER.

## 6.2 The `->>` Operator

Extracts a value as text.

```sql
SELECT
    profile ->> 'age'
FROM user_profiles;
```

Result:

```text
20
```

Although it looks similar, the result type is TEXT.

To perform numeric comparison, cast it:

```sql
SELECT *
FROM user_profiles
WHERE (profile ->> 'age')::INTEGER >= 20;
```

## 6.3 The `#>` Operator

Extracts a nested path.

```sql
SELECT
    profile #> '{preferences,theme}'
FROM user_profiles;
```

Result:

```json
"dark"
```

The path is supplied as a text array.

## 6.4 The `#>>` Operator

Extracts a nested path as text.

```sql
SELECT
    profile #>> '{preferences,theme}'
FROM user_profiles;
```

Result:

```text
dark
```

### Visualisation — Following a JSON Path

```text
                 PROFILE
                    |
                    v
               preferences
                    |
                    v
                  theme
                    |
                    v
                  "dark"
```

Equivalent extraction:

```sql
profile -> 'preferences' ->> 'theme'
```

Both approaches retrieve the nested theme.

## 6.5 Accessing Array Elements

JSON arrays use zero-based indexing.

Example:

```json
{
  "skills": ["C", "C++", "Python"]
}
```

Retrieve the first skill:

```sql
SELECT profile -> 'skills' -> 0
FROM user_profiles;
```

Result:

```json
"C"
```

Retrieve the third skill as text:

```sql
SELECT profile -> 'skills' ->> 2
FROM user_profiles;
```

Result:

```text
Python
```

**Remember:** JSON array indexing starts from zero, unlike many SQL row-numbering concepts.

---

# 🧠 7. JSONB Containment — Does This Document Contain Something?

Suppose you want to find users whose profile contains:

```json
{
  "preferences": {
    "theme": "dark"
  }
}
```

You could extract each value and compare it.

But PostgreSQL provides a more expressive operator.

Meet `@>`.

## 7.1 Containment Operator

```sql
SELECT *
FROM user_profiles
WHERE profile @> '{
    "preferences": {
        "theme": "dark"
    }
}'::JSONB;
```

This checks whether the left JSONB document contains the specified JSONB structure.

### Visualisation

```text
        STORED DOCUMENT
        +-----------------------+
        | age: 20               |
        | skills: [...]         |
        | preferences:          |
        |    theme: dark        |
        |    notifications: true|
        +-----------------------+
                    |
                    v
           REQUIRED STRUCTURE
        +-----------------------+
        | preferences:          |
        |    theme: dark        |
        +-----------------------+
                    |
                    v
              CONTAINS?
                    |
                    v
                  TRUE
```

## 7.2 The `<@` Operator

The reverse containment operator.

```sql
SELECT
    '{"theme": "dark"}'::JSONB
    <@
    '{"theme": "dark", "language": "English"}'::JSONB;
```

This asks whether the left document is contained within the right document.

## 7.3 The `?` Operator

Checks whether a top-level object key or top-level string array element exists.

```sql
SELECT
    profile ? 'skills'
FROM user_profiles;
```

It checks whether the top-level key `skills` exists.

It does not recursively search all nested objects.

## 7.4 The `?|` Operator

Checks whether any supplied top-level key or array string exists.

```sql
SELECT
    profile ?| ARRAY['skills', 'projects', 'certifications']
FROM user_profiles;
```

## 7.5 The `?&` Operator

Checks whether all supplied top-level keys or array strings exist.

```sql
SELECT
    profile ?& ARRAY['skills', 'preferences']
FROM user_profiles;
```

### Operator Summary

| Operator | Meaning |
|---|---|
| `@>` | Left JSONB contains right JSONB |
| `<@` | Left JSONB is contained by right JSONB |
| `?` | Top-level key/string exists |
| `?|` | Any supplied top-level key/string exists |
| `?&` | All supplied top-level keys/strings exist |

---

# 🛠️ 8. Modifying JSONB Documents

Suppose Aman changes the application theme from dark to light.

Do we need to replace the entire JSON document?

No.

PostgreSQL provides JSONB modification functions and operators.

## 8.1 jsonb_set()

This function modifies or adds a value at a specified path.

Syntax:

```sql
jsonb_set(
    target,
    path,
    new_value,
    create_if_missing
)
```

Example:

```sql
UPDATE user_profiles
SET profile = jsonb_set(
    profile,
    '{preferences,theme}',
    '"light"'::JSONB,
    true
)
WHERE username = 'Aman';
```

The theme is changed to light.

### Important Detail

The new value must itself be valid JSONB.

For a JSON string, use:

```sql
'"light"'::JSONB
```

For a JSON number:

```sql
'25'::JSONB
```

For a JSON Boolean:

```sql
'true'::JSONB
```

## 8.2 Adding a New Key

```sql
UPDATE user_profiles
SET profile = jsonb_set(
    profile,
    '{preferences,language}',
    '"English"'::JSONB,
    true
)
WHERE username = 'Aman';
```

This creates the missing final path element when the parent path exists.

The `create_if_missing` flag does not automatically create every missing intermediate object.

## 8.3 The `||` Operator

JSONB supports concatenation.

Example:

```sql
SELECT
    '{"name": "Aman"}'::JSONB
    ||
    '{"age": 20}'::JSONB;
```

Result:

```json
{
  "name": "Aman",
  "age": 20
}
```

When object keys overlap, the right-hand value takes precedence.

For example:

```sql
SELECT
    '{"theme": "dark"}'::JSONB
    ||
    '{"theme": "light"}'::JSONB;
```

Result:

```json
{"theme": "light"}
```

**Important:** JSONB concatenation is not a general-purpose deep merge operation.

## 8.4 Removing a Key

The `-` operator removes a top-level object key or array element.

```sql
SELECT
    '{"name":"Aman","age":20}'::JSONB
    - 'age';
```

Result:

```json
{"name": "Aman"}
```

Remove a nested path:

```sql
SELECT
    '{
        "preferences": {
            "theme": "dark",
            "language": "English"
        }
    }'::JSONB
    #- '{preferences,language}';
```

This removes the nested language field.

---

# 🧰 9. JSONB Functions — Working With Documents

PostgreSQL provides several useful JSON functions.

## 9.1 jsonb_typeof()

Identifies the JSONB value type.

```sql
SELECT jsonb_typeof(
    '{"name": "Aman"}'::JSONB
);
```

Result:

```text
object
```

Other possible results include:

- object
- array
- string
- number
- boolean
- null

## 9.2 jsonb_object_keys()

Returns the keys of a top-level JSON object.

```sql
SELECT jsonb_object_keys(
    '{"name":"Aman","age":20,"city":"Lucknow"}'::JSONB
);
```

Possible output:

```text
name
age
city
```

## 9.3 jsonb_array_length()

Returns the number of elements in a JSON array.

```sql
SELECT jsonb_array_length(
    '["C","C++","Python"]'::JSONB
);
```

Result:

```text
3
```

## 9.4 jsonb_pretty()

Formats JSONB for readability.

```sql
SELECT jsonb_pretty(
    '{"name":"Aman","skills":["C","Python"]}'::JSONB
);
```

This is particularly helpful when inspecting complex documents.

## 9.5 jsonb_strip_nulls()

Removes object fields with JSON null values.

```sql
SELECT jsonb_strip_nulls(
    '{"name":"Aman","city":null}'::JSONB
);
```

Result:

```json
{"name": "Aman"}
```

It removes JSON null object fields recursively by default.

It does not remove null array elements.

---

# 🔄 10. Expanding JSON into Rows

Sometimes JSON is stored as one document, but we need individual records.

Consider:

```json
{
  "skills": ["C", "C++", "Python"]
}
```

We want:

| skill |
|---|
| C |
| C++ |
| Python |

PostgreSQL provides set-returning JSON functions.

## 10.1 jsonb_array_elements()

```sql
SELECT jsonb_array_elements(
    '["C","C++","Python"]'::JSONB
);
```

Each array element becomes a separate row.

## 10.2 jsonb_array_elements_text()

Returns array elements as text.

```sql
SELECT jsonb_array_elements_text(
    '["C","C++","Python"]'::JSONB
);
```

This is convenient when the values are being used as ordinary SQL text.

## 10.3 jsonb_each()

Expands a top-level JSON object into key-value rows.

```sql
SELECT *
FROM jsonb_each(
    '{"name":"Aman","city":"Lucknow"}'::JSONB
);
```

Output:

| key | value |
|---|---|
| name | `"Aman"` |
| city | `"Lucknow"` |

## 10.4 jsonb_each_text()

Similar to jsonb_each(), but returns values as text.

```sql
SELECT *
FROM jsonb_each_text(
    '{"name":"Aman","city":"Lucknow"}'::JSONB
);
```

## 10.5 jsonb_to_record()

Converts a JSON object into a typed SQL record.

```sql
SELECT *
FROM jsonb_to_record(
    '{"name":"Aman","age":20}'::JSONB
) AS user_data(
    name TEXT,
    age INTEGER
);
```

Output:

| name | age |
|---|---:|
| Aman | 20 |

This is useful when structured JSON data must be converted into relational columns.

## 10.6 jsonb_to_recordset()

Converts an array of JSON objects into multiple SQL rows.

```sql
SELECT *
FROM jsonb_to_recordset(
    '[
        {"name":"Aman","age":20},
        {"name":"Riya","age":21}
    ]'::JSONB
) AS users(
    name TEXT,
    age INTEGER
);
```

Output:

| name | age |
|---|---:|
| Aman | 20 |
| Riya | 21 |

The declared SQL types determine how values are converted.

Invalid or incompatible values can cause errors.

---

# 📦 11. Building JSON From Relational Data

So far, we have converted JSON into SQL values.

But applications often need the reverse.

They have relational tables and want to return JSON to an API.

PostgreSQL supports JSON construction functions.

## 11.1 json_build_object()

```sql
SELECT json_build_object(
    'name', 'Aman',
    'age', 20,
    'city', 'Lucknow'
);
```

This creates a JSON object.

## 11.2 jsonb_build_object()

```sql
SELECT jsonb_build_object(
    'name', 'Aman',
    'age', 20,
    'active', true
);
```

This creates a JSONB object.

## 11.3 json_build_array()

```sql
SELECT json_build_array(
    'C',
    'C++',
    'Python'
);
```

## 11.4 jsonb_agg()

Aggregates values into a JSONB array.

Example:

```sql
SELECT jsonb_agg(product_name)
FROM products;
```

This creates a JSONB array containing product names.

## 11.5 jsonb_object_agg()

Creates a JSONB object from key-value pairs.

```sql
SELECT jsonb_object_agg(
    product_id,
    product_name
)
FROM products;
```

This is useful when building dictionary-like API responses.

### Engineering Application

A backend may need to return:

```json
{
  "user": {
    "id": 101,
    "name": "Aman"
  },
  "skills": [
    "C",
    "C++",
    "Python"
  ]
}
```

PostgreSQL can construct such responses from relational data.

However, ensure that aggregation ordering is explicit when the JSON array order matters.

---

# 🔎 12. JSON vs SQL NULL vs JSON null

This is a very important topic.

There are different meanings of missing information.

Consider these three situations:

### Situation A — SQL NULL

The database column itself has no SQL value.

```sql
SELECT NULL::JSONB;
```

### Situation B — JSON null

The JSON document explicitly contains null.

```sql
SELECT '{"age": null}'::JSONB;
```

### Situation C — Missing JSON key

The document does not contain an age key.

```sql
SELECT '{"name": "Aman"}'::JSONB;
```

These situations are not equivalent.

## 12.1 Checking SQL NULL

```sql
SELECT *
FROM user_profiles
WHERE profile IS NULL;
```

## 12.2 Checking Whether a Key Exists

```sql
SELECT *
FROM user_profiles
WHERE profile ? 'age';
```

## 12.3 Checking Whether a Key Has JSON null

```sql
SELECT *
FROM user_profiles
WHERE profile -> 'age' = 'null'::JSONB;
```

### Visualisation

```text
               USER PROFILE
                    |
          +---------+---------+
          |         |         |
          v         v         v
       SQL NULL  JSON null  KEY MISSING
          |         |         |
          v         v         v
       No SQL    Explicit   No such
       value     null value key
```

Why does this matter?

Because an application may interpret:

- SQL NULL as an unavailable profile.
- JSON null as an explicitly unknown age.
- Missing key as age not being provided.

Your data model should define these meanings.

---

# 🏎️ 13. JSONB Indexing — Making Document Queries Faster

Suppose your application has ten million user profiles.

You frequently execute:

```sql
SELECT *
FROM user_profiles
WHERE profile @> '{"preferences":{"theme":"dark"}}'::JSONB;
```

Without an appropriate index, PostgreSQL may need to examine many rows.

A JSONB index can improve this workload.

## 13.1 GIN Index

GIN stands for Generalized Inverted Index.

It is particularly useful for indexing components of composite values, including JSONB.

Create a GIN index:

```sql
CREATE INDEX idx_user_profiles_profile_gin
ON user_profiles
USING GIN (profile);
```

This can support important JSONB operators, including containment and key-existence operations, depending on the operator class.

## 13.2 jsonb_ops

The default JSONB GIN operator class is jsonb_ops.

```sql
CREATE INDEX idx_profile_ops
ON user_profiles
USING GIN (profile jsonb_ops);
```

It supports:

- `@>`
- `?`
- `?|`
- `?&`

## 13.3 jsonb_path_ops

Another operator class is jsonb_path_ops.

```sql
CREATE INDEX idx_profile_path
ON user_profiles
USING GIN (profile jsonb_path_ops);
```

It supports containment and JSONPath matching operators such as `@?` and `@@`.

It does not support the key-existence operators `?`, `?|` and `?&`.

Its index representation can be more compact for suitable containment workloads.

### Comparison

| Feature | jsonb_ops | jsonb_path_ops |
|---|---|---|
| Containment `@>` | Yes | Yes |
| Key existence `?` | Yes | No |
| Any-key `?|` | Yes | No |
| All-keys `?&` | Yes | No |
| JSONPath operators | Supported | Supported |
| Typical index size | Often larger | Often smaller |

Do not choose an operator class based only on its name.

Choose according to actual query patterns.

## 13.4 Expression Index

Suppose the application frequently searches by theme.

Instead of indexing the entire document, create an expression index.

```sql
CREATE INDEX idx_user_theme
ON user_profiles (
    (profile ->> 'theme')
);
```

However, our theme is nested inside preferences.

The correct expression is:

```sql
CREATE INDEX idx_user_theme_nested
ON user_profiles (
    (profile #>> '{preferences,theme}')
);
```

Now a matching query can use this expression index:

```sql
SELECT *
FROM user_profiles
WHERE profile #>> '{preferences,theme}' = 'dark';
```

**Important:** The indexed expression must match the query expression sufficiently for the planner to use it.

Use EXPLAIN to verify the actual plan.

---

# 🧭 14. JSONPath — Querying Complex JSON Structures

JSONPath provides a language for navigating and filtering JSON documents.

PostgreSQL supports JSONPath through operators and functions.

Imagine:

```json
{
  "skills": [
    {
      "name": "Python",
      "level": "Advanced"
    },
    {
      "name": "C++",
      "level": "Intermediate"
    }
  ]
}
```

We want to search inside nested arrays and objects.

JSONPath helps express such searches.

## 14.1 The `@?` Operator

Checks whether a JSONPath expression returns any item.

```sql
SELECT
    '{
        "skills": [
            {"name":"Python","level":"Advanced"},
            {"name":"C++","level":"Intermediate"}
        ]
    }'::JSONB
    @?
    '$.skills[*] ? (@.level == "Advanced")';
```

This returns TRUE because at least one skill has Advanced level.

## 14.2 The `@@` Operator

Evaluates a JSONPath predicate.

```sql
SELECT
    '{
        "age": 20
    }'::JSONB
    @@
    '$.age >= 18';
```

This returns TRUE.

## 14.3 JSONPath Variables

PostgreSQL provides JSONPath functions that accept variables.

Example:

```sql
SELECT jsonb_path_exists(
    '{"age":20}'::JSONB,
    '$.age >= $minimum',
    '{"minimum":18}'::JSONB
);
```

This checks whether the age is at least the supplied minimum.

### Important

JSONPath is useful for complex document queries, but simple field extraction should not be made unnecessarily complicated.

Use the simplest operator or function that expresses the requirement clearly.

---

# 🏗️ 15. Relational Data or JSONB? Making the Right Design Decision

This is where database engineering becomes more than syntax.

Suppose you are building a student management system.

Should you store everything inside one JSON document?

For example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "department": "CSE",
  "courses": ["DBMS", "OS", "DSA"],
  "marks": {
    "DBMS": 90,
    "OS": 85
  }
}
```

It may look convenient.

But think about:

- Foreign keys.
- Unique constraints.
- Relationships.
- Reporting.
- Searching.
- Data validation.
- Concurrent updates.

If courses have their own records, instructors and enrolments, placing everything into JSON may make relational integrity more difficult.

## 15.1 Prefer Relational Columns When

- The field is central to the application.
- The value is frequently filtered or joined.
- Strong type constraints are required.
- Foreign-key relationships are important.
- Data must be independently updated.
- Reporting relies heavily on the field.

## 15.2 Consider JSONB When

- Attributes vary between records.
- Data is naturally document-shaped.
- The structure is flexible.
- The application receives JSON from APIs.
- The information is not central to relational joins.
- A hybrid schema is appropriate.

## 15.3 A Better Hybrid Design

```text
              STUDENT SYSTEM
                    |
          +---------+---------+
          |                   |
          v                   v
    RELATIONAL DATA       JSONB DATA
          |                   |
          v                   v
     student_id           preferences
     name                 profile metadata
     email                flexible settings
     department           optional attributes
     enrolments
```

Example:

```sql
CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER NOT NULL,
    preferences JSONB NOT NULL DEFAULT '{}'::JSONB
);
```

This is often a more sensible design than storing the entire student system in one giant JSON document.

---

# 🏢 16. Real Industry Applications

| Industry | JSONB use case |
|---|---|
| E-commerce | Product attributes and flexible specifications |
| SaaS | User preferences and configuration |
| Banking | External service payloads and metadata |
| Healthcare | Flexible clinical metadata, subject to strict governance |
| Education | Flexible learning profiles |
| Analytics | Semi-structured event payloads |
| IoT | Device metadata and event attributes |
| DevOps | Configuration and service metadata |
| AI applications | Model configuration and structured output |
| Social platforms | Optional profile attributes |

## Example — Application Configuration

```json
{
  "theme": "dark",
  "language": "English",
  "notifications": {
    "email": true,
    "push": false
  }
}
```

## Example — AI Model Configuration

```json
{
  "model": "custom-transformer",
  "parameters": {
    "temperature": 0.7,
    "max_tokens": 2048
  },
  "features": [
    "streaming",
    "memory",
    "tool_execution"
  ]
}
```

Such configurations can be stored in JSONB, with relational columns used for identity, ownership, permissions and other important relationships.

---

# ⚠️ 17. Common Mistakes and Engineering Warnings

| Mistake | Why it matters | Better approach |
|---|---|---|
| Confusing JSON with JSONB | Their storage semantics differ | Understand both |
| Using `->>` for numeric comparison without casting | It returns TEXT | Cast to NUMERIC or INTEGER |
| Assuming JSON null equals SQL NULL | They are different values | Check each explicitly |
| Assuming JSONB preserves key order | It does not | Do not depend on object order |
| Assuming JSONB concatenation is a deep merge | It is not | Use explicit transformation logic |
| Indexing every JSONB column | Indexes have write and storage costs | Index real query patterns |
| Putting all relational data into JSON | Weakens relational modelling | Use a hybrid schema |
| Forgetting array indexes start at zero | Wrong element is retrieved | Use correct index |
| Assuming `?` searches recursively | It checks top-level keys/elements | Navigate to the required path |
| Ignoring data validation | Flexible documents can contain inconsistent shapes | Validate application and database rules |
| Assuming GIN always improves a query | Planner may prefer another plan | Benchmark and inspect EXPLAIN |

---

# 🔬 18. Performance Laboratory

Create a test table:

```sql
CREATE TABLE user_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_data JSONB NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Insert sample data:

```sql
INSERT INTO user_events
    (user_id, event_data)
VALUES
(
    101,
    '{
        "event": "login",
        "device": "desktop",
        "location": "India"
    }'
),
(
    102,
    '{
        "event": "purchase",
        "device": "mobile",
        "amount": 2500
    }'
),
(
    103,
    '{
        "event": "login",
        "device": "mobile",
        "location": "India"
    }'
);
```

## Lab A — Extract Event Type

```sql
SELECT
    event_id,
    event_data ->> 'event' AS event_type
FROM user_events;
```

## Lab B — Filter Login Events

```sql
SELECT *
FROM user_events
WHERE event_data @> '{"event":"login"}'::JSONB;
```

## Lab C — Create GIN Index

```sql
CREATE INDEX idx_user_events_data
ON user_events
USING GIN (event_data);
```

## Lab D — Inspect the Query Plan

```sql
EXPLAIN
SELECT *
FROM user_events
WHERE event_data @> '{"event":"login"}'::JSONB;
```

## Lab E — Compare Query Plans

Compare the query plan before and after index creation.

Remember:

- A small table may still use a sequential scan.
- An index does not guarantee an index scan.
- EXPLAIN estimates a plan.
- EXPLAIN ANALYZE executes the query.

Do not judge an index using one tiny dataset.

Use realistic row counts and representative queries when benchmarking.

---

# 🧪 19. Complete Practical Project — DHritii User Profile Store

Let's design a small profile subsystem inspired by a modern application.

## Requirements

The system must store:

- User identity.
- Email.
- Profile preferences.
- Learning interests.
- Application configuration.
- Notification settings.

## Step 1 — Create the Table

```sql
CREATE TABLE dhritii_profiles (
    profile_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,

    preferences JSONB NOT NULL DEFAULT '{}'::JSONB,
    learning_profile JSONB NOT NULL DEFAULT '{}'::JSONB,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

## Step 2 — Insert a Profile

```sql
INSERT INTO dhritii_profiles (
    username,
    email,
    preferences,
    learning_profile
)
VALUES (
    'Aman',
    'aman@example.com',

    '{
        "theme": "dark",
        "language": "English",
        "notifications": true
    }'::JSONB,

    '{
        "interests": ["CSE", "Linux", "Android"],
        "goals": ["GSoC", "Systems Engineering"]
    }'::JSONB
)
RETURNING *;
```

## Step 3 — Retrieve the Theme

```sql
SELECT
    username,
    preferences ->> 'theme' AS theme
FROM dhritii_profiles;
```

## Step 4 — Find Linux Learners

```sql
SELECT *
FROM dhritii_profiles
WHERE learning_profile
    @> '{"interests":["Linux"]}'::JSONB;
```

## Step 5 — Change Theme

```sql
UPDATE dhritii_profiles
SET preferences = jsonb_set(
    preferences,
    '{theme}',
    '"light"'::JSONB
)
WHERE username = 'Aman'
RETURNING *;
```

## Step 6 — Add a Learning Interest

```sql
UPDATE dhritii_profiles
SET learning_profile = jsonb_set(
    learning_profile,
    '{interests}',
    learning_profile -> 'interests'
        || '["Distributed Systems"]'::JSONB
)
WHERE username = 'Aman'
RETURNING learning_profile;
```

This appends another element to the JSON array.

## Step 7 — Build a GIN Index

```sql
CREATE INDEX idx_dhritii_learning_profile
ON dhritii_profiles
USING GIN (learning_profile);
```

## Step 8 — Build an API-Friendly JSON Response

```sql
SELECT jsonb_build_object(
    'username', username,
    'preferences', preferences,
    'learning_profile', learning_profile
)
FROM dhritii_profiles
WHERE username = 'Aman';
```

This returns a JSONB object suitable for further application processing.

---

# 🎓 20. AKTU Examination Preparation

## Important Definitions

**1. JSON**

JSON is a language-independent text-based format for representing structured data using objects, arrays and primitive values.

**2. JSONB**

JSONB is PostgreSQL's decomposed binary representation of JSON data that supports efficient processing and indexing.

**3. JSON Object**

A collection of key-value pairs.

**4. JSON Array**

An ordered collection of JSON values.

**5. JSON Extraction Operator**

An operator used to retrieve values or paths from JSON/JSONB data.

**6. GIN Index**

Generalized Inverted Index, an index type suitable for indexing composite values such as JSONB documents.

**7. JSONB Containment**

A comparison that checks whether one JSONB value contains another JSONB structure.

**8. JSONPath**

A language for navigating and querying JSON document structures.

## Important Questions

1. Define JSON and explain its data types.
2. Explain JSON objects and arrays.
3. Differentiate JSON and JSONB.
4. Explain JSON extraction operators.
5. Explain `->` and `->>`.
6. Explain `#>` and `#>>`.
7. Explain JSONB containment operators.
8. Explain JSONB modification using jsonb_set().
9. Explain jsonb_array_elements().
10. Explain jsonb_to_record() and jsonb_to_recordset().
11. Explain JSON construction functions.
12. Differentiate SQL NULL and JSON null.
13. Explain JSONB indexing using GIN.
14. Differentiate jsonb_ops and jsonb_path_ops.
15. Explain JSONPath.
16. Differentiate relational and document-oriented data modelling.
17. Explain hybrid relational-JSONB architecture.

---

# 🧠 21. GATE-Style Conceptual Questions

### Question 1

Which PostgreSQL type preserves the original textual JSON representation?

**Answer:** JSON.

### Question 2

Which JSON extraction operator returns TEXT?

**Answer:** `->>`.

### Question 3

Which operator checks whether one JSONB document contains another?

**Answer:** `@>`.

### Question 4

What is the first index of a JSON array?

**Answer:** Zero.

### Question 5

Does JSONB preserve the original object key order?

**Answer:** No.

### Question 6

Which index type is commonly used for JSONB containment queries?

**Answer:** GIN.

### Question 7

What does jsonb_array_elements() do?

**Answer:** Expands a JSONB array into multiple rows.

### Question 8

What does jsonb_set() do?

**Answer:** Replaces or adds a value at a specified JSONB path, subject to its path and creation rules.

### Question 9

Is SQL NULL identical to JSON null?

**Answer:** No.

### Question 10

Does JSONB automatically enforce foreign-key relationships between embedded values?

**Answer:** No. Relational integrity must be modelled and enforced separately.

---

# 🏆 22. Independent Engineering Challenges

### Challenge A — Profile Manager

Create a profile table with relational identity fields and JSONB preferences.

### Challenge B — Skills Explorer

Store skill arrays and retrieve users who have a particular skill.

### Challenge C — Configuration Manager

Create, retrieve and update nested configuration values.

### Challenge D — JSON API Transformer

Convert relational rows into nested JSON objects.

### Challenge E — Event Analytics

Store event payloads and query events by type, device and location.

### Challenge F — JSON Indexing

Compare GIN indexes using jsonb_ops and jsonb_path_ops.

### Challenge G — Relational vs JSONB Design

Design a student management system and justify which fields belong in relational columns and which belong in JSONB.

### Challenge H — JSON Validation

Investigate what happens when different users submit documents with missing keys, unexpected types and nested null values.

### Challenge I — JSONPath Explorer

Build queries that locate nested values in arrays of objects.

### Challenge J — Application Integration

Design a profile API response using jsonb_build_object() and relational data.

---

# 🏁 23. Mastery Checklist

| Competency | Evidence |
|---|---|
| JSON fundamentals | Explain JSON structure |
| JSON data types | Identify all JSON value categories |
| JSON vs JSONB | Explain storage differences |
| JSONB storage | Create and populate JSONB columns |
| Extraction operators | Retrieve nested values |
| Containment | Search using JSONB structures |
| Modification | Change JSONB documents |
| JSON functions | Expand and construct documents |
| NULL semantics | Distinguish SQL NULL and JSON null |
| GIN indexing | Create suitable JSONB indexes |
| Operator classes | Compare jsonb_ops and jsonb_path_ops |
| JSONPath | Query complex nested structures |
| Data modelling | Design hybrid relational-document schemas |
| Performance | Inspect query plans and benchmark |

**Mastery standard:** You should be able to design a relational table containing JSONB data, insert documents, extract and modify nested values, write containment queries, select an appropriate index and justify when JSONB should or should not be used.

---

# 🔗 24. Knowledge Bridge — Next Module

We can now store and manipulate structured document data inside PostgreSQL.

But imagine searching a university knowledge platform.

A user enters:

```text
database transaction concurrency control
```

A simple equality comparison will not find every relevant document.

We need a search engine that understands words, tokenisation, stemming, ranking and document relevance.

PostgreSQL provides a built-in capability for this.

## Next Module 31 — PostgreSQL Full-Text Search

Topics:

1. What is full-text search?
2. LIKE vs full-text search.
3. Lexemes and tokenisation.
4. Text search configurations.
5. Stemming and dictionaries.
6. tsvector.
7. tsquery.
8. @@ matching operator.
9. Search ranking.
10. ts_rank and ts_rank_cd.
11. Highlighting with ts_headline.
12. GIN indexing for full-text search.
13. Weighted document search.
14. Multilingual search considerations.
15. Real application search engine project.

---

# ❤️ Final Engineering Thought

JSONB gives PostgreSQL flexibility, but flexibility is not a substitute for thoughtful database design.

A good engineer asks:

- Is this information truly flexible?
- Does it need relational constraints?
- Will it be searched frequently?
- Should it have its own table?
- What happens when the document structure changes?
- How will the application validate it?
- Which index actually supports the workload?

**Remember:** A powerful database is not one that stores everything in every possible format. It is one where each kind of information is stored in the structure that best preserves correctness, usability and performance. 🚀
