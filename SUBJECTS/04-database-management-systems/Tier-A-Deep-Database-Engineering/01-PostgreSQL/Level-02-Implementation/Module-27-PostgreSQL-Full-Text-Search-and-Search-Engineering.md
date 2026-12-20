# 🔍 Module 27 — PostgreSQL Full-Text Search and Search Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `27-postgresql-full-text-search-and-search-engineering.md`

---

# 🎯 1. Mission Brief — Build a Real Search Engine

Imagine DHritii has become a complete learning platform. 🚀

It contains:

- 50,000 courses.
- 500,000 lessons.
- 2 million learning notes.
- 100,000 technical articles.
- Programming tutorials.
- Database documentation.
- AI-generated learning content.

Now a student searches:

```text
database performance optimization
```

The search engine should find documents containing relevant words and rank the most useful results higher.

For example:

| Document | Content |
|---|---|
| A | PostgreSQL Database Performance Optimization |
| B | Introduction to Computer Networks |
| C | Advanced SQL Query Tuning |
| D | Database Indexing and Query Planning |

Which results should appear first?

Probably A, D and C, because they are related to the search.

But how can a database understand that?

This is where **Full-Text Search (FTS)** enters the picture. 🧠

## 🧭 Our search-engine architecture

```text
                 USER SEARCH
                      |
                      v
          "database performance optimization"
                      |
                      v
               QUERY PROCESSING
                      |
                      v
              TEXT NORMALISATION
                      |
                      v
                QUERY TOKENS
                      |
                      v
              DOCUMENT MATCHING
                      |
                      v
                RELEVANCE RANKING
                      |
                      v
               SEARCH RESULTS
```

## 🎯 Mission objectives

By the end of this module, you should be able to:

- Understand full-text search.
- Differentiate FTS from LIKE and ILIKE.
- Understand tokenisation.
- Understand lexemes and stemming.
- Understand stop words.
- Work with `tsvector`.
- Work with `tsquery`.
- Use PostgreSQL text-search configurations.
- Use `to_tsvector()`.
- Use `to_tsquery()`.
- Use `plainto_tsquery()`.
- Use `phraseto_tsquery()`.
- Use `websearch_to_tsquery()`.
- Search documents using the `@@` operator.
- Rank results using `ts_rank()` and `ts_rank_cd()`.
- Highlight matching text using `ts_headline()`.
- Create GIN full-text indexes.
- Implement weighted document search.
- Understand multilingual search.
- Compare FTS with trigram similarity.
- Build a practical DHritii course-search engine.

---

# 🧠 2. First Understand — What Is Full-Text Search?

Imagine you have a 500-page book. 📖

Someone asks:

"Find the chapter discussing database indexing and performance."

You could open every page and manually search for the words.

That would be slow.

Instead, imagine the book has an index that records important words and where they appear.

You can use that index to locate relevant pages much faster.

Full-text search uses a similar idea.

### Technical definition

**Full-Text Search is a technique for searching textual documents using processed terms, query matching and relevance ranking.**

PostgreSQL provides built-in full-text search capabilities.

It does not require an extension for ordinary FTS operations.

### Important distinction

Full-text search is not simply searching for an exact substring.

It processes text into searchable linguistic units called **lexemes**.

It can also use stemming, stop-word removal, phrase matching and ranking.

---

# 🔍 3. LIKE vs ILIKE vs pg_trgm vs Full-Text Search

We have already studied some text-search techniques.

Let's compare them.

## 3.1 LIKE

```sql
SELECT *
FROM courses
WHERE course_name LIKE '%database%';
```

`LIKE` performs pattern matching.

It searches for a matching character pattern.

## 3.2 ILIKE

```sql
SELECT *
FROM courses
WHERE course_name ILIKE '%DATABASE%';
```

`ILIKE` performs case-insensitive pattern matching under the applicable collation behaviour.

## 3.3 pg_trgm

```sql
SELECT
    course_name,
    similarity(course_name, 'databse') AS score
FROM courses
ORDER BY score DESC;
```

Trigram similarity compares character-sequence similarity.

It can help with spelling mistakes and approximate text matching.

## 3.4 Full-Text Search

```sql
SELECT *
FROM course_search
WHERE search_document @@
      plainto_tsquery('english', 'database performance');
```

FTS processes words into lexemes and checks whether a query matches the processed document.

### Comparison table

| Feature | LIKE | ILIKE | pg_trgm | Full-Text Search |
|---|---|---|---|---|
| Pattern matching | Yes | Yes | Specialised similarity | No, not its primary purpose |
| Case-insensitive search | Depends on operator/collation | Yes | Similarity-based | Configuration-dependent normalisation |
| Typo tolerance | No general typo matching | No general typo matching | Yes, for suitable strings | Not inherently |
| Stemming | No | No | No linguistic stemming | Supported through configurations |
| Stop words | No | No | No | Supported |
| Phrase search | Pattern-based | Pattern-based | Not linguistic phrase search | Supported |
| Relevance ranking | No built-in relevance ranking | No | Similarity score | Yes |
| Specialised index | B-tree in some patterns/collations | Depends on expression/collation | GIN/GiST | GIN |

### Engineering rule

Use the search technique that matches the problem.

- Exact substring search → `LIKE` or `ILIKE`.
- Approximate spelling search → `pg_trgm`.
- Linguistic document search → Full-Text Search.

---

# 🧩 4. Understand the Full-Text Search Pipeline

Before writing SQL, understand how PostgreSQL processes documents.

Suppose the document is:

```text
The students are learning advanced database systems.
```

PostgreSQL does not simply store the entire sentence as one search token.

It processes the text.

A simplified conceptual pipeline is:

```text
RAW DOCUMENT
     |
     v
TOKENISATION
     |
     v
TOKEN NORMALISATION
     |
     v
STOP-WORD FILTERING
     |
     v
STEMMING
     |
     v
LEXEMES
     |
     v
TSVECTOR
```

Let's understand each stage.

## 4.1 Tokenisation

Tokenisation divides text into smaller units called tokens.

Example:

```text
The students are learning databases.
```

Conceptually:

```text
The | students | are | learning | databases
```

The actual parser recognises different token categories and applies configuration-specific processing.

## 4.2 Stop-word filtering

Some words occur very frequently but carry little search value in many contexts.

Examples in English:

- the
- is
- are
- of
- a
- an

These are commonly treated as stop words by the English text-search configuration.

For example:

```text
The students are learning databases.
```

May be reduced conceptually to:

```text
student | learn | databas
```

The exact result depends on the selected text-search configuration.

## 4.3 Stemming

Stemming reduces related word forms to a common search representation.

Example:

```text
learning
learned
learns
```

These may be reduced to:

```text
learn
```

Similarly:

```text
databases
database
```

May share a normalised lexeme.

### Important distinction

Stemming is not the same as intelligent semantic understanding.

PostgreSQL does not automatically understand that:

```text
car
```

and:

```text
automobile
```

have related meanings.

That requires different techniques, such as synonym dictionaries or semantic retrieval.

## 4.4 Lexemes

A **lexeme** is a normalised searchable word representation produced during text processing.

For example:

```text
learning → learn
students → student
databases → databas
```

The exact lexemes depend on the parser, dictionary and configuration.

---

# 🧠 5. The Two Main FTS Data Structures

PostgreSQL full-text search primarily uses two important data types:

1. `tsvector`
2. `tsquery`

Think of them as two sides of a search system.

```text
       DOCUMENT SIDE              QUERY SIDE
            |                          |
            v                          v
         TSVECTOR                   TSQUERY
            |                          |
            |                          |
            └──────────┬───────────────┘
                       |
                       v
                    MATCH
                       |
                       v
                 SEARCH RESULT
```

## 5.1 What is tsvector?

`tsvector` represents a processed searchable document.

It contains lexemes and can preserve positional information.

Example:

```sql
SELECT to_tsvector(
    'english',
    'The students are learning databases'
);
```

A simplified result may resemble:

```text
'databas':5 'learn':4 'student':2
```

The numbers represent positions in the original token stream.

Stop words can leave gaps in positions.

This positional information helps PostgreSQL support phrase and proximity operations.

### Important observation

A `tsvector` is not the original document.

It is a processed search representation.

## 5.2 What is tsquery?

`tsquery` represents a search query in PostgreSQL's full-text search system.

Example:

```sql
SELECT to_tsquery(
    'english',
    'database & performance'
);
```

Conceptually:

```text
database AND performance
```

A `tsquery` contains lexemes and search operators.

### Remember

- `tsvector` = searchable document representation.
- `tsquery` = processed search expression.

---

# 🛠️ 6. Your First Full-Text Search

Let's perform a simple experiment.

## Step 1 — Generate a tsvector

```sql
SELECT to_tsvector(
    'english',
    'PostgreSQL databases are powerful systems'
);
```

PostgreSQL processes the text using the English configuration.

## Step 2 — Generate a query

```sql
SELECT plainto_tsquery(
    'english',
    'powerful database systems'
);
```

## Step 3 — Match document and query

```sql
SELECT
    to_tsvector(
        'english',
        'PostgreSQL databases are powerful systems'
    )
    @@
    plainto_tsquery(
        'english',
        'powerful database systems'
    ) AS matches;
```

The `@@` operator checks whether the `tsvector` matches the `tsquery`.

Result:

```text
true
```

### Visualisation

```text
       DOCUMENT
           |
           v
       TSVECTOR
           |
           |
           |       QUERY
           |         |
           |         v
           |      TSQUERY
           |         |
           └────┬────┘
                |
                v
             MATCH?
                |
          ┌─────┴─────┐
          |           |
          v           v
         TRUE       FALSE
```

---

# 🧩 7. PostgreSQL Text-Search Configurations

PostgreSQL uses text-search configurations to control how text is processed.

A configuration determines things such as:

- Parser behaviour.
- Token-type mappings.
- Dictionaries.
- Stop-word handling.
- Stemming.
- Normalisation.

Examples of built-in configurations commonly available include:

- `english`
- `simple`
- `french`
- `german`
- `spanish`

Availability depends on the server installation and its dictionaries.

## 7.1 Inspect available configurations

```sql
SELECT
    cfgname
FROM pg_ts_config
ORDER BY cfgname;
```

## 7.2 Inspect configuration details

```sql
SELECT *
FROM pg_ts_config;
```

## 7.3 Compare English and simple configurations

```sql
SELECT
    to_tsvector(
        'english',
        'The students are learning databases'
    ) AS english_vector,

    to_tsvector(
        'simple',
        'The students are learning databases'
    ) AS simple_vector;
```

### What is the difference?

The English configuration uses English-specific dictionaries, including stop-word filtering and stemming.

The simple configuration primarily performs token normalisation without English stemming and stop-word removal.

### When should you use simple?

It may be useful for:

- Product codes.
- Technical identifiers.
- Names where stemming is undesirable.
- Text where preserving individual word forms matters.

However, the right configuration depends on the actual language and search requirements.

---

# 🔎 8. The Four Important Query Functions

PostgreSQL provides several functions for converting user input into `tsquery`.

Four especially useful functions are:

1. `to_tsquery()`
2. `plainto_tsquery()`
3. `phraseto_tsquery()`
4. `websearch_to_tsquery()`

Let's understand them individually.

## 8.1 to_tsquery()

This function accepts PostgreSQL full-text search query syntax.

Example:

```sql
SELECT to_tsquery(
    'english',
    'database & performance'
);
```

The `&` operator means AND.

Another example:

```sql
SELECT to_tsquery(
    'english',
    'database | performance'
);
```

The `|` operator means OR.

Negation:

```sql
SELECT to_tsquery(
    'english',
    'database & !beginner'
);
```

This means:

- Match database.
- Exclude beginner.

### Important

`to_tsquery()` expects properly formatted tsquery input.

It is not the most convenient function for raw search-box input from ordinary users.

## 8.2 plainto_tsquery()

This function accepts plain text.

Example:

```sql
SELECT plainto_tsquery(
    'english',
    'database performance optimization'
);
```

It converts the words into a query connected using AND semantics after text processing.

Conceptually:

```text
database & performance & optimization
```

This is useful for simple search boxes.

## 8.3 phraseto_tsquery()

This function creates a phrase-oriented query.

Example:

```sql
SELECT phraseto_tsquery(
    'english',
    'database performance'
);
```

It preserves phrase relationships using positional matching.

Unlike a simple AND query, the phrase query checks that the terms occur in the required positional relationship.

Stop words may be represented through positional distance.

## 8.4 websearch_to_tsquery()

This function accepts a search syntax designed to be familiar to ordinary users.

Example:

```sql
SELECT websearch_to_tsquery(
    'english',
    '"database performance" -beginner OR PostgreSQL'
);
```

It supports familiar search expressions such as:

- Quoted phrases.
- OR.
- Minus-prefixed exclusions.

It is generally convenient for user-entered search strings.

### Comparison table

| Function | Input style | Typical use |
|---|---|---|
| `to_tsquery()` | PostgreSQL tsquery syntax | Advanced query construction |
| `plainto_tsquery()` | Ordinary text | Basic search boxes |
| `phraseto_tsquery()` | Ordinary text | Phrase-oriented searches |
| `websearch_to_tsquery()` | Web-search-like syntax | User-facing search interfaces |

### Engineering recommendation

For a simple user-facing search box, start with `websearch_to_tsquery()` or `plainto_tsquery()`.

Use `to_tsquery()` when your application deliberately constructs advanced search expressions.

---

# 🧠 9. Search Operators

PostgreSQL provides operators for combining search terms.

## AND — `&`

Both terms must match.

```sql
SELECT to_tsquery(
    'english',
    'database & performance'
);
```

## OR — `|`

At least one term must match.

```sql
SELECT to_tsquery(
    'english',
    'database | networking'
);
```

## NOT — `!`

Exclude a term.

```sql
SELECT to_tsquery(
    'english',
    'database & !beginner'
);
```

## Phrase/proximity — `<->`

The phrase operator represents positional relationships between lexemes.

Example:

```sql
SELECT to_tsquery(
    'english',
    'database <-> performance'
);
```

The two terms must occur in the specified adjacent positional relationship after text processing.

For more flexible proximity, PostgreSQL supports distance forms such as:

```sql
SELECT to_tsquery(
    'english',
    'database <2> performance'
);
```

This allows a positional distance of two.

### Visualisation

```text
AND
database ───────┐
               ├── BOTH REQUIRED
performance ───┘

OR
database ───────┐
               ├── AT LEAST ONE
networking ────┘

NOT
database ──────┐
               ├── INCLUDE DATABASE
beginner ──────┘
                EXCLUDE BEGINNER

PHRASE
database → performance
```

---

# 📚 10. Build the DHritii Course Search Table

Now let's create a real practice project.

We want to search:

- Course titles.
- Course descriptions.
- Course categories.
- Technical keywords.

## Step 1 — Create the table

```sql
CREATE TABLE dhritii_search_courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name TEXT NOT NULL,
    category TEXT NOT NULL,
    description TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

## Step 2 — Insert sample data

```sql
INSERT INTO dhritii_search_courses (
    course_name,
    category,
    description
)
VALUES
(
    'PostgreSQL Database Engineering',
    'Database',
    'Learn relational database architecture, SQL, indexing, transactions and query optimization.'
),
(
    'Data Structures and Algorithms',
    'Programming',
    'Study arrays, linked lists, trees, graphs, searching and sorting algorithms.'
),
(
    'Operating Systems Engineering',
    'Systems',
    'Understand processes, threads, memory management, scheduling and file systems.'
),
(
    'Advanced SQL Query Optimization',
    'Database',
    'Explore query planning, execution plans, database indexing and performance tuning.'
),
(
    'Computer Networks',
    'Networking',
    'Study network protocols, routing, communication and distributed systems.'
);
```

## Step 3 — Perform a simple search

```sql
SELECT
    course_id,
    course_name
FROM dhritii_search_courses
WHERE to_tsvector(
    'english',
    course_name || ' ' || description
)
@@
websearch_to_tsquery(
    'english',
    'database performance'
);
```

This searches course titles and descriptions.

### Important observation

We are currently generating the `tsvector` during query execution.

For a small table, this is acceptable as a learning example.

For a larger production search system, we should avoid repeatedly processing every document.

That brings us to the next topic.

---

# ⚡ 11. Ranking Search Results

A search engine should not merely return matching documents.

It should rank the most relevant documents higher.

Imagine a search for:

```text
database performance
```

Three documents match:

| Document | Content |
|---|---|
| A | Database performance optimization and query tuning |
| B | Introduction to database systems |
| C | Performance monitoring for web applications |

Which should appear first?

Document A is likely more relevant because it contains both important concepts and is strongly related to the search.

PostgreSQL provides ranking functions.

Two important functions are:

- `ts_rank()`
- `ts_rank_cd()`

## 11.1 ts_rank()

Example:

```sql
SELECT
    course_name,
    ts_rank(
        to_tsvector(
            'english',
            course_name || ' ' || description
        ),
        plainto_tsquery(
            'english',
            'database performance'
        )
    ) AS relevance
FROM dhritii_search_courses
WHERE to_tsvector(
    'english',
    course_name || ' ' || description
)
@@
plainto_tsquery(
    'english',
    'database performance'
)
ORDER BY relevance DESC;
```

### What does ts_rank do?

It calculates a relevance score using the matching lexemes and their distribution in the document.

A higher score generally indicates stronger matching under the selected ranking method.

## 11.2 ts_rank_cd()

`ts_rank_cd()` uses cover-density ranking.

It considers how closely matching lexemes occur together in the document.

Example:

```sql
SELECT
    course_name,
    ts_rank_cd(
        to_tsvector(
            'english',
            course_name || ' ' || description
        ),
        plainto_tsquery(
            'english',
            'database performance'
        )
    ) AS relevance
FROM dhritii_search_courses
WHERE to_tsvector(
    'english',
    course_name || ' ' || description
)
@@
plainto_tsquery(
    'english',
    'database performance'
)
ORDER BY relevance DESC;
```

### Important distinction

`ts_rank()` and `ts_rank_cd()` are ranking algorithms, not machine-learning relevance models.

They do not automatically understand the user's learning goals or document meaning.

The ranking should be evaluated against real search examples.

---

# 🏆 12. Weighted Search — Titles Matter More Than Descriptions

Imagine two courses.

Course A:

```text
Title: PostgreSQL Performance Engineering

Description: Learn databases, SQL and systems.
```

Course B:

```text
Title: Database Fundamentals

Description: Learn advanced PostgreSQL performance optimization.
```

Suppose a user searches:

```text
PostgreSQL performance
```

A match in the title may be more valuable than a match buried in the description.

We can assign different weights.

PostgreSQL full-text search supports four weight labels:

- A
- B
- C
- D

These labels can be used by ranking functions.

## 12.1 Create a weighted tsvector

```sql
SELECT
    setweight(
        to_tsvector(
            'english',
            'PostgreSQL Performance Engineering'
        ),
        'A'
    )
    ||
    setweight(
        to_tsvector(
            'english',
            'Learn databases, SQL and systems'
        ),
        'B'
    );
```

The `||` operator concatenates tsvector values.

Positions are adjusted during concatenation.

## 12.2 Use weights during ranking

```sql
SELECT
    ts_rank(
        ARRAY[0.1, 0.2, 0.4, 1.0],
        setweight(
            to_tsvector('english', course_name),
            'A'
        )
        ||
        setweight(
            to_tsvector('english', description),
            'B'
        ),
        plainto_tsquery('english', 'PostgreSQL performance')
    ) AS relevance
FROM dhritii_search_courses;
```

The weight array is ordered D, C, B, A.

Therefore, the example assigns:

| Label | Weight |
|---|---:|
| D | 0.1 |
| C | 0.2 |
| B | 0.4 |
| A | 1.0 |

Higher weights give matching lexemes greater influence in ranking.

### Visualisation

```text
           SEARCH DOCUMENT
                  |
        ┌─────────┴─────────┐
        |                   |
        v                   v
      TITLE             DESCRIPTION
        |                   |
        v                   v
    WEIGHT A             WEIGHT B
        |                   |
        v                   v
   HIGH PRIORITY        LOWER PRIORITY
        |                   |
        └─────────┬─────────┘
                  |
                  v
            FINAL RANKING
```

---

# 🧭 13. Highlight Search Results with ts_headline()

A search engine becomes much easier to use when it shows why a result matched.

Imagine the user searches:

```text
database performance
```

Instead of displaying the entire document, we can show a short highlighted fragment.

PostgreSQL provides `ts_headline()`.

Example:

```sql
SELECT
    course_name,
    ts_headline(
        'english',
        description,
        plainto_tsquery(
            'english',
            'database performance'
        )
    ) AS search_excerpt
FROM dhritii_search_courses
WHERE to_tsvector(
    'english',
    description
)
@@
plainto_tsquery(
    'english',
    'database performance'
);
```

The result may contain highlighted matching terms using the default markers.

### Custom highlighting

```sql
SELECT ts_headline(
    'english',
    'Learn database performance and query optimization.',
    plainto_tsquery('english', 'database performance'),
    'StartSel=<mark>, StopSel=</mark>'
);
```

Conceptual output:

```html
Learn <mark>database</mark>
<mark>performance</mark>
and query optimization.
```

### Important security warning

`ts_headline()` output is not automatically safe HTML.

If the underlying document contains user-generated content, escape or sanitise it appropriately before rendering in a browser.

Never assume highlighted output is safe to inject directly into HTML.

---

# ⚡ 14. GIN Indexing for Full-Text Search

Now imagine DHritii contains 5 million learning documents.

Generating a tsvector for every row during every search would become expensive.

We need an index.

PostgreSQL commonly uses GIN indexes for full-text search.

GIN stands for **Generalized Inverted Index**.

## 14.1 Understand the inverted-index idea

Imagine these documents:

```text
Document 1:
database performance

Document 2:
database indexing

Document 3:
network performance
```

An inverted index conceptually stores:

```text
database   → Document 1, Document 2
performance → Document 1, Document 3
indexing   → Document 2
network    → Document 3
```

Instead of scanning every document, the search system can locate documents associated with matching lexemes.

This is the basic intuition behind inverted indexing.

## 14.2 Create a GIN index

For our table, we can create an expression index:

```sql
CREATE INDEX idx_dhritii_courses_fts
ON dhritii_search_courses
USING GIN (
    to_tsvector(
        'english',
        course_name || ' ' || description
    )
);
```

Now the search query should use the same indexed expression:

```sql
SELECT *
FROM dhritii_search_courses
WHERE to_tsvector(
    'english',
    course_name || ' ' || description
)
@@
plainto_tsquery(
    'english',
    'database performance'
);
```

### Important rule

The indexed expression and query expression must match in a way the planner can recognise.

Using a different text-search configuration or a different expression may prevent the index from being used.

---

# 🧱 15. Generated tsvector Columns — A Better Search Architecture

For a larger application, repeatedly writing the same expression can become inconvenient.

We can store a generated `tsvector` column.

Example:

```sql
CREATE TABLE dhritii_search_documents (
    document_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL,

    search_vector TSVECTOR
        GENERATED ALWAYS AS (
            setweight(
                to_tsvector('english', title),
                'A'
            )
            ||
            setweight(
                to_tsvector('english', content),
                'B'
            )
        ) STORED
);
```

Now create the index:

```sql
CREATE INDEX idx_search_documents_vector
ON dhritii_search_documents
USING GIN(search_vector);
```

Search:

```sql
SELECT
    document_id,
    title
FROM dhritii_search_documents
WHERE search_vector
@@
websearch_to_tsquery(
    'english',
    'database performance'
);
```

### Visualisation

```text
        TITLE + CONTENT
                |
                v
          TSVECTOR
                |
                v
       GENERATED COLUMN
                |
                v
            GIN INDEX
                |
                v
         SEARCH EXECUTION
```

### Why generated columns are useful

- Search logic is defined in one place.
- The database maintains the generated value when the row changes.
- Queries become simpler.
- GIN indexes can be created directly on the search column.

### Important caveat

Stored generated expressions must obey PostgreSQL's immutability requirements.

Text-search configuration choices and dictionary dependencies must be managed carefully.

Changing dictionaries or text-search behaviour may require rebuilding stored vectors and indexes.

---

# 🧠 16. Text-Search Dictionaries

PostgreSQL uses dictionaries to normalise tokens.

Common dictionary types include:

- Simple dictionaries.
- Snowball stemming dictionaries.
- Stop-word dictionaries.
- Synonym dictionaries.
- Thesaurus dictionaries.
- Ispell dictionaries.

A dictionary determines how tokens are recognised and normalised.

### Example: synonym dictionary

Imagine students search:

```text
DBMS
```

But the course is titled:

```text
Database Management Systems
```

A synonym dictionary can map related terms to a common search representation.

Another example:

```text
OS → operating system
```

This can improve matching for domain-specific vocabulary.

### Important distinction

Stemming handles related word forms.

Synonym dictionaries can map different words or expressions to equivalent search representations.

They solve different problems.

### Why this matters for DHritii

Technical education contains many abbreviations:

- DBMS.
- OS.
- DSA.
- OOP.
- API.
- SQL.
- CPU.
- RAM.

A search system designed for technical education should account for these terms.

---

# 🌍 17. Multilingual Search Engineering

Imagine DHritii supports:

- English.
- Hindi.
- Other Indian languages.
- International technical documentation.

Can we simply use the English configuration for every document?

No.

Different languages have different:

- Word boundaries.
- Morphology.
- Stemming rules.
- Stop words.
- Writing systems.
- Tokenisation requirements.

PostgreSQL provides built-in text-search configurations and dictionary infrastructure, but available linguistic support varies.

Inspect configurations:

```sql
SELECT
    cfgname
FROM pg_ts_config
ORDER BY cfgname;
```

### What about Hindi?

Do not assume that a suitable built-in Hindi stemming configuration exists in every PostgreSQL installation.

For languages without an appropriate built-in configuration, investigate:

- Custom text-search configurations.
- Custom dictionaries.
- Application-level normalisation.
- Trigram search.
- External search systems.
- Language-specific tokenisation.

### Important Unicode consideration

Text can have different Unicode representations that look visually similar.

Normalisation may be necessary before searching multilingual text reliably.

### Professional recommendation

Test search quality using real queries written by the actual users.

A search engine that works perfectly for English may behave poorly for another language.

---

# 🧩 18. Full-Text Search vs Semantic Search

Now let's discuss an important concept for modern AI systems.

Suppose a student searches:

```text
How does a database avoid losing committed data?
```

A document contains:

```text
PostgreSQL uses write-ahead logging to support crash recovery.
```

The words are different, but the concepts are related.

Will ordinary full-text search always find the document?

Not necessarily.

FTS primarily works through processed lexical terms.

It does not automatically understand the semantic meaning of the complete question.

### Three search approaches

| Search type | What it understands |
|---|---|
| Full-text search | Normalised words and linguistic relationships |
| Trigram similarity | Character-sequence similarity |
| Semantic search | Similarity between vector representations of meaning |

### Visualisation

```text
USER QUERY
    |
    ├───────────────┐
    |               |
    v               v
 LEXICAL          SEMANTIC
 SEARCH           SEARCH
    |               |
    v               v
 TSVECTOR        EMBEDDINGS
    |               |
    v               v
 LEXEME MATCH     VECTOR SIMILARITY
    |               |
    └───────┬───────┘
            |
            v
      SEARCH RESULTS
```

### DHritii architecture opportunity

A future learning search engine could combine:

- PostgreSQL FTS for exact technical terminology.
- `pg_trgm` for approximate spelling.
- Vector search for semantic retrieval.
- Ranking logic for combining different relevance signals.

This is called hybrid search.

We will explore vector databases and embedding retrieval in the broader database engineering programme.

---

# 🏗️ 19. Complete Practical Project — DHritii Search Engine

Let's now implement a more complete search system.

## Step 1 — Create the document table

```sql
CREATE TABLE dhritii_documents (
    document_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),

    search_vector TSVECTOR
        GENERATED ALWAYS AS (
            setweight(
                to_tsvector('english', title),
                'A'
            )
            ||
            setweight(
                to_tsvector('english', category),
                'B'
            )
            ||
            setweight(
                to_tsvector('english', content),
                'C'
            )
        ) STORED
);
```

## Step 2 — Create the GIN index

```sql
CREATE INDEX idx_dhritii_documents_search
ON dhritii_documents
USING GIN(search_vector);
```

## Step 3 — Insert learning documents

```sql
INSERT INTO dhritii_documents (
    title,
    category,
    content
)
VALUES
(
    'PostgreSQL Indexing Fundamentals',
    'Database',
    'Learn B-tree indexes, GIN indexes, GiST indexes and query optimization.'
),
(
    'Database Transaction Engineering',
    'Database',
    'Understand ACID properties, MVCC, isolation levels, locks and concurrency.'
),
(
    'Operating System Memory Management',
    'Systems',
    'Study virtual memory, paging, segmentation and memory allocation.'
),
(
    'Advanced Query Performance',
    'Database',
    'Learn execution plans, query statistics, indexing and database performance tuning.'
),
(
    'Data Structures and Algorithms',
    'Programming',
    'Study arrays, linked lists, trees, graphs and algorithmic problem solving.'
);
```

## Step 4 — Search documents

```sql
SELECT
    document_id,
    title
FROM dhritii_documents
WHERE search_vector
@@
websearch_to_tsquery(
    'english',
    'database performance'
);
```

## Step 5 — Rank results

```sql
SELECT
    document_id,
    title,

    ts_rank_cd(
        search_vector,
        websearch_to_tsquery(
            'english',
            'database performance'
        )
    ) AS relevance

FROM dhritii_documents

WHERE search_vector
@@
websearch_to_tsquery(
    'english',
    'database performance'
)

ORDER BY relevance DESC;
```

## Step 6 — Show highlighted results

```sql
SELECT
    title,

    ts_headline(
        'english',
        content,
        websearch_to_tsquery(
            'english',
            'database performance'
        )
    ) AS excerpt

FROM dhritii_documents

WHERE search_vector
@@
websearch_to_tsquery(
    'english',
    'database performance'
);
```

## Step 7 — Limit results

```sql
SELECT
    title,

    ts_rank_cd(
        search_vector,
        websearch_to_tsquery(
            'english',
            'database performance'
        )
    ) AS relevance

FROM dhritii_documents

WHERE search_vector
@@
websearch_to_tsquery(
    'english',
    'database performance'
)

ORDER BY relevance DESC

LIMIT 10;
```

### What have we built?

```text
             DHritii SEARCH ENGINE
                       |
                       v
                USER SEARCH BOX
                       |
                       v
              WEBSEARCH_TO_TSQUERY
                       |
                       v
                GIN SEARCH INDEX
                       |
                       v
                 MATCHED DOCS
                       |
                       v
                  TS_RANK_CD
                       |
                       v
                 RANKED RESULTS
                       |
                       v
                  TS_HEADLINE
                       |
                       v
                SEARCH INTERFACE
```

This is a basic but functional database-backed search engine.

---

# ⚡ 20. Search Performance Engineering

A search system must remain responsive as data grows.

Here are some important engineering practices.

## 20.1 Use GIN indexes

GIN is commonly appropriate for full-text search because it indexes lexemes.

## 20.2 Avoid rebuilding tsvector unnecessarily

Use a generated column or a carefully maintained search-vector column.

## 20.3 Select the right configuration

A poor linguistic configuration can produce poor search quality even when query execution is fast.

## 20.4 Keep ranking calculations controlled

Ranking many candidate documents can become expensive.

First use the search condition to identify matching documents, then rank and limit the results.

## 20.5 Use EXPLAIN ANALYZE

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    title
FROM dhritii_documents
WHERE search_vector
@@
plainto_tsquery(
    'english',
    'database performance'
);
```

Inspect:

- Index Scan or Bitmap Index Scan.
- Estimated rows.
- Actual rows.
- Execution time.
- Shared buffer hits.
- Shared buffer reads.

### Important caveat

The planner may choose a sequential scan when it estimates that a large fraction of the table will match.

That does not automatically mean the index is broken.

---

# ⚠️ 21. Common Full-Text Search Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Confusing LIKE with FTS | Incorrect search design | Choose the technique based on requirements |
| Using to_tsquery with arbitrary raw input | Query syntax errors | Use plain-text query functions for user input |
| Forgetting text-search configuration | Inconsistent matching | Use a deliberate configuration |
| Expecting semantic understanding | Missing conceptually related documents | Add semantic retrieval when needed |
| Creating a GIN index on the wrong expression | Index not used | Match indexed and query expressions |
| Assuming ranking is perfect | Poor result ordering | Evaluate with real search queries |
| Ignoring language differences | Poor multilingual search | Use language-appropriate processing |
| Rendering ts_headline as trusted HTML | Cross-site scripting risk | Escape or sanitise output |
| Expecting GIN to solve every query | Poor performance | Inspect the actual execution plan |
| Assuming stemming preserves every technical word | Missing technical terms | Use appropriate dictionaries/configurations |

---

# 📝 22. AKTU Examination Preparation

## Important theory questions

**Q1. Define Full-Text Search.**

Full-Text Search is a technique used to search textual documents through token processing, lexeme matching and relevance ranking.

**Q2. What is a lexeme?**

A lexeme is a normalised searchable word representation produced during text processing.

**Q3. What is tokenisation?**

Tokenisation divides text into smaller units for further processing.

**Q4. What is stemming?**

Stemming reduces related word forms to a common representation.

**Q5. What are stop words?**

Stop words are common words that may be removed during text processing because they often contribute little to search relevance.

**Q6. What is tsvector?**

`tsvector` is a PostgreSQL data type that stores a processed representation of searchable text.

**Q7. What is tsquery?**

`tsquery` is a PostgreSQL data type representing a full-text search query.

**Q8. What is the purpose of the `@@` operator?**

It checks whether a `tsvector` matches a `tsquery`.

**Q9. Differentiate plainto_tsquery and to_tsquery.**

`plainto_tsquery` accepts ordinary text, whereas `to_tsquery` accepts PostgreSQL full-text query syntax.

**Q10. What is GIN indexing?**

GIN is a Generalized Inverted Index that is commonly used to index lexemes for full-text search.

**Q11. What is ts_rank()?**

It calculates a relevance score for a matching document.

**Q12. What is ts_headline()?**

It generates a document excerpt with matching terms highlighted.

**Q13. What is the purpose of setweight()?**

It assigns a weight label to lexemes in a `tsvector`.

**Q14. Differentiate full-text search and trigram search.**

Full-text search focuses on processed linguistic terms, while trigram search focuses on character-sequence similarity.

---

# 🧠 23. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL data type represents a processed searchable document?

Answer: `tsvector`.

**Q2.** Which data type represents a full-text query?

Answer: `tsquery`.

**Q3.** Which operator matches a tsvector against a tsquery?

Answer: `@@`.

**Q4.** Which operator represents AND in tsquery syntax?

Answer: `&`.

**Q5.** Which operator represents OR?

Answer: `|`.

**Q6.** Which operator represents NOT?

Answer: `!`.

**Q7.** Which function accepts ordinary text and creates an AND-connected query?

Answer: `plainto_tsquery()`.

**Q8.** Which function accepts web-search-like syntax?

Answer: `websearch_to_tsquery()`.

**Q9.** Which function calculates text-search relevance?

Answer: `ts_rank()`.

**Q10.** Which function generates highlighted excerpts?

Answer: `ts_headline()`.

**Q11.** Which index access method is commonly used for full-text search?

Answer: GIN.

**Q12.** Does PostgreSQL FTS automatically understand synonyms?

Answer: Not automatically; suitable dictionaries or additional search mechanisms may be required.

---

# 🧪 24. Knowledge Check

### Question 1

What is the primary purpose of Full-Text Search?

A. Store images  
B. Search processed textual documents  
C. Create database users  
D. Manage transactions

### Question 2

Which data type stores processed document terms?

A. JSONB  
B. TSVECTOR  
C. TSQUERY  
D. TEXT

### Question 3

Which data type represents a search query?

A. TSVECTOR  
B. JSON  
C. TSQUERY  
D. BYTEA

### Question 4

Which operator performs FTS matching?

A. `@@`  
B. `@>`  
C. `ILIKE`  
D. `->>`

### Question 5

Which function is suitable for ordinary user-entered search text?

A. `to_tsquery()` only  
B. `plainto_tsquery()`  
C. `jsonb_set()`  
D. `similarity()`

### Question 6

Which function supports web-search-like query syntax?

A. `websearch_to_tsquery()`  
B. `to_jsonb()`  
C. `jsonb_each()`  
D. `ts_headline()`

### Question 7

Which function calculates search ranking?

A. `ts_rank()`  
B. `to_tsvector()`  
C. `jsonb_typeof()`  
D. `similarity()`

### Question 8

Which index type is commonly used for FTS?

A. GIN  
B. BRIN only  
C. Heap  
D. HashMap

### Question 9

What does stemming do?

A. Encrypts documents  
B. Reduces related word forms to a common representation  
C. Creates database users  
D. Removes table rows

### Question 10

Does FTS automatically understand the semantic relationship between "car" and "automobile"?

A. Yes, always  
B. No

**Answer key:** 1-B, 2-B, 3-C, 4-A, 5-B, 6-A, 7-A, 8-A, 9-B, 10-B.

---

# 🏆 25. Independent Engineering Challenges

## Beginner Challenges

1. Generate a tsvector from a sentence.
2. Generate a tsquery.
3. Match a document using `@@`.
4. Compare English and simple configurations.
5. Test stemming.
6. Observe stop-word removal.
7. Use AND, OR and NOT.
8. Use phrase search.
9. Compare `to_tsquery()` and `plainto_tsquery()`.
10. Use `websearch_to_tsquery()`.

## Intermediate Challenges

11. Create a course-search table.
12. Search course titles and descriptions.
13. Rank search results using `ts_rank()`.
14. Compare `ts_rank()` and `ts_rank_cd()`.
15. Implement weighted search.
16. Highlight results using `ts_headline()`.
17. Create a GIN index.
18. Create a generated tsvector column.
19. Compare indexed and unindexed queries.
20. Build a technical synonym dictionary.

## Advanced Challenges

21. Design multilingual search.
22. Create domain-specific search configurations.
23. Investigate custom dictionaries.
24. Combine FTS and trigram search.
25. Design hybrid lexical and semantic retrieval.
26. Benchmark a large search workload.
27. Evaluate relevance using a labelled query set.
28. Document search ranking decisions.

## Professional Challenge — DHritii Learning Search Engine

Build a search system that indexes:

- Course titles.
- Lesson titles.
- Lesson content.
- Technical documentation.
- Programming tutorials.
- Learning notes.

### Required capabilities

- Plain-text search.
- Phrase search.
- AND/OR/NOT search.
- Relevance ranking.
- Weighted title matching.
- Highlighted excerpts.
- GIN indexing.
- Search configuration management.
- Performance analysis.
- Search-quality evaluation.

### Required evidence

- SQL schema.
- Sample documents.
- Search queries.
- Ranking implementation.
- GIN index definitions.
- EXPLAIN ANALYZE results.
- Search relevance test cases.
- Search-quality report.
- Architecture decision record.

---

# 📋 26. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| FTS fundamentals | Explain the FTS pipeline |
| Tokenisation | Explain tokens and lexemes |
| Stemming | Demonstrate normalised word forms |
| Stop words | Identify filtered terms |
| TSVECTOR | Generate processed documents |
| TSQUERY | Construct search expressions |
| Query functions | Use all four major query functions |
| Search operators | Implement AND, OR, NOT and phrase matching |
| Matching | Use `@@` |
| Ranking | Implement `ts_rank()` |
| Cover density | Implement `ts_rank_cd()` |
| Weighting | Prioritise titles over descriptions |
| Highlighting | Generate search excerpts |
| GIN indexing | Build a full-text index |
| Configurations | Select an appropriate language configuration |
| Multilingual search | Document language limitations |
| Hybrid search | Compare FTS, trigram and semantic retrieval |
| Performance | Analyse execution plans |

### L2 completion standard

You should be able to implement a functional PostgreSQL full-text search system, process user queries, rank results, highlight matches and optimise the search workload with appropriate indexes.

---

# 🔗 27. Knowledge Bridge — Module 28

Congratulations! 🎉

You have now built the foundations of a database-backed search engine. 🔍

But let's introduce another real-world challenge.

Imagine DHritii is receiving thousands of new events every second. ⚡

The application needs to process them reliably while preserving data integrity and handling failures.

A normal SQL transaction is important, but large applications also need careful integration between databases, application services and asynchronous processing systems.

This leads us to our next topic.

## 🚀 Next Module 28 — PostgreSQL Application Integration and Database Access Engineering

We will explore:

- PostgreSQL application architecture.
- Database drivers.
- Connection lifecycle.
- Python integration using psycopg.
- Java integration using JDBC.
- Node.js integration.
- Go integration.
- Rust integration.
- Parameterised SQL.
- Connection pooling.
- Transaction handling in applications.
- Repository and data-access patterns.
- Error handling.
- Retry strategies.
- Idempotency.
- Application-level database testing.
- Building a real DHritii database-backed service.

---

# ❤️ Final Engineering Reminder

PostgreSQL Full-Text Search gives us a way to search documents using processed linguistic terms rather than relying only on character-pattern matching. 🧠

Remember these principles:

1. **FTS processes documents into searchable lexemes.** 🔍
2. **Stemming reduces related word forms.** 🧩
3. **Stop words can be removed during text processing.** 🧹
4. **`tsvector` represents a processed document.** 📚
5. **`tsquery` represents a search expression.** 🧠
6. **`@@` performs document-query matching.** ⚡
7. **`ts_rank()` and `ts_rank_cd()` calculate relevance scores.** 🏆
8. **`ts_headline()` generates highlighted excerpts.** ✨
9. **GIN indexes accelerate suitable full-text queries.** 🚀
10. **FTS is lexical search, not automatic semantic understanding.** ❤️

One final thought: a good search engine is not merely one that finds documents quickly. 😎

It is one that finds the right documents, ranks them sensibly and gives users a useful explanation of why those results appeared. 🎯
