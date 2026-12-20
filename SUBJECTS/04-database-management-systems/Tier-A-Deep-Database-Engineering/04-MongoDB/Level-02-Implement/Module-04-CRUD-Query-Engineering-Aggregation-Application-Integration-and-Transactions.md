# 🍃 MongoDB L2 — Module 04
# CRUD, Query Engineering, Aggregation, Application Integration and Transactions 🚀

> 🎯 **Mission:** MongoDB ko real applications ke saath integrate karna, efficient queries likhna, aggregation pipelines build karna aur transaction-safe database operations implement karna. 🧠

---

# 1. 🧠 First Understand: What Are We Building?

Imagine karo tum ek online learning platform develop kar rahe ho. 🎓

Platform mein students:

- Register karenge. 👨‍🎓
- Courses explore karenge. 📚
- Lessons complete karenge. ✅
- Assignments submit karenge. 📝
- Progress track karenge. 📊

Ab socho, in activities ko database mein kaise manage karenge? 🤔

Yahi Module 04 ka main purpose hai. 🔥

## 1.1 Application and Database Architecture

```text
             👨‍🎓 STUDENT
                  |
                  v
             FRONTEND UI
                  |
                  v
              BACKEND API
                  |
             APPLICATION LOGIC
                  |
                  v
            DATABASE DRIVER
                  |
                  v
            MONGODB SERVER
                  |
          +-------+-------+
          |       |       |
          v       v       v
       STUDENTS COURSES PROGRESS
       COLLECTIONS AND DOCUMENTS
```

🧠 Understand the responsibility of each component:

| Component | Responsibility |
|---|---|
| Frontend | User interface |
| Backend | Business logic |
| Driver | Application-to-database communication |
| MongoDB | Persistent data management |
| Collections | Organised document storage |
| Documents | Actual stored records |

**Important:** Frontend ko directly database credentials dene ke bajay backend ke through database access karna generally safer architecture hai. 🔐

---

# 2. 🔄 CRUD — The Four Basic Database Operations

CRUD stands for:

- **C — Create** ➕
- **R — Read** 👀
- **U — Update** ✏️
- **D — Delete** 🗑️

Imagine ek student management application hai. 🎓

Student register hota hai → Create.

Student profile open karta hai → Read.

Student semester information change karta hai → Update.

Student account permanently remove hota hai → Delete.

```text
                  CRUD
                    |
        +-----------+-----------+
        |           |           |
      CREATE       READ       UPDATE       DELETE
        |           |           |            |
      Insert      Find       Modify       Remove
        |           |           |            |
        +-----------+-----------+------------+
                    |
                DATABASE
```

Let's implement all four operations. 🛠️

---

# 3. ➕ CREATE — Insert Documents

MongoDB mein documents insert karne ke liye:

- `insertOne()`
- `insertMany()`

## 3.1 Insert One Document

```javascript
use university_db

db.students.insertOne({
    name: "Aman Singh",
    email: "aman@example.test",
    branch: "CSE",
    semester: 3,
    active: true
})
```

Successful insertion par MongoDB acknowledgement aur inserted identifier return karta hai. ✅

Conceptually:

```text
APPLICATION
     |
     | insertOne(document)
     v
MONGODB
     |
     v
VALIDATION
     |
     v
STORAGE
     |
     v
INSERTED DOCUMENT
```

## 3.2 Insert Multiple Documents

```javascript
db.students.insertMany([
    {
        name: "Rahul",
        email: "rahul@example.test",
        branch: "ECE",
        semester: 4
    },
    {
        name: "Priya",
        email: "priya@example.test",
        branch: "CSE",
        semester: 3
    },
    {
        name: "Neha",
        email: "neha@example.test",
        branch: "IT",
        semester: 2
    }
])
```

`insertMany()` multiple documents insert karta hai.

## 3.3 Ordered vs Unordered Inserts

MongoDB supports ordered and unordered bulk insert behaviour.

### Ordered

```javascript
db.students.insertMany(
    [
        {
            name: "Student A",
            email: "a@example.test"
        },
        {
            name: "Student B",
            email: "b@example.test"
        }
    ],
    {
        ordered: true
    }
)
```

Ordered mode mein error aane par subsequent operations stop ho sakte hain.

### Unordered

```javascript
db.students.insertMany(
    [
        {
            name: "Student C",
            email: "c@example.test"
        },
        {
            name: "Student D",
            email: "d@example.test"
        }
    ],
    {
        ordered: false
    }
)
```

Unordered mode mein MongoDB remaining operations attempt kar sakta hai even if an individual operation fails.

⚠️ Exact outcome depends on validation, duplicate keys, write errors and operation ordering.

---

# 4. 👀 READ — Retrieve Documents

Ab database se information retrieve karna seekhte hain. 🔍

Main methods:

- `find()`
- `findOne()`

## 4.1 Find All Documents

```javascript
db.students.find()
```

Ye collection ke matching documents return karta hai.

## 4.2 Find One Document

```javascript
db.students.findOne({
    name: "Aman Singh"
})
```

First matching document return hota hai.

## 4.3 Filter Documents

Imagine humein sirf CSE students chahiye.

```javascript
db.students.find({
    branch: "CSE"
})
```

Sirf semester 3 students:

```javascript
db.students.find({
    semester: 3
})
```

Multiple conditions:

```javascript
db.students.find({
    branch: "CSE",
    semester: 3
})
```

By default, different filter fields ke beech AND semantics apply hoti hain.

Meaning:

```text
branch = CSE
        AND
semester = 3
```

## 4.4 Comparison Operators

MongoDB comparison operators:

| Operator | Meaning |
|---|---|
| `$eq` | Equal |
| `$ne` | Not equal |
| `$gt` | Greater than |
| `$gte` | Greater than or equal |
| `$lt` | Less than |
| `$lte` | Less than or equal |
| `$in` | Matches values in a list |
| `$nin` | Does not match values in a list |

### Greater Than

```javascript
db.students.find({
    semester: {
        $gt: 3
    }
})
```

### Greater Than or Equal

```javascript
db.students.find({
    semester: {
        $gte: 3
    }
})
```

### In Operator

```javascript
db.students.find({
    branch: {
        $in: ["CSE", "ECE"]
    }
})
```

### Not Equal

```javascript
db.students.find({
    branch: {
        $ne: "CSE"
    }
})
```

⚠️ `$ne` can also match documents where the field is missing, so missing-field semantics should be considered.

---

# 5. 🧠 Logical Query Operators

Sometimes a query requires multiple logical conditions.

MongoDB supports:

- `$and`
- `$or`
- `$not`
- `$nor`

## 5.1 AND

```javascript
db.students.find({
    $and: [
        {
            branch: "CSE"
        },
        {
            semester: 3
        }
    ]
})
```

Both conditions must match.

## 5.2 OR

```javascript
db.students.find({
    $or: [
        {
            branch: "CSE"
        },
        {
            branch: "ECE"
        }
    ]
})
```

At least one condition must match.

## 5.3 NOR

```javascript
db.students.find({
    $nor: [
        {
            branch: "CSE"
        },
        {
            semester: 3
        }
    ]
})
```

Neither condition should match.

## 5.4 NOT

```javascript
db.students.find({
    semester: {
        $not: {
            $gt: 3
        }
    }
})
```

`$not` operator condition ke result ko negate karta hai.

🧠 **Remember:** MongoDB logical operators are useful when application requirements contain multiple business conditions.

---

# 6. 🎯 Projection — Retrieve Only Required Fields

Imagine student document contains 30 fields.

Lekin application ko sirf name aur email chahiye.

Kya poora document retrieve karna necessary hai? 🤔

No!

Use projection.

```javascript
db.students.find(
    {},
    {
        name: 1,
        email: 1
    }
)
```

Meaning:

- `name: 1` → Include name.
- `email: 1` → Include email.

By default `_id` bhi include hota hai.

Exclude `_id`:

```javascript
db.students.find(
    {},
    {
        _id: 0,
        name: 1,
        email: 1
    }
)
```

## Inclusion vs Exclusion

| Projection | Meaning |
|---|---|
| `name: 1` | Include field |
| `name: 0` | Exclude field |

⚠️ Generally, inclusion and exclusion cannot be mixed in one projection, except for the special `_id` field.

---

# 7. ↕️ Sorting, Limiting and Pagination

Imagine dashboard par 10,000 students hain.

Tumhe sirf latest 10 students dikhane hain.

Yahan sorting and pagination useful hai. 📊

## 7.1 Sort

Ascending:

```javascript
db.students.find().sort({
    name: 1
})
```

Descending:

```javascript
db.students.find().sort({
    semester: -1
})
```

## 7.2 Limit

```javascript
db.students.find().limit(10)
```

Maximum 10 results return karega.

## 7.3 Skip

```javascript
db.students.find().skip(10)
```

First 10 matching results skip karega.

## 7.4 Pagination

```javascript
db.students.find()
    .sort({ _id: 1 })
    .skip(0)
    .limit(10)
```

Second page:

```javascript
db.students.find()
    .sort({ _id: 1 })
    .skip(10)
    .limit(10)
```

### Pagination Visualisation

```text
DATABASE RESULTS
--------------------------------
1  2  3  4  5  6  7  8  9  10
11 12 13 14 15 16 17 18 19 20
21 22 23 24 25 26 27 28 29 30
--------------------------------

PAGE 1 -> 1 to 10
PAGE 2 -> 11 to 20
PAGE 3 -> 21 to 30
```

⚠️ Large offsets with `skip()` can become inefficient.

For large datasets, consider range-based or cursor-based pagination using an indexed, stable sort key.

---

# 8. ✏️ UPDATE — Modify Existing Documents

MongoDB supports:

- `updateOne()`
- `updateMany()`
- `replaceOne()`

## 8.1 Update One Document

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $set: {
            semester: 4
        }
    }
)
```

`$set` field ko create ya update karta hai.

## 8.2 Update Multiple Documents

```javascript
db.students.updateMany(
    {
        branch: "CSE"
    },
    {
        $set: {
            active: true
        }
    }
)
```

All matching documents update ho sakte hain.

## 8.3 Important Update Operators

| Operator | Purpose |
|---|---|
| `$set` | Set field |
| `$unset` | Remove field |
| `$inc` | Increment numeric value |
| `$mul` | Multiply numeric value |
| `$min` | Set if new value is smaller |
| `$max` | Set if new value is larger |
| `$rename` | Rename field |
| `$push` | Add array element |
| `$addToSet` | Add unique array element |
| `$pull` | Remove matching array elements |
| `$pop` | Remove first or last array element |

### `$inc`

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $inc: {
            semester: 1
        }
    }
)
```

### `$unset`

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $unset: {
            temporaryField: ""
        }
    }
)
```

### `$push`

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $push: {
            skills: "MongoDB"
        }
    }
)
```

### `$addToSet`

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $addToSet: {
            skills: "Python"
        }
    }
)
```

If value already exists, `$addToSet` does not add another identical value.

### `$pull`

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $pull: {
            skills: "C"
        }
    }
)
```

---

# 9. 🔁 Replace vs Update

Ye dono operations similar lagte hain, but important difference hai. 🧠

## Update

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $set: {
            semester: 5
        }
    }
)
```

Only selected fields change.

## Replace

```javascript
db.students.replaceOne(
    {
        email: "aman@example.test"
    },
    {
        name: "Aman Singh",
        email: "aman@example.test",
        branch: "CSE",
        semester: 5
    }
)
```

Existing document ke fields replace ho jaate hain, with the replacement document, while `_id` is preserved if the replacement omits it.

⚠️ Replacement document mein omitted fields remove ho sakte hain.

Use replacement carefully.

---

# 10. 🗑️ DELETE — Remove Documents

MongoDB supports:

- `deleteOne()`
- `deleteMany()`

## 10.1 Delete One

```javascript
db.students.deleteOne({
    email: "aman@example.test"
})
```

## 10.2 Delete Many

```javascript
db.students.deleteMany({
    active: false
})
```

All matching inactive students delete ho sakte hain.

## 10.3 Delete Everything — Dangerous!

```javascript
db.students.deleteMany({})
```

Ye collection ke all documents delete kar sakta hai.

Collection structure remains, but data is removed.

🚨 Production mein destructive commands execute karne se pehle filters, environment, backup aur approvals verify karo.

---

# 11. ⚡ Upsert — Update or Insert

Ab ek useful operation samjho.

Imagine student record already exists toh update karo.

Agar exist nahi karta toh new record insert karo.

Is operation ko upsert kehte hain.

```javascript
db.students.updateOne(
    {
        email: "newstudent@example.test"
    },
    {
        $set: {
            name: "New Student",
            branch: "CSE",
            semester: 1
        }
    },
    {
        upsert: true
    }
)
```

### Visualise

```text
             UPDATE REQUEST
                   |
                   v
             SEARCH RECORD
                   |
             +-----+-----+
             |           |
           FOUND       NOT FOUND
             |           |
             v           v
          UPDATE       INSERT
             |           |
             +-----+-----+
                   |
                   v
              FINAL RECORD
```

Useful for:

- Synchronisation.
- User profile updates.
- Configuration records.
- Idempotent write patterns.

⚠️ A suitable unique key or unique index is important when multiple concurrent requests may upsert the same logical record.

---

# 12. 🧮 Aggregation Pipeline — MongoDB's Data Processing Engine

Ab hum CRUD se next level par jaate hain. 🔥

Imagine university ke paas 10,000 students hain.

Management asks:

- How many students are in each branch?
- What is the average semester-wise score?
- Which course has the highest enrollment?
- How many students completed each course?

Simple `find()` alone is not enough for these analytical tasks.

MongoDB aggregation pipeline helps process and transform documents.

## 12.1 What Is Aggregation?

Aggregation means multiple documents process karke calculated or transformed output generate karna.

Think of it like a factory conveyor belt. 🏭

```text
       RAW DOCUMENTS
              |
              v
          $match
         FILTERING
              |
              v
          $group
        CALCULATION
              |
              v
         $project
       FIELD SELECTION
              |
              v
          $sort
         ORDERING
              |
              v
        FINAL RESULT
```

Each stage receives documents from the previous stage and produces documents for the next stage.

## 12.2 `$match` — Filter Documents

```javascript
db.students.aggregate([
    {
        $match: {
            branch: "CSE"
        }
    }
])
```

Only CSE students proceed to the next stage.

## 12.3 `$group` — Group and Calculate

Imagine we want student count by branch.

```javascript
db.students.aggregate([
    {
        $group: {
            _id: "$branch",
            totalStudents: {
                $sum: 1
            }
        }
    }
])
```

Possible illustrative output:

```javascript
[
    {
        _id: "CSE",
        totalStudents: 120
    },
    {
        _id: "ECE",
        totalStudents: 80
    }
]
```

Numbers above are illustrative, not actual measurements.

### Understand `$sum: 1`

Each document contributes 1 to its group's count.

```text
CSE STUDENTS
   |
   +--- Student A -> 1
   +--- Student B -> 1
   +--- Student C -> 1
   |
   v
TOTAL = 3
```

## 12.4 `$avg` — Average

```javascript
db.students.aggregate([
    {
        $group: {
            _id: "$branch",
            averageSemester: {
                $avg: "$semester"
            }
        }
    }
])
```

## 12.5 `$min` and `$max`

```javascript
db.students.aggregate([
    {
        $group: {
            _id: "$branch",
            minimumSemester: {
                $min: "$semester"
            },
            maximumSemester: {
                $max: "$semester"
            }
        }
    }
])
```

## 12.6 `$project` — Transform Output

```javascript
db.students.aggregate([
    {
        $project: {
            _id: 0,
            studentName: "$name",
            department: "$branch",
            semester: 1
        }
    }
])
```

## 12.7 `$sort`

```javascript
db.students.aggregate([
    {
        $sort: {
            semester: -1
        }
    }
])
```

## 12.8 `$limit`

```javascript
db.students.aggregate([
    {
        $sort: {
            semester: -1
        }
    },
    {
        $limit: 5
    }
])
```

## 12.9 `$count`

```javascript
db.students.aggregate([
    {
        $match: {
            branch: "CSE"
        }
    },
    {
        $count: "totalCSEStudents"
    }
])
```

---

# 13. 🔗 `$lookup` — Join Collections

MongoDB document databases often use embedding and referencing.

But sometimes information across multiple collections needs to be combined.

`$lookup` helps perform a left outer join-like operation in aggregation pipelines.

Imagine:

**students collection**

```javascript
{
    _id: 101,
    name: "Aman"
}
```

**enrollments collection**

```javascript
{
    studentId: 101,
    courseCode: "CSE301"
}
```

Now combine them:

```javascript
db.students.aggregate([
    {
        $lookup: {
            from: "enrollments",
            localField: "_id",
            foreignField: "studentId",
            as: "enrollmentDetails"
        }
    }
])
```

Conceptual result:

```javascript
{
    _id: 101,
    name: "Aman",
    enrollmentDetails: [
        {
            studentId: 101,
            courseCode: "CSE301"
        }
    ]
}
```

⚠️ Both join fields must use compatible BSON values. A string `"101"` and an integer `101` are not equivalent join keys.

## 13.1 `$unwind`

Suppose enrollmentDetails contains an array.

`$unwind` can turn each array element into an individual pipeline document.

```javascript
db.students.aggregate([
    {
        $lookup: {
            from: "enrollments",
            localField: "_id",
            foreignField: "studentId",
            as: "enrollmentDetails"
        }
    },
    {
        $unwind: "$enrollmentDetails"
    }
])
```

This is useful when each joined record should be processed separately.

---

# 14. 🧠 Important Aggregation Stages

| Stage | Purpose |
|---|---|
| `$match` | Filter documents |
| `$project` | Select or transform fields |
| `$group` | Group and calculate |
| `$sort` | Sort documents |
| `$limit` | Limit results |
| `$skip` | Skip results |
| `$count` | Count documents |
| `$lookup` | Join collection data |
| `$unwind` | Expand array elements |
| `$addFields` | Add or modify computed fields |
| `$set` | Add or modify fields |
| `$unset` | Remove fields |
| `$facet` | Run multiple sub-pipelines |
| `$bucket` | Group values into ranges |
| `$merge` | Write pipeline results to a collection |
| `$out` | Write results to an output collection |

🧠 Aggregation pipelines are powerful, but large or expensive pipelines need proper indexing and performance analysis.

---

# 15. 🧪 Real Aggregation Engineering Labs

## Lab 01 — Count Students by Branch

```javascript
db.students.aggregate([
    {
        $group: {
            _id: "$branch",
            count: {
                $sum: 1
            }
        }
    },
    {
        $sort: {
            count: -1
        }
    }
])
```

## Lab 02 — Average Semester by Branch

```javascript
db.students.aggregate([
    {
        $group: {
            _id: "$branch",
            averageSemester: {
                $avg: "$semester"
            }
        }
    }
])
```

## Lab 03 — Active CSE Students

```javascript
db.students.aggregate([
    {
        $match: {
            branch: "CSE",
            active: true
        }
    },
    {
        $project: {
            _id: 0,
            name: 1,
            semester: 1
        }
    }
])
```

## Lab 04 — Highest Semester Students

```javascript
db.students.aggregate([
    {
        $sort: {
            semester: -1
        }
    },
    {
        $limit: 5
    }
])
```

## Lab 05 — Add a Computed Field

```javascript
db.students.aggregate([
    {
        $addFields: {
            studentStatus: {
                $cond: [
                    {
                        $gte: ["$semester", 6]
                    },
                    "Senior",
                    "Junior"
                ]
            }
        }
    }
])
```

---

# 16. 🔌 Application Integration — Python + MongoDB

Ab actual backend development start karte hain. 😎

MongoDB Python driver is commonly known as **PyMongo**.

## 16.1 Install PyMongo

```bash
python -m pip install pymongo
```

## 16.2 Create a Project

```text
mongodb_python_app/
│
├── app.py
├── database.py
├── student_service.py
├── requirements.txt
└── .env
```

## 16.3 Database Connection

Create `database.py`:

```python
import os
from pymongo import MongoClient

MONGODB_URI = os.environ["MONGODB_URI"]

client = MongoClient(
    MONGODB_URI,
    serverSelectionTimeoutMS=5000
)

client.admin.command("ping")

database = client["university_db"]

students = database["students"]
```

Understand:

- `MongoClient()` creates a reusable client.
- `ping` checks connectivity.
- `client["university_db"]` selects a database.
- `database["students"]` selects a collection.

🧠 **Important:** MongoDB clients manage connection pools. Reuse a client rather than creating a new client for every request.

## 16.4 Insert Student

Create `student_service.py`:

```python
from database import students

def create_student(name, email, branch, semester):
    document = {
        "name": name,
        "email": email,
        "branch": branch,
        "semester": semester,
        "active": True
    }

    result = students.insert_one(document)

    return {
        "inserted_id": str(result.inserted_id)
    }
```

## 16.5 Retrieve Students

```python
from database import students

def get_students():
    documents = students.find(
        {},
        {
            "name": 1,
            "email": 1,
            "branch": 1,
            "semester": 1
        }
    )

    return [
        {
            "_id": str(document["_id"]),
            "name": document["name"],
            "email": document["email"],
            "branch": document["branch"],
            "semester": document["semester"]
        }
        for document in documents
    ]
```

Notice that ObjectId is converted to string for ordinary JSON serialization.

## 16.6 Update Student

```python
from database import students

def update_student(email, new_semester):
    result = students.update_one(
        {
            "email": email
        },
        {
            "$set": {
                "semester": new_semester
            }
        }
    )

    return {
        "matched": result.matched_count,
        "modified": result.modified_count
    }
```

## 16.7 Delete Student

```python
from database import students

def delete_student(email):
    result = students.delete_one({
        "email": email
    })

    return {
        "deleted": result.deleted_count
    }
```

---

# 17. 🌐 Build a Small FastAPI Backend

Now integrate MongoDB with a web API. 🚀

Install:

```bash
python -m pip install fastapi uvicorn pymongo
```

Create `app.py`:

```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, EmailStr, Field
from pymongo import MongoClient
from pymongo.errors import PyMongoError
import os

app = FastAPI()

client = MongoClient(
    os.environ["MONGODB_URI"],
    serverSelectionTimeoutMS=5000
)

database = client["university_db"]
students = database["students"]


class StudentCreate(BaseModel):
    name: str = Field(min_length=2)
    email: EmailStr
    branch: str
    semester: int = Field(ge=1, le=8)


@app.get("/")
def health():
    try:
        client.admin.command("ping")
        return {"status": "database_connected"}
    except PyMongoError:
        raise HTTPException(
            status_code=503,
            detail="Database unavailable"
        )


@app.post("/students")
def create_student(student: StudentCreate):
    try:
        result = students.insert_one(
            student.model_dump()
        )

        return {
            "message": "Student created",
            "id": str(result.inserted_id)
        }

    except PyMongoError:
        raise HTTPException(
            status_code=500,
            detail="Database operation failed"
        )


@app.get("/students")
def list_students():
    try:
        documents = students.find()

        return [
            {
                "_id": str(document["_id"]),
                "name": document["name"],
                "email": document["email"],
                "branch": document["branch"],
                "semester": document["semester"]
            }
            for document in documents
        ]

    except PyMongoError:
        raise HTTPException(
            status_code=500,
            detail="Unable to retrieve students"
        )
```

Run:

```bash
uvicorn app:app --reload
```

⚠️ Install `email-validator` as well when using Pydantic's `EmailStr`:

```bash
python -m pip install email-validator
```

## 17.1 What Just Happened?

```text
             HTTP REQUEST
                   |
                   v
               FASTAPI
                   |
                   v
             INPUT VALIDATION
                   |
                   v
             SERVICE / LOGIC
                   |
                   v
              PYMONGO
                   |
                   v
              MONGODB
                   |
                   v
             HTTP RESPONSE
```

You just implemented a basic application-to-database flow. 🥹

**Production note:** This is an educational foundation, not a complete production backend. Add authentication, authorization, structured logging, duplicate-key handling, lifecycle-managed clients, pagination and proper error handling before production deployment.

---

# 18. 🟢 Application Integration — Node.js

MongoDB also provides an official Node.js driver.

Useful when building React/Vite frontends with a Node.js backend.

## 18.1 Install

```bash
npm install mongodb
```

## 18.2 Connect

```javascript
const { MongoClient } = require("mongodb");

const uri = process.env.MONGODB_URI;

const client = new MongoClient(uri);

async function connectDatabase() {
    await client.connect();

    await client.db("admin").command({
        ping: 1
    });

    console.log("MongoDB connected");

    return client.db("university_db");
}
```

## 18.3 Insert Document

```javascript
async function createStudent(database) {
    const students = database.collection("students");

    const result = await students.insertOne({
        name: "Aman",
        branch: "CSE",
        semester: 3
    });

    return result.insertedId;
}
```

## 18.4 Retrieve Documents

```javascript
async function getStudents(database) {
    const students = database.collection("students");

    return await students.find({
        branch: "CSE"
    }).toArray();
}
```

## 18.5 Update

```javascript
async function updateStudent(database, email) {
    const students = database.collection("students");

    return await students.updateOne(
        {
            email
        },
        {
            $set: {
                semester: 4
            }
        }
    );
}
```

## 18.6 Delete

```javascript
async function deleteStudent(database, email) {
    const students = database.collection("students");

    return await students.deleteOne({
        email
    });
}
```

🧠 **Important:** Reuse the `MongoClient` instance across requests and close it during application shutdown.

---

# 19. 🔐 Transactions — Understanding Safe Multi-Document Operations

Now comes a very important database engineering topic. 🔥

Imagine a student enrolls in a course.

Two operations must happen:

1. Enrollment record should be created.
2. Course enrollment count should be updated.

What happens if first operation succeeds but second fails?

Database inconsistent ho sakta hai. 😨

Transactions help group multiple database operations into one atomic unit.

## 19.1 What Is a Transaction?

A transaction is a logical unit of database operations.

A transaction aims to ensure that operations succeed together or are rolled back together according to transaction semantics.

```text
              TRANSACTION
                   |
          +--------+--------+
          |                 |
          v                 v
      INSERT DATA       UPDATE DATA
          |                 |
          +--------+--------+
                   |
             COMMIT CHECK
                   |
             +-----+-----+
             |           |
           SUCCESS     FAILURE
             |           |
             v           v
           COMMIT      ABORT
```

## 19.2 ACID Properties

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

### Atomicity

All transaction operations succeed as a unit or the transaction is aborted.

### Consistency

Transactions preserve database rules and constraints.

### Isolation

Concurrent transactions should not observe invalid intermediate states beyond the configured isolation semantics.

### Durability

Committed data is preserved according to the database's durability configuration and guarantees.

🧠 ACID is not merely an exam definition; it is a reliability contract.

---

# 20. 🧪 MongoDB Transactions with PyMongo

MongoDB transactions require an appropriate deployment.

Multi-document transactions are supported on replica sets and sharded clusters, not a standalone `mongod` deployment.

For a local transaction lab, use a single-node replica set rather than assuming a standalone server is sufficient.

## 20.1 Transaction Example

```python
from pymongo import MongoClient

client = MongoClient(
    "mongodb://localhost:27017/?replicaSet=rs0"
)

database = client["university_db"]

students = database["students"]
enrollments = database["enrollments"]


def enroll_student(student_id, course_code):
    def transaction_operation(session):
        enrollments.insert_one(
            {
                "studentId": student_id,
                "courseCode": course_code,
                "status": "active"
            },
            session=session
        )

        students.update_one(
            {
                "_id": student_id
            },
            {
                "$inc": {
                    "enrollmentCount": 1
                }
            },
            session=session
        )

    with client.start_session() as session:
        session.with_transaction(
            transaction_operation
        )
```

Understand:

- Session represents the transaction context.
- `with_transaction()` manages transaction execution.
- Both database operations use the same session.
- Successful transaction commits.
- Failure can cause abort and retry according to driver transaction handling.

⚠️ Transaction callbacks may execute more than once during retry handling.

Avoid non-idempotent external side effects such as sending emails or charging payments inside a retryable transaction callback.

## 20.2 Transaction Visualisation

```text
        START SESSION
              |
              v
        START TRANSACTION
              |
              v
       INSERT ENROLLMENT
              |
              v
       UPDATE STUDENT
              |
              v
          COMMIT
              |
        +-----+-----+
        |           |
      SUCCESS     FAILURE
        |           |
        v           v
     PERSIST      ABORT
```

---

# 21. 🧠 Single-Document Atomicity vs Multi-Document Transactions

Very important concept! ⚡

MongoDB provides atomicity at the single-document level.

Suppose:

```javascript
{
    name: "Aman",
    enrollmentCount: 3,
    courses: ["CSE301", "CSE302"]
}
```

An update to this one document is atomic.

But if data is spread across multiple documents, an operation that needs all changes to succeed together may require a multi-document transaction.

| Single-document operation | Multi-document transaction |
|---|---|
| One document | Multiple documents |
| Atomic by default | Requires transaction |
| Usually simpler | More coordination |
| Often lower overhead | Additional overhead |

🧠 **Engineering rule:** Design documents carefully so operations that naturally belong together can often be handled atomically within one document.

Transactions are important, but unnecessary transactions can add cost and complexity.

---

# 22. 🛡️ Transaction Safety and Error Handling

Real systems mein failures normal hain.

Possible problems:

- Network interruption.
- Write conflict.
- Transaction timeout.
- Primary step-down.
- Duplicate key.
- Validation failure.

MongoDB drivers expose transaction-related error information and retry mechanisms.

## Important Practices

1. Keep transactions reasonably short.
2. Avoid unnecessary operations inside transactions.
3. Handle transient transaction errors.
4. Understand unknown commit results.
5. Keep external side effects outside retryable callbacks.
6. Use idempotency for operations that may be retried.
7. Test rollback behaviour.
8. Monitor transaction failures.

### What is Idempotency?

An operation is idempotent when repeating it produces the same intended final state as performing it once.

Example:

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $set: {
            active: true
        }
    }
)
```

Repeating this update leaves `active` as `true`.

Compare with:

```javascript
db.students.updateOne(
    {
        email: "aman@example.test"
    },
    {
        $inc: {
            points: 10
        }
    }
)
```

Repeating this operation increments points repeatedly.

Therefore, retry design must consider operation semantics.

---

# 23. 📊 Query Engineering and Performance

A working query is not necessarily an efficient query. 🧠

Suppose:

```javascript
db.students.find({
    email: "aman@example.test"
})
```

If the collection has millions of documents and no suitable index, performance may be poor.

## 23.1 Explain Query

```javascript
db.students.find({
    email: "aman@example.test"
}).explain("executionStats")
```

Important fields:

- `nReturned`.
- `totalDocsExamined`.
- `totalKeysExamined`.
- `executionTimeMillis`.

## 23.2 Index-Aware Query Design

If email lookup is frequent:

```javascript
db.students.createIndex({
    email: 1
})
```

If email must be unique:

```javascript
db.students.createIndex(
    {
        email: 1
    },
    {
        unique: true
    }
)
```

## 23.3 Avoid Fetching Unnecessary Fields

Instead of:

```javascript
db.students.find({
    branch: "CSE"
})
```

Use projection when only limited fields are needed:

```javascript
db.students.find(
    {
        branch: "CSE"
    },
    {
        name: 1,
        email: 1,
        _id: 0
    }
)
```

## 23.4 Aggregation Pipeline Ordering

A selective `$match` early in the pipeline can reduce the number of documents processed by later stages.

Example:

```javascript
db.students.aggregate([
    {
        $match: {
            branch: "CSE",
            active: true
        }
    },
    {
        $group: {
            _id: "$semester",
            total: {
                $sum: 1
            }
        }
    },
    {
        $sort: {
            total: -1
        }
    }
])
```

⚠️ Do not assume manually rearranging every stage improves performance. Pipeline semantics, optimizer behaviour and index availability matter.

---

# 24. 🚨 Common Application Integration Problems

| Problem | Possible Cause | Engineering Response |
|---|---|---|
| Connection refused | Server unavailable or wrong port | Inspect server and network |
| Authentication failed | Wrong credentials or authSource | Verify user configuration |
| Duplicate key | Unique index conflict | Handle duplicate-key error |
| Validation failure | Invalid BSON structure/type | Validate input and schema |
| Slow queries | Missing or unsuitable index | Inspect execution plan |
| Connection pool exhaustion | Too many active or long-running requests | Inspect pool and request lifecycle |
| Transaction failure | Write conflict or transient error | Handle transaction errors correctly |
| ObjectId serialization error | BSON type not JSON-native | Convert ObjectId at API boundary |
| Unexpected missing fields | Flexible schema or projection | Inspect document shape and validation |
| Large skip pagination | Large offset | Consider range-based pagination |

---

# 25. 🧪 Complete Practical Project — DHritii Student Management API

Now we combine everything into one practical project. 🏗️

## Project Requirements

Build a backend API supporting:

1. Student creation.
2. Student retrieval.
3. Student updates.
4. Student deletion.
5. Branch-wise aggregation.
6. Pagination.
7. Email uniqueness.
8. Database connection health.
9. Error handling.
10. Transaction-based enrollment.

## Suggested Project Structure

```text
dhritii-student-api/
│
├── app/
│   ├── main.py
│   ├── database.py
│   ├── models.py
│   ├── routes/
│   │   └── students.py
│   ├── services/
│   │   └── student_service.py
│   └── repositories/
│       └── student_repository.py
│
├── tests/
│   ├── test_students.py
│   └── test_database.py
│
├── requirements.txt
├── .env.example
├── .gitignore
└── README.md
```

## Project Engineering Rules

- Use a reusable MongoDB client.
- Never hardcode credentials.
- Use unique indexes where required.
- Validate incoming API data.
- Convert BSON-specific types appropriately.
- Handle database errors.
- Keep database access out of frontend code.
- Add automated tests.
- Use transactions only where multi-document atomicity is required.

### Suggested API Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/students` | Create student |
| GET | `/students` | List students |
| GET | `/students/{id}` | Retrieve student |
| PATCH | `/students/{id}` | Update student |
| DELETE | `/students/{id}` | Delete student |
| GET | `/analytics/branches` | Branch-wise statistics |
| POST | `/enrollments` | Enroll student |

---

# 26. 🎓 AKTU Examination Preparation

## Short Answer Questions

**Q1. What is CRUD?**

CRUD represents Create, Read, Update and Delete operations used to manage database records.

**Q2. What is `insertOne()`?**

It inserts one document into a MongoDB collection.

**Q3. What is projection?**

Projection selects which fields should be included or excluded in query results.

**Q4. What is aggregation?**

Aggregation processes multiple documents through a pipeline to calculate or transform results.

**Q5. What is `$lookup`?**

`$lookup` combines documents from another collection using a left outer join-like operation.

**Q6. What is upsert?**

Upsert updates a matching document or inserts a new document if no match is found.

**Q7. What are transactions?**

Transactions group database operations into a unit that follows transaction atomicity and consistency guarantees.

## Long Answer Questions

1. Explain CRUD operations in MongoDB with examples.
2. Explain MongoDB query operators and projection.
3. Describe the MongoDB aggregation pipeline with suitable examples.
4. Explain `$match`, `$group`, `$project` and `$lookup`.
5. Explain MongoDB application integration using Python.
6. Explain ACID properties and multi-document transactions.
7. Differentiate single-document atomicity and multi-document transactions.

## GATE-Style Questions

**Question 1:** Which MongoDB method inserts multiple documents?

A. `insertOne()`  
B. `insertMany()`  
C. `find()`  
D. `replaceOne()`  

**Answer:** B — `insertMany()`.

**Question 2:** Which aggregation stage groups documents?

A. `$sort`  
B. `$match`  
C. `$group`  
D. `$limit`  

**Answer:** C — `$group`.

**Question 3:** Which operator adds a value to an array only if it does not already exist?

A. `$push`  
B. `$pull`  
C. `$addToSet`  
D. `$unset`  

**Answer:** C — `$addToSet`.

**Question 4:** MongoDB multi-document transactions are supported on:

A. Only standalone servers  
B. Replica sets and sharded clusters  
C. Only local JSON files  
D. Only MongoDB Compass  

**Answer:** B — Replica sets and sharded clusters.

---

# 27. 🧠 Brain Training — Engineer-Level Challenges

Try solving these without copying the examples. 😎

### Challenge 01 — Student Search

Write a query to retrieve all active CSE students in semester 3.

Requirements:

- Filter branch.
- Filter semester.
- Filter active status.
- Return name and email only.

### Challenge 02 — Course Analytics

Create an aggregation pipeline that calculates the number of students enrolled in each course.

### Challenge 03 — Top Students

Retrieve the five students with the highest scores.

### Challenge 04 — Prevent Duplicate Enrollments

Design an index that prevents the same student from enrolling in the same course more than once.

**Hint:** Consider a compound unique index.

### Challenge 05 — Reliable Enrollment

Implement an enrollment workflow where:

- Enrollment document is created.
- Student enrollment count is updated.
- Both operations succeed or fail together.

### Challenge 06 — Application Security

Explain why the database URI should be stored in an environment variable or secret manager rather than directly inside source code.

---

# 28. 🏆 Module Completion Checklist

You should independently be able to:

- [ ] Perform all CRUD operations.
- [ ] Use comparison and logical operators.
- [ ] Apply projection.
- [ ] Sort, limit and paginate query results.
- [ ] Use update operators.
- [ ] Understand replacement and upsert.
- [ ] Build aggregation pipelines.
- [ ] Use `$match`, `$group`, `$project` and `$lookup`.
- [ ] Understand `$unwind` and computed fields.
- [ ] Connect MongoDB with Python.
- [ ] Connect MongoDB with Node.js.
- [ ] Build a basic FastAPI integration.
- [ ] Understand MongoDB connection pooling.
- [ ] Understand single-document atomicity.
- [ ] Implement multi-document transactions.
- [ ] Handle transaction errors and retries.
- [ ] Apply idempotency.
- [ ] Inspect query execution statistics.
- [ ] Build a working student management API.

### Evidence of Mastery

Save these in your engineering notebook:

1. CRUD implementation. 📘
2. Query operator exercises. 🔍
3. Aggregation pipelines. 🧮
4. Python database integration. 🐍
5. Node.js database integration. 🟢
6. Transaction experiment. 🔐
7. API implementation. 🌐
8. Automated test results. 🧪

---

# 29. 🚀 Knowledge Bridge — Module 05

Bhai, ab tum MongoDB ko application ke saath integrate kar sakte ho. 🥹🔥

You understand how to create, retrieve, update and delete documents, perform analytical operations, connect drivers and manage transactions.

But application implementation alone is not enough for professional engineering. 🧠

We must verify reliability, performance, backup, recovery and deployment readiness.

## Module 05 — Testing, Performance, Backup, Recovery, Replication and Deployment

Next chapter will cover:

- Unit and integration testing.
- Database test isolation.
- Query performance engineering.
- Index optimisation.
- MongoDB backup using `mongodump`.
- Restore using `mongorestore`.
- Replication fundamentals.
- Replica set deployment.
- Recovery testing.
- Application deployment.
- Environment configuration.
- Production-readiness verification.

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
Testing + Performance + Backup + Deployment
```

😎 **Final engineering thought:** A beginner can write a query. A developer can connect an application to a database. But a database engineer understands how to make those operations correct, efficient, recoverable and reliable under real-world conditions. 🚀

**Ab hum MongoDB use karna nahi, MongoDB-backed systems engineer karna seekh rahe hain!** 🥹🔥
