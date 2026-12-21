# 🦅 Milvus — Module 01: Foundations & Architecture

> **Module theme:** Understand how a vector database thinks, stores, searches, and manages information.
>
> **Difficulty:** Beginner → Intermediate  
> **Technology:** Milvus 3.x concepts, with version-sensitive behaviour identified  
> **Primary language:** Python  
> **Database category:** Vector Database  
> **Learning objective:** Become capable of explaining Milvus architecture, designing a basic vector collection, performing similarity searches, and understanding what happens internally when a request reaches Milvus.

---

# 🪷 0. Before We Begin — Our Mission

Imagine you're building an AI assistant.

A student asks:

> "Explain how a computer remembers information."

Your application has thousands of documents:

- Computer memory
- Operating systems
- RAM and ROM
- CPU architecture
- Data structures
- Programming tutorials
- University notes

A traditional database can find documents containing the exact words you search for.

But what if the document says:

> "A computer uses temporary storage to hold data while programs are running."

And the student searches:

> "Where does a computer keep information while executing a program?"

The wording is different, but the meaning is related.

A simple keyword search might struggle.

We need a different way to represent and retrieve information.

That is where **vector search** enters the story.

And Milvus is one of the systems designed to perform this job.

## 🎯 What you should understand after this module

By the end, you should be able to:

1. Explain why vector databases exist.
2. Understand vectors, dimensions, vector spaces, and embeddings.
3. Understand how text becomes numerical representations.
4. Explain similarity and distance calculations.
5. Understand exact search versus approximate nearest-neighbour search.
6. Understand collections, entities, fields, schemas, and primary keys.
7. Understand Milvus architecture and its major components.
8. Explain how data moves through Milvus.
9. Understand WAL, segments, indexing, object storage, and metadata storage.
10. Understand consistency and durability.
11. Install and use Milvus locally.
12. Create a collection and perform insert, search, query, and delete operations.
13. Understand common engineering mistakes and how to debug them.

No need to memorise everything immediately. We are building an engineering mental model. 🧠

---

# 🧩 PART 1 — WHY VECTOR DATABASES EXIST

# 1. What Is a Database?

Before understanding a vector database, let's understand a normal database.

A **database** is an organised system for storing, managing, retrieving, and modifying information.

Think of your college library.

Books are arranged using:

- Book ID
- Title
- Author
- Subject
- Publication year
- Shelf number

Instead of searching randomly through every book, the library uses organised information to locate what you need.

A database does something similar.

### Example: Student database

Imagine a table:

| Student ID | Name | Branch | Semester |
|---|---|---|---|
| 101 | Aman | CSE | 3 |
| 102 | Rahul | ECE | 3 |
| 103 | Priya | CSE | 4 |

Here:

- A row represents one student.
- A column represents one property.
- A table contains organised records.
- A query retrieves information.

SQL query:

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

The database returns students belonging to CSE.

Simple, right? 😄

## 1.1 What is structured data?

**Structured data** is information organised according to a predefined format.

Examples:

- Student ID: integer
- Student name: text
- Age: integer
- CGPA: decimal
- Admission date: date

The database knows what kind of information belongs in each column.

## 1.2 What is unstructured data?

**Unstructured data** does not naturally fit into a simple table of predefined fields.

Examples:

- Images
- Videos
- Audio recordings
- Documents
- PDFs
- Natural-language conversations
- Medical scans

A paragraph can contain thousands of words. An image can contain millions of pixels.

Storing the file is one problem.

Finding the most relevant file based on its meaning is another problem.

That second problem is where vector representations become useful.

---

# 2. Traditional Database vs Vector Database

Let's compare them using a simple situation.

Suppose you have these documents:

**Document A**

"Python is a programming language used for software development."

**Document B**

"Java is widely used to build enterprise applications."

**Document C**

"Machine learning systems learn patterns from data."

**Document D**

"Python supports artificial intelligence and machine learning."

You search:

> "Which documents discuss AI development using Python?"

A traditional keyword search might look for exact terms such as `AI`, `Python`, and `development`.

A semantic search system attempts to identify related meaning.

It may recognise that:

- Artificial intelligence is related to AI.
- Machine learning is an area of AI.
- Software development is related to building applications.

The system does not magically understand English. It relies on numerical representations produced by an embedding model.

### Traditional search

```text
Query
  |
  v
Keyword matching
  |
  v
Matching documents
```

### Vector search

```text
Query
  |
  v
Embedding model
  |
  v
Query vector
  |
  v
Similarity search
  |
  v
Most similar document vectors
  |
  v
Matching documents
```

### Important distinction

A vector database does not replace every traditional database.

A typical application may use:

- PostgreSQL for transactions and relational data.
- Redis for caching.
- Object storage for original files.
- Milvus for vector retrieval.

Different systems solve different problems.

### 🧠 Remember this

A traditional database primarily helps you find records using their stored attributes.

A vector database helps you find records using the similarity of their numerical representations.

---

# 3. What Is a Vector?

Now we reach the mathematical foundation.

Don't panic. Mathematics is not coming to attack you. 😂

A **vector** is an ordered collection of numerical values.

For example:

```text
[2, 4]
```

This is a two-dimensional vector.

Another example:

```text
[2, 4, 6]
```

This is a three-dimensional vector.

A vector can be represented mathematically as:

\[
V = [v_1, v_2, v_3, \ldots, v_n]
\]

Where:

- \(V\) is the vector.
- \(v_1, v_2, v_3\) are individual numerical components.
- \(n\) is the number of components.

## 3.1 Vector as a point

Imagine a graph.

It has two axes:

- X-axis
- Y-axis

A point can be represented as:

\[
A = (2,3)
\]

This means:

- Move 2 units horizontally.
- Move 3 units vertically.

The point is now represented using two numbers.

A three-dimensional point needs three coordinates:

\[
B = (2,3,4)
\]

It has:

- X-coordinate
- Y-coordinate
- Z-coordinate

This is the basic intuition behind vectors.

## 3.2 Why are vectors useful in AI?

Computers work with numerical data.

But humans communicate using:

- Words
- Images
- Audio
- Video
- Documents

An AI model can transform this information into numerical representations.

For example:

```text
"Apple is a fruit."
       |
       v
Embedding Model
       |
       v
[0.12, 0.85, -0.21, 0.43, ...]
```

This numerical representation is called an **embedding**.

We will understand embeddings deeply in the next section.

## 3.3 What is a dimension?

A dimension is one numerical position in a vector.

Consider:

```python
vector = [0.2, 0.5, 0.8, 0.1]
```

There are four numbers.

Therefore:

\[
Dimension = 4
\]

Another example:

```python
vector = [0.2, 0.5, 0.8]
```

Its dimension is 3.

### Important Milvus concept

Suppose an embedding model generates vectors containing 768 numerical values.

Then:

```text
Embedding dimension = 768
```

Your Milvus vector field must be configured to accept that dimension.

You cannot insert a 768-dimensional vector into a field configured for dimension 384.

Why?

Because every vector in a particular vector field must follow its declared dimensional structure.

Imagine a box designed to hold exactly 768 numbered compartments.

A 384-number object does not match that structure.

### Example

```python
vector_a = [0.1, 0.2, 0.3, 0.4]
vector_b = [0.5, 0.6, 0.7, 0.8]
```

Both have dimension 4.

But:

```python
vector_c = [0.1, 0.2]
```

This has dimension 2.

It cannot be compared directly with `vector_a` using ordinary vector distance operations.

### ⚠️ Engineering lesson

Always know:

- Which embedding model generated your vectors.
- Which model version was used.
- What dimension it produces.
- What data type it returns.
- Whether the query and stored vectors belong to the same embedding space.

A dimension mismatch is one of the easiest ways to break a vector-search pipeline.

---

# 4. What Is an Embedding?

This is one of the most important concepts in the entire module.

An **embedding** is a numerical representation of an object produced by a machine-learning model.

The object may be:

- A sentence
- A paragraph
- An image
- An audio clip
- A product description
- A document chunk

An embedding model transforms that object into a vector.

### The process

```text
Human-readable information
          |
          v
    Embedding Model
          |
          v
  Numerical Representation
          |
          v
        Vector
```

Example:

```text
Input:
"I love programming."

Output:
[0.21, -0.14, 0.82, 0.31, ...]
```

The output numbers are not random decorations.

The model has learned a numerical representation that can help capture patterns and relationships in its training data.

## 4.1 How does an embedding model work?

Let's simplify the process.

Suppose you provide:

```text
"Machine learning is interesting."
```

An embedding model performs several internal operations.

### Step 1: Tokenization

**Tokenization** means breaking text into smaller units called tokens.

For example:

```text
"Machine learning is interesting."
```

A simplified token representation might be:

```text
["Machine", "learning", "is", "interesting", "."]
```

Actual tokenization depends on the model.

A token may be:

- A complete word
- Part of a word
- A punctuation mark
- Another subword unit

For example, a model may split an uncommon word into smaller subword pieces.

### Step 2: Token IDs

Neural networks operate on numerical inputs.

Therefore, tokens are converted into numerical identifiers.

Illustration:

```text
Machine      -> 1024
learning     -> 2051
is           -> 17
interesting  -> 4821
```

These numbers are illustrative only.

### Step 3: Token embeddings

Each token is represented using a learned numerical vector.

```text
Machine      -> [0.1, 0.3, 0.2, ...]
learning     -> [0.4, 0.2, 0.8, ...]
interesting  -> [0.6, 0.1, 0.5, ...]
```

These token-level representations are processed by the model.

### Step 4: Contextual processing

Modern embedding models commonly use neural-network architectures that process relationships between tokens.

For example:

```text
"Bank near the river"
```

and:

```text
"Bank account balance"
```

The word `bank` has different meanings in these contexts.

A contextual model can use surrounding information to build a more appropriate representation.

### Step 5: Pooling or representation selection

The model needs to produce a final representation for the input.

Depending on its architecture, it may use:

- A special classification token.
- Mean pooling.
- Another pooling strategy.
- A model-specific projection.

**Pooling** means combining information from multiple token representations into a single representation.

The exact method depends on the embedding model.

### Step 6: Final embedding

The model produces a fixed-length vector.

```text
"Machine learning is interesting."
                |
                v
       Embedding Model
                |
                v
[0.21, -0.14, 0.82, 0.31, ...]
```

This vector can now be stored in Milvus.

## 4.2 Does Milvus generate embeddings?

Usually, no.

This distinction is extremely important.

Milvus is primarily responsible for storing, indexing, and retrieving vectors.

Your application normally calls an embedding model separately.

```text
              USER
                |
                v
          APPLICATION
                |
                v
         EMBEDDING MODEL
                |
                v
            VECTOR
                |
                v
             MILVUS
                |
                v
        SIMILAR RESULTS
```

Milvus also provides integrations and built-in retrieval capabilities, but do not confuse the vector database with the embedding model.

### Common embedding model families

Examples include:

- Sentence Transformers
- BGE
- E5
- OpenAI embedding models
- CLIP-style multimodal embedding models

The correct model depends on the task, language, domain, cost, and latency requirements.

## 4.3 What is an embedding space?

An **embedding space** is the mathematical space in which embedding vectors are represented.

Imagine a map.

Cities that are geographically close appear near each other.

An embedding space works with learned numerical relationships instead of geographical coordinates.

For example, a well-trained semantic embedding model may place representations of:

```text
"car"
"automobile"
"vehicle"
```

closer together than:

```text
"car"
"banana"
```

This is an illustrative expectation, not a guarantee for every model.

### Important warning

The vector itself does not contain an English explanation of its meaning.

You cannot look at:

```text
[0.21, -0.14, 0.82, 0.31]
```

and reliably translate it into:

> "This sentence discusses machine learning."

The numerical representation is meaningful through the model and the learned embedding space.

---

# 5. Dense, Sparse, and Binary Vectors

Not all vectors have the same structure.

Milvus supports multiple vector representations.

Let's understand the three major categories.

## 5.1 Dense vectors

A dense vector contains numerical values across most or all of its dimensions.

Example:

```python
dense_vector = [
    0.12,
    0.45,
    -0.32,
    0.87,
    0.19
]
```

Most positions contain meaningful numerical values.

Dense vectors are widely used for semantic search.

For example:

```text
"How do I learn Python?"
```

A dense embedding may capture semantic relationships with:

```text
"Beginner guide to Python programming"
```

Even when the wording differs.

### When are dense vectors useful?

- Semantic search
- Recommendation systems
- Image similarity
- Text similarity
- RAG retrieval

## 5.2 Sparse vectors

A sparse vector contains relatively few non-zero values compared with the total possible dimensions.

Example:

```text
Dimension: 10,000

Non-zero positions:
12  -> 0.8
205 -> 0.4
912 -> 0.9
```

Most positions are zero.

Sparse representations are useful for lexical and keyword-oriented retrieval.

A classic example is a representation based on word importance.

### What is TF-IDF?

TF-IDF stands for:

**Term Frequency – Inverse Document Frequency.**

It estimates how important a word is in a document relative to a collection of documents.

Two parts:

**Term Frequency (TF):**

How frequently does a term appear in a document?

**Inverse Document Frequency (IDF):**

How uncommon is that term across the document collection?

A word appearing in nearly every document may be less useful for distinguishing documents.

A rare but meaningful term may be more useful.

Sparse vectors can represent these term-weight relationships.

Modern sparse retrieval may also use learned sparse representations.

## 5.3 Binary vectors

Binary vectors contain bits:

```text
[1, 0, 1, 1, 0, 0, 1, 0]
```

Each position contains either:

- 0
- 1

They can be useful for compact feature representations and binary similarity search.

## 5.4 Comparison

| Property | Dense | Sparse | Binary |
|---|---|---|---|
| Values | Floating point | Mostly non-zero entries represented sparsely | Bits |
| Typical use | Semantic retrieval | Lexical retrieval | Binary similarity |
| Representation | Many populated dimensions | Few populated dimensions | 0 or 1 |
| Example | `[0.2, 0.4, 0.8]` | `{2:0.8, 9:0.3}` | `[1,0,1,0]` |

### 🧠 Engineering insight

Dense and sparse retrieval solve slightly different problems.

Dense retrieval is often good at finding meaning.

Sparse retrieval is often good at finding exact terms.

Combining them can improve search quality.

We will implement hybrid retrieval in a later module. Here, just understand the foundation.

---

# 🧮 PART 2 — MATHEMATICS OF VECTOR SEARCH

# 6. What Is Similarity?

Suppose you have two sentences:

A:

```text
"I enjoy learning programming."
```

B:

```text
"I like studying computer coding."
```

Their words are different.

But their meanings are related.

An embedding model may produce two vectors that are relatively close in its embedding space.

We need a mathematical method to measure how close or similar two vectors are.

That method is called a **similarity metric** or **distance metric**, depending on the calculation.

Milvus supports multiple metrics depending on the vector type and index.

Let's understand the important ones.

## 6.1 Euclidean Distance — L2

Euclidean distance measures the straight-line distance between two points.

Imagine two houses on a map.

The straight-line distance between them is their Euclidean distance.

For two-dimensional vectors:

\[
A=(a_1,a_2)
\]

\[
B=(b_1,b_2)
\]

The formula is:

\[
D(A,B)=\sqrt{(a_1-b_1)^2+(a_2-b_2)^2}
\]

For \(n\) dimensions:

\[
D(A,B)=\sqrt{\sum_{i=1}^{n}(a_i-b_i)^2}
\]

### Example

```text
A = [1, 2]
B = [4, 6]
```

\[
D(A,B)=\sqrt{(1-4)^2+(2-6)^2}
\]

\[
=\sqrt{9+16}
\]

\[
=\sqrt{25}=5
\]

Distance = 5.

### How to interpret L2?

Smaller distance means closer vectors.

```text
Distance 1.2 -> closer
Distance 4.8 -> farther
```

For L2:

**Lower is better.**

## 6.2 Inner Product — IP

The inner product is also called the dot product.

For two vectors:

\[
A=[a_1,a_2,\ldots,a_n]
\]

\[
B=[b_1,b_2,\ldots,b_n]
\]

The formula is:

\[
A \cdot B = \sum_{i=1}^{n}a_i b_i
\]

### Example

```text
A = [2, 3]
B = [4, 5]
```

\[
A\cdot B=(2\times4)+(3\times5)
\]

\[
=8+15=23
\]

Inner product = 23.

For the usual Milvus IP ranking:

**Higher is better.**

However, remember that the value depends on vector magnitude as well as direction.

That matters when comparing embeddings.

## 6.3 Cosine Similarity

Cosine similarity measures the angle between two vectors.

It focuses on their direction rather than their magnitude.

Formula:

\[
Cosine(A,B)=\frac{A\cdot B}{\|A\|\|B\|}
\]

Where:

- \(A\cdot B\) is the dot product.
- \(\|A\|\) is the magnitude of vector A.
- \(\|B\|\) is the magnitude of vector B.

### Example

```text
A = [1, 0]
B = [1, 0]
```

Both point in the same direction.

Cosine similarity:

\[
1
\]

Now:

```text
A = [1, 0]
B = [0, 1]
```

They are perpendicular.

Cosine similarity:

\[
0
\]

Finally:

```text
A = [1, 0]
B = [-1, 0]
```

They point in opposite directions.

Cosine similarity:

\[
-1
\]

### Interpretation

| Cosine value | Meaning |
|---|---|
| 1 | Same direction |
| 0 | Perpendicular |
| -1 | Opposite direction |

For cosine similarity:

**Higher is better.**

## 6.4 Hamming Distance

Hamming distance counts how many positions differ between two binary vectors.

Example:

```text
A = 101101
B = 100001
```

Compare:

```text
A = 1 0 1 1 0 1
B = 1 0 0 0 0 1
    ----------- 
    0 0 1 1 0 0
```

There are two differing positions.

Therefore:

\[
Hamming(A,B)=2
\]

Smaller Hamming distance means more similar binary vectors.

## 6.5 Jaccard Distance

Jaccard similarity compares the overlap between two sets.

Formula:

\[
J(A,B)=\frac{|A\cap B|}{|A\cup B|}
\]

Where:

- \(A\cap B\) represents common elements.
- \(A\cup B\) represents all unique elements.

Jaccard distance is:

\[
D_J=1-J(A,B)
\]

Example:

```text
A = {Python, Java, C++}
B = {Python, JavaScript, C++}
```

Common elements:

```text
{Python, C++}
```

All unique elements:

```text
{Python, Java, C++, JavaScript}
```

Therefore:

\[
J=\frac{2}{4}=0.5
\]

\[
D_J=1-0.5=0.5
\]

Smaller Jaccard distance means greater similarity.

## 6.6 Metric comparison

| Metric | Measures | Better result |
|---|---|---|
| L2 | Straight-line distance | Lower |
| IP | Dot product | Higher |
| COSINE | Direction similarity | Higher |
| HAMMING | Different bit positions | Lower |
| JACCARD distance | Set difference | Lower |

### ⚠️ Very important

Do not choose a metric randomly.

The embedding model, normalization strategy, vector type, and retrieval objective all matter.

A mismatch between the embedding model's intended similarity behaviour and the database metric can reduce retrieval quality.

---

# 7. What Is Nearest Neighbour Search?

Suppose a database contains these vectors:

```text
A = [1, 2]
B = [2, 3]
C = [8, 9]
D = [1, 1]
```

Your query vector is:

```text
Q = [1, 2]
```

Which stored vector is closest?

Obviously A, because it is identical.

The database needs to compare the query vector with stored vectors and return the closest results.

This is called **Nearest Neighbour Search**.

## 7.1 What does K mean in KNN?

K means the number of nearest results you want.

If:

```text
K = 1
```

Return one nearest vector.

If:

```text
K = 3
```

Return three nearest vectors.

Example:

```text
Query
  |
  v
Compare with stored vectors
  |
  v
Rank by similarity
  |
  v
Return top 3
```

## 7.2 Exact search

Exact nearest-neighbour search compares the query against every stored vector.

Suppose you have 1 million vectors.

An exhaustive search may need to calculate distances against all 1 million candidates.

For a simple dense vector comparison, the work grows roughly with:

\[
O(ND)
\]

Where:

- \(N\) = number of stored vectors.
- \(D\) = vector dimension.

If:

```text
N = 1,000,000
D = 768
```

The system has a large amount of numerical work to perform.

Exact search provides a useful accuracy baseline but may be expensive at scale.

## 7.3 Approximate Nearest Neighbour — ANN

ANN stands for **Approximate Nearest Neighbour**.

Instead of exhaustively checking every vector, the search algorithm uses an index to identify a promising subset of candidates.

Then it compares or refines those candidates.

```text
1,000,000 stored vectors
          |
          v
       ANN Index
          |
          v
  Candidate selection
          |
          v
  Detailed comparison
          |
          v
       Top 10
```

The algorithm aims to find very good neighbours without examining every vector.

### Why approximate?

Because it may not always return the exact same neighbours as exhaustive search.

The system trades some potential recall for faster search.

## 7.4 What is recall?

Recall measures how many of the true relevant neighbours were successfully retrieved.

\[
Recall@K=
\frac{\text{Relevant results retrieved}}
{\text{Total relevant results}}
\]

Suppose exact search finds these five nearest neighbours:

```text
A, B, C, D, E
```

ANN returns:

```text
A, B, C, X, E
```

Four out of five exact neighbours were retrieved.

\[
Recall@5=\frac{4}{5}=0.8
\]

Recall = 80%.

### What is latency?

Latency is the time taken to complete an operation.

Example:

```text
Search started: 10:00:00.000
Search completed: 10:00:00.040
```

Latency = 40 milliseconds.

### What is throughput?

Throughput measures how many operations a system completes per unit of time.

Example:

```text
10,000 searches per second
```

### Engineering trade-off

A vector-search engineer often balances:

- Recall
- Latency
- Throughput
- Memory consumption
- Index-building time
- Storage cost

There is no universally perfect index configuration.

The correct configuration depends on the workload.

---

# 🏗️ PART 3 — INTRODUCING MILVUS

# 8. What Is Milvus?

**Milvus is an open-source vector database designed to store, index, and retrieve high-dimensional vector data efficiently.**

It is commonly used in:

- Semantic search
- Retrieval-Augmented Generation
- Recommendation systems
- Image retrieval
- AI agent memory
- Multimodal search
- Similarity search applications

Milvus is not an LLM.

It is not an embedding model.

It is not a replacement for every relational database.

Its central responsibility is vector retrieval and the data infrastructure surrounding it.

## 8.1 What problem does Milvus solve?

Imagine storing 50 million document embeddings.

Your application needs to:

1. Insert vectors.
2. Search vectors.
3. Filter by metadata.
4. Build indexes.
5. Handle concurrent requests.
6. Scale search capacity.
7. Recover from failures.
8. Manage data efficiently.

Writing all of that infrastructure yourself would be a substantial engineering project.

Milvus provides a system for handling these responsibilities.

## 8.2 Where does Milvus fit in an AI application?

Consider an AI document assistant.

```text
              USER
                |
                v
         CHAT APPLICATION
                |
                v
          USER QUESTION
                |
                v
         EMBEDDING MODEL
                |
                v
           QUERY VECTOR
                |
                v
             MILVUS
                |
                v
        RELEVANT DOCUMENTS
                |
                v
          LLM CONTEXT
                |
                v
          LLM GENERATION
                |
                v
          FINAL ANSWER
```

Milvus retrieves relevant information.

The application decides what to do with the retrieved information.

The LLM generates the response.

### Remember this distinction

| Component | Responsibility |
|---|---|
| Embedding model | Converts information into vectors |
| Milvus | Stores, indexes, and retrieves vectors |
| Application | Coordinates the workflow |
| LLM | Generates language responses |
| Object storage | Stores original files when required |

---

# 9. Milvus Deployment Modes

Milvus provides different deployment options.

The correct choice depends on the workload.

## 9.1 Milvus Lite

Milvus Lite is designed for lightweight local development and experimentation.

Imagine you are building a college project on your laptop.

You do not want to configure a distributed database cluster just to test a few thousand vectors.

Milvus Lite provides a simpler local experience.

Example:

```python
from pymilvus import MilvusClient

client = MilvusClient("milvus_demo.db")
```

The path is used by Milvus Lite to manage its local data.

**Version note:** Milvus Lite 3.x uses a directory-based local storage layout. Do not assume that a `.db` suffix means it behaves like a conventional single-file SQLite database.

### Suitable for

- Learning
- Prototypes
- Local experiments
- Small applications
- Testing retrieval logic

### Not intended as a substitute for

- Large distributed clusters
- High-availability production deployments
- Large-scale independent read/write scaling

## 9.2 Milvus Standalone

Standalone deployment runs Milvus as a server.

Your application connects to it over a network.

```text
Python Application
        |
        | Network Request
        v
Milvus Standalone
        |
        v
Storage Infrastructure
```

This is useful when you want a separate database service without deploying a full distributed cluster.

## 9.3 Milvus Distributed

Distributed deployment is intended for larger workloads.

It separates responsibilities across multiple components and nodes.

```text
                 CLIENTS
                    |
                    v
                  PROXY
                    |
           +--------+--------+
           |                 |
           v                 v
      STREAMING NODES    QUERY NODES
           |                 |
           v                 v
          WAL           OBJECT STORAGE
                             ^
                             |
                        DATA NODES
```

This allows different workloads to scale independently.

For example:

- More Streaming Nodes or streaming capacity for ingestion.
- More Query Nodes for search workloads.
- More Data Nodes for indexing and compaction tasks.

The exact component layout depends on the Milvus version and deployment configuration.

### Deployment comparison

| Feature | Lite | Standalone | Distributed |
|---|---|---|---|
| Primary purpose | Local development | Server deployment | Large-scale deployment |
| Setup complexity | Low | Medium | High |
| Network service | Not required for basic local use | Yes | Yes |
| Independent scaling | No | Limited | Yes |
| Best for | Learning and prototypes | Smaller services | Production-scale workloads |

---

# 🧠 PART 4 — MILVUS DATA MODEL

# 10. How Does Milvus Organise Information?

Milvus uses a data model built around collections and entities.

If you understand relational databases, several concepts will feel familiar.

Let's build the hierarchy.

```text
Milvus Database
       |
       v
   Collection
       |
       v
     Schema
       |
       v
      Fields
       |
       v
     Entities
       |
       v
      Values
```

Now let's understand every component.

## 10.1 Database

A database is a logical namespace for organising collections.

You can use databases to separate different application areas or tenants, depending on your design.

Example:

```text
Milvus
  |
  +-- university
  |
  +-- ecommerce
  |
  +-- support_system
```

A database helps organise collections.

It is not the same thing as a collection.

## 10.2 Collection

A **collection** is a logical container for entities sharing a schema.

It is similar to a table in a relational database.

Example:

```text
Collection: documents
```

It may contain:

| id | title | category | vector |
|---|---|---|---|
| 1 | Python Basics | Programming | `[... ]` |
| 2 | Operating Systems | CSE | `[... ]` |
| 3 | Data Structures | CSE | `[... ]` |

The collection defines the structure of the data it stores.

## 10.3 Entity

An **entity** represents one stored record.

In the previous example:

```text
id = 1
title = Python Basics
category = Programming
vector = [...]
```

That complete record is one entity.

A collection contains multiple entities.

## 10.4 Field

A field is an individual property of an entity.

Examples:

- `id`
- `title`
- `category`
- `content`
- `vector`

Fields have data types.

For example:

```text
id       -> INT64
title    -> VARCHAR
category -> VARCHAR
vector   -> FLOAT_VECTOR
```

## 10.5 Schema

A **schema** defines the structure of a collection.

It specifies:

- Which fields exist.
- Which data types those fields use.
- Which field is the primary key.
- The dimension of vector fields.
- Other field-level properties.

Think of a schema as a blueprint.

A builder cannot construct a building correctly without knowing the intended structure.

Similarly, Milvus uses a schema to validate and organise entities.

### Example schema

```text
Collection: documents

Fields:
--------------------------------
id          INT64
title       VARCHAR
category    VARCHAR
content     VARCHAR
embedding   FLOAT_VECTOR(768)
--------------------------------
```

This schema describes the expected structure.

An entity inserted into this collection must satisfy the required field constraints.

---

# 11. Primary Key

A **primary key** uniquely identifies an entity within a collection.

In a relational database, you may have:

```sql
student_id INT PRIMARY KEY
```

In Milvus, a collection must have exactly one primary field.

Supported primary field types include:

- INT64
- VARCHAR

Example:

```text
id = 101
```

This identifies a particular entity.

Why do we need it?

Imagine storing 10,000 documents with identical titles.

How would you update or delete the correct document?

A unique identifier solves that problem.

## 11.1 AutoID

AutoID means Milvus automatically generates primary-key values.

Conceptually:

```text
Insert document A
       |
       v
Milvus assigns ID 1

Insert document B
       |
       v
Milvus assigns ID 2
```

You do not need to generate the ID yourself.

### Manual ID vs AutoID

| Manual ID | AutoID |
|---|---|
| Application supplies ID | Milvus generates ID |
| Useful for external identifiers | Useful for automatically assigned identifiers |
| Application manages uniqueness | Database manages ID generation |

### Important

AutoID does not mean that you should ignore your application's document identity.

A document may still have an external identifier stored in another field.

---

# 12. Scalar Fields and Vector Fields

Milvus collections can contain different kinds of fields.

Two major categories are:

1. Scalar fields
2. Vector fields

## 12.1 Scalar fields

Scalar fields store individual values.

Examples:

```text
age = 20
price = 499.99
category = "Programming"
is_active = true
```

Typical scalar types include:

- BOOL
- INT8
- INT16
- INT32
- INT64
- FLOAT
- DOUBLE
- VARCHAR
- JSON
- ARRAY

Scalar fields are useful for metadata and filtering.

## 12.2 Vector fields

Vector fields store vector representations.

Examples:

```text
embedding = [0.12, 0.32, 0.54, ...]
```

They are used for similarity search.

## 12.3 Why store both?

Imagine a product-search application.

A product has:

```text
product_id
product_name
price
category
brand
embedding
```

The embedding helps identify semantically similar products.

The scalar fields allow the application to filter the results.

For example:

> Find products similar to this phone, but only those costing less than ₹20,000.

The application needs both vector similarity and metadata filtering.

### Important engineering principle

A vector result without useful metadata may not be useful to the application.

Design your collection around the information your retrieval system needs to return and filter.

---

# 13. Vector Data Types in Milvus

Milvus supports different vector field types.

The major types include:

## 13.1 FLOAT_VECTOR

Stores 32-bit floating-point values.

Example:

```python
[0.12, 0.45, -0.23, 0.88]
```

Commonly used for dense embeddings.

## 13.2 FLOAT16_VECTOR

Stores 16-bit floating-point values.

It can reduce storage and memory requirements compared with float32.

However, reduced precision may affect numerical accuracy.

## 13.3 BFLOAT16_VECTOR

Uses a 16-bit floating-point format designed to preserve a wider exponent range than traditional float16.

It is common in machine-learning workloads.

## 13.4 INT8_VECTOR

Stores signed 8-bit integer values.

Possible component values:

```text
-128 to 127
```

Useful in quantized representations.

## 13.5 BINARY_VECTOR

Stores binary values.

Example:

```text
10101010
```

Useful for binary similarity operations.

## 13.6 SPARSE_FLOAT_VECTOR

Stores sparse numerical representations.

Useful for lexical and learned sparse retrieval.

### Memory calculation

Suppose you store:

```text
Number of vectors = 1,000,000
Dimension = 768
Data type = float32
```

A float32 value requires 4 bytes.

Raw vector memory:

\[
N \times D \times 4
\]

\[
1,000,000 \times 768 \times 4
\]

\[
=3,072,000,000 \text{ bytes}
\]

Approximately 3.07 GB in decimal units.

This is only the raw vector payload estimate.

It excludes:

- Index structures
- Metadata
- Primary keys
- Segment overhead
- Replicas
- Caches
- Runtime memory
- Other storage overhead

### 🧠 Why does this matter?

Because a system storing millions of vectors can require substantial memory and storage.

This is why index selection, quantization, and storage architecture matter.

---

# 🏛️ PART 5 — MILVUS INTERNAL ARCHITECTURE

# 14. Understanding Milvus Architecture

Now we move from using Milvus to understanding how it works internally.

This is where you begin thinking like a database engineer.

Milvus 3.x uses a modular architecture with separated control and data responsibilities.

Its architecture includes:

1. Access Layer
2. Coordinator
3. Worker Nodes
4. Storage Infrastructure

Let's understand each one.

## 14.1 High-level architecture

```text
                     APPLICATION
                          |
                          v
                    MILVUS CLIENT
                          |
                          v
                  +---------------+
                  |  ACCESS LAYER |
                  |    PROXY      |
                  +---------------+
                          |
                          v
                  +---------------+
                  |  COORDINATOR  |
                  |               |
                  | Cluster       |
                  | Metadata      |
                  | Scheduling    |
                  | Timestamps    |
                  +---------------+
                          |
              +-----------+-----------+
              |           |           |
              v           v           v
        STREAMING      QUERY        DATA
          NODES        NODES        NODES
              |           |           |
              v           v           v
             WAL      OBJECT       INDEXING
                      STORAGE      COMPACTION
                          |
                          v
                   METADATA STORE
```

This is a conceptual diagram.

The exact implementation and component arrangement are version-dependent.

Now let's understand why these components exist.

---

# 15. Access Layer — Proxy

The Proxy is the front door of Milvus.

When your application sends a request, it enters the system through the access layer.

Imagine a large office building.

Visitors do not walk directly into every department.

They first meet reception.

Reception checks where they need to go and directs them appropriately.

The Proxy plays a similar role.

### Main responsibilities

- Receive client requests.
- Validate incoming requests.
- Route requests.
- Distribute operations to appropriate workers.
- Aggregate intermediate search results.
- Return final results to clients.

### Example

Your Python application sends:

```python
client.search(...)
```

Conceptually:

```text
Python Application
        |
        v
       Proxy
        |
        v
   Request Routing
        |
        v
   Search Workers
```

The Proxy does not need to perform every heavy vector calculation itself.

It coordinates the request path.

### Why stateless?

A stateless component does not rely on keeping essential user-specific session state in its own local memory between requests.

This makes it easier to:

- Restart.
- Replace.
- Add more instances.
- Load-balance traffic.

The system can route requests through different Proxy instances.

### What is load balancing?

Load balancing distributes incoming requests across available service instances.

Example:

```text
             1000 REQUESTS
                    |
                    v
              LOAD BALANCER
               /    |    \
              v     v     v
          PROXY 1 PROXY 2 PROXY 3
```

This can prevent one Proxy from receiving all the traffic.

---

# 16. Coordinator — The Brain

The Coordinator manages cluster-level responsibilities.

Think of it as a project manager.

It does not personally perform every task.

Instead, it decides:

- Which work needs to happen.
- Which worker should perform it.
- Which resources are available.
- How cluster topology is managed.
- How tasks are scheduled.

### Major responsibilities

1. Cluster topology management.
2. DDL and DCL management.
3. Timestamp management.
4. Streaming-service coordination.
5. Query-node management.
6. Historical data management.
7. Compaction scheduling.
8. Index-building task scheduling.

### What is DDL?

DDL stands for **Data Definition Language**.

It deals with database structure.

Examples:

- Create collection.
- Drop collection.
- Create index.
- Create partition.

### What is DCL?

DCL stands for **Data Control Language**.

It deals with access-control operations.

Examples:

- Grant permissions.
- Revoke permissions.

### What is TSO?

TSO means **Timestamp Oracle**.

In a distributed database, operations may arrive from different clients and different machines.

The system needs a way to establish an ordering of operations.

TSO provides timestamps that help Milvus coordinate the ordering and visibility of data operations.

Example:

```text
Insert A -> Timestamp 100
Insert B -> Timestamp 101
Insert C -> Timestamp 102
```

These values are illustrative.

The important concept is that timestamps help the system reason about operation order and consistency.

### Why is ordering important?

Imagine:

1. You insert a document.
2. You immediately search for it.

The database needs to know whether the insert is visible to the search.

Without a reliable ordering and visibility mechanism, different components could disagree about what data should be visible.

That leads us to consistency.

---

# 17. Streaming Nodes

Streaming Nodes are responsible for stream-oriented data processing.

Think of new incoming records as a continuously flowing river.

```text
Incoming Writes
      |
      v
Streaming Node
      |
      v
WAL
      |
      v
Growing Data
```

Their responsibilities include:

- Processing incoming writes.
- Working with the WAL.
- Managing growing data.
- Supporting searches against growing data.
- Managing shard-level processing and consistency.
- Helping transition data into historical storage.

### What is growing data?

Growing data is recently ingested data that has not yet completed the transition into sealed historical segments.

Example:

```text
10:00 — Insert document A
10:01 — Insert document B
10:02 — Insert document C
```

These new records may initially be managed as growing data.

They are not necessarily already represented in the same way as fully persisted and indexed historical data.

### Why not write everything directly into final indexes?

Because continuously modifying large search indexes can be expensive.

A database needs a strategy for handling new writes efficiently.

Milvus separates the stream-processing path from historical indexing work.

This helps balance ingestion and search workloads.

---

# 18. Query Nodes

Query Nodes are responsible for searching historical, sealed data.

Think of them as the library staff who know where the organised books are stored.

They work with:

- Sealed segments.
- Vector indexes.
- Loaded historical data.
- Search execution.

### Example

Suppose you have 10 million stored vectors.

Most of them have already been persisted and indexed.

A user sends a search request.

The Query Nodes search the relevant loaded historical data.

### Why separate Query Nodes?

Because search traffic may grow independently from ingestion traffic.

Suppose:

```text
Daily insertions: 100,000
Search requests: 10,000,000
```

You may need more search capacity without increasing write-processing capacity by the same amount.

Separating responsibilities allows more flexible scaling.

---

# 19. Data Nodes

Data Nodes perform background processing on historical data.

Important tasks include:

- Index building.
- Compaction.
- Historical data processing.

Imagine a library receiving thousands of new books.

Some staff receive and organise books.

Other staff prepare catalogues and reorganise shelves.

Data Nodes perform comparable background database work.

### Why is index building separate?

Building an index can consume substantial:

- CPU
- Memory
- Disk or object-storage bandwidth

If all index-building work competed directly with interactive search operations, user-facing performance could suffer.

Separating background processing helps manage resource contention.

---

# 20. Storage Infrastructure

Milvus relies on multiple storage responsibilities.

The main categories are:

1. Metadata storage
2. Object storage
3. WAL or message-log storage

These are not interchangeable.

Let's understand each.

## 20.1 Metadata storage

Metadata describes the database and its operational state.

Examples:

- Collection schemas.
- Collection configuration.
- Node information.
- Segment metadata.
- Checkpoints.
- Cluster-related state.

In a typical Milvus 3.x deployment, etcd is used for metadata storage.

Think of metadata as the library catalogue.

The catalogue does not contain every complete book.

It tells the system what exists and how it is organised.

## 20.2 Object storage

Object storage stores durable data objects.

Examples:

- Persisted segment data.
- Index files.
- Data files.
- Other persisted artefacts.

Common object-storage systems include:

- MinIO
- Amazon S3
- Other S3-compatible storage
- Supported cloud object stores

### What is MinIO?

MinIO is an object-storage system that exposes an S3-compatible API.

It can be used as part of a Milvus deployment.

### Why object storage?

Object storage is designed to store large amounts of durable data.

It can be separated from the compute nodes that process that data.

This creates an important architectural advantage:

**Compute can scale without requiring every compute node to own a separate permanent copy of the entire dataset.**

## 20.3 Write-Ahead Log — WAL

WAL stands for **Write-Ahead Log**.

This is one of the most important concepts in database engineering.

A write-ahead log records changes before those changes are considered committed according to the system's durability rules.

Imagine writing an important assignment.

Before reorganising your final document, you keep a record of the changes.

If your editor crashes, you can recover your work from that record.

A WAL serves a related purpose.

### Simplified process

```text
Application sends INSERT
          |
          v
      Milvus
          |
          v
    WAL records write
          |
          v
   Write is committed
          |
          v
  Data processing continues
```

If a component crashes, the system can replay relevant logged operations to recover work.

### Why is WAL important?

Without a durable record of writes, a crash during processing could result in lost or inconsistent operations.

The WAL helps the system recover.

### What is Woodpecker?

Woodpecker is a cloud-native WAL implementation used by Milvus.

In the Milvus 3.x architecture, it is part of the write-log infrastructure.

It is designed to work with object storage rather than relying on the traditional assumption that every write log must be maintained on local disks.

Do not assume every Milvus version uses exactly the same WAL deployment configuration.

---

# 21. Control Plane vs Data Plane

This is an important distributed-systems concept.

## 21.1 Control plane

The control plane manages the system.

It handles decisions such as:

- Which node should perform a task?
- Which resources are available?
- What is the cluster topology?
- How should workloads be scheduled?

In Milvus, the Coordinator plays a central control-plane role.

## 21.2 Data plane

The data plane handles actual data operations.

Examples:

- Inserting records.
- Processing writes.
- Searching vectors.
- Reading stored data.
- Executing background data operations.

### Simple analogy

Imagine a railway system.

Control plane:

- Decides train schedules.
- Assigns tracks.
- Coordinates traffic.

Data plane:

- Actually moves trains and passengers.

Both are necessary.

### Milvus mental model

```text
           CONTROL PLANE
                 |
                 v
            COORDINATOR
                 |
                 v
        Schedules and manages
                 |
                 v
            DATA PLANE
                 |
       +---------+---------+
       |         |         |
       v         v         v
    STREAM    QUERY      DATA
    NODES     NODES      NODES
```

---

# 22. Storage-Compute Separation

This is one of the architectural ideas behind Milvus's scalability.

Let's understand it carefully.

### Traditional tightly coupled design

Imagine a server that stores data locally and also performs every operation.

```text
SERVER
  |
  +-- Storage
  |
  +-- Search
  |
  +-- Indexing
```

If the server becomes overloaded, scaling may require adding more powerful machines or distributing data carefully.

### Separated design

Milvus separates persistent storage from many compute responsibilities.

```text
        COMPUTE LAYER
   +----------------------+
   | Streaming Nodes      |
   | Query Nodes          |
   | Data Nodes           |
   +----------------------+
              |
              v
       STORAGE LAYER
   +----------------------+
   | Object Storage       |
   | WAL Storage          |
   | Metadata Storage     |
   +----------------------+
```

### What are the benefits?

1. Query capacity can be increased independently.
2. Index-building capacity can be increased independently.
3. Persistent storage can grow independently.
4. Compute nodes can be replaced more easily.
5. Resource allocation can be more flexible.

### Important nuance

Storage-compute separation does not mean compute nodes never use memory, caches, local temporary storage, or loaded data.

It means durable storage responsibilities are architecturally separated from many compute responsibilities.

---

# 🔄 PART 6 — HOW DATA MOVES THROUGH MILVUS

# 23. The Insert Lifecycle

Now let's follow a document from your Python application into Milvus.

Suppose we insert:

```text
Document:
"Python is useful for machine learning."
```

Its embedding is:

```text
[0.12, 0.45, 0.21, ...]
```

We also have:

```text
id = 101
category = "Programming"
```

### Step 1 — Client request

The Python application sends an insert request.

```text
Python Client
     |
     v
Insert Request
```

### Step 2 — Proxy

The Proxy receives and validates the request.

### Step 3 — Shard routing

Milvus determines which shard should handle the record according to its routing configuration.

### What is a shard?

A shard is a logical subdivision of a collection's write-processing path.

Sharding helps distribute data processing.

Think of a large shop with several billing counters.

Instead of sending every customer to one counter, customers can be distributed among several counters.

### What is a virtual channel?

A virtual channel, often called a vchannel, is a logical channel used to represent a shard's stream of operations.

A physical channel, or pchannel, is associated with the underlying streaming infrastructure.

The exact mapping and implementation depend on the Milvus architecture version.

For now, remember:

- Shard: logical write distribution.
- Vchannel: logical stream associated with shard processing.
- Pchannel: underlying physical stream association.

### Step 4 — Streaming Node

The appropriate Streaming Node processes the write.

### Step 5 — Timestamp assignment

A timestamp is assigned to help establish operation order and visibility.

### Step 6 — WAL

The write is recorded in the WAL.

This is a major durability step.

### Step 7 — Growing segment

The data is processed into a growing segment.

New data can be searched according to the applicable consistency and visibility rules.

### Step 8 — Flush

At an appropriate point, the growing segment transitions into a sealed segment.

### Step 9 — Object storage

Persisted segment data is written to object storage.

### Step 10 — Index building

Data Nodes can build indexes for the sealed data.

### Step 11 — Query serving

Query Nodes load the appropriate historical data and indexes for searching.

### Complete lifecycle

```text
Application
    |
    v
  Proxy
    |
    v
 Shard Routing
    |
    v
Streaming Node
    |
    v
Timestamp Assignment
    |
    v
    WAL
    |
    v
Growing Segment
    |
    v
Flush / Seal
    |
    v
Object Storage
    |
    v
Index Building
    |
    v
Query Node Loading
    |
    v
Historical Search
```

This is a simplified conceptual lifecycle. Actual processing can involve asynchronous work, checkpoints, retries, and additional coordination.

---

# 24. What Is a Segment?

A segment is a unit of data organisation and processing inside Milvus.

Think of a collection as a large library.

Instead of managing every book as one enormous structure, the library organises books into smaller groups.

Milvus uses segments to manage data efficiently.

Two important segment states are:

1. Growing
2. Sealed

## 24.1 Growing segment

A growing segment receives new data.

It is associated with active ingestion and streaming processing.

Example:

```text
Growing Segment
----------------
Document A
Document B
Document C
```

New records may be added while the segment is growing.

## 24.2 Sealed segment

A sealed segment represents historical data that has been finalised for that lifecycle stage.

It is treated as immutable for the purposes of the normal segment lifecycle.

Example:

```text
Sealed Segment
----------------
Document A
Document B
Document C
```

New writes are not simply appended to that same sealed segment.

### Why have two types?

Because new data and historical data have different operational requirements.

Growing data needs efficient write handling.

Sealed data can be processed for long-term storage, indexing, and historical search.

---

# 25. What Is Flush?

Flush is the process that finalises growing data into sealed data.

Simplified:

```text
Growing Segment
       |
       v
  Finalisation
       |
       v
 Sealed Segment
       |
       v
 Object Storage
```

Why is this useful?

Because historical data can be organised and indexed for efficient searching.

### Important distinction

Flush is not the same as creating a vector index.

Flush concerns finalising and persisting data.

Index building is a separate processing task.

---

# 26. What Is Compaction?

Over time, a database may accumulate many small segments.

Managing thousands of tiny segments can create unnecessary overhead.

Compaction reorganises data by merging or rewriting segments according to the database's rules.

### Example

Before compaction:

```text
Segment 1: 100 records
Segment 2: 150 records
Segment 3: 80 records
Segment 4: 120 records
```

After a conceptual compaction:

```text
Segment A: 450 records
```

This is only an illustration. Actual compaction depends on segment sizes, data state, configuration, and version-specific rules.

### Why compact?

- Reduce small-segment overhead.
- Improve data organisation.
- Apply logical deletions during processing.
- Improve storage efficiency.
- Support efficient historical data management.

### What happens to deleted data?

A delete operation should not be assumed to immediately erase every physical byte.

Databases often record logical deletion information first.

Physical cleanup may happen later through compaction and storage-management processes.

---

# 27. What Is Index Building?

An index is an additional data structure that helps the database find relevant records efficiently.

Imagine searching for a word in a 1,000-page book.

You could read every page.

Or you could use the index at the back of the book.

A database index serves a similar purpose.

For vector data, an index helps identify promising nearest-neighbour candidates.

### Simplified lifecycle

```text
Sealed Segment
      |
      v
Data Node
      |
      v
Load Data
      |
      v
Build Index
      |
      v
Store Index
      |
      v
Query Node
      |
      v
Fast Retrieval
```

Index construction can involve substantial computation and memory.

That is why it is treated as a separate engineering workload.

---

# 28. What Happens During Search?

Now let's follow a search request.

Suppose a user searches:

> "How do I build a website using Python?"

The application generates a query embedding.

```text
Query Text
    |
    v
Embedding Model
    |
    v
Query Vector
```

The application sends that vector to Milvus.

### Step 1 — Proxy receives request

The Proxy validates and routes the request.

### Step 2 — Shard distribution

The request is directed towards the relevant shard processing paths.

### Step 3 — Search growing data

Streaming Nodes can search the growing data they manage.

Why?

Because recently inserted information may not yet be represented as fully processed historical data.

### Step 4 — Search sealed data

Query Nodes search the loaded historical segments.

### Step 5 — Local result reduction

Workers produce intermediate search results.

### Step 6 — Result aggregation

Intermediate results are merged.

### Step 7 — Top-K results

Milvus returns the highest-ranked results according to the configured metric and search parameters.

### Complete search flow

```text
User Query
    |
    v
Embedding Model
    |
    v
Query Vector
    |
    v
   Proxy
    |
    v
Shard Routing
    |
    +--------------------+
    |                    |
    v                    v
Streaming Nodes       Query Nodes
    |                    |
    v                    v
Growing Data          Sealed Data
    |                    |
    +----------+---------+
               |
               v
       Result Aggregation
               |
               v
             Top-K
               |
               v
          Application
```

The exact request flow is more sophisticated than this simplified diagram, but this is the right mental model for understanding the major responsibilities.

---

# 🔐 PART 7 — CONSISTENCY AND DURABILITY

# 29. What Is Consistency?

Imagine you insert a record:

```text
id = 101
title = "Milvus Architecture"
```

Immediately afterwards, you perform a search.

Should the new record appear?

That question concerns data visibility and consistency.

**Consistency** describes the guarantees a database provides about which writes are visible to reads.

In a distributed database, different components may process and receive data at different times.

Therefore, visibility needs to be managed carefully.

## 29.1 Strong consistency

Strong consistency provides the strongest freshness guarantee among Milvus's consistency levels.

A read waits for the required latest data visibility condition.

Use it when immediate freshness is particularly important.

Example:

- A workflow where a write must be visible before a subsequent read proceeds.

Trade-off:

- Waiting for freshness may increase latency.

## 29.2 Bounded staleness

Bounded staleness allows reads to use a slightly older data view within the configured consistency model.

This is the default consistency level in Milvus.

It balances freshness and performance.

## 29.3 Session consistency

Session consistency provides read-your-own-writes behaviour within the same client session.

Example:

```text
Client inserts document A
          |
          v
Same client searches
          |
          v
Client expects to see A
```

This is useful when an application expects its own recent changes to be visible.

## 29.4 Eventually consistent

Eventually consistent reads may use an older available view.

Replicas are expected to converge when updates stop and processing completes.

This may provide lower-latency reads where immediate visibility is not required.

### Comparison

| Level | Main guarantee | Typical trade-off |
|---|---|---|
| Strong | Latest required visibility | Potentially higher latency |
| Bounded | Limited staleness | Balanced freshness and performance |
| Session | Read-your-own-writes | Session-oriented guarantee |
| Eventually | Eventual convergence | Potentially fresher data not immediately visible |

### What is GuaranteeTs?

Milvus uses a concept called **Guarantee Timestamp**.

A GuaranteeTs tells the query system which point in the write timeline must be visible before a read is allowed to proceed.

Different consistency levels map to different timestamp requirements.

You do not need to memorise the internal implementation yet.

Remember:

**Consistency is not merely whether data exists. It is about when a read is allowed to observe that data.**

---

# 30. Durability vs Consistency

These concepts are related but different.

## Durability

Durability means committed data should survive failures according to the system's durability guarantees.

WAL and persistent storage contribute to this.

## Consistency

Consistency concerns the visibility and ordering guarantees provided to reads.

### Example

A record may be durably recorded but not yet visible to a particular read under its selected consistency level.

Therefore:

```text
Durable != Immediately visible to every read
```

This distinction is extremely important in distributed databases.

---

# 31. What Is Replication?

Replication means maintaining multiple copies of data or serving resources.

Why?

Imagine a search system with only one query-serving copy.

If that node becomes unavailable, search capacity may be reduced or unavailable.

Multiple replicas can improve availability and query-serving capacity.

### Example

```text
Collection Data
       |
       +----------------+
       |                |
       v                v
   Replica 1        Replica 2
       |                |
       v                v
   Query Node       Query Node
```

### Important distinction

Replication is not the same as backup.

A replica helps serve workloads and availability.

A backup helps recover from data loss or corruption.

A replicated deletion may also propagate to other replicas.

Never assume that replication alone provides complete disaster recovery.

---

# 🧪 PART 8 — PRACTICAL ENGINEERING WITH PYTHON

# 32. Set Up Your First Milvus Environment

We will begin with Milvus Lite.

This avoids configuring a distributed deployment before you understand the basics.

## 32.1 Requirements

Use a supported Python version.

The current Milvus Lite documentation describes Python 3.10+ support for its local quickstart.

Create a project:

```bash
mkdir milvus-module-01
cd milvus-module-01
```

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it.

### Windows PowerShell

```powershell
.venv\Scripts\Activate.ps1
```

### Linux

```bash
source .venv/bin/activate
```

Install PyMilvus with the Lite extra:

```bash
pip install -U "pymilvus[milvus-lite]"
```

Verify:

```bash
python -c "import pymilvus; print(pymilvus.__version__)"
```

### What is PyMilvus?

PyMilvus is the official Python SDK used to communicate with Milvus.

SDK means **Software Development Kit**.

It provides Python interfaces for operations such as:

- Creating collections.
- Inserting entities.
- Creating indexes.
- Searching vectors.
- Querying records.
- Deleting records.

---

# 33. Create Your First Milvus Client

Create:

```text
main.py
```

Code:

```python
from pymilvus import MilvusClient

client = MilvusClient("milvus_demo.db")

print("Milvus client initialized successfully!")
```

Run:

```bash
python main.py
```

### What happened?

```python
from pymilvus import MilvusClient
```

Imports the Python client class.

```python
client = MilvusClient("milvus_demo.db")
```

Creates a local Milvus Lite client using the supplied local path.

The `.db` suffix is simply part of the chosen path. In Milvus Lite 3.x, the local storage layout is directory-based.

### What is a client?

A client is the application-side object through which you communicate with a service.

Think of it as your application's remote control.

You call methods on the client, and the client performs the appropriate database operations.

---

# 34. Create Your First Collection

Let's create a collection for programming documents.

```python
from pymilvus import MilvusClient

client = MilvusClient("milvus_demo.db")

client.create_collection(
    collection_name="programming_docs",
    dimension=4
)

print("Collection created!")
```

### What does this do?

```python
collection_name="programming_docs"
```

Specifies the collection name.

```python
dimension=4
```

Creates a convenience collection with a four-dimensional vector field.

The simplified API creates default `id` and `vector` fields and uses its default metric configuration.

We are using dimension 4 only to understand the API.

Real embedding models generally produce much larger vectors.

### Check the collection

```python
print(client.has_collection("programming_docs"))
```

Expected:

```text
True
```

---

# 35. Insert Your First Vectors

Let's add some sample programming documents.

```python
from pymilvus import MilvusClient

client = MilvusClient("milvus_demo.db")

data = [
    {
        "id": 1,
        "vector": [0.10, 0.20, 0.30, 0.40],
        "text": "Python is a programming language."
    },
    {
        "id": 2,
        "vector": [0.11, 0.21, 0.31, 0.41],
        "text": "Python is used for machine learning."
    },
    {
        "id": 3,
        "vector": [0.90, 0.80, 0.70, 0.60],
        "text": "Java is used for enterprise applications."
    }
]

result = client.insert(
    collection_name="programming_docs",
    data=data
)

print(result)
```

### Important correction before you copy the example

The simplified collection helper creates the primary and vector fields. It does not automatically create an arbitrary `text` field.

Therefore, the example above is intended to teach the record shape, but it needs a custom schema before it can run as written.

Let's build the correct version now. 👇

## 35.1 Create a collection with a custom schema

```python
from pymilvus import MilvusClient, DataType

client = MilvusClient("milvus_demo.db")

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
    field_name="text",
    datatype=DataType.VARCHAR,
    max_length=500
)

schema.add_field(
    field_name="category",
    datatype=DataType.VARCHAR,
    max_length=100
)

schema.add_field(
    field_name="vector",
    datatype=DataType.FLOAT_VECTOR,
    dim=4
)

index_params = client.prepare_index_params()

index_params.add_index(
    field_name="vector",
    index_type="AUTOINDEX",
    metric_type="COSINE"
)

client.create_collection(
    collection_name="programming_docs",
    schema=schema,
    index_params=index_params
)

print("Custom collection created successfully!")
```

### Let's understand every part

```python
schema = MilvusClient.create_schema(...)
```

Creates a schema object.

```python
auto_id=False
```

Means the application supplies primary-key values.

```python
enable_dynamic_field=False
```

Disables the automatic dynamic metadata field.

```python
schema.add_field(...)
```

Adds fields to the schema.

```python
is_primary=True
```

Marks `id` as the primary field.

```python
datatype=DataType.FLOAT_VECTOR
```

Defines a vector field.

```python
dim=4
```

Sets its vector dimension.

```python
client.prepare_index_params()
```

Creates an index-configuration object.

```python
index_type="AUTOINDEX"
```

Asks Milvus to select an appropriate supported index configuration.

Exact index availability depends on the Milvus version and vector type.

```python
metric_type="COSINE"
```

Configures cosine similarity.

Finally:

```python
client.create_collection(...)
```

Creates the collection with the schema and index configuration.

---

# 36. Insert Data Correctly

Now use the custom schema.

```python
data = [
    {
        "id": 1,
        "text": "Python is a programming language.",
        "category": "Programming",
        "vector": [0.10, 0.20, 0.30, 0.40]
    },
    {
        "id": 2,
        "text": "Python is useful for machine learning.",
        "category": "AI",
        "vector": [0.11, 0.21, 0.31, 0.41]
    },
    {
        "id": 3,
        "text": "Java is used for enterprise applications.",
        "category": "Programming",
        "vector": [0.90, 0.80, 0.70, 0.60]
    }
]

result = client.insert(
    collection_name="programming_docs",
    data=data
)

print(result)
```

### What does insert mean?

Insert adds new entities to the collection.

Each entity must satisfy the schema.

### Why are these vectors small?

They are deliberately four-dimensional dummy vectors.

They are not real semantic embeddings.

Do not expect them to represent genuine language meaning.

We are learning database operations, not evaluating an embedding model.

---

# 37. Search Your Collection

Now the interesting part.

Let's search using:

```python
query_vector = [0.10, 0.20, 0.30, 0.40]
```

Code:

```python
results = client.search(
    collection_name="programming_docs",
    data=[query_vector],
    limit=2,
    output_fields=["text", "category"]
)

for result in results[0]:
    print(result)
```

### Understand the parameters

`collection_name`:

Which collection should be searched?

`data`:

The query vector.

`limit`:

How many results should be returned?

`output_fields`:

Which additional fields should accompany the results?

### Why `results[0]`?

The search API returns results grouped by input query.

We supplied one query vector.

Therefore, `results[0]` contains the hits for that query.

### What is a hit?

A hit is an individual search result.

It may contain:

- Primary key.
- Distance or similarity score.
- Requested output fields.

### What should you observe?

The first document has exactly the same vector as the query.

Under cosine similarity, its similarity should be very high.

The second document is deliberately similar.

The third is much farther away in this illustrative example.

---

# 38. Query vs Search

These two operations are easy to confuse.

## Search

Search retrieves entities based on vector similarity.

Example:

> Find documents semantically similar to this vector.

```python
client.search(...)
```

## Query

Query retrieves entities using an expression or filter.

Example:

> Find every document belonging to the AI category.

```python
results = client.query(
    collection_name="programming_docs",
    filter='category == "AI"',
    output_fields=["id", "text", "category"]
)

print(results)
```

### Comparison

| Search | Query |
|---|---|
| Similarity-based retrieval | Expression-based retrieval |
| Uses query vectors | Uses filter expressions |
| Returns nearest neighbours | Returns matching entities |

A system can combine vector search with metadata filtering.

For example:

> Find the nearest documents, but only from the AI category.

---

# 39. Delete an Entity

Suppose you want to remove the entity whose ID is 3.

```python
result = client.delete(
    collection_name="programming_docs",
    ids=[3]
)

print(result)
```

### What happens?

Milvus processes a delete operation for the matching primary key.

Do not assume all physical storage is immediately rewritten.

Logical deletion and physical cleanup are different stages.

---

# 40. Upsert

Upsert is a combination of insert and update semantics.

Conceptually:

```text
Does the entity already exist?
          |
       +--+--+
       |     |
      Yes    No
       |     |
       v     v
     Update Insert
```

Example:

```python
client.upsert(
    collection_name="programming_docs",
    data=[
        {
            "id": 1,
            "text": "Python is used in AI development.",
            "category": "AI",
            "vector": [0.12, 0.22, 0.32, 0.42]
        }
    ]
)
```

Upsert is useful when your application needs to synchronise changed entities.

---

# 41. Inspect Your Collection

Useful operations include:

```python
print(client.has_collection("programming_docs"))
```

Describe:

```python
print(client.describe_collection("programming_docs"))
```

List collections:

```python
print(client.list_collections())
```

Drop collection:

```python
client.drop_collection("programming_docs")
```

Be careful with `drop_collection()`.

It removes the collection, not just one entity.

---

# 🧠 PART 9 — UNDERSTANDING INDEXES

# 42. Why Does Milvus Need Vector Indexes?

Imagine you have:

```text
10 vectors
```

Searching every vector is easy.

Now imagine:

```text
100 million vectors
```

Exhaustively comparing every query against every vector can become expensive.

An index helps identify promising candidates faster.

An index is an additional structure built to improve retrieval performance.

It usually costs something:

- More storage.
- Index-building time.
- Memory.
- Some potential loss of exact recall when using approximate search.

## 42.1 FLAT index

FLAT performs exhaustive search over the vectors in the relevant indexed data.

It is useful as an exact-search baseline.

Advantages:

- Straightforward behaviour.
- Exact comparison within the searched dataset.
- Useful for measuring ANN recall.

Disadvantages:

- Expensive for large collections.
- Search work increases with the number of vectors.

## 42.2 IVF

IVF stands for **Inverted File Index**.

It divides vectors into clusters.

Imagine a library divided into subject sections:

```text
Programming
Mathematics
Physics
History
Biology
```

If you search for a physics book, you first look in the Physics section.

IVF uses a similar idea with numerical clustering.

### How does it work?

1. Train or construct cluster centres.
2. Assign vectors to clusters.
3. During search, identify promising clusters.
4. Search within selected clusters.

Important parameters:

- `nlist`: number of clusters.
- `nprobe`: number of clusters examined during search.

Increasing `nprobe` may improve recall but can increase latency.

## 42.3 HNSW

HNSW stands for:

**Hierarchical Navigable Small World.**

It is a graph-based approximate nearest-neighbour index.

Imagine a city road network.

Some roads connect nearby streets.

Other roads provide long-distance connections.

A traveller can move through the network without visiting every street.

HNSW builds layered graph connections that help search navigate towards nearby vectors.

Important parameters:

- `M`
- `efConstruction`
- `ef`

### M

Controls graph connectivity.

Larger values can increase memory and index-building cost while potentially improving search quality.

### efConstruction

Controls the search effort during graph construction.

It influences graph quality and build cost.

### ef

Controls search effort during querying.

Increasing it often improves recall at the cost of latency.

## 42.4 DiskANN

DiskANN is designed for large-scale approximate nearest-neighbour workloads where disk or SSD-backed retrieval is important.

It can help when the dataset is too large to keep entirely in RAM.

It introduces storage-access trade-offs.

## 42.5 Quantization

Quantization reduces the precision or size of vector representations.

Imagine storing:

```text
0.12345678
```

instead of using a much smaller representation.

The benefit may include reduced memory and storage usage.

The trade-off is potential numerical approximation error.

Examples of quantization approaches include:

- Scalar quantization.
- Product quantization.
- Other compressed vector representations.

### Index comparison

| Index | Basic idea | Typical consideration |
|---|---|---|
| FLAT | Exhaustive search | Exact baseline, expensive at scale |
| IVF | Cluster-based search | Tune cluster selection |
| HNSW | Graph navigation | Memory and recall trade-off |
| DiskANN | Disk-oriented ANN | SSD and access-pattern trade-off |
| PQ | Vector compression | Compression versus precision |

Exact index support and configuration are version- and vector-type-dependent.

---

# 🛠️ PART 10 — ENGINEERING CONCEPTS YOU MUST UNDERSTAND

# 43. What Is a Partition?

A partition is a logical subdivision of a collection.

For example:

```text
Collection: documents
       |
       +-- Partition: 2024
       |
       +-- Partition: 2025
       |
       +-- Partition: 2026
```

Partitions can help organise and narrow data access.

They are not the same as shards.

## 43.1 Partition vs shard

| Partition | Shard |
|---|---|
| Logical data subdivision | Write-stream distribution unit |
| Helps organise and restrict data | Helps distribute write processing |
| Used in data organisation and search scope | Used in ingestion routing and processing |

Do not treat these terms as synonyms.

# 44. What Is a Replica?

A replica is an additional serving copy or resource allocation for data.

Replicas can help increase search capacity and availability.

For example:

```text
                 COLLECTION
                     |
            +--------+--------+
            |                 |
            v                 v
        REPLICA A          REPLICA B
            |                 |
            v                 v
        QUERY NODE        QUERY NODE
```

Replicas are not backups.

# 45. What Is Loading?

Loading makes collection data available for query serving.

The system prepares the required data and indexes for searching.

### Why load?

Historical data may be persisted in object storage.

Query workers need access to the required data and index structures.

### What is release?

Release frees query-serving resources associated with a collection or partition.

It does not mean the durable collection data has been deleted.

### Important distinction

```text
Release != Drop Collection
```

One frees serving resources.

The other removes the collection.

# 46. What Is mmap?

mmap stands for **Memory Mapping**.

It is an operating-system facility that maps a file into a process's virtual address space.

Instead of treating file access only as explicit read operations, a program can access mapped regions through memory addresses.

In database workloads, mmap can help manage memory use for certain data and index structures.

But remember:

**Memory mapping does not make disk access as fast as RAM.**

Cold pages may still require storage access.

---

# 🔍 PART 11 — FILTERING AND SEARCH DESIGN

# 47. What Is Metadata Filtering?

Suppose your collection contains:

| ID | Title | Category | Price |
|---|---|---|---|
| 1 | Python Book | Programming | 500 |
| 2 | Java Book | Programming | 600 |
| 3 | AI Course | AI | 1000 |

You want:

> Find documents similar to my query, but only from the AI category.

The application can combine vector similarity with a scalar filter.

Conceptually:

```text
Query Vector
     |
     v
Vector Search
     |
     v
Category Filter
     |
     v
Relevant Results
```

Example expression:

```python
filter='category == "AI"'
```

### Why is filtering useful?

It prevents the system from returning semantically similar but irrelevant records.

Examples:

- Only products below ₹10,000.
- Only documents published after a date.
- Only records belonging to a particular tenant.
- Only articles in a selected category.

### Security warning

A filter supplied by a client is not automatically an authorization system.

Your backend must enforce tenant boundaries and permissions.

Never rely solely on a user-controlled filter to protect private records.

---

# 48. What Is Hybrid Search?

Hybrid search combines multiple retrieval signals.

For example:

- Dense semantic search.
- Sparse lexical search.

Dense search may find documents related by meaning.

Sparse search may find documents matching important terms.

Combining both can improve retrieval quality.

Example:

```text
Query:
"Python memory management"
```

Dense search may find:

- Python object lifecycle.
- Garbage collection.
- Memory allocation.

Sparse search may find exact mentions of:

- `malloc`
- `reference counting`
- `gc`
- `memory management`

A hybrid system can combine these candidate lists.

Milvus supports multi-vector hybrid retrieval and ranking approaches such as reciprocal-rank fusion and weighted ranking, subject to the version and API configuration.

We will implement it in a later module.

---

# 🧰 PART 12 — PRODUCTION THINKING

# 49. What Is Observability?

Observability is the ability to understand a system's internal state using the information it exposes.

Three common pillars are:

1. Metrics
2. Logs
3. Traces

### Metrics

Numerical measurements over time.

Examples:

- Search latency.
- Insert throughput.
- CPU usage.
- Memory usage.
- Error rate.
- Index-building duration.

### Logs

Recorded events.

Example:

```text
Collection loaded successfully.
Search request failed.
Index build completed.
```

### Traces

Traces follow a request across multiple services or components.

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

They help locate where time is being spent.

# 50. What Is a Bottleneck?

A bottleneck is the component limiting overall system performance.

Example:

```text
API:             10 ms
Embedding:      100 ms
Milvus Search:  900 ms
Response:        20 ms
```

The search stage dominates the total time.

Optimising the API from 10 ms to 5 ms will have little effect on the overall experience.

You should investigate the actual bottleneck.

### Common Milvus bottlenecks

- Insufficient query-node capacity.
- Too many concurrent searches.
- Poor index configuration.
- High-dimensional vectors.
- Excessive filtering.
- Slow object-storage access.
- Large index-building backlog.
- Insufficient memory.
- Poorly designed embedding pipeline.

# 51. What Is Disaster Recovery?

Disaster recovery is the process of restoring a service after a serious failure.

Examples:

- Storage failure.
- Accidental deletion.
- Infrastructure outage.
- Corrupted data.
- Deployment failure.

Two important terms:

### RPO — Recovery Point Objective

The maximum acceptable amount of data loss measured in time.

Example:

```text
RPO = 5 minutes
```

The organisation aims to recover with no more than five minutes of data loss.

### RTO — Recovery Time Objective

The maximum acceptable time to restore service.

Example:

```text
RTO = 30 minutes
```

The service should be restored within thirty minutes.

### Backup warning

Do not assume that copying a running Milvus container is a complete backup.

A recovery strategy must account for the actual deployment's metadata, object storage, WAL, and supported backup procedures.

Always test restoration.

A backup that has never been restored is an unverified assumption. 😅

---

# 🧪 PART 13 — PRACTICAL LABORATORY

# 52. Lab 01 — Build a Mini Semantic Retrieval Database

We are going to create a small document-retrieval application.

The purpose is to practise:

- Client setup.
- Collection design.
- Schema creation.
- Vector insertion.
- Similarity search.
- Metadata filtering.
- Query operations.

## Lab objective

Build a database containing programming-related documents.

### Project structure

```text
milvus-module-01/
│
├── .venv/
│
├── main.py
│
├── requirements.txt
│
└── milvus_demo.db/
```

### requirements.txt

```text
pymilvus[milvus-lite]
```

Install:

```bash
pip install -r requirements.txt
```

### main.py

```python
from pymilvus import MilvusClient, DataType


DB_PATH = "milvus_demo.db"
COLLECTION = "learning_resources"


def create_client():
    return MilvusClient(DB_PATH)


def create_collection(client):
    if client.has_collection(COLLECTION):
        client.drop_collection(COLLECTION)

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
        max_length=200
    )

    schema.add_field(
        field_name="category",
        datatype=DataType.VARCHAR,
        max_length=100
    )

    schema.add_field(
        field_name="content",
        datatype=DataType.VARCHAR,
        max_length=1000
    )

    schema.add_field(
        field_name="vector",
        datatype=DataType.FLOAT_VECTOR,
        dim=4
    )

    index_params = client.prepare_index_params()

    index_params.add_index(
        field_name="vector",
        index_type="AUTOINDEX",
        metric_type="COSINE"
    )

    client.create_collection(
        collection_name=COLLECTION,
        schema=schema,
        index_params=index_params
    )

    print("Collection created!")


def insert_documents(client):
    documents = [
        {
            "id": 1,
            "title": "Python Basics",
            "category": "Programming",
            "content": "Python is a beginner-friendly programming language.",
            "vector": [0.10, 0.20, 0.30, 0.40]
        },
        {
            "id": 2,
            "title": "Machine Learning",
            "category": "AI",
            "content": "Machine learning uses data to learn patterns.",
            "vector": [0.12, 0.22, 0.32, 0.42]
        },
        {
            "id": 3,
            "title": "Java Development",
            "category": "Programming",
            "content": "Java is widely used in enterprise software.",
            "vector": [0.90, 0.80, 0.70, 0.60]
        }
    ]

    result = client.insert(
        collection_name=COLLECTION,
        data=documents
    )

    print("Inserted:", result)


def search_documents(client):
    query_vector = [0.11, 0.21, 0.31, 0.41]

    results = client.search(
        collection_name=COLLECTION,
        data=[query_vector],
        limit=3,
        output_fields=["title", "category", "content"]
    )

    print("\nSearch Results")

    for hit in results[0]:
        print("--------------------------")
        print("ID:", hit["id"])
        print("Score:", hit["distance"])
        print("Entity:", hit["entity"])


def filter_documents(client):
    results = client.query(
        collection_name=COLLECTION,
        filter='category == "Programming"',
        output_fields=["title", "category"]
    )

    print("\nProgramming Documents")

    for item in results:
        print(item)


def main():
    client = create_client()

    create_collection(client)
    insert_documents(client)
    search_documents(client)
    filter_documents(client)


if __name__ == "__main__":
    main()
```

### Run

```bash
python main.py
```

### Important lab notes

1. The vectors are artificial examples.
2. They are not generated by an embedding model.
3. The example is designed to teach Milvus operations.
4. For a real semantic search application, generate vectors from an appropriate embedding model.
5. Dropping the collection at the start makes the lab repeatable, but it also destroys the previous contents of that collection.

---

# 🐛 PART 14 — DEBUGGING AND TROUBLESHOOTING

# 53. Common Problems

## Problem 1 — Dimension mismatch

Error concept:

```text
Vector dimension does not match schema dimension.
```

Cause:

Your collection expects 768 dimensions.

Your application supplies 384.

Solution:

Check the embedding model and collection schema.

```python
print(len(vector))
```

Ensure the result matches the declared dimension.

## Problem 2 — Missing primary key

Cause:

You created a collection with manual primary-key assignment but did not supply the primary field during insertion.

Solution:

Supply the primary key or use an appropriate AutoID schema.

## Problem 3 — Duplicate IDs

Cause:

Your application tries to insert an identifier that already exists.

Solution:

Understand whether your workflow requires:

- Insert
- Upsert
- Delete followed by insert

Do not assume insert automatically has update semantics.

## Problem 4 — Collection not found

Cause:

- Wrong collection name.
- Collection was dropped.
- Different local database path.
- Connection to a different server.

Solution:

```python
print(client.list_collections())
```

Verify the path and collection name.

## Problem 5 — Search returns unexpected results

Possible causes:

- Wrong embedding model.
- Incorrect vector dimension.
- Poorly chosen similarity metric.
- Dummy vectors.
- Inconsistent preprocessing.
- Low-quality embeddings.
- Incorrect metadata filters.
- Insufficient ANN search effort.

Solution:

Start with exact search or a known small test dataset.

Validate the embedding pipeline before tuning advanced indexes.

## Problem 6 — Search does not show a recent insert

Possible causes:

- The chosen consistency level.
- Data visibility timing.
- Incorrect collection or database connection.
- Insert failure.
- Search filter excluding the new record.

Solution:

Inspect the insert response, collection, filter, and consistency settings.

## Problem 7 — Collection loading issues

Possible causes:

- Insufficient memory.
- Index problems.
- Storage connectivity.
- Resource constraints.
- Incorrect deployment configuration.

Solution:

Inspect server logs, collection state, index state, and available resources.

---

# 🧠 PART 15 — INDUSTRY ENGINEERING SCENARIOS

# 54. Scenario 01 — AI Documentation Assistant

### Requirement

A company has 100,000 internal technical documents.

Employees ask natural-language questions.

### Proposed architecture

```text
PDF / DOCX / Markdown
          |
          v
     Text Extraction
          |
          v
       Chunking
          |
          v
    Embedding Model
          |
          v
          Milvus
          |
          v
     Query Embedding
          |
          v
      Vector Search
          |
          v
    Relevant Chunks
          |
          v
          LLM
          |
          v
       Answer
```

### Engineering challenges

- Document parsing.
- Chunk-size selection.
- Duplicate documents.
- Embedding model versioning.
- Access permissions.
- Metadata filtering.
- Index tuning.
- Evaluation of retrieval quality.

### Important lesson

Milvus solves retrieval infrastructure.

It does not automatically solve document extraction, chunking, access control, or answer generation.

Those responsibilities belong to the broader application architecture.

# 55. Scenario 02 — E-commerce Product Recommendation

### Requirement

A user views a laptop.

The system recommends similar laptops.

### Stored information

```text
product_id
name
brand
price
category
image_embedding
description_embedding
```

### Retrieval process

1. Generate or retrieve the viewed product's embedding.
2. Search similar product vectors.
3. Filter unavailable products.
4. Apply price and category constraints.
5. Rank results.
6. Return recommendations.

### Engineering challenges

- Stale product data.
- Price changes.
- Deleted products.
- Duplicate listings.
- Recommendation diversity.
- Search latency.

# 56. Scenario 03 — Multimodal Search

### Requirement

A user uploads an image and asks:

> Find similar shoes.

The system needs image representations.

### Architecture

```text
Uploaded Image
      |
      v
Image Embedding Model
      |
      v
Image Vector
      |
      v
Milvus
      |
      v
Similar Product Images
```

Milvus can store and search suitable vector representations.

The image embedding model is responsible for producing those representations.

---

# 🎓 PART 16 — ENGINEERING CHALLENGES

Try these without immediately looking at the explanations.

## Beginner challenges

1. Explain why a vector is an ordered list of numbers.
2. What is the dimension of `[1, 2, 3, 4, 5]`?
3. What is an embedding?
4. Why does an embedding model need to be consistent between insertion and search?
5. What is a dense vector?
6. What is a sparse vector?
7. What is a collection?
8. What is an entity?
9. What is a schema?
10. Why does Milvus need a primary key?

## Intermediate challenges

11. Explain the difference between cosine similarity and L2 distance.
12. Why can exhaustive vector search become expensive?
13. What is ANN?
14. What is recall?
15. Explain the role of the Proxy.
16. Explain the role of the Coordinator.
17. Why does Milvus use Streaming Nodes?
18. What is the difference between Query Nodes and Data Nodes?
19. Why is a WAL necessary?
20. What is the difference between metadata storage and object storage?

## Advanced thinking challenges

21. Why does Milvus separate ingestion from historical indexing?
22. Why are growing and sealed segments useful?
23. What problem does compaction solve?
24. Why is an index not free?
25. Why might an HNSW index consume more memory?
26. Why can bounded staleness be useful?
27. Why is a replica not a backup?
28. Why does storage-compute separation help scalability?
29. What happens if a query node becomes unavailable?
30. How would you investigate unexpectedly high search latency?

## Practical coding challenges

31. Create a collection with a custom schema.
32. Add a VARCHAR metadata field.
33. Add a FLOAT_VECTOR field of dimension 128.
34. Insert five entities.
35. Search using a query vector.
36. Return the title and category fields.
37. Query all entities belonging to a selected category.
38. Delete one entity using its primary key.
39. Implement an upsert operation.
40. Compare results using different supported similarity metrics.

---

# 🎤 PART 17 — INTERVIEW QUESTIONS WITH ANSWERS

## Q1. What is Milvus?

Milvus is an open-source vector database designed to store, index, and retrieve high-dimensional vector representations.

## Q2. What is an embedding?

An embedding is a numerical representation of data generated by a machine-learning model.

## Q3. Does Milvus generate embeddings?

Milvus primarily stores, indexes, and retrieves embeddings. Applications generally use a separate embedding model to generate them.

## Q4. What is vector dimension?

It is the number of numerical components in a vector.

## Q5. What is ANN?

Approximate Nearest Neighbour search uses an index or search structure to find likely nearest vectors without exhaustively comparing every stored vector.

## Q6. What is a collection?

A collection is a logical container for entities that share a schema.

## Q7. What is a primary key?

A primary key uniquely identifies an entity within a collection.

## Q8. What is a segment?

A segment is a unit of data organisation and processing inside Milvus.

## Q9. What is a growing segment?

A segment receiving and managing recently ingested data.

## Q10. What is a sealed segment?

A segment finalised for historical data processing and serving.

## Q11. What is WAL?

A Write-Ahead Log records operations before they are considered committed under the system's durability rules, supporting recovery.

## Q12. What is a Proxy?

The Proxy is the access-layer component responsible for receiving, validating, routing, and aggregating requests.

## Q13. What is the Coordinator?

It manages cluster-level coordination, scheduling, metadata-related operations, and other control responsibilities.

## Q14. What is the role of Query Nodes?

They serve historical data queries and vector search over loaded data.

## Q15. What is the role of Data Nodes?

They perform background processing such as index building and compaction.

## Q16. What is the difference between FLAT and ANN indexes?

FLAT performs exhaustive search, while ANN approaches use structures that identify promising candidates more efficiently.

## Q17. What is HNSW?

HNSW is a graph-based approximate nearest-neighbour indexing algorithm.

## Q18. What is IVF?

IVF is a cluster-based indexing approach that searches selected clusters instead of the entire dataset.

## Q19. What is cosine similarity?

A measure of directional similarity between two vectors.

## Q20. What is L2 distance?

The Euclidean straight-line distance between vectors.

## Q21. What is consistency?

Consistency defines the guarantees governing which writes are visible to reads.

## Q22. What is compaction?

Compaction reorganises data, often by merging or rewriting segments and processing logical deletions.

## Q23. What is object storage?

A storage system that stores data as objects, commonly used for durable segment and index storage.

## Q24. What is storage-compute separation?

An architecture that separates persistent storage responsibilities from compute workers so they can scale more independently.

## Q25. What is hybrid search?

A retrieval strategy combining multiple search signals, such as dense semantic and sparse lexical retrieval.

## Q26. What is Milvus Lite?

A lightweight Milvus option for local development and experimentation.

## Q27. What is replication?

Maintaining multiple serving copies or replicas to improve capacity and availability.

## Q28. Why is a replica not a backup?

Because replication can also replicate unwanted changes, including deletions or corruption. Backup provides a separate recovery mechanism.

## Q29. What is mmap?

Memory mapping is an operating-system mechanism that maps file contents into a process's virtual address space.

## Q30. What are RPO and RTO?

RPO describes the acceptable data-loss window; RTO describes the acceptable service-restoration time.

---

# 📖 PART 18 — GLOSSARY

| Term | Meaning |
|---|---|
| Vector | Ordered numerical representation |
| Dimension | Number of values in a vector |
| Embedding | Model-generated numerical representation |
| Embedding model | Model that generates embeddings |
| Embedding space | Mathematical space containing embeddings |
| Dense vector | Vector with many populated dimensions |
| Sparse vector | Vector with relatively few non-zero dimensions |
| Binary vector | Vector represented using bits |
| Similarity | Measure of how related two vectors are |
| Distance | Measure of separation between vectors |
| Cosine | Direction-based similarity metric |
| L2 | Euclidean distance |
| IP | Inner product |
| ANN | Approximate Nearest Neighbour |
| kNN | k-Nearest Neighbours |
| Recall | Fraction of relevant results retrieved |
| Latency | Time taken to complete an operation |
| Throughput | Operations completed per unit of time |
| Collection | Logical container for entities |
| Entity | Stored record |
| Field | Individual property of an entity |
| Schema | Definition of collection structure |
| Primary key | Unique entity identifier |
| AutoID | Automatically generated identifier |
| Scalar field | Field storing ordinary values |
| Vector field | Field storing vector representations |
| Proxy | Access-layer request handler |
| Coordinator | Cluster coordination component |
| Streaming Node | Stream-processing worker |
| Query Node | Historical search worker |
| Data Node | Background processing worker |
| WAL | Write-Ahead Log |
| TSO | Timestamp Oracle |
| Segment | Unit of data organisation |
| Growing segment | Segment receiving recent writes |
| Sealed segment | Finalised historical segment |
| Flush | Finalisation of growing data |
| Compaction | Reorganisation of stored segments |
| Index | Structure that accelerates retrieval |
| IVF | Inverted File Index |
| HNSW | Hierarchical Navigable Small World |
| PQ | Product Quantization |
| Shard | Logical write-distribution unit |
| Partition | Logical subdivision of a collection |
| Replica | Additional serving copy |
| Object storage | Object-based durable storage |
| Metadata | Information describing data and system state |
| Consistency | Read/write visibility guarantees |
| GuaranteeTs | Timestamp-based visibility requirement |
| Hybrid search | Combination of retrieval methods |
| RAG | Retrieval-Augmented Generation |
| Observability | Ability to understand system behaviour |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| mmap | Memory mapping |

---

# 🏁 PART 19 — MODULE COMPLETION CHECKLIST

Before moving forward, make sure you can do these things without simply memorising the definitions.

## Conceptual understanding

- [ ] Explain why vector databases exist.
- [ ] Explain structured and unstructured data.
- [ ] Explain vectors and dimensions.
- [ ] Explain embeddings and embedding models.
- [ ] Explain dense, sparse, and binary vectors.
- [ ] Calculate basic vector similarity and distance.
- [ ] Explain ANN and recall.

## Milvus understanding

- [ ] Explain what Milvus does.
- [ ] Explain Lite, Standalone, and Distributed deployments.
- [ ] Explain collection, entity, field, and schema.
- [ ] Explain primary keys and AutoID.
- [ ] Explain scalar and vector fields.
- [ ] Explain Proxy and Coordinator.
- [ ] Explain Streaming, Query, and Data Nodes.
- [ ] Explain metadata, object storage, and WAL.
- [ ] Explain growing and sealed segments.
- [ ] Explain flush, indexing, and compaction.
- [ ] Explain consistency and durability.
- [ ] Explain storage-compute separation.

## Practical skills

- [ ] Install PyMilvus.
- [ ] Create a Milvus Lite client.
- [ ] Create a collection.
- [ ] Define a custom schema.
- [ ] Insert entities.
- [ ] Perform vector search.
- [ ] Perform scalar filtering.
- [ ] Query entities.
- [ ] Delete entities.
- [ ] Perform an upsert.

## Engineering mindset

- [ ] Understand why vector dimensions must match.
- [ ] Understand why embedding models must be compatible.
- [ ] Understand why indexes consume resources.
- [ ] Understand recall-versus-latency trade-offs.
- [ ] Understand why replicas are not backups.
- [ ] Understand why security must be enforced by the backend.
- [ ] Understand why production systems require monitoring and recovery planning.

---

# 🦚 FINAL MESSAGE — THINK LIKE AN ENGINEER

There is a difference between knowing a technology's name and understanding how it works.

You may remember that Milvus has:

- Proxies
- Coordinators
- Streaming Nodes
- Query Nodes
- Data Nodes
- WAL
- Segments
- Indexes

But real understanding begins when you can answer:

**Why does each component exist?**

Why separate streaming from historical search?

Why persist operations in a WAL?

Why create indexes?

Why use object storage?

Why does a read sometimes wait for data visibility?

Why does adding more memory not automatically solve every performance problem?

These questions are the foundation of database engineering.

And remember one thing:

> Don't become a person who only memorises the architecture diagram. Become the engineer who can explain what problem every box in that diagram solves. 🧠

**Module 01 is complete when you can trace a record from insertion to retrieval and explain every major component involved.**

Next in the Milvus learning sequence: **Module 02 — Applied & Advanced Engineering.**

But first, make sure the foundations are solid. A tall building needs a strong foundation, my friend. 🦚
