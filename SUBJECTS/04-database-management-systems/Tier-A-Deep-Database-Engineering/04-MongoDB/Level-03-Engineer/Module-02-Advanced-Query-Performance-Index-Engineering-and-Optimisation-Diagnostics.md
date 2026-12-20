# 🍃 MongoDB L3 — Module 02
# Advanced Query Performance, Index Engineering and Optimisation Diagnostics 🔬

> 🎯 **Mission:** Develop the ability to investigate MongoDB query performance, understand query planner decisions, engineer efficient indexes, optimise aggregation pipelines, diagnose slow queries and validate improvements through controlled experiments. 🧠

---

# 1. 🧠 Welcome to Query Performance Engineering!

Imagine tum ek library mein gaye ho jahan 10 lakh books rakhi hain. 📚

Tumhe ek particular book chahiye: **"Database Engineering — Volume 03"**. 🔍

Librarian ke paas do choices hain. 🤔

**Method A — Search Everything**

Woh first shelf se search start karta hai, har book check karta hai aur tab tak search karta hai jab tak required book nahi milti. 😵‍💫

**Method B — Use the Catalogue**

Woh catalogue mein book ka title search karta hai, location find karta hai aur directly correct shelf par pahunch jaata hai. 😎

Database indexes isi catalogue ki tarah kaam karte hain. 🗂️

Lekin ek catch hai. 😏

Catalogue maintain karne mein bhi effort lagta hai, aur har possible search ke liye alag catalogue banana practical nahi hota. 📦

Yahi problem real database engineering mein aati hai. 🔥

## 1.1 What Is Query Performance?

Query performance describes how efficiently a database executes a request under a particular workload and system configuration. ⚡

It can be evaluated through several dimensions:

| Dimension | Meaning |
|---|---|
| Latency | How long one operation takes |
| Throughput | How many operations can be completed per unit of time |
| CPU usage | Processing resources consumed |
| Memory usage | Memory required by operations |
| Disk I/O | Storage read/write activity |
| Concurrency | Behaviour under simultaneous operations |
| Scalability | Ability to handle increasing workload |

🧠 A query is not automatically efficient just because it returns the correct result quickly once.

We must consider how it behaves repeatedly, under realistic data volume and concurrent workloads. 🏭

---

# 2. ⏱️ Understand Latency, Throughput and Performance

These three concepts are closely related, but they are not interchangeable. 🧩

## 2.1 Latency

Latency is the time taken for an operation to complete from the chosen measurement point. ⏱️

Example:

```text
Request sent:       10:00:00.000
Response received:  10:00:00.080
```

The observed duration is approximately:

\[
80\text{ milliseconds}
\]

In real applications, end-to-end latency may include:

- Application processing.
- Connection-pool waiting.
- Network communication.
- Server execution.
- Storage access.
- Result decoding.

Therefore, MongoDB's explain execution time is not the same thing as complete application request latency. ⚠️

## 2.2 Throughput

Throughput measures how much work a system completes during a given period. 📈

For example:

```text
Completed operations = 5,000
Measurement duration = 10 seconds
```

\[
Throughput = \frac{5000}{10}
\]

\[
= 500\ operations/second
\]

## 2.3 Latency vs Throughput

Imagine a restaurant. 🍽️

- Latency = Time taken to prepare one customer's order.
- Throughput = Number of orders completed every minute.

A restaurant may prepare one order quickly but handle very few customers simultaneously. 😅

Similarly, a database can have low single-query latency but poor throughput under concurrent workloads.

## 2.4 Percentile Latency

Average latency does not describe every request. 🧠

Suppose these request latencies are measured:

```text
10 ms
12 ms
13 ms
15 ms
18 ms
20 ms
25 ms
30 ms
80 ms
500 ms
```

The average is influenced by the slow request. 📊

Useful latency percentiles include:

| Metric | Interpretation |
|---|---|
| p50 | Median latency |
| p90 | 90% of observations are at or below this value |
| p95 | 95% of observations are at or below this value |
| p99 | 99% of observations are at or below this value |

The exact interpretation depends on the percentile calculation and measurement population. 🧠

**Why p99 matters:** A system may feel fast for most users while a small percentage experience extremely slow requests. 😵

---

# 3. 🔍 The Query Planner — MongoDB's Route Planner

Imagine Google Maps has multiple possible routes to your destination. 🗺️

One route is short but congested. 🚗

Another is longer but faster. 🚀

A third route may contain road closures. 🚧

A database query planner faces a similar decision. 🧠

It evaluates possible execution strategies and selects a plan according to its planning and execution mechanisms.

## 3.1 What Is a Query Plan?

A query plan describes how MongoDB intends to execute a database operation. 🧩

Consider:

```javascript
db.students.find({
    branch: "CSE",
    semester: 3
})
```

Possible approaches may include:

1. Scan the collection.
2. Use an index on `branch`.
3. Use an index on `semester`.
4. Use a compound index involving both fields.

The availability and suitability of these strategies depend on the actual indexes, query shape, data distribution and server version. ⚙️

## 3.2 Query Planner Lifecycle

```text
              QUERY
                |
                v
        QUERY REPRESENTATION
                |
                v
       AVAILABLE INDEXES
                |
                v
       CANDIDATE PLANS
                |
         +------+------+
         |      |      |
         v      v      v
       PLAN A PLAN B PLAN C
         |      |      |
         +------+------+
                |
                v
       PLAN SELECTION
                |
                v
        SELECTED PLAN
                |
                v
          EXECUTION
                |
                v
             RESULT
```

This is a conceptual illustration rather than an exact implementation sequence for every MongoDB release. 🔬

## 3.3 Winning Plan

The selected execution plan is commonly represented in explain output as the winning plan. 🏆

Example:

```javascript
db.students.find({
    branch: "CSE"
}).explain("queryPlanner")
```

Look for:

```text
queryPlanner
    winningPlan
```

The structure and stage names depend on the execution engine and MongoDB version. ⚠️

## 3.4 Rejected Plans

MongoDB may evaluate alternative candidate plans. 🧠

Explain output can include information about rejected plans.

A rejected plan is not necessarily a universally bad plan. 😄

It may simply be less suitable for the particular query and observed planning conditions.

---

# 4. 🧬 Query Shape — Recognising Similar Queries

Imagine two students submit the same type of examination question with different numerical values. 📝

The structure of the question is similar, even though the values differ.

Database query shape is a useful way to reason about the structural characteristics of queries. 🧠

Consider:

```javascript
db.students.find({
    semester: 3
})
```

And:

```javascript
db.students.find({
    semester: 5
})
```

They have the same general filter structure, but different literal values.

Now consider:

```javascript
db.students.find({
    branch: "CSE",
    semester: 3
})
```

This has a different filter structure.

Query-shape and plan-cache behaviour are important when investigating repeated workloads. 🔍

MongoDB's exact query-shape representation and plan-cache behaviour are version-dependent. ⚠️

## 4.1 Why Query Shape Matters

Suppose your application generates thousands of similar queries.

Instead of investigating every request independently, you can group similar query patterns and study:

- Common filter fields.
- Sort requirements.
- Projection requirements.
- Index availability.
- Frequency.
- Execution behaviour.

This helps identify high-impact optimisation opportunities. 🚀

---

# 5. 🌳 Index Engineering — More Than Creating Indexes

Now we enter the heart of this module. 🔥

An index is an additional data structure that helps MongoDB locate documents efficiently for supported query patterns. 🔍

Example:

```javascript
db.students.createIndex({
    email: 1
})
```

The value `1` specifies ascending index order. 📈

For descending order, MongoDB uses:

```javascript
db.students.createIndex({
    createdAt: -1
})
```

An index is not a magical speed button. 🪄

It consumes storage, requires maintenance and may introduce write overhead. ⚠️

---

# 6. 🧱 Types of MongoDB Indexes

MongoDB supports several index types for different access patterns. 🧠

## 6.1 Single-Field Index

An index on one field. 🔍

```javascript
db.students.createIndex({
    email: 1
})
```

Useful for queries such as:

```javascript
db.students.find({
    email: "aman@example.test"
})
```

## 6.2 Compound Index

An index containing multiple fields. 🧩

```javascript
db.students.createIndex({
    branch: 1,
    semester: 1
})
```

Useful for supported query patterns involving these fields.

Example:

```javascript
db.students.find({
    branch: "CSE",
    semester: 3
})
```

Compound indexes require careful field ordering. 🧠

## 6.3 Multikey Index

MongoDB creates a multikey index when an indexed field contains array values. 📦

Example document:

```javascript
{
    name: "Aman",
    skills: [
        "Python",
        "C++",
        "MongoDB"
    ]
}
```

Create an index:

```javascript
db.students.createIndex({
    skills: 1
})
```

MongoDB indexes array elements according to multikey-index rules.

⚠️ Compound multikey indexes have restrictions, including restrictions involving multiple indexed array fields in the same document.

## 6.4 Text Index

Text indexes support text search over string content. 📚

Example:

```javascript
db.articles.createIndex({
    title: "text",
    content: "text"
})
```

Query:

```javascript
db.articles.find({
    $text: {
        $search: "database engineering"
    }
})
```

Text-index capabilities and behaviour have limitations compared with specialised search systems. 🔍

## 6.5 Geospatial Index

Geospatial indexes support queries involving geographic data. 🌍

MongoDB supports index types such as `2dsphere` for spherical geometry queries.

Example:

```javascript
db.places.createIndex({
    location: "2dsphere"
})
```

A suitable GeoJSON field might look like:

```javascript
{
    name: "Library",
    location: {
        type: "Point",
        coordinates: [77.2090, 28.6139]
    }
}
```

Remember that GeoJSON coordinates use longitude first and latitude second. 🧭

## 6.6 Hashed Index

Hashed indexes store hashed values for supported equality-oriented access patterns. 🔐

Example:

```javascript
db.students.createIndex({
    studentId: "hashed"
})
```

Hashed indexes have important limitations and are not a general replacement for ordinary indexes, especially for range queries. ⚠️

## 6.7 Wildcard Index

Wildcard indexes can support queries across fields whose names or structures are not fully known in advance. 🌿

Example:

```javascript
db.products.createIndex({
    "$**": 1
})
```

Wildcard indexes should be used carefully because broad indexing can create storage and maintenance overhead.

## 6.8 Unique Index

A unique index enforces uniqueness for indexed key values according to MongoDB's index rules. 🛡️

Example:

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

This prevents duplicate indexed email values where the index rules apply.

Remember that missing fields and `null` values have specific unique-index behaviour. 🧠

## 6.9 Partial Index

A partial index contains entries only for documents matching a specified filter expression. 🎯

Example:

```javascript
db.students.createIndex(
    {
        email: 1
    },
    {
        partialFilterExpression: {
            active: true
        }
    }
)
```

This can be useful when queries consistently target the indexed subset.

MongoDB must be able to establish that using the partial index will not omit documents required by the query. ⚠️

## 6.10 Sparse Index

A sparse index skips documents that do not contain the indexed field. 🌱

Example:

```javascript
db.students.createIndex(
    {
        scholarshipId: 1
    },
    {
        sparse: true
    }
)
```

Sparse and partial indexes are not interchangeable.

A partial index provides more flexible filtering conditions. 🧠

---

# 7. 🧠 Compound Indexes — The Most Important Index Engineering Skill

Suppose you have a collection:

```javascript
students
```

And your application frequently executes:

```javascript
db.students.find({
    branch: "CSE",
    semester: 3
})
```

You create:

```javascript
db.students.createIndex({
    branch: 1,
    semester: 1
})
```

This is a compound index. 🧩

But why does field order matter? 🤔

## 7.1 Think of a Dictionary

Imagine a dictionary sorted first by surname and then by first name. 📖

If you know the surname, you can locate a relevant section.

If you know both surname and first name, you can narrow the search further.

But knowing only the first name may not be enough to efficiently navigate a dictionary primarily sorted by surname.

Compound indexes behave conceptually in a similar way because their keys are organised according to field order.

## 7.2 Compound Index Visualisation

Index:

```javascript
{
    branch: 1,
    semester: 1,
    createdAt: -1
}
```

Conceptually:

```text
BRANCH
  |
  +--- CSE
  |      |
  |      +--- Semester 3
  |      |       |
  |      |       +--- Newest records
  |      |
  |      +--- Semester 4
  |
  +--- ECE
         |
         +--- Semester 3
```

The actual index is an ordered index structure, not a literal tree of text labels. 🌳

## 7.3 The ESR Guideline

MongoDB index design commonly uses the **ESR guideline**:

- E — Equality.
- S — Sort.
- R — Range.

It helps organise compound-index fields for many query patterns. 🧠

### Equality

Fields compared using equality conditions.

Example:

```javascript
{
    branch: "CSE"
}
```

### Sort

Fields used for ordering results.

Example:

```javascript
.sort({
    createdAt: -1
})
```

### Range

Fields using range operators.

Example:

```javascript
{
    semester: {
        $gte: 3
    }
}
```

### Example Query

```javascript
db.students.find({
    branch: "CSE",
    semester: {
        $gte: 3
    }
}).sort({
    createdAt: -1
})
```

One possible index design to investigate is:

```javascript
db.students.createIndex({
    branch: 1,
    createdAt: -1,
    semester: 1
})
```

Another ordering may be appropriate depending on selectivity, sort requirements and workload.

**ESR is a design guideline, not an unconditional formula.** ⚠️

Always validate the candidate index with explain plans and realistic measurements.

## 7.4 Compound Index Prefixes

For an index:

```javascript
{
    branch: 1,
    semester: 1,
    createdAt: -1
}
```

Its prefixes include:

```text
1. branch
2. branch + semester
3. branch + semester + createdAt
```

Queries using appropriate prefixes may benefit from this index.

A query using only `semester` generally cannot use the compound index as efficiently as a query beginning with `branch`, although MongoDB may sometimes use index strategies such as index scanning in particular circumstances.

Do not assume every non-prefix query is impossible; inspect the actual plan. 🔍

---

# 8. 🎯 Selectivity and Cardinality

Two important concepts influence index effectiveness. 🧠

## 8.1 Selectivity

Selectivity describes how effectively a predicate narrows down the candidate documents. 🎯

Imagine a collection of 100,000 students.

Query A:

```javascript
{
    branch: "CSE"
}
```

Suppose it matches 40,000 documents.

Query B:

```javascript
{
    email: "aman@example.test"
}
```

Suppose it matches one document.

The email predicate is more selective in this illustrative example.

## 8.2 Cardinality

Cardinality refers to the number of distinct values represented by a field or dataset, depending on the context in which the term is used.

Example:

| Field | Possible Distinct Values |
|---|---:|
| Gender category | Small number |
| Semester | 8 |
| Branch | 10 |
| Email | Potentially very large |

A field with many distinct values may offer higher selectivity for certain equality queries.

But high cardinality does not automatically make every index useful. ⚠️

The workload and query pattern still determine value.

## 8.3 A Simple Selectivity Example

Suppose:

```text
Total documents = 100,000
Matching documents = 1,000
```

\[
Selectivity = \frac{1000}{100000}
\]

\[
= 0.01 = 1\%
\]

This means 1% of the collection matches.

This ratio is a useful way to understand filtering behaviour, not a complete MongoDB planner cost model.

---

# 9. 📦 Covered Queries — Retrieve Less, Work Less

A covered query is a query that can be answered entirely using an index without fetching the full documents from the collection. 🎯

Imagine you need only a student's email address and student number.

You don't need their complete profile, address, activity history and course records. 😄

## 9.1 Example

Create an index:

```javascript
db.students.createIndex({
    studentNumber: 1,
    email: 1
})
```

Run:

```javascript
db.students.find(
    {
        studentNumber: 1001
    },
    {
        _id: 0,
        studentNumber: 1,
        email: 1
    }
)
```

The query may be covered by the index if the required filter and returned fields are available in the index and other coverage conditions are satisfied.

## 9.2 Why Exclude `_id`?

MongoDB includes `_id` by default in many projections.

If `_id` is not included in the index, explicitly excluding it may be necessary for the intended covered-query design.

## 9.3 How to Verify

```javascript
db.students.find(
    {
        studentNumber: 1001
    },
    {
        _id: 0,
        studentNumber: 1,
        email: 1
    }
).explain("executionStats")
```

Inspect the execution plan.

A covered query commonly avoids a collection-document fetch stage for the required result.

However, explain output differs across execution engines and versions. 🔬

---

# 10. 🔍 Index Intersection

Sometimes MongoDB can use more than one index to support a query. 🧩

This is known as index intersection.

Imagine you have two catalogues:

- One catalogue sorted by branch.
- Another catalogue sorted by semester.

A query asks for students who belong to CSE and semester 3.

The database may combine useful information from multiple indexes in some circumstances.

Example indexes:

```javascript
db.students.createIndex({
    branch: 1
})

db.students.createIndex({
    semester: 1
})
```

Query:

```javascript
db.students.find({
    branch: "CSE",
    semester: 3
})
```

MongoDB may consider index-intersection strategies depending on the query and planner behaviour.

But do not assume that two single-field indexes are always equivalent to a suitable compound index.

A compound index may provide better performance for an important repeated query pattern. ⚠️

---

# 11. 🧠 Index Cost — Why More Indexes Can Make Things Worse

Imagine every time you update a student's profile, the database must update 25 different catalogues. 😵‍💫

More indexes can increase the work required for writes.

## 11.1 Index Costs

Indexes introduce:

- Disk-space consumption.
- Memory pressure.
- Insert maintenance.
- Update maintenance.
- Delete maintenance.
- Build and rebuild costs.
- Additional operational complexity.

## 11.2 The Index Trade-Off

```text
             ADD INDEX
                 |
        +--------+--------+
        |                 |
        v                 v
    READ BENEFIT       WRITE COST
        |                 |
        v                 v
  Faster lookup       More maintenance
        |                 |
        +--------+--------+
                 |
                 v
           WORKLOAD TRADE-OFF
```

A good index portfolio supports important workload patterns without creating unnecessary overhead.

## 11.3 Index Redundancy

Suppose you have:

```javascript
{ branch: 1 }
```

And:

```javascript
{ branch: 1, semester: 1 }
```

The compound index has the same leading prefix as the single-field index.

Depending on sort requirements, uniqueness, partial filters, collation and other properties, the single-field index may be redundant.

But do not delete it blindly.

First inspect actual workload usage and index behaviour.

---

# 12. 📊 Advanced Explain Analysis

Now let's learn how to investigate execution plans systematically. 🔬

MongoDB supports explain verbosity modes such as:

```javascript
.explain("queryPlanner")
```

```javascript
.explain("executionStats")
```

```javascript
.explain("allPlansExecution")
```

Their output provides different levels of planning and execution information.

## 12.1 Query Planner Mode

```javascript
db.students.find({
    branch: "CSE"
}).explain("queryPlanner")
```

Use this to inspect:

- Query planner information.
- Winning plan.
- Rejected plans.
- Index information.
- Plan structure.

## 12.2 Execution Statistics Mode

```javascript
db.students.find({
    branch: "CSE"
}).explain("executionStats")
```

Useful fields include:

| Field | Interpretation |
|---|---|
| `nReturned` | Number of returned documents |
| `totalDocsExamined` | Documents examined |
| `totalKeysExamined` | Index keys examined |
| `executionTimeMillis` | Reported execution duration |
| `executionStages` | Execution-stage information |

## 12.3 All Plans Execution Mode

```javascript
db.students.find({
    branch: "CSE"
}).explain("allPlansExecution")
```

This can expose additional information about candidate plans and their trial execution.

The exact information available depends on query type and MongoDB version.

## 12.4 Important Performance Ratios

### Documents Examined per Returned Document

\[
D = \frac{totalDocsExamined}{nReturned}
\]

### Keys Examined per Returned Document

\[
K = \frac{totalKeysExamined}{nReturned}
\]

These are useful diagnostic heuristics when `nReturned` is greater than zero.

Example:

```text
Documents examined = 10,000
Keys examined      = 100
Documents returned = 10
```

\[
D = \frac{10000}{10} = 1000
\]

\[
K = \frac{100}{10} = 10
\]

This suggests substantial document examination relative to returned results.

However, these ratios do not independently prove that an index is wrong.

For example:

- A query returning many records may legitimately examine many documents.
- An empty-result query needs a different interpretation.
- A count or aggregation operation may have different execution characteristics.
- A query can be efficient while returning a large result set.

---

# 13. 🧪 Query Optimisation Laboratory — Before and After

Now we will perform a controlled experiment.

We will create a dataset, execute a query, inspect its plan, introduce an index and compare the results.

## 13.1 Prepare the Dataset

Use an isolated development database.

```javascript
use query_performance_lab

db.students.drop()

const batchSize = 1000
const total = 50000

for (let start = 0; start < total; start += batchSize) {
    const batch = []

    for (
        let i = start;
        i < Math.min(start + batchSize, total);
        i++
    ) {
        batch.push({
            studentNumber: i,
            name: "Student " + i,
            branch: i % 4 === 0 ? "CSE" : "ECE",
            semester: (i % 8) + 1,
            active: i % 3 !== 0
        })
    }

    db.students.insertMany(batch)
}
```

This creates a repeatable dataset with 50,000 documents.

## 13.2 Baseline Query

```javascript
db.students.find({
    studentNumber: 25000
}).explain("executionStats")
```

Record:

- Winning plan.
- Documents examined.
- Keys examined.
- Documents returned.
- Reported execution time.

## 13.3 Create an Index

```javascript
db.students.createIndex({
    studentNumber: 1
})
```

## 13.4 Run the Same Query Again

```javascript
db.students.find({
    studentNumber: 25000
}).explain("executionStats")
```

Compare both outputs.

## 13.5 Record the Results

| Metric | Before Index | After Index |
|---|---|---|
| Winning plan | Record actual result | Record actual result |
| Documents examined | Measure | Measure |
| Keys examined | Measure | Measure |
| Documents returned | Measure | Measure |
| Execution time | Measure | Measure |

⚠️ Do not fill this table with invented performance numbers. Run the experiment and record the actual output.

## 13.6 What Should You Learn?

- Whether the execution plan changed.
- Whether document examination changed.
- Whether index keys were examined.
- Whether the index helped this query.
- Whether index creation introduced additional storage.

The purpose is not to prove that indexes always make queries faster.

The purpose is to understand the evidence behind a performance decision. 🧠

---

# 14. 🧩 Aggregation Pipeline Optimisation

MongoDB aggregation is a powerful data-processing framework.

Example:

```javascript
db.orders.aggregate([
    {
        $match: {
            status: "completed"
        }
    },
    {
        $group: {
            _id: "$customerId",
            totalAmount: {
                $sum: "$amount"
            }
        }
    }
])
```

The pipeline processes documents through stages.

## 14.1 Think of an Aggregation Pipeline as a Factory Conveyor Belt

```text
      RAW DOCUMENTS
             |
             v
        $MATCH
       FILTERING
             |
             v
        $PROJECT
       TRANSFORMING
             |
             v
         $GROUP
       CALCULATING
             |
             v
         $SORT
       ORDERING
             |
             v
         OUTPUT
```

Each stage transforms or filters the stream of documents.

## 14.2 Place Selective Filtering Early

Consider:

```javascript
db.orders.aggregate([
    {
        $match: {
            status: "completed"
        }
    },
    {
        $group: {
            _id: "$customerId",
            totalAmount: {
                $sum: "$amount"
            }
        }
    }
])
```

Filtering early can reduce the amount of data processed by later stages.

An initial `$match` can use suitable indexes in many circumstances.

However, MongoDB's optimiser may rewrite parts of a pipeline, so the actual execution plan must be inspected. 🔍

## 14.3 Use Projection Carefully

Example:

```javascript
{
    $project: {
        customerId: 1,
        amount: 1,
        status: 1
    }
}
```

Projection can reduce the fields passed to later processing.

But inserting `$project` at the beginning does not automatically improve every aggregation.

MongoDB can perform projection optimisation internally. ⚠️

## 14.4 Avoid Unnecessary `$unwind`

Suppose:

```javascript
{
    student: "Aman",
    skills: [
        "Python",
        "C++",
        "MongoDB"
    ]
}
```

Using:

```javascript
{
    $unwind: "$skills"
}
```

creates separate pipeline documents for array elements.

One input document can become three output documents.

Large arrays can therefore increase the amount of processing significantly.

Use `$unwind` when the required result actually needs element-level processing.

## 14.5 `$lookup` Performance

`$lookup` performs a left outer join-like operation between collections.

Example:

```javascript
db.orders.aggregate([
    {
        $lookup: {
            from: "students",
            localField: "studentId",
            foreignField: "_id",
            as: "student"
        }
    }
])
```

Important considerations:

- Indexes on join fields.
- Number of matching records.
- Collection sizes.
- Cardinality.
- Data modelling choices.
- Output document growth.

Do not assume `$lookup` is always slow or always fast.

Measure the actual workload. 🔬

## 14.6 Aggregation Explain

Use:

```javascript
db.orders.explain("executionStats").aggregate([
    {
        $match: {
            status: "completed"
        }
    },
    {
        $group: {
            _id: "$studentId",
            total: {
                $sum: "$amount"
            }
        }
    }
])
```

Inspect the available execution information and stage details.

---

# 15. 📄 Pagination Engineering

Pagination is common in real applications.

Imagine a learning platform showing 20 lessons per page. 📚

A beginner might write:

```javascript
db.lessons.find({})
    .skip(100000)
    .limit(20)
```

This can become inefficient for deep pagination because MongoDB may need to advance through many preceding results.

## 15.1 Offset Pagination

```javascript
db.lessons.find({
    courseId: "CSE101"
})
.sort({
    _id: 1
})
.skip(40)
.limit(20)
```

Advantages:

- Easy to understand.
- Supports direct page-number navigation.
- Convenient for smaller datasets.

Disadvantages:

- Deep offsets can become expensive.
- Concurrent inserts and deletes can shift page boundaries.
- Large skips may require substantial traversal work.

## 15.2 Keyset Pagination

Keyset pagination uses the last observed sort key to continue from a known position.

Imagine reading a book and bookmarking the last paragraph rather than counting every paragraph from the beginning. 📖

Example:

```javascript
db.lessons.find({
    courseId: "CSE101",
    _id: {
        $gt: ObjectId("650000000000000000000001")
    }
})
.sort({
    _id: 1
})
.limit(20)
```

This is a simplified example using `_id` as the cursor.

A suitable index should support the filter and sort pattern.

For example:

```javascript
db.lessons.createIndex({
    courseId: 1,
    _id: 1
})
```

## 15.3 Why Keyset Pagination Can Be Better

- Avoids repeatedly skipping large offsets.
- Uses a stable continuation key.
- Can perform well with a suitable index.
- Supports efficient sequential browsing.

However, it does not naturally provide arbitrary page-number jumps.

Also, the cursor key should provide a deterministic ordering, usually with a unique tie-breaker.

## 15.4 Cursor-Based Pagination with Two Fields

Suppose lessons are sorted by:

```javascript
{
    createdAt: -1,
    _id: -1
}
```

The next-page filter must account for both fields.

Conceptually:

```javascript
{
    $or: [
        {
            createdAt: {
                $lt: lastCreatedAt
            }
        },
        {
            createdAt: lastCreatedAt,
            _id: {
                $lt: lastId
            }
        }
    ]
}
```

Supporting index:

```javascript
db.lessons.createIndex({
    courseId: 1,
    createdAt: -1,
    _id: -1
})
```

This approach provides deterministic ordering when the cursor values are handled correctly.

---

# 16. 🔒 Collation and Index Compatibility

Collation defines language-specific string comparison rules, including aspects such as case and accent sensitivity.

Example:

```javascript
db.students.createIndex(
    {
        name: 1
    },
    {
        collation: {
            locale: "en",
            strength: 2
        }
    }
)
```

A query can specify collation:

```javascript
db.students.find({
    name: "AMAN"
}).collation({
    locale: "en",
    strength: 2
})
```

The query and index collation must be compatible for the index to support the relevant string comparison operation.

Do not assume that an ordinary binary-order index will automatically support every case-insensitive comparison. ⚠️

---

# 17. 🧮 Sort Optimisation

Sorting can be expensive when MongoDB cannot obtain the required order directly from a suitable index.

Example:

```javascript
db.students.find({
    branch: "CSE"
}).sort({
    semester: -1
})
```

One possible index to investigate:

```javascript
db.students.createIndex({
    branch: 1,
    semester: -1
})
```

## 17.1 Why Index Order Matters

A suitable index may provide documents in the required sort order without a separate blocking sort operation.

However, sort support depends on:

- Index field order.
- Sort direction.
- Query predicates.
- Compound-index rules.
- Collation.
- Multikey behaviour.
- Planner decisions.

## 17.2 Mixed Sort Directions

For example:

```javascript
db.students.createIndex({
    branch: 1,
    createdAt: -1
})
```

This supports certain matching sort patterns.

Compound index direction combinations matter.

A query that requests an incompatible sort pattern may require a separate sort.

Use `explain()` to verify the actual plan.

---

# 18. 🐢 Slow Query Investigation

Suppose users report:

> "The dashboard takes too long to load." 😭

Do not immediately create an index.

First identify which database operation is slow.

## 18.1 Investigation Workflow

```text
             USER REPORT
                  |
                  v
          IDENTIFY SLOW ENDPOINT
                  |
                  v
          TRACE DATABASE REQUEST
                  |
                  v
          CAPTURE QUERY PATTERN
                  |
                  v
            RUN EXPLAIN
                  |
                  v
          INSPECT INDEX USAGE
                  |
                  v
          CHECK SYSTEM METRICS
                  |
                  v
          FORM HYPOTHESIS
                  |
                  v
          TEST A CHANGE
                  |
                  v
          MEASURE AGAIN
```

## 18.2 What to Investigate

### Query-level evidence

- Query filter.
- Sort pattern.
- Projection.
- Execution plan.
- Documents examined.
- Keys examined.
- Returned documents.

### Application-level evidence

- Request latency.
- Connection-pool waiting.
- Number of database round trips.
- Result size.
- Serialization overhead.
- Retry behaviour.

### Server-level evidence

- CPU.
- Memory.
- WiredTiger cache.
- Storage I/O.
- Connections.
- Active operations.
- Replication state where relevant.

## 18.3 Profiler Awareness

MongoDB provides database profiling capabilities that can help investigate operations.

The profiler is configured through database profiling settings.

Example inspection:

```javascript
db.getProfilingStatus()
```

Profiler configuration and available fields depend on MongoDB version and environment.

⚠️ Profiling can introduce overhead and may collect sensitive query information.

Use it carefully, especially in production.

Do not enable aggressive profiling without understanding the operational impact.

---

# 19. 📊 Index Usage Investigation

MongoDB provides index usage statistics through `$indexStats`.

Example:

```javascript
db.students.aggregate([
    {
        $indexStats: {}
    }
])
```

These statistics can help identify indexes that have been used within the relevant observation period.

## 19.1 What to Look For

- Index name.
- Access operations.
- Usage patterns.
- Observation period.
- Server context.

## 19.2 Important Warning

An index showing low usage does not automatically mean it is safe to delete. ⚠️

It may support:

- Infrequent administrative queries.
- Monthly reports.
- Critical recovery operations.
- Seasonal workloads.
- Rare but important endpoints.

Before removing an index, inspect the complete workload and operational requirements.

---

# 20. ⚖️ Query Plan Cache and Plan Stability

MongoDB can cache query plans for relevant query shapes.

This can reduce repeated planning work.

However, plan-cache behaviour is more complex than simply remembering one plan forever. 🧠

The server may re-evaluate plans under relevant conditions.

When investigating a performance regression, consider:

- Query shape changes.
- Index changes.
- Data distribution changes.
- Plan-cache state.
- MongoDB version changes.
- Different parameter values.
- Different workload conditions.

Do not assume that a plan selected previously must remain optimal indefinitely.

Plan-cache commands and diagnostic interfaces can change across MongoDB releases.

Consult version-specific documentation before using plan-cache management commands.

---

# 21. 🔥 Advanced Performance Problem — N+1 Query Pattern

This is a common application-level performance problem.

Suppose your application retrieves 100 students.

Then it executes another query for every student's profile.

```text
QUERY 1: Get 100 students
       |
       +--- QUERY 2: Profile of student 1
       +--- QUERY 3: Profile of student 2
       +--- QUERY 4: Profile of student 3
       |
       ...
       |
       +--- QUERY 101: Profile of student 100
```

This is called an N+1 query pattern.

## 21.1 Why It Is a Problem

- More network round trips.
- More database requests.
- Higher application overhead.
- Potential connection contention.
- Increased latency.

## 21.2 Possible Solutions

Depending on the data model and workload:

- Batch queries.
- Fetch related information together.
- Use aggregation with `$lookup`.
- Embed frequently accessed related data.
- Cache suitable read-heavy data.
- Redesign the application access pattern.

Example batching:

```javascript
db.profiles.find({
    studentId: {
        $in: studentIds
    }
})
```

This can replace many individual lookups with fewer requests.

But avoid creating enormous `$in` arrays without considering request size, index behaviour and workload limits.

---

# 22. 🧪 Practical Lab — Compound Index Engineering

Let's create a realistic experiment.

## Step 1 — Create Orders Dataset

```javascript
use index_engineering_lab

db.orders.drop()

const total = 50000
const batchSize = 1000

for (let start = 0; start < total; start += batchSize) {
    const batch = []

    for (
        let i = start;
        i < Math.min(start + batchSize, total);
        i++
    ) {
        batch.push({
            orderNumber: i,
            customerId: i % 5000,
            status: i % 4 === 0
                ? "completed"
                : "pending",
            amount: (i % 100) * 10,
            createdAt: new Date(
                1700000000000 + i * 1000
            )
        })
    }

    db.orders.insertMany(batch)
}
```

## Step 2 — Run a Query

```javascript
db.orders.find({
    customerId: 100,
    status: "completed"
}).sort({
    createdAt: -1
}).limit(20).explain("executionStats")
```

## Step 3 — Create a Candidate Compound Index

```javascript
db.orders.createIndex({
    customerId: 1,
    status: 1,
    createdAt: -1
})
```

## Step 4 — Repeat the Query

Run the same explain command.

## Step 5 — Compare

Record:

| Metric | Baseline | Candidate Index |
|---|---|---|
| Winning plan | Actual output | Actual output |
| Documents examined | Actual output | Actual output |
| Keys examined | Actual output | Actual output |
| Returned documents | Actual output | Actual output |
| Sort stage | Actual output | Actual output |
| Reported execution time | Actual output | Actual output |

## Step 6 — Form an Engineering Conclusion

Answer:

1. Did MongoDB select the new index?
2. Did document examination change?
3. Did the sort strategy change?
4. Did index-key examination increase?
5. Did the index improve the target workload?
6. What additional workloads should be tested?

---

# 23. 🧪 Practical Lab — Compare Index Designs

We will now compare two candidate indexes.

Candidate A:

```javascript
db.orders.createIndex({
    customerId: 1
})
```

Candidate B:

```javascript
db.orders.createIndex({
    customerId: 1,
    status: 1,
    createdAt: -1
})
```

Target query:

```javascript
db.orders.find({
    customerId: 100,
    status: "completed"
}).sort({
    createdAt: -1
}).limit(20)
```

Test each design independently in an isolated environment.

Record:

- Index storage.
- Execution plan.
- Documents examined.
- Keys examined.
- Sort behaviour.
- Query latency under repeated execution.
- Write performance impact.

Do not retain both indexes automatically.

The final index portfolio should be based on the complete workload rather than one isolated query.

---

# 24. 📈 Benchmarking — Prove That Your Optimisation Works

An engineer does not say:

> "I think this query became faster." 😅

An engineer says:

> "I measured the baseline, applied a controlled change and compared the results under equivalent conditions." 🧠

## 24.1 What Is Benchmarking?

Benchmarking is the systematic measurement of system performance under defined conditions.

A useful benchmark records:

- Dataset size.
- Dataset distribution.
- MongoDB version.
- Hardware.
- Configuration.
- Indexes.
- Workload.
- Concurrency.
- Measurement duration.
- Latency percentiles.
- Throughput.
- Resource usage.

## 24.2 A Proper Benchmark Workflow

```text
       DEFINE PERFORMANCE QUESTION
                   |
                   v
          PREPARE DATASET
                   |
                   v
         RECORD ENVIRONMENT
                   |
                   v
          MEASURE BASELINE
                   |
                   v
          CHANGE ONE VARIABLE
                   |
                   v
          REPEAT WORKLOAD
                   |
                   v
          MEASURE RESULTS
                   |
                   v
          COMPARE AND EXPLAIN
```

## 24.3 Control Your Variables

Suppose you change:

- Index design.
- MongoDB configuration.
- Dataset size.
- Hardware.
- Application code.

All at the same time.

Now you cannot confidently identify which change caused the result. 😵‍💫

Change one major variable at a time whenever possible.

## 24.4 Cold vs Warm Cache

A warm-cache test may benefit from previously accessed data being available in memory.

A cold-cache test attempts to measure behaviour without the same cache advantage.

However, clearing caches safely and reproducibly is difficult.

Do not casually drop operating-system caches or restart production services to create a cold-cache test.

Document the cache conditions and understand what your experiment actually measures.

---

# 25. 🧰 Performance Testing Tools

Useful tools include:

| Tool | Purpose |
|---|---|
| `mongosh` | Interactive database investigation |
| `explain()` | Query execution analysis |
| `mongostat` | Server activity monitoring |
| `mongotop` | Collection read/write activity |
| MongoDB Profiler | Operation-level profiling |
| YCSB | Workload benchmarking |
| PyMongo | Application-level testing |
| pytest | Repeatable automated tests |
| Docker | Isolated test environments |
| Linux monitoring tools | CPU, memory and I/O investigation |

YCSB is a benchmarking framework that supports configurable workloads for comparing database systems.

Do not treat one benchmark score as proof that a database is universally faster than another.

Workload design determines what the benchmark actually measures.

---

# 26. 🚨 Common Query Performance Problems

| Problem | Possible Cause | Investigation |
|---|---|---|
| Slow equality query | Missing or unsuitable index | Explain plan |
| Slow sorting | No suitable sort-supporting index | Inspect sort stages |
| Deep pagination | Large `skip` value | Consider keyset pagination |
| High write latency | Too many indexes or contention | Inspect write workload |
| Slow aggregation | Large intermediate result sets | Explain pipeline |
| Slow `$lookup` | Large join workload or unsuitable index | Inspect join pattern |
| High application latency | Connection pool or network overhead | Trace application request |
| High p99 latency | Tail-latency bottleneck | Measure percentiles |
| Increasing storage | Index growth or data growth | Inspect storage statistics |
| Unstable query performance | Workload or plan changes | Compare plans and distributions |

A symptom can have several possible causes.

Never treat this table as an automatic diagnosis engine. 🔬

---

# 27. 🏭 Industry Case Study — DHritii Learning Platform

Imagine DHritii stores lesson progress in MongoDB as a hypothetical architecture exercise.

We are not assuming the current DHritii implementation uses MongoDB for this workload. 🧠

## 27.1 Example Document

```javascript
{
    studentId: "STU-1001",
    courseId: "CSE-101",
    lessonId: "DBMS-05",
    status: "completed",
    score: 92,
    completedAt: ISODate("2026-12-20T10:00:00Z")
}
```

The dashboard needs to display:

- Completed lessons.
- Course progress.
- Recent activity.
- Latest quiz results.

## 27.2 Identify the Query Pattern

Example:

```javascript
db.lessonProgress.find({
    studentId: "STU-1001",
    courseId: "CSE-101"
}).sort({
    completedAt: -1
}).limit(20)
```

## 27.3 Candidate Index

```javascript
db.lessonProgress.createIndex({
    studentId: 1,
    courseId: 1,
    completedAt: -1
})
```

Why this candidate?

- `studentId` is an equality filter.
- `courseId` is an equality filter.
- `completedAt` supports the requested ordering.

This is a candidate to test, not a guaranteed optimal index.

## 27.4 Additional Engineering Questions

1. How many progress records exist per student?
2. Does the application need all historical records?
3. Could a summary document serve the dashboard?
4. Would embedding selected progress information be appropriate?
5. Is pagination required?
6. How frequently are progress records updated?
7. What is the read/write ratio?
8. What is the cost of maintaining the index?

## 27.5 Architectural Decision

A database engineer might evaluate:

- A detailed event collection.
- A materialised progress summary.
- A compound index for recent activity.
- A separate analytics workload.

The right choice depends on data volume, consistency requirements, update patterns and product behaviour.

---

# 28. 🧠 Advanced Engineering Concepts to Explore

These concepts extend beyond ordinary index creation and should become part of your ongoing database engineering knowledge. 🚀

## 28.1 Query Optimisation vs Data Modelling

Sometimes the best optimisation is not an index.

It may be a better data model.

For example, if an application repeatedly performs expensive joins to retrieve information that is frequently read together, embedding selected data may be worth evaluating.

But duplicated data creates consistency and update challenges.

## 28.2 Read/Write Workload Balance

A read-heavy system and a write-heavy system may need different index portfolios.

An index that benefits a dashboard query may increase write costs for a high-volume event-ingestion workload.

## 28.3 Index Build Operations

Index creation can consume CPU, memory and storage resources.

In production, evaluate:

- Build duration.
- Available disk space.
- Replication behaviour.
- Deployment strategy.
- Operational impact.
- Rollback plan.

Do not experiment with index builds on a critical production database without an approved operational plan.

## 28.4 Data Distribution

Two collections with the same number of documents can have very different distributions.

Example:

```text
Dataset A:
CSE = 50%
ECE = 50%

Dataset B:
CSE = 99%
ECE = 1%
```

The same query can behave differently across these datasets.

This is why realistic data distribution matters during benchmarking.

---

# 29. 🧠 AKTU and GATE Preparation

## Short Answer Questions

**Q1. What is query optimisation?**

Query optimisation is the process of selecting or improving execution strategies to perform database operations efficiently.

**Q2. What is a compound index?**

A compound index is an index containing multiple fields.

**Q3. What is selectivity?**

Selectivity describes how effectively a query predicate narrows the candidate result set.

**Q4. What is a covered query?**

A covered query is answered entirely using an index without fetching the full documents from the collection.

**Q5. What is index intersection?**

Index intersection is the use of multiple indexes together to support a query in suitable circumstances.

**Q6. What is the ESR guideline?**

ESR is an index-design guideline involving Equality, Sort and Range fields.

**Q7. What is keyset pagination?**

Keyset pagination uses the last observed sort key as a cursor to retrieve subsequent results.

**Q8. What is query latency?**

Query latency is the measured time taken for an operation to complete from a defined measurement point.

**Q9. What is query throughput?**

Throughput measures the number of operations completed per unit of time.

**Q10. What is an N+1 query problem?**

It is an application pattern in which one initial query is followed by an additional query for each returned record.

## Long Answer Questions

1. Explain MongoDB query-planner operation.
2. Discuss different types of MongoDB indexes.
3. Explain compound indexing with suitable examples.
4. Explain the ESR guideline.
5. Discuss selectivity and cardinality in index design.
6. Explain covered queries.
7. Differentiate offset and keyset pagination.
8. Explain aggregation-pipeline optimisation.
9. Discuss query execution analysis using `explain()`.
10. Explain benchmarking and query-performance investigation.

## GATE-Style Concept Questions

**Question 1:** Which index is suitable for a query filtering on `branch` and `semester`?

A. `{branch: 1}`  
B. `{semester: 1}`  
C. `{branch: 1, semester: 1}`  
D. None can ever help  

**Answer:** C is a reasonable compound-index candidate, subject to workload validation.

**Question 2:** What does `IXSCAN` indicate?

A. Collection scan  
B. Index scan  
C. Document deletion  
D. Transaction rollback  

**Answer:** B — Index scan.

**Question 3:** Which percentile is commonly used to investigate high tail latency?

A. p10  
B. p25  
C. p50  
D. p99  

**Answer:** D — p99.

**Question 4:** What is a major disadvantage of excessive indexes?

A. They eliminate all reads  
B. They increase storage and write-maintenance costs  
C. They disable BSON  
D. They remove transactions  

**Answer:** B.

**Question 5:** What is the primary advantage of keyset pagination for deep sequential navigation?

A. It always supports arbitrary page jumps  
B. It avoids repeatedly skipping large offsets  
C. It removes the need for sorting  
D. It disables indexes  

**Answer:** B.

---

# 30. 🧩 Brain Training — Think Like a Database Engineer

Now the real test begins. 😎

Try to solve these without immediately looking at the previous explanations.

## Challenge 01 — The Slow Query

A collection contains 1 million documents.

A query returns 5 documents but examines 500,000 documents.

Explain:

- What might be happening?
- What would you inspect?
- Which indexes might help?
- What evidence would confirm your hypothesis?

## Challenge 02 — The Index Explosion

A developer creates 40 indexes because every endpoint has a different query.

After deployment, reads improve but writes become slower.

Explain the trade-off and propose an investigation.

## Challenge 03 — The Pagination Problem

A dashboard uses:

```javascript
.skip(500000)
.limit(20)
```

Explain why this can become expensive.

Design a keyset-pagination alternative.

## Challenge 04 — The Sorting Problem

A query filters by `customerId` and sorts by `createdAt`.

What compound index would you investigate?

Explain why.

## Challenge 05 — The Covered Query

A query only needs two fields, but MongoDB fetches full documents.

What index design might help?

What must you inspect to verify coverage?

## Challenge 06 — The N+1 Problem

An endpoint loads 100 students and then executes 100 additional profile queries.

Explain why this is inefficient.

Design a batching alternative.

## Challenge 07 — The p99 Problem

Average query latency is 15 ms, but p99 latency is 900 ms.

Why is the average insufficient?

List the evidence you would collect.

## Challenge 08 — The Misleading Benchmark

An engineer claims an index is 10 times faster after testing a single query once.

Explain why this conclusion is unreliable.

Design a better experiment.

---

# 31. 🏆 Practical Assignment — Build a Query Performance Report

Your assignment is to create an evidence-based performance report for the `query_performance_lab` database. 📘

## Required Experiments

1. Create a representative dataset.
2. Execute a baseline equality query.
3. Capture its explain output.
4. Create a single-field index.
5. Repeat the query.
6. Create a compound-index candidate.
7. Compare query plans.
8. Test a sort workload.
9. Test an aggregation workload.
10. Compare offset and keyset pagination.
11. Record index storage.
12. Evaluate write overhead.
13. Document conclusions.

## Report Structure

```text
MongoDB Query Performance Report
================================

1. Objective

2. MongoDB Environment
   - Version
   - Operating System
   - Hardware
   - Configuration

3. Dataset
   - Document count
   - Field distribution
   - Dataset generation method

4. Baseline Results
   - Query
   - Execution plan
   - Documents examined
   - Keys examined
   - Latency observations

5. Optimisation
   - Candidate index
   - Reason for selection
   - Expected benefit

6. Post-Optimisation Results
   - Execution plan
   - Documents examined
   - Keys examined
   - Latency observations

7. Write and Storage Impact

8. Limitations

9. Engineering Conclusion

10. Further Experiments
```

## Completion Standard

Your report must distinguish:

- Measured facts.
- Interpretations.
- Hypotheses.
- Recommendations.

Never present an assumption as a measured result. 🧠

---

# 32. ✅ Module 02 Mastery Checklist

## Query Planning

- [ ] Explain query-planner responsibilities.
- [ ] Understand winning and rejected plans.
- [ ] Understand query shapes.
- [ ] Inspect explain output.
- [ ] Understand plan-cache awareness.

## Index Engineering

- [ ] Create single-field indexes.
- [ ] Design compound indexes.
- [ ] Understand multikey indexes.
- [ ] Understand unique and partial indexes.
- [ ] Understand sparse and wildcard indexes.
- [ ] Understand text and geospatial indexes.
- [ ] Explain index selectivity.
- [ ] Understand cardinality.
- [ ] Apply the ESR guideline appropriately.
- [ ] Identify possible index redundancy.

## Query Optimisation

- [ ] Analyse covered queries.
- [ ] Understand index intersection.
- [ ] Optimise sorting.
- [ ] Improve pagination.
- [ ] Investigate aggregation pipelines.
- [ ] Understand `$lookup` costs.
- [ ] Recognise N+1 query patterns.

## Performance Engineering

- [ ] Measure latency and throughput.
- [ ] Understand p50, p95 and p99.
- [ ] Investigate slow operations.
- [ ] Compare execution plans.
- [ ] Conduct controlled benchmarks.
- [ ] Evaluate read/write trade-offs.
- [ ] Create evidence-based reports.

---

# 33. 🚀 Knowledge Bridge — Module 03

Bhai, ab tum MongoDB query optimisation ke important engineering concepts samajh chuke ho. 🥹

You can now investigate why a query is slow, identify unsuitable access patterns, design indexes and validate whether an optimisation actually works. 🔬

Lekin production database mein ek aur dangerous situation hoti hai. 😈

Imagine:

- Two users update the same document.
- Multiple operations execute simultaneously.
- One transaction waits for another.
- A write conflict occurs.
- A transaction is retried.
- An application receives an unexpected error.

Ab question hai: **How does MongoDB coordinate simultaneous operations while preserving correctness?** 🤔

That's the next challenge. 🔥

## Next Module — MongoDB L3 Module 03

### Transactions, Concurrency and Locking Failure Engineering 🔐

Upcoming concepts:

1. Database concurrency fundamentals.
2. Atomicity and isolation.
3. Single-document atomicity.
4. Multi-document transactions.
5. Read concern.
6. Write concern.
7. Read preference.
8. WiredTiger concurrency control.
9. Locking and resource contention.
10. Write conflicts.
11. Transaction retries.
12. Deadlock and waiting concepts.
13. Transaction performance.
14. Failure diagnosis.
15. Concurrent workload testing.
16. Production incident investigation.

```text
MODULE 01
INTERNALS + STORAGE
       |
       v
MODULE 02
QUERY PERFORMANCE
       |
       v
MODULE 03
CONCURRENCY + TRANSACTIONS
       |
       v
MODULE 04
REPLICATION + SHARDING
       |
       v
MODULE 05
PRODUCTION ENGINEERING
```

---

# ❤️ Final Engineering Thought

A beginner asks:

**"Which index should I create?"** 🤔

A database engineer asks:

**"What workload am I optimising, what does the execution plan reveal, what trade-offs will this index introduce, and what measurements prove the improvement?"** 🧠

That difference is what separates command memorisation from engineering ability. 🥹

**Don't optimise by guessing. Measure, investigate, experiment, verify and document.** 🔥

Welcome to MongoDB Query Performance Engineering. 😎🍃
