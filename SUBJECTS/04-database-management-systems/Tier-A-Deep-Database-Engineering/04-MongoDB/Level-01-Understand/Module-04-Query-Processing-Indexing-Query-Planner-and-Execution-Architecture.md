# 🍃 MONGODB L1 — UNDERSTAND

# MODULE 04 — QUERY PROCESSING, INDEXING, QUERY PLANNER AND EXECUTION ARCHITECTURE ⚙️

**Technology:** MongoDB 🍃  
**Tier:** A — Deep Engineering 🏆  
**Level:** L1 — Understand 🧠  
**Module:** 04 of 05 🎯  
**Prerequisites:** Module 01 — Database Foundations, Module 02 — Document Data Modelling, Module 03 — BSON and Query Semantics 📚

---

# 1. Welcome to the Database Detective Agency! 🕵️

Imagine tumhare college mein 50,000 students hain. 🏫

Principal tumhe bolte hain:

> Find the student whose roll number is 45027.

Tumhare paas do options hain. 🤔

**Option A — Linear Search**

Har student ka record check karo:

```text
Student 1     → Not found
Student 2     → Not found
Student 3     → Not found
Student 4     → Not found
...
Student 45027 → FOUND!
```

**Option B — Smart Index**

College ke paas ek organised lookup register hai. 📖

Tum roll number search karte ho aur register tumhe directly relevant location tak guide karta hai.

```text
          SEARCH: 45027
                 |
                 v
          LOOKUP REGISTER
                 |
                 v
          STUDENT RECORD
                 |
                 v
              FOUND!
```

Database indexing ka basic idea bhi yahi hai. 😎

**An index is an additional data structure that helps MongoDB locate matching documents without always examining every document in a collection.**

Lekin ek important baat:

Index free nahi hota. 😭

Index storage leta hai, insert/update operations ka cost badha sakta hai aur maintenance require karta hai.

Isliye professional database engineering ka objective maximum indexes banana nahi, balki correct indexes design karna hai.

---

# 2. What Is Query Processing? 🔍

Query processing is the process through which a database interprets a query request, determines how to execute it and produces the required result.

Imagine application MongoDB ko ye query bhejti hai:

```javascript
db.students.find({
  age: {
    $gte: 20
  }
});
```

MongoDB ko multiple questions answer karne hote hain:

1. Query syntactically valid hai?
2. Collection exist karti hai?
3. Query kis field par filter laga rahi hai?
4. Kya suitable index available hai?
5. Collection scan karna better hai ya index use karna?
6. Matching documents kaise retrieve honge?
7. Result application ko kaise return hoga?

Yeh poora process query processing ka part hai.

## 2.1 Query Processing Pipeline

```text
          APPLICATION
               |
               v
         QUERY REQUEST
               |
               v
       QUERY INTERPRETATION
               |
               v
       QUERY PLANNING
               |
               v
       PLAN SELECTION
               |
               v
        QUERY EXECUTION
               |
               v
        RESULT RETURNED
               |
               v
          APPLICATION
```

Yeh conceptual pipeline hai, exact internal call sequence nahi. MongoDB versions aur execution engines ke according implementation details change ho sakti hain.

---

# 3. What Is a Database Index? 📚

An index is a data structure that stores information about selected document fields to support efficient document retrieval.

Let's understand with a book.

Imagine ek textbook mein 1,000 pages hain. 📖

Tumhe "Database Indexing" topic page 650 par find karna hai.

Without index:

```text
Page 1 → Check
Page 2 → Check
Page 3 → Check
...
Page 650 → Found!
```

With book index:

```text
Database Indexing → Page 650
```

Direct navigation! ⚡

MongoDB index bhi similar purpose serve karta hai.

## 3.1 Collection Without Index

Suppose collection:

```javascript
db.students.insertMany([
  { name: "Aman", age: 20 },
  { name: "Rahul", age: 21 },
  { name: "Neha", age: 19 },
  { name: "Priya", age: 22 },
  { name: "Rohit", age: 20 }
]);
```

Query:

```javascript
db.students.find({
  age: 20
});
```

If no suitable index exists, MongoDB may need to examine documents throughout the collection.

This is commonly called a **Collection Scan**.

```text
COLLECTION
|
+-- Document 1 → age 20 → MATCH
+-- Document 2 → age 21 → NO MATCH
+-- Document 3 → age 19 → NO MATCH
+-- Document 4 → age 22 → NO MATCH
+-- Document 5 → age 20 → MATCH
```

## 3.2 Collection With an Index

Create an index:

```javascript
db.students.createIndex({
  age: 1
});
```

Now MongoDB has an index organised by age.

Conceptually:

```text
             AGE INDEX
                 |
       +---------+---------+
       |         |         |
       v         v         v
      19        20        21
                |
           +----+----+
           |         |
           v         v
         Aman      Rohit
```

MongoDB can use the index to locate relevant records.

Actual index entries contain key information and references to documents; this diagram is simplified.

---

# 4. How Does MongoDB Store Indexes? 🌳

MongoDB's default storage engine in modern deployments is WiredTiger.

WiredTiger uses B-tree-family structures for important storage and indexing operations.

For this module, understand the high-level principle:

**A tree organises keys so that the database can navigate through ordered values instead of checking every value sequentially.**

## 4.1 Understanding a Tree

Imagine numbers:

```text
10, 20, 30, 40, 50, 60, 70
```

An ordered tree might conceptually look like:

```text
                 40
               /    \
             20      60
            /  \    /  \
           10  30  50  70
```

Searching for 50:

```text
Start at 40
     |
     v
50 > 40
     |
     v
Move right to 60
     |
     v
50 < 60
     |
     v
Move left to 50
     |
     v
   FOUND!
```

Instead of checking every value, the search follows an organised path.

Real MongoDB index internals are more sophisticated than this binary-tree illustration.

WiredTiger uses B-tree structures, not simply this small binary tree.

---

# 5. Understanding B-Tree Indexes 🌳

A B-tree is a balanced search-tree structure designed to organise keys efficiently.

Unlike a basic binary tree, a B-tree node can contain multiple keys and multiple child references.

Conceptual representation:

```text
                 [30 | 60]
                /    |    \
               /     |     \
              v      v      v
          [10,20] [40,50] [70,80]
```

The tree organises values into ranges.

This makes it suitable for:

- Equality searches.
- Range searches.
- Ordered traversal.
- Sorting operations.
- Prefix-related compound-key access patterns.

### Why Is It Useful?

Databases operate with storage pages and memory buffers.

A tree structure can organise many keys per node and reduce the number of storage-level navigation steps required for many lookup workloads.

The actual performance depends on:

- Tree structure.
- Cache state.
- Index size.
- Key distribution.
- Storage performance.
- Query selectivity.
- Document-fetch cost.

---

# 6. The Default `_id` Index 🆔

MongoDB automatically creates a unique index on the `_id` field for a standard collection.

Example:

```javascript
db.students.find({
  _id: ObjectId("507f1f77bcf86cd799439011")
});
```

The `_id` index helps MongoDB locate documents using their identifiers.

### Important Properties

- Every document in a collection must have a unique `_id`.
- The `_id` index enforces uniqueness.
- Applications commonly use ObjectId.
- Applications can use other supported `_id` values.
- The `_id` field is immutable.

Check indexes:

```javascript
db.students.getIndexes();
```

You should normally see an `_id` index.

---

# 7. Creating Your First Index ⚙️

Let's create a collection.

```javascript
db.students.insertMany([
  { name: "Aman", age: 20, branch: "CSE" },
  { name: "Rahul", age: 21, branch: "IT" },
  { name: "Neha", age: 19, branch: "CSE" },
  { name: "Priya", age: 22, branch: "ECE" },
  { name: "Rohit", age: 20, branch: "CSE" }
]);
```

Create an ascending index on age:

```javascript
db.students.createIndex({
  age: 1
});
```

Here:

| Value | Meaning |
|---|---|
| `1` | Ascending |
| `-1` | Descending |

Inspect indexes:

```javascript
db.students.getIndexes();
```

Drop an index:

```javascript
db.students.dropIndex({
  age: 1
});
```

You can also drop an index using its name:

```javascript
db.students.dropIndex("age_1");
```

Never drop an index blindly in production. First verify its usage and understand the impact.

---

# 8. Types of MongoDB Indexes 🧠

MongoDB supports different index types for different query patterns.

Let's understand the most important ones.

## 8.1 Single-Field Index

An index on one field.

Example:

```javascript
db.students.createIndex({
  age: 1
});
```

Useful for:

```javascript
db.students.find({
  age: 20
});
```

And range queries:

```javascript
db.students.find({
  age: {
    $gte: 18,
    $lte: 25
  }
});
```

## 8.2 Compound Index

A compound index contains multiple fields.

Example:

```javascript
db.students.createIndex({
  branch: 1,
  age: -1
});
```

This index contains two ordered keys:

1. Branch ascending.
2. Age descending.

It can support appropriate queries involving the leading field and certain combinations of fields.

### Important Concept — Field Order

Compare:

```javascript
db.students.createIndex({
  branch: 1,
  age: 1
});
```

With:

```javascript
db.students.createIndex({
  age: 1,
  branch: 1
});
```

These are not equivalent indexes.

The order of fields affects which query patterns they support efficiently.

### Visualisation

```text
INDEX A
(branch, age)

CSE → 19, 20, 21
ECE → 18, 22
IT  → 20, 23


INDEX B
(age, branch)

18 → ECE
19 → CSE
20 → CSE, IT
21 → CSE
22 → ECE
23 → IT
```

The data is organised differently.

## 8.3 Multikey Index

A multikey index is created when an indexed field contains array values.

Example:

```javascript
{
  name: "Aman",
  skills: ["Python", "C++", "Java"]
}
```

Create:

```javascript
db.students.createIndex({
  skills: 1
});
```

MongoDB indexes array elements.

Conceptually:

```text
DOCUMENT
   |
   v
skills = [Python, C++, Java]
   |
   +--------+--------+
   |        |        |
   v        v        v
Python     C++      Java
   |        |        |
   v        v        v
 INDEX    INDEX    INDEX
```

This supports suitable array-element queries.

Important limitations apply to compound multikey indexes, especially when multiple indexed fields are arrays in the same document.

## 8.4 Text Index

Text indexes support text search over string content.

Example:

```javascript
db.articles.createIndex({
  title: "text",
  content: "text"
});
```

Search:

```javascript
db.articles.find({
  $text: {
    $search: "database engineering"
  }
});
```

Text indexes have language, tokenisation and indexing limitations.

They are not equivalent to a full search-engine platform.

## 8.5 Geospatial Index

Geospatial indexes support queries involving geographic coordinates and shapes.

MongoDB supports important geospatial index types, including:

- `2dsphere`
- `2d`

Example:

```javascript
db.places.createIndex({
  location: "2dsphere"
});
```

A document may contain:

```javascript
{
  name: "Library",
  location: {
    type: "Point",
    coordinates: [82.9739, 25.3176]
  }
}
```

GeoJSON coordinates generally use longitude first and latitude second.

## 8.6 Hashed Index

A hashed index stores hashed representations of indexed values.

Example:

```javascript
db.users.createIndex({
  userId: "hashed"
});
```

Hashed indexes are useful in certain equality-oriented sharding scenarios.

They are not a general replacement for ordered indexes because they do not support ordinary range traversal in the same way.

## 8.7 Wildcard Index

Wildcard indexes can support queries on fields whose names vary across documents.

Example:

```javascript
db.products.createIndex({
  "$**": 1
});
```

Useful in selected flexible-schema workloads.

However, a wildcard index is not automatically the best choice for every flexible document model.

## 8.8 Unique Index

A unique index enforces uniqueness for indexed key values.

Example:

```javascript
db.users.createIndex(
  {
    email: 1
  },
  {
    unique: true
  }
);
```

Now MongoDB prevents duplicate indexed email values, subject to the index's null and missing-field rules.

For a unique single-field index, missing or null values have specific behaviour, so optional fields need careful design.

## 8.9 Partial Index

A partial index indexes only documents satisfying a filter.

Example:

```javascript
db.students.createIndex(
  {
    age: 1
  },
  {
    partialFilterExpression: {
      active: true
    }
  }
);
```

This index includes only documents matching `active: true`.

It can reduce index size when queries commonly target that subset.

MongoDB can use a partial index only when the query conditions make its use valid.

## 8.10 TTL Index

TTL stands for Time To Live.

TTL indexes allow MongoDB to automatically remove documents after a configured period or according to a date field.

Example:

```javascript
db.sessions.createIndex(
  {
    expiresAt: 1
  },
  {
    expireAfterSeconds: 0
  }
);
```

A session document:

```javascript
{
  userId: 101,
  expiresAt: ISODate("2026-12-21T10:00:00Z")
}
```

MongoDB's TTL background process removes expired documents asynchronously.

Important: expiration is not guaranteed to happen at the exact expiration instant.

TTL deletion is not a real-time timer.

---

# 9. Index Selectivity — Why Some Indexes Are More Useful 🎯

Imagine searching for students using two fields.

**Query A:**

```javascript
db.students.find({
  age: 20
});
```

Suppose 40% of students are 20 years old.

**Query B:**

```javascript
db.students.find({
  email: "aman@example.com"
});
```

Suppose only one document has that email.

Which field is more selective?

Usually email.

### Selectivity

Selectivity describes how effectively a condition narrows the candidate records.

A highly selective condition matches a small fraction of the dataset.

A low-selectivity condition matches a large fraction.

```text
100,000 DOCUMENTS
       |
       +-----------------------+
       |                       |
       v                       v
 AGE = 20                 EMAIL = X
       |                       |
       v                       v
 40,000 MATCHES             1 MATCH
       |                       |
       v                       v
 LOW SELECTIVITY         HIGH SELECTIVITY
```

These numbers are illustrative.

### Important Lesson

An index is not automatically useful just because it exists.

If a query matches a very large portion of the collection, examining many documents through an index may be less efficient than scanning the collection.

MongoDB's planner considers available plans and execution costs.

---

# 10. Compound Indexes and the ESR Guideline 🧭

Compound indexes require careful field ordering.

MongoDB documents the ESR guideline:

- Equality.
- Sort.
- Range.

It is a useful design guideline, not a universal mathematical rule.

Suppose your application frequently runs:

```javascript
db.orders.find({
  customerId: 101,
  status: "PAID"
}).sort({
  createdAt: -1
});
```

A possible index:

```javascript
db.orders.createIndex({
  customerId: 1,
  status: 1,
  createdAt: -1
});
```

Conceptually:

```text
EQUALITY FIELDS
      |
      v
customerId, status
      |
      v
SORT FIELD
      |
      v
createdAt
```

If range predicates are involved, field order requires workload-specific analysis.

The ESR guideline helps you build a starting candidate, but always validate with `explain()` and representative workloads.

---

# 11. The Query Planner — Database Ka Decision Maker 🧠

Now imagine MongoDB has three possible ways to execute a query.

1. Collection scan.
2. Index scan using index A.
3. Index scan using index B.

Which one should it choose?

This is where the query planner comes in.

**The query planner evaluates candidate execution plans and selects a plan for query execution.**

### Visualisation

```text
             QUERY
               |
               v
        QUERY PLANNER
               |
       +-------+-------+
       |       |       |
       v       v       v
     PLAN A  PLAN B  PLAN C
       |       |       |
       v       v       v
     SCAN    INDEX A  INDEX B
       |       |       |
       +-------+-------+
               |
               v
        PLAN SELECTION
               |
               v
        QUERY EXECUTION
```

This is a simplified conceptual model.

Actual planning and execution behaviour can vary by query shape, MongoDB version and execution engine.

---

# 12. Collection Scan vs Index Scan 🔍

These two terms are extremely important.

## 12.1 COLLSCAN

COLLSCAN means collection scan.

MongoDB examines documents from the collection to evaluate the query.

Example:

```javascript
db.students.find({
  age: 20
}).explain("executionStats");
```

If the chosen plan performs a collection scan, the explain output commonly contains:

```text
COLLSCAN
```

Conceptual representation:

```text
DOCUMENT 1 → CHECK
DOCUMENT 2 → CHECK
DOCUMENT 3 → CHECK
DOCUMENT 4 → CHECK
DOCUMENT 5 → CHECK
```

COLLSCAN is not automatically bad.

For a small collection, or a query returning a large fraction of documents, it may be an appropriate plan.

## 12.2 IXSCAN

IXSCAN means index scan.

MongoDB uses an index to identify relevant key entries.

Example:

```javascript
db.students.createIndex({
  age: 1
});
```

Then:

```javascript
db.students.find({
  age: 20
}).explain("executionStats");
```

A suitable plan may contain:

```text
IXSCAN
```

Conceptual representation:

```text
          AGE INDEX
               |
               v
          AGE = 20
               |
               v
        MATCHING INDEX KEYS
               |
               v
        DOCUMENT REFERENCES
               |
               v
         DOCUMENT FETCH
```

---

# 13. How to Read `explain()` 🔬

MongoDB provides `explain()` to inspect query planning and execution information.

Example:

```javascript
db.students.find({
  age: 20
}).explain("executionStats");
```

Important explain verbosity modes:

| Mode | Purpose |
|---|---|
| `queryPlanner` | Shows planning information |
| `executionStats` | Executes the winning plan and reports execution statistics |
| `allPlansExecution` | Includes additional execution information for candidate plans |

### Important Statistics

| Field | Meaning |
|---|---|
| `nReturned` | Number of returned documents |
| `totalDocsExamined` | Documents examined |
| `totalKeysExamined` | Index keys examined |
| `executionTimeMillis` | Reported execution duration |
| `winningPlan` | Selected plan |
| `rejectedPlans` | Plans not selected, when reported |

Example conceptual result:

```text
nReturned: 10

totalDocsExamined: 10

totalKeysExamined: 10

executionTimeMillis: 2
```

These values are illustrative, not actual benchmark results.

### The Most Important Comparison

```text
totalDocsExamined
        vs
nReturned
```

If a query returns 10 documents but examines 50,000 documents, it may be doing substantial unnecessary work.

However, don't judge a query using this ratio alone.

A query can legitimately examine more documents than it returns because of residual filtering, multikey behaviour, fetch requirements or other plan details.

Always understand the workload.

---

# 14. Covered Queries — Can MongoDB Answer Without Fetching Documents? 🚀

A covered query is a query that can be satisfied entirely using index information.

Imagine:

```javascript
db.students.createIndex({
  studentId: 1,
  name: 1
});
```

Query:

```javascript
db.students.find(
  {
    studentId: 101
  },
  {
    studentId: 1,
    name: 1,
    _id: 0
  }
);
```

The query filters using `studentId` and requests `studentId` and `name`.

If the index contains all necessary information and the query is compatible with coverage, MongoDB may return results without fetching full documents.

### Visualisation

**Ordinary Index Query**

```text
INDEX
  |
  v
FIND KEY
  |
  v
FETCH DOCUMENT
  |
  v
RETURN RESULT
```

**Covered Query**

```text
INDEX
  |
  v
FIND KEY
  |
  v
READ REQUIRED FIELDS
  |
  v
RETURN RESULT
```

A covered query can reduce document-fetch work.

Coverage depends on projection, predicates, index structure and MongoDB's execution rules.

---

# 15. Sorting and Indexes 📊

Suppose the application frequently runs:

```javascript
db.students.find({
  branch: "CSE"
}).sort({
  age: -1
});
```

A suitable compound index may be:

```javascript
db.students.createIndex({
  branch: 1,
  age: -1
});
```

The index may support both filtering and sorting.

Without a suitable index, MongoDB may need a separate in-memory or disk-assisted sort stage, depending on the plan and resource limits.

Use:

```javascript
db.students.find({
  branch: "CSE"
}).sort({
  age: -1
}).explain("executionStats");
```

Inspect the plan to understand whether the sort is supported by the index.

### Important Point

An index can support sorting in its declared order and compatible reverse order.

Compound-index sort compatibility depends on the requested field order and direction pattern.

---

# 16. Query Optimisation — Making Queries More Efficient ⚡

Query optimisation means improving query execution while preserving the required result semantics.

Let's explore practical principles.

## 16.1 Avoid Returning Unnecessary Fields

Instead of:

```javascript
db.students.find({
  branch: "CSE"
});
```

Use projection when you only need selected fields:

```javascript
db.students.find(
  {
    branch: "CSE"
  },
  {
    name: 1,
    age: 1,
    _id: 0
  }
);
```

This reduces the amount of data returned to the application.

## 16.2 Create Indexes for Real Query Patterns

If the application frequently searches by email:

```javascript
db.users.createIndex({
  email: 1
});
```

But don't create an index for every field automatically.

Indexes consume resources.

## 16.3 Avoid Unbounded Index Growth

Every additional index has costs:

- Storage.
- Memory/cache pressure.
- Insert overhead.
- Update overhead.
- Index maintenance.

A database with many unnecessary indexes can become slower for write-heavy workloads.

## 16.4 Use Appropriate Pagination

For small datasets, `skip()` and `limit()` can be convenient.

For large datasets, consider range-based pagination.

Example:

```javascript
db.students.find({
  _id: {
    $gt: lastSeenId
  }
}).sort({
  _id: 1
}).limit(20);
```

Here `lastSeenId` is the last identifier returned on the previous page.

This approach requires a stable ordering key and appropriate index support.

## 16.5 Avoid Unbounded Regular Expressions

A query such as:

```javascript
db.students.find({
  name: {
    $regex: "man"
  }
});
```

may require substantial scanning.

A case-sensitive prefix expression can be more index-friendly when the index and query conditions are compatible:

```javascript
db.students.find({
  name: {
    $regex: "^Ama"
  }
});
```

But index usage must be verified with `explain()`.

---

# 17. Index Intersection — Can MongoDB Combine Indexes? 🔗

Suppose these indexes exist:

```javascript
db.students.createIndex({
  branch: 1
});
```

```javascript
db.students.createIndex({
  age: 1
});
```

Query:

```javascript
db.students.find({
  branch: "CSE",
  age: {
    $gte: 20
  }
});
```

MongoDB may consider using multiple indexes and combining their results.

This is called index intersection.

However:

- It is not guaranteed.
- A compound index may be better.
- Planner decisions depend on selectivity and costs.
- The actual plan should be inspected.

A possible alternative:

```javascript
db.students.createIndex({
  branch: 1,
  age: 1
});
```

Which is better?

That depends on the actual workload.

---

# 18. Indexes and Data Updates — The Hidden Cost 💸

Imagine an application inserts a new student.

If the collection has only the `_id` index, MongoDB maintains that index.

If the collection has 20 additional indexes, insertion may require maintaining those indexes too.

```text
             INSERT DOCUMENT
                    |
         +----------+----------+
         |          |          |
         v          v          v
       INDEX 1    INDEX 2    INDEX 3
         |          |          |
         v          v          v
       UPDATE     UPDATE     UPDATE
```

This is why index design must balance read performance and write cost.

### Engineering Trade-Off

| More Indexes | Fewer Indexes |
|---|---|
| May improve more read patterns | Less index storage |
| More write maintenance | Lower index maintenance |
| More memory/cache demand | Potentially less cache pressure |
| More operational complexity | Simpler index management |

Neither extreme is automatically correct.

---

# 19. WiredTiger and the Storage Engine Connection 🧱

Now let's connect query processing to storage architecture.

MongoDB uses a storage engine to manage how data is stored and retrieved.

WiredTiger is the default storage engine in modern MongoDB deployments.

Its responsibilities include important storage and concurrency mechanisms.

At a conceptual level:

```text
             QUERY
               |
               v
        QUERY EXECUTION
               |
               v
         STORAGE ENGINE
               |
               v
           WIREDTIGER
               |
       +-------+-------+
       |       |       |
       v       v       v
     DATA    INDEX   JOURNAL
       |       |       |
       +-------+-------+
               |
               v
        PERSISTENT STORAGE
```

This is a simplified architecture diagram.

## 19.1 What Does the Storage Engine Do?

The storage engine manages important database storage operations, including:

- Reading and writing data.
- Managing indexes.
- Caching.
- Concurrency control.
- Persistence and recovery mechanisms.

## 19.2 What Is the Cache?

A cache keeps frequently accessed information in memory to reduce the need for slower storage access.

Imagine repeatedly opening the same textbook.

The first time, you search through your bag.

The next time, you keep it on your desk.

Memory caching follows a similar idea.

WiredTiger maintains an internal cache for database pages and related information.

MongoDB also relies on operating-system caching and other memory mechanisms.

Do not confuse the WiredTiger cache with all memory used by the MongoDB process.

---

# 20. Query Execution Engine — From Plan to Result ⚙️

After a query plan is selected, MongoDB executes the plan.

Modern MongoDB versions use execution-engine components including the classic execution engine and the slot-based execution engine (SBE) for supported query shapes.

Do not assume every query always runs through the same engine.

The exact execution path depends on MongoDB version, query features and engine eligibility.

### Conceptual Example

Query:

```javascript
db.students.find({
  age: {
    $gte: 20
  }
}).sort({
  age: 1
});
```

Possible conceptual execution:

```text
QUERY REQUEST
     |
     v
FILTER: age >= 20
     |
     v
PLAN SELECTION
     |
     v
INDEX SCAN
     |
     v
DOCUMENT FETCH (IF REQUIRED)
     |
     v
RESULT PROCESSING
     |
     v
RETURN RESULTS
```

If the index supports the filter and sort, MongoDB may avoid a separate sort stage.

If it does not, the plan may include additional processing.

---

# 21. Query Performance Is More Than Indexes 🧠

A common beginner belief:

> If I create an index, every query becomes fast.

Not true. 😭

Query performance depends on multiple factors.

```text
            QUERY PERFORMANCE
                    |
      +-------------+-------------+
      |             |             |
      v             v             v
    INDEXES       DATA MODEL     QUERY SHAPE
      |             |             |
      +-------------+-------------+
                    |
             +------+------+
             |             |
             v             v
          MEMORY         STORAGE
             |             |
             +------+------+
                    |
                    v
               PERFORMANCE
```

Important factors include:

1. Index selection.
2. Data distribution.
3. Collection size.
4. Query selectivity.
5. Document size.
6. Working-set size.
7. Cache behaviour.
8. Storage latency.
9. Network latency.
10. Application-side processing.

A good database engineer investigates the entire path.

---

# 22. Real-World Case Study — DHritii Learning Platform 🎓

Imagine DHritii has a learning platform with millions of learning-progress records.

A document might look like:

```javascript
{
  userId: 101,
  courseId: 501,
  lessonId: 1001,
  status: "COMPLETED",
  completedAt: ISODate("2026-12-20T10:30:00Z")
}
```

The application frequently needs:

1. Find a user's progress in a course.
2. Retrieve completed lessons.
3. Sort lessons by completion time.
4. Find recent activity.

### Query A — User Progress

```javascript
db.progress.find({
  userId: 101,
  courseId: 501
});
```

Possible index:

```javascript
db.progress.createIndex({
  userId: 1,
  courseId: 1
});
```

### Query B — Completed Lessons

```javascript
db.progress.find({
  userId: 101,
  status: "COMPLETED"
});
```

A candidate index:

```javascript
db.progress.createIndex({
  userId: 1,
  status: 1
});
```

### Query C — Recent Activity

```javascript
db.progress.find({
  userId: 101
}).sort({
  completedAt: -1
}).limit(20);
```

A candidate index:

```javascript
db.progress.createIndex({
  userId: 1,
  completedAt: -1
});
```

### Your Engineering Challenge

Do not create all three indexes blindly.

Instead:

1. Identify the actual query frequency.
2. Estimate the data distribution.
3. Examine existing indexes.
4. Test candidate indexes.
5. Compare execution plans.
6. Measure read and write effects.
7. Keep indexes that provide justified value.

This is how database engineering differs from merely memorising commands. 😎

---

# 23. Practical Laboratory 01 — Observe Collection Scans 🧪

Create a test collection:

```javascript
db.indexLab.insertMany(
  Array.from(
    { length: 1000 },
    (_, i) => ({
      studentId: i + 1,
      age: 18 + (i % 10),
      branch: i % 2 === 0 ? "CSE" : "IT"
    })
  )
);
```

Run:

```javascript
db.indexLab.find({
  studentId: 500
}).explain("executionStats");
```

Inspect:

- `winningPlan`.
- `totalDocsExamined`.
- `totalKeysExamined`.
- `nReturned`.

Record the results.

Do not assume a specific execution time.

---

# 24. Practical Laboratory 02 — Create and Test an Index ⚙️

Create an index:

```javascript
db.indexLab.createIndex({
  studentId: 1
});
```

Run the same query:

```javascript
db.indexLab.find({
  studentId: 500
}).explain("executionStats");
```

Compare the output.

Investigate:

- Did the winning plan change?
- Is an `IXSCAN` stage present?
- How many keys were examined?
- How many documents were examined?
- Did the execution time change?

Remember that execution time can vary due to caching, background activity and other environmental factors.

---

# 25. Practical Laboratory 03 — Compound Index Investigation 🔬

Create:

```javascript
db.indexLab.createIndex({
  branch: 1,
  age: -1
});
```

Test:

```javascript
db.indexLab.find({
  branch: "CSE"
}).sort({
  age: -1
}).explain("executionStats");
```

Then test:

```javascript
db.indexLab.find({
  age: {
    $gte: 20
  }
}).explain("executionStats");
```

Compare the two execution plans.

Investigate why the compound index may support one query shape better than another.

---

# 26. Practical Laboratory 04 — Multikey Index Investigation 📚

Insert:

```javascript
db.indexLab.insertMany([
  {
    name: "Aman",
    skills: ["Python", "C++"]
  },
  {
    name: "Rahul",
    skills: ["Java", "SQL"]
  },
  {
    name: "Neha",
    skills: ["Python", "Java"]
  }
]);
```

Create:

```javascript
db.indexLab.createIndex({
  skills: 1
});
```

Query:

```javascript
db.indexLab.find({
  skills: "Python"
}).explain("executionStats");
```

Investigate the multikey behaviour.

---

# 27. Practical Laboratory 05 — Covered Query Investigation 🚀

Create:

```javascript
db.indexLab.createIndex({
  studentId: 1,
  age: 1
});
```

Run:

```javascript
db.indexLab.find(
  {
    studentId: 500
  },
  {
    studentId: 1,
    age: 1,
    _id: 0
  }
).explain("executionStats");
```

Investigate whether the query can be covered by the index.

Look for the absence of a document-fetch stage in the relevant execution plan.

The exact stage representation can vary by execution engine and MongoDB version.

---

# 28. Common Indexing Mistakes ⚠️

| Mistake | Correct Engineering Approach |
|---|---|
| Creating an index on every field | Index actual workload patterns |
| Assuming an index always improves speed | Validate with execution statistics |
| Ignoring compound-index field order | Design around real filters and sorts |
| Ignoring write overhead | Measure read/write trade-offs |
| Treating COLLSCAN as always bad | Evaluate collection size and selectivity |
| Treating IXSCAN as automatically optimal | Inspect the complete winning plan |
| Creating duplicate indexes | Review existing index definitions |
| Ignoring multikey behaviour | Understand array index constraints |
| Using TTL as an exact timer | Remember expiration is asynchronous |
| Ignoring index storage | Include memory and disk costs |

---

# 29. AKTU and GATE Preparation 🎓

## Short-Answer Questions

1. Define database indexing.
2. What is a B-tree?
3. What is an `_id` index?
4. Define single-field index.
5. What is a compound index?
6. Define multikey index.
7. What is a unique index?
8. What is a partial index?
9. Define COLLSCAN.
10. Define IXSCAN.
11. What is a query planner?
12. What is a covered query?

## Long-Answer Questions

1. Explain indexing in MongoDB with suitable examples.
2. Describe the different types of MongoDB indexes.
3. Explain compound indexes and the importance of field order.
4. Explain the role of the query planner.
5. Differentiate collection scan and index scan.
6. Explain how `explain()` helps in query performance analysis.
7. Describe index selectivity.
8. Explain the ESR guideline.
9. Discuss the advantages and disadvantages of database indexing.
10. Explain the relationship between query execution and WiredTiger.

## GATE-Oriented Thinking

1. Analyse the effect of index selectivity on query execution.
2. Compare the likely usefulness of single-field and compound indexes.
3. Determine whether an index can support a filter and sort combination.
4. Explain why an index may not be selected.
5. Analyse the read/write trade-off of additional indexes.

---

# 30. Knowledge Check 🧠

### Q1. What is the primary purpose of an index?

A. Store application passwords  
B. Help locate documents efficiently  
C. Replace the database  
D. Encrypt documents  

**Answer: B** ✅

### Q2. Which index is automatically created for `_id` in a standard MongoDB collection?

A. Text index  
B. TTL index  
C. Unique `_id` index  
D. Hashed index  

**Answer: C** ✅

### Q3. What does COLLSCAN indicate?

A. Collection scan  
B. Column compression  
C. Cluster synchronisation  
D. Collection deletion  

**Answer: A** ✅

### Q4. What does IXSCAN indicate?

A. Index scan  
B. Index deletion  
C. Index compression  
D. Index encryption  

**Answer: A** ✅

### Q5. Which index type is associated with array-valued fields?

A. TTL  
B. Multikey  
C. Hashed only  
D. Text only  

**Answer: B** ✅

### Q6. What does a unique index enforce?

A. Document compression  
B. Unique indexed key values  
C. Automatic replication  
D. Automatic backup  

**Answer: B** ✅

### Q7. Which command helps inspect a query execution plan?

A. `dropDatabase()`  
B. `explain()`  
C. `insertOne()`  
D. `renameCollection()`  

**Answer: B** ✅

### Q8. What is a covered query?

A. A query answered using index information without fetching full documents  
B. A query that deletes every document  
C. A query that uses only regular expressions  
D. A query that cannot use indexes  

**Answer: A** ✅

---

# 31. Engineering Assignment — MongoDB Index Research Notebook 🧪

Create a notebook containing the following experiments.

## Part A — Index Foundations

Document:

- What an index is.
- How a B-tree organises keys.
- Why MongoDB uses indexes.
- What the `_id` index does.

## Part B — Index Types

Demonstrate:

- Single-field index.
- Compound index.
- Multikey index.
- Unique index.
- Partial index.
- TTL index.
- Text index.

## Part C — Query Execution

Capture and explain:

- COLLSCAN.
- IXSCAN.
- FETCH.
- Winning plan.
- Rejected plans where available.
- Total keys examined.
- Total documents examined.

## Part D — Performance Investigation

Compare:

1. Query without a suitable secondary index.
2. Query with a suitable index.
3. Query with a compound index.
4. Query using projection.
5. Query with a sort operation.

Record actual measurements from your environment.

Do not invent benchmark results.

## Part E — Engineering Report

For every experiment, document:

- Query workload.
- Initial index configuration.
- Changed index configuration.
- Execution-plan differences.
- Performance observations.
- Possible trade-offs.
- Final conclusion.

---

# 32. Module 04 Mastery Checklist 🏆

## Query Processing

- [ ] Explain query processing.
- [ ] Understand query planning.
- [ ] Understand execution plans.
- [ ] Explain collection scans.
- [ ] Explain index scans.
- [ ] Understand document fetching.

## Index Engineering

- [ ] Understand B-tree concepts.
- [ ] Understand the `_id` index.
- [ ] Create single-field indexes.
- [ ] Create compound indexes.
- [ ] Understand multikey indexes.
- [ ] Understand unique indexes.
- [ ] Understand partial indexes.
- [ ] Understand TTL indexes.
- [ ] Understand text and geospatial indexes.

## Query Optimisation

- [ ] Understand index selectivity.
- [ ] Understand the ESR guideline.
- [ ] Understand covered queries.
- [ ] Understand index intersection.
- [ ] Understand sorting with indexes.
- [ ] Understand index maintenance overhead.

## Diagnostic Skills

- [ ] Use `explain()`.
- [ ] Read execution statistics.
- [ ] Identify COLLSCAN.
- [ ] Identify IXSCAN.
- [ ] Compare candidate index strategies.
- [ ] Explain why a query may not use an index.

## Engineering Thinking

- [ ] Design indexes around workload.
- [ ] Consider read/write trade-offs.
- [ ] Avoid unnecessary indexes.
- [ ] Document performance experiments.
- [ ] Explain the reason behind an index decision.

---

# 33. Knowledge Bridge — Module 05 Is Next! 🔗

We have now understood:

- How MongoDB interprets queries.
- Why indexes exist.
- How B-tree structures organise keys.
- How different index types work.
- What query planners do.
- How collection scans differ from index scans.
- How execution statistics help diagnose queries.
- How WiredTiger connects query execution to storage.

But now a deeper question appears. 🤔

**What actually happens to a document when MongoDB writes it to persistent storage?**

How are documents organised physically?

How does WiredTiger manage data pages?

How do transactions work?

How does MongoDB handle concurrent operations?

How does it maintain durability after a crash?

These questions lead us to the final module of MongoDB L1.

---

# 🍃 MONGODB L1 — MODULE 04 COMPLETE

**Next Module:** Module 05 — Storage Engine, WiredTiger Internals, Transactions and Concurrency Foundations 🧱

**Your engineering mission:** Understand how MongoDB moves from logical documents and indexes to physical storage, transactions and reliable database operations. 🔥

Remember, bhai: an index is not magic. 😭

A good engineer does not just ask, "Can I create an index?"

A good engineer asks, "Why does this workload need this index, what does it cost, and how do I prove that it helps?" 😎
