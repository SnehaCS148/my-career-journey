# PostgreSQL L1 — Module 31: Full-Text Search and Search Engine Engineering 🔎

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** 30 — JSON and JSONB Engineering  
> **Next Module:** 32 — Table Partitioning Fundamentals

---

# 🎯 1. Mission Briefing — Build a Search Engine Inside PostgreSQL

Imagine you are developing a learning platform containing 100,000 educational articles. 📚

A student searches:

```text
database transaction concurrency
```

Your database should find documents related to these concepts.

For example:

- Database Transaction Management
- Concurrency Control in PostgreSQL
- Understanding Transaction Isolation
- Database Locking and Deadlocks

But there is a problem.

A traditional SQL query might look like this:

```sql
SELECT *
FROM articles
WHERE content LIKE '%database%';
```

This works for simple substring matching.

However, it does not provide proper linguistic processing, relevance ranking or sophisticated document search.

What if the user searches:

```text
running database systems
```

Should the system understand that:

- run
- runs
- running

are related word forms?

What if the user searches several words and expects the most relevant article first?

What if the search engine should understand phrases?

This is where PostgreSQL Full-Text Search enters.

Our mission is to understand how PostgreSQL transforms ordinary text into searchable linguistic structures. 🧠

---

# 🌉 2. Knowledge Bridge — What We Already Know

Let's connect this module with previous concepts.

| Previous module | Connection to full-text search |
|---|---|
| Module 21 | SELECT retrieves matching documents |
| Module 22 | WHERE filters search results |
| Module 23 | JOIN combines document metadata |
| Module 24 | Aggregation can summarise search results |
| Module 27 | Window functions can support advanced ranking analysis |
| Module 28 | String functions process text |
| Module 30 | JSONB can store document metadata |

Now we introduce a specialised search pipeline.

```text
              USER QUERY
                  |
                  v
             TEXT INPUT
                  |
                  v
          LINGUISTIC PROCESSING
                  |
                  v
          QUERY REPRESENTATION
                  |
                  v
          DOCUMENT COMPARISON
                  |
                  v
          RELEVANCE RANKING
                  |
                  v
           SEARCH RESULTS
```

This is the basic mental model.

---

# 🧩 3. What Is Full-Text Search?

Full-Text Search (FTS) is a technique for searching textual documents using processed words rather than relying only on exact substring matching.

PostgreSQL provides built-in full-text search capabilities.

Its important components include:

- Text parsing.
- Tokenisation.
- Dictionaries.
- Stemming.
- Stop-word removal.
- Document representation.
- Query representation.
- Matching.
- Ranking.
- Highlighting.
- Indexing.

Think of it as a small search engine integrated into your relational database.

## 3.1 LIKE vs Full-Text Search

Let's compare the two approaches.

### Traditional LIKE

```sql
SELECT *
FROM articles
WHERE content LIKE '%database%';
```

It searches for a matching substring.

It does not automatically understand linguistic relationships.

### Full-Text Search

```sql
SELECT *
FROM articles
WHERE to_tsvector('english', content)
      @@ plainto_tsquery('english', 'database');
```

Here:

- `to_tsvector()` converts document text into a searchable representation.
- `plainto_tsquery()` converts user input into a search query.
- `@@` checks whether the document matches the query.

The difference is not simply speed.

It is also the way text is represented and compared.

| Feature | LIKE | Full-Text Search |
|---|---|---|
| Substring matching | Yes | Not its primary purpose |
| Linguistic processing | No automatic stemming | Supported through configurations and dictionaries |
| Stop words | No linguistic removal | Supported |
| Relevance ranking | Not built in | Supported |
| Phrase search | Limited pattern matching | Supported |
| GIN full-text indexing | No direct FTS representation | Supported |
| Best use | Simple substring matching | Word-oriented document search |

**Important:** LIKE and full-text search solve different problems. Neither universally replaces the other.

---

# 🔬 4. Tokenisation — Breaking Text Into Pieces

Before a search engine understands a sentence, it needs to process the text.

Consider:

```text
PostgreSQL supports powerful database transactions.
```

A text-processing system identifies individual tokens.

A simplified representation:

```text
PostgreSQL
supports
powerful
database
transactions
```

This process is called tokenisation.

PostgreSQL's text search parser identifies tokens and assigns token types.

It can recognise categories such as:

- Words.
- Numbers.
- Email-like tokens.
- URLs.
- Hyphenated words.
- Other parser-specific token categories.

The exact tokenisation depends on the configured parser.

## 4.1 Why Tokenisation Matters

Imagine searching:

```text
database
```

The search engine must identify relevant document words and compare them against the query.

Tokenisation provides the initial structure needed for this process.

### Mental Visualisation

```text
INPUT SENTENCE
      |
      v
"Database systems are powerful"
      |
      v
+----------+----------+----------+----------+
| Database | systems  | are      | powerful |
+----------+----------+----------+----------+
      |
      v
    TOKENS
```

Tokenisation is only the beginning.

Next comes linguistic processing.

---

# 🧠 5. Lexemes — The Search Engine's Vocabulary

A lexeme is a normalised word representation used in PostgreSQL full-text search.

For example, related word forms can be normalised to a common representation.

Consider:

```text
running
runs
run
```

Depending on the selected dictionary and configuration, these may be reduced to a common lexeme.

This helps the search engine recognise related word forms.

### Important Distinction

A token is a recognised piece of input text.

A lexeme is the normalised searchable representation produced through text-search processing.

```text
RAW TEXT
   |
   v
TOKENISATION
   |
   v
TOKENS
   |
   v
DICTIONARY PROCESSING
   |
   v
LEXEMES
   |
   v
SEARCHABLE REPRESENTATION
```

---

# 🧹 6. Stop Words — Removing Common Words

Consider:

```text
The database is used for storing information.
```

Words such as:

- the
- is
- for

appear frequently in ordinary language.

They may contribute little to the topic being searched.

PostgreSQL text-search dictionaries can identify stop words.

For an English configuration, common stop words may be removed.

Example:

```sql
SELECT to_tsvector(
    'english',
    'The database is used for storing information'
);
```

A simplified conceptual output might look like:

```text
'databas':2 'inform':6 'store':5
```

The exact result depends on the text-search configuration and dictionary.

### Why Remove Stop Words?

Suppose a document contains 10,000 occurrences of the word "the".

That does not necessarily make the document relevant to a search about databases.

Stop-word removal helps focus the representation on meaningful terms.

However, stop words are not universally useless.

For certain search tasks, such as exact phrase matching or legal document retrieval, their presence may matter.

---

# 🌱 7. Stemming — Understanding Word Variations

Stemming reduces related word forms to a common stem.

Example:

```text
connected
connecting
connection
```

A stemming dictionary may normalise related forms.

For English PostgreSQL configurations, stemming is performed through dictionaries such as Snowball stemmers.

Consider:

```sql
SELECT to_tsvector(
    'english',
    'The systems are running'
);
```

The English configuration can remove stop words and normalise supported word forms.

### Important

Stemming is not the same as understanding meaning.

A stemmer does not understand the full meaning of a sentence.

It applies linguistic normalisation rules.

For example, words with related spellings may not have related meanings.

Stemming is therefore useful, but it is not semantic search.

---

# ⚙️ 8. PostgreSQL's Two Core Search Types

PostgreSQL provides two important data types for full-text search:

1. `tsvector`
2. `tsquery`

Think of them as two sides of a search operation.

| Type | Meaning | Purpose |
|---|---|---|
| TSVECTOR | Text Search Vector | Represents searchable document content |
| TSQUERY | Text Search Query | Represents the user's search conditions |

### Visualisation

```text
         DOCUMENT                     USER QUERY
             |                            |
             v                            v
       to_tsvector()               to_tsquery()
             |                            |
             v                            v
         TSVECTOR                     TSQUERY
             |                            |
             +-------------+--------------+
                           |
                           v
                          @@
                           |
                           v
                    MATCH / NO MATCH
```

---

# 📦 9. TSVECTOR — Document Representation

A TSVECTOR stores a sorted set of distinct lexemes, with optional positional information.

Let's understand with an example.

```sql
SELECT to_tsvector(
    'english',
    'PostgreSQL is a powerful database system'
);
```

The result may resemble:

```text
'databas':5 'postgresql':1 'power':4 'system':6
```

The exact output depends on the configured dictionaries.

Notice:

- The words are normalised.
- Common stop words may disappear.
- Positions may be retained.
- The result is a structured search representation, not the original sentence.

## 9.1 Why Are Positions Important?

Consider:

```text
database transaction management
```

The position of each lexeme helps PostgreSQL perform phrase and proximity searches.

For example:

```sql
SELECT to_tsvector(
    'english',
    'database transaction management'
);
```

The resulting vector stores positional information.

Positions are useful for:

- Phrase matching.
- Proximity matching.
- Highlighting.
- Ranking calculations.

## 9.2 Inspecting a TSVECTOR

```sql
SELECT to_tsvector(
    'english',
    'Learning PostgreSQL database engineering'
);
```

## 9.3 Building TSVECTOR Manually

You can also construct one directly.

```sql
SELECT
    'database:1 transaction:2 management:3'::TSVECTOR;
```

This demonstrates the internal representation conceptually.

In real applications, `to_tsvector()` is usually the appropriate way to generate it from text.

---

# 🔎 10. TSQUERY — Representing Search Conditions

TSQUERY represents a search query using lexemes and logical operators.

Example:

```sql
SELECT to_tsquery(
    'english',
    'database & transaction'
);
```

This represents a query requiring both terms.

PostgreSQL supports several query operators.

| Operator | Meaning |
|---|---|
| `&` | AND |
| `|` | OR |
| `!` | NOT |
| `<->` | FOLLOWED BY |

## 10.1 AND Query

```sql
SELECT to_tsquery(
    'english',
    'database & transaction'
);
```

A document must match both terms.

## 10.2 OR Query

```sql
SELECT to_tsquery(
    'english',
    'database | transaction'
);
```

A document may match either term.

## 10.3 NOT Query

```sql
SELECT to_tsquery(
    'english',
    'database & !mysql'
);
```

This requires database while excluding the mysql term.

## 10.4 Phrase Query

```sql
SELECT to_tsquery(
    'english',
    'database <-> transaction'
);
```

This requires the lexemes to occur in the specified positional relationship.

### Important

TSQUERY syntax has special characters.

If a user directly enters arbitrary text, do not simply concatenate it into a to_tsquery() string.

Use the appropriate query-construction function for the intended search behaviour.

---

# 🧪 11. The Four Important Query-Construction Functions

PostgreSQL provides different functions for converting user input into TSQUERY.

These functions are not interchangeable.

## 11.1 to_tsquery()

Accepts PostgreSQL's TSQUERY syntax.

```sql
SELECT to_tsquery(
    'english',
    'database & transaction'
);
```

Useful when your application intentionally constructs structured search expressions.

## 11.2 plainto_tsquery()

Accepts ordinary text and converts the terms into an AND-style query.

```sql
SELECT plainto_tsquery(
    'english',
    'database transaction management'
);
```

Conceptually, it searches for all the processed terms.

It does not treat ordinary punctuation as a request to build advanced query operators.

## 11.3 phraseto_tsquery()

Creates a phrase-oriented query from ordinary text.

```sql
SELECT phraseto_tsquery(
    'english',
    'database transaction management'
);
```

It preserves the phrase relationship using positional operators.

Stop-word processing can result in positional gaps.

## 11.4 websearch_to_tsquery()

Accepts a search syntax similar to common web search boxes.

```sql
SELECT websearch_to_tsquery(
    'english',
    '"database transaction" -mysql'
);
```

It supports:

- Quoted phrases.
- OR using `OR`.
- Exclusion using `-`.

This is particularly useful for user-facing search interfaces.

### Comparison

| Function | Input style | Main purpose |
|---|---|---|
| to_tsquery | PostgreSQL query syntax | Structured search |
| plainto_tsquery | Plain text | Simple term search |
| phraseto_tsquery | Plain text | Phrase-oriented search |
| websearch_to_tsquery | Web-search-like syntax | User-friendly search |

**Engineering recommendation:** For a normal search box, `websearch_to_tsquery()` or `plainto_tsquery()` is often more appropriate than exposing raw `to_tsquery()` syntax to users.

---

# ⚡ 12. The Matching Operator — @@

Now we connect the document and query.

The `@@` operator checks whether a TSVECTOR matches a TSQUERY.

Example:

```sql
SELECT
    to_tsvector(
        'english',
        'PostgreSQL supports database transactions'
    )
    @@
    plainto_tsquery(
        'english',
        'database transaction'
    );
```

The result is TRUE if the document matches the query.

### Visualisation

```text
       DOCUMENT TEXT
             |
             v
        TSVECTOR
             |
             |
             +----------+
                        |
                        v
                     MATCH?
                        ^
                        |
             +----------+
             |
             v
          TSQUERY
             ^
             |
         USER QUERY
```

## 12.1 Practical Search

```sql
SELECT *
FROM articles
WHERE to_tsvector('english', content)
      @@ plainto_tsquery('english', 'database transaction');
```

This retrieves matching articles.

But there is still a major issue.

What if many documents match?

Which one should appear first?

We need ranking.

---

# 🏆 13. Search Ranking — Finding the Most Relevant Document

A search engine should not merely return matching documents.

It should prioritise the most relevant documents.

Suppose three articles match the query:

| Article | Topic |
|---|---|
| Article A | Database transaction management |
| Article B | Database indexing |
| Article C | Introduction to database systems |

All three might match a query containing "database".

But Article A may be more relevant to a search for:

```text
database transaction management
```

PostgreSQL provides ranking functions.

## 13.1 ts_rank()

Calculates a relevance score using matching lexeme information and document statistics stored in the vector.

Example:

```sql
SELECT
    title,
    ts_rank(
        to_tsvector('english', content),
        plainto_tsquery('english', 'database transaction')
    ) AS relevance
FROM articles
WHERE to_tsvector('english', content)
      @@ plainto_tsquery('english', 'database transaction')
ORDER BY relevance DESC;
```

Higher scores generally indicate stronger matches according to the ranking algorithm.

## 13.2 ts_rank_cd()

This function uses cover-density ranking.

It considers how closely matching lexemes occur together in the document.

Example:

```sql
SELECT
    title,
    ts_rank_cd(
        to_tsvector('english', content),
        plainto_tsquery('english', 'database transaction')
    ) AS relevance
FROM articles
WHERE to_tsvector('english', content)
      @@ plainto_tsquery('english', 'database transaction')
ORDER BY relevance DESC;
```

## 13.3 Important Ranking Caveat

Neither ranking function automatically provides a universal measure of semantic relevance.

They are lexical ranking mechanisms.

They do not understand concepts the way a semantic embedding-based retrieval system attempts to.

Ranking also depends on document representation, weights and other inputs.

---

# 🎚️ 14. Weighted Search — Give Important Fields More Value

Imagine an article has:

- Title.
- Summary.
- Main content.

A search match in the title may be more important than a match buried deep inside the article.

PostgreSQL supports weighted TSVECTOR representations.

The standard weight labels are:

- A
- B
- C
- D

A is commonly treated as the highest weight in ranking calculations.

Example:

```sql
SELECT
    setweight(
        to_tsvector('english', 'PostgreSQL Transactions'),
        'A'
    );
```

You can combine multiple vectors.

```sql
SELECT
    setweight(
        to_tsvector('english', 'PostgreSQL Transactions'),
        'A'
    )
    ||
    setweight(
        to_tsvector('english', 'Database concurrency management'),
        'B'
    );
```

Here:

- Title terms receive weight A.
- Content terms receive weight B.

Then rank the result:

```sql
SELECT ts_rank(
    setweight(
        to_tsvector('english', title),
        'A'
    )
    ||
    setweight(
        to_tsvector('english', content),
        'B'
    ),
    plainto_tsquery('english', 'database transactions')
);
```

### Important

Weights affect ranking calculations.

They do not change whether a lexeme exists in the vector.

Also, `ts_rank()` uses the weight labels through its weighting scheme.

---

# 🖍️ 15. Search Result Highlighting — Showing Why a Result Matched

Search engines often highlight matching words.

PostgreSQL provides `ts_headline()`.

Example:

```sql
SELECT ts_headline(
    'english',
    'PostgreSQL supports powerful database transaction management.',
    plainto_tsquery('english', 'database transaction')
);
```

It produces a text fragment with matching terms marked.

You can configure the marker tags:

```sql
SELECT ts_headline(
    'english',
    'PostgreSQL supports powerful database transaction management.',
    plainto_tsquery('english', 'database transaction'),
    'StartSel=<mark>, StopSel=</mark>'
);
```

The result can contain markup such as:

```html
PostgreSQL supports powerful <mark>database</mark>
<mark>transaction</mark> management.
```

### Security Warning

`ts_headline()` output is not automatically safe HTML.

If you render user-controlled text in a browser, apply proper HTML escaping and sanitisation.

Do not assume that highlighting makes arbitrary content safe.

---

# 🏗️ 16. Text Search Configurations

A text search configuration determines how PostgreSQL processes text.

It combines:

- Parser.
- Token-type mappings.
- Dictionaries.
- Dictionary ordering.

For example:

```sql
SELECT to_tsvector(
    'english',
    'The databases are running efficiently'
);
```

The English configuration applies English-language processing.

You can inspect available configurations:

```sql
SELECT *
FROM pg_ts_config;
```

Inspect dictionary mappings:

```sql
SELECT *
FROM pg_ts_config_map;
```

Inspect dictionaries:

```sql
SELECT *
FROM pg_ts_dict;
```

## 16.1 Why Language Matters

Consider the word:

```text
running
```

An English stemming dictionary may process it differently from a dictionary designed for another language.

A language-specific configuration can improve linguistic processing.

However, language support and quality depend on available dictionaries and their rules.

## 16.2 Custom Configuration

PostgreSQL allows you to create custom text search configurations and dictionaries.

For example, a specialised application may need:

- Domain-specific vocabulary.
- Technical terminology.
- Custom stop words.
- Special tokenisation behaviour.

These capabilities become particularly useful in specialised knowledge platforms.

---

# 🗂️ 17. GIN Indexing — Making Full-Text Search Fast

Consider a database with five million articles.

This query may require substantial processing:

```sql
SELECT *
FROM articles
WHERE to_tsvector('english', content)
      @@ plainto_tsquery('english', 'database transactions');
```

A GIN index can help.

## 17.1 What Is GIN?

GIN stands for Generalized Inverted Index.

Instead of indexing each document as one indivisible value, GIN indexes components of composite values.

For full-text search, this means it can index lexemes and associate them with matching rows.

### Visualisation

Imagine these documents:

```text
DOC 1: database transactions
DOC 2: database indexing
DOC 3: operating systems
DOC 4: database concurrency
```

A simplified inverted index:

```text
LEXEME              DOCUMENTS
--------------------------------
database            1, 2, 4
transaction         1
index               2
operating           3
system              3
concurr              4
```

This lets PostgreSQL find candidate matching rows without necessarily examining every document.

## 17.2 Create a GIN Index

```sql
CREATE INDEX idx_articles_content_fts
ON articles
USING GIN (
    to_tsvector('english', content)
);
```

This creates an expression index.

The query should use a compatible expression:

```sql
SELECT *
FROM articles
WHERE to_tsvector('english', content)
      @@ plainto_tsquery('english', 'database transactions');
```

## 17.3 Why Is GIN Useful?

- Efficient lexeme lookup.
- Suitable for full-text search.
- Supports indexed matching.
- Can handle many documents.

## 17.4 GIN Trade-Offs

Indexes are not free.

They introduce:

- Additional storage.
- Write overhead.
- Index maintenance.
- Vacuum considerations.
- More complex operational management.

A GIN index is useful when the search workload justifies its cost.

---

# 🧠 18. Stored TSVECTOR — Avoid Recomputing Documents

An expression index is useful, but large systems may benefit from storing the generated TSVECTOR.

Example:

```sql
CREATE TABLE articles (
    article_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    search_vector TSVECTOR
);
```

Insert a document:

```sql
INSERT INTO articles (
    title,
    content,
    search_vector
)
VALUES (
    'PostgreSQL Transactions',
    'Learn database transaction management and concurrency control.',

    setweight(
        to_tsvector(
            'english',
            'PostgreSQL Transactions'
        ),
        'A'
    )
    ||
    setweight(
        to_tsvector(
            'english',
            'Learn database transaction management and concurrency control.'
        ),
        'B'
    )
);
```

Create an index:

```sql
CREATE INDEX idx_articles_search_vector
ON articles
USING GIN (search_vector);
```

Search:

```sql
SELECT *
FROM articles
WHERE search_vector
      @@ plainto_tsquery('english', 'database transaction');
```

This avoids rebuilding the document vector during each search.

However, the search vector must remain synchronised with title and content.

---

# 🔄 19. Generated Columns and Search Vectors

PostgreSQL supports generated columns.

A generated column can derive a search vector from stored document fields.

Example:

```sql
CREATE TABLE knowledge_articles (
    article_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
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

Now the search vector is automatically generated when the relevant row is inserted or updated.

Create the index:

```sql
CREATE INDEX idx_knowledge_articles_search
ON knowledge_articles
USING GIN (search_vector);
```

### Important

Generated expressions have restrictions.

The functions used must be immutable.

The generated expression must not contain references to other rows or subqueries.

The generated column is automatically maintained by PostgreSQL.

---

# 🔍 20. Advanced Search Patterns

Let's understand additional search capabilities.

## 20.1 Prefix Matching

Suppose you want to search for words beginning with a particular lexeme prefix.

PostgreSQL TSQUERY supports prefix matching using `:*`.

Example:

```sql
SELECT to_tsquery(
    'english',
    'comput:*'
);
```

This searches for lexemes beginning with the specified prefix.

## 20.2 Phrase Search

```sql
SELECT *
FROM articles
WHERE search_vector
      @@ phraseto_tsquery(
          'english',
          'database transaction management'
      );
```

This searches for a phrase-like positional relationship.

## 20.3 Web-Style Search

```sql
SELECT *
FROM articles
WHERE search_vector
      @@ websearch_to_tsquery(
          'english',
          '"database transactions" OR concurrency -mysql'
      );
```

This supports a more user-friendly query style.

## 20.4 Search With Ranking and Highlighting

```sql
SELECT
    article_id,
    title,

    ts_rank(
        search_vector,
        websearch_to_tsquery(
            'english',
            'database concurrency'
        )
    ) AS relevance,

    ts_headline(
        'english',
        content,
        websearch_to_tsquery(
            'english',
            'database concurrency'
        )
    ) AS preview

FROM articles

WHERE search_vector
      @@ websearch_to_tsquery(
          'english',
          'database concurrency'
      )

ORDER BY relevance DESC;
```

This combines:

- Matching.
- Ranking.
- Highlighting.
- Sorting.

---

# 🌍 21. Multilingual Full-Text Search

Real applications may support users writing in different languages.

For example:

- English.
- Hindi.
- French.
- German.
- Spanish.

A single English text search configuration cannot provide correct linguistic processing for every language.

You must consider:

- Language detection.
- Appropriate dictionaries.
- Tokenisation.
- Stemming.
- Stop-word lists.
- Unicode behaviour.
- Mixed-language documents.

Example:

```sql
SELECT to_tsvector(
    'simple',
    'PostgreSQL database systems'
);
```

The `simple` configuration performs basic tokenisation without the language-specific stemming and stop-word processing of configurations such as English.

It can be useful when you want more literal lexeme handling.

For mixed-language content, a practical design may store the language alongside the document and choose an appropriate configuration.

Do not assume that every language has equally comprehensive built-in linguistic support.

---

# 🏢 22. Real Industry Case Study — Educational Knowledge Search

Imagine a learning platform containing:

- Programming lessons.
- Database tutorials.
- Operating-system notes.
- Algorithm explanations.
- Technical documentation.
- Interview preparation material.

Users search for:

```text
database concurrency
```

The system should:

1. Accept the query.
2. Convert it into TSQUERY.
3. Match documents.
4. Calculate relevance.
5. Rank results.
6. Highlight matching terms.
7. Return useful metadata.

### Architecture

```text
            LEARNER
               |
               v
          SEARCH BOX
               |
               v
       QUERY PROCESSING
               |
               v
           TSQUERY
               |
               v
        POSTGRESQL FTS
               |
         +-----+-----+
         |           |
         v           v
       GIN INDEX  MATCHING ROWS
         |           |
         +-----+-----+
               |
               v
         RANKING ENGINE
               |
               v
       HIGHLIGHTED RESULTS
               |
               v
          LEARNING UI
```

This is a practical use case for PostgreSQL Full-Text Search.

---

# 🧪 23. Complete Practical Project — DHritii Knowledge Search

Let's build a small search subsystem.

## Step 1 — Create the Table

```sql
CREATE TABLE knowledge_articles (
    article_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,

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

## Step 2 — Insert Learning Articles

```sql
INSERT INTO knowledge_articles (
    title,
    category,
    content
)
VALUES
(
    'Database Transactions',
    'DBMS',
    'Learn transaction management, ACID properties and concurrency control.'
),
(
    'PostgreSQL Indexing',
    'DBMS',
    'Understand B-tree indexes, GIN indexes and query optimisation.'
),
(
    'Operating System Processes',
    'Operating Systems',
    'Learn process scheduling, context switching and concurrency.'
),
(
    'Database Locking',
    'DBMS',
    'Understand row locks, deadlocks and transaction isolation.'
),
(
    'SQL Query Engineering',
    'DBMS',
    'Learn SQL expressions, joins, subqueries and analytical queries.'
);
```

## Step 3 — Create GIN Index

```sql
CREATE INDEX idx_knowledge_articles_fts
ON knowledge_articles
USING GIN (search_vector);
```

## Step 4 — Search Documents

```sql
SELECT
    article_id,
    title,
    category

FROM knowledge_articles

WHERE search_vector
      @@ websearch_to_tsquery(
          'english',
          'database concurrency'
      );
```

## Step 5 — Add Relevance Ranking

```sql
SELECT
    article_id,
    title,
    category,

    ts_rank(
        search_vector,
        websearch_to_tsquery(
            'english',
            'database concurrency'
        )
    ) AS relevance

FROM knowledge_articles

WHERE search_vector
      @@ websearch_to_tsquery(
          'english',
          'database concurrency'
      )

ORDER BY relevance DESC;
```

## Step 6 — Add Highlighting

```sql
SELECT
    title,

    ts_headline(
        'english',
        content,
        websearch_to_tsquery(
            'english',
            'database concurrency'
        ),
        'StartSel=<mark>, StopSel=</mark>'
    ) AS highlighted_content

FROM knowledge_articles

WHERE search_vector
      @@ websearch_to_tsquery(
          'english',
          'database concurrency'
      );
```

## Step 7 — Inspect Query Performance

```sql
EXPLAIN
SELECT *
FROM knowledge_articles
WHERE search_vector
      @@ plainto_tsquery(
          'english',
          'database transactions'
      );
```

Then test:

```sql
EXPLAIN ANALYZE
SELECT *
FROM knowledge_articles
WHERE search_vector
      @@ plainto_tsquery(
          'english',
          'database transactions'
      );
```

Remember:

- EXPLAIN shows the planned execution.
- EXPLAIN ANALYZE executes the query.
- Small tables may use sequential scans.
- Index use depends on statistics and estimated cost.

---

# ⚠️ 24. Common Mistakes and Engineering Warnings

| Mistake | Why it matters | Better approach |
|---|---|---|
| Treating FTS as substring search | They have different semantics | Select the correct search method |
| Using raw user input in to_tsquery | Special syntax can cause errors or unintended logic | Use plainto_tsquery or websearch_to_tsquery |
| Forgetting text search configuration | Linguistic processing changes | Choose configuration deliberately |
| Assuming stemming understands meaning | Stemming is not semantic search | Understand lexical matching limitations |
| Forgetting search-vector maintenance | Stored vectors can become stale if maintained manually | Use generated columns or reliable maintenance |
| Creating GIN indexes everywhere | Extra storage and write costs | Index real workloads |
| Assuming ranking is semantic relevance | Ranking is lexical | Use appropriate retrieval techniques |
| Ignoring multilingual requirements | One configuration cannot process every language correctly | Use language-aware design |
| Rendering highlighted content without escaping | Can introduce HTML injection risks | Escape and sanitise output |
| Expecting LIKE and FTS to match identical results | Their matching rules differ | Test expected search behaviour |

---

# 🎓 25. AKTU Examination Preparation

## Important Definitions

**1. Full-Text Search**

A database searching technique that processes text into searchable lexical representations and supports matching and ranking.

**2. Tokenisation**

The process of identifying tokens within input text.

**3. Lexeme**

A normalised searchable word representation.

**4. Stop Word**

A common word that may be removed during text processing because it contributes little to the intended search.

**5. Stemming**

A linguistic normalisation technique that reduces related word forms to a common stem.

**6. TSVECTOR**

A PostgreSQL data type that stores searchable lexemes with optional positional and weight information.

**7. TSQUERY**

A PostgreSQL data type representing a structured text search query.

**8. GIN**

Generalized Inverted Index, an index method suitable for efficient full-text search.

**9. Ranking**

A process that assigns scores to matching documents according to a relevance calculation.

**10. Text Search Configuration**

A configuration combining a parser and dictionary mappings to control text processing.

## Important Questions

1. Define Full-Text Search.
2. Differentiate LIKE and Full-Text Search.
3. Explain tokenisation and lexemes.
4. What are stop words?
5. Explain stemming.
6. Explain TSVECTOR.
7. Explain TSQUERY.
8. Explain the `@@` operator.
9. Differentiate to_tsquery and plainto_tsquery.
10. Explain phraseto_tsquery.
11. Explain websearch_to_tsquery.
12. Explain ts_rank and ts_rank_cd.
13. Explain weighted text search.
14. Explain ts_headline.
15. Explain text search configurations.
16. Explain GIN indexing for Full-Text Search.
17. Explain stored search vectors.
18. Explain generated TSVECTOR columns.
19. Explain multilingual full-text search.

---

# 🧠 26. GATE-Style Conceptual Questions

### Question 1

Which PostgreSQL type represents a searchable document?

**Answer:** TSVECTOR.

### Question 2

Which PostgreSQL type represents a text search query?

**Answer:** TSQUERY.

### Question 3

Which operator checks a TSVECTOR against a TSQUERY?

**Answer:** `@@`.

### Question 4

Which function converts plain text into an AND-style query?

**Answer:** plainto_tsquery().

### Question 5

Which function creates a phrase-oriented query?

**Answer:** phraseto_tsquery().

### Question 6

Which function supports a web-search-like query syntax?

**Answer:** websearch_to_tsquery().

### Question 7

Which index method is commonly used for PostgreSQL Full-Text Search?

**Answer:** GIN.

### Question 8

What is the purpose of ts_rank()?

**Answer:** To calculate a ranking score for matching documents.

### Question 9

What is the difference between token and lexeme?

**Answer:** A token is a recognised input unit, while a lexeme is its normalised searchable representation.

### Question 10

Does stemming provide semantic understanding?

**Answer:** No. Stemming performs linguistic normalisation, not semantic interpretation.

---

# 🏆 27. Independent Engineering Challenges

### Challenge A — Document Search

Create a table containing 1,000 educational documents and search them using TSVECTOR.

### Challenge B — Phrase Search

Build phrase queries for technical documentation.

### Challenge C — Ranking Engine

Rank results using ts_rank and ts_rank_cd and compare their behaviour.

### Challenge D — Weighted Search

Give article titles higher importance than article content.

### Challenge E — Highlighting

Create highlighted previews for matching search results.

### Challenge F — Search Indexing

Compare query plans before and after creating a GIN index.

### Challenge G — Search Configuration

Compare English and simple text-search configurations.

### Challenge H — Web-Style Search

Implement search using websearch_to_tsquery().

### Challenge I — Multilingual Search

Investigate how PostgreSQL configurations and dictionaries handle multiple languages.

### Challenge J — Knowledge Platform Search

Build a complete mini search subsystem with:

- Document insertion.
- Search-vector generation.
- GIN indexing.
- Query parsing.
- Matching.
- Ranking.
- Highlighting.
- Performance inspection.

---

# 🏁 28. Mastery Checklist

| Competency | Evidence |
|---|---|
| FTS fundamentals | Explain full-text search |
| Tokenisation | Understand token processing |
| Lexemes | Explain normalisation |
| Stop words | Understand dictionary filtering |
| Stemming | Explain word normalisation |
| TSVECTOR | Generate searchable document vectors |
| TSQUERY | Construct search queries |
| Matching | Use `@@` |
| Query construction | Use all four query functions |
| Ranking | Use ts_rank and ts_rank_cd |
| Weighting | Prioritise important fields |
| Highlighting | Generate relevant previews |
| Configuration | Inspect and select text search configurations |
| Indexing | Create GIN indexes |
| Generated columns | Maintain searchable representations |
| Multilingual search | Understand configuration limitations |
| Query performance | Inspect execution plans |

**Mastery standard:** You should be able to build a working PostgreSQL full-text search system that accepts ordinary user queries, processes documents, matches terms, ranks results, highlights matches and uses an appropriate index.

---

# 🔗 29. Knowledge Bridge — Next Module

We can now:

- Store relational data.
- Store JSON documents.
- Transform text.
- Search documents.
- Rank matching content.
- Build indexed search systems.

But what happens when our database becomes extremely large?

Imagine:

```text
100 MILLION ORDERS
500 MILLION EVENTS
2 BILLION TRANSACTIONS
```

Keeping every record in one enormous table may become difficult to manage.

We need another database engineering technique.

Meet partitioning.

## Next Module 32 — PostgreSQL Table Partitioning Fundamentals

Topics:

1. What is partitioning?
2. Why partition large tables?
3. Partitioning vs indexing.
4. Range partitioning.
5. List partitioning.
6. Hash partitioning.
7. Partition keys.
8. Partition pruning.
9. Partition constraints.
10. Partition creation.
11. Partition maintenance.
12. Partitioned indexes.
13. Partitioned tables and primary keys.
14. Data retention and archival.
15. Real-world event and transaction partitioning.

---

# ❤️ Final Engineering Thought

A beginner thinks searching means finding a matching word.

A database engineer understands that search involves:

- Text parsing.
- Linguistic normalisation.
- Query construction.
- Matching.
- Relevance calculation.
- Index design.
- Result presentation.
- Performance trade-offs.

And one final distinction to remember:

**Full-text search finds documents based on processed words. Semantic search attempts to find documents based on meaning and conceptual similarity.**

They are related retrieval techniques, but they are not the same thing.

Keep building. One day, your database won't just store your application's knowledge — it will help your application find it intelligently. 🚀
