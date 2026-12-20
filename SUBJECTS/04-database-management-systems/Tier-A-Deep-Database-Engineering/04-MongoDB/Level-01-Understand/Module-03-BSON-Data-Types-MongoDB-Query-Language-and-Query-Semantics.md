# 🍃 MONGODB L1 — UNDERSTAND

# MODULE 03 — BSON, DATA TYPES, MONGODB QUERY LANGUAGE AND QUERY SEMANTICS 🔍

**Technology:** MongoDB 🍃  
**Tier:** A — Deep Engineering 🏆  
**Level:** L1 — Understand 🧠  
**Module:** 03 of 05 🎯  
**Prerequisites:** Module 01 — MongoDB Foundations and Module 02 — Document Data Modelling 📚

---

# 1. Welcome to the World of BSON and Queries! 🧠

Imagine tum ek school management application bana rahe ho. 🏫

Database mein thousands of student documents stored hain. 📚

Ek document kuch aisa hai:

```json
{
  "_id": 101,
  "name": "Aman",
  "age": 20,
  "branch": "CSE",
  "active": true,
  "skills": ["C", "Python", "Java"]
}
```

Ab application ko kuch questions poochhne hain. 🤔

- Aman naam ka student kaun hai?
- Age 20 se greater students kaun hain?
- Kaunse students Python jaante hain?
- Kaunse students active hain?
- Kaunse documents mein email field missing hai?
- Kaunse students ke paas address information nahi hai?

Database se ye questions poochhne ke liye hum **MongoDB Query Language (MQL)** use karte hain. 🔍

Lekin query likhne se pehle humein samajhna hoga ki MongoDB values ko internally kis form mein represent karta hai. 🧬

Yahi BSON ka role hai.

## Our Learning Journey

```text
           DOCUMENT
               |
               v
             BSON
               |
               v
          DATA TYPES
               |
               v
        QUERY LANGUAGE
               |
               v
        QUERY OPERATORS
               |
               v
        QUERY SEMANTICS
               |
               v
       CORRECT DATA ACCESS
```

---

# 2. What Is JSON? 📦

JSON stands for **JavaScript Object Notation**.

It is a text-based format used to represent structured information.

JSON is widely used in:

- Web APIs.
- Frontend-backend communication.
- Configuration files.
- Application data exchange.
- Distributed systems.

### Example

```json
{
  "name": "Aman",
  "age": 20,
  "active": true
}
```

Let's understand its components.

| Component | Meaning |
|---|---|
| `{}` | Object |
| `"name"` | Property name |
| `"Aman"` | String value |
| `"age"` | Property name |
| `20` | Number |
| `true` | Boolean |

## 2.1 JSON Data Types

Standard JSON supports six value categories:

1. String.
2. Number.
3. Boolean.
4. Object.
5. Array.
6. Null.

Example:

```json
{
  "name": "Aman",
  "age": 20,
  "cgpa": 8.5,
  "active": true,
  "skills": ["Python", "C++"],
  "address": {
    "city": "Varanasi"
  },
  "middleName": null
}
```

Notice something important.

JSON has a general `Number` type.

It does not directly distinguish between BSON Int32, Int64, Double and Decimal128 types.

This limitation helps us understand why BSON exists. 🧠

---

# 3. What Is BSON? 🧬

BSON stands for **Binary JSON**.

It is a binary-encoded serialisation format used by MongoDB to represent documents.

Simple explanation:

JSON is designed to be readable by humans.

BSON is designed to represent structured values in a binary format that software can process.

### JSON vs BSON

```text
                 SAME INFORMATION
                        |
              +---------+---------+
              |                   |
              v                   v
            JSON                BSON
              |                   |
              v                   v
         TEXT FORMAT         BINARY FORMAT
              |                   |
              v                   v
        HUMAN READABLE       MACHINE FRIENDLY
```

## 3.1 Example

Logical document:

```json
{
  "name": "Aman",
  "age": 20,
  "active": true
}
```

When this document is sent to MongoDB through a driver, the driver uses BSON encoding for the database communication.

MongoDB works with BSON documents rather than treating ordinary JSON text as its native storage representation.

## 3.2 Why Does BSON Exist? 🤔

Imagine an application needs to store:

- A 64-bit integer.
- A precise decimal number.
- A date.
- Binary information.
- A unique ObjectId.
- Nested documents.
- Arrays.

JSON alone does not provide dedicated native representations for all these BSON types.

BSON provides a richer type system.

### Important BSON Capabilities

| Capability | Explanation |
|---|---|
| Rich data types | Supports types beyond standard JSON |
| Binary encoding | Uses a defined binary document representation |
| Length information | Document and string lengths are encoded |
| Nested structures | Supports embedded documents |
| Arrays | Supports ordered array values |
| Type information | Each element has a BSON type |

BSON is not automatically smaller or faster than JSON for every workload.

Its suitability depends on representation, application behaviour and workload.

---

# 4. Understanding BSON Document Structure 🔬

A BSON document is a sequence of encoded elements.

Conceptually, each element contains:

```text
+-------------------------------+
| BSON TYPE                     |
+-------------------------------+
| FIELD NAME                    |
+-------------------------------+
| ENCODED VALUE                 |
+-------------------------------+
```

A BSON document also includes length information and a terminating null byte.

Let's understand this conceptually.

```text
BSON DOCUMENT
|
+-- Document Length
|
+-- Element 1
|     |
|     +-- Type
|     +-- Field Name
|     +-- Value
|
+-- Element 2
|     |
|     +-- Type
|     +-- Field Name
|     +-- Value
|
+-- Element 3
|     |
|     +-- Type
|     +-- Field Name
|     +-- Value
|
+-- Terminator
```

This is a conceptual visualisation rather than a byte-for-byte layout.

## 4.1 BSON Is Not Just JSON Converted Into Binary

This is an important distinction.

Consider:

```json
{
  "age": 20
}
```

A JSON parser generally interprets `20` as a JSON number.

But a BSON document can represent a numeric value using specific types such as:

- Int32.
- Int64.
- Double.
- Decimal128.

Therefore, BSON preserves more explicit type information.

---

# 5. BSON Data Types — Complete Foundation 🧬

Now let's explore the important BSON types.

Think of data types as different containers.

A water bottle stores liquid.

A box stores objects.

A database type determines what kind of value a field represents.

Using the correct type matters because operations behave differently depending on the type.

---

## 5.1 String — Text Values 📝

String stores textual information.

Example:

```json
{
  "name": "Aman",
  "branch": "CSE",
  "city": "Varanasi"
}
```

Common uses:

- Names.
- Addresses.
- Titles.
- Descriptions.
- Categories.

MongoDB represents strings using the BSON String type.

### Important Point

String values should be enclosed in quotation marks in JSON-style representations.

```javascript
{
  age: "20"
}
```

Here, `"20"` is a string, not a numeric value.

That distinction matters during queries and comparisons.

---

## 5.2 Boolean — True or False 🔘

Boolean represents two logical states:

- `true`
- `false`

Example:

```json
{
  "active": true,
  "verified": false
}
```

Use cases:

- Account status.
- Verification status.
- Feature enabled.
- Course completion.
- Permission flags.

A Boolean is not the same as the strings `"true"` and `"false"`.

---

## 5.3 Int32 — 32-Bit Integer 🔢

Int32 represents a signed 32-bit integer.

Its range is:

\[
-2^{31} \text{ to } 2^{31}-1
\]

That means:

\[
-2,147,483,648 \text{ to } 2,147,483,647
\]

Example:

```javascript
{
  age: NumberInt(20)
}
```

`NumberInt()` is commonly used in MongoDB Shell to explicitly construct an Int32 value.

Suitable examples include:

- Age.
- Small counters.
- Quantity.
- Number of attempts.

Choose a numeric type according to the expected range and application requirements.

---

## 5.4 Int64 — 64-Bit Integer 🔢

Int64 represents a signed 64-bit integer.

Its range is:

\[
-2^{63} \text{ to } 2^{63}-1
\]

Example:

```javascript
{
  population: NumberLong("5000000000")
}
```

Useful for:

- Large counters.
- Large identifiers.
- Large numeric quantities.
- Values exceeding the Int32 range.

Be careful when handling Int64 in JavaScript applications because JavaScript's ordinary `Number` type cannot exactly represent every integer beyond \(2^{53}-1\).

Use appropriate driver-supported representations such as `Long` or `BigInt` conversion strategies.

---

## 5.5 Double — Floating-Point Numbers 📐

Double represents an IEEE 754 64-bit floating-point value.

Example:

```javascript
{
  temperature: 36.5
}
```

Useful for:

- Scientific measurements.
- Approximate numerical calculations.
- Sensor readings.
- Coordinates.

### Important Warning ⚠️

Floating-point values may introduce representation and rounding errors.

For financial values requiring decimal precision, Decimal128 is often more appropriate than Double.

---

## 5.6 Decimal128 — Decimal Precision 💰

Decimal128 represents decimal floating-point numbers.

Example:

```javascript
{
  price: NumberDecimal("1499.99")
}
```

Useful for:

- Monetary values.
- Decimal calculations.
- Financial measurements.
- Precision-sensitive business data.

Why is it useful?

Because decimal values such as `0.1` may not have an exact binary floating-point representation.

Decimal128 is designed to support decimal arithmetic.

However, correct financial systems still need appropriate rounding, currency and business-rule policies.

---

## 5.7 ObjectId — MongoDB Document Identifier 🆔

ObjectId is a BSON type commonly used for MongoDB document identifiers.

Example:

```javascript
{
  _id: ObjectId("507f1f77bcf86cd799439011")
}
```

An ObjectId is 12 bytes long.

Its traditional structure includes:

| Component | Size |
|---|---:|
| Timestamp component | 4 bytes |
| Random value | 5 bytes |
| Counter | 3 bytes |
| Total | 12 bytes |

### Visualisation

```text
              OBJECTID
           TOTAL: 12 BYTES
                  |
       +----------+----------+
       |          |          |
       v          v          v
    4 BYTES    5 BYTES    3 BYTES
    TIME       RANDOM     COUNTER
```

The timestamp component gives ObjectIds an approximate creation-time ordering.

But ObjectId is not a perfect global clock or guaranteed unique chronological sequence across all machines.

### Why Is ObjectId Useful?

- Provides a compact identifier.
- Commonly generated by drivers.
- Can be used as a document `_id`.
- Contains a timestamp component.

---

## 5.8 Date — Date and Time Values 📅

BSON Date represents a date/time value.

Example:

```javascript
{
  createdAt: ISODate("2026-12-20T10:30:00Z")
}
```

BSON Date stores a signed 64-bit integer representing milliseconds since the Unix epoch.

The value represents a UTC-based instant.

Applications still need correct time-zone handling when displaying dates to users.

### Common Use Cases

- Registration time.
- Order creation time.
- Last login.
- Event time.
- Course completion time.

---

## 5.9 Timestamp — Internal Timestamp Type ⏱️

BSON Timestamp is a distinct BSON type.

Example:

```javascript
{
  eventTimestamp: Timestamp(100, 1)
}
```

It is commonly used in MongoDB internal contexts, including replication-related structures.

Do not confuse BSON Timestamp with BSON Date.

| BSON Date | BSON Timestamp |
|---|---|
| Represents a date/time instant | Represents an internal timestamp value |
| Uses milliseconds since Unix epoch | Contains seconds and an ordinal component |
| Common application date field | Commonly used in internal database mechanisms |

For ordinary application event times, BSON Date is generally the appropriate choice.

---

## 5.10 Binary — Binary Data 📦

Binary stores byte-oriented data.

Examples:

- Encoded binary content.
- Cryptographic material.
- Certain application payloads.
- Specialised binary formats.

Example using a BSON representation:

```javascript
{
  data: BinData(0, "SGVsbG8=")
}
```

Actual binary handling depends on the application and driver.

For large images and videos, consider dedicated object storage rather than placing huge binary payloads directly inside ordinary documents.

---

## 5.11 Null — Absence of a Known Value ❔

Null represents an explicitly null value.

Example:

```json
{
  "name": "Aman",
  "middleName": null
}
```

This says the field exists and its value is null.

This is different from a missing field.

We will explore this difference later.

---

## 5.12 Array — Multiple Ordered Values 📚

An array stores multiple values.

Example:

```json
{
  "skills": [
    "Python",
    "C++",
    "Java"
  ]
}
```

An array can contain different BSON types, although consistent element types are usually preferable for application design.

Example:

```json
{
  "values": [
    10,
    "MongoDB",
    true
  ]
}
```

Arrays are useful for:

- Skills.
- Tags.
- Categories.
- Bounded activity lists.
- Related embedded records.

---

## 5.13 Embedded Document — Nested Object 🧩

An embedded document stores another document inside the current document.

Example:

```json
{
  "name": "Aman",
  "address": {
    "city": "Varanasi",
    "country": "India"
  }
}
```

The `address` field is another BSON document.

---

## 5.14 Other BSON Types 🧬

MongoDB BSON supports additional specialised types.

| Type | Purpose |
|---|---|
| Regular Expression | Pattern representation |
| JavaScript | JavaScript code representation |
| JavaScript with Scope | Legacy specialised representation |
| Symbol | Deprecated BSON type |
| MinKey | Special minimum comparison value |
| MaxKey | Special maximum comparison value |
| Undefined | Deprecated BSON type |
| DBPointer | Deprecated legacy type |

These are not all recommended for ordinary application modelling.

Focus primarily on the commonly used types.

---

# 6. Choosing the Correct Data Type 🎯

Imagine storing a student's age.

Which representation is correct?

```javascript
{
  age: "20"
}
```

Or:

```javascript
{
  age: 20
}
```

The second representation is numeric.

The first is textual.

If you need numeric comparisons, sorting and arithmetic, storing age as a numeric type is generally more appropriate.

### Data-Type Selection Table

| Information | Recommended BSON Type |
|---|---|
| Student name | String |
| Age | Int32 |
| Large counter | Int64 |
| Approximate measurement | Double |
| Monetary amount | Decimal128 |
| Account status | Boolean |
| Creation date | Date |
| MongoDB document ID | ObjectId |
| Skills | Array |
| Address | Embedded document |
| Optional unknown value | Null or omitted field, depending on semantics |

### Engineering Rule

Choose a type based on meaning, range, precision and operations — not simply based on what is easiest to type. 🧠

---

# 7. What Is MongoDB Query Language? 🔍

MongoDB Query Language, commonly abbreviated MQL, is the query and data-manipulation interface used to interact with MongoDB data.

It supports:

- Finding documents.
- Filtering documents.
- Projecting fields.
- Sorting results.
- Updating documents.
- Deleting documents.
- Aggregating information.

Unlike SQL, MongoDB commonly represents query conditions using document-like syntax.

### SQL Example

```sql
SELECT *
FROM students
WHERE age > 18;
```

### MongoDB Example

```javascript
db.students.find({
  age: {
    $gt: 18
  }
});
```

Both request students whose age is greater than 18.

But the languages and their execution semantics are not identical.

---

# 8. Understanding MongoDB Shell Syntax 💻

Before learning operators, understand the basic structure.

```javascript
db.students.find({
  age: 20
});
```

Let's break it down.

| Component | Meaning |
|---|---|
| `db` | Current database object in the shell |
| `students` | Collection name |
| `find()` | Document retrieval method |
| `{ age: 20 }` | Query filter |

MongoDB Shell provides JavaScript-like syntax.

This does not mean every MongoDB driver uses exactly the same syntax.

Drivers expose language-specific APIs.

---

# 9. CRUD — The Four Fundamental Operations 🔄

CRUD stands for:

- Create.
- Read.
- Update.
- Delete.

These are the fundamental operations used to manage stored data.

```text
             CRUD
               |
     +---------+---------+
     |         |         |
     v         v         v
   CREATE    READ     UPDATE
                         |
                         v
                       DELETE
```

Let's explore them.

## 9.1 Create — Insert Documents ➕

To insert one document:

```javascript
db.students.insertOne({
  name: "Aman",
  age: 20,
  branch: "CSE"
});
```

To insert multiple documents:

```javascript
db.students.insertMany([
  {
    name: "Aman",
    age: 20
  },
  {
    name: "Rahul",
    age: 21
  },
  {
    name: "Neha",
    age: 19
  }
]);
```

MongoDB inserts documents into the selected collection.

If `_id` is not provided, the driver or server-side insertion process supplies an identifier according to the operation.

## 9.2 Read — Retrieve Documents 🔍

Retrieve all documents:

```javascript
db.students.find();
```

Retrieve one matching document:

```javascript
db.students.findOne({
  name: "Aman"
});
```

Retrieve students belonging to CSE:

```javascript
db.students.find({
  branch: "CSE"
});
```

## 9.3 Update — Modify Documents ✏️

Update one document:

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $set: {
      age: 21
    }
  }
);
```

The `$set` operator changes the specified field.

Update multiple documents:

```javascript
db.students.updateMany(
  {
    branch: "CSE"
  },
  {
    $set: {
      department: "Computer Science"
    }
  }
);
```

## 9.4 Delete — Remove Documents 🗑️

Delete one document:

```javascript
db.students.deleteOne({
  name: "Aman"
});
```

Delete multiple documents:

```javascript
db.students.deleteMany({
  age: {
    $lt: 18
  }
});
```

Be careful with deletion commands.

Always verify the filter before executing destructive operations.

---

# 10. Understanding Query Filters 🔍

A query filter specifies which documents should match an operation.

Imagine a collection:

```javascript
[
  {
    name: "Aman",
    age: 20,
    branch: "CSE"
  },
  {
    name: "Rahul",
    age: 21,
    branch: "IT"
  },
  {
    name: "Neha",
    age: 19,
    branch: "CSE"
  }
]
```

Query:

```javascript
db.students.find({
  branch: "CSE"
});
```

MongoDB returns documents matching the condition.

Think of the filter as a gate.

```text
       ALL DOCUMENTS
              |
              v
         QUERY FILTER
              |
        +-----+-----+
        |           |
        v           v
      MATCH       NO MATCH
        |           |
        v           v
      RETURN      EXCLUDE
```

---

# 11. Comparison Operators ⚖️

Comparison operators compare values.

These are among the most frequently used MongoDB query operators.

| Operator | Meaning |
|---|---|
| `$eq` | Equal |
| `$ne` | Not equal |
| `$gt` | Greater than |
| `$gte` | Greater than or equal |
| `$lt` | Less than |
| `$lte` | Less than or equal |
| `$in` | Matches any value in an array |
| `$nin` | Matches none of the supplied values |

## 11.1 `$eq` — Equal

Find students aged exactly 20.

```javascript
db.students.find({
  age: {
    $eq: 20
  }
});
```

A simple equality condition can also be written as:

```javascript
db.students.find({
  age: 20
});
```

## 11.2 `$ne` — Not Equal

Find students whose branch is not CSE.

```javascript
db.students.find({
  branch: {
    $ne: "CSE"
  }
});
```

Remember that missing-field behaviour matters when using `$ne`.

A document where `branch` is missing can also match this query.

## 11.3 `$gt` — Greater Than

```javascript
db.students.find({
  age: {
    $gt: 20
  }
});
```

Find students older than 20.

## 11.4 `$gte` — Greater Than or Equal

```javascript
db.students.find({
  age: {
    $gte: 20
  }
});
```

Find students aged 20 or above.

## 11.5 `$lt` — Less Than

```javascript
db.students.find({
  age: {
    $lt: 20
  }
});
```

## 11.6 `$lte` — Less Than or Equal

```javascript
db.students.find({
  age: {
    $lte: 20
  }
});
```

## 11.7 `$in` — Match Any Value

```javascript
db.students.find({
  branch: {
    $in: ["CSE", "IT"]
  }
});
```

This matches documents where `branch` equals CSE or IT.

## 11.8 `$nin` — Match None of the Values

```javascript
db.students.find({
  branch: {
    $nin: ["CSE", "IT"]
  }
});
```

This matches documents where the field does not contain one of those values, including documents where the field is missing.

---

# 12. Logical Operators 🧠

Logical operators combine multiple conditions.

The most important ones are:

- `$and`
- `$or`
- `$not`
- `$nor`

## 12.1 `$and` — All Conditions Must Match

Imagine finding students who:

- Are at least 20 years old.
- Belong to CSE.

```javascript
db.students.find({
  $and: [
    {
      age: {
        $gte: 20
      }
    },
    {
      branch: "CSE"
    }
  ]
});
```

Both conditions must be true.

MongoDB also supports implicit AND.

The previous query can be written:

```javascript
db.students.find({
  age: {
    $gte: 20
  },
  branch: "CSE"
});
```

This is shorter and commonly used.

## 12.2 `$or` — At Least One Condition Must Match

Find students who belong to CSE or IT.

```javascript
db.students.find({
  $or: [
    {
      branch: "CSE"
    },
    {
      branch: "IT"
    }
  ]
});
```

## 12.3 `$not` — Negate a Condition

Find students whose age is not greater than 20.

```javascript
db.students.find({
  age: {
    $not: {
      $gt: 20
    }
  }
});
```

`$not` is commonly used with field-level operators.

Its missing-field behaviour should be understood carefully.

## 12.4 `$nor` — None of the Conditions Should Match

```javascript
db.students.find({
  $nor: [
    {
      branch: "CSE"
    },
    {
      branch: "IT"
    }
  ]
});
```

This returns documents matching neither condition.

---

# 13. Element Operators 🔬

Element operators investigate whether fields exist or have particular BSON types.

Important operators:

- `$exists`
- `$type`

## 13.1 `$exists` — Does a Field Exist?

Imagine these documents:

```javascript
{
  name: "Aman",
  email: "aman@example.com"
}
```

```javascript
{
  name: "Rahul"
}
```

The second document has no email field.

Find documents where email exists:

```javascript
db.students.find({
  email: {
    $exists: true
  }
});
```

Find documents where email is missing:

```javascript
db.students.find({
  email: {
    $exists: false
  }
});
```

Important:

A field containing `null` still exists.

## 13.2 `$type` — Check BSON Type

Find documents where age is stored as an integer:

```javascript
db.students.find({
  age: {
    $type: "int"
  }
});
```

Find documents where age is stored as a string:

```javascript
db.students.find({
  age: {
    $type: "string"
  }
});
```

This is useful when investigating inconsistent data.

---

# 14. Array Operators 📚

Arrays are extremely important in MongoDB.

Consider:

```javascript
{
  name: "Aman",
  skills: [
    "Python",
    "Java",
    "C++"
  ]
}
```

MongoDB provides operators to query array contents.

## 14.1 `$all` — All Values Must Exist

```javascript
db.students.find({
  skills: {
    $all: ["Python", "C++"]
  }
});
```

The array must contain both requested values.

## 14.2 `$size` — Exact Array Length

```javascript
db.students.find({
  skills: {
    $size: 3
  }
});
```

Matches documents where the array contains exactly three elements.

## 14.3 `$elemMatch` — One Element Must Satisfy Multiple Conditions

Consider:

```javascript
{
  name: "Aman",
  results: [
    {
      subject: "DBMS",
      marks: 85
    },
    {
      subject: "COA",
      marks: 72
    }
  ]
}
```

Find students who have a DBMS result with marks greater than 80.

```javascript
db.students.find({
  results: {
    $elemMatch: {
      subject: "DBMS",
      marks: {
        $gt: 80
      }
    }
  }
});
```

`$elemMatch` ensures the conditions apply to the same array element.

This distinction becomes very important in complex queries.

---

# 15. Nested Document Queries 🧩

Imagine a student document:

```javascript
{
  name: "Aman",
  address: {
    city: "Varanasi",
    state: "Uttar Pradesh"
  }
}
```

How do we search for students from Varanasi?

Use dot notation.

```javascript
db.students.find({
  "address.city": "Varanasi"
});
```

The dot notation accesses nested fields.

Another example:

```javascript
db.students.find({
  "address.state": "Uttar Pradesh"
});
```

### Visualisation

```text
STUDENT DOCUMENT
       |
       v
    address
       |
  +----+----+
  |         |
  v         v
 city     state
  |
  v
Varanasi
```

---

# 16. Projection — Choose What Information to Return 🎯

Suppose a document contains 20 fields.

But your application only needs:

- Name.
- Branch.

Returning unnecessary fields may increase response size and processing overhead.

Projection allows you to select which fields to include or exclude.

## 16.1 Inclusion Projection

```javascript
db.students.find(
  {},
  {
    name: 1,
    branch: 1
  }
);
```

This returns the selected fields and includes `_id` by default.

To exclude `_id`:

```javascript
db.students.find(
  {},
  {
    name: 1,
    branch: 1,
    _id: 0
  }
);
```

## 16.2 Exclusion Projection

```javascript
db.students.find(
  {},
  {
    passwordHash: 0,
    internalNotes: 0
  }
);
```

This excludes selected fields while returning other fields.

In ordinary `find()` projections, inclusion and exclusion generally cannot be mixed, except for `_id`.

---

# 17. Sorting, Limit and Skip 📊

These operations control how query results are presented.

## 17.1 Sorting

Sort students by age in ascending order:

```javascript
db.students.find().sort({
  age: 1
});
```

Sort in descending order:

```javascript
db.students.find().sort({
  age: -1
});
```

| Value | Meaning |
|---|---|
| `1` | Ascending |
| `-1` | Descending |

## 17.2 Limit

Return only five documents:

```javascript
db.students.find().limit(5);
```

## 17.3 Skip

Skip the first five documents:

```javascript
db.students.find().skip(5);
```

## 17.4 Pagination

Imagine showing students five at a time.

Page 1:

```javascript
db.students.find()
  .sort({ _id: 1 })
  .skip(0)
  .limit(5);
```

Page 2:

```javascript
db.students.find()
  .sort({ _id: 1 })
  .skip(5)
  .limit(5);
```

Page 3:

```javascript
db.students.find()
  .sort({ _id: 1 })
  .skip(10)
  .limit(5);
```

For large datasets, deep `skip()` pagination can become inefficient.

Range-based or cursor-based pagination may be more suitable.

Also, pagination should use a deterministic sort, ideally with a unique tie-breaker.

---

# 18. Update Operators — Modify Specific Fields ✏️

MongoDB provides update operators to modify documents.

Let's explore the most important ones.

## 18.1 `$set` — Assign a Value

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $set: {
      branch: "CSE"
    }
  }
);
```

## 18.2 `$unset` — Remove a Field

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $unset: {
      temporaryField: ""
    }
  }
);
```

## 18.3 `$inc` — Increment a Number

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $inc: {
      attempts: 1
    }
  }
);
```

This increases the attempts value by one.

## 18.4 `$mul` — Multiply a Numeric Value

```javascript
db.products.updateOne(
  {
    name: "Notebook"
  },
  {
    $mul: {
      price: 2
    }
  }
);
```

## 18.5 `$rename` — Rename a Field

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $rename: {
      oldName: "newName"
    }
  }
);
```

## 18.6 `$min` and `$max`

`$min` updates a field only if the specified value is lower than its current value.

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $min: {
      lowestScore: 40
    }
  }
);
```

`$max` updates a field only if the specified value is higher.

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $max: {
      highestScore: 95
    }
  }
);
```

## 18.7 `$push` — Add an Array Element

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $push: {
      skills: "Rust"
    }
  }
);
```

## 18.8 `$pull` — Remove Matching Array Elements

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $pull: {
      skills: "Java"
    }
  }
);
```

## 18.9 `$addToSet` — Add Without Creating a Duplicate

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $addToSet: {
      skills: "Python"
    }
  }
);
```

If the value already exists in the array, it is not added again.

## 18.10 `$pop` — Remove First or Last Array Element

```javascript
db.students.updateOne(
  {
    name: "Aman"
  },
  {
    $pop: {
      skills: 1
    }
  }
);
```

A value of `1` removes the last element.

A value of `-1` removes the first element.

---

# 19. Upsert — Update or Insert? 🔄

Sometimes you want to update a document if it exists, but insert one if it does not.

This is called an upsert.

Example:

```javascript
db.students.updateOne(
  {
    studentId: 101
  },
  {
    $set: {
      name: "Aman",
      branch: "CSE"
    }
  },
  {
    upsert: true
  }
);
```

If a matching document exists, it is updated.

If no matching document exists, MongoDB creates a new document.

Upsert is useful for synchronisation and idempotent application operations when designed carefully.

---

# 20. Replacement vs Update — Important Difference ⚠️

An update operation modifies selected fields using operators.

A replacement operation replaces the document's contents, except for the immutable `_id` field.

Example replacement:

```javascript
db.students.replaceOne(
  {
    studentId: 101
  },
  {
    studentId: 101,
    name: "Aman",
    branch: "CSE"
  }
);
```

Do not confuse replacement with `$set`.

Using replacement carelessly can remove fields that were not included in the replacement document.

---

# 21. NULL vs Missing Field — The Most Important Concept Here! 😵‍💫

Now comes the concept that causes many beginner mistakes.

Consider three documents.

### Document A

```javascript
{
  name: "Aman",
  email: null
}
```

### Document B

```javascript
{
  name: "Rahul"
}
```

### Document C

```javascript
{
  name: "Neha",
  email: "neha@example.com"
}
```

Let's understand them.

| Document | Email State |
|---|---|
| A | Field exists, value is null |
| B | Field does not exist |
| C | Field exists, value is a string |

These three situations are different.

## 21.1 Explicit Null

```javascript
{
  email: null
}
```

The field exists.

Its value is null.

## 21.2 Missing Field

```javascript
{
  name: "Rahul"
}
```

The email field is absent.

## 21.3 Existing Value

```javascript
{
  email: "neha@example.com"
}
```

The field exists and contains a string.

### Visualisation

```text
                 EMAIL FIELD
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        NULL       MISSING       VALUE
          |           |           |
          v           v           v
       EXISTS      ABSENT       EXISTS
```

---

# 22. Querying Null and Missing Fields 🔍

MongoDB has specific behaviour when querying null values.

## 22.1 Find Null or Missing Fields

```javascript
db.students.find({
  email: null
});
```

This query matches documents where:

- `email` is explicitly null.
- `email` is missing.

This is an important behaviour.

## 22.2 Find Only Explicit Null Values

```javascript
db.students.find({
  email: {
    $type: "null"
  }
});
```

This selects documents where the field contains the BSON Null type.

## 22.3 Find Only Missing Fields

```javascript
db.students.find({
  email: {
    $exists: false
  }
});
```

This selects documents where the field is absent.

## 22.4 Find Existing Non-Null Fields

```javascript
db.students.find({
  email: {
    $ne: null
  }
});
```

This matches documents where the field exists and is not null.

### Summary Table

| Query | Behaviour |
|---|---|
| `{ email: null }` | Null or missing |
| `{ email: { $type: "null" } }` | Explicit BSON null |
| `{ email: { $exists: false } }` | Missing only |
| `{ email: { $ne: null } }` | Existing non-null values |

---

# 23. MongoDB Query Semantics — How Should You Interpret Queries? 🧠

Query syntax is only half the story.

Query semantics describe what the query actually means and how MongoDB interprets it.

Let's explore important examples.

## 23.1 Array Matching

Suppose:

```javascript
{
  name: "Aman",
  skills: ["Python", "Java"]
}
```

Query:

```javascript
db.students.find({
  skills: "Python"
});
```

MongoDB can match an array document when an array element matches the requested value.

You do not need to use `$in` for a single equality value.

## 23.2 Nested Field Matching

Document:

```javascript
{
  address: {
    city: "Varanasi"
  }
}
```

Query:

```javascript
db.students.find({
  "address.city": "Varanasi"
});
```

The query uses a dotted field path.

## 23.3 Embedded Document Equality

Consider:

```javascript
{
  address: {
    city: "Varanasi",
    state: "Uttar Pradesh"
  }
}
```

An exact embedded-document equality query:

```javascript
db.students.find({
  address: {
    city: "Varanasi",
    state: "Uttar Pradesh"
  }
});
```

Embedded-document equality can depend on exact document contents and field order.

For individual nested-field conditions, dot notation is generally more flexible.

---

# 24. Type Sensitivity and Query Behaviour 🧬

Consider these documents:

```javascript
{
  name: "Aman",
  age: 20
}
```

```javascript
{
  name: "Rahul",
  age: "20"
}
```

The first stores an integer-like numeric value.

The second stores a string.

Query:

```javascript
db.students.find({
  age: 20
});
```

This is a numeric equality query.

It should not be treated as equivalent to a string equality query.

Query:

```javascript
db.students.find({
  age: "20"
});
```

This matches the string value.

### Important Engineering Lesson

Do not store numbers as strings merely because the application can display them that way.

Choose types according to the operations you need.

---

# 25. Type Conversion 🔄

MongoDB provides aggregation expressions that can convert values between types.

Examples include:

- `$toInt`
- `$toLong`
- `$toDouble`
- `$toDecimal`
- `$toString`
- `$toDate`

Example:

```javascript
db.students.aggregate([
  {
    $project: {
      name: 1,
      ageAsString: {
        $toString: "$age"
      }
    }
  }
]);
```

This creates a projected field containing the string representation of age.

Conversion can fail when values cannot be converted.

MongoDB also provides `$convert` for more controlled conversion behaviour.

Example:

```javascript
db.students.aggregate([
  {
    $project: {
      safeAge: {
        $convert: {
          input: "$age",
          to: "int",
          onError: null,
          onNull: null
        }
      }
    }
  }
]);
```

This allows the application to define what happens when conversion fails or the input is null.

---

# 26. Conditional Expressions — `$cond` and `$ifNull` 🧠

MongoDB aggregation expressions support conditional logic.

## 26.1 `$cond`

Imagine categorising students by marks.

```javascript
db.students.aggregate([
  {
    $project: {
      name: 1,
      result: {
        $cond: {
          if: {
            $gte: ["$marks", 40]
          },
          then: "PASS",
          else: "FAIL"
        }
      }
    }
  }
]);
```

This generates a calculated result field.

## 26.2 `$ifNull`

Imagine a student does not have a city value.

```javascript
db.students.aggregate([
  {
    $project: {
      name: 1,
      city: {
        $ifNull: ["$city", "Unknown"]
      }
    }
  }
]);
```

If `city` is null or missing, the expression uses `"Unknown"`.

---

# 27. Regular Expressions — Text Pattern Matching 🔎

MongoDB supports regular-expression queries.

Example:

```javascript
db.students.find({
  name: {
    $regex: "^A"
  }
});
```

This searches for names beginning with `A`.

Another example:

```javascript
db.students.find({
  email: {
    $regex: "@gmail\\.com$",
    $options: "i"
  }
});
```

This searches for email values ending in `@gmail.com`, using case-insensitive matching.

Regular expressions can be useful, but complex patterns may be expensive.

Index support depends on the pattern and query conditions.

---

# 28. Prepared Queries and SQL Injection Awareness 🔐

MongoDB applications must still protect against injection attacks.

Do not assume that NoSQL means injection is impossible.

Imagine a login system.

A dangerous design constructs query objects directly from untrusted request content.

Instead, application developers should:

- Validate input types.
- Use explicit expected fields.
- Avoid accepting arbitrary query operators from users.
- Apply allowlists.
- Use safe driver APIs.
- Enforce authorisation separately from filtering.

### Conceptual Safe Approach

```javascript
const username = String(request.body.username);

const user = await db.collection("users").findOne({
  username: username
});
```

This is a simplified example.

Real applications also need authentication, password hashing, rate limiting and secure session handling.

---

# 29. Complete Practical Project — Student Query Laboratory 🎓

Let's combine the concepts.

Assume a `students` collection contains:

```javascript
[
  {
    _id: 1,
    name: "Aman",
    age: 20,
    branch: "CSE",
    skills: ["Python", "C++"],
    active: true,
    email: "aman@example.com"
  },
  {
    _id: 2,
    name: "Rahul",
    age: 21,
    branch: "IT",
    skills: ["Java", "SQL"],
    active: true
  },
  {
    _id: 3,
    name: "Neha",
    age: 19,
    branch: "CSE",
    skills: ["Python", "Java"],
    active: false,
    email: null
  }
]
```

## Challenge 1 — Find CSE Students

```javascript
db.students.find({
  branch: "CSE"
});
```

## Challenge 2 — Find Students Older Than 19

```javascript
db.students.find({
  age: {
    $gt: 19
  }
});
```

## Challenge 3 — Find Students Who Know Python

```javascript
db.students.find({
  skills: "Python"
});
```

## Challenge 4 — Find Active Students

```javascript
db.students.find({
  active: true
});
```

## Challenge 5 — Find Students With Missing Email

```javascript
db.students.find({
  email: {
    $exists: false
  }
});
```

## Challenge 6 — Find Students With Explicit Null Email

```javascript
db.students.find({
  email: {
    $type: "null"
  }
});
```

## Challenge 7 — Increase One Student's Age

```javascript
db.students.updateOne(
  {
    _id: 1
  },
  {
    $inc: {
      age: 1
    }
  }
);
```

## Challenge 8 — Add a Skill

```javascript
db.students.updateOne(
  {
    _id: 1
  },
  {
    $addToSet: {
      skills: "Rust"
    }
  }
);
```

---

# 30. Common Beginner Mistakes ⚠️

| Mistake | Correct Understanding |
|---|---|
| Treating `"20"` and `20` as identical | They are different BSON types |
| Assuming BSON is ordinary JSON text | BSON is binary-encoded |
| Confusing Date and Timestamp | They are different BSON types |
| Treating null and missing as identical | They are distinct states |
| Using `$push` when duplicates must be prevented | Consider `$addToSet` |
| Using `$set` without checking the target document | Verify update filters |
| Using replacement carelessly | Replacement can remove omitted fields |
| Ignoring array semantics | Array matching has specific rules |
| Using deep skip pagination blindly | Range-based pagination may scale better |
| Trusting user-provided query objects | Validate and constrain application input |

---

# 31. Practical Laboratories 🧪

## Lab 01 — BSON Type Investigation

Create documents containing:

- String.
- Int32.
- Int64.
- Double.
- Decimal128.
- Boolean.
- Date.
- ObjectId.
- Array.
- Embedded document.

Inspect their types using MongoDB Shell and your chosen driver.

## Lab 02 — Query Operator Laboratory

Implement queries using:

- `$eq`
- `$gt`
- `$lt`
- `$in`
- `$and`
- `$or`
- `$exists`
- `$type`
- `$all`
- `$elemMatch`

Record which documents match each query.

## Lab 03 — Null and Missing Investigation

Create three documents:

```javascript
{
  name: "Aman",
  email: null
}
```

```javascript
{
  name: "Rahul"
}
```

```javascript
{
  name: "Neha",
  email: "neha@example.com"
}
```

Execute:

```javascript
db.students.find({
  email: null
});
```

```javascript
db.students.find({
  email: {
    $exists: false
  }
});
```

```javascript
db.students.find({
  email: {
    $type: "null"
  }
});
```

Compare the results and explain why they differ.

## Lab 04 — Update Operator Investigation

Experiment with:

- `$set`
- `$unset`
- `$inc`
- `$push`
- `$pull`
- `$addToSet`
- `$pop`

Observe the document after each operation.

## Lab 05 — Query Semantics Investigation

Create documents with:

- Different numeric types.
- Missing fields.
- Null fields.
- Nested objects.
- Arrays containing multiple values.

Test how equality, type and array operators behave.

---

# 32. AKTU and GATE Preparation 🎓

## Short-Answer Questions

1. Define BSON.
2. Differentiate JSON and BSON.
3. What is ObjectId?
4. Define BSON Date.
5. What is the difference between Int32 and Int64?
6. What is MongoDB Query Language?
7. Define query filters.
8. What is projection?
9. What is an upsert?
10. Explain the difference between null and a missing field.

## Long-Answer Questions

1. Explain BSON architecture and important BSON types.
2. Describe MongoDB CRUD operations with examples.
3. Explain comparison and logical operators.
4. Explain array operators with examples.
5. Explain projection, sorting and pagination.
6. Discuss MongoDB update operators.
7. Explain MongoDB null and missing-field behaviour.
8. Explain type conversion and conditional expressions.

## GATE-Oriented Thinking

1. Distinguish numeric and string representations.
2. Analyse the result of a query containing `$and` and `$or`.
3. Determine whether a document matches an array query.
4. Differentiate missing-field and null-field semantics.
5. Analyse the difference between `$push` and `$addToSet`.

---

# 33. Knowledge Check 🧠

### Q1. What does BSON stand for?

A. Binary JSON  
B. Basic Structured Object Network  
C. Binary Storage Object Notation  
D. Basic SQL Object Notation  

**Answer: A** ✅

### Q2. How many bytes does a standard ObjectId contain?

A. 8  
B. 10  
C. 12  
D. 16  

**Answer: C** ✅

### Q3. Which BSON type is suitable for precise decimal representation?

A. String  
B. Decimal128  
C. Boolean  
D. ObjectId  

**Answer: B** ✅

### Q4. Which operator matches documents where a field exists?

A. `$type`  
B. `$exists`  
C. `$push`  
D. `$inc`  

**Answer: B** ✅

### Q5. Which operator adds an array value only if it is not already present?

A. `$push`  
B. `$pop`  
C. `$addToSet`  
D. `$unset`  

**Answer: C** ✅

### Q6. Which query matches null and missing fields?

A. `{ email: null }`  
B. `{ email: { $exists: false } }`  
C. `{ email: { $type: "string" } }`  
D. `{ email: { $exists: true } }`  

**Answer: A** ✅

### Q7. What does `$elemMatch` do?

A. Deletes array values  
B. Matches an array element satisfying specified conditions  
C. Sorts documents  
D. Creates indexes  

**Answer: B** ✅

### Q8. What is the main purpose of projection?

A. Select which fields to return  
B. Delete a database  
C. Create a replica set  
D. Compress a collection  

**Answer: A** ✅

---

# 34. Engineering Assignment — Build a Query Semantics Notebook 🎯

Create a small MongoDB research notebook.

Your notebook should contain:

### Section A — BSON

Document at least ten BSON types with examples.

### Section B — Query Operators

Create examples for comparison, logical, element and array operators.

### Section C — Update Operators

Demonstrate at least six update operators.

### Section D — Edge Cases

Investigate:

- Null.
- Missing fields.
- Different numeric types.
- Array matching.
- Nested documents.

### Section E — Findings

For each experiment, record:

1. Initial documents.
2. Query or update operation.
3. Observed result.
4. Explanation.
5. Possible application use case.

Your objective is to learn through controlled experiments rather than memorising syntax.

---

# 35. Module 03 Mastery Checklist 🏆

## BSON Foundations

- [ ] Explain JSON.
- [ ] Explain BSON.
- [ ] Differentiate JSON and BSON.
- [ ] Understand BSON document structure.
- [ ] Identify common BSON types.
- [ ] Understand ObjectId.
- [ ] Differentiate Date and Timestamp.

## Data Types

- [ ] Understand Int32 and Int64.
- [ ] Understand Double and Decimal128.
- [ ] Understand Boolean and String.
- [ ] Understand arrays and nested documents.
- [ ] Select appropriate types for application data.

## Query Language

- [ ] Understand `find()`.
- [ ] Understand `insertOne()`.
- [ ] Understand `insertMany()`.
- [ ] Understand update operations.
- [ ] Understand delete operations.
- [ ] Use comparison operators.
- [ ] Use logical operators.
- [ ] Use array operators.
- [ ] Use element operators.

## Query Semantics

- [ ] Understand projection.
- [ ] Understand sorting.
- [ ] Understand pagination.
- [ ] Understand nested-field queries.
- [ ] Understand null and missing fields.
- [ ] Understand type-sensitive queries.
- [ ] Understand upsert.
- [ ] Understand replacement operations.

## Engineering Skills

- [ ] Investigate query behaviour.
- [ ] Explain query results.
- [ ] Identify incorrect data types.
- [ ] Design safe update operations.
- [ ] Document experimental observations.

---

# 36. Knowledge Bridge — What Comes Next? 🔗

We now understand:

- How BSON represents values.
- How MongoDB stores different data types logically.
- How CRUD operations work.
- How comparison operators work.
- How logical conditions are combined.
- How arrays and nested documents are queried.
- How projection and pagination work.
- How update operators modify documents.
- Why null and missing fields behave differently.

But one important question remains.

**When a collection contains millions of documents, how does MongoDB find the required documents efficiently?** 🤔

Does it examine every document?

Can it use indexes?

How does it decide which index is suitable?

Why can one query be faster than another even when both return the same result?

These questions lead us into query processing and index engineering.

---

# 🍃 MONGODB L1 — MODULE 03 COMPLETE

**Next Module:** Module 04 — Query Processing, Indexing, Query Planner and Execution Architecture ⚙️

**Your next engineering mission:** Understand how MongoDB transforms a query request into an execution strategy and how indexes influence that strategy. 🧠

Bhai, ek important lesson yaad rakhna: correct query likhna aur query ka actual behaviour samajhna — dono alag engineering skills hain. 🥹🔥
