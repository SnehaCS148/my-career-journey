# Module 25 — Graph Fundamentals, BFS & DFS 🌐

> **Stage V:** Graph Theory & Advanced Algorithms 🚀  
> **Primary Language:** C++20 💻  
> **Secondary Language:** Python 🐍  
> **Learning Level:** Absolute Beginner → Intermediate → Advanced 🧠  
> **Prerequisites:** Arrays, Linked Lists, Queues, Stacks, Recursion, Trees, Hashing and Disjoint Set Union.

---

# 🌟 0. Welcome to the World of Graphs

Imagine opening Google Maps. 📍

You see cities, roads, intersections and routes connecting different locations.

Now imagine opening Instagram. 📱

You see people connected through relationships.

Open your laptop and inspect a software project. 💻

You discover that one file depends on another, one library depends on several packages, and an application depends on multiple system components.

What is common between all these things?

**Relationships!** 🔗

These relationships can be represented using something called a **Graph**.

A graph is one of the most powerful mathematical structures in computer science because it allows us to model how objects connect with one another. 🧠

## 0.1 The Big Picture

Consider five cities:

```text
              DELHI
             /     \
            /       \
       AGRA -------- JAIPUR
          |            |
          |            |
       LUCKNOW ------ KANPUR
```

Imagine:

- Every city is a location.
- Every road is a connection.
- Every connection has a distance.

We can represent this using a graph.

```text
VERTICES = Cities

EDGES = Roads

WEIGHTS = Distances
```

Now we can ask questions:

- Can Delhi reach Kanpur?
- What is the shortest route from Delhi to Lucknow?
- How many separate groups of connected cities exist?
- Is there a cycle in the road network?
- Can we connect every city with minimum total road cost?

These are graph problems.

## 0.2 What Will We Build in This Module?

By the end, you should be able to:

1. Understand graph theory from its mathematical foundations.
2. Identify different types of graphs.
3. Represent graphs using different data structures.
4. Implement graphs using C++20.
5. Understand Breadth-First Search.
6. Understand Depth-First Search.
7. Find connected components.
8. Detect cycles.
9. Find shortest paths in unweighted graphs.
10. Check whether a graph is bipartite.
11. Solve grid-based graph problems.
12. Reconstruct paths.
13. Apply graph algorithms to real engineering problems.

---

# 🗺️ 1. Complete Module Roadmap

| Chapter | Topic | Primary Objective |
|---|---|---|
| 01 | Introduction to Graph Theory | Understand graph fundamentals |
| 02 | Types of Graphs | Identify graph classifications |
| 03 | Mathematical Foundations | Understand graph mathematics |
| 04 | Graph Representation | Learn different storage techniques |
| 05 | Graph Implementation in C++20 | Build reusable graph structures |
| 06 | Breadth-First Search | Understand level-based traversal |
| 07 | BFS Applications | Solve shortest-path and connectivity problems |
| 08 | Depth-First Search | Understand recursive and stack-based traversal |
| 09 | DFS Applications | Solve structural graph problems |
| 10 | Graph Connectivity | Identify connected components |
| 11 | Bipartite Graphs | Understand two-colouring |
| 12 | Graph Traversal Patterns | Learn reusable problem-solving techniques |
| 13 | Graph Algorithms Using STL | Apply modern C++ tools |
| 14 | Graph Complexity and Optimisation | Analyse performance |
| 15 | Graph Problem-Solving Patterns | Develop independent reasoning |
| 16 | Systems Engineering Applications | Connect theory with real systems |
| 17 | Correctness, Testing and Debugging | Build reliable implementations |
| 18 | Graph Laboratory and Engineering Challenge | Apply everything practically |

---

# 📖 CHAPTER 01 — Introduction to Graph Theory

## 1.1 What Is a Graph?

A graph is a non-linear data structure consisting of:

- Vertices.
- Edges.

Mathematically:

\[
G=(V,E)
\]

Where:

- \(G\) = Graph.
- \(V\) = Set of vertices.
- \(E\) = Set of edges.

Let's understand this using a simple example.

```text
       A -------- B
       |          |
       |          |
       C -------- D
```

Here:

\[
V=\{A,B,C,D\}
\]

\[
E=\{(A,B),(A,C),(B,D),(C,D)\}
\]

There are four vertices and four edges.

Therefore:

\[
|V|=4
\]

\[
|E|=4
\]

The notation \(|V|\) means the number of elements in V.

Similarly, \(|E|\) means the number of edges.

## 1.2 Why Is a Graph Called Non-Linear?

Consider an array:

```text
10 → 20 → 30 → 40
```

The elements follow a sequential arrangement.

A tree introduces a hierarchical arrangement:

```text
          10
         /  \
       20    30
      /  \
     40  50
```

But graphs allow much more flexible connections.

```text
       A ------- B
       |\       /|
       | \     / |
       |  \   /  |
       C ------- D
          \   /
            E
```

A vertex can connect to multiple other vertices.

There is no requirement that the structure must form a straight sequence or a hierarchy.

That is why graphs are called non-linear data structures.

## 1.3 Real-World Graph Visualisation

| Real-World System | Vertices | Edges |
|---|---|---|
| Road Network | Cities | Roads |
| Social Network | People | Relationships |
| Computer Network | Devices | Connections |
| Website | Web Pages | Hyperlinks |
| University | Courses | Prerequisites |
| Software Project | Files | Dependencies |
| Airline Network | Airports | Flights |
| Navigation System | Locations | Routes |

The same mathematical structure can represent completely different real-world systems.

## 1.4 Important Graph Terminology

Let's understand the vocabulary before writing algorithms.

### Vertex

A vertex is an individual point in a graph.

Also called a node.

```text
       A ------- B
```

A and B are vertices.

### Edge

An edge represents a connection between two vertices.

```text
       A -------- B
             ↑
           Edge
```

### Adjacent Vertices

Two vertices are adjacent if an edge directly connects them.

In:

```text
       A ------- B
```

A and B are adjacent.

But in:

```text
       A ------- B ------- C
```

A and C are not directly adjacent.

### Incident Edge

An edge is incident on a vertex if that edge touches the vertex.

For edge (A,B), the edge is incident on both A and B.

### Degree

The degree of a vertex in an undirected graph is the number of edges incident on it.

Example:

```text
            B
            |
       C ---A--- D
            |
            E
```

Vertex A has four incident edges.

Therefore:

\[
deg(A)=4
\]

Vertex B has:

\[
deg(B)=1
\]

### Isolated Vertex

A vertex with degree zero.

```text
A       B ------- C
```

A is isolated.

\[
deg(A)=0
\]

### Pendant Vertex

A vertex with degree one.

```text
A ------- B ------- C
```

A and C are pendant vertices.

### Path

A path is a sequence of vertices connected by edges.

```text
A → B → C → D
```

This is a path from A to D.

### Cycle

A cycle is a path that starts and ends at the same vertex without repeating other vertices in a simple cycle.

```text
       A ------- B
       |         |
       |         |
       D ------- C
```

One cycle is:

\[
A\rightarrow B\rightarrow C\rightarrow D\rightarrow A
\]

### Connected Graph

An undirected graph is connected if every pair of vertices has a path between them.

### Disconnected Graph

A graph is disconnected if at least one pair of vertices has no path connecting them.

```text
A ------- B       C ------- D
```

There are two separate connected components.

## 1.5 Walk, Trail and Path

These terms are often confused.

| Term | Meaning |
|---|---|
| Walk | Vertices and edges may repeat |
| Trail | Edges cannot repeat |
| Path | Vertices cannot repeat in a simple path |

Example:

```text
A → B → C → B → D
```

This is a walk, but not a simple path because B repeats.

Understanding these differences is important in graph theory.

---

# 📖 CHAPTER 02 — Types of Graphs

Not every graph behaves in the same way.

Different graph types represent different relationships.

## 2.1 Undirected Graph

An undirected graph has edges without a direction.

```text
A -------- B
```

This means:

- A is connected to B.
- B is connected to A.

Mathematically:

\[
(A,B)=(B,A)
\]

Example: A conventional two-way road.

## 2.2 Directed Graph

A directed graph has edges with directions.

```text
A --------> B
```

This means A points to B.

It does not automatically mean B points to A.

Mathematical representation:

\[
(A,B)\neq(B,A)
\]

Example:

- Following a user on a social platform.
- A one-way road.
- A directed dependency.

## 2.3 Weighted Graph

A weighted graph assigns a numerical value to edges.

```text
       A
      / \
   10/   \20
    /     \
   B-------C
      15
```

The edge weights are:

\[
w(A,B)=10
\]

\[
w(A,C)=20
\]

\[
w(B,C)=15
\]

Weights may represent:

- Distance.
- Cost.
- Time.
- Network latency.
- Capacity.

## 2.4 Unweighted Graph

An unweighted graph does not explicitly assign numerical weights to its edges.

```text
A ------- B ------- C
```

For shortest-path purposes, every edge is usually treated as having equal cost, commonly 1.

## 2.5 Simple Graph

A simple graph:

- Does not contain self-loops.
- Does not contain parallel edges.

A self-loop connects a vertex to itself.

```text
    A
   ↺
```

Parallel edges are multiple distinct edges joining the same pair of vertices.

## 2.6 Multigraph

A multigraph allows multiple edges between the same pair of vertices.

```text
      =====
A ----------- B
      =====
```

The exact treatment of loops varies across graph definitions and conventions.

## 2.7 Complete Graph

A complete undirected simple graph contains an edge between every pair of distinct vertices.

Notation:

\[
K_n
\]

For a complete graph with n vertices:

\[
E=\frac{n(n-1)}{2}
\]

Example:

```text
       A
      /|\
     / | \
    B--|--C
     \ | /
      \|/
       D
```

Every vertex is connected to every other vertex.

## 2.8 Null Graph

A null graph has vertices but no edges.

```text
A       B       C       D
```

Every vertex is isolated.

## 2.9 Regular Graph

An undirected graph is regular if every vertex has the same degree.

For a k-regular graph:

\[
deg(v)=k
\]

for every vertex v.

Example: A cycle with four vertices is 2-regular.

```text
A ------- B
|         |
|         |
D ------- C
```

Every vertex has degree 2.

## 2.10 Bipartite Graph

A graph is bipartite if its vertices can be divided into two disjoint sets such that every edge connects a vertex from one set to a vertex in the other.

```text
Set U              Set V

  A ------------- X
  |               |
  B ------------- Y
  |               |
  C ------------- Z
```

No edge connects two vertices inside the same set.

We will study this properly in Chapter 11.

## 2.11 Cyclic and Acyclic Graphs

A cyclic graph contains at least one cycle.

An acyclic graph contains no cycles.

A directed acyclic graph is called a DAG.

DAGs become especially important in Module 26.

## 2.12 Sparse and Dense Graphs

A sparse graph has relatively few edges compared with the maximum possible number of edges.

A dense graph has a relatively large number of edges.

For an undirected simple graph:

\[
E_{max}=\frac{V(V-1)}{2}
\]

This distinction matters when choosing a graph representation.

---

# 📖 CHAPTER 03 — Mathematical Foundations of Graphs

Now we move from visual intuition to mathematical reasoning.

## 3.1 Order and Size of a Graph

The order of a graph is its number of vertices.

\[
Order(G)=|V|
\]

The size of a graph is its number of edges.

\[
Size(G)=|E|
\]

For a graph with:

```text
A ------- B
|         |
|         |
C ------- D
```

We have:

\[
Order(G)=4
\]

\[
Size(G)=4
\]

## 3.2 Degree of a Vertex

For an undirected graph:

\[
deg(v)=\text{Number of incident edges}
\]

Example:

```text
       B
       |
C -----A----- D
       |
       E
```

\[
deg(A)=4
\]

\[
deg(B)=1
\]

## 3.3 Handshaking Lemma

This is a very important graph theory result.

For every finite undirected graph:

\[
\boxed{\sum_{v\in V}deg(v)=2E}
\]

Why?

Every ordinary undirected edge connects two vertices.

Therefore, every edge contributes 1 to the degree of each endpoint.

Total contribution per edge:

\[
1+1=2
\]

For E edges:

\[
\sum deg(v)=2E
\]

### Worked Example

Consider:

```text
A ------- B
|         |
|         |
C ------- D
```

Degrees:

```text
deg(A) = 2
deg(B) = 2
deg(C) = 2
deg(D) = 2
```

Sum:

\[
2+2+2+2=8
\]

Number of edges:

\[
E=4
\]

Therefore:

\[
2E=2(4)=8
\]

Both sides are equal.

## 3.4 Important Result — Number of Odd-Degree Vertices

In every finite undirected graph, the number of vertices with odd degree is even.

This follows from the Handshaking Lemma because:

\[
\sum deg(v)=2E
\]

The right-hand side is even.

A sum can be even only when it contains an even number of odd terms.

This is a common mathematical reasoning question.

## 3.5 Maximum Edges in an Undirected Simple Graph

Suppose every vertex can connect to every other distinct vertex.

For the first vertex, there are:

\[
n-1
\]

possible connections.

For the second vertex, there are:

\[
n-2
\]

new connections.

Continue:

\[
E_{max}=(n-1)+(n-2)+\cdots+1
\]

Using the arithmetic series formula:

\[
E_{max}=\frac{n(n-1)}{2}
\]

## 3.6 Maximum Edges in a Directed Simple Graph

Every ordered pair of distinct vertices can have a directed edge.

Therefore:

\[
\boxed{E_{max}=n(n-1)}
\]

This assumes no self-loops and no parallel edges.

## 3.7 In-Degree and Out-Degree

For directed graphs, edges have directions.

```text
A ------> B
C ------> B
B ------> D
```

### In-Degree

The number of edges entering a vertex.

\[
indegree(B)=2
\]

### Out-Degree

The number of edges leaving a vertex.

\[
outdegree(B)=1
\]

For a directed graph:

\[
\sum indegree(v)=E
\]

\[
\sum outdegree(v)=E
\]

Therefore:

\[
\sum indegree(v)=\sum outdegree(v)
\]

## 3.8 Trees as Special Graphs

A tree is a connected, undirected, acyclic graph.

For a tree with V vertices:

\[
\boxed{E=V-1}
\]

Important properties:

- Every pair of vertices has exactly one simple path between them.
- Removing any edge disconnects the tree.
- Adding any new edge creates a cycle.

This connects directly to Module 20.

## 3.9 Important Mathematical Summary

| Concept | Formula |
|---|---|
| Undirected Handshaking Lemma | \(\sum deg(v)=2E\) |
| Directed In-Degree Sum | \(\sum indegree(v)=E\) |
| Directed Out-Degree Sum | \(\sum outdegree(v)=E\) |
| Maximum Undirected Simple Edges | \(V(V-1)/2\) |
| Maximum Directed Simple Edges | \(V(V-1)\) |
| Edges in a Tree | \(V-1\) |

---

# 📖 CHAPTER 04 — Graph Representation

A graph is a mathematical structure.

But a computer needs an actual memory representation.

We need to decide how to store vertices and edges.

There are three fundamental approaches:

1. Adjacency Matrix.
2. Adjacency List.
3. Edge List.

## 4.1 Adjacency Matrix

An adjacency matrix uses a two-dimensional array.

Consider:

```text
A ------- B
|         |
|         |
C ------- D
```

Vertices:

```text
A, B, C, D
```

Matrix:

|   | A | B | C | D |
|---|---:|---:|---:|---:|
| A | 0 | 1 | 1 | 0 |
| B | 1 | 0 | 0 | 1 |
| C | 1 | 0 | 0 | 1 |
| D | 0 | 1 | 1 | 0 |

Here:

- 1 means an edge exists.
- 0 means no edge exists.

### How Does It Work?

Suppose we want to check whether A and B are connected.

We check:

```cpp
matrix[A][B]
```

If the value is 1, an edge exists.

If the value is 0, it does not.

### C++ Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {

    int V = 4;

    vector<vector<int>> matrix(
        V,
        vector<int>(V, 0)
    );

    // Add undirected edges.

    matrix[0][1] = 1;
    matrix[1][0] = 1;

    matrix[0][2] = 1;
    matrix[2][0] = 1;

    matrix[1][3] = 1;
    matrix[3][1] = 1;

    matrix[2][3] = 1;
    matrix[3][2] = 1;

    for (int i = 0; i < V; i++) {

        for (int j = 0; j < V; j++) {

            cout << matrix[i][j] << " ";
        }

        cout << '\n';
    }

    return 0;
}
```

Output:

```text
0 1 1 0
1 0 0 1
1 0 0 1
0 1 1 0
```

### Complexity

| Operation | Complexity |
|---|---|
| Storage | O(V²) |
| Check Edge | O(1) |
| Add Edge | O(1) |
| Iterate Neighbours | O(V) |

### When Should We Use It?

Use adjacency matrices when:

- The graph is dense.
- Fast edge-existence checks are important.
- The number of vertices is relatively small.
- Matrix-based graph algorithms are being used.

## 4.2 Adjacency List

An adjacency list stores the neighbours of each vertex.

Consider:

```text
A ------- B
|         |
|         |
C ------- D
```

Its adjacency list:

```text
A → B, C

B → A, D

C → A, D

D → B, C
```

Each vertex stores a list of its adjacent vertices.

### C++ Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {

    int V = 4;

    vector<vector<int>> adj(V);

    // Add undirected edges.

    adj[0].push_back(1);
    adj[1].push_back(0);

    adj[0].push_back(2);
    adj[2].push_back(0);

    adj[1].push_back(3);
    adj[3].push_back(1);

    adj[2].push_back(3);
    adj[3].push_back(2);

    for (int i = 0; i < V; i++) {

        cout << i << " : ";

        for (int neighbour : adj[i]) {

            cout << neighbour << " ";
        }

        cout << '\n';
    }

    return 0;
}
```

Output:

```text
0 : 1 2
1 : 0 3
2 : 0 3
3 : 1 2
```

### Complexity

For a graph with V vertices and E edges:

| Operation | Complexity |
|---|---|
| Storage | O(V + E) |
| Check Edge | O(deg(v)) |
| Add Edge | O(1) amortised |
| Iterate Neighbours | O(deg(v)) |

For a simple undirected graph, each edge appears in two adjacency lists.

## 4.3 Edge List

An edge list stores every edge as a pair of vertices.

Example:

```text
Edges:

(0,1)
(0,2)
(1,3)
(2,3)
```

C++:

```cpp
vector<pair<int, int>> edges = {
    {0, 1},
    {0, 2},
    {1, 3},
    {2, 3}
};
```

For weighted graphs:

```cpp
vector<tuple<int, int, int>> edges = {
    {0, 1, 10},
    {0, 2, 20},
    {1, 3, 15}
};
```

Each tuple contains:

```text
(source, destination, weight)
```

### Complexity

Storage:

\[
O(E)
\]

Checking whether a particular edge exists generally requires:

\[
O(E)
\]

unless additional indexing is maintained.

## 4.4 Representation Comparison

| Feature | Matrix | List | Edge List |
|---|---|---|---|
| Storage | O(V²) | O(V+E) | O(E) |
| Edge Lookup | O(1) | O(deg(v)) | O(E) |
| Neighbour Traversal | O(V) | O(deg(v)) | O(E) |
| Best For | Dense graphs | Sparse graphs | Edge processing |
| BFS/DFS | O(V²) | O(V+E) | Usually less convenient |

### Engineering Insight

For most large sparse graph problems, adjacency lists are a natural default.

For dense graphs, adjacency matrices can be appropriate.

For Kruskal's algorithm, an edge list is particularly convenient because edges must be sorted.

---

# 📖 CHAPTER 05 — Graph Implementation in C++20

Let's build a reusable graph structure.

## 5.1 Basic Graph Class

```cpp
#include <iostream>
#include <vector>
using namespace std;

class Graph {

private:

    int V;

    vector<vector<int>> adj;

public:

    Graph(int vertices)
        : V(vertices),
          adj(vertices) {}

    void addEdge(int u, int v) {

        if (u < 0 || u >= V ||
            v < 0 || v >= V) {

            throw out_of_range("Invalid vertex");
        }

        adj[u].push_back(v);

        adj[v].push_back(u);
    }

    void display() const {

        for (int i = 0; i < V; i++) {

            cout << i << " : ";

            for (int neighbour : adj[i]) {

                cout << neighbour << " ";
            }

            cout << '\n';
        }
    }

    const vector<vector<int>>&
    getAdjacencyList() const {

        return adj;
    }
};

int main() {

    Graph graph(5);

    graph.addEdge(0, 1);

    graph.addEdge(0, 2);

    graph.addEdge(1, 3);

    graph.addEdge(2, 4);

    graph.display();

    return 0;
}
```

Output:

```text
0 : 1 2
1 : 0 3
2 : 0 4
3 : 1
4 : 2
```

This implementation assumes an undirected graph.

## 5.2 Directed Graph Implementation

For a directed graph, add only one direction.

```cpp
void addDirectedEdge(int u, int v) {

    adj[u].push_back(v);
}
```

If we add:

```cpp
addDirectedEdge(0, 1);
```

We get:

```text
0 → 1
```

We do not automatically add:

```text
1 → 0
```

## 5.3 Weighted Graph Implementation

A weighted adjacency list can store pairs.

```cpp
vector<vector<pair<int, int>>> adj;
```

Each pair represents:

```text
(neighbour, weight)
```

Example:

```cpp
adj[0].push_back({1, 10});
```

This means:

```text
Vertex 0 → Vertex 1
Weight = 10
```

For an undirected weighted graph, insert both directions.

## 5.4 Important Implementation Considerations

- Use `vector` for dynamically sized adjacency lists.
- Validate vertex indices when input is not guaranteed valid.
- Use `long long` for large path distances and accumulated weights.
- Decide whether duplicate edges are permitted.
- Store graph direction explicitly.
- Avoid accidentally adding reverse edges to directed graphs.
- Consider recursion depth for DFS on large graphs.

---

# 📖 CHAPTER 06 — Breadth-First Search (BFS)

Now we arrive at our first major traversal algorithm. 🚀

## 6.1 What Is Graph Traversal?

Traversal means visiting vertices in a systematic order.

Imagine a school with multiple classrooms connected through corridors.

You want to explore every classroom.

You need a strategy.

One strategy is to visit all nearby classrooms first, then move farther away.

That is the intuition behind BFS.

## 6.2 What Is Breadth-First Search?

Breadth-First Search explores a graph level by level.

It visits the starting vertex first, then its immediate neighbours, then their undiscovered neighbours, and so on.

BFS uses a:

**Queue — First In, First Out (FIFO).**

Remember Module 12?

Our Queue is coming back with a job. 😭

## 6.3 Visual Understanding

Consider:

```text
             0
           /   \
          1     2
         / \     \
        3   4     5
```

Start BFS from vertex 0.

### Level 0

```text
0
```

### Level 1

```text
1, 2
```

### Level 2

```text
3, 4, 5
```

Traversal:

```text
0 → 1 → 2 → 3 → 4 → 5
```

This assumes neighbours are processed in the displayed order.

BFS traversal order can change depending on adjacency-list ordering.

## 6.4 Why Does BFS Use a Queue?

A queue processes elements in the order they arrive.

Suppose:

```text
Queue = [0]
```

Remove 0.

Add its neighbours:

```text
Queue = [1, 2]
```

Remove 1.

Add its undiscovered neighbours:

```text
Queue = [2, 3, 4]
```

Remove 2.

Add its undiscovered neighbours:

```text
Queue = [3, 4, 5]
```

The queue naturally preserves level-by-level processing.

## 6.5 Visited Array

We need to avoid visiting the same vertex repeatedly.

Consider a cycle:

```text
A ------- B
|         |
|         |
D ------- C
```

A can reach B and D.

B can reach C.

D can also reach C.

Without a visited mechanism, C may be processed more than once.

We maintain:

```cpp
vector<bool> visited(V, false);
```

When a vertex is discovered:

```cpp
visited[v] = true;
```

Important:

Mark a vertex visited when it is enqueued, not after it is dequeued.

This prevents duplicate queue insertions.

## 6.6 BFS Algorithm

```text
BFS(start):

1. Create an empty queue.
2. Mark start as visited.
3. Push start into queue.

4. While queue is not empty:

      a. Remove front vertex.
      b. Process that vertex.
      c. Visit every undiscovered neighbour.
      d. Mark each discovered neighbour visited.
      e. Push each neighbour into queue.
```

## 6.7 Complete C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
using namespace std;

void BFS(
    int start,
    const vector<vector<int>>& adj
) {

    int V = static_cast<int>(adj.size());

    vector<bool> visited(V, false);

    queue<int> q;

    visited[start] = true;

    q.push(start);

    while (!q.empty()) {

        int node = q.front();

        q.pop();

        cout << node << " ";

        for (int neighbour : adj[node]) {

            if (!visited[neighbour]) {

                visited[neighbour] = true;

                q.push(neighbour);
            }
        }
    }
}

int main() {

    vector<vector<int>> adj = {

        {1, 2},
        {0, 3, 4},
        {0, 5},
        {1},
        {1},
        {2}
    };

    BFS(0, adj);

    return 0;
}
```

Output:

```text
0 1 2 3 4 5
```

## 6.8 Detailed Dry Run

Initial graph:

```text
             0
           /   \
          1     2
         / \     \
        3   4     5
```

Initial state:

```text
Queue   = [0]

Visited = {0}
```

| Step | Removed | Newly Discovered | Queue |
|---|---|---|---|
| 1 | 0 | 1, 2 | [1, 2] |
| 2 | 1 | 3, 4 | [2, 3, 4] |
| 3 | 2 | 5 | [3, 4, 5] |
| 4 | 3 | None | [4, 5] |
| 5 | 4 | None | [5] |
| 6 | 5 | None | [] |

Traversal:

```text
0 → 1 → 2 → 3 → 4 → 5
```

## 6.9 BFS Complexity

Using an adjacency list:

\[
\boxed{O(V+E)}
\]

Why?

- Every vertex is discovered at most once.
- Every adjacency-list entry is examined once.

For an undirected graph, each edge appears in two adjacency lists, which is still O(E).

Auxiliary space:

\[
O(V)
\]

This includes the visited array and queue.

The adjacency list itself requires:

\[
O(V+E)
\]

storage.

## 6.10 Important BFS Properties

- BFS explores vertices by increasing unweighted distance from the source.
- BFS finds shortest paths in an unweighted graph.
- BFS can process disconnected graphs by starting a new traversal for each unvisited vertex.
- BFS requires a visited-state mechanism in general graph traversal.

---

# 📖 CHAPTER 07 — BFS Applications

BFS is more than a traversal algorithm.

It is a powerful problem-solving technique.

## 7.1 Shortest Path in an Unweighted Graph

Suppose:

```text
       0 ------- 1
       |         |
       |         |
       2 ------- 3
                  \
                   4
```

We want the shortest path from 0 to 4.

Because every edge has equal cost, BFS can find a path with the minimum number of edges.

One shortest path:

```text
0 → 1 → 3 → 4
```

Number of edges:

\[
3
\]

Another possible path may exist depending on the graph structure.

BFS guarantees minimum edge count.

## 7.2 Distance Array

We can maintain:

```cpp
vector<int> dist(V, -1);
```

Initially:

```text
dist = [-1, -1, -1, -1, -1]
```

The value -1 means not reached.

For the source:

```cpp
dist[start] = 0;
```

When discovering a neighbour:

```cpp
dist[neighbour] = dist[node] + 1;
```

This records the minimum number of edges from the source.

## 7.3 C++ Shortest-Path Implementation

```cpp
vector<int> shortestDistances(
    int start,
    const vector<vector<int>>& adj
) {

    int V = static_cast<int>(adj.size());

    vector<int> dist(V, -1);

    queue<int> q;

    dist[start] = 0;

    q.push(start);

    while (!q.empty()) {

        int node = q.front();

        q.pop();

        for (int neighbour : adj[node]) {

            if (dist[neighbour] == -1) {

                dist[neighbour] = dist[node] + 1;

                q.push(neighbour);
            }
        }
    }

    return dist;
}
```

## 7.4 Path Reconstruction

Sometimes we need the actual route, not only its distance.

Maintain:

```cpp
vector<int> parent(V, -1);
```

When discovering a neighbour:

```cpp
parent[neighbour] = node;
```

This stores how we reached that vertex.

To reconstruct the route, move backwards from the destination.

Example:

```text
Destination = 4

parent[4] = 3
parent[3] = 1
parent[1] = 0
parent[0] = -1
```

Reverse the collected sequence:

```text
0 → 1 → 3 → 4
```

### Complete Path Reconstruction Function

```cpp
#include <algorithm>

vector<int> reconstructPath(
    int start,
    int destination,
    const vector<int>& parent
) {

    vector<int> path;

    int current = destination;

    while (current != -1) {

        path.push_back(current);

        if (current == start) {
            break;
        }

        current = parent[current];
    }

    if (path.back() != start) {
        return {};
    }

    reverse(path.begin(), path.end());

    return path;
}
```

## 7.5 Multi-Source BFS

Ordinary BFS begins from one source.

Multi-source BFS begins from several sources simultaneously.

Imagine several emergency centres spreading information through a city.

We place all starting centres into the queue with distance zero.

Then BFS expands from all of them.

This can calculate the minimum distance from any source.

Applications:

- Nearest hospital.
- Nearest service centre.
- Multi-source grid problems.
- Fire-spread simulations.
- Infection-spread modelling.

## 7.6 Grid BFS

A grid can also be represented as a graph.

Example:

```text
S . .
# # .
. . E
```

Where:

- S = Start.
- E = End.
- . = Open cell.
- # = Blocked cell.

Every open cell is a vertex.

Movement between valid neighbouring cells represents an edge.

A cell usually has up to four neighbours:

```text
          UP
           |
LEFT ---- CELL ---- RIGHT
           |
         DOWN
```

BFS can find the shortest path in an unweighted grid.

## 7.7 State-Space BFS

Sometimes a vertex represents more than a physical location.

It may represent a complete state.

Example:

```text
(position, remaining_energy)
```

Or:

```text
(position, key_mask)
```

Two states at the same location may be different because their other properties differ.

This idea appears frequently in advanced graph and interview problems.

---

# 📖 CHAPTER 08 — Depth-First Search (DFS)

Now meet BFS's close relative.

DFS. 😭

## 8.1 What Is Depth-First Search?

Depth-First Search explores as far as possible along one branch before returning to explore another branch.

Think of exploring a maze.

You enter a corridor.

Keep moving forward.

If you reach a dead end, return to the previous intersection and try another path.

That is DFS.

## 8.2 Visual Example

```text
             0
           /   \
          1     2
         / \     \
        3   4     5
```

Starting from 0, one possible DFS order is:

```text
0 → 1 → 3 → 4 → 2 → 5
```

The exact traversal order depends on neighbour ordering.

## 8.3 Why Does DFS Use a Stack?

A stack follows:

**Last In, First Out (LIFO).**

The most recently discovered vertex is processed first.

DFS can be implemented using:

1. Recursion.
2. An explicit stack.

Recursion uses the program's call stack.

## 8.4 Recursive DFS

```cpp
void DFS(
    int node,
    const vector<vector<int>>& adj,
    vector<bool>& visited
) {

    visited[node] = true;

    cout << node << " ";

    for (int neighbour : adj[node]) {

        if (!visited[neighbour]) {

            DFS(neighbour, adj, visited);
        }
    }
}
```

Call:

```cpp
vector<bool> visited(V, false);

DFS(0, adj, visited);
```

## 8.5 Understanding Recursion

Consider:

```text
0 → 1 → 3
```

The function calls:

```text
DFS(0)
  DFS(1)
    DFS(3)
```

When vertex 3 has no undiscovered neighbours, its function returns.

Then execution returns to vertex 1.

Vertex 1 continues exploring its remaining neighbours.

This is called backtracking through the recursive call stack.

## 8.6 Complete C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

void DFS(
    int node,
    const vector<vector<int>>& adj,
    vector<bool>& visited
) {

    visited[node] = true;

    cout << node << " ";

    for (int neighbour : adj[node]) {

        if (!visited[neighbour]) {

            DFS(neighbour, adj, visited);
        }
    }
}

int main() {

    vector<vector<int>> adj = {

        {1, 2},
        {0, 3, 4},
        {0, 5},
        {1},
        {1},
        {2}
    };

    vector<bool> visited(adj.size(), false);

    DFS(0, adj, visited);

    return 0;
}
```

One possible output:

```text
0 1 3 4 2 5
```

## 8.7 Iterative DFS

Recursive DFS may cause stack overflow for very deep graphs.

We can implement DFS using an explicit stack.

```cpp
#include <iostream>
#include <vector>
#include <stack>
using namespace std;

void iterativeDFS(
    int start,
    const vector<vector<int>>& adj
) {

    int V = static_cast<int>(adj.size());

    vector<bool> visited(V, false);

    stack<int> st;

    st.push(start);

    while (!st.empty()) {

        int node = st.top();

        st.pop();

        if (visited[node]) {
            continue;
        }

        visited[node] = true;

        cout << node << " ";

        for (int i = static_cast<int>(adj[node].size()) - 1;
             i >= 0;
             i--) {

            int neighbour = adj[node][i];

            if (!visited[neighbour]) {

                st.push(neighbour);
            }
        }
    }
}
```

The reverse neighbour insertion helps preserve an expected visitation order similar to recursive DFS when the adjacency list is processed from left to right.

## 8.8 DFS Complexity

Using an adjacency list:

\[
\boxed{O(V+E)}
\]

Auxiliary space:

\[
O(V)
\]

This includes visited storage and the recursion stack or explicit stack.

For a recursive implementation, the maximum recursion depth can be O(V).

---

# 📖 CHAPTER 09 — DFS Applications

DFS is especially useful when we need to explore graph structure.

## 9.1 Connected Component Discovery

Consider:

```text
A ------- B       D ------- E
          |
          C

F
```

Starting DFS from A visits:

```text
A, B, C
```

Starting DFS from D visits:

```text
D, E
```

Starting DFS from F visits:

```text
F
```

Therefore, there are three connected components.

## 9.2 Cycle Detection in an Undirected Graph

Consider:

```text
A ------- B
|         |
|         |
D ------- C
```

There is a cycle.

During DFS, if we encounter an already visited neighbour that is not the current vertex's parent, we have found a cycle.

Why exclude the parent?

Because in an undirected graph, every edge appears in both directions.

When we move from A to B, B will naturally see A as visited.

That does not mean a cycle exists.

### C++ Implementation

```cpp
bool hasCycleUndirected(
    int node,
    int parent,
    const vector<vector<int>>& adj,
    vector<bool>& visited
) {

    visited[node] = true;

    for (int neighbour : adj[node]) {

        if (!visited[neighbour]) {

            if (hasCycleUndirected(
                neighbour,
                node,
                adj,
                visited
            )) {

                return true;
            }
        }
        else if (neighbour != parent) {

            return true;
        }
    }

    return false;
}
```

For a complete graph check, call DFS from every unvisited vertex.

This implementation assumes a simple undirected graph; self-loops and parallel edges require careful handling under multigraph semantics.

## 9.3 Cycle Detection in a Directed Graph

For directed graphs, we need a different technique.

Maintain three states:

```text
0 = Unvisited
1 = Currently in DFS path
2 = Fully processed
```

If we encounter a vertex with state 1, we have found a back edge and therefore a directed cycle.

### C++ Implementation

```cpp
bool hasCycleDirected(
    int node,
    const vector<vector<int>>& adj,
    vector<int>& state
) {

    state[node] = 1;

    for (int neighbour : adj[node]) {

        if (state[neighbour] == 1) {
            return true;
        }

        if (state[neighbour] == 0) {

            if (hasCycleDirected(
                neighbour,
                adj,
                state
            )) {

                return true;
            }
        }
    }

    state[node] = 2;

    return false;
}
```

To test the entire graph, start DFS from every vertex still in state 0.

## 9.4 Flood Fill

Flood Fill is a graph traversal application.

Imagine a paint application.

You click a pixel, and every connected pixel with the same colour gets replaced.

Each pixel is a vertex.

Adjacent pixels are connected.

DFS or BFS explores the region.

## 9.5 Maze Exploration

DFS can explore paths in a maze.

It is useful when we want to:

- Determine whether a path exists.
- Explore all reachable cells.
- Identify dead ends.
- Backtrack when a route fails.

However, DFS does not generally guarantee the shortest path.

For an unweighted maze, BFS is the standard choice when shortest distance is required.

---

# 📖 CHAPTER 10 — Graph Connectivity

## 10.1 What Is Connectivity?

Connectivity describes whether vertices can reach one another through graph edges.

Consider:

```text
A ------- B

C ------- D ------- E

F
```

The graph has three connected components:

```text
Component 1 = {A, B}

Component 2 = {C, D, E}

Component 3 = {F}
```

## 10.2 Connected Components

A connected component of an undirected graph is a maximal connected subgraph.

Maximal means that we cannot add another vertex from the original graph while preserving the component's connectivity.

## 10.3 Counting Components Using DFS

Algorithm:

```text
components = 0

For every vertex:

    If not visited:

        components++

        DFS(vertex)
```

Each new DFS traversal discovers one previously undiscovered component.

### C++ Implementation

```cpp
int countComponents(
    const vector<vector<int>>& adj
) {

    int V = static_cast<int>(adj.size());

    vector<bool> visited(V, false);

    int components = 0;

    for (int i = 0; i < V; i++) {

        if (!visited[i]) {

            components++;

            DFS(i, adj, visited);
        }
    }

    return components;
}
```

For this function, use a DFS version that does not print vertices.

## 10.4 Strong Connectivity

In a directed graph, strong connectivity means every vertex can reach every other vertex by following directed edges.

Example:

```text
A → B
↑   ↓
C ←
```

Every vertex can reach the others.

## 10.5 Weak Connectivity

A directed graph is weakly connected if replacing its directed edges with undirected edges produces a connected graph.

## 10.6 Important Difference

| Property | Meaning |
|---|---|
| Undirected Connected | Every pair has a path |
| Strongly Connected | Every ordered pair has a directed path |
| Weakly Connected | Connected after ignoring edge directions |

Strongly connected component algorithms are studied in Module 26.

---

# 📖 CHAPTER 11 — Bipartite Graphs

## 11.1 What Is a Bipartite Graph?

A graph is bipartite if its vertices can be separated into two sets such that no edge connects two vertices belonging to the same set.

Think of a university matching system. 🎓

One set contains students.

Another set contains projects.

A student can connect to a project, but a student is not connected directly to another student in this matching graph.

```text
STUDENTS          PROJECTS

   S1 ------------- P1
    |                |
   S2 ------------- P2
    |                |
   S3 ------------- P3
```

This is a bipartite structure.

## 11.2 Two-Colouring Interpretation

We can assign two colours:

```text
Colour 0 = Red

Colour 1 = Blue
```

Every edge must connect vertices with different colours.

Example:

```text
Red -------- Blue
 |             |
Blue -------- Red
```

If we cannot colour the graph using two colours without violating an edge constraint, the graph is not bipartite.

## 11.3 Important Mathematical Property

An undirected graph is bipartite if and only if it contains no odd-length cycle.

Examples:

- A triangle has a cycle of length 3, so it is not bipartite.
- A square has a cycle of length 4 and is bipartite.
- A tree is always bipartite.

## 11.4 BFS-Based Bipartite Checking

Maintain:

```cpp
vector<int> color(V, -1);
```

Meaning:

```text
-1 = Uncoloured

0 = First colour

1 = Second colour
```

Start with one colour.

Every newly discovered neighbour receives the opposite colour.

If an edge connects two vertices with the same colour, the graph is not bipartite.

## 11.5 C++ Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
using namespace std;

bool isBipartite(
    const vector<vector<int>>& adj
) {

    int V = static_cast<int>(adj.size());

    vector<int> color(V, -1);

    queue<int> q;

    for (int start = 0; start < V; start++) {

        if (color[start] != -1) {
            continue;
        }

        color[start] = 0;

        q.push(start);

        while (!q.empty()) {

            int node = q.front();

            q.pop();

            for (int neighbour : adj[node]) {

                if (color[neighbour] == -1) {

                    color[neighbour] = 1 - color[node];

                    q.push(neighbour);
                }
                else if (
                    color[neighbour] == color[node]
                ) {

                    return false;
                }
            }
        }
    }

    return true;
}
```

Notice that we process every connected component.

Otherwise, a disconnected component could contain an odd cycle that we never inspect.

## 11.6 Complexity

\[
O(V+E)
\]

The algorithm performs a graph traversal.

---

# 📖 CHAPTER 12 — Graph Traversal Patterns

This chapter connects the individual algorithms to reusable problem-solving techniques.

## 12.1 Pattern 1 — Reachability

Question:

Can vertex A reach vertex B?

Approach:

1. Start BFS or DFS from A.
2. Search for B.
3. If B is visited, it is reachable.

## 12.2 Pattern 2 — Connected Components

Question:

How many disconnected groups exist?

Approach:

1. Initialise all vertices as unvisited.
2. Start traversal from each unvisited vertex.
3. Increase component count for each new traversal.

## 12.3 Pattern 3 — Shortest Unweighted Path

Question:

What is the minimum number of edges between A and B?

Approach:

Use BFS.

Maintain distance and optionally parent arrays.

## 12.4 Pattern 4 — Grid Traversal

Question:

How many connected regions exist in a grid?

Approach:

1. Treat cells as vertices.
2. Define valid neighbour movement.
3. Start BFS or DFS from each undiscovered active cell.
4. Count each traversal.

## 12.5 Pattern 5 — State-Space Exploration

Question:

Can we reach a particular state?

Approach:

Represent each state as a graph vertex.

Generate valid transitions as graph edges.

Then use BFS or DFS.

## 12.6 Pattern 6 — Multi-Source BFS

Question:

What is the minimum distance from any source?

Approach:

1. Add every source to the queue.
2. Assign distance zero.
3. Run normal BFS.

## 12.7 Pattern 7 — Parent Tracking

Question:

How do we reconstruct the actual route?

Approach:

Store the predecessor of every discovered vertex.

Walk backwards from the destination and reverse the result.

---

# 📖 CHAPTER 13 — Graph Algorithms Using Modern C++20 STL

Graph algorithms rely heavily on the Standard Template Library.

## 13.1 Important Containers

| Container | Graph Application |
|---|---|
| `vector` | Adjacency lists and visited arrays |
| `queue` | BFS |
| `stack` | Iterative DFS |
| `deque` | Flexible traversal structures |
| `priority_queue` | Dijkstra and Prim |
| `pair` | Weighted edges |
| `tuple` | Multi-field edge records |
| `unordered_map` | Label-to-index mapping |
| `unordered_set` | Membership tracking |

## 13.2 Weighted Adjacency List

```cpp
vector<vector<pair<int, int>>> adj(V);
```

Add an undirected weighted edge:

```cpp
adj[u].push_back({v, weight});

adj[v].push_back({u, weight});
```

## 13.3 Structured Bindings

C++17 introduced structured bindings, which are also available in C++20.

Example:

```cpp
for (auto [neighbour, weight] : adj[node]) {

    cout << neighbour << " ";

    cout << weight << '\n';
}
```

This improves readability when working with pairs.

## 13.4 Lambda Functions

Useful for custom graph sorting and processing.

Example:

```cpp
auto process = [](int node) {

    cout << "Processing: " << node << '\n';
};
```

## 13.5 Label-to-Index Mapping

Real-world graphs may use names instead of integer IDs.

Example:

```text
Delhi
Kanpur
Agra
Lucknow
```

We can assign integer indices:

```text
Delhi   → 0
Kanpur  → 1
Agra    → 2
Lucknow → 3
```

An `unordered_map<string, int>` can maintain the mapping.

This is particularly useful in practical network applications.

---

# 📖 CHAPTER 14 — Graph Complexity and Optimisation

Understanding an algorithm's complexity is essential.

## 14.1 What Do V and E Represent?

\[
V=\text{Number of Vertices}
\]

\[
E=\text{Number of Edges}
\]

Graph complexity is usually expressed using both.

## 14.2 BFS Complexity

With an adjacency list:

\[
O(V+E)
\]

Every vertex is visited at most once.

Every adjacency-list entry is inspected once.

## 14.3 DFS Complexity

With an adjacency list:

\[
O(V+E)
\]

The reasoning is similar to BFS.

## 14.4 Matrix-Based Traversal

In an adjacency matrix, finding the neighbours of one vertex requires scanning an entire row.

For V vertices:

\[
O(V)
\]

Across all vertices:

\[
\boxed{O(V^2)}
\]

## 14.5 Comparison Table

| Operation | Adjacency List | Adjacency Matrix |
|---|---:|---:|
| Storage | O(V+E) | O(V²) |
| Edge Lookup | O(deg(v)) | O(1) |
| BFS | O(V+E) | O(V²) |
| DFS | O(V+E) | O(V²) |
| Iterate Neighbours | O(deg(v)) | O(V) |

## 14.6 When Does Representation Matter?

Suppose:

\[
V=100000
\]

And:

\[
E=150000
\]

This is a relatively sparse graph.

An adjacency matrix would require:

\[
100000^2=10^{10}
\]

matrix entries.

That is enormous.

An adjacency list requires storage proportional to:

\[
V+E
\]

which is much more practical.

**Engineering lesson:** Choosing the correct representation can matter more than micro-optimising the traversal code. ⚡

---

# 📖 CHAPTER 15 — Graph Problem-Solving Patterns

This is where we begin training our algorithmic thinking.

Do not immediately jump into coding.

First identify the structure of the problem.

## 15.1 Pattern Recognition

| Problem Description | Likely Technique |
|---|---|
| Visit every reachable vertex | BFS / DFS |
| Minimum number of edges | BFS |
| Explore deeply and backtrack | DFS |
| Count connected groups | BFS / DFS |
| Detect undirected cycle | DFS / DSU |
| Detect directed cycle | DFS states / Topological Sort |
| Two-colour the graph | BFS / DFS |
| Nearest among several sources | Multi-source BFS |
| Shortest path with weighted edges | Advanced graph algorithms |
| Process dependencies | Topological Sort |

## 15.2 Brute Force to Optimisation

Suppose we need to find whether two vertices are connected.

A poor approach might repeatedly inspect every possible route.

A better approach:

1. Represent the graph.
2. Start BFS or DFS from the source.
3. Maintain visited information.
4. Stop when the destination is discovered.

Complexity:

\[
O(V+E)
\]

The goal is to identify the right abstraction before writing code.

## 15.3 Independent Thinking Questions

### Question 1

A graph has 100 vertices and no edges.

How many connected components exist?

**Answer:**

Every vertex is isolated.

Therefore:

\[
Components=100
\]

### Question 2

Can BFS find a shortest path in a weighted graph?

**Answer:**

Not in general.

BFS minimises the number of edges, not the sum of arbitrary edge weights.

### Question 3

Can DFS guarantee the shortest path?

**Answer:**

No.

DFS explores deeply but does not necessarily explore paths in increasing distance order.

### Question 4

Can an undirected graph have a vertex with odd degree?

**Answer:**

Yes.

But the total number of odd-degree vertices must be even.

### Question 5

Can a disconnected graph contain a cycle?

**Answer:**

Yes.

One component may contain a cycle while another component is isolated.

---

# 📖 CHAPTER 16 — Graph Applications in Systems Engineering

Now let's connect this module with actual computer science engineering.

## 16.1 Computer Networks

A network contains devices connected through communication links.

```text
Laptop → Router → Switch → Server
```

Graphs can represent:

- Network topology.
- Device connectivity.
- Network reachability.
- Connection analysis.

BFS can help explore reachable devices.

## 16.2 Linux Dependency Systems

Software components depend on other components.

Example:

```text
Application
    |
    v
Library A
    |
    v
Library B
```

A dependency graph can represent these relationships.

DFS can explore dependency chains.

Topological sorting, studied in Module 26, can determine a valid processing order for a DAG.

## 16.3 Android Architecture

Android systems contain many interacting components.

Examples include:

- Applications.
- System services.
- Framework components.
- HAL modules.
- Native libraries.
- Kernel subsystems.

These relationships can be represented as different graph models.

For example, a dependency analyser could model which build components require other components.

## 16.4 Navigation Systems

A navigation system can represent:

- Locations as vertices.
- Roads as edges.
- Distances as weights.

BFS is useful for shortest paths in unweighted road models.

Dijkstra is generally more appropriate for non-negative weighted road networks.

## 16.5 Search Engines

Web pages can be represented as vertices.

Hyperlinks can be represented as directed edges.

This allows algorithms to analyse web connectivity and relationships.

## 16.6 Distributed Systems

Distributed services may communicate with other services.

Graphs can represent:

- Communication relationships.
- Service dependencies.
- Failure propagation paths.
- Reachability.

Graph analysis can help understand complex infrastructure.

---

# 📖 CHAPTER 17 — Correctness, Testing and Debugging

An algorithm that works for one example is not necessarily correct.

We need systematic testing.

## 17.1 Important Invariants

### BFS Invariants

- Every discovered vertex is marked visited.
- A vertex is enqueued when first discovered.
- Every reachable vertex is eventually processed.
- Queue processing follows discovery order.
- Distances increase according to BFS levels.

### DFS Invariants

- A vertex is marked visited before exploring its neighbours.
- Only undiscovered neighbours are recursively explored.
- Every reachable vertex is eventually visited.
- Recursion returns after all relevant descendants are processed.

## 17.2 Common Mistakes

### Mistake 1 — Forgetting the Visited Array

This may cause infinite traversal in cyclic graphs.

### Mistake 2 — Marking Visited Too Late in BFS

Marking a vertex only after dequeueing may allow it to enter the queue multiple times.

### Mistake 3 — Forgetting Reverse Edges

In an undirected adjacency list, insert both directions.

### Mistake 4 — Adding Reverse Edges to Directed Graphs

This changes the graph's meaning.

### Mistake 5 — Assuming Every Graph Is Connected

A traversal from one starting vertex only reaches its connected region in an undirected graph.

### Mistake 6 — Using BFS for Arbitrary Weighted Shortest Paths

BFS does not minimise arbitrary weighted distance.

### Mistake 7 — Recursive DFS on Extremely Deep Graphs

A long recursion chain may exceed the available call-stack capacity.

### Mistake 8 — Incorrect Parent Handling in Cycle Detection

Undirected and directed graphs require different cycle-detection logic.

### Mistake 9 — Integer Overflow

Large distances and accumulated weights should generally use `long long`.

## 17.3 Testing Checklist

Test:

- Empty graph.
- One vertex.
- Two connected vertices.
- Two disconnected vertices.
- Complete graph.
- Simple cycle.
- Self-loop.
- Duplicate edges.
- Directed graph.
- Undirected graph.
- Large sparse graph.
- Large dense graph.
- Disconnected graph containing cycles.

---

# 📖 CHAPTER 18 — Graph Laboratory and Engineering Challenge

Time to turn our knowledge into something practical. 😎

## 18.1 Project — Graph Explorer

Build a C++20 application named:

**Graph Explorer — Interactive Graph Analysis Toolkit**

### Core Features

1. Create a graph.
2. Add vertices.
3. Add edges.
4. Support directed and undirected graphs.
5. Support weighted and unweighted graphs.
6. Display adjacency lists.
7. Display adjacency matrices.
8. Perform BFS.
9. Perform DFS.
10. Count connected components.
11. Check bipartiteness.
12. Find shortest unweighted paths.
13. Reconstruct paths.
14. Detect undirected cycles.
15. Detect directed cycles.

### Suggested Project Structure

```text
GraphExplorer/
│
├── include/
│   ├── Graph.hpp
│   ├── Traversal.hpp
│   └── GraphAnalysis.hpp
│
├── src/
│   ├── Graph.cpp
│   ├── Traversal.cpp
│   ├── GraphAnalysis.cpp
│   └── main.cpp
│
├── tests/
│   ├── test_graph.cpp
│   ├── test_bfs.cpp
│   └── test_dfs.cpp
│
├── README.md
└── CMakeLists.txt
```

This is a suggested structure for the engineering project, not a requirement to create every directory before starting.

### Advanced Extensions

- Graph visualisation.
- Named vertices.
- Weighted path exploration.
- Multi-source BFS.
- Grid-based graph simulation.
- Graph generation.
- Randomised graph testing.
- Performance benchmarking.

---

# 🧩 19. Coding Problem Bank

The following problems provide a progression from foundational concepts to practical applications.

## Level 1 — Conceptual Graph Problems

1. Represent a graph using an adjacency matrix.
2. Represent a graph using an adjacency list.
3. Calculate vertex degrees.
4. Calculate in-degree and out-degree.
5. Count isolated vertices.
6. Calculate maximum possible edges.
7. Verify the Handshaking Lemma.
8. Identify connected components.
9. Determine whether a graph is connected.
10. Identify whether a graph is bipartite.

## Level 2 — BFS and DFS Fundamentals

11. Implement BFS.
12. Implement recursive DFS.
13. Implement iterative DFS.
14. Traverse a disconnected graph.
15. Count connected components.
16. Check vertex reachability.
17. Find a path between two vertices.
18. Calculate BFS distances.
19. Reconstruct a shortest path.
20. Perform level-order graph traversal.

## Level 3 — Standard Graph Problems

21. Find the shortest path in an unweighted graph.
22. Detect cycles in an undirected graph.
23. Detect cycles in a directed graph.
24. Check bipartiteness.
25. Solve flood fill.
26. Count islands.
27. Find the size of the largest connected region.
28. Perform multi-source BFS.
29. Find the nearest source in a graph.
30. Solve shortest-path grid problems.

## Level 4 — Advanced Traversal Problems

31. Find all connected components.
32. Find connected components in a matrix.
33. Solve word-ladder-style shortest transformation problems.
34. Find shortest paths in state-space graphs.
35. Detect unreachable vertices.
36. Reconstruct multiple shortest paths.
37. Solve graph colouring fundamentals.
38. Find articulation-related structural examples.
39. Solve bipartite matching prerequisites.
40. Model and solve dependency exploration problems.

## Level 5 — Engineering Challenges

41. Build a network reachability analyser.
42. Build a graph-based maze solver.
43. Build a connected-region analyser.
44. Build a social-network component analyser.
45. Build a dependency exploration engine.
46. Build a grid connectivity simulator.
47. Build a graph representation benchmark.
48. Build a BFS versus DFS visualiser.
49. Build a multi-source emergency-location simulator.
50. Build Graph Explorer.

---

# 🎓 20. AKTU EXAMINATION PREPARATION

## Important Theory Questions

1. Define a graph with a suitable example.
2. Explain different types of graphs.
3. Differentiate directed and undirected graphs.
4. Explain weighted and unweighted graphs.
5. Define degree, in-degree and out-degree.
6. State and explain the Handshaking Lemma.
7. Explain adjacency matrix representation.
8. Explain adjacency list representation.
9. Compare adjacency matrix and adjacency list.
10. Explain Breadth-First Search.
11. Explain Depth-First Search.
12. Compare BFS and DFS.
13. Explain connected components.
14. Explain bipartite graphs.
15. Explain cycle detection using graph traversal.

## Important Programming Questions

1. Write a program for adjacency matrix representation.
2. Write a program for adjacency list representation.
3. Implement BFS.
4. Implement DFS.
5. Count connected components.
6. Detect a cycle in an undirected graph.
7. Check whether a graph is bipartite.
8. Find shortest paths in an unweighted graph.

## Important Diagram Practice

Practise drawing:

- Directed graph.
- Undirected graph.
- Weighted graph.
- Complete graph.
- Bipartite graph.
- Adjacency matrix.
- Adjacency list.
- BFS traversal.
- DFS traversal.
- Connected components.

## Examination Answer Structure

For a long algorithm question, use:

1. Definition.
2. Concept and intuition.
3. Diagram.
4. Algorithm or pseudocode.
5. Detailed dry run.
6. C++ implementation when required.
7. Time complexity.
8. Space complexity.

---

# 🧠 21. GATE Preparation

Important concepts:

- Graph terminology.
- Degree properties.
- Handshaking Lemma.
- Directed graph properties.
- Graph representations.
- BFS.
- DFS.
- Connected components.
- Bipartite graphs.
- Cycle detection.
- Graph traversal complexity.

## GATE-Style Thinking Questions

### Q1. An undirected graph has 10 vertices, each with degree 3. How many edges exist?

Using the Handshaking Lemma:

\[
2E=\sum deg(v)
\]

\[
2E=10\times3
\]

\[
2E=30
\]

\[
\boxed{E=15}
\]

### Q2. Can an undirected graph have exactly three odd-degree vertices?

No.

The number of odd-degree vertices must be even.

### Q3. What is the maximum number of edges in a simple undirected graph with 8 vertices?

\[
E_{max}=\frac{8(8-1)}{2}
\]

\[
E_{max}=\frac{56}{2}
\]

\[
\boxed{28}
\]

### Q4. What is the complexity of BFS using an adjacency list?

\[
\boxed{O(V+E)}
\]

### Q5. Can BFS guarantee the shortest path in an arbitrary weighted graph?

No.

BFS guarantees minimum number of edges, not minimum total arbitrary weight.

---

# 🏗️ 22. Industry and LeetCode Preparation

## Core Problem-Solving Skills

By the end of this module, you should recognise:

- Graph traversal problems.
- Reachability problems.
- Connected component problems.
- Grid traversal problems.
- Unweighted shortest-path problems.
- Cycle detection problems.
- Bipartite graph problems.
- Multi-source traversal problems.

## Brute Force to Optimal Thinking

Example:

**Problem:** Determine whether two vertices are connected.

Possible approaches:

| Approach | Idea | Complexity |
|---|---|---|
| Repeated Path Exploration | Explore possible routes | Potentially exponential without pruning |
| DFS | Explore reachable vertices | O(V+E) |
| BFS | Explore reachable vertices level by level | O(V+E) |
| DSU | Maintain groups under edge additions | O(α(V)) amortised per operation with standard optimisations |

Choose based on the operation pattern.

For a static graph and a single reachability query, BFS or DFS is natural.

For a sequence of connectivity queries with incremental edge additions, DSU may be more efficient.

---

# 🌍 23. Systems Engineering and Open-Source Challenge

Connect this module to real software engineering.

## Project A — Linux Network Topology Explorer

Model devices and connections.

Features:

- Register devices.
- Add network links.
- Display connectivity.
- Explore reachable devices.
- Count disconnected groups.

## Project B — Android Dependency Explorer

Model relationships between Android software components.

Features:

- Register components.
- Record dependency relationships.
- Explore dependency chains.
- Identify unreachable components.
- Prepare the model for topological sorting in Module 26.

## Project C — Navigation Graph Simulator

Features:

- Register locations.
- Add roads.
- Perform BFS on unweighted routes.
- Reconstruct paths.
- Compare possible routes.

## Project D — Grid Region Analyser

Features:

- Read a grid.
- Identify connected regions.
- Calculate region sizes.
- Find the largest region.
- Support four-directional or eight-directional adjacency as a configurable rule.

---

# 🧪 24. Assessment Framework

The module follows the five-assessment framework.

| Assessment | Objective | Status |
|---|---|---|
| A1 — Concept Test | Graph theory fundamentals | Not Started |
| A2 — Mathematical Test | Graph mathematics and properties | Not Started |
| A3 — Implementation Test | Graph representation, BFS and DFS | Not Started |
| A4 — Problem-Solving Test | Graph-based coding problems | Not Started |
| A5 — Engineering Challenge | Graph Explorer | Not Started |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

---

# 🏁 25. Module Completion Checklist

## Conceptual Understanding

- [ ] Understand graph fundamentals.
- [ ] Understand vertices and edges.
- [ ] Understand graph terminology.
- [ ] Understand graph classifications.
- [ ] Understand degree properties.
- [ ] Understand Handshaking Lemma.
- [ ] Understand graph representations.
- [ ] Understand BFS.
- [ ] Understand DFS.
- [ ] Understand connected components.
- [ ] Understand bipartite graphs.

## Mathematical Understanding

- [ ] Derive maximum edge formulas.
- [ ] Apply the Handshaking Lemma.
- [ ] Calculate in-degree and out-degree.
- [ ] Analyse graph properties.
- [ ] Understand graph complexity.

## Implementation

- [ ] Implement adjacency matrix.
- [ ] Implement adjacency list.
- [ ] Implement edge list.
- [ ] Implement BFS.
- [ ] Implement recursive DFS.
- [ ] Implement iterative DFS.
- [ ] Implement shortest unweighted path.
- [ ] Implement path reconstruction.
- [ ] Implement connected-component counting.
- [ ] Implement cycle detection.
- [ ] Implement bipartite checking.

## Problem-Solving

- [ ] Solve reachability problems.
- [ ] Solve connected-component problems.
- [ ] Solve grid traversal problems.
- [ ] Solve shortest unweighted path problems.
- [ ] Solve cycle detection problems.
- [ ] Solve bipartite graph problems.
- [ ] Solve multi-source BFS problems.

## Engineering

- [ ] Build Graph Explorer.
- [ ] Test disconnected graphs.
- [ ] Test cyclic graphs.
- [ ] Test large graph inputs.
- [ ] Compare graph representations.
- [ ] Document algorithm complexity.

---

# 🌟 26. Final Mental Map

```text
                  GRAPH THEORY
                       |
             G = (VERTICES, EDGES)
                       |
          +------------+------------+
          |                         |
      GRAPH TYPES              REPRESENTATION
          |                         |
     Directed                 Adjacency Matrix
     Undirected               Adjacency List
     Weighted                 Edge List
     Unweighted
     Bipartite
          |
          |
      TRAVERSAL
          |
     +----+----+
     |         |
    BFS       DFS
     |         |
   QUEUE     STACK
     |         |
  LEVELS    DEPTH
     |         |
     +----+----+
          |
      APPLICATIONS
          |
   +------+------+------+
   |      |      |      |
Shortest Cycle Components
Path   Detection
   |
Bipartite Checking
   |
Grid Traversal
   |
Systems Engineering
```

## Five Things You Must Remember

1. A graph consists of vertices and edges. 🌐
2. Adjacency lists are efficient for many sparse graph problems. ⚡
3. BFS uses a queue and explores level by level. 📶
4. DFS uses recursion or a stack and explores deeply before backtracking. 🔍
5. BFS and DFS using adjacency lists run in O(V+E) time. 🧠

---

# 🎉 MODULE 25 COMPLETION — THE GRAPH FOUNDATION IS BUILT!

You now have the foundation required to understand advanced graph algorithms. 🥳

But remember: understanding BFS and DFS is not the end of graph theory.

It is the beginning.

In the next module, we will move towards algorithms that solve much more complicated network problems. 🚀

# 🔜 NEXT MODULE — MODULE 26

**Advanced Graph Algorithms** ⚡

Coming next:

- Topological Sorting.
- Dijkstra's Algorithm.
- Bellman-Ford.
- Floyd-Warshall.
- Prim's Algorithm.
- Kruskal's Algorithm.
- Strongly Connected Components.
- Bridges and Articulation Points.
- Network Flow.
- Maximum Bipartite Matching.

**Today, we learned how to explore a network. Next, we'll learn how to find the best routes, optimise connections and understand the deeper structure of complex networks.** 🌐🔥
