# Module 34 — Advanced Graph Algorithms 🕸️

> **From understanding graph relationships to solving complex network, matching, logical and flow optimisation problems.**

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Track | Advanced Algorithmic Concepts |
| Module | 34 |
| Difficulty | Advanced |
| Priority | High 🔴 |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Graph Fundamentals, BFS, DFS, Topological Sorting, Shortest Paths, MST, DSU and Recursion |
| Main Focus | Graph Matching, Eulerian Paths, 2-SAT, Advanced Network Flow and Graph Optimisation |

---

# 0. Welcome to the Advanced Graph Universe 🕸️

Imagine a university with 100 students and 50 available projects. 🎓

Each student has different interests, and each project has different requirements. 📚

Some students can work on Project A, some can work on Project B, and some can work on both. 🤔

Your task is to assign students to projects without assigning the same student to multiple projects or exceeding project capacity. 🎯

This is a **Graph Matching Problem**. 🔗

Now imagine a delivery company that needs to travel through every road exactly once. 🚚

That is an **Eulerian Path Problem**. 🛣️

Imagine a smart-home system where several logical conditions must be satisfied simultaneously. 🏠

That is where **2-SAT and Implication Graphs** become useful. 🧠

Finally, imagine a water distribution network where pipes have different capacities, and you want to transport the maximum possible amount of water from one location to another. 💧

That is a **Maximum Flow Problem**. 🌊

All these problems have something in common: they can be represented and solved using graph theory. 🕸️

## 0.1 What Will You Learn? 🎯

By completing this module, you should understand and implement:

1. Bipartite Graph Matching. 🔗
2. Maximum Bipartite Matching. 🎯
3. Augmenting Paths. 🛤️
4. Kuhn's Algorithm. ⚙️
5. Hopcroft–Karp Algorithm. 🚀
6. Eulerian Paths and Circuits. 🔄
7. Hierholzer's Algorithm. 🧭
8. Directed Eulerian Graphs. ➡️
9. Hamiltonian Paths and Cycles. 🧩
10. 2-SAT and Boolean Satisfiability. 🧠
11. Implication Graphs. 🔗
12. Kosaraju's SCC Algorithm. 🌳
13. Tarjan's SCC Algorithm. 🔍
14. Maximum Flow and Minimum Cut. 🌊
15. Residual Graphs. 🔄
16. Ford–Fulkerson Method. ⚙️
17. Edmonds–Karp Algorithm. 🚀
18. Dinic's Algorithm. ⚡
19. Flow Modelling and Applications. 🏗️
20. Advanced Graph Problem-Solving. 💡

---

# 1. Revision — What Is a Graph? 🕸️

Before exploring advanced algorithms, let's refresh the graph foundation. 🧠

A graph is a mathematical structure consisting of vertices and edges. 🔗

Mathematically:

\[
G=(V,E)
\]

Where:

- \(V\) represents the set of vertices. 📍
- \(E\) represents the set of edges. 🔗

Example:

```text
          A -------- B
          |          |
          |          |
          C -------- D
```

Vertices:

\[
V=\{A,B,C,D\}
\]

Edges:

\[
E=\{(A,B),(A,C),(B,D),(C,D)\}
\]

## 1.1 Important Graph Types

| Graph Type | Meaning |
|---|---|
| Undirected Graph | Edges have no direction |
| Directed Graph | Edges have direction |
| Weighted Graph | Edges contain weights |
| Unweighted Graph | Edges have no assigned weights |
| Connected Graph | Every pair of vertices has a path |
| Disconnected Graph | Some vertices cannot reach each other |
| Cyclic Graph | Contains at least one cycle |
| Acyclic Graph | Contains no cycles |
| Bipartite Graph | Vertices can be divided into two independent sets |
| DAG | Directed Acyclic Graph |

## 1.2 Graph Representation in C++20 💻

The most common representation for many advanced graph algorithms is an adjacency list. 🔗

```cpp
#include <iostream>
#include <vector>

int main() {
    int n = 4;

    std::vector<std::vector<int>> graph(n);

    graph[0].push_back(1);
    graph[1].push_back(0);

    graph[0].push_back(2);
    graph[2].push_back(0);

    graph[1].push_back(3);
    graph[3].push_back(1);

    graph[2].push_back(3);
    graph[3].push_back(2);

    return 0;
}
```

For an undirected graph, each edge is stored in both directions. ↔️

For a directed graph, store only the outgoing direction. ➡️

## 1.3 Complexity

For an adjacency list:

| Operation | Complexity |
|---|---:|
| Store graph | O(V + E) |
| Iterate neighbours | O(degree(v)) |
| Iterate all edges | O(V + E) |
| Check a particular edge | O(degree(v)) |

---

# 2. Bipartite Graphs — Dividing Vertices into Two Teams 🤝

Let's begin with the foundation of matching. 🧠

Imagine two groups:

- Students. 🎓
- Projects. 📚

A student can connect to a project if that student is eligible for it. 🔗

We can represent this relationship using a bipartite graph. 🕸️

## 2.1 What Is a Bipartite Graph?

A graph is bipartite if its vertices can be divided into two disjoint sets \(U\) and \(V\), such that every edge connects a vertex in \(U\) to a vertex in \(V\). 🎯

Mathematically:

\[
U\cap V=\varnothing
\]

And:

\[
E\subseteq U\times V
\]

No edge connects two vertices belonging to the same set. 🚫

## 2.2 Visualisation

```text
       GROUP A                 GROUP B

        A1  ------------------- B1
         | \                    |
         |  \                   |
        A2  ------------------- B2
         |                      |
        A3  ------------------- B3
```

Every edge travels from the left group to the right group. 🔗

There are no edges between A1 and A2 or between B1 and B2. 🚫

## 2.3 Important Property

A graph is bipartite if and only if it contains no odd-length cycle. 🧠

Examples:

| Cycle Length | Bipartite? |
|---|---|
| 3 | No |
| 4 | Yes |
| 5 | No |
| 6 | Yes |
| 7 | No |
| 8 | Yes |

A graph containing an odd cycle cannot be coloured using only two colours without adjacent vertices receiving the same colour. 🎨

## 2.4 Why Is Bipartiteness Important?

It is useful in:

- Student-project allocation. 🎓
- Job-worker assignment. 👷
- Marriage and pairing models. 🤝
- Scheduling. 📅
- Resource allocation. 🏗️
- Recommendation systems. ⭐

A matching problem often begins by identifying two different types of entities. 🧠

---

# 3. Graph Matching — Finding Non-Conflicting Connections 🔗

Now let's understand the main concept. 🚀

Imagine three students and three projects. 🎓

```text
STUDENTS                  PROJECTS

   S1 --------------------- P1
    \                       |
     \                      |
      --------------------- P2

   S2 --------------------- P2
    \
     ---------------------- P3

   S3 --------------------- P1
```

A student can be assigned to at most one project, and a project can be assigned to at most one student. 🎯

We want to select as many valid student-project connections as possible. 🤝

## 3.1 What Is a Matching?

A matching is a set of edges in which no two selected edges share a common endpoint. 🔗

In simple language:

**No vertex can participate in more than one selected matching edge.** 🧠

Example:

```text
       A1 -------- B1       SELECTED

       A2 -------- B2       SELECTED

       A3 -------- B3       NOT SELECTED
```

The selected edges form a matching. ✅

## 3.2 Maximum Matching

A maximum matching is a matching containing the largest possible number of edges. 🏆

If the graph contains several possible matchings, we want the one with the greatest cardinality. 📊

Mathematically:

\[
\boxed{
\text{Maximum Matching}
=
\max |M|
}
\]

Where \(M\) is a valid matching. 🎯

## 3.3 Maximal vs Maximum Matching

These two terms are different. ⚠️

| Maximal Matching | Maximum Matching |
|---|---|
| Cannot add another edge without breaking the matching | Has the largest possible number of edges |
| May not be globally optimal | Globally optimal |
| Greedy algorithms can produce one | Requires an algorithm that guarantees optimality |

A maximal matching is not necessarily a maximum matching. 🧠

---

# 4. Augmenting Paths — How Matching Improves 🔄

This is the most important intuition behind classical matching algorithms. ❤️

Imagine:

```text
A1 -------- B1

A2 -------- B1
A2 -------- B2
```

Suppose we initially select:

```text
A1 -------- B1
```

Now A2 is unmatched, and B2 is also available. 🤔

A direct connection exists between A2 and B2, so we can add it. 🎯

The matching becomes:

```text
A1 -------- B1
A2 -------- B2
```

The number of matching edges increases from one to two. 📈

But what happens when the path contains an already matched edge? 🤔

## 4.1 Example of an Augmenting Path

Consider:

```text
A1 -------- B1 -------- A2 -------- B2
```

Suppose:

- A1–B1 is unmatched. 🔗
- B1–A2 represents an existing matched connection. 🔄
- A2–B2 is unmatched. 🔗

The path alternates between unmatched and matched edges. 🧠

If we reverse the matching status of every edge along this path:

```text
Before:

A1 -- B1 == A2 -- B2

After:

A1 == B1 -- A2 == B2
```

Here:

- `==` means matched. ✅
- `--` means unmatched. 🔗

The matching size increases by one. 📈

## 4.2 Formal Definition

An augmenting path is an alternating path that:

1. Starts at an unmatched vertex. 📍
2. Ends at an unmatched vertex. 🎯
3. Alternates between unmatched and matched edges. 🔄
4. Begins and ends with unmatched edges. 🔗

## 4.3 Berge's Lemma

A matching is maximum if and only if no augmenting path exists. 🧠

This is known as Berge's Lemma. 📚

It gives us a powerful way to reason about maximum matching. 🎯

---

# 5. Kuhn's Algorithm — Maximum Bipartite Matching ⚙️

Kuhn's Algorithm is a DFS-based method for finding a maximum matching in a bipartite graph. 🔗

It repeatedly searches for augmenting paths. 🔄

## 5.1 Basic Idea

Suppose we have:

```text
LEFT SIDE                 RIGHT SIDE

   A1 ---------------------- B1
    \                         |
     \                        |
      ----------------------- B2

   A2 ---------------------- B1
    \
     ----------------------- B3

   A3 ---------------------- B2
```

We process left-side vertices one by one. 🔍

For each left vertex:

1. Try to find an available right vertex. 🎯
2. If it is occupied, try to move its current partner elsewhere. 🔄
3. If reassignment succeeds, assign the current left vertex. 🤝
4. If no reassignment works, leave it unmatched. 📌

## 5.2 Visualisation

Imagine B1 is currently matched with A1. 🔗

Now A2 wants B1. 🤔

Instead of immediately rejecting A2, we ask:

**Can A1 move to another available project?** 🧠

If A1 can move to B2, we can assign B1 to A2. 🎯

This reassignment is the key idea behind augmenting paths. 🔄

## 5.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>

class KuhnMatching {
private:
    int leftSize;
    int rightSize;

    std::vector<std::vector<int>> graph;
    std::vector<int> matchRight;
    std::vector<bool> visited;

    bool tryMatch(int u) {
        for (int v : graph[u]) {
            if (visited[v]) {
                continue;
            }

            visited[v] = true;

            if (matchRight[v] == -1 ||
                tryMatch(matchRight[v])) {

                matchRight[v] = u;
                return true;
            }
        }

        return false;
    }

public:
    KuhnMatching(int left, int right)
        : leftSize(left),
          rightSize(right),
          graph(left),
          matchRight(right, -1),
          visited(right, false) {}

    void addEdge(int u, int v) {
        graph[u].push_back(v);
    }

    int maximumMatching() {
        int result = 0;

        for (int u = 0; u < leftSize; ++u) {
            std::fill(
                visited.begin(),
                visited.end(),
                false
            );

            if (tryMatch(u)) {
                ++result;
            }
        }

        return result;
    }

    const std::vector<int>& matching() const {
        return matchRight;
    }
};

int main() {
    KuhnMatching solver(3, 3);

    solver.addEdge(0, 0);
    solver.addEdge(0, 1);

    solver.addEdge(1, 0);
    solver.addEdge(1, 2);

    solver.addEdge(2, 1);

    std::cout << solver.maximumMatching();

    return 0;
}
```

Output:

```text
3
```

The implementation uses zero-based vertex indices. 📌

## 5.4 Understanding the Code

`graph[u]` stores all right-side vertices connected to left vertex `u`. 🔗

`matchRight[v]` stores the left vertex currently matched with right vertex `v`. 📍

A value of `-1` means the right vertex is unmatched. 🚫

`visited[v]` prevents repeatedly exploring the same right vertex during one augmenting-path search. 🔍

The important condition is:

```cpp
if (matchRight[v] == -1 ||
    tryMatch(matchRight[v])) {
```

This means:

- If the right vertex is free, match it. ✅
- Otherwise, try to move its existing partner to another right vertex. 🔄

If reassignment succeeds, we can use the current right vertex. 🎯

## 5.5 Complexity

Let:

- \(V_L\) be the number of left vertices. 📍
- \(V_R\) be the number of right vertices. 📍
- \(E\) be the number of edges. 🔗

A common upper bound for this implementation is:

\[
\boxed{O(V_L E)}
\]

Space:

\[
\boxed{O(V_L+V_R+E)}
\]

The recursive augmenting-path search may also use stack space proportional to the number of left vertices. 📦

## 5.6 Limitations

Kuhn's Algorithm is useful for small and medium-sized bipartite matching problems. 🧠

For much larger graphs, Hopcroft–Karp is usually a better choice. 🚀

---

# 6. Hopcroft–Karp Algorithm — Faster Bipartite Matching 🚀

Imagine a graph containing 100,000 students and 100,000 projects. 🎓

Trying to find augmenting paths one at a time may become expensive. 😵

Hopcroft–Karp improves the process by finding multiple shortest augmenting paths in phases. ⚡

## 6.1 Main Idea

Instead of finding one augmenting path and immediately repeating the process, Hopcroft–Karp does the following:

1. Use BFS to build distance levels. 🔍
2. Use DFS to find a collection of vertex-disjoint shortest augmenting paths. 🛤️
3. Augment along those paths. 🔄
4. Repeat until no augmenting path remains. 🎯

## 6.2 Why BFS and DFS Together?

BFS helps identify the shortest augmenting-path layers. 📊

DFS then searches for valid paths that respect those layers. 🔗

This allows multiple augmentations in one phase. 🚀

## 6.3 Complexity

The standard Hopcroft–Karp complexity is:

\[
\boxed{
O(E\sqrt{V})
}
\]

for a bipartite graph with \(V\) total vertices and \(E\) edges. 📊

This is asymptotically faster than the common Kuhn implementation for sufficiently large graphs. ⚡

## 6.4 When Should You Use It?

Use Hopcroft–Karp when:

- The bipartite graph is large. 📊
- You need maximum-cardinality matching. 🎯
- The number of edges is large. 🔗
- A basic DFS matching implementation is too slow. ⚙️

**Engineering exercise:** Implement Hopcroft–Karp after mastering Kuhn's Algorithm, then compare both algorithms on sparse and dense bipartite graphs. 🧪

---

# 7. Matching Applications 🌍

Graph matching appears in many real systems. 💻

## 7.1 Job Assignment

```text
WORKERS                  JOBS

Worker A -------------- Job 1
Worker A -------------- Job 2

Worker B -------------- Job 1
Worker B -------------- Job 3

Worker C -------------- Job 2
```

The goal is to assign workers to jobs without assigning a worker or job more than once. 👷

## 7.2 Student Project Allocation

```text
STUDENTS                 PROJECTS

Student 1 ------------- AI Project
Student 1 ------------- Web Project

Student 2 ------------- Android Project

Student 3 ------------- AI Project
Student 3 ------------- Linux Project
```

Maximum matching can maximise the number of students receiving distinct eligible projects. 🎓

## 7.3 Other Applications

- Medical residency allocation. 🏥
- Task assignment. 📋
- Resource allocation. 🏗️
- Matching in recommendation systems. ⭐
- Scheduling with eligibility restrictions. 📅
- Pairing compatible devices. 📱

For weighted preferences or capacities greater than one, other optimisation models such as weighted matching or flow-based assignment may be needed. ⚠️

---

# 8. Eulerian Paths and Circuits — Visiting Every Edge Once 🔄

Now let's explore a completely different graph problem. 😭

Imagine a delivery company that must travel through every road exactly once. 🚚

The company does not necessarily need to visit every location exactly once. 📍

It must use every road exactly once. 🛣️

That distinction is extremely important. 🧠

## 8.1 What Is an Eulerian Path?

An Eulerian Path is a trail that uses every edge of a graph exactly once. 🔗

A trail is a walk that does not repeat edges. 📌

Vertices may be visited more than once. 🔄

## 8.2 What Is an Eulerian Circuit?

An Eulerian Circuit is an Eulerian Path that starts and ends at the same vertex. 🔁

Example:

```text
          A -------- B
          |          |
          |          |
          D -------- C
```

One Eulerian circuit is:

```text
A → B → C → D → A
```

Every edge is used exactly once, and we return to the starting vertex. 🎯

## 8.3 Eulerian Path vs Eulerian Circuit

| Eulerian Path | Eulerian Circuit |
|---|---|
| Uses every edge exactly once | Uses every edge exactly once |
| Start and end may differ | Start and end are the same |
| May have two odd-degree vertices in an undirected graph | Every vertex has even degree in an undirected graph |

---

# 9. Eulerian Conditions — The Mathematical Rules 📐

For an undirected graph, consider only vertices with non-zero degree. 📌

The graph must be connected within its non-isolated part. 🔗

## 9.1 Eulerian Circuit Condition

An undirected connected graph has an Eulerian circuit if and only if every vertex has even degree. 🎯

\[
\boxed{
deg(v)\equiv 0\pmod 2
}
\]

for every vertex \(v\). 📐

Example:

```text
          A -------- B
          |          |
          |          |
          D -------- C
```

Every vertex has degree 2. 🔢

Therefore, an Eulerian circuit exists. ✅

## 9.2 Eulerian Path Condition

An undirected graph has an open Eulerian path if and only if exactly two vertices have odd degree, and all non-isolated vertices belong to one connected component. 🎯

\[
\boxed{
\text{Exactly two odd-degree vertices}
}
\]

One odd-degree vertex is the starting point, and the other is the ending point. 📍

## 9.3 No Odd-Degree Vertices

If every vertex has even degree, an Eulerian circuit exists, and therefore an Eulerian path also exists. 🔁

## 9.4 More Than Two Odd-Degree Vertices

If more than two vertices have odd degree, an Eulerian path cannot exist in an undirected graph. ❌

## 9.5 Degree Example

Consider:

```text
          A
         / \
        B---C
         \ /
          D
```

The exact graph has edges:

```text
A-B
A-C
B-C
B-D
C-D
```

Degrees:

| Vertex | Degree |
|---|---:|
| A | 2 |
| B | 3 |
| C | 3 |
| D | 2 |

Exactly two vertices have odd degree. 📊

Therefore, an Eulerian path exists from B to C or from C to B. 🎯

---

# 10. Hierholzer's Algorithm — Constructing an Eulerian Path 🧭

Knowing that an Eulerian path exists is only half the problem. 🧠

We also need to construct the actual path. 🛤️

Hierholzer's Algorithm does exactly that. 🚀

## 10.1 Main Idea

The algorithm repeatedly follows unused edges and builds cycles or trail segments. 🔄

If a vertex has unused edges remaining, we can build another trail from that vertex and integrate it into the existing route. 🧩

Eventually, every edge is included exactly once. 🎯

## 10.2 Visualisation

Imagine a delivery route:

```text
A ---- B
|      |
D ---- C
```

Start at A:

```text
A → B → C → D → A
```

All edges are consumed. 🚚

The result is an Eulerian circuit. 🔁

## 10.3 C++20 Implementation for an Undirected Graph

The following implementation supports parallel edges by assigning each edge a unique ID. 🔗

```cpp
#include <iostream>
#include <vector>
#include <stack>
#include <algorithm>
#include <utility>

class EulerianGraph {
private:
    int n;
    int edgeCount = 0;

    std::vector<std::vector<std::pair<int, int>>> graph;

public:
    explicit EulerianGraph(int vertices)
        : n(vertices), graph(vertices) {}

    void addEdge(int u, int v) {
        int id = edgeCount++;

        graph[u].push_back({v, id});
        graph[v].push_back({u, id});
    }

    std::vector<int> findEulerianTrail() {
        std::vector<int> degree(n, 0);

        for (int u = 0; u < n; ++u) {
            degree[u] =
                static_cast<int>(graph[u].size());
        }

        int start = -1;
        int oddCount = 0;

        for (int u = 0; u < n; ++u) {
            if (degree[u] % 2 != 0) {
                ++oddCount;
                start = u;
            }

            if (degree[u] > 0 && start == -1) {
                start = u;
            }
        }

        if (oddCount != 0 && oddCount != 2) {
            return {};
        }

        if (edgeCount == 0) {
            return {0};
        }

        std::vector<bool> used(edgeCount, false);

        std::vector<std::size_t> index(n, 0);

        std::stack<int> st;
        std::vector<int> path;

        st.push(start);

        while (!st.empty()) {
            int u = st.top();

            while (
                index[u] < graph[u].size() &&
                used[graph[u][index[u]].second]
            ) {
                ++index[u];
            }

            if (index[u] == graph[u].size()) {
                path.push_back(u);
                st.pop();
            } else {
                auto [v, id] = graph[u][index[u]];

                ++index[u];

                if (!used[id]) {
                    used[id] = true;
                    st.push(v);
                }
            }
        }

        if (static_cast<int>(path.size()) != edgeCount + 1) {
            return {};
        }

        std::reverse(path.begin(), path.end());

        return path;
    }
};

int main() {
    EulerianGraph graph(4);

    graph.addEdge(0, 1);
    graph.addEdge(1, 2);
    graph.addEdge(2, 3);
    graph.addEdge(3, 0);

    auto path = graph.findEulerianTrail();

    for (int node : path) {
        std::cout << node << " ";
    }

    return 0;
}
```

One possible output:

```text
0 1 2 3 0
```

The implementation assumes valid zero-based vertex indices. 📌

## 10.4 Important Implementation Detail

Why do we use edge IDs? 🤔

Because an undirected edge appears in two adjacency lists. 🔗

If we only stored the neighbour vertex, handling parallel edges and tracking exactly which edge was consumed would become more complicated. ⚠️

Unique edge IDs let us mark each physical edge as used exactly once. ✅

## 10.5 Complexity

Every edge is processed a constant number of times. 🔍

Every vertex is pushed and popped a limited number of times. 📦

Therefore:

\[
\boxed{O(V+E)}
\]

Time complexity:

\[
O(V+E)
\]

Space complexity:

\[
O(V+E)
\]

The implementation above checks whether the constructed trail contains exactly \(E+1\) vertices, which also rejects disconnected non-isolated components. 📌

---

# 11. Directed Eulerian Graphs ➡️

Now let's consider directed graphs. 🧠

In a directed graph, every edge has a direction. ➡️

Therefore, we must consider both:

- In-degree. 📥
- Out-degree. 📤

## 11.1 Directed Eulerian Circuit

For a directed graph to have an Eulerian circuit, every vertex must satisfy:

\[
\boxed{
indegree(v)=outdegree(v)
}
\]

Additionally, all vertices with non-zero degree must belong to one strongly connected component when considering the directed graph's relevant connectivity. 🔗

## 11.2 Directed Eulerian Path

A directed graph has an open Eulerian path when the following degree conditions hold, along with the required connectivity of its non-isolated vertices:

Exactly one vertex has:

\[
outdegree(v)=indegree(v)+1
\]

This is the starting vertex. 📍

Exactly one vertex has:

\[
indegree(v)=outdegree(v)+1
\]

This is the ending vertex. 🎯

Every other vertex must satisfy:

\[
indegree(v)=outdegree(v)
\]

These conditions distinguish directed Eulerian paths from undirected ones. ⚠️

---

# 12. Eulerian vs Hamiltonian Paths — Don't Confuse Them! ⚠️

This is a common examination and interview trap. 😭

The two problems sound similar, but they ask different questions. 🧠

## 12.1 Eulerian Path

Uses every edge exactly once. 🔗

Vertices may repeat. 🔄

## 12.2 Hamiltonian Path

Visits every vertex exactly once. 📍

Edges may remain unused. 🚫

## 12.3 Comparison

| Property | Eulerian Path | Hamiltonian Path |
|---|---|---|
| Main Requirement | Every edge exactly once | Every vertex exactly once |
| Can Vertices Repeat? | Yes | No |
| Can Edges Remain Unused? | No | Yes |
| General Complexity | O(V+E) construction when existence conditions hold | General decision problem is NP-complete |
| Typical Algorithm | Hierholzer | Backtracking, DP or specialised methods |

A Hamiltonian Cycle visits every vertex exactly once and returns to its starting vertex. 🔁

Do not assume that the simple Eulerian degree conditions also solve Hamiltonian problems. ⚠️

---

# 13. Boolean Satisfiability — Making Logical Conditions Work 🧠

Now let's enter the logical side of graph algorithms. 😭

Imagine you are configuring a smart home. 🏠

You have two switches:

- \(A\): Heating is enabled. 🔥
- \(B\): Cooling is enabled. ❄️

Suppose your system requires at least one of them to be enabled. 🤔

This can be written as:

\[
A\lor B
\]

Here:

- \(\lor\) means OR. ➕
- \(\land\) means AND. 🔗
- \(\neg\) means NOT. 🚫

A Boolean variable can have only two values:

\[
True
\]

or:

\[
False
\]

## 13.1 What Is SAT?

SAT stands for Boolean Satisfiability. 🧠

The problem asks:

**Can we assign True or False to every Boolean variable so that the entire logical formula becomes true?** 🎯

Example:

\[
(A\lor B)\land(\neg A\lor C)
\]

We need to determine whether some assignment of A, B and C makes the formula true. 🔍

## 13.2 What Is 2-SAT?

2-SAT is a special SAT problem in which every clause contains at most two literals. 📌

A literal is either:

- A Boolean variable, such as \(A\). 🔢
- Its negation, such as \(\neg A\). 🚫

Example:

\[
(A\lor B)
\]

This clause contains two literals. ✅

Another example:

\[
(\neg A\lor C)
\]

This also contains two literals. ✅

A 2-SAT formula is usually written as:

\[
C_1\land C_2\land\cdots\land C_m
\]

where every clause contains at most two literals. 🧠

---

# 14. Understanding 2-SAT Through Real-Life Conditions 🏠

Suppose a computer system has three features:

- A = Enable Wi-Fi. 📶
- B = Enable Bluetooth. 📡
- C = Enable Battery Saver. 🔋

Assume the system has these conditions:

1. Wi-Fi or Bluetooth must be enabled. 📶
2. If Wi-Fi is enabled, Battery Saver must be enabled. 🔋
3. Bluetooth and Battery Saver cannot both be disabled. ⚠️

We can represent these conditions as:

\[
(A\lor B)
\]

\[
(\neg A\lor C)
\]

\[
(B\lor C)
\]

The entire formula becomes:

\[
(A\lor B)
\land
(\neg A\lor C)
\land
(B\lor C)
\]

We need to find an assignment satisfying every clause. 🎯

---

# 15. Implication Graph — Turning Logic into a Graph 🔗

This is the central idea behind 2-SAT. ❤️

Every clause can be transformed into implications. 🧠

Consider:

\[
(A\lor B)
\]

This means:

If A is false, B must be true. 📌

Therefore:

\[
\neg A\Rightarrow B
\]

Similarly:

\[
\neg B\Rightarrow A
\]

So one OR clause becomes two directed edges. ➡️

## 15.1 General Rule

For:

\[
\boxed{(a\lor b)}
\]

Create:

\[
\boxed{\neg a\Rightarrow b}
\]

And:

\[
\boxed{\neg b\Rightarrow a}
\]

## 15.2 Another Example

For:

\[
(A\lor\neg B)
\]

The implications are:

\[
\neg A\Rightarrow\neg B
\]

And:

\[
B\Rightarrow A
\]

## 15.3 Visualisation

Clause:

\[
(A\lor B)
\]

Implication graph:

```text
       NOT A ---------> B

       NOT B ---------> A
```

Each literal becomes a graph vertex. 📍

The graph contains directed edges representing logical implications. ➡️

## 15.4 Why Is This Useful?

Instead of directly trying every possible assignment, we transform the logical problem into a graph problem. 🧠

The graph can then be analysed using Strongly Connected Components. 🌳

---

# 16. Strongly Connected Components — Groups of Mutual Reachability 🌳

Before solving 2-SAT, we need to understand SCCs. 🧠

A Strongly Connected Component is a maximal group of vertices in a directed graph where every vertex can reach every other vertex. 🔗

Consider:

```text
A → B
↑   ↓
D ← C
```

If every node can reach every other node, these vertices form one strongly connected component. 🔄

## 16.1 Important Property

If two vertices belong to the same SCC, there is a directed path from the first to the second and from the second to the first. 🔁

## 16.2 Why Does SCC Matter in 2-SAT?

Suppose both \(A\) and \(\neg A\) belong to the same SCC. ⚠️

Then:

\[
A\Rightarrow\neg A
\]

and:

\[
\neg A\Rightarrow A
\]

Both implications are present through directed paths. 🔗

This means assigning A to either True or False eventually forces the opposite value. 😵

Therefore, no satisfying assignment exists. ❌

## 16.3 The 2-SAT Satisfiability Condition

A 2-SAT formula is satisfiable if and only if no variable and its negation belong to the same strongly connected component. 🎯

Mathematically:

\[
\boxed{
SCC(A)\neq SCC(\neg A)
}
\]

for every variable \(A\). 📐

This is the central theorem behind the SCC-based 2-SAT algorithm. ❤️

---

# 17. Kosaraju's Algorithm — Finding SCCs 🔍

Kosaraju's Algorithm finds all strongly connected components using two DFS passes. 🚀

## 17.1 Main Idea

We perform two traversals. 🔄

### First DFS — Finish Order

Run DFS on the original graph. 🔍

When a vertex finishes processing, push it into a stack or append it to an ordering list. 📦

### Second DFS — Reversed Graph

Reverse every directed edge. 🔄

Process vertices in decreasing finishing order. 📉

Run DFS on the reversed graph to identify components. 🌳

## 17.2 Visualisation

Original graph:

```text
A → B → C
↑       ↓
└───────┘
```

Reverse every edge:

```text
A ← B ← C
↑       ↓
└───────┘
```

The algorithm uses finishing order from the first DFS to select the next unexplored component in the reversed graph. 🧠

## 17.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

class SCC {
private:
    int n;

    std::vector<std::vector<int>> graph;
    std::vector<std::vector<int>> reversed;

    std::vector<bool> visited;
    std::vector<int> order;
    std::vector<int> component;

    void dfs1(int u) {
        visited[u] = true;

        for (int v : graph[u]) {
            if (!visited[v]) {
                dfs1(v);
            }
        }

        order.push_back(u);
    }

    void dfs2(int u, int id) {
        visited[u] = true;
        component[u] = id;

        for (int v : reversed[u]) {
            if (!visited[v]) {
                dfs2(v, id);
            }
        }
    }

public:
    explicit SCC(int vertices)
        : n(vertices),
          graph(vertices),
          reversed(vertices) {}

    void addEdge(int u, int v) {
        graph[u].push_back(v);
        reversed[v].push_back(u);
    }

    int findComponents() {
        visited.assign(n, false);
        order.clear();

        for (int i = 0; i < n; ++i) {
            if (!visited[i]) {
                dfs1(i);
            }
        }

        std::fill(
            visited.begin(),
            visited.end(),
            false
        );

        component.assign(n, -1);

        std::reverse(order.begin(), order.end());

        int count = 0;

        for (int u : order) {
            if (!visited[u]) {
                dfs2(u, count);
                ++count;
            }
        }

        return count;
    }

    const std::vector<int>& componentIds() const {
        return component;
    }
};
```

The code assumes zero-based vertex indices. 📌

## 17.4 Complexity

First DFS:

\[
O(V+E)
\]

Second DFS:

\[
O(V+E)
\]

Reversing the graph:

\[
O(V+E)
\]

Overall:

\[
\boxed{O(V+E)}
\]

Space:

\[
\boxed{O(V+E)}
\]

Recursive DFS may overflow the call stack on extremely deep graphs, so iterative implementations are useful for large inputs. ⚠️

---

# 18. Tarjan's Algorithm — Another SCC Technique 🔍

Tarjan's Algorithm also finds strongly connected components in:

\[
O(V+E)
\]

time. 🚀

Unlike Kosaraju, it does not require constructing a separate reversed graph. 📌

## 18.1 Main Concepts

Tarjan uses:

- Discovery time. ⏱️
- Low-link value. 🔗
- DFS stack. 📦
- Active-stack membership. 🔍

### Discovery Time

The discovery time records when a vertex is first visited. 📍

### Low-Link Value

The low-link value records the earliest discovery time reachable from a vertex through the DFS structure and suitable back edges to vertices currently on the stack. 🧠

The exact update rules are essential to correctness. ⚠️

## 18.2 Important Update Rules

When exploring a tree edge from \(u\) to an unvisited \(v\):

\[
low[u]=\min(low[u],low[v])
\]

after returning from DFS on \(v\). 🔄

When exploring an edge from \(u\) to an already visited vertex \(v\) that is still on the stack:

\[
low[u]=\min(low[u],disc[v])
\]

If:

\[
low[u]=disc[u]
\]

then \(u\) is the root of an SCC. 🎯

Pop vertices from the stack until \(u\) is removed. 📦

Those popped vertices form one SCC. 🌳

## 18.3 Complexity

Time:

\[
\boxed{O(V+E)}
\]

Space:

\[
\boxed{O(V)}
\]

excluding graph storage. 📊

## 18.4 Kosaraju vs Tarjan

| Property | Kosaraju | Tarjan |
|---|---|---|
| DFS Passes | Two | One |
| Reversed Graph | Required | Not required |
| Main Data | Finish order | Discovery and low-link |
| Complexity | O(V+E) | O(V+E) |
| Implementation | Often easier to understand | More subtle low-link logic |

Both algorithms are important SCC tools. 🧠

---

# 19. 2-SAT — Complete C++20 Solver 🧠

Now we can combine implication graphs and SCCs to build a 2-SAT solver. 🚀

## 19.1 Literal Representation

Suppose there are \(N\) Boolean variables. 🔢

We represent each variable using two graph vertices:

```text
Variable i       → True literal
Negation of i    → False literal
```

One convenient mapping is:

\[
id(x)=2x
\]

\[
id(\neg x)=2x+1
\]

The negation operation becomes:

\[
\boxed{
neg(x)=x\oplus 1
}
\]

Because toggling the last bit switches between the variable and its negation. 🔄

## 19.2 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

class TwoSAT {
private:
    int n;

    std::vector<std::vector<int>> graph;
    std::vector<std::vector<int>> reversed;

    std::vector<bool> visited;
    std::vector<int> order;
    std::vector<int> component;

    int literal(int variable, bool value) const {
        return 2 * variable + (value ? 0 : 1);
    }

    void addImplication(int u, int v) {
        graph[u].push_back(v);
        reversed[v].push_back(u);
    }

    void dfs1(int u) {
        visited[u] = true;

        for (int v : graph[u]) {
            if (!visited[v]) {
                dfs1(v);
            }
        }

        order.push_back(u);
    }

    void dfs2(int u, int id) {
        visited[u] = true;
        component[u] = id;

        for (int v : reversed[u]) {
            if (!visited[v]) {
                dfs2(v, id);
            }
        }
    }

public:
    explicit TwoSAT(int variables)
        : n(variables),
          graph(2 * variables),
          reversed(2 * variables) {}

    // Adds clause (x == xValue) OR (y == yValue).
    void addClause(
        int x,
        bool xValue,
        int y,
        bool yValue
    ) {
        int a = literal(x, xValue);
        int b = literal(y, yValue);

        addImplication(a ^ 1, b);
        addImplication(b ^ 1, a);
    }

    bool solve(std::vector<bool>& assignment) {
        int total = 2 * n;

        visited.assign(total, false);
        order.clear();

        for (int i = 0; i < total; ++i) {
            if (!visited[i]) {
                dfs1(i);
            }
        }

        std::fill(
            visited.begin(),
            visited.end(),
            false
        );

        component.assign(total, -1);

        std::reverse(order.begin(), order.end());

        int id = 0;

        for (int u : order) {
            if (!visited[u]) {
                dfs2(u, id);
                ++id;
            }
        }

        assignment.assign(n, false);

        for (int i = 0; i < n; ++i) {
            int trueNode = literal(i, true);
            int falseNode = literal(i, false);

            if (component[trueNode] ==
                component[falseNode]) {
                return false;
            }

            assignment[i] =
                component[trueNode] >
                component[falseNode];
        }

        return true;
    }
};

int main() {
    TwoSAT solver(3);

    // (A OR B)
    solver.addClause(0, true, 1, true);

    // (!A OR C)
    solver.addClause(0, false, 2, true);

    // (B OR C)
    solver.addClause(1, true, 2, true);

    std::vector<bool> answer;

    if (solver.solve(answer)) {
        std::cout << "Satisfiable\n";

        for (int i = 0; i < 3; ++i) {
            std::cout
                << "Variable " << i
                << ": "
                << (answer[i] ? "TRUE" : "FALSE")
                << '\n';
        }
    } else {
        std::cout << "Not satisfiable\n";
    }

    return 0;
}
```

One valid assignment may be printed depending on the component ordering. 📌

The exact satisfying assignment is not unique in every instance. 🧠

## 19.3 Complexity

There are \(2N\) literal vertices. 📍

Each clause contributes two directed edges. 🔗

For \(M\) clauses:

\[
V'=2N
\]

\[
E'\leq 2M
\]

Therefore:

\[
\boxed{O(N+M)}
\]

time and space. 🚀

## 19.4 Important Implementation Caveat

The assignment extraction depends on the ordering convention used by the SCC algorithm. ⚠️

The provided implementation uses Kosaraju with the first DFS on the original graph and the second DFS on the reversed graph in decreasing finishing order. 📌

If you change the SCC implementation or reverse the graph-processing order, verify the assignment rule using tests rather than copying the comparison blindly. 🧪

Always validate a returned assignment against every original clause during testing. ✅

---

# 20. Network Flow — Moving Resources Through a Network 🌊

Now imagine a water distribution network. 💧

Water travels from a source through pipes and reaches a destination. 🚰

Each pipe has a maximum capacity. 📊

For example:

```text
       A ---- 10 ---- B
       |              |
       8              7
       |              |
       C ---- 5 ----- D
```

The network has a source and a destination, and we want to transport as much water as possible without exceeding any pipe's capacity. 🎯

This is the Maximum Flow Problem. 🌊

## 20.1 What Is a Flow Network?

A flow network is a directed graph in which every edge has a non-negative capacity. ➡️

A flow network is commonly represented as:

\[
G=(V,E)
\]

with:

- Source \(s\). 📍
- Sink \(t\). 🎯
- Capacity \(c(u,v)\). 📊
- Flow \(f(u,v)\). 🌊

## 20.2 Source and Sink

The source is the vertex where flow originates. 🚰

The sink is the vertex where flow is collected. 🏁

Example:

```text
SOURCE                    SINK

   S  -------------------- T
```

Our objective is to maximise the amount of flow from \(S\) to \(T\). 📈

---

# 21. Flow Constraints — The Rules of the Network 📐

A valid flow must satisfy important mathematical conditions. 🧠

## 21.1 Capacity Constraint

Flow cannot exceed edge capacity. ⚠️

\[
\boxed{
0\leq f(u,v)\leq c(u,v)
}
\]

If a pipe can transport at most 10 litres per second, sending 12 litres per second is invalid. 🚫

## 21.2 Flow Conservation

For every vertex except the source and sink:

\[
\boxed{
\sum inflow=\sum outflow
}
\]

In simple language:

**A middle vertex cannot create or destroy flow.** 🧠

What enters must leave. 🌊

## 21.3 Flow Value

The total flow value is the net flow leaving the source:

\[
\boxed{
|f|=
\sum_v f(s,v)-\sum_v f(v,s)
}
\]

For a standard flow network with no incoming edges to the source, this simplifies to the total outgoing flow. 📊

---

# 22. Residual Graph — The Secret Behind Maximum Flow 🔄

This is one of the most important concepts in flow algorithms. ❤️

Imagine a pipe with capacity 10. 🚰

You are currently sending 6 units through it. 🌊

How much additional flow can pass through it? 🤔

\[
10-6=4
\]

That remaining capacity is called residual capacity. 📌

## 22.1 Forward Residual Capacity

For an edge \(u\rightarrow v\):

\[
\boxed{
c_f(u,v)=c(u,v)-f(u,v)
}
\]

It represents how much additional flow can be sent forward. ➡️

## 22.2 Reverse Residual Capacity

Suppose you previously sent 6 units from \(u\) to \(v\). 🌊

What if a better route becomes available and you want to reduce that earlier flow? 🤔

A reverse residual edge allows the algorithm to cancel some previously sent flow. 🔄

Its residual capacity is:

\[
\boxed{
c_f(v,u)=f(u,v)
}
\]

This reverse capacity is essential for finding globally optimal solutions. 🧠

## 22.3 Visualisation

Original edge:

```text
       U --------10--------> V
```

Current flow:

```text
       U --------6---------> V
```

Residual network:

```text
       U ----4----> V
       U <---6----- V
```

Interpretation:

- Four additional units can move forward. ➡️
- Six previously sent units can be cancelled. 🔄

## 22.4 Why Are Reverse Edges Necessary?

Suppose the algorithm makes an early decision that blocks a better final arrangement. ⚠️

A reverse edge allows it to undo that decision and redirect flow elsewhere. 🔄

Without residual reverse edges, many maximum-flow algorithms would fail to find the optimum. 🧠

---

# 23. Augmenting Paths in Flow Networks 🛤️

An augmenting path is a path from the source to the sink in the residual graph where every edge has positive residual capacity. 🌊

The additional flow that can be sent along the path is limited by its smallest residual capacity. 📉

This smallest value is called the bottleneck capacity. 🔍

Mathematically:

\[
\boxed{
\Delta=
\min_{e\in P}c_f(e)
}
\]

where \(P\) is the selected augmenting path. 📐

## 23.1 Example

```text
S ---- 8 ---- A ---- 5 ---- T
```

The maximum additional flow along this path is:

\[
\min(8,5)=5
\]

Therefore, we can augment the flow by five units. 🎯

The updated residual capacities are:

```text
S ---- 3 ---- A ---- 0 ---- T
```

Reverse capacities increase by five. 🔄

---

# 24. Ford–Fulkerson Method ⚙️

Ford–Fulkerson is a method for finding maximum flow by repeatedly finding augmenting paths. 🚀

## 24.1 Algorithm Steps

1. Start with zero flow on every edge. 🌊
2. Construct the residual graph. 🔄
3. Find a source-to-sink augmenting path. 🔍
4. Calculate the path's bottleneck capacity. 📉
5. Increase flow along forward edges. ➕
6. Increase reverse residual capacity. 🔄
7. Repeat until no augmenting path exists. 🛑

## 24.2 Visualisation

```text
             START
               |
               v
        Initial Flow = 0
               |
               v
       Build Residual Graph
               |
               v
       Find Augmenting Path
               |
          +----+----+
          |         |
         YES        NO
          |         |
          v         v
      Find Bottleneck
          |
          v
      Update Residual
          |
          v
        Repeat       |
                     v
                Maximum Flow
```

## 24.3 Complexity

For integer capacities, the basic Ford–Fulkerson method can be implemented with complexity dependent on the total flow value. 📊

A common bound is:

\[
\boxed{O(EF)}
\]

where \(F\) is the maximum flow value, assuming a suitable augmenting-path search and integral capacities. 📌

This is not a strongly polynomial bound. ⚠️

With irrational capacities, arbitrary path selection may not guarantee termination. ⚠️

Edmonds–Karp improves path selection by using BFS. 🚀

---

# 25. Edmonds–Karp Algorithm — BFS-Based Maximum Flow 🚀

Edmonds–Karp is a specific implementation of Ford–Fulkerson. 🧠

Instead of choosing any augmenting path, it always chooses a shortest augmenting path in terms of the number of edges. 🔍

It uses BFS. 🚶

## 25.1 Main Idea

1. Run BFS from source. 🔍
2. Find a path to sink using positive residual edges. 🛤️
3. Record parent information. 📍
4. Find the bottleneck capacity. 📉
5. Update forward and reverse residual capacities. 🔄
6. Repeat. 🔁

## 25.2 Why BFS?

BFS finds a path with the fewest edges in an unweighted residual graph. 📏

This creates a useful theoretical property that bounds how often residual edges can become critical. 🧠

## 25.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <algorithm>
#include <limits>

class EdmondsKarp {
private:
    struct Edge {
        int to;
        long long capacity;
        int reverseIndex;
    };

    int n;

    std::vector<std::vector<Edge>> graph;

public:
    explicit EdmondsKarp(int vertices)
        : n(vertices), graph(vertices) {}

    void addEdge(int u, int v, long long capacity) {
        int forwardIndex =
            static_cast<int>(graph[u].size());

        int reverseIndex =
            static_cast<int>(graph[v].size());

        graph[u].push_back({
            v,
            capacity,
            reverseIndex
        });

        graph[v].push_back({
            u,
            0,
            forwardIndex
        });
    }

    long long maxFlow(int source, int sink) {
        long long flow = 0;

        while (true) {
            std::vector<int> parentVertex(n, -1);
            std::vector<int> parentEdge(n, -1);

            std::queue<int> q;

            q.push(source);
            parentVertex[source] = source;

            while (!q.empty() &&
                   parentVertex[sink] == -1) {

                int u = q.front();
                q.pop();

                for (
                    int i = 0;
                    i < static_cast<int>(graph[u].size());
                    ++i
                ) {
                    const Edge& edge = graph[u][i];

                    if (edge.capacity <= 0) {
                        continue;
                    }

                    if (parentVertex[edge.to] != -1) {
                        continue;
                    }

                    parentVertex[edge.to] = u;
                    parentEdge[edge.to] = i;

                    q.push(edge.to);

                    if (edge.to == sink) {
                        break;
                    }
                }
            }

            if (parentVertex[sink] == -1) {
                break;
            }

            long long pushed =
                std::numeric_limits<long long>::max();

            for (int v = sink; v != source;
                 v = parentVertex[v]) {

                int u = parentVertex[v];
                int index = parentEdge[v];

                pushed = std::min(
                    pushed,
                    graph[u][index].capacity
                );
            }

            for (int v = sink; v != source;
                 v = parentVertex[v]) {

                int u = parentVertex[v];
                int index = parentEdge[v];

                int reverse =
                    graph[u][index].reverseIndex;

                graph[u][index].capacity -= pushed;

                graph[v][reverse].capacity += pushed;
            }

            flow += pushed;
        }

        return flow;
    }
};

int main() {
    EdmondsKarp network(4);

    network.addEdge(0, 1, 3);
    network.addEdge(0, 2, 2);
    network.addEdge(1, 2, 1);
    network.addEdge(1, 3, 2);
    network.addEdge(2, 3, 3);

    std::cout << network.maxFlow(0, 3);

    return 0;
}
```

Output:

```text
5
```

## 25.4 Understanding the Reverse Edge

Every original edge receives a reverse residual edge with initial capacity zero. 🔄

When flow is pushed forward, the reverse edge gains residual capacity. ➕

When flow is cancelled, the reverse edge loses residual capacity. 📉

This is how the algorithm can revise earlier choices. 🧠

## 25.5 Complexity

Edmonds–Karp has the standard complexity:

\[
\boxed{O(VE^2)}
\]

Time complexity:

\[
O(VE^2)
\]

Space complexity:

\[
O(V+E)
\]

The implementation stores residual edges, including reverse edges. 📦

## 25.6 Important Assumptions

This implementation assumes:

- Non-negative capacities. 📊
- Valid source and sink indices. 📍
- Source and sink are different. 🎯
- Capacity values and accumulated flow fit in `long long`. ⚠️

For a production implementation, add explicit input validation and document how self-loops and parallel edges are handled. 🛡️

---

# 26. Maximum Flow — Minimum Cut Theorem ✂️

Now comes one of the most beautiful results in graph theory. 😭❤️

A cut divides the vertices into two groups:

- Group \(S\), containing the source. 📍
- Group \(T\), containing the sink. 🎯

Every directed edge going from \(S\) to \(T\) contributes its capacity to the cut. ✂️

The capacity of the cut is:

\[
\boxed{
c(S,T)=
\sum_{u\in S,v\in T}c(u,v)
}
\]

## 26.1 Visualisation

```text
       SOURCE SIDE          SINK SIDE

       S ----5---- A   |   B ---- T
        \             |   ^
         \----3-------|---/
                      |
                   CUT
```

The cut separates the source from the sink. ✂️

Its capacity is the total capacity of original directed edges crossing from the source side to the sink side. 📊

## 26.2 Max-Flow Min-Cut Theorem

The maximum value of a flow equals the minimum capacity among all source-sink cuts. 🏆

Mathematically:

\[
\boxed{
\text{Maximum Flow}
=
\text{Minimum Cut Capacity}
}
\]

This theorem connects two seemingly different optimisation problems. 🧠

## 26.3 Why Is This Important?

It means the maximum amount that can be transported through a network is limited by its smallest separating capacity. 🌊

Imagine a highway network with a narrow bridge. 🌉

Even if all other roads are wide, the bridge may become the bottleneck. 🚧

A minimum cut identifies a bottleneck separating the source from the sink. 🔍

## 26.4 Finding a Minimum Cut After Maximum Flow

After computing maximum flow:

1. Start BFS from the source in the final residual graph. 🔍
2. Follow only edges with positive residual capacity. ➡️
3. Mark every reachable vertex as belonging to source-side set \(S\). 📍
4. All remaining vertices belong to the other side. 🎯
5. Original edges from reachable to unreachable vertices form a minimum cut. ✂️

This is an important practical application of the residual graph. 🚀

---

# 27. Dinic's Algorithm — Advanced Maximum Flow ⚡

Edmonds–Karp is conceptually simple, but it may be slow for large graphs. 🐢

Dinic's Algorithm improves maximum-flow performance using level graphs and blocking flows. 🚀

## 27.1 Main Idea

Dinic repeatedly performs two phases. 🔄

### Phase 1 — BFS Level Graph

Run BFS from the source in the residual graph. 🔍

Assign every reachable vertex a level:

\[
level[v]=level[u]+1
\]

for a valid BFS edge \(u\rightarrow v\). 📐

### Phase 2 — Blocking Flow

Use DFS to send flow through edges that move from one level to the next. 🌊

An edge \(u\rightarrow v\) is usable in the level graph when:

\[
level[v]=level[u]+1
\]

The phase ends when no more flow can be pushed through the level graph. 🛑

This is called a blocking flow. 🎯

## 27.2 Visualisation

```text
LEVEL 0       LEVEL 1       LEVEL 2       LEVEL 3

   S  --------> A ----------> C ----------> T
    \                          ^
     \                         |
      ----------> B -----------+
```

Flow moves forward through increasing levels. ➡️

The algorithm builds a level graph, pushes as much flow as possible through it, then rebuilds the level graph. 🔄

## 27.3 Why Is It Faster?

Instead of searching for only one shortest augmenting path per BFS, Dinic pushes a blocking flow through many valid paths during a phase. ⚡

## 27.4 Complexity

For general directed networks, the standard Dinic bound is:

\[
\boxed{O(V^2E)}
\]

For unit-capacity networks, stronger bounds are available, including:

\[
O(E\sqrt{E})
\]

for a common general unit-capacity bound. 📊

Other special network classes have different complexity guarantees. ⚠️

## 27.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <algorithm>
#include <limits>

class Dinic {
private:
    struct Edge {
        int to;
        long long capacity;
        int reverseIndex;
    };

    int n;

    std::vector<std::vector<Edge>> graph;
    std::vector<int> level;
    std::vector<int> ptr;

    bool bfs(int source, int sink) {
        std::fill(level.begin(), level.end(), -1);

        std::queue<int> q;

        q.push(source);
        level[source] = 0;

        while (!q.empty()) {
            int u = q.front();
            q.pop();

            for (const Edge& edge : graph[u]) {
                if (edge.capacity <= 0) {
                    continue;
                }

                if (level[edge.to] != -1) {
                    continue;
                }

                level[edge.to] = level[u] + 1;

                q.push(edge.to);
            }
        }

        return level[sink] != -1;
    }

    long long dfs(
        int u,
        int sink,
        long long pushed
    ) {
        if (pushed == 0) {
            return 0;
        }

        if (u == sink) {
            return pushed;
        }

        for (
            int& i = ptr[u];
            i < static_cast<int>(graph[u].size());
            ++i
        ) {
            Edge& edge = graph[u][i];

            if (edge.capacity <= 0) {
                continue;
            }

            if (level[edge.to] != level[u] + 1) {
                continue;
            }

            long long tr = dfs(
                edge.to,
                sink,
                std::min(pushed, edge.capacity)
            );

            if (tr == 0) {
                continue;
            }

            int reverse = edge.reverseIndex;

            edge.capacity -= tr;

            graph[edge.to][reverse].capacity += tr;

            return tr;
        }

        return 0;
    }

public:
    explicit Dinic(int vertices)
        : n(vertices),
          graph(vertices),
          level(vertices),
          ptr(vertices) {}

    void addEdge(int u, int v, long long capacity) {
        int forwardIndex =
            static_cast<int>(graph[u].size());

        int reverseIndex =
            static_cast<int>(graph[v].size());

        graph[u].push_back({
            v,
            capacity,
            reverseIndex
        });

        graph[v].push_back({
            u,
            0,
            forwardIndex
        });
    }

    long long maxFlow(int source, int sink) {
        if (source == sink) {
            return 0;
        }

        long long flow = 0;

        while (bfs(source, sink)) {
            std::fill(ptr.begin(), ptr.end(), 0);

            while (true) {
                long long pushed = dfs(
                    source,
                    sink,
                    std::numeric_limits<long long>::max()
                );

                if (pushed == 0) {
                    break;
                }

                flow += pushed;
            }
        }

        return flow;
    }
};

int main() {
    Dinic network(4);

    network.addEdge(0, 1, 3);
    network.addEdge(0, 2, 2);
    network.addEdge(1, 2, 1);
    network.addEdge(1, 3, 2);
    network.addEdge(2, 3, 3);

    std::cout << network.maxFlow(0, 3);

    return 0;
}
```

Output:

```text
5
```

## 27.6 Implementation Notes

The `ptr` array remembers which adjacency edge each DFS should examine next during the current level-graph phase. 📍

This avoids repeatedly reconsidering edges that have already been proven unusable in that phase. ⚙️

The code uses recursive DFS, so extremely deep level graphs may require an iterative implementation. ⚠️

## 27.7 Complexity

For a general directed graph:

\[
\boxed{O(V^2E)}
\]

Space:

\[
\boxed{O(V+E)}
\]

The practical performance is often much better than the worst-case bound. ⚡

---

# 28. Flow-Based Bipartite Matching 🤝

Now let's connect two topics we have already studied. 🔥

Maximum bipartite matching can also be represented as a maximum-flow problem. 🌊

This is a powerful example of converting one problem into another. 🧠

## 28.1 Original Matching Problem

Suppose we have:

```text
LEFT SIDE                 RIGHT SIDE

    A1 ---------------------- B1
    A1 ---------------------- B2

    A2 ---------------------- B2
    A2 ---------------------- B3

    A3 ---------------------- B1
```

We want the maximum number of matching edges. 🎯

## 28.2 Convert It into a Flow Network

Create:

- A source \(S\). 📍
- A vertex for every left-side node. 🔵
- A vertex for every right-side node. 🟢
- A sink \(T\). 🎯

Add edges:

1. Source to every left vertex, capacity 1. 🔗
2. Every allowed left-to-right connection, capacity 1. 🔗
3. Every right vertex to sink, capacity 1. 🔗

Visualisation:

```text
                SOURCE
                   |
            +------+------+ 
            |      |      |
           A1     A2     A3
           | \    / \     |
           |  \  /   \    |
           B1  B2    B3
            \   |     /
             \  |    /
               SINK
```

The maximum flow equals the maximum matching size. 🎯

## 28.3 Why Does This Work?

Capacity 1 on source-to-left edges ensures each left vertex participates at most once. 🔒

Capacity 1 on right-to-sink edges ensures each right vertex participates at most once. 🔒

Capacity 1 on matching edges ensures every selected relationship carries at most one unit. 🔗

Therefore, every unit of flow corresponds to one matched pair. 🤝

## 28.4 Applications

- Student-project assignment. 🎓
- Worker-job assignment. 👷
- Basic resource allocation. 🏗️
- Matching in scheduling systems. 📅

For weighted assignments, use a minimum-cost maximum-flow model or another suitable weighted matching algorithm. ⚖️

---

# 29. Advanced Matching — Weighted Matching and Assignment Problems ⚖️

So far, we have maximised the number of selected matching edges. 🔗

But what if every possible assignment has a different cost? 🤔

Example:

| Worker | Job A | Job B | Job C |
|---|---:|---:|---:|
| Worker 1 | 5 | 8 | 6 |
| Worker 2 | 7 | 4 | 9 |
| Worker 3 | 6 | 3 | 5 |

Suppose the numbers represent assignment costs. 💰

We want to assign every worker to a different job while minimising the total cost. 🎯

This is an assignment problem. 📊

## 29.1 Hungarian Algorithm

The Hungarian Algorithm solves the classical square assignment problem in:

\[
\boxed{O(N^3)}
\]

time. ⚡

It finds a minimum-cost perfect matching in a complete bipartite graph with suitable cost representation. 🤝

## 29.2 Weighted Matching vs Maximum Cardinality Matching

| Maximum Cardinality Matching | Minimum-Cost Assignment |
|---|---|
| Maximise number of matched pairs | Minimise total assignment cost |
| Edge weights are not required | Edge costs are important |
| Kuhn / Hopcroft–Karp | Hungarian Algorithm or min-cost flow |

## 29.3 Important Distinction

The Hungarian Algorithm is not simply a faster version of Kuhn's Algorithm. ⚠️

They solve related but different optimisation problems. 🧠

---

# 30. Minimum-Cost Maximum Flow — Matching with Costs 💰

Suppose each possible assignment has:

- A capacity. 📊
- A cost per unit of flow. 💰

Now we want to send the maximum possible flow while minimising its total cost. 🎯

This is the Minimum-Cost Maximum-Flow Problem. 🌊

## 30.1 Example

```text
SOURCE
  |
  | cost = 2
  v
  A
  |
  | cost = 5
  v
 SINK
```

The cost of sending one unit along this path is:

\[
2+5=7
\]

If another path has a total cost of 4, we prefer that path when minimising cost, subject to capacity and flow requirements. 💰

## 30.2 Main Techniques

Common approaches include:

- Successive shortest augmenting paths. 🛤️
- Bellman–Ford-based shortest paths. 🔍
- Potentials with Dijkstra. ⚡
- Residual networks with negative-cost reverse edges. 🔄

## 30.3 Why Can Reverse Edges Have Negative Cost?

If we send flow through an edge with cost \(c\), reversing that flow should cancel its cost. 🔄

Therefore, the reverse residual edge has cost:

\[
-c
\]

This allows earlier decisions to be corrected while optimising the total cost. 🧠

## 30.4 When Is It Useful?

- Worker-job allocation with different costs. 👷
- Transportation planning. 🚚
- Production scheduling. 🏭
- Resource distribution. 🏗️
- Cost-aware network routing. 🌐

---

# 31. Graph Problem Recognition — Which Algorithm Should You Use? 🧠

This is where algorithmic thinking becomes important. 💡

| Problem Description | Possible Technique |
|---|---|
| Assign people to distinct jobs | Bipartite Matching |
| Maximise number of valid pairs | Maximum Matching |
| Large bipartite matching | Hopcroft–Karp |
| Use every edge exactly once | Eulerian Path |
| Return to starting vertex using every edge once | Eulerian Circuit |
| Visit every vertex exactly once | Hamiltonian Path |
| Solve clauses containing at most two literals | 2-SAT |
| Find groups of mutual reachability | SCC |
| Maximise flow through a capacity network | Maximum Flow |
| Find the smallest source-sink separating capacity | Minimum Cut |
| Maximise flow in a large network | Dinic |
| Find a minimum-cost assignment | Hungarian Algorithm |
| Maximise flow and minimise cost | Min-Cost Max-Flow |

Do not choose an algorithm only because its name sounds familiar. 😭

First identify the mathematical structure of the problem. 🧠

---

# 32. Complexity Comparison — Advanced Graph Algorithms 📊

| Algorithm | Main Problem | Typical Time Complexity |
|---|---|---:|
| Kuhn's Algorithm | Bipartite Maximum Matching | O(VL × E) |
| Hopcroft–Karp | Bipartite Maximum Matching | O(E√V) |
| Hierholzer | Eulerian Path / Circuit | O(V + E) |
| Kosaraju | Strongly Connected Components | O(V + E) |
| Tarjan | Strongly Connected Components | O(V + E) |
| SCC-Based 2-SAT | Boolean Satisfiability | O(N + M) |
| Ford–Fulkerson | Maximum Flow | O(EF) for integer capacities |
| Edmonds–Karp | Maximum Flow | O(VE²) |
| Dinic | Maximum Flow | O(V²E) general bound |
| Hungarian Algorithm | Classical Assignment Problem | O(N³) |

Where:

- \(V\) = number of vertices. 📍
- \(E\) = number of edges. 🔗
- \(F\) = maximum flow value for the stated Ford–Fulkerson bound. 🌊
- \(N\) = number of variables or assignment elements, depending on the problem. 🔢
- \(M\) = number of clauses in 2-SAT. 🧠

Complexity can differ for specialised graph classes and alternative implementations. ⚠️

---

# 33. Systems Engineering Applications 🐧

Now let's connect advanced graph algorithms with real software systems. 💻

## 33.1 Resource Allocation

An operating environment may need to assign limited resources to competing tasks. 🏗️

Bipartite matching can model one-to-one assignment problems. 🤝

For capacities greater than one or weighted costs, flow-based formulations may be more appropriate. 🌊

## 33.2 Network Routing

A network contains nodes, links and capacity restrictions. 🌐

Maximum-flow algorithms can help analyse throughput and bottlenecks. 📊

## 33.3 Dependency and Configuration Systems

Logical constraints may determine whether a configuration is valid. ⚙️

2-SAT can solve systems where constraints are expressible as clauses with at most two literals. 🧠

## 33.4 Build and Scheduling Systems

Graph algorithms can help represent dependencies and ordering restrictions. 📦

Matching can assign tasks to workers or machines under one-to-one eligibility constraints. 🤝

More complex scheduling problems may require flow, integer programming or other optimisation techniques. ⚖️

## 33.5 Android and Linux Engineering

Advanced graph concepts are useful when investigating:

- Resource-allocation models. 🧠
- Dependency resolution. 📦
- Network structures. 🌐
- Configuration constraints. ⚙️
- System scheduling models. 📅
- Compiler and build graphs. 🔧

Actual operating-system implementations may use specialised algorithms and data structures rather than directly using these textbook algorithms. 📌

---

# 34. C++20 Engineering Practices for Advanced Graph Algorithms 💻

Advanced graph implementations can become complicated. 🧠

Correctness, memory management and testing are essential. 🛡️

## 34.1 Use Appropriate Numeric Types

Flow capacities and total flow can exceed the range of a 32-bit integer. ⚠️

Prefer:

```cpp
long long capacity;
long long flow;
```

when constraints require it. 📊

## 34.2 Avoid Recursive Stack Overflow

Recursive DFS can become dangerous on very deep graphs. ⚠️

For large inputs, consider:

- Iterative DFS. 🔄
- Explicit stacks. 📦
- Iterative SCC implementations. 🌳
- Carefully designed iterative flow traversal where necessary. ⚙️

## 34.3 Track Reverse Edges Correctly

Residual networks depend on correctly identifying reverse edges. 🔄

A wrong reverse index can corrupt the entire flow calculation. 🐛

## 34.4 Distinguish Parallel Edges

Graphs may contain multiple edges between the same pair of vertices. 🔗

Algorithms must handle them according to their graph model. 📌

For Eulerian algorithms, unique edge IDs are particularly useful. 🔍

## 34.5 Validate Results

For matching:

- Verify that no vertex is matched more than once. 🤝
- Verify every selected edge exists. 🔗
- Verify matching size. 📊

For Eulerian paths:

- Verify every original edge is used exactly once. 🛣️
- Verify consecutive vertices are connected by the corresponding edge. 🔍

For 2-SAT:

- Verify every original clause is satisfied by the returned assignment. 🧠

For maximum flow:

- Verify capacity constraints. 📊
- Verify flow conservation. 🌊
- Verify the source-sink flow value. 🎯
- Compare with a minimum cut on small test graphs. ✂️

---

# 35. AKTU Examination Preparation 🎓

This module is advanced, but its fundamental definitions and algorithms are useful for university-level graph theory. 📚

## Important Theory Questions

1. Define bipartite graph with an example. 📝
2. Define matching and maximum matching. 🔗
3. Differentiate between maximal and maximum matching. ⚖️
4. Explain augmenting paths. 🔄
5. Explain Kuhn's Algorithm. ⚙️
6. Define Eulerian path and Eulerian circuit. 🛤️
7. State the Eulerian conditions for undirected graphs. 📐
8. Explain Hierholzer's Algorithm. 🧭
9. Differentiate between Eulerian and Hamiltonian paths. ⚖️
10. Define Boolean satisfiability. 🧠
11. Explain 2-SAT using implication graphs. 🔗
12. Define strongly connected components. 🌳
13. Explain Kosaraju's Algorithm. 🔍
14. Explain maximum flow. 🌊
15. What is a residual graph? 🔄
16. Explain Ford–Fulkerson. ⚙️
17. Explain Edmonds–Karp. 🚀
18. State the Max-Flow Min-Cut Theorem. ✂️
19. Explain Dinic's Algorithm. ⚡
20. Explain the assignment problem. 💰

## Important Comparison Questions

| Comparison | Key Difference |
|---|---|
| Eulerian vs Hamiltonian | Edges vs vertices |
| Maximal vs Maximum Matching | Locally non-extendable vs globally largest |
| Kuhn vs Hopcroft–Karp | Single augmenting-path searches vs phased shortest augmenting paths |
| Kosaraju vs Tarjan | Two DFS passes vs one DFS pass |
| Ford–Fulkerson vs Edmonds–Karp | General augmenting-path selection vs BFS |
| Edmonds–Karp vs Dinic | One shortest augmenting path per BFS vs blocking flow |

## Examination Answer Structure

For a graph algorithm question, write:

1. Definition. 📝
2. Problem statement. 🎯
3. Graph representation. 🕸️
4. Algorithm idea. 💡
5. Mathematical conditions or recurrence. 📐
6. Step-by-step procedure. 🔢
7. Worked example. 🧮
8. Complexity analysis. ⏱️
9. Applications. 🌍

---

# 36. GATE Preparation 🧠

Focus on mathematical reasoning and algorithmic properties. 📚

| Topic | Important Concepts |
|---|---|
| Bipartite Graphs | Two-colouring and odd-cycle characterisation |
| Matching | Augmenting paths and Berge's Lemma |
| Eulerian Graphs | Degree conditions |
| SCC | Reachability and component decomposition |
| 2-SAT | Implication graph and SCC condition |
| Maximum Flow | Capacity and conservation |
| Residual Graph | Forward and reverse capacities |
| Minimum Cut | Cut capacity |
| Max-Flow Min-Cut | Equality theorem |
| Dinic | Level graph and blocking flow |

## Important Mathematical Exercises

1. Prove the undirected Eulerian circuit degree condition. 📐
2. Explain why an undirected graph with exactly two odd-degree vertices can have an Eulerian path. 🧠
3. Derive the 2-SAT implication transformation. 🔗
4. Prove the SCC-based 2-SAT contradiction condition. 📚
5. Explain why reverse residual edges are necessary. 🔄
6. Calculate the bottleneck of an augmenting path. 🌊
7. Determine the capacity of a source-sink cut. ✂️
8. Explain why maximum flow cannot exceed the capacity of any source-sink cut. 🎯

---

# 37. Industry and LeetCode Preparation 💼

These problem families are useful for developing advanced algorithmic problem-solving skills. 🚀

## Matching Problems

- Maximum Bipartite Matching. 🔗
- Assignment Problems. 👷
- Pairing with Constraints. 🤝
- Matching-Based Scheduling. 📅

## Eulerian Problems

- Reconstruct an Itinerary. ✈️
- Find an Eulerian Path. 🛤️
- Find an Eulerian Circuit. 🔄
- Use Every Directed Edge Exactly Once. ➡️

## 2-SAT Problems

- Satisfiability of Boolean Expressions. 🧠
- Variable Assignment with Constraints. 🔐
- Configuration Validation. ⚙️
- Implication Graph Problems. 🔗

## Flow Problems

- Maximum Network Flow. 🌊
- Minimum Cut. ✂️
- Disjoint Paths. 🛤️
- Capacity-Constrained Assignment. 🏗️
- Minimum-Cost Maximum Flow. 💰

---

# 38. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Bipartite Graphs and Matching | 15 |
| Augmenting Paths and Kuhn | 10 |
| Hopcroft–Karp | 8 |
| Eulerian Paths and Circuits | 12 |
| Hamiltonian Problems | 8 |
| SCC and Graph Condensation | 12 |
| 2-SAT | 12 |
| Ford–Fulkerson and Edmonds–Karp | 10 |
| Dinic and Advanced Flow | 15 |
| Assignment and Min-Cost Flow | 10 |
| Integrated Graph Challenges | 8 |
| **Total** | **120** |

These are recommended practice targets rather than a claim that every possible problem has been covered. 📌

## Difficulty Progression

| Level | Focus |
|---|---|
| Easy | Bipartite checking, graph degrees and basic Eulerian conditions |
| Medium | Kuhn, Hierholzer and Kosaraju |
| Hard | Hopcroft–Karp, 2-SAT and Edmonds–Karp |
| Advanced | Dinic, weighted assignment and minimum-cost flow |

---

# 39. Engineering Project — GraphCore Advanced 🕸️

Now let's build something practical. 🚀

## Project Name

**GraphCore Advanced — Matching, Logic and Flow Engine**

## Objective

Develop a reusable C++20 graph library supporting advanced graph optimisation techniques. 💻

## Component 1 — Matching Engine

Implement:

- Bipartite graph representation. 🔗
- Maximum matching. 🎯
- Augmenting-path search. 🔄
- Kuhn's Algorithm. ⚙️
- Hopcroft–Karp. 🚀
- Matching validation. 🧪

## Component 2 — Eulerian Engine

Implement:

- Degree analysis. 📊
- Eulerian path detection. 🔍
- Eulerian circuit detection. 🔁
- Hierholzer's Algorithm. 🧭
- Directed Eulerian traversal. ➡️

## Component 3 — Logical Constraint Engine

Implement:

- Boolean variable representation. 🧠
- Clause construction. 📝
- Implication graph. 🔗
- SCC decomposition. 🌳
- 2-SAT solver. 🎯
- Assignment verification. ✅

## Component 4 — Network Flow Engine

Implement:

- Flow network representation. 🌊
- Residual graph. 🔄
- Ford–Fulkerson. ⚙️
- Edmonds–Karp. 🚀
- Dinic's Algorithm. ⚡
- Minimum-cut extraction. ✂️

## Component 5 — Optimisation Engine

Implement:

- Flow-based bipartite matching. 🤝
- Assignment problem solver. 💰
- Minimum-cost maximum-flow foundation. 📊
- Performance comparisons. 📈

## Project Evaluation

| Component | Weight |
|---|---:|
| Algorithm Correctness | 25% |
| Mathematical Understanding | 20% |
| Implementation Quality | 15% |
| Complexity Analysis | 15% |
| Testing and Debugging | 15% |
| Documentation | 10% |

---

# 40. Thinking Skills Laboratory 🧠

Now let's test whether you actually understand these concepts. 😈

## Challenge 1 — Matching

Suppose a matching contains these edges:

```text
A1 — B1
A2 — B2
A3 — B3
```

Can we add another edge involving A1? 🤔

**Answer:** ❌

No, because A1 is already matched and a matching cannot contain two edges sharing the same endpoint. 🔗

## Challenge 2 — Augmenting Path

What happens when we reverse the matched and unmatched status of every edge along an augmenting path? 🔄

**Answer:** 🎯

The matching size increases by exactly one because an augmenting path starts and ends with unmatched edges and alternates between unmatched and matched edges. 🧠

## Challenge 3 — Eulerian Circuit

An undirected connected graph has vertex degrees:

```text
2, 4, 2, 6, 4
```

Does an Eulerian circuit exist? 🤔

**Answer:** ✅

Every degree is even, so an Eulerian circuit exists. 🔁

## Challenge 4 — Eulerian Path

An undirected connected graph has degrees:

```text
3, 2, 2, 3
```

Does an Eulerian path exist? 🤔

**Answer:** ✅

Exactly two vertices have odd degree, so an open Eulerian path exists. 🛤️

## Challenge 5 — Eulerian vs Hamiltonian

Which path uses every edge exactly once? 🤔

**Answer:** 🌳

Eulerian Path. 🔗

## Challenge 6 — 2-SAT

What does the clause:

\[
(A\lor B)
\]

produce in an implication graph? 🤔

**Answer:** 🔗

\[
\neg A\Rightarrow B
\]

And:

\[
\neg B\Rightarrow A
\]

## Challenge 7 — SCC in 2-SAT

If variable A and its negation belong to the same SCC, is the formula satisfiable? 🤔

**Answer:** ❌

No, because each literal implies the other, making both possible assignments contradictory. 🧠

## Challenge 8 — Residual Capacity

An edge has capacity 15 and currently carries flow 9. 🌊

What is its forward residual capacity? 🤔

**Answer:**

\[
15-9=6
\]

\[
\boxed{6}
\]

## Challenge 9 — Bottleneck Capacity

An augmenting path has residual capacities:

```text
10, 7, 4, 9
```

How much additional flow can be pushed? 🤔

**Answer:**

\[
\min(10,7,4,9)=4
\]

\[
\boxed{4}
\]

## Challenge 10 — Maximum Flow and Minimum Cut

If the minimum cut capacity is 12, what is the maximum flow? 🤔

**Answer:** 🏆

By the Max-Flow Min-Cut Theorem:

\[
\boxed{12}
\]

---

# 41. Mini Assessment 📝

### Q1

What is a matching? 🔗

A. A set of edges sharing every endpoint  
B. A set of edges with no shared endpoints  
C. A set of vertices forming a cycle  
D. A set of directed paths  

### Q2

Which algorithm finds maximum bipartite matching using BFS and DFS phases? 🚀

A. Dijkstra  
B. Hopcroft–Karp  
C. Kruskal  
D. Floyd–Warshall  

### Q3

An undirected connected graph has an Eulerian circuit when: 🔁

A. Every vertex has odd degree  
B. Exactly two vertices have odd degree  
C. Every vertex has even degree  
D. Every vertex has degree one  

### Q4

Which algorithm constructs an Eulerian path or circuit? 🧭

A. Hierholzer  
B. Prim  
C. Bellman–Ford  
D. Quick Sort  

### Q5

What does a Hamiltonian path visit exactly once? 📍

A. Every edge  
B. Every vertex  
C. Every connected component  
D. Every cycle  

### Q6

Which technique is used by the standard SCC-based 2-SAT algorithm? 🧠

A. Binary Search  
B. Strongly Connected Components  
C. Minimum Spanning Tree  
D. Heap Sort  

### Q7

What is the standard time complexity of Kosaraju's Algorithm? 🌳

A. O(V²)  
B. O(E²)  
C. O(V + E)  
D. O(VE)  

### Q8

What is the purpose of reverse residual edges? 🔄

A. Increase all capacities  
B. Cancel or revise previously sent flow  
C. Delete vertices  
D. Find connected components  

### Q9

Which algorithm uses BFS to find shortest augmenting paths in maximum flow? 🌊

A. Edmonds–Karp  
B. Prim  
C. Tarjan  
D. Hierholzer  

### Q10

What is the general worst-case complexity of Dinic's Algorithm? ⚡

A. O(V + E)  
B. O(E log V)  
C. O(V²E)  
D. O(V³E²)  

## Answer Key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | C |
| Q4 | A |
| Q5 | B |
| Q6 | B |
| Q7 | C |
| Q8 | B |
| Q9 | A |
| Q10 | C |

---

# 42. Module 34 Completion Checklist ✅

## Bipartite Matching

- [ ] Understand bipartite graphs.
- [ ] Understand maximum matching.
- [ ] Differentiate maximal and maximum matching.
- [ ] Understand augmenting paths.
- [ ] Understand Berge's Lemma.
- [ ] Implement Kuhn's Algorithm.
- [ ] Understand Hopcroft–Karp.
- [ ] Understand matching applications.

## Eulerian Algorithms

- [ ] Understand Eulerian paths.
- [ ] Understand Eulerian circuits.
- [ ] Derive undirected degree conditions.
- [ ] Understand directed Eulerian conditions.
- [ ] Implement Hierholzer's Algorithm.
- [ ] Differentiate Eulerian and Hamiltonian paths.
- [ ] Validate every edge in an Eulerian result.

## SCC and 2-SAT

- [ ] Understand Boolean variables and literals.
- [ ] Understand SAT and 2-SAT.
- [ ] Convert clauses into implications.
- [ ] Understand implication graphs.
- [ ] Implement Kosaraju's Algorithm.
- [ ] Understand Tarjan's Algorithm.
- [ ] Implement an SCC-based 2-SAT solver.
- [ ] Verify satisfying assignments.

## Network Flow

- [ ] Understand flow networks.
- [ ] Understand source and sink.
- [ ] Understand capacity constraints.
- [ ] Understand flow conservation.
- [ ] Understand residual graphs.
- [ ] Understand augmenting paths.
- [ ] Understand bottleneck capacity.
- [ ] Implement Edmonds–Karp.
- [ ] Understand Ford–Fulkerson.
- [ ] Implement Dinic.
- [ ] Understand minimum cuts.
- [ ] Understand Max-Flow Min-Cut.

## Advanced Optimisation

- [ ] Convert bipartite matching into maximum flow.
- [ ] Understand weighted matching.
- [ ] Understand the assignment problem.
- [ ] Understand the Hungarian Algorithm.
- [ ] Understand minimum-cost maximum flow.

## Engineering

- [ ] Complete GraphCore Advanced.
- [ ] Test sparse and dense graphs.
- [ ] Test parallel edges.
- [ ] Test disconnected graphs.
- [ ] Test zero-capacity edges.
- [ ] Test large capacities.
- [ ] Analyse memory and runtime.
- [ ] Document algorithm assumptions.

---

# 43. Final Mental Model — Advanced Graph Algorithms 🧠

Let's connect everything into one picture. 🚀

```text
                    ADVANCED GRAPH ALGORITHMS
                               |
           +-------------------+-------------------+
           |                   |                   |
           v                   v                   v
       MATCHING             EULERIAN              2-SAT
           |                   |                   |
           |                   |                   |
      Bipartite Graph      Every Edge Once     Boolean Logic
           |                   |                   |
      Augmenting Path      Degree Conditions    Implication Graph
           |                   |                   |
        Kuhn              Hierholzer              SCC
           |                   |                   |
    Hopcroft–Karp          Euler Circuit        Satisfiability
           |
           |
           +-------------------+-------------------+
                               |
                               v
                         NETWORK FLOW
                               |
                   +-----------+-----------+
                   |           |           |
                   v           v           v
                Residual    Augmenting    Capacity
                 Graph        Paths       Constraints
                   |           |           |
                   +-----------+-----------+
                               |
                               v
                       MAXIMUM FLOW
                               |
                    +----------+----------+
                    |                     |
                    v                     v
                Edmonds–Karp            Dinic
                    |                     |
                    +----------+----------+
                               |
                               v
                         MINIMUM CUT
                               |
                               v
                       OPTIMISATION
                               |
                  +------------+------------+
                  |                         |
                  v                         v
             Assignment              Min-Cost Flow
```

## The Core Mental Models ❤️

| Topic | Remember It As |
|---|---|
| Bipartite Matching | Pair two groups without conflicts |
| Augmenting Path | Rearrange existing matches to create one more match |
| Kuhn's Algorithm | DFS-based matching improvement |
| Hopcroft–Karp | Improve multiple shortest augmenting paths in phases |
| Eulerian Path | Use every edge exactly once |
| Hamiltonian Path | Visit every vertex exactly once |
| Hierholzer | Construct an Eulerian route |
| 2-SAT | Solve two-literal Boolean constraints using graph reachability |
| SCC | Find groups of mutual reachability |
| Residual Graph | Track what flow can still move or be cancelled |
| Edmonds–Karp | BFS-based maximum flow |
| Dinic | Level graph and blocking flow |
| Minimum Cut | Find the capacity bottleneck separating source and sink |

The biggest lesson of this module is that **advanced graph algorithms are often about transforming a difficult problem into a graph structure whose mathematical properties make an efficient solution possible.** 🧠

---

# Module 34 — Advanced Graph Algorithms 🕸️

**Stage:** VII — Advanced Concepts  
**Track:** Advanced Algorithmic Concepts  
**Priority:** High 🔴  
**Previous Module:** Module 33 — Advanced Tree Algorithms 🌳  
**Next Module:** Module 35 — Advanced Range Query Structures 📊

> **Your next engineering challenge:** Stop seeing graphs as collections of vertices and edges, and start seeing them as models for relationships, constraints, assignments, routes and resource optimisation. 🚀
