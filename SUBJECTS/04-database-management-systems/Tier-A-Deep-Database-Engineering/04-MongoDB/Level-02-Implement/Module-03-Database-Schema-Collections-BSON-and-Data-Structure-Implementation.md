# 🍃 MongoDB L2 — Module 03
# Database, Schema, Collections, BSON and Data Structure Implementation 🏗️

> 🎯 **Mission:** MongoDB ke andar ek properly structured, validated, maintainable aur application-ready database implement karna. 🚀

---

# 1. 🧠 First Understand: What Are We Actually Building?

Imagine karo tum ek university ka digital management system develop kar rahe ho. 🎓

University mein thousands of students hain, courses hain, teachers hain, assignments hain aur examination records hain.

Ab humein ye information digitally store karni hai. 💻

Lekin ek important question:

**Data ko organise kaise karenge?** 🤔

Kya har student ki information alag file mein rakhenge?

Kya sab students ko ek hi document mein store karenge?

Kya courses aur students ko separate collections mein rakhenge?

Yahi database design engineering hai. 🧠

## 1.1 MongoDB Data Organisation

MongoDB ka basic hierarchy model:

```text
                 MONGODB SERVER
                       |
                       v
                    DATABASE
                       |
          +------------+------------+
          |            |            |
          v            v            v
       students      courses     teachers
       COLLECTION   COLLECTION   COLLECTION
          |            |            |
          v            v            v
       DOCUMENTS     DOCUMENTS    DOCUMENTS
          |            |            |
          v            v            v
         BSON         BSON         BSON
```

Let's understand each layer. 👇

| Component | Meaning | Real-world analogy |
|---|---|---|
| Server | MongoDB running instance | University campus |
| Database | Logical data container | University department |
| Collection | Group of related documents | Student register |
| Document | Individual record | One student's record |
| Field | Individual property | Student name |
| Value | Stored information | "Aman" |

🧠 **Important:** MongoDB documents are stored in BSON representation, not as ordinary JSON text files.

---

# 2. 🗂️ Database Implementation

## 2.1 What Is a Database?

Database related information ka organised container hai.

Example:

```text
University Management Database
          |
          +--- Students
          |
          +--- Courses
          |
          +--- Teachers
          |
          +--- Enrollments
```

MongoDB mein database select karne ke liye:

```javascript
use university_db
```

Current database:

```javascript
db.getName()
```

List databases:

```javascript
show dbs
```

⚠️ **Important concept:** `use university_db` database context select karta hai. Is command se necessarily persistent database immediately create nahi hota.

Database tab visible ho sakta hai jab usme data write kiya jaaye ya collection create ki jaaye.

## 2.2 Create a Database Through Data Insertion

```javascript
use university_db

db.students.insertOne({
    name: "Aman Singh",
    branch: "CSE",
    semester: 3
})
```

Now inspect:

```javascript
show dbs
```

Database mein persisted data aa chuka hai. ✅

## 2.3 Database Naming Practices

Good database names:

```text
university_db
dhritii_learning
inventory_system
ecommerce_platform
```

Avoid:

```text
db1
test123
mydata
newdatabasefinal
```

😅 `final_database_final_v2_really_final` naam ka database professional engineering ka achievement nahi hai!

---

# 3. 📦 Collections — Organising Related Documents

## 3.1 What Is a Collection?

Collection MongoDB mein related documents ka logical group hota hai.

Think of a collection as a folder containing multiple student records. 📁

```text
students COLLECTION
       |
       +--- Student 001
       |
       +--- Student 002
       |
       +--- Student 003
       |
       +--- Student 004
```

MongoDB shell mein:

```javascript
db.createCollection("students")
```

Verify:

```javascript
show collections
```

## 3.2 Collection vs Table

| Relational Database | MongoDB |
|---|---|
| Database | Database |
| Table | Collection |
| Row | Document |
| Column | Field |
| Primary Key | `_id` |
| SQL data types | BSON types |

Lekin dhyaan do! ⚠️

Collection exactly SQL table jaisi rigid structure follow nahi karti.

Ek collection ke different documents mein different fields ho sakte hain.

Example:

Document 1:

```javascript
{
    name: "Aman",
    branch: "CSE",
    semester: 3
}
```

Document 2:

```javascript
{
    name: "Rahul",
    branch: "ECE",
    semester: 4,
    scholarship: true
}
```

Dono documents same collection mein ho sakte hain.

Is flexibility ko **schema flexibility** kehte hain. 🧠

However, flexibility ka matlab uncontrolled data nahi hota.

Professional applications mein validation rules implement karna important hai.

---

# 4. 🧬 Understanding BSON — The Heart of MongoDB

Ab ek important technical concept samjhte hain. 🔥

## 4.1 What Is BSON?

BSON ka full form hai:

**Binary JSON.**

MongoDB documents ko BSON format mein represent aur store karta hai.

JSON human-readable text representation hai.

BSON binary representation hai jo additional data types support karta hai.

### JSON Example

```json
{
  "name": "Aman",
  "age": 20,
  "active": true
}
```

### BSON Conceptual Representation

```text
+----------------------------------+
| BSON DOCUMENT                    |
+----------------------------------+
| name   -> String                 |
| age    -> Integer                |
| active -> Boolean                |
+----------------------------------+
```

BSON document internally binary encoded hota hai.

Hum normally MongoDB shell mein JavaScript-like syntax use karte hain, lekin driver aur server BSON representation handle karte hain.

## 4.2 Why BSON?

JSON mein limited primitive data types hote hain.

BSON additional types support karta hai:

- ObjectId.
- Date.
- Binary.
- Int32.
- Int64.
- Decimal128.
- Timestamp.
- Regular expression.
- Embedded document.
- Array.

Ye database applications ke liye useful hain. 🚀

## 4.3 Important BSON Data Types

| BSON Type | Purpose | Example |
|---|---|---|
| String | Text | `"Aman"` |
| Int32 | 32-bit integer | `Int32(20)` |
| Int64 | 64-bit integer | `Long("9000000000")` |
| Double | Floating-point number | `85.5` |
| Decimal128 | High-precision decimal | `Decimal128("99.99")` |
| Boolean | True/false | `true` |
| Date | Date and time | `ISODate(...)` |
| ObjectId | Identifier | `ObjectId(...)` |
| Array | Multiple values | `["C", "C++"]` |
| Object | Nested document | `{city: "Delhi"}` |
| Null | Missing/unknown value representation | `null` |
| Binary | Binary data | BSON Binary |

### Why Decimal128?

Imagine e-commerce system mein money calculate karna hai. 💰

Floating-point numbers can introduce representation and rounding issues.

For monetary values, Decimal128 is often more appropriate when decimal arithmetic is required.

Example:

```javascript
db.products.insertOne({
    name: "Keyboard",
    price: NumberDecimal("1499.99")
})
```

🧠 **Engineering lesson:** Data type selection affects correctness, storage and application behaviour.

---

# 5. 🆔 The `_id` Field and ObjectId

Every MongoDB document in a collection requires a unique `_id` field.

Example:

```javascript
db.students.insertOne({
    name: "Aman",
    branch: "CSE"
})
```

MongoDB driver or server-side insertion process generally generates an ObjectId when `_id` is not supplied.

Inspect:

```javascript
db.students.findOne()
```

Example structure:

```javascript
{
    _id: ObjectId("507f1f77bcf86cd799439011"),
    name: "Aman",
    branch: "CSE"
}
```

## 5.1 What Is ObjectId?

ObjectId is a BSON identifier type.

A standard ObjectId contains 12 bytes.

```text
             OBJECT ID
         12 BYTES TOTAL
                |
      +---------+---------+
      |         |         |
   4 bytes   5 bytes   3 bytes
      |         |         |
  Timestamp  Random    Counter
```

Conceptually:

- 4 bytes: timestamp component.
- 5 bytes: random value.
- 3 bytes: counter.

This structure helps generate identifiers with a very low collision probability.

⚠️ ObjectId is not a secret or authentication token.

It should not be treated as a guaranteed strictly increasing sequence across all clients.

## 5.2 Custom `_id`

You can also supply your own identifier.

```javascript
db.students.insertOne({
    _id: "CSE2026-001",
    name: "Aman",
    branch: "CSE"
})
```

But duplicate `_id` values within the same collection are rejected.

## 5.3 Why `_id` Matters

MongoDB automatically creates a unique index on `_id` for ordinary collections.

This makes document identification and lookup efficient.

Example:

```javascript
db.students.findOne({
    _id: ObjectId("507f1f77bcf86cd799439011")
})
```

---

# 6. 🧱 Implementing Real Data Structures

Ab database design ko practical banate hain. 🛠️

Our university application needs four main collections:

```text
                 UNIVERSITY DATABASE
                         |
        +----------------+----------------+
        |                |                |
        v                v                v
     students          courses         teachers
        |
        v
    enrollments
```

## 6.1 Students Collection

```javascript
db.students.insertMany([
    {
        name: "Aman Singh",
        email: "aman@example.test",
        branch: "CSE",
        semester: 3,
        skills: ["C", "Python", "JavaScript"],
        active: true
    },
    {
        name: "Rahul Sharma",
        email: "rahul@example.test",
        branch: "ECE",
        semester: 4,
        skills: ["C", "MATLAB"],
        active: true
    }
])
```

## 6.2 Courses Collection

```javascript
db.courses.insertMany([
    {
        code: "CSE301",
        title: "Data Structures",
        credits: 4,
        department: "CSE"
    },
    {
        code: "CSE302",
        title: "Database Management Systems",
        credits: 4,
        department: "CSE"
    }
])
```

## 6.3 Teachers Collection

```javascript
db.teachers.insertOne({
    name: "Dr. Sharma",
    department: "CSE",
    subjects: ["DBMS", "Data Structures"]
})
```

## 6.4 Enrollments Collection

```javascript
db.enrollments.insertOne({
    studentId: ObjectId("507f1f77bcf86cd799439011"),
    courseCode: "CSE301",
    enrollmentDate: new Date(),
    status: "active"
})
```

⚠️ The ObjectId above is illustrative. In a real application, use an actual identifier retrieved from the inserted student document.

---

# 7. 🧠 Schema Design — Flexibility with Discipline

Schema means the logical structure of data.

Relational databases usually define table columns and data types before inserting records.

MongoDB allows documents with different structures, but an application still needs a deliberate data model.

## 7.1 Flexible Schema

Example:

```javascript
{
    name: "Aman",
    branch: "CSE"
}
```

Another document:

```javascript
{
    name: "Rahul",
    branch: "ECE",
    semester: 4
}
```

MongoDB allows these documents in the same collection.

## 7.2 Why Not Make Every Document Different?

Imagine application code expects every student to have a `semester` field.

Some documents don't contain it.

Then your application may encounter:

- Missing values.
- Incorrect calculations.
- Broken reports.
- Unexpected API responses.
- Inconsistent business rules.

Therefore:

**Flexible schema ≠ No schema.**

A good engineer defines expected document structures and enforces them where necessary. 🧠

---

# 8. 🛡️ Schema Validation

MongoDB supports collection-level document validation.

This helps prevent invalid documents from being inserted or updated.

## 8.1 Create a Validated Collection

```javascript
db.createCollection("validated_students", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: [
                "name",
                "email",
                "semester"
            ],
            properties: {
                name: {
                    bsonType: "string",
                    description: "Student name is required"
                },
                email: {
                    bsonType: "string"
                },
                semester: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 8
                }
            }
        }
    }
})
```

Let's understand the rules. 👇

| Rule | Meaning |
|---|---|
| `bsonType: "object"` | Document must be an object |
| `required` | These fields must exist |
| `bsonType: "string"` | Field must be a string |
| `bsonType: "int"` | Field must be a BSON Int32 |
| `minimum` | Minimum allowed value |
| `maximum` | Maximum allowed value |

## 8.2 Valid Document

```javascript
db.validated_students.insertOne({
    name: "Aman",
    email: "aman@example.test",
    semester: Int32(3)
})
```

## 8.3 Invalid Document

```javascript
db.validated_students.insertOne({
    name: "Rahul",
    email: "rahul@example.test",
    semester: Int32(12)
})
```

This should fail validation because the allowed semester range is 1–8.

## 8.4 Validation Levels

MongoDB supports validation settings such as:

- `strict`
- `moderate`

`strict` generally applies validation to all inserts and updates.

`moderate` changes how validation applies to existing documents that already violate the rules.

Validation actions include:

- `error`
- `warn`

Example:

```javascript
db.createCollection("courses", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["title"],
            properties: {
                title: {
                    bsonType: "string"
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
})
```

🧠 **Important:** Schema validation enforces document rules, but it does not automatically implement every business rule or relational foreign-key constraint.

---

# 9. 🔗 Embedding vs Referencing

This is one of the most important MongoDB data modelling decisions. 🔥

Imagine a student has:

- Name.
- Email.
- Address.
- Skills.
- Enrolled courses.

How should these relationships be represented?

Two common approaches exist.

## 9.1 Embedding

Embedding means storing related information inside the same document.

Example:

```javascript
{
    name: "Aman",
    branch: "CSE",
    address: {
        city: "Delhi",
        state: "Delhi"
    },
    skills: [
        "C",
        "Python",
        "JavaScript"
    ]
}
```

Visualisation:

```text
STUDENT DOCUMENT
       |
       +--- name
       |
       +--- branch
       |
       +--- address
       |       |
       |       +--- city
       |       +--- state
       |
       +--- skills
               |
               +--- C
               +--- Python
               +--- JavaScript
```

### Advantages

- Related data can be retrieved together.
- Fewer separate queries in common access patterns.
- Single-document atomic updates.
- Useful for bounded related data.

### Disadvantages

- Document may grow significantly.
- Repeated data can create update inconsistencies.
- Unbounded arrays can become problematic.
- MongoDB has a maximum BSON document size of 16 MiB.

## 9.2 Referencing

Referencing means storing another document's identifier.

Example:

Student:

```javascript
{
    _id: ObjectId("507f1f77bcf86cd799439011"),
    name: "Aman",
    branch: "CSE"
}
```

Enrollment:

```javascript
{
    studentId: ObjectId("507f1f77bcf86cd799439011"),
    courseCode: "CSE301"
}
```

Visualisation:

```text
STUDENTS COLLECTION
       |
       +--- Student Document
                 |
                 | ObjectId
                 |
                 v
ENROLLMENTS COLLECTION
       |
       +--- Enrollment Document
```

### Advantages

- Reduces repeated large data.
- Supports relationships across collections.
- Useful for independently managed entities.
- Avoids oversized parent documents.

### Disadvantages

- Additional queries may be needed.
- Application may need to maintain reference integrity.
- Some operations become more complicated.

## 9.3 When Should You Use Which?

| Situation | Commonly Suitable Approach |
|---|---|
| Small address inside student | Embedding |
| Bounded list of skills | Embedding |
| Large independently managed course catalogue | Referencing |
| Many students enrolled in one course | Referencing or dedicated relationship collection |
| Frequently updated shared teacher profile | Referencing |
| Small related settings object | Embedding |

🧠 **Golden rule:** Design around application access patterns, not simply around the shape of real-world relationships.

MongoDB references do not automatically enforce relational foreign-key constraints.

---

# 10. 📐 Data Modelling Patterns

MongoDB applications often use recognised data modelling patterns.

## 10.1 Extended Reference Pattern

Frequently accessed information can be copied into another document to reduce repeated lookups.

Example:

```javascript
{
    studentId: ObjectId("507f1f77bcf86cd799439011"),
    studentName: "Aman Singh",
    courseCode: "CSE301",
    status: "active"
}
```

Student name is duplicated intentionally.

But if the original student name changes, duplicated values may also need updating.

## 10.2 Subset Pattern

Store frequently used subset information in one document while keeping larger details elsewhere.

Useful when a document contains lots of information but most requests need only a small portion.

## 10.3 Bucket Pattern

Useful for time-series or repeated measurements.

Instead of one document per tiny event, related events can be grouped into bounded buckets.

Example:

```javascript
{
    deviceId: "device-01",
    date: ISODate("2026-12-21T00:00:00Z"),
    readings: [
        {
            time: ISODate("2026-12-21T00:00:00Z"),
            temperature: 28.5
        },
        {
            time: ISODate("2026-12-21T00:01:00Z"),
            temperature: 28.7
        }
    ]
}
```

Bucket size should be controlled.

## 10.4 Computed Pattern

Frequently required calculations can be precomputed and stored.

Example:

```javascript
{
    courseCode: "CSE301",
    totalStudents: 120,
    averageScore: 78.5
}
```

Instead of calculating the same expensive aggregation for every request, an application can maintain a computed summary.

But summary consistency must be managed.

## 10.5 Schema Versioning Pattern

Useful when documents evolve over time.

Example:

Old document:

```javascript
{
    name: "Aman",
    branch: "CSE"
}
```

New document:

```javascript
{
    schemaVersion: 2,
    name: "Aman",
    academic: {
        branch: "CSE",
        semester: 3
    }
}
```

Application code can handle multiple versions during gradual migrations.

---

# 11. 🧰 Collection Options and Administration

MongoDB collections can have different configurations.

## 11.1 Inspect Collections

```javascript
show collections
```

Collection statistics:

```javascript
db.students.stats()
```

Collection information:

```javascript
db.getCollectionInfos()
```

## 11.2 Capped Collections

Capped collections have a fixed maximum size or document count.

When configured limits are reached, older records can be overwritten as new records are inserted.

Example:

```javascript
db.createCollection("event_logs", {
    capped: true,
    size: 10485760,
    max: 10000
})
```

This configures a capped collection with an approximate maximum storage size of 10 MiB and a document-count limit.

Useful for bounded log-like workloads.

⚠️ Capped collections have specific restrictions and are not a universal replacement for log retention systems.

## 11.3 Time-Series Collections

MongoDB supports specialised time-series collections for measurements associated with time.

Example:

```javascript
db.createCollection("sensor_data", {
    timeseries: {
        timeField: "timestamp",
        metaField: "metadata",
        granularity: "minutes"
    }
})
```

Insert:

```javascript
db.sensor_data.insertOne({
    timestamp: new Date(),
    metadata: {
        deviceId: "sensor-01",
        location: "lab"
    },
    temperature: 28.5
})
```

Useful for:

- IoT.
- Device telemetry.
- Environmental measurements.
- Application metrics.

⚠️ Time-series collection behaviour and supported options depend on MongoDB version.

---

# 12. 📇 Index Implementation

Now comes another important engineering concept. 🔥

Imagine your collection has 10 lakh student documents.

You want to find:

```javascript
db.students.find({
    email: "aman@example.test"
})
```

Without a suitable index, MongoDB may need to examine many documents.

This is similar to searching for a student's name in a book without an index.

## 12.1 What Is an Index?

An index is an additional data structure that helps MongoDB locate documents efficiently.

```text
              STUDENTS COLLECTION
                       |
             Millions of Documents
                       |
                       v
                 EMAIL INDEX
                       |
             +---------+---------+
             |         |         |
          Email A   Email B   Email C
             |         |         |
             v         v         v
          Document  Document  Document
```

MongoDB indexes commonly use B-tree-based structures.

## 12.2 Create an Index

```javascript
db.students.createIndex({
    email: 1
})
```

`1` means ascending index order.

For descending:

```javascript
db.students.createIndex({
    semester: -1
})
```

## 12.3 Unique Index

If every student must have a unique email:

```javascript
db.students.createIndex(
    { email: 1 },
    { unique: true }
)
```

⚠️ Existing duplicate values can prevent creation of a unique index.

Also remember that unique-index behaviour involving missing and null values requires careful schema design.

## 12.4 Compound Index

Imagine users frequently search students by branch and semester.

Create:

```javascript
db.students.createIndex({
    branch: 1,
    semester: 1
})
```

This is a compound index.

It indexes multiple fields together.

### Compound Index Order

The order of fields matters.

For an index:

```javascript
{
    branch: 1,
    semester: 1
}
```

The index is generally useful for queries involving:

- `branch`
- `branch` and `semester`

It is not automatically equally useful for a query filtering only on `semester`.

🧠 This is related to the compound index prefix principle.

## 12.5 Partial Index

A partial index indexes only documents matching a filter.

Example:

```javascript
db.students.createIndex(
    { email: 1 },
    {
        partialFilterExpression: {
            active: true
        }
    }
)
```

Useful when only a subset of documents needs frequent indexing.

## 12.6 TTL Index

TTL means Time To Live.

MongoDB can automatically remove documents after a configured time period.

Example:

```javascript
db.sessions.createIndex(
    { expiresAt: 1 },
    { expireAfterSeconds: 0 }
)
```

Example document:

```javascript
{
    userId: "user-001",
    expiresAt: ISODate("2026-12-22T10:00:00Z")
}
```

MongoDB's TTL background process removes expired documents asynchronously.

⚠️ Expiration is not guaranteed to happen at the exact timestamp.

Do not use TTL deletion as a precise real-time scheduling mechanism.

## 12.7 List Indexes

```javascript
db.students.getIndexes()
```

## 12.8 Drop an Index

```javascript
db.students.dropIndex("email_1")
```

Be careful before removing production indexes.

---

# 13. 🔍 Verify Index Usage

Creating an index does not guarantee every query uses it.

We need to inspect query execution.

```javascript
db.students.find({
    email: "aman@example.test"
}).explain("executionStats")
```

Important fields:

| Field | Meaning |
|---|---|
| `nReturned` | Number of documents returned |
| `totalDocsExamined` | Number of documents examined |
| `totalKeysExamined` | Number of index keys examined |
| `executionTimeMillis` | Reported execution time |

Possible stages:

- `COLLSCAN`: Collection scan.
- `IXSCAN`: Index scan.
- `FETCH`: Retrieve full documents.

Example interpretation:

```text
COLLSCAN
   |
   v
Many documents examined
   |
   v
Matching documents returned
```

Versus:

```text
IXSCAN
   |
   v
Relevant index entries located
   |
   v
Matching documents retrieved
```

⚠️ `COLLSCAN` is not automatically bad. For small collections or queries returning a large proportion of documents, a collection scan may be the better plan.

---

# 14. 🧪 Practical Lab — Build the University Database

Now we combine the concepts into a real implementation. 🏗️

## Step 01 — Create Database

```javascript
use university_db
```

## Step 02 — Create Collections

```javascript
db.createCollection("students")
db.createCollection("courses")
db.createCollection("teachers")
db.createCollection("enrollments")
```

## Step 03 — Insert Students

```javascript
db.students.insertMany([
    {
        name: "Aman Singh",
        email: "aman@example.test",
        branch: "CSE",
        semester: 3,
        skills: ["C", "Python"],
        active: true
    },
    {
        name: "Rahul Sharma",
        email: "rahul@example.test",
        branch: "ECE",
        semester: 4,
        skills: ["C", "MATLAB"],
        active: true
    },
    {
        name: "Priya Verma",
        email: "priya@example.test",
        branch: "CSE",
        semester: 3,
        skills: ["Java", "Python"],
        active: true
    }
])
```

## Step 04 — Insert Courses

```javascript
db.courses.insertMany([
    {
        code: "CSE301",
        title: "Data Structures",
        credits: 4
    },
    {
        code: "CSE302",
        title: "Database Management Systems",
        credits: 4
    }
])
```

## Step 05 — Add Schema Validation

```javascript
db.runCommand({
    collMod: "students",
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: [
                "name",
                "email",
                "branch",
                "semester"
            ],
            properties: {
                name: {
                    bsonType: "string"
                },
                email: {
                    bsonType: "string"
                },
                branch: {
                    bsonType: "string"
                },
                semester: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 8
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
})
```

## Step 06 — Create Indexes

```javascript
db.students.createIndex(
    { email: 1 },
    { unique: true }
)

db.students.createIndex({
    branch: 1,
    semester: 1
})
```

## Step 07 — Verify Indexes

```javascript
db.students.getIndexes()
```

## Step 08 — Verify Query Plan

```javascript
db.students.find({
    email: "aman@example.test"
}).explain("executionStats")
```

## Step 09 — Inspect Collection

```javascript
db.students.stats()
```

🎉 Congratulations! You have implemented a basic structured MongoDB database with validation and indexing.

---

# 15. 🏢 Industry Scenario — DHritii Learning Platform

Let's design a realistic learning platform data model.

## Requirements

The platform needs:

- Student profiles.
- Courses.
- Lessons.
- Enrollments.
- Learning progress.
- Assessment results.

## Proposed Data Architecture

```text
                  DHritii Learning
                         |
           +-------------+-------------+
           |             |             |
           v             v             v
        STUDENTS       COURSES       LESSONS
           |             |             |
           +-------------+-------------+
                         |
                         v
                    ENROLLMENTS
                         |
                         v
                  LEARNING PROGRESS
                         |
                         v
                  ASSESSMENT RESULTS
```

## Example Student Document

```javascript
{
    _id: ObjectId("507f1f77bcf86cd799439011"),
    name: "Aman Singh",
    email: "aman@example.test",
    profile: {
        branch: "CSE",
        semester: 3
    },
    preferences: {
        language: "English",
        learningMode: "interactive"
    },
    skills: [
        "C",
        "Python",
        "Data Structures"
    ],
    createdAt: new Date()
}
```

## Example Course Document

```javascript
{
    code: "DBMS-101",
    title: "Database Engineering",
    level: "Beginner",
    modules: [
        {
            moduleId: "M01",
            title: "Database Foundations"
        },
        {
            moduleId: "M02",
            title: "Data Modelling"
        }
    ]
}
```

## Example Progress Document

```javascript
{
    studentId: ObjectId("507f1f77bcf86cd799439011"),
    courseCode: "DBMS-101",
    completedLessons: [
        "L01",
        "L02"
    ],
    currentLesson: "L03",
    completionPercentage: 40,
    updatedAt: new Date()
}
```

### Engineering Decisions

| Requirement | Design Decision |
|---|---|
| Student profile | Separate student document |
| Course catalogue | Separate collection |
| Course modules | Embed if bounded and commonly retrieved together |
| Student progress | Separate progress collection |
| Student-course relationship | Enrollment collection |
| Student email lookup | Unique index |
| Branch and semester filtering | Compound index |
| Required student fields | Schema validation |

### Why Not Store Everything in One Document?

Because the system may eventually contain:

- Hundreds of courses.
- Thousands of students.
- Large learning histories.
- Many assessment attempts.
- Frequently updated progress records.

A single giant document can create unbounded growth, update contention and the 16 MiB BSON document-size limit.

The design must match real access patterns and data growth.

---

# 16. ⚠️ Common Engineering Mistakes

| Mistake | Why It Is Problematic | Better Approach |
|---|---|---|
| Treating flexible schema as no schema | Inconsistent documents | Use validation |
| Embedding unlimited arrays | Document growth | Bounded arrays or references |
| Creating too many indexes | Slower writes and more storage | Index real query patterns |
| Ignoring index field order | Poor index utilisation | Design compound indexes deliberately |
| Using random document structures | Difficult maintenance | Define document conventions |
| Duplicating data without a consistency strategy | Stale information | Define update ownership |
| Treating references as foreign keys | No automatic relational enforcement | Validate references in application logic |
| Using ObjectId as a secret | Security risk | Use proper authentication tokens |
| Assuming TTL is immediate | Timing inaccuracies | Use TTL only for eventual expiration |
| Storing money as an unsuitable floating-point value | Precision problems | Consider Decimal128 |

---

# 17. 🎓 AKTU Examination Preparation

## Short Answer Questions

**Q1. Define a MongoDB collection.**

A collection is a logical group of MongoDB documents, similar in purpose to a relational database table but with a flexible document structure.

**Q2. What is BSON?**

BSON is a binary-encoded document representation used by MongoDB that supports additional types beyond ordinary JSON.

**Q3. What is ObjectId?**

ObjectId is a 12-byte BSON identifier commonly used as the default `_id` value.

**Q4. What is schema validation?**

Schema validation enforces specified document rules when documents are inserted or updated.

**Q5. What is embedding?**

Embedding stores related information inside the same MongoDB document.

**Q6. What is referencing?**

Referencing stores identifiers that point to related documents, usually in another collection.

**Q7. What is an index?**

An index is an additional data structure that helps MongoDB locate documents efficiently.

## Long Answer Questions

1. Explain MongoDB database, collection and document architecture.
2. Differentiate JSON and BSON.
3. Explain ObjectId structure and its significance.
4. Explain schema validation with an example.
5. Compare embedding and referencing.
6. Explain MongoDB indexing and compound indexes.
7. Discuss MongoDB data modelling patterns.

## GATE-Style Questions

**Question 1:** Which BSON type is commonly used for MongoDB's automatically generated document identifier?

A. String  
B. ObjectId  
C. Boolean  
D. Date  

**Answer:** B — ObjectId.

**Question 2:** What is the maximum BSON document size in MongoDB?

A. 1 MiB  
B. 8 MiB  
C. 16 MiB  
D. 64 MiB  

**Answer:** C — 16 MiB.

**Question 3:** Which approach stores related information inside the same document?

A. Referencing  
B. Embedding  
C. Sharding  
D. Replication  

**Answer:** B — Embedding.

**Question 4:** Which index supports enforcing uniqueness of a field?

A. Unique index  
B. TTL index  
C. Text index  
D. Hashed index  

**Answer:** A — Unique index.

---

# 18. 🧠 Brain Training — Think Like an Engineer

Try these scenarios without looking at the answers. 😎

### Scenario 01 — Student Profile

A student has:

- Name.
- Email.
- Address.
- Five skills.
- Semester.

Would you embed the address and skills or store them separately?

**Expected direction:** Embedding is reasonable because these are bounded, closely related profile attributes.

### Scenario 02 — Course Enrollments

One course has thousands of enrolled students.

Should you store an unlimited student array inside the course document?

**Expected direction:** Avoid an unbounded array. Consider a dedicated enrollment collection.

### Scenario 03 — Slow Email Search

Your application frequently searches students by email.

What would you investigate?

**Expected direction:** Query plan, index presence, uniqueness requirements, selectivity and actual execution statistics.

### Scenario 04 — Inconsistent Data

Some student documents have `semester` as a string, while others have it as an integer.

What should you do?

**Expected direction:** Define a consistent BSON type, audit existing documents and introduce validation with a suitable migration strategy.

### Scenario 05 — Data Duplication

You copied a student's name into 100 enrollment documents.

Now the student changes their name.

What happens?

**Expected direction:** You need an explicit consistency strategy. Consider whether the duplicated field is necessary, how updates propagate, and whether a reference-based design is more appropriate.

---

# 19. 🏆 Module Completion Checklist

You should now be able to:

- [ ] Create and select MongoDB databases.
- [ ] Create and manage collections.
- [ ] Explain collections versus relational tables.
- [ ] Explain BSON and its supported types.
- [ ] Understand ObjectId.
- [ ] Implement structured documents.
- [ ] Explain flexible schemas.
- [ ] Create schema validation rules.
- [ ] Apply embedding and referencing.
- [ ] Understand common data modelling patterns.
- [ ] Create capped and time-series collections.
- [ ] Create unique indexes.
- [ ] Create compound indexes.
- [ ] Understand partial and TTL indexes.
- [ ] Inspect query execution plans.
- [ ] Design a practical multi-collection application database.
- [ ] Explain the trade-offs behind your design decisions.

### Evidence of Mastery

Keep these items in your engineering notebook:

1. Database and collection creation commands. 📘
2. Sample BSON documents. 🧬
3. Schema validation definitions. 🛡️
4. Embedding-versus-referencing decision notes. 🧠
5. Index definitions. 📇
6. Query execution plans. 🔍
7. DHritii data-model design. 🚀

---

# 20. 🚀 Knowledge Bridge — Module 04

Congratulations! 🥹🔥

You can now design and implement MongoDB's core data structures.

But a database becomes truly useful when an application can interact with it reliably.

Next, we will connect the database to application logic.

## Module 04 — CRUD, Query Engineering, Aggregation, Application Integration and Transactions

We will engineer:

- Insert, find, update and delete.
- Filtering and projection.
- Sorting and pagination.
- Advanced query operators.
- Aggregation pipeline.
- `$match`, `$group`, `$project`, `$lookup`.
- Application integration using Python and Node.js.
- Transactions and session management.
- Error handling.
- Reliable database access.
- Practical backend integration.

```text
MODULE 01
Environment Setup
       |
       v
MODULE 02
Administration & Security
       |
       v
MODULE 03
Database & Data Structures
       |
       v
MODULE 04
CRUD + Aggregation + Transactions
       |
       v
MODULE 05
Testing + Performance + Deployment
```

😎 **Final engineering lesson:** A good database engineer doesn't just ask, "Where should I store this data?"

They ask:

- How will the application access it? 🧠
- How will it grow? 📈
- How will it remain consistent? 🛡️
- How will queries perform? ⚡
- How will the system evolve without breaking existing users? 🚀

**That's database engineering, bhai — data ko store karna easy hai, data ko intelligently engineer karna real skill hai!** 🥹🔥
