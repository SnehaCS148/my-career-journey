# 🦅 MILVUS — MODULE 02
# Applied & Advanced Engineering

> **Module objective:** Move from understanding Milvus to engineering real-world vector retrieval systems.
>
> **Level:** Intermediate → Advanced  
> **Primary language:** Python  
> **Database:** Milvus 3.x concepts  
> **SDK:** PyMilvus  
> **Prerequisite:** Milvus Module 01 — Foundations & Architecture

---

# 🪷 0. Welcome to Module 02

In Module 01, we learned what Milvus is and how its internal components work.

We explored:

- Vectors and embeddings.
- Similarity metrics.
- ANN search.
- Collections and schemas.
- Proxies and coordinators.
- Streaming, Query, and Data Nodes.
- WAL and object storage.
- Growing and sealed segments.
- Basic Python operations.

Now imagine that your application has grown.

Initially, you stored 1,000 vectors.

Everything worked beautifully.

Then:

- Your dataset increased to 10 million vectors.
- Users started searching simultaneously.
- Some queries required exact keyword matching.
- Other queries required semantic understanding.
- You needed to search text and images together.
- Search latency started increasing.
- Your memory consumption became expensive.
- Different customers needed isolated data.
- You needed to update documents without creating duplicates.

Suddenly, simply calling:

```python
client.search(...)
```

is not enough.

You need engineering decisions.

You need to understand how to select indexes, tune search parameters, combine retrieval methods, design metadata, manage workloads, and protect data.

That is our mission. 🦚

## 🎯 What we will build

Our practical project will be an:

# Intelligent Knowledge Retrieval Platform

It will support:

1. Semantic document search.
2. Exact keyword search.
3. Dense + sparse hybrid search.
4. Metadata filtering.
5. Multiple vector fields.
6. Search ranking.
7. Document updates and deletion.
8. Tenant-aware retrieval.
9. Performance benchmarking.
10. Production-oriented error handling.

Our example domain will be a technical knowledge platform containing programming tutorials, computer science notes, documentation, and engineering articles.

---

# 🧭 PART 1 — ADVANCED VECTOR INDEXING

# 1. First, Understand the Real Problem with Vector Indexes

Imagine you have a collection containing:

```text
10 million documents
```

Every document has an embedding:

```text
768-dimensional vector
```

A user searches:

```text
"Explain memory management in operating systems."
```

Your embedding model converts this query into another 768-dimensional vector.

Milvus must find the most relevant stored vectors.

But how should it search?

There are two broad approaches:

### Approach A — Compare everything

```text
Query
  |
  v
Compare with vector 1
Compare with vector 2
Compare with vector 3
...
Compare with vector 10,000,000
  |
  v
Rank results
  |
  v
Return top 10
```

This is exhaustive search.

### Approach B — Use an index

```text
Query
  |
  v
Vector Index
  |
  v
Identify promising candidates
  |
  v
Compare selected candidates
  |
  v
Return top 10
```

An index helps avoid unnecessary comparisons.

But remember:

**An index is not free.**

It may consume:

- RAM.
- Disk space.
- CPU.
- Index-building time.
- Background processing capacity.

Our objective is not to select the most complicated index.

Our objective is to select the most appropriate index for the workload.

---

# 2. FLAT Index — The Exact Search Baseline

Let's start with the simplest approach.

FLAT performs exhaustive vector comparison over the relevant indexed data.

Imagine a teacher checking every student's answer sheet instead of using a shortcut.

Every candidate is examined.

## 2.1 How does FLAT work?

Suppose you have:

```text
A = [1, 2]
B = [2, 3]
C = [8, 9]
D = [1, 1]
```

Query:

```text
Q = [1, 2]
```

FLAT calculates the distance or similarity between the query and every vector.

Then it ranks the results.

Conceptually:

```text
Query
  |
  +--> Compare A
  |
  +--> Compare B
  |
  +--> Compare C
  |
  +--> Compare D
  |
  v
Rank all candidates
  |
  v
Top K
```

## 2.2 Advantages

- Exhaustive comparison.
- Useful exact-search baseline.
- No approximate candidate-selection error.
- Useful for small datasets.

## 2.3 Disadvantages

The amount of work increases with the number of vectors.

For dense vectors, the basic comparison workload is approximately proportional to:

\[
O(ND)
\]

Where:

- \(N\) = number of vectors.
- \(D\) = vector dimension.

For 10 million vectors with 768 dimensions, this can involve a substantial amount of numerical computation.

## 2.4 When should you use FLAT?

Use it when:

- The dataset is small.
- Exact search is important.
- You are evaluating ANN recall.
- You need a baseline for benchmarking.
- Your workload is suitable for exhaustive search.

### Engineering exercise

Create two search configurations:

1. FLAT.
2. An approximate index.

Use the same dataset and query vectors.

Compare:

- Recall.
- Latency.
- Resource consumption.

That is how you make an engineering decision instead of selecting an index because its name sounds impressive. 😂

---

# 3. IVF — Inverted File Index

IVF stands for **Inverted File Index**.

It is a clustering-based vector index.

Let's understand the idea before touching parameters.

Imagine your college library has 100,000 books.

Instead of searching every book, the library divides books into sections:

```text
Section 1: Programming
Section 2: Mathematics
Section 3: Physics
Section 4: Chemistry
Section 5: History
```

When someone asks for a physics book, the librarian first looks in the Physics section.

IVF uses a similar principle, but it divides vectors according to their numerical similarity.

## 3.1 What is clustering?

Clustering means grouping similar data points together.

Suppose we have:

```text
A = [1, 1]
B = [1, 2]
C = [2, 1]

D = [9, 9]
E = [8, 9]
F = [9, 8]
```

A clustering algorithm may produce:

```text
Cluster 1:
A, B, C

Cluster 2:
D, E, F
```

The vectors in each cluster are relatively close to one another.

## 3.2 What is a centroid?

A centroid is the representative centre of a cluster.

For a simple arithmetic mean:

\[
C=\frac{1}{N}\sum_{i=1}^{N}X_i
\]

Suppose:

```text
A = [1, 1]
B = [3, 3]
```

The centroid is:

\[
C=[2,2]
\]

A centroid is useful for estimating which cluster is closest to the query.

## 3.3 How IVF search works

```text
              Query Vector
                   |
                   v
            Find nearby clusters
                   |
          +--------+--------+
          |                 |
          v                 v
       Cluster A         Cluster B
          |                 |
          v                 v
      Compare vectors   Compare vectors
          |                 |
          +--------+--------+
                   |
                   v
             Rank candidates
                   |
                   v
                Top K
```

Instead of searching every cluster, IVF examines selected clusters.

## 3.4 IVF parameters

Two important parameters are:

- `nlist`
- `nprobe`

### nlist

`nlist` specifies the number of clusters used by the IVF index.

Example:

```text
nlist = 128
```

The index uses 128 clusters.

More clusters can make individual groups smaller, but they also affect training, memory, and search behaviour.

### nprobe

`nprobe` specifies how many clusters are examined during a search.

Example:

```text
nprobe = 8
```

The search examines eight selected clusters.

### Why does nprobe matter?

Suppose:

```text
nlist = 128
nprobe = 2
```

Only a small number of clusters are examined.

Search may be faster, but the correct nearest neighbours could be located in an unexamined cluster.

Now:

```text
nlist = 128
nprobe = 32
```

More clusters are examined.

This can improve recall, but it increases search work.

### Trade-off

| nprobe | Likely behaviour |
|---|---|
| Low | Less search work, potentially lower recall |
| Medium | Balanced candidate coverage |
| High | More candidate coverage, potentially higher latency |

These are tendencies, not guarantees. Actual results depend on the dataset and index configuration.

## 3.5 IVF variants

Common variants include:

### IVF_FLAT

Uses IVF clustering while retaining full-precision vectors in the selected candidate groups.

### IVF_PQ

Combines IVF with Product Quantization.

### IVF_SQ

Combines IVF with scalar quantization.

We will understand quantization shortly.

## 3.6 When is IVF useful?

It can be useful when:

- You need a controllable search-space reduction.
- Your dataset is too large for comfortable exhaustive search.
- You need to balance search effort and recall.
- Your workload benefits from cluster-based candidate selection.

---

# 4. HNSW — Graph-Based Vector Search

HNSW stands for:

**Hierarchical Navigable Small World.**

This is a graph-based approximate nearest-neighbour algorithm.

Let's understand graphs first.

## 4.1 What is a graph?

A graph is a data structure made of:

- Nodes.
- Edges.

A node represents an object.

An edge represents a connection between objects.

Example:

```text
       A -------- B
       |          |
       |          |
       C -------- D
```

Here:

- A, B, C, D are nodes.
- Lines are edges.

In HNSW, nodes represent vectors.

Edges connect vectors that are considered neighbours according to the graph-construction process.

## 4.2 Why use a graph?

Imagine navigating a city.

You do not visit every street in the country to reach a destination.

You follow connected roads that progressively take you closer.

HNSW uses a navigable graph to search for nearby vectors.

## 4.3 Why hierarchical?

HNSW has multiple graph layers.

Think of a map with different zoom levels.

```text
             TOP LAYER
                 A
                / \
               /   \
              B     C

           MIDDLE LAYER
          A ---- B ---- C
           \      |     /
            \     |    /
             D ---E--- F

           BOTTOM LAYER
       A -- B -- C -- D -- E -- F -- G
       |    |    |    |    |    |    |
       H -- I -- J -- K -- L -- M -- N
```

This is only a conceptual illustration.

The upper layers are sparse and help navigate larger distances.

The lower layers contain more nodes and allow more detailed local exploration.

## 4.4 How HNSW search works

1. Start from an entry point in the upper layer.
2. Move towards a closer neighbour.
3. Continue until no better nearby node is found at that level.
4. Move down to the next layer.
5. Continue refining the search.
6. Explore the bottom layer.
7. Return the best candidates.

This helps navigate a large graph without examining every vector.

## 4.5 Important HNSW parameters

Three important parameters:

- `M`
- `efConstruction`
- `ef`

### M — Graph connectivity

M controls the number of connections maintained by graph nodes.

Higher connectivity can improve navigation and recall.

But it can increase:

- Memory consumption.
- Index size.
- Build time.
- Search overhead.

Think of a city with more connecting roads.

Navigation may become easier, but constructing and maintaining those roads costs resources.

### efConstruction — Build quality

This controls the search effort used while constructing the graph.

A higher value may improve graph quality.

However, it generally increases index-building cost.

### ef — Search effort

This controls the candidate exploration effort during search.

A larger `ef` can improve recall but may increase latency.

## 4.6 Parameter example

Imagine:

```text
M = 32
efConstruction = 200
ef = 64
```

This is an illustrative configuration, not a universal recommendation.

The appropriate values must be benchmarked.

## 4.7 HNSW advantages

- High recall is achievable.
- Often excellent search latency.
- Effective for high-dimensional dense vectors.
- Graph navigation can avoid exhaustive search.

## 4.8 HNSW disadvantages

- Graph memory overhead.
- Index-building cost.
- Potentially expensive memory requirements.
- Parameter tuning is necessary.

### When should you choose HNSW?

Consider it when:

- Your dataset fits the available memory budget.
- Low search latency matters.
- High recall matters.
- You can afford the graph's memory overhead.

---

# 5. DiskANN — When the Dataset Outgrows RAM

Let's imagine a system storing billions of vectors.

Your available RAM is limited.

An in-memory graph index may become too expensive.

Does that mean you cannot perform vector search?

No.

DiskANN is designed for large-scale vector retrieval where data may not fit entirely in RAM.

## 5.1 What is RAM?

RAM is the computer's fast working memory.

It is much faster than ordinary storage, but it is generally more expensive per gigabyte.

A system cannot always keep every vector and index structure in RAM.

## 5.2 What is SSD?

SSD stands for Solid State Drive.

It is persistent storage used to retain data even when power is removed.

SSDs are generally slower than RAM for random access, but they offer much greater capacity at a lower cost per gigabyte.

## 5.3 How DiskANN works conceptually

DiskANN uses a graph-based search structure designed for disk-oriented access.

It can use:

- A Vamana graph.
- Product-quantized representations.
- SSD-backed graph and vector data.
- In-memory structures for efficient candidate navigation.

The system searches using a combination of memory and disk access.

```text
             Query
               |
               v
       In-Memory Candidates
               |
               v
       Graph Navigation
               |
               v
          SSD Access
               |
               v
       Candidate Refinement
               |
               v
            Top K
```

This is a simplified conceptual flow.

## 5.4 Why not use DiskANN everywhere?

Because disk access introduces latency.

If your dataset comfortably fits in RAM and you need extremely low latency, an in-memory index may be a better choice.

DiskANN is a capacity-oriented option with its own latency and tuning trade-offs.

## 5.5 When to consider DiskANN

- Dataset exceeds practical RAM capacity.
- SSD-backed search is acceptable.
- Large-scale retrieval is required.
- Memory costs are a significant concern.

---

# 6. Quantization — Reducing Vector Storage Cost

Now we reach a very useful engineering concept.

Suppose every vector contains 768 float32 values.

A float32 value requires four bytes.

One vector therefore requires approximately:

\[
768 \times 4 = 3072\ bytes
\]

For one million vectors:

\[
1,000,000 \times 3072
\]

Approximately 3.07 GB of raw vector values.

Now imagine storing 100 million vectors.

Memory and storage costs become substantial.

Quantization helps reduce the representation size.

## 6.1 What is quantization?

Quantization means representing numerical values using a reduced-precision or compressed representation.

Imagine:

```text
0.12345678
```

Instead of retaining every decimal detail, the system uses a smaller representation.

This saves resources.

But the approximation can introduce numerical error.

## 6.2 Scalar Quantization

Scalar quantization compresses individual numerical values.

For example:

```text
Original:
0.123456
0.654321
0.987654

Quantized:
31
167
252
```

These numbers are illustrative.

The actual encoding and mapping depend on the quantization implementation.

### Benefit

Reduced storage and memory consumption.

### Trade-off

Numerical precision may decrease.

## 6.3 Product Quantization — PQ

Product Quantization divides a vector into smaller subvectors.

Then it quantizes each subvector using a learned codebook.

Let's understand that.

Suppose:

```text
Vector dimension = 8

[0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8]
```

Divide it into four subvectors:

```text
Subvector 1: [0.1, 0.2]
Subvector 2: [0.3, 0.4]
Subvector 3: [0.5, 0.6]
Subvector 4: [0.7, 0.8]
```

Each subvector is represented using a compact code selected from a learned codebook.

Instead of storing every original floating-point number in the index representation, PQ can store compact codes.

### What is a codebook?

A codebook is a collection of representative numerical patterns learned during quantization.

A subvector is approximated using one of those representatives.

### Why is PQ useful?

It can substantially reduce index memory requirements.

### What is the trade-off?

The reconstructed representation is approximate.

This may reduce retrieval accuracy unless the system uses refinement or reranking.

## 6.4 Quantization comparison

| Method | Basic idea | Main advantage |
|---|---|---|
| Scalar quantization | Compress individual values | Simpler numerical compression |
| Product quantization | Compress subvectors using codebooks | Strong compression potential |
| HNSW with quantization | Combine graph search and compressed vectors | Lower memory than full-precision HNSW |
| IVF_PQ | Cluster and compress vectors | Reduced memory for large datasets |

### Engineering rule

Never assume that the smallest index is the best index.

Measure the retrieval quality after compression.

---

# 7. Choosing the Correct Index

Now we can make a real decision.

| Situation | Candidate approach |
|---|---|
| Small dataset, exact results | FLAT |
| Cluster-based candidate selection | IVF |
| High-recall, memory-resident graph search | HNSW |
| Dataset exceeds practical RAM | DiskANN |
| Memory-constrained vector storage | Quantized indexes |
| Need a starting point without manually choosing every detail | AUTOINDEX, where supported |

### Decision-making example

Imagine:

```text
Dataset: 500,000 vectors
Dimension: 384
RAM: 32 GB
Search latency target: 30 ms
Recall target: 95%
```

You might benchmark:

- FLAT as the baseline.
- HNSW as an in-memory ANN candidate.
- IVF as an alternative.

You would measure the actual workload before deciding.

Do not choose an index only because a blog says it is fast.

**Your data distribution and query patterns determine the result.**

---

# ⚙️ PART 2 — SEARCH ENGINEERING

# 8. Understanding Search Parameters

A search request is more than a query vector.

It may contain:

- Query vector.
- Top-K limit.
- Similarity metric.
- Search parameters.
- Metadata filter.
- Output fields.
- Consistency settings.
- Timeout.

Example:

```python
results = client.search(
    collection_name="documents",
    data=[query_vector],
    limit=10,
    output_fields=["title", "category"]
)
```

Let's understand each part.

## 8.1 Top-K

Top-K determines how many results the application wants.

Example:

```python
limit=10
```

Requests ten results.

### Why not always request 1000?

Because larger result sets can increase:

- Search work.
- Network transfer.
- Application processing.
- Memory consumption.
- Reranking cost.

Choose a limit according to the application's requirements.

## 8.2 Search parameters

Search parameters control how the selected index performs retrieval.

For HNSW:

```python
search_params = {
    "metric_type": "COSINE",
    "params": {
        "ef": 64
    }
}
```

For IVF:

```python
search_params = {
    "metric_type": "COSINE",
    "params": {
        "nprobe": 16
    }
}
```

The exact parameters must match the selected index and SDK version.

## 8.3 Output fields

Output fields specify which metadata fields should accompany the results.

Example:

```python
output_fields=[
    "title",
    "category",
    "content"
]
```

Why does this matter?

Suppose your collection contains:

- 20 metadata fields.
- Large JSON objects.
- Long text content.

Returning every field unnecessarily can increase network and processing costs.

Return only what your application needs.

---

# 9. Filtered Vector Search

This is one of the most important practical capabilities.

Suppose a university knowledge platform stores:

```text
Document 1: CSE, Semester 3
Document 2: ECE, Semester 3
Document 3: CSE, Semester 4
Document 4: Mechanical, Semester 3
```

A user searches:

> Explain linked lists.

But the user wants only:

```text
Branch = CSE
Semester = 3
```

A vector-only search might return documents from any branch.

Filtered vector search combines similarity retrieval with metadata conditions.

## 9.1 What is a filter expression?

A filter expression is a condition used to restrict which entities may be considered.

Example:

```python
filter='category == "Programming"'
```

Other examples:

```python
filter='semester == 3'
```

```python
filter='price < 20000'
```

```python
filter='category == "AI" and semester == 3'
```

## 9.2 Example search

```python
results = client.search(
    collection_name="documents",
    data=[query_vector],
    limit=10,
    filter='category == "Programming"',
    output_fields=["title", "category"]
)
```

### What happens?

Conceptually:

```text
Query Vector
     |
     v
Filter Conditions
     |
     v
Eligible Records
     |
     v
Vector Retrieval
     |
     v
Ranked Results
```

The internal execution strategy depends on the index, filter selectivity, and Milvus version.

## 9.3 What is filter selectivity?

Selectivity describes how much of the dataset satisfies a filter.

Suppose:

```text
Total records = 1,000,000
Matching records = 10,000
```

The filter retains 1% of the records.

A highly selective filter narrows the eligible dataset substantially.

This can influence which search strategy performs best.

## 9.4 Pre-filtering vs post-filtering

These terms describe different conceptual execution strategies.

### Pre-filtering

The system restricts eligible records before or during candidate generation.

### Post-filtering

The system retrieves candidates first and applies conditions later.

Why does this matter?

Suppose your vector search retrieves ten candidates, but nine fail the filter.

You may end up with only one final result.

A filtering-aware search strategy can help avoid this problem.

Milvus has multiple filtered-search execution paths and optimisation strategies. Do not assume every query uses one universal pre-filter or post-filter implementation.

---

# 10. Range Search

Normal vector search usually requests the top-K results.

Range search instead requests vectors within a defined distance or similarity range.

Example:

> Find all vectors whose L2 distance is below 0.5.

Conceptually:

```text
Query Vector
     |
     v
Calculate distances
     |
     v
Keep values satisfying range
     |
     v
Return matching records
```

### Why is this useful?

Consider an image-deduplication system.

You want to find images that are sufficiently similar to a newly uploaded image.

Instead of asking only for the closest ten images, you may want every image within a defined similarity threshold.

### Important

Range-search parameter names and score-direction rules depend on the selected metric and API.

For distance metrics, a smaller value is generally closer.

For similarity metrics, a larger value is generally better.

Always check the exact metric semantics.

---

# 11. Pagination and Large Result Sets

Suppose an application needs to retrieve many records.

Returning everything in one request may be expensive.

Pagination divides retrieval into manageable portions.

Example:

```text
Page 1: Records 1–100
Page 2: Records 101–200
Page 3: Records 201–300
```

Milvus provides query-oriented pagination patterns, including offsets and limits, subject to API constraints.

Example:

```python
results = client.query(
    collection_name="documents",
    filter='category == "Programming"',
    limit=100,
    offset=0,
    output_fields=["title", "category"]
)
```

Second page:

```python
results = client.query(
    collection_name="documents",
    filter='category == "Programming"',
    limit=100,
    offset=100,
    output_fields=["title", "category"]
)
```

### Important distinction

Pagination over query results is not automatically the same as paginating a ranked nearest-neighbour search.

For large search workloads, design retrieval around the supported search API and avoid assuming that arbitrary offset-based vector-search pagination is available or efficient.

---

# 12. Search Result Scores

A search result often contains:

- Entity ID.
- Similarity or distance score.
- Requested output fields.

Example:

```python
for hit in results[0]:
    print(hit["id"])
    print(hit["distance"])
    print(hit["entity"])
```

### What does the score mean?

It depends on the configured metric.

| Metric | Better direction |
|---|---|
| L2 | Lower |
| COSINE | Higher |
| IP | Higher |
| HAMMING | Lower |
| JACCARD distance | Lower |

### Common mistake

Developers sometimes assume:

```text
0.95 is always better than 0.80
```

That is not necessarily true.

The score's interpretation depends on the metric.

Also, a similarity score is not automatically a calibrated probability.

A cosine score of 0.9 does not mean there is a 90% probability that two documents are semantically equivalent.

---

# 🔀 PART 3 — HYBRID SEARCH

# 13. Why Dense Search Alone Is Not Always Enough

Imagine your application stores software documentation.

A user searches:

```text
"How do I fix error E_CONN_RESET?"
```

A dense embedding model may understand that the user is asking about a network connection error.

But the exact error code matters.

Another example:

```text
"Explain the difference between C++20 and C++23."
```

The exact version identifiers are important.

Semantic similarity alone may not be sufficient.

Now imagine a different query:

```text
"How can I understand memory management?"
```

The user is not searching for one exact phrase.

They need semantically related documents.

This is why combining retrieval strategies is useful.

---

# 14. Dense Retrieval

Dense retrieval uses dense embedding vectors.

Example:

```text
Query:
"How does a computer manage temporary memory?"
```

Potentially relevant documents:

- RAM management.
- Memory allocation.
- Virtual memory.
- Paging.
- Heap and stack.

Even if the exact words differ, dense embeddings may retrieve semantically related documents.

### Strength

Meaning-oriented retrieval.

### Weakness

May fail to prioritise an exact identifier, rare technical term, or specific code.

---

# 15. Sparse Retrieval

Sparse retrieval uses sparse vector representations.

It is often effective when important terms must match precisely.

Example:

```text
Query:
"ERR_CONNECTION_RESET"
```

The exact identifier is valuable.

Sparse retrieval can give importance to matching terms.

### Strength

- Exact terms.
- Technical identifiers.
- Rare words.
- Product codes.
- Error messages.

### Weakness

It may struggle when the user describes the same concept using very different wording.

---

# 16. What Is Hybrid Search?

Hybrid search combines multiple retrieval strategies.

Example:

```text
               USER QUERY
                    |
          +---------+---------+
          |                   |
          v                   v
     Dense Search        Sparse Search
          |                   |
          v                   v
    Semantic Results     Keyword Results
          |                   |
          +---------+---------+
                    |
                    v
               RERANKING
                    |
                    v
              FINAL RESULTS
```

Milvus supports multi-vector hybrid search across vector fields.

It can execute separate ANN searches and combine their results through a ranking strategy.

### Why is this powerful?

Dense retrieval finds meaning.

Sparse retrieval finds important terms.

Together, they can produce stronger retrieval than either method alone.

---

# 17. BM25 — The Foundation of Full-Text Retrieval

BM25 is a ranking algorithm used in information retrieval.

It estimates how relevant a document is to a query based on term matching and term importance.

Let's understand its components.

## 17.1 Term Frequency

Term Frequency measures how frequently a query term appears in a document.

Suppose:

```text
Document A:
Python is useful. Python is popular.
```

The word Python appears twice.

Another document:

```text
Document B:
Java is useful.
```

Python does not appear.

Term frequency helps identify the importance of matching terms.

But there is a problem.

If a word appears 100 times, it should not necessarily become 100 times more important.

BM25 uses a saturation function so repeated occurrences have diminishing influence.

## 17.2 Inverse Document Frequency

IDF estimates how informative a term is across a document collection.

Suppose:

```text
"the"
```

appears in almost every document.

It is not very useful for distinguishing one document from another.

Now suppose:

```text
"AVX512"
```

appears in only a few technical documents.

It may be much more informative.

IDF gives greater importance to relatively rare terms.

## 17.3 Document Length Normalisation

Long documents naturally contain more words.

A long document may contain a query term simply because it contains more text.

BM25 accounts for document length so that longer documents do not receive an unfair advantage merely because of their size.

## 17.4 BM25 formula

A common form is:

\[
BM25(D,Q)=
\sum_{q\in Q}
IDF(q)
\cdot
\frac{f(q,D)(k_1+1)}
{f(q,D)+k_1(1-b+b\frac{|D|}{avgdl})}
\]

Where:

- \(D\) = document.
- \(Q\) = query.
- \(f(q,D)\) = frequency of term \(q\) in document \(D\).
- \(|D|\) = document length.
- \(avgdl\) = average document length.
- \(k_1\) = term-frequency saturation parameter.
- \(b\) = document-length normalisation parameter.
- \(IDF(q)\) = inverse document frequency.

You do not need to memorise the formula immediately.

Understand the three ideas:

1. How often does the term occur?
2. How rare is the term across documents?
3. How long is the document?

That is the intuition behind BM25.

---

# 18. Full-Text Search in Milvus

Milvus supports full-text search using BM25.

An important capability is that Milvus can generate sparse representations from raw text through a configured BM25 function.

That means your application does not necessarily need to generate sparse vectors itself for this workflow.

Let's understand the pipeline.

```text
             RAW DOCUMENT
                   |
                   v
                ANALYZER
                   |
                   v
              TOKENIZATION
                   |
                   v
            BM25 SPARSE VECTOR
                   |
                   v
                MILVUS
                   |
                   v
             SPARSE INDEX
```

### What is an analyzer?

An analyzer processes text before full-text indexing.

It may perform:

- Tokenization.
- Case handling.
- Filtering.
- Language-specific processing.
- Other text normalisation.

For example:

```text
"Milvus is an Open-Source Vector Database."
```

A simplified tokenizer might produce:

```text
["milvus", "is", "an", "open", "source", "vector", "database"]
```

Actual analysis depends on the configured analyzer.

### Why does tokenization matter?

Consider:

```text
"running"
"runs"
"run"
```

Different text-processing strategies may treat these forms differently.

The analyzer determines how the text is converted into searchable terms.

---

# 19. BM25 Collection Design

Let's design a collection containing:

- Document ID.
- Title.
- Content.
- Category.
- Dense vector.
- Sparse vector generated through BM25.

The following is a conceptual PyMilvus 3.x-style schema pattern. Confirm the exact function and schema signatures against the installed SDK version.

```python
from pymilvus import (
    MilvusClient,
    DataType,
    Function,
    FunctionType
)

client = MilvusClient("knowledge.db")

schema = MilvusClient.create_schema(
    auto_id=False,
    enable_dynamic_field=False
)

schema.add_field(
    field_name="id",
    datatype=DataType.INT64,
    is_primary=True
)

schema.add_field(
    field_name="title",
    datatype=DataType.VARCHAR,
    max_length=300
)

schema.add_field(
    field_name="content",
    datatype=DataType.VARCHAR,
    max_length=5000,
    enable_analyzer=True
)

schema.add_field(
    field_name="category",
    datatype=DataType.VARCHAR,
    max_length=100
)

schema.add_field(
    field_name="dense_vector",
    datatype=DataType.FLOAT_VECTOR,
    dim=768
)

schema.add_field(
    field_name="sparse_vector",
    datatype=DataType.SPARSE_FLOAT_VECTOR
)

bm25_function = Function(
    name="content_bm25",
    input_field_names=["content"],
    output_field_names=["sparse_vector"],
    function_type=FunctionType.BM25
)

schema.add_function(bm25_function)
```

### What is a Function in this context?

A Milvus Function is a configured transformation that connects input fields to generated output fields.

Here:

```text
content
   |
   v
BM25 Function
   |
   v
sparse_vector
```

The raw text becomes the input.

The sparse vector becomes the generated output.

### Why is this useful?

Your application can store raw text while Milvus handles the configured BM25 transformation.

This reduces the need for a separate sparse-vector generation step in this particular workflow.

---

# 20. Creating Indexes for Dense and Sparse Search

Dense and sparse vectors require suitable index configurations.

Conceptually:

```python
index_params = client.prepare_index_params()

index_params.add_index(
    field_name="dense_vector",
    index_type="AUTOINDEX",
    metric_type="COSINE"
)

index_params.add_index(
    field_name="sparse_vector",
    index_type="SPARSE_INVERTED_INDEX",
    metric_type="BM25"
)
```

Exact sparse-index names and supported parameters must match the installed Milvus version.

### Why two indexes?

Because dense and sparse representations have different structures and retrieval methods.

Dense vector search may use HNSW or IVF.

Sparse search can use an inverted index.

The index must match the field's vector type and metric.

---

# 21. Hybrid Ranking

Now we have two result lists.

Dense retrieval:

```text
1. Document A
2. Document C
3. Document B
```

Sparse retrieval:

```text
1. Document B
2. Document A
3. Document D
```

How do we combine them?

We need a ranking strategy.

Two important strategies are:

1. Reciprocal Rank Fusion.
2. Weighted ranking.

---

# 22. Reciprocal Rank Fusion — RRF

RRF stands for **Reciprocal Rank Fusion**.

It combines rankings from multiple retrieval systems.

The basic formula is:

\[
RRF(d)=\sum_{r\in R}\frac{1}{k+rank_r(d)}
\]

Where:

- \(d\) = document.
- \(R\) = retrieval result lists.
- \(rank_r(d)\) = document's rank in result list \(r\).
- \(k\) = a smoothing constant.

### Let's calculate a tiny example

Dense results:

```text
1. A
2. B
3. C
```

Sparse results:

```text
1. B
2. A
3. D
```

Assume:

\[
k=60
\]

For document A:

\[
RRF(A)=\frac{1}{61}+\frac{1}{62}
\]

For document B:

\[
RRF(B)=\frac{1}{62}+\frac{1}{61}
\]

They receive equal scores because their ranks are swapped.

Document C:

\[
RRF(C)=\frac{1}{63}
\]

Document D:

\[
RRF(D)=\frac{1}{63}
\]

The method rewards documents that rank well across multiple result lists.

### Why use RRF?

Different retrieval systems may produce scores on different numerical scales.

RRF combines rankings rather than directly comparing raw scores.

This is useful when dense and sparse scores are not naturally comparable.

---

# 23. Weighted Ranking

Weighted ranking combines normalised or otherwise compatible ranking scores according to configured weights.

Conceptually:

\[
FinalScore=w_1S_1+w_2S_2
\]

Where:

- \(S_1\) = dense retrieval score.
- \(S_2\) = sparse retrieval score.
- \(w_1\) and \(w_2\) = configured weights.

Example:

```text
Dense weight = 0.7
Sparse weight = 0.3
```

This expresses a preference for semantic retrieval.

Another application may prefer exact terminology:

```text
Dense weight = 0.4
Sparse weight = 0.6
```

### Important

Do not assume raw metric values are directly comparable.

The ranker must handle the scoring semantics appropriately.

A weighted strategy is only meaningful when its inputs are interpreted correctly.

### RRF vs Weighted Ranker

| RRF | Weighted ranking |
|---|---|
| Combines ranking positions | Combines score contributions |
| Useful when raw score scales differ | Useful when weights are meaningful |
| Does not require direct score equivalence | Requires careful score interpretation |
| Often a good neutral starting point | Useful when retrieval importance is known |

---

# 24. Hybrid Search with Python

Now let's see the general structure.

```python
from pymilvus import (
    MilvusClient,
    AnnSearchRequest,
    RRFRanker
)

client = MilvusClient("knowledge.db")

dense_request = AnnSearchRequest(
    data=[query_dense_vector],
    anns_field="dense_vector",
    param={
        "metric_type": "COSINE",
        "params": {}
    },
    limit=20
)

sparse_request = AnnSearchRequest(
    data=[query_sparse_vector],
    anns_field="sparse_vector",
    param={
        "metric_type": "BM25",
        "params": {}
    },
    limit=20
)

results = client.hybrid_search(
    collection_name="knowledge",
    reqs=[
        dense_request,
        sparse_request
    ],
    ranker=RRFRanker(),
    limit=10,
    output_fields=[
        "title",
        "content",
        "category"
    ]
)
```

### Understand the process

1. Generate the dense query vector.
2. Prepare the sparse query representation.
3. Create one ANN request for each vector field.
4. Execute hybrid search.
5. Combine result lists.
6. Apply the ranking strategy.
7. Return the final top results.

### Important note about BM25 queries

When using the built-in BM25 function, the application may supply raw query text to the relevant sparse-search workflow rather than manually generating sparse vectors.

The exact request shape depends on the configured function and current PyMilvus API.

Do not blindly copy a dense+sparse example into a BM25-generated-field workflow without checking that API contract.

---

# 🖼️ PART 4 — MULTI-VECTOR AND MULTIMODAL RETRIEVAL

# 25. Why One Vector Is Sometimes Not Enough

Imagine an e-commerce product.

```text
Product:
Gaming Laptop

Title:
High-performance gaming laptop

Description:
Laptop with dedicated GPU and high refresh rate display.

Image:
A photograph of the laptop.
```

You could generate:

- A title embedding.
- A description embedding.
- An image embedding.

Why?

Because each representation captures different information.

A title may be concise.

A description may contain detailed technical information.

An image embedding may capture visual characteristics.

One vector cannot necessarily represent every aspect equally well.

---

# 26. Multi-Vector Search

Multi-vector search means searching across multiple vector fields associated with the same entities.

Example schema:

```text
Collection: products

Fields:
--------------------------------
id
title
description
image_url
title_vector
description_vector
image_vector
--------------------------------
```

A query may use:

- Title vector.
- Description vector.
- Image vector.

Milvus can execute multiple ANN searches and combine their results.

### Example

```text
User Query:
"Lightweight laptop for gaming"
          |
          +------------------+
          |                  |
          v                  v
    Title Search       Description Search
          |                  |
          v                  v
      Results A           Results B
          |                  |
          +--------+---------+
                   |
                   v
                Rerank
                   |
                   v
              Final Results
```

## 26.1 Why is this useful?

Different fields contain different signals.

For example:

- Titles are short and descriptive.
- Descriptions contain detailed attributes.
- Images contain visual information.
- Technical specifications contain exact structured values.

Combining them can improve retrieval.

---

# 27. What Is Multimodal Retrieval?

Multimodal retrieval works across different types of data.

Examples:

- Text.
- Images.
- Audio.
- Video.
- Structured information.

Imagine searching:

> Find a picture of a red sports car.

The user provides text.

The database contains image embeddings.

A multimodal embedding model can map the text query and image content into compatible representations.

Then Milvus searches the image vectors.

### Architecture

```text
             USER TEXT
                 |
                 v
          Multimodal Model
                 |
                 v
             Query Vector
                 |
                 v
               MILVUS
                 |
                 v
          Image Embeddings
                 |
                 v
           Similar Images
```

### Critical requirement

The text query and image vectors must belong to compatible embedding spaces.

You cannot safely compare unrelated vectors merely because they have the same dimension.

A 512-dimensional text vector and a 512-dimensional image vector are not automatically semantically compatible.

---

# 28. Designing a Multimodal Collection

Example:

```python
schema.add_field(
    field_name="id",
    datatype=DataType.INT64,
    is_primary=True
)

schema.add_field(
    field_name="description",
    datatype=DataType.VARCHAR,
    max_length=1000
)

schema.add_field(
    field_name="image_url",
    datatype=DataType.VARCHAR,
    max_length=500
)

schema.add_field(
    field_name="text_vector",
    datatype=DataType.FLOAT_VECTOR,
    dim=768
)

schema.add_field(
    field_name="image_vector",
    datatype=DataType.FLOAT_VECTOR,
    dim=512
)
```

This is an illustrative schema.

The dimensions are model-specific examples.

The embedding model must generate the corresponding vectors.

### Engineering challenge

What happens if you change the image embedding model?

The new model may produce:

- Different dimensions.
- Different numerical distributions.
- Different semantic representations.

You should not mix incompatible embedding spaces without a deliberate migration strategy.

---

# 🏛️ PART 5 — ADVANCED DATA MODELLING

# 29. Designing Collections for Real Applications

A beginner often creates a collection like this:

```text
id
vector
```

That may be enough for a demonstration.

A real application needs more.

Imagine a knowledge platform.

A document may contain:

- Document ID.
- Tenant ID.
- Owner ID.
- Title.
- Content.
- Category.
- Creation timestamp.
- Update timestamp.
- Embedding model version.
- Dense embedding.
- Sparse representation.

Why store this information?

Because retrieval is not just about similarity.

The application also needs:

- Ownership.
- Filtering.
- Version management.
- Auditing.
- Updating.
- Security.
- Result reconstruction.

---

# 30. What Is Multi-Tenancy?

Multi-tenancy means one application or service serves multiple independent customers or organisations.

Imagine your platform has:

```text
Tenant A: College A
Tenant B: College B
Tenant C: College C
```

Each customer has private documents.

A user from College A must not retrieve documents belonging to College B.

This is a data-isolation problem.

## 30.1 Isolation strategies

Common architectural approaches include:

1. Database per tenant.
2. Collection per tenant.
3. Partition-based isolation.
4. Shared collection with tenant metadata and strict filtering.

The correct approach depends on:

- Tenant count.
- Data volume.
- Security requirements.
- Operational overhead.
- Isolation strength.
- Workload differences.

### Database per tenant

Each tenant has a separate logical database.

Useful when strong logical separation and independent organisation are required.

### Collection per tenant

Each tenant gets separate collections.

This can simplify collection-level management but may create operational overhead when tenant counts become large.

### Shared collection

All tenants share a collection.

A tenant field identifies ownership.

Example:

```text
id | tenant_id | title | vector

1  | A         | Doc 1 | [...]
2  | B         | Doc 2 | [...]
3  | A         | Doc 3 | [...]
```

Search must enforce the correct tenant filter.

```python
filter='tenant_id == "A"'
```

### Security warning

A filter is not an authorisation system by itself.

Your backend must derive the tenant identity from a trusted authenticated session.

Do not trust arbitrary tenant IDs supplied by the browser.

---

# 31. Partition Keys

A partition key is a scalar field designated to help distribute records into partitions according to its values.

Suppose:

```text
tenant_id
```

is the partition key.

Milvus can use that field to organise data and narrow search scope when the corresponding filter is supplied.

### Example

```text
tenant_id = A
```

A search includes:

```python
filter='tenant_id == "A"'
```

The partition-key mechanism can help limit the search scope to relevant partitions.

### Why is this useful?

Without a suitable partitioning strategy, a query may search across more data than necessary.

Partition keys can help improve search efficiency for appropriate filtering patterns.

### Important limitation

Partition keys do not automatically provide complete tenant authorisation.

They are a data organisation and search optimisation feature.

Your application must still enforce access control.

---

# 32. Dynamic Fields and JSON Metadata

Sometimes your records do not all have identical metadata.

Example:

```text
Document A:
{
  "language": "Python",
  "level": "Beginner"
}
```

Document B:

```text
{
  "language": "Java",
  "level": "Advanced",
  "framework": "Spring"
}
```

The metadata structure differs.

A dynamic field allows additional fields to be stored without declaring every one in the fixed schema.

Milvus uses a reserved JSON metadata field for dynamic fields.

### When is this useful?

- Rapidly evolving applications.
- Flexible metadata.
- Different document categories.
- Variable product attributes.

### When can it be harmful?

If every record has unpredictable metadata, application logic becomes difficult to maintain.

Filtering and indexing strategies also need careful planning.

### Engineering recommendation

Use fixed scalar fields for important, frequently queried properties.

Use dynamic fields for genuinely flexible metadata.

Do not place every important application property inside an unstructured JSON object simply because it is convenient.

---

# 33. Upsert and Data Synchronisation

Imagine a document is updated.

Old content:

```text
"Python is a programming language."
```

New content:

```text
"Python is a high-level, general-purpose programming language."
```

The embedding changes.

If you only insert the new vector, you may create duplicate logical documents.

This is a data-synchronisation problem.

## 33.1 Upsert workflow

```text
Updated Document
       |
       v
Generate New Embedding
       |
       v
Upsert by Primary Key
       |
       v
Updated Entity
```

Example:

```python
client.upsert(
    collection_name="knowledge",
    data=[
        {
            "id": 101,
            "title": "Python Introduction",
            "content": "Updated Python content",
            "vector": new_embedding
        }
    ]
)
```

### Important

An upsert operation should be understood in terms of the actual primary key and collection semantics.

Do not assume it automatically handles every external-system synchronisation problem.

You still need:

- Stable identifiers.
- Idempotent processing.
- Retry handling.
- Version checks where necessary.
- Duplicate-event protection.

---

# 34. What Is Idempotency?

An operation is idempotent when repeating it has the same intended final effect as performing it once.

Example:

```text
Set status = "active"
```

Performing this operation multiple times still leaves the status as active.

Compare that with:

```text
Increase balance by 100
```

Repeating it changes the result each time.

In document ingestion, idempotency matters because background workers may retry failed operations.

If the same document event arrives twice, you should avoid creating two logical copies.

### Practical strategy

Use stable document identifiers.

For example:

```text
tenant_id + source_system + document_id
```

Generate or maintain a deterministic primary key where appropriate.

---

# 🔬 PART 6 — INDEX AND SEARCH OPTIMISATION

# 35. What Is Performance Engineering?

Performance engineering is the process of measuring and improving system behaviour under realistic workloads.

It is not:

> Increase RAM and hope for the best.

It is:

1. Define requirements.
2. Measure the current system.
3. Identify bottlenecks.
4. Change one variable.
5. Measure again.
6. Compare results.
7. Keep changes that improve the actual objective.

---

# 36. Understand p50, p95, and p99 Latency

Suppose 10,000 users perform searches.

Their requests do not all take the same amount of time.

Some finish quickly.

Some take longer.

We need a useful way to describe the distribution.

### p50

The 50th percentile.

Half of requests complete within this latency.

It is approximately the median.

### p95

The 95th percentile.

95% of requests complete within this latency.

Only 5% take longer.

### p99

The 99th percentile.

99% of requests complete within this latency.

Only 1% take longer.

### Example

```text
p50 = 20 ms
p95 = 80 ms
p99 = 200 ms
```

This means most requests are fast, but a small fraction are significantly slower.

### Why is p99 important?

A system can have a good average latency while still providing a poor experience for users who experience slow requests.

Production engineers therefore inspect latency distributions.

---

# 37. What Is QPS?

QPS means **Queries Per Second**.

It measures how many queries the system processes per second.

Example:

```text
QPS = 2,000
```

The system handles approximately 2,000 queries each second under the measured conditions.

### What affects QPS?

- Number of Query Nodes.
- CPU capacity.
- Memory.
- Index type.
- Query complexity.
- Top-K.
- Filters.
- Network.
- Concurrency.
- Storage access.

---

# 38. Concurrency

Concurrency means multiple operations are being processed during overlapping periods.

Example:

```text
User A -> Search
User B -> Search
User C -> Insert
User D -> Search
User E -> Search
```

A database must handle concurrent operations correctly.

### Why can concurrency reduce performance?

Because requests compete for resources.

Examples:

- CPU time.
- Memory bandwidth.
- Network bandwidth.
- Object-storage access.
- Worker capacity.

A system that performs well with one user may perform poorly with 1,000 concurrent users.

Therefore, test realistic concurrency levels.

---

# 39. Search Benchmarking

Let's design a benchmark.

Suppose your requirements are:

```text
Dataset: 1 million vectors
Dimension: 768
Top-K: 10
Target recall: 95%
Target p95 latency: 50 ms
Concurrent clients: 100
```

These are hypothetical targets.

Now compare index configurations.

| Configuration | Recall@10 | p95 latency | Memory |
|---|---:|---:|---:|
| FLAT | 100% | 180 ms | High |
| HNSW A | 96% | 35 ms | High |
| IVF B | 92% | 28 ms | Medium |
| DiskANN C | 95% | 65 ms | Lower RAM |

Illustrative results only.

Which is best?

If the requirement is:

```text
Recall >= 95%
p95 <= 50 ms
```

HNSW A satisfies both targets.

DiskANN C does not satisfy the latency target.

IVF B does not satisfy the recall target.

This is how engineering decisions should be made.

---

# 40. Benchmarking Checklist

Before benchmarking:

- Use representative vectors.
- Use representative query vectors.
- Use realistic top-K values.
- Use realistic metadata filters.
- Warm up the system.
- Measure cold and warm behaviour separately.
- Record concurrency.
- Record resource usage.
- Compare recall against a trusted baseline.
- Repeat measurements.
- Keep the hardware and dataset constant when comparing configurations.

### Important

Do not compare two indexes using different datasets or different query distributions and then claim one is universally faster.

That is not a fair benchmark.

---

# 41. Memory Planning

Suppose:

```text
Vectors = 5,000,000
Dimension = 768
Type = float32
```

Raw vector memory:

\[
5,000,000 \times 768 \times 4
\]

\[
=15,360,000,000\ bytes
\]

Approximately 15.36 GB decimal.

But your actual memory requirement may be higher because of:

- Index structures.
- Query caches.
- Metadata.
- Runtime overhead.
- Replicas.
- Concurrent operations.
- Temporary buffers.

### Engineering lesson

Never size a production machine using only the raw vector-memory formula.

Benchmark the actual index and workload.

---

# 42. Search Optimisation Techniques

## 42.1 Tune top-K

Do not request 1,000 results when the application displays only 10 and does not need additional candidates.

## 42.2 Tune ANN parameters

For HNSW, measure different `ef` values.

For IVF, measure different `nprobe` values.

## 42.3 Reduce unnecessary output fields

Return only the metadata needed by the application.

## 42.4 Improve filtering

Use suitable scalar fields and partition strategies.

## 42.5 Use appropriate vector dimensions

Larger embeddings may improve retrieval quality for some tasks, but they increase computational and storage costs.

Do not choose dimensions without evaluating the model.

## 42.6 Use quantization carefully

Compression can reduce memory requirements.

Measure the recall impact.

## 42.7 Scale query-serving resources

If query workloads dominate, investigate Query Node capacity and resource utilisation.

## 42.8 Inspect storage access

For tiered or disk-oriented workloads, cold data access may increase latency.

Measure cold and warm query behaviour.

---

# 🧱 PART 7 — COLLECTION MANAGEMENT

# 43. Loading and Releasing Collections

A collection can contain persisted historical data and indexes.

To serve searches, the required data must be available to query-serving components.

Loading prepares that data for serving.

Example:

```python
client.load_collection(
    collection_name="knowledge"
)
```

Releasing:

```python
client.release_collection(
    collection_name="knowledge"
)
```

### Why release?

Suppose a collection is rarely used.

Keeping all its serving resources active may consume unnecessary memory.

Releasing it can free query-serving resources.

### Important

Release does not mean delete.

```text
Release Collection
       |
       v
Free serving resources
       |
       v
Durable data remains
```

## 43.1 What is loading pressure?

If too many large collections are loaded simultaneously, available memory may become insufficient.

This can affect:

- Search latency.
- Loading operations.
- Worker stability.
- Other workloads.

Therefore, collection loading is a capacity-management decision.

---

# 44. Replicas and Query Capacity

A replica provides another serving copy or resource allocation for query workloads.

Example:

```text
Collection
   |
   +------------------+
   |                  |
   v                  v
Replica 1          Replica 2
   |                  |
   v                  v
Query Node         Query Node
```

More replicas can improve query-serving capacity and availability, subject to resource constraints and deployment configuration.

But replicas consume resources.

### Important

Do not increase replicas automatically whenever latency increases.

First identify the bottleneck.

If the problem is an inefficient index or excessive storage access, additional replicas may not solve it.

---

# 45. Compaction in Practice

We learned compaction in Module 01.

Now let's examine why it matters operationally.

Suppose a collection receives frequent updates and deletions.

Over time, the database may contain many segments and deletion records.

Compaction helps reorganise the stored data.

### Operational considerations

- Compaction consumes resources.
- It may compete with other background tasks.
- Scheduling affects workload performance.
- Segment counts influence query and management overhead.

### Production lesson

Do not treat compaction as a mysterious maintenance button.

Monitor its resource consumption and its effect on ingestion and search.

---

# 🔐 PART 8 — SECURITY ENGINEERING

# 46. Why Vector Databases Need Security

Imagine a platform storing:

- Customer conversations.
- Private company documents.
- Student records.
- Medical documents.
- Internal engineering manuals.

A vector database can return sensitive information if access controls are poorly designed.

Similarity search does not make data public.

Your architecture must enforce security.

---

# 47. Authentication

Authentication answers:

> Who are you?

Example:

A client connects using valid credentials.

Milvus supports user authentication.

For a server deployment, a connection may look like:

```python
from pymilvus import MilvusClient

client = MilvusClient(
    uri="http://localhost:19530",
    token="username:password"
)
```

The credentials above are placeholders.

Do not use default or example credentials in production.

### Important

Authentication proves identity.

It does not automatically mean the authenticated user can perform every operation.

That is where authorisation enters.

---

# 48. Authorisation

Authorisation answers:

> What are you allowed to do?

Example:

A user may be allowed to:

- Search a collection.
- Query records.

But not:

- Drop the collection.
- Create new users.
- Modify security settings.

This is permission management.

---

# 49. RBAC — Role-Based Access Control

RBAC stands for **Role-Based Access Control**.

Instead of assigning every permission individually to every user, permissions are grouped into roles.

Example:

```text
Role: Reader
  |
  +-- Search
  +-- Query

Role: Developer
  |
  +-- Search
  +-- Query
  +-- Insert
  +-- Upsert

Role: Administrator
  |
  +-- Manage Collections
  +-- Manage Users
  +-- Manage Roles
```

Users receive roles.

Roles provide privileges.

### Why is RBAC useful?

Imagine 500 employees need read-only access.

Instead of manually configuring each employee's permissions, assign a common reader role.

When the role changes, the permission update applies to its assigned users.

---

# 50. TLS Encryption

TLS stands for **Transport Layer Security**.

It protects data travelling between clients and servers.

Without transport encryption, network traffic may be exposed to interception under certain threat conditions.

TLS helps protect:

- Credentials.
- Queries.
- Results.
- Other transmitted information.

### Important

TLS and authentication are different.

Authentication checks identity.

TLS protects the communication channel.

A secure production deployment commonly needs both.

---

# 51. Secrets Management

Never hardcode production credentials:

```python
token = "root:MyPassword123"
```

This is dangerous.

Why?

Because secrets may leak through:

- Git commits.
- Logs.
- Screenshots.
- Error reports.
- Shared configuration files.

Use environment variables or an appropriate secrets-management service.

Example:

```python
import os
from pymilvus import MilvusClient

token = os.environ["MILVUS_TOKEN"]

client = MilvusClient(
    uri=os.environ["MILVUS_URI"],
    token=token
)
```

Set the variables outside your source code.

### Engineering principle

A credential should not need to be visible in your Git repository for your application to run.

---

# 52. Tenant Isolation and Security

This deserves special attention.

Suppose a user sends:

```python
filter='tenant_id == "A"'
```

Can you trust it?

Not automatically.

A malicious user might change it to:

```python
filter='tenant_id == "B"'
```

If your backend simply forwards the browser's filter, private records may become accessible.

### Correct approach

```text
Authenticated User
        |
        v
Backend Authentication
        |
        v
Resolve Trusted Tenant ID
        |
        v
Build Mandatory Tenant Filter
        |
        v
Milvus Search
        |
        v
Return Authorised Results
```

The backend must enforce the tenant condition.

Do not allow the client to remove or override mandatory access restrictions.

---

# 🧰 PART 9 — PYTHON APPLICATION ENGINEERING

# 53. Build a Reusable Milvus Service

So far, we have written individual operations.

A real application should organise database logic into reusable components.

Instead of scattering database calls across every API endpoint, create a dedicated service layer.

### What is a service layer?

A service layer contains application logic that coordinates operations.

Example:

```text
FastAPI Route
     |
     v
Knowledge Service
     |
     v
Milvus Repository
     |
     v
Milvus Database
```

This separation makes the application easier to test and maintain.

---

# 54. Project Structure

```text
knowledge-platform/
│
├── app/
│   │
│   ├── main.py
│   │
│   ├── config.py
│   │
│   ├── database/
│   │   └── milvus_client.py
│   │
│   ├── services/
│   │   ├── embedding_service.py
│   │   └── knowledge_service.py
│   │
│   ├── repositories/
│   │   └── document_repository.py
│   │
│   └── schemas/
│       └── document.py
│
├── tests/
│   ├── test_documents.py
│   └── test_search.py
│
├── requirements.txt
│
└── .env.example
```

### Why this structure?

`main.py`:

Application entry point.

`config.py`:

Configuration loading.

`database/milvus_client.py`:

Database connection management.

`embedding_service.py`:

Embedding generation.

`knowledge_service.py`:

Application-level retrieval logic.

`document_repository.py`:

Database operations.

`schemas/document.py`:

Request and response models.

`tests/`:

Automated tests.

---

# 55. Configuration Management

Create:

```python
# app/config.py

import os


class Settings:
    MILVUS_URI = os.getenv(
        "MILVUS_URI",
        "http://localhost:19530"
    )

    MILVUS_TOKEN = os.getenv(
        "MILVUS_TOKEN"
    )

    COLLECTION_NAME = os.getenv(
        "MILVUS_COLLECTION",
        "knowledge"
    )


settings = Settings()
```

### Why centralise configuration?

Imagine the database URI is used in 20 files.

If it changes, you must edit multiple locations.

Centralised configuration makes maintenance easier.

---

# 56. Database Client

```python
# app/database/milvus_client.py

from pymilvus import MilvusClient

from app.config import settings


def get_milvus_client():

    if not settings.MILVUS_TOKEN:
        raise RuntimeError(
            "MILVUS_TOKEN is not configured"
        )

    return MilvusClient(
        uri=settings.MILVUS_URI,
        token=settings.MILVUS_TOKEN
    )
```

This example targets a server deployment.

For local Milvus Lite, you would use its local URI/path configuration instead.

### Why not create clients everywhere?

Centralising client creation helps maintain consistent connection settings and reduces duplicated code.

For a production service, also design client lifecycle, startup/shutdown behaviour, connection reuse, timeouts, and health checks according to the SDK and deployment model.

---

# 57. Repository Layer

```python
# app/repositories/document_repository.py

class DocumentRepository:

    def __init__(self, client, collection_name):
        self.client = client
        self.collection_name = collection_name

    def insert(self, documents):

        return self.client.insert(
            collection_name=self.collection_name,
            data=documents
        )

    def upsert(self, documents):

        return self.client.upsert(
            collection_name=self.collection_name,
            data=documents
        )

    def search(
        self,
        query_vector,
        limit=10,
        filter_expression=None
    ):

        return self.client.search(
            collection_name=self.collection_name,
            data=[query_vector],
            limit=limit,
            filter=filter_expression,
            output_fields=[
                "title",
                "content",
                "category"
            ]
        )

    def query(self, filter_expression):

        return self.client.query(
            collection_name=self.collection_name,
            filter=filter_expression,
            output_fields=[
                "title",
                "content",
                "category"
            ]
        )
```

### Why use a repository?

The repository separates database access from the business logic.

If your application changes its database interaction strategy, you have a central place to update.

---

# 58. Embedding Service

Remember:

Milvus does not automatically turn arbitrary text into a semantic embedding simply because you inserted a string.

Your application needs an embedding model or a supported integration.

Example interface:

```python
class EmbeddingService:

    def __init__(self, model):
        self.model = model

    def embed_document(self, text):

        vector = self.model.encode(text)

        return vector.tolist()

    def embed_query(self, text):

        vector = self.model.encode(text)

        return vector.tolist()
```

This is a generic interface.

The actual model library and method depend on your chosen embedding model.

### Why separate document and query methods?

Document and query embeddings should follow the model's intended retrieval instructions.

Some embedding models use different prefixes or instructions for queries and documents.

For example:

```text
Document instruction:
Represent this passage for retrieval.

Query instruction:
Represent this question for retrieving relevant passages.
```

Using the wrong instruction may reduce retrieval quality even when the dimensions match.

---

# 59. FastAPI Search Endpoint

Let's expose a retrieval API.

FastAPI is a Python web framework used to build APIs.

Example:

```python
from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()


class SearchRequest(BaseModel):
    query: str
    limit: int = 10


@app.post("/search")
def search_documents(request: SearchRequest):

    # 1. Generate query embedding.
    query_vector = embedding_service.embed_query(
        request.query
    )

    # 2. Search Milvus.
    results = repository.search(
        query_vector=query_vector,
        limit=request.limit
    )

    # 3. Return application response.
    return {
        "query": request.query,
        "results": results
    }
```

This is a structural example.

The actual application must initialise `embedding_service` and `repository` using the selected model and database configuration.

### What should a production endpoint additionally handle?

- Authentication.
- Authorisation.
- Tenant filtering.
- Input validation.
- Rate limiting.
- Request timeouts.
- Exception handling.
- Logging.
- Response shaping.
- Query limits.

---

# 60. Error Handling

Database operations can fail.

Examples:

- Server unavailable.
- Invalid schema.
- Collection not found.
- Authentication failure.
- Dimension mismatch.
- Request timeout.

Do not let raw database exceptions become uncontrolled application crashes.

Conceptually:

```python
try:

    results = repository.search(
        query_vector=query_vector,
        limit=10
    )

except Exception as exc:

    logger.exception(
        "Milvus search failed"
    )

    raise RuntimeError(
        "Document search is temporarily unavailable"
    ) from exc
```

In a production API, translate errors into appropriate HTTP responses.

Do not expose passwords, internal addresses, stack traces, or sensitive infrastructure details to clients.

---

# 🧪 PART 10 — ADVANCED PRACTICAL LABS

# 61. Lab 01 — Build a Hybrid Retrieval Engine

## Objective

Create a collection that supports:

- Dense semantic retrieval.
- Sparse lexical retrieval.
- Hybrid ranking.
- Metadata filtering.

### Requirements

Your collection should contain:

```text
id
title
content
category
tenant_id
dense_vector
sparse_vector
```

### Tasks

1. Define a collection schema.
2. Configure the BM25 function.
3. Configure dense and sparse indexes.
4. Insert technical documents.
5. Generate dense embeddings.
6. Search using dense retrieval.
7. Search using sparse retrieval.
8. Perform hybrid retrieval.
9. Apply RRF ranking.
10. Compare retrieval results.

### Test queries

```text
"Explain operating system memory management."
```

```text
"ERR_CONNECTION_RESET"
```

```text
"Difference between stack and heap."
```

```text
"Python list comprehension"
```

### Evaluation

For every query, record:

- Relevant documents.
- Dense-only ranking.
- Sparse-only ranking.
- Hybrid ranking.
- Retrieval latency.

Explain which method performed best and why.

---

# 62. Lab 02 — Build a Multi-Vector Product Search

## Objective

Create a product retrieval system.

### Collection fields

```text
product_id
name
description
category
price
title_vector
description_vector
image_vector
```

### Tasks

1. Generate title embeddings.
2. Generate description embeddings.
3. Generate image embeddings.
4. Insert products.
5. Search title vectors.
6. Search description vectors.
7. Search image vectors.
8. Combine retrieval lists.
9. Apply ranking.
10. Filter by price and category.

### Example query

```text
"Affordable lightweight laptop for programming."
```

### Expected learning

Understand why a product may be relevant through its title, description, or image even when one representation alone is insufficient.

---

# 63. Lab 03 — Index Benchmarking

## Objective

Compare vector indexes using a controlled dataset.

### Dataset

```text
Number of vectors: 100,000
Dimension: 128
Metric: COSINE
Top-K: 10
```

### Compare

- FLAT.
- IVF.
- HNSW.

### Measure

- Index build duration.
- Search latency.
- p50.
- p95.
- p99.
- Recall@10.
- Memory consumption.

### Result table

| Index | Recall@10 | p50 | p95 | Memory |
|---|---:|---:|---:|---:|
| FLAT | | | | |
| IVF | | | | |
| HNSW | | | | |

### Important

Use the same dataset and query vectors for all comparisons.

Use FLAT or another trusted exact-search method to establish the recall baseline.

---

# 64. Lab 04 — Multi-Tenant Retrieval

## Objective

Build a shared collection containing documents from multiple tenants.

### Example data

```text
Tenant A:
- Python Notes
- Data Structures Notes

Tenant B:
- Operating Systems Notes
- Computer Networks Notes
```

### Tasks

1. Add `tenant_id` to the schema.
2. Insert documents for multiple tenants.
3. Authenticate a user in the application.
4. Resolve the tenant ID from the trusted session.
5. Apply a mandatory tenant filter.
6. Search documents.
7. Test cross-tenant access attempts.

### Security test

A user from Tenant A attempts to request Tenant B's documents.

Expected:

The backend must reject or prevent the unauthorised retrieval.

Do not rely on the browser to enforce this rule.

---

# 🐛 PART 11 — ADVANCED TROUBLESHOOTING

# 65. Problem: Search Is Slow

Possible causes:

- Wrong index.
- Poorly tuned ANN parameters.
- Too many requested results.
- Excessive concurrency.
- Large filter scope.
- Insufficient query capacity.
- Cold object-storage access.
- High memory pressure.
- Slow network.

### Debugging procedure

1. Measure latency distribution.
2. Inspect CPU and memory.
3. Check collection loading.
4. Inspect index configuration.
5. Measure a representative query.
6. Compare exact and approximate search.
7. Reduce unnecessary output fields.
8. Test a different ANN parameter.
9. Inspect resource saturation.
10. Repeat under controlled conditions.

Do not randomly increase `nprobe`, `ef`, or replicas without measuring the effect.

---

# 66. Problem: Search Results Are Irrelevant

Possible causes:

- Wrong embedding model.
- Query/document instruction mismatch.
- Poor chunking.
- Incorrect preprocessing.
- Incompatible embedding spaces.
- Wrong metric.
- Poorly designed metadata filters.
- Insufficient ANN recall.
- Weak source content.

### Debugging procedure

First, inspect the embedding pipeline.

Then compare ANN retrieval with exact retrieval.

If exact retrieval is also poor, the problem is likely not merely the ANN index.

It may be:

- Embedding quality.
- Data quality.
- Chunking.
- Query formulation.
- Retrieval metric.

If exact search works but ANN search misses relevant results, investigate index configuration and search parameters.

---

# 67. Problem: Memory Consumption Is Too High

Possible causes:

- Too many loaded collections.
- Large HNSW graph.
- Too many replicas.
- Large raw vectors.
- Insufficient quantization.
- Concurrent query buffers.
- Runtime overhead.

### Possible solutions

- Review collection loading.
- Evaluate quantized indexes.
- Evaluate DiskANN.
- Reduce unnecessary replicas.
- Release unused collections.
- Reassess embedding dimensions.
- Measure actual memory consumption.

Do not reduce embedding dimensions blindly.

A smaller embedding may reduce memory but damage retrieval quality.

---

# 68. Problem: Hybrid Search Is Worse Than Dense Search

Hybrid search is not guaranteed to improve every query.

Possible causes:

- Poor sparse representation.
- Incorrect analyzer.
- Poor BM25 configuration.
- Bad ranking weights.
- Weak sparse candidates.
- Incompatible query preprocessing.
- Different retrieval signals conflicting.

### Debugging strategy

Compare:

1. Dense-only results.
2. Sparse-only results.
3. RRF results.
4. Weighted results.

Inspect the rankings manually.

If sparse retrieval returns irrelevant candidates, hybrid ranking may reduce overall quality.

---

# 69. Problem: Duplicate Documents

Possible causes:

- Unstable primary keys.
- Repeated ingestion events.
- Missing idempotency.
- Incorrect upsert behaviour.
- Multiple document versions.

### Solution

Use stable document identifiers.

For example:

```text
tenant_id + source_id + document_id
```

Then design an idempotent ingestion workflow.

---

# 📊 PART 12 — PRODUCTION OBSERVABILITY

# 70. What Should You Monitor?

A production vector database needs continuous monitoring.

## 70.1 Query metrics

Monitor:

- Search request count.
- Search latency.
- Error rate.
- QPS.
- Query concurrency.
- Result counts.

## 70.2 Resource metrics

Monitor:

- CPU.
- Memory.
- Disk.
- Network.
- Object-storage latency.
- Cache behaviour.

## 70.3 Data metrics

Monitor:

- Insert throughput.
- Upsert volume.
- Delete volume.
- Segment count.
- Index-building progress.
- Compaction activity.
- Loaded collections.

## 70.4 Reliability metrics

Monitor:

- Failed requests.
- Node availability.
- Restart count.
- Storage errors.
- Recovery activity.
- Replication state where applicable.

### Why monitor all of these?

Because a high-latency search may be caused by something other than the search algorithm.

For example:

```text
Query latency increased.
```

Possible cause:

```text
Object storage latency increased.
```

Without observability, you may spend hours tuning HNSW when the real issue is storage access.

---

# 71. Logs vs Metrics vs Traces

These concepts are related but different.

### Logs

Tell you what happened.

Example:

```text
Search request failed.
```

### Metrics

Tell you how much or how often something happened.

Example:

```text
Search p95 latency = 120 ms.
```

### Traces

Show how one request moved through different components.

Example:

```text
API
 |
 v
Embedding Service
 |
 v
Milvus Proxy
 |
 v
Query Node
 |
 v
Response
```

A trace helps identify where time was spent.

Use all three.

---

# 🔁 PART 13 — RELIABILITY AND DATA LIFECYCLE

# 72. Backup and Recovery

A production deployment needs a recovery plan.

Important elements may include:

- Collection metadata.
- Object-storage data.
- WAL and relevant recovery state.
- Configuration.
- Credentials and secrets.
- Application-side document identity information.

Do not assume copying only the container filesystem creates a complete backup.

Use supported backup mechanisms appropriate to the deployment version.

### Recovery test

A proper recovery exercise should demonstrate:

1. Backup creation.
2. Backup integrity verification.
3. Restoration into a suitable environment.
4. Collection availability.
5. Search correctness.
6. Data consistency.
7. Application reconnection.

A backup that has never been restored is not a proven recovery strategy.

---

# 73. Retention and Deletion

Applications may need data-retention policies.

Example:

```text
Delete documents older than 3 years.
```

But deleting data involves more than issuing one request.

Consider:

- Application records.
- Milvus entities.
- Object storage.
- Backups.
- Replicas.
- Compaction.
- Regulatory retention requirements.

### Logical deletion vs physical erasure

A database may record a logical deletion first.

Physical storage reclamation may occur later.

For sensitive data, verify the actual deletion and retention guarantees of the complete system.

Do not promise immediate physical erasure simply because a delete API returned successfully.

---

# 74. Schema Evolution

Your application will change.

Initially:

```text
id
title
vector
```

Later:

```text
id
title
category
tenant_id
model_version
vector
```

This is schema evolution.

It means changing a data structure while preserving application correctness.

### Before changing a schema

Ask:

- Can the existing collection be altered?
- Does the new field require a new index?
- Does the embedding dimension change?
- Do existing records need migration?
- Can old and new application versions coexist?
- What happens during partial migration?

### Embedding model migration

Suppose your original model produces 384-dimensional embeddings.

Your new model produces 768-dimensional embeddings.

Do not simply insert the new vectors into the old 384-dimensional field.

You need a migration strategy.

Possible approach:

1. Create a new vector field or collection.
2. Generate new embeddings.
3. Backfill existing documents.
4. Build the new index.
5. Validate retrieval quality.
6. Switch application traffic.
7. Retire the old representation after verification.

---

# 🏁 PART 14 — CAPSTONE PROJECT

# 75. Build an Intelligent Knowledge Retrieval Platform

Now we combine everything.

## Project objective

Build a knowledge retrieval backend capable of searching technical documents using multiple retrieval strategies.

### Features

- Document ingestion.
- Dense embeddings.
- BM25 full-text retrieval.
- Hybrid search.
- Metadata filtering.
- Multi-tenant isolation.
- Document updates.
- Deletion.
- Search ranking.
- Monitoring.
- Automated tests.

## 75.1 Architecture

```text
                   CLIENT
                     |
                     v
                FASTAPI
                     |
          +----------+----------+
          |          |          |
          v          v          v
       AUTH       SEARCH     INGESTION
          |          |          |
          v          v          v
      TENANT     EMBEDDING    DOCUMENT
      CONTEXT      MODEL      PROCESSOR
                     |          |
                     v          v
                  MILVUS <------+
                     |
          +----------+----------+
          |          |          |
          v          v          v
        DENSE      SPARSE     METADATA
        INDEX      INDEX      FILTERS
          |          |          |
          +----------+----------+
                     |
                     v
                  RANKER
                     |
                     v
               SEARCH RESULTS
```

## 75.2 Suggested project structure

```text
milvus-knowledge-platform/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── config.py
│   │   │
│   │   ├── api/
│   │   │   ├── documents.py
│   │   │   └── search.py
│   │   │
│   │   ├── services/
│   │   │   ├── embedding.py
│   │   │   ├── retrieval.py
│   │   │   ├── ingestion.py
│   │   │   └── ranking.py
│   │   │
│   │   ├── database/
│   │   │   ├── milvus.py
│   │   │   └── schema.py
│   │   │
│   │   ├── repositories/
│   │   │   └── documents.py
│   │   │
│   │   └── security/
│   │       └── tenancy.py
│   │
│   ├── tests/
│   │
│   └── requirements.txt
│
├── docs/
│   ├── architecture.md
│   ├── schema.md
│   └── benchmarking.md
│
└── README.md
```

## 75.3 API design

### Add a document

```http
POST /documents
```

### Update a document

```http
PUT /documents/{document_id}
```

### Delete a document

```http
DELETE /documents/{document_id}
```

### Semantic search

```http
POST /search/semantic
```

### Full-text search

```http
POST /search/full-text
```

### Hybrid search

```http
POST /search/hybrid
```

### Health check

```http
GET /health
```

## 75.4 Acceptance criteria

The project is complete when:

- [ ] Documents can be inserted.
- [ ] Documents can be updated.
- [ ] Documents can be deleted.
- [ ] Dense search works.
- [ ] Full-text search works.
- [ ] Hybrid search works.
- [ ] Metadata filtering works.
- [ ] Tenant restrictions are enforced by the backend.
- [ ] Embedding model version is tracked.
- [ ] Search results include useful metadata.
- [ ] Errors are handled properly.
- [ ] Automated tests pass.
- [ ] Search latency is benchmarked.
- [ ] Recall is evaluated against a baseline.
- [ ] Backup and recovery strategy is documented.

---

# 🎤 PART 15 — ADVANCED INTERVIEW QUESTIONS

## Indexing

**Q1. What is the difference between FLAT and ANN?**

FLAT performs exhaustive search. ANN uses approximate candidate-selection structures to reduce search work.

**Q2. What is IVF?**

An inverted-file vector index that divides vectors into clusters and searches selected clusters.

**Q3. What is nlist?**

The number of clusters in an IVF index.

**Q4. What is nprobe?**

The number of clusters examined during IVF search.

**Q5. What is HNSW?**

A graph-based approximate nearest-neighbour index using hierarchical navigation.

**Q6. What does M control in HNSW?**

Graph connectivity.

**Q7. What does efConstruction control?**

The search effort used during graph construction.

**Q8. What does ef control?**

The search effort during HNSW querying.

**Q9. What is DiskANN?**

A disk-oriented graph-based ANN approach designed for large datasets that may not fit in RAM.

**Q10. What is Product Quantization?**

A vector-compression method that divides vectors into subvectors and represents them using learned codebooks.

## Retrieval

**Q11. What is filtered vector search?**

Vector similarity retrieval constrained by scalar conditions.

**Q12. What is range search?**

Retrieval of vectors satisfying a defined distance or similarity range.

**Q13. What is hybrid search?**

Combining multiple retrieval methods, such as dense semantic and sparse lexical search.

**Q14. What is BM25?**

A term-based relevance-ranking algorithm using term frequency, inverse document frequency, and document-length normalisation.

**Q15. What is an analyzer?**

A text-processing component that prepares text for full-text retrieval.

**Q16. What is RRF?**

Reciprocal Rank Fusion, a ranking method that combines positions from multiple result lists.

**Q17. What is weighted ranking?**

A ranking strategy that combines retrieval scores using configured weights.

**Q18. What is multi-vector search?**

Searching multiple vector fields associated with the same entities.

**Q19. What is multimodal retrieval?**

Retrieval involving different modalities such as text, images, and audio.

## Data modelling

**Q20. What is multi-tenancy?**

Serving multiple customers through one application or service while maintaining appropriate data isolation.

**Q21. What is a partition key?**

A designated scalar field used to organise records into partitions and narrow search scope when filtered.

**Q22. What is dynamic metadata?**

Additional flexible metadata stored without declaring every field in the fixed schema.

**Q23. What is idempotency?**

The property that repeating an operation has the same intended final effect as performing it once.

**Q24. What is schema evolution?**

Changing the database structure while maintaining application correctness and data compatibility.

## Performance and production

**Q25. What is p95 latency?**

The latency within which 95% of measured requests complete.

**Q26. What is QPS?**

Queries processed per second.

**Q27. Why is recall important?**

It measures how many true relevant neighbours were retrieved.

**Q28. Why can increasing ef improve recall?**

It allows HNSW to explore more candidates, potentially improving neighbour discovery at increased computational cost.

**Q29. Why might more replicas not solve high latency?**

Because the bottleneck could be poor indexing, storage access, CPU contention, or query complexity rather than serving capacity.

**Q30. What is the difference between authentication and authorisation?**

Authentication verifies identity. Authorisation determines permitted operations.

**Q31. Why is tenant filtering not sufficient by itself for security?**

Because the backend must enforce the tenant identity using trusted authentication context, not client-controlled conditions.

**Q32. Why is backup testing important?**

Because a backup is useful only if it can be restored correctly.

**Q33. What is the difference between logical deletion and physical erasure?**

Logical deletion marks records as deleted; physical erasure concerns removal of the underlying stored data.

**Q34. Why should embedding model versions be tracked?**

Different models may produce incompatible vector spaces, dimensions, or retrieval behaviour.

**Q35. What is the purpose of a retrieval benchmark?**

To measure latency, recall, resource usage, and throughput under a representative workload.

---

# 📚 PART 16 — ADVANCED GLOSSARY

| Term | Meaning |
|---|---|
| FLAT | Exhaustive vector-search index |
| IVF | Inverted File Index |
| nlist | Number of IVF clusters |
| nprobe | Number of IVF clusters searched |
| HNSW | Hierarchical Navigable Small World |
| M | HNSW graph connectivity parameter |
| efConstruction | HNSW graph-construction search effort |
| ef | HNSW query search effort |
| DiskANN | Disk-oriented approximate vector search |
| Vamana | Graph structure used in DiskANN |
| Quantization | Reduced-precision or compressed representation |
| Scalar Quantization | Compression of individual numerical values |
| Product Quantization | Compression of subvectors using codebooks |
| Codebook | Learned set of representative patterns |
| Dense Retrieval | Semantic vector retrieval |
| Sparse Retrieval | Sparse lexical or learned-sparse retrieval |
| BM25 | Term-based relevance-ranking algorithm |
| Analyzer | Text-processing component |
| Tokenization | Breaking text into tokens |
| Hybrid Search | Combination of retrieval strategies |
| RRF | Reciprocal Rank Fusion |
| Weighted Ranker | Score-combination strategy |
| Multi-Vector Search | Search across multiple vector fields |
| Multimodal Retrieval | Retrieval across different data modalities |
| Filter Selectivity | Fraction of records satisfying a filter |
| Range Search | Search using a distance or similarity range |
| Multi-Tenancy | Serving multiple isolated customers |
| Partition Key | Scalar field used for partition-based organisation |
| Idempotency | Repeated execution with the same intended final effect |
| Schema Evolution | Controlled modification of database structure |
| p50 | 50th-percentile latency |
| p95 | 95th-percentile latency |
| p99 | 99th-percentile latency |
| QPS | Queries per second |
| Concurrency | Overlapping execution of operations |
| Benchmark | Controlled performance measurement |
| RBAC | Role-Based Access Control |
| TLS | Transport Layer Security |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |

---

# 🏁 PART 17 — MODULE 02 COMPLETION CHECKLIST

## Index engineering

- [ ] Understand FLAT.
- [ ] Understand IVF.
- [ ] Understand nlist and nprobe.
- [ ] Understand HNSW.
- [ ] Understand M.
- [ ] Understand efConstruction.
- [ ] Understand ef.
- [ ] Understand DiskANN.
- [ ] Understand scalar quantization.
- [ ] Understand Product Quantization.
- [ ] Select an index using workload measurements.

## Search engineering

- [ ] Configure Top-K.
- [ ] Configure index-specific search parameters.
- [ ] Perform filtered vector search.
- [ ] Understand filter selectivity.
- [ ] Understand range search.
- [ ] Understand query pagination.
- [ ] Interpret similarity scores correctly.

## Advanced retrieval

- [ ] Understand dense retrieval.
- [ ] Understand sparse retrieval.
- [ ] Understand BM25.
- [ ] Understand analyzers and tokenization.
- [ ] Configure full-text retrieval.
- [ ] Understand hybrid search.
- [ ] Understand RRF.
- [ ] Understand weighted ranking.
- [ ] Perform multi-vector search.
- [ ] Understand multimodal retrieval.

## Data engineering

- [ ] Design application-oriented schemas.
- [ ] Understand multi-tenancy.
- [ ] Understand partition keys.
- [ ] Use dynamic metadata appropriately.
- [ ] Implement upsert workflows.
- [ ] Understand idempotency.
- [ ] Plan embedding model migrations.
- [ ] Understand schema evolution.

## Production engineering

- [ ] Benchmark indexes.
- [ ] Measure p50, p95, and p99.
- [ ] Measure QPS.
- [ ] Test concurrency.
- [ ] Monitor memory.
- [ ] Understand collection loading and releasing.
- [ ] Understand replicas.
- [ ] Implement authentication.
- [ ] Understand RBAC.
- [ ] Understand TLS.
- [ ] Enforce tenant isolation.
- [ ] Document backup and recovery.
- [ ] Test error handling.

## Capstone

- [ ] Build the knowledge retrieval platform.
- [ ] Implement dense search.
- [ ] Implement BM25 retrieval.
- [ ] Implement hybrid search.
- [ ] Implement metadata filtering.
- [ ] Implement multi-tenant isolation.
- [ ] Implement document updates.
- [ ] Benchmark search quality.
- [ ] Document architecture and deployment.

---

# 🦚 FINAL LESSON — THE ENGINEER'S WAY OF THINKING

My friend, remember this:

A beginner asks:

> Which vector index is fastest?

An engineer asks:

> Fastest for which dataset, which recall target, which query distribution, which hardware, and which concurrency level?

A beginner asks:

> Should I use hybrid search?

An engineer asks:

> Are my queries primarily semantic, lexical, or mixed? Does sparse retrieval add useful candidates? Does the ranking strategy improve measured relevance?

A beginner asks:

> Can I add more replicas?

An engineer asks:

> What is the actual bottleneck? Query capacity, CPU, memory, storage, filtering, or index configuration?

That difference is what we are trying to develop.

**Don't blindly optimise. Measure first. Understand the bottleneck. Change one thing. Measure again.**

And one final thought:

> A powerful system is not the system with the most complicated architecture. It is the system whose architecture solves the actual problem without wasting resources. 🪷

## Milvus learning sequence

| Module | Focus | Status |
|---|---|---|
| Module 01 | Foundations & Architecture | Completed |
| Module 02 | Applied & Advanced Engineering | Current module |
| Module 03 | Production & Industry Engineering | Next |

**Module 02 is complete when you can build, evaluate, and optimise a real retrieval application—not merely explain what HNSW or BM25 stands for.** 🦚
