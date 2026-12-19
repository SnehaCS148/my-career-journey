# Module 38 — Advanced Computational Geometry & Spatial Algorithms 📐

> **Teaching computers how to understand points, lines, shapes, distances, intersections and geometric relationships through algorithms.** 🌍

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 38 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Coordinate Geometry, Vectors, Basic Mathematics, Complexity Analysis, Sorting, Searching and Graph Fundamentals |
| Main Focus | Points, Lines, Geometry, Convex Hull, Intersections, Closest Pair, Sweep Line, Spatial Searching and Geometric Optimisation |

---

# 0. Welcome to the Geometry Laboratory 🌍

Imagine you're developing a 2D game. 🎮

There are two characters moving around a screen. 🏃

Your computer must answer:

- Are the characters touching? 🤔
- Did one character collide with a wall? 🧱
- Is a point inside a building-shaped region? 🏠
- What is the shortest distance between two objects? 📏
- Does a laser beam intersect an obstacle? 🔦

Your computer doesn't naturally understand what a circle or triangle looks like. 😭

It understands numerical data and mathematical relationships. 🔢

Computational Geometry converts geometric questions into mathematical operations that computers can execute. 🧠

## 0.1 What Is Computational Geometry?

Computational Geometry is the study of algorithms that solve problems involving geometric objects. 📐

These objects include:

- Points. 📍
- Lines. 📏
- Line segments. ➖
- Circles. ⭕
- Triangles. 🔺
- Polygons. 🔷
- Rectangles. ▫️
- Curves and surfaces. 🌊
- Three-dimensional objects. 🧊

## 0.2 Geometry vs Computational Geometry

| Geometry | Computational Geometry |
|---|---|
| Studies shapes mathematically. 📐 | Designs algorithms for geometric problems. 💻 |
| Calculates distances and angles. 📏 | Computes distances and geometric relationships efficiently. ⚡ |
| Studies intersections. ✖️ | Detects intersections algorithmically. 🔍 |
| Studies polygons. 🔷 | Constructs and analyses polygons using code. 🧠 |

## 0.3 The Spatial Algorithm Universe 🌌

```text
             COMPUTATIONAL GEOMETRY
                       |
          +------------+------------+
          |            |            |
          v            v            v
       POINTS        LINES        SHAPES
          |            |            |
          v            v            v
       DISTANCE    INTERSECTION   POLYGONS
          |            |            |
          +------------+------------+
                       |
                       v
                GEOMETRIC ALGORITHMS
                       |
          +------------+------------+
          |            |            |
          v            v            v
      CONVEX HULL  CLOSEST PAIR  SWEEP LINE
          |            |            |
          +------------+------------+
                       |
                       v
                SPATIAL STRUCTURES
                       |
          +------------+------------+
          |            |            |
          v            v            v
        KD-TREE      QUADTREE     BVH
```

---

# 1. Coordinate Geometry — Teaching Computers Where Things Are 📍

Before calculating distances or detecting collisions, we need a way to describe locations. 🧠

We use a coordinate system. 📐

## 1.1 What Is a Coordinate System?

Imagine a classroom floor. 🏫

You want to describe the position of a student sitting somewhere in the room. 🪑

Instead of saying:

"That student is near the window, a little to the left."

You can assign numerical coordinates. 🔢

For example:

\[
P=(3,4)
\]

This means:

- Move 3 units along the horizontal axis. ➡️
- Move 4 units along the vertical axis. ⬆️

## 1.2 Cartesian Coordinate System

A two-dimensional Cartesian coordinate system contains:

- X-axis: horizontal direction. ↔️
- Y-axis: vertical direction. ↕️
- Origin: point \((0,0)\). 🎯

```text
                    Y
                    ^
                    |
              5     |
              4     |       P(3,4)
              3     |
              2     |
              1     |
    <---------+--------------------> X
             (0,0)
             -1
```

A point is represented as:

\[
P=(x,y)
\]

Where:

- \(x\) represents horizontal position. ➡️
- \(y\) represents vertical position. ⬆️

## 1.3 Four Quadrants

The coordinate plane contains four quadrants. 🔢

```text
                 Y
                 ^
          II     |     I
                 |
       (-,+)     |    (+,+)
                 |
    -------------+-------------> X
                 |
       (-,-)     |    (+,-)
                 |
          III    |     IV
```

| Quadrant | X | Y |
|---|---|---|
| I | Positive | Positive |
| II | Negative | Positive |
| III | Negative | Negative |
| IV | Positive | Negative |

## 1.4 Representing a Point in C++20

```cpp
#include <iostream>

struct Point {
    double x;
    double y;
};

int main() {
    Point p{3.0, 4.0};

    std::cout << p.x << " " << p.y;
}
```

Output:

```text
3 4
```

A geometric point can therefore be represented using two numbers. 💻

## 1.5 Three-Dimensional Coordinates

In 3D geometry, we introduce another coordinate. 🧊

\[
P=(x,y,z)
\]

Where:

- \(x\): horizontal position. ↔️
- \(y\): vertical position. ↕️
- \(z\): depth. 📦

Applications include:

- 3D games. 🎮
- Robotics. 🤖
- CAD software. 🏗️
- Computer graphics. 🖥️
- Spatial simulations. 🌍

---

# 2. Distance Between Two Points 📏

Suppose two people are standing at different locations. 🚶

You want to calculate the straight-line distance between them. 🧠

Consider:

\[
A=(1,2)
\]

\[
B=(4,6)
\]

How far apart are they? 🤔

## 2.1 Pythagorean Theorem

Remember the right-angled triangle from school? 📐

\[
a^2+b^2=c^2
\]

Here:

- \(a\): horizontal difference. ↔️
- \(b\): vertical difference. ↕️
- \(c\): straight-line distance. 📏

For two points:

\[
A=(x_1,y_1)
\]

\[
B=(x_2,y_2)
\]

Horizontal difference:

\[
\Delta x=x_2-x_1
\]

Vertical difference:

\[
\Delta y=y_2-y_1
\]

Therefore:

\[
d^2=(x_2-x_1)^2+(y_2-y_1)^2
\]

And:

\[
\boxed{
d=\sqrt{(x_2-x_1)^2+(y_2-y_1)^2}
}
\]

## 2.2 Visual Dry Run

```text
             B(4,6)
               *
              /|
             / |
            /  | 4
           /   |
          /____|
       A(1,2)

           3
```

Horizontal difference:

\[
4-1=3
\]

Vertical difference:

\[
6-2=4
\]

Therefore:

\[
d=\sqrt{3^2+4^2}
\]

\[
d=\sqrt{9+16}
\]

\[
\boxed{d=5}
\]

## 2.3 C++20 Implementation

```cpp
#include <iostream>
#include <cmath>

struct Point {
    double x, y;
};

double distance(Point a, Point b) {
    double dx = a.x - b.x;
    double dy = a.y - b.y;

    return std::hypot(dx, dy);
}

int main() {
    Point a{1, 2};
    Point b{4, 6};

    std::cout << distance(a, b);
}
```

Output:

```text
5
```

`std::hypot` is useful because it calculates the hypotenuse with better numerical robustness than directly evaluating the square-root expression. 📌

## 2.4 Squared Distance

Sometimes we don't need the actual distance. 🤔

We only need to know which of two points is closer. 📍

Instead of calculating:

\[
\sqrt{dx^2+dy^2}
\]

Compare:

\[
\boxed{d^2=dx^2+dy^2}
\]

Why? 🧠

Square root preserves the ordering of non-negative numbers. 🎯

Therefore:

\[
d_1<d_2
\]

if and only if:

\[
d_1^2<d_2^2
\]

This avoids expensive square-root calculations. ⚡

**Overflow warning:** For integer coordinates, use a sufficiently wide type for squared differences and sums; even `long long` can overflow for unrestricted 64-bit coordinates. 🛡️

---

# 3. Vectors — Giving Geometry a Direction ➡️

A point tells us where something is. 📍

A vector tells us how far and in which direction something moves. 🧭

Imagine walking from your home to a shop. 🏠

Your movement can be described as:

```text
Move 3 units right
Move 2 units upward
```

This is a vector. 🚀

## 3.1 Vector Representation

A 2D vector is:

\[
\vec v=(x,y)
\]

Example:

\[
\vec v=(3,2)
\]

## 3.2 Vector Addition

Suppose:

\[
\vec a=(2,3)
\]

\[
\vec b=(4,1)
\]

Then:

\[
\vec a+\vec b=(2+4,3+1)
\]

\[
\boxed{(6,4)}
\]

## 3.3 Vector Subtraction

\[
\vec a-\vec b=(a_x-b_x,a_y-b_y)
\]

Example:

\[
(7,5)-(2,3)=(5,2)
\]

## 3.4 Scalar Multiplication

Multiplying a vector by a number changes its magnitude and possibly its direction. 🔄

\[
3(2,4)=(6,12)
\]

## 3.5 Vector from One Point to Another

For:

\[
A=(x_1,y_1)
\]

\[
B=(x_2,y_2)
\]

The vector from A to B is:

\[
\boxed{\overrightarrow{AB}=(x_2-x_1,y_2-y_1)}
\]

Example:

\[
A=(2,3),\quad B=(7,8)
\]

\[
\overrightarrow{AB}=(5,5)
\]

## 3.6 C++20 Vector Structure

```cpp
struct Vector2D {
    double x, y;
};

Vector2D add(Vector2D a, Vector2D b) {
    return {
        a.x + b.x,
        a.y + b.y
    };
}

Vector2D subtract(Vector2D a, Vector2D b) {
    return {
        a.x - b.x,
        a.y - b.y
    };
}
```

---

# 4. Dot Product — Understanding How Two Directions Relate 🧭

Imagine two arrows pointing in different directions. ➡️

You want to know whether they point:

- In roughly the same direction. 🙂
- At right angles. 📐
- In opposite directions. ↩️

The Dot Product helps us understand this. 🧠

## 4.1 Formula

For:

\[
\vec a=(a_x,a_y)
\]

\[
\vec b=(b_x,b_y)
\]

The dot product is:

\[
\boxed{
\vec a\cdot\vec b=a_xb_x+a_yb_y
}
\]

## 4.2 Example

\[
\vec a=(2,3)
\]

\[
\vec b=(4,5)
\]

Then:

\[
\vec a\cdot\vec b
=
2(4)+3(5)
\]

\[
=8+15
\]

\[
\boxed{23}
\]

## 4.3 Geometric Interpretation

The dot product also satisfies:

\[
\boxed{
\vec a\cdot\vec b
=
|\vec a||\vec b|\cos\theta
}
\]

Where \(\theta\) is the angle between the vectors. 📐

Therefore:

| Dot Product | Relationship |
|---|---|
| Positive | Angle is less than 90° |
| Zero | Perpendicular vectors, if both are non-zero |
| Negative | Angle is greater than 90° |

## 4.4 Detecting Perpendicular Vectors

Suppose:

\[
\vec a=(2,3)
\]

\[
\vec b=(3,-2)
\]

Then:

\[
\vec a\cdot\vec b
=
2(3)+3(-2)
\]

\[
=6-6=0
\]

Therefore, the vectors are perpendicular. 🎯

## 4.5 Applications

- Angle calculations. 📐
- Robotics. 🤖
- Computer graphics. 🖥️
- Lighting calculations. 💡
- Collision detection. 🎮

---

# 5. Cross Product and Orientation — Left, Right or Straight? 🔄

This is one of the most important concepts in computational geometry. 🧠

Imagine walking along a road and then turning toward another direction. 🚶

Did you turn:

- Left? ⬅️
- Right? ➡️
- Straight? ⬆️

The 2D Cross Product helps determine this. 📐

## 5.1 2D Cross Product

For two vectors:

\[
\vec a=(a_x,a_y)
\]

\[
\vec b=(b_x,b_y)
\]

Define:

\[
\boxed{
cross(\vec a,\vec b)=a_xb_y-a_yb_x
}
\]

## 5.2 Visual Interpretation

```text
                LEFT TURN
                   ↖
                    |
                    |
       A ---------- O ---------- B
                    |
                    |
                    ↘
                RIGHT TURN
```

The sign of the cross product tells us the orientation. 🧭

| Cross Product | Meaning |
|---|---|
| Positive | Counter-clockwise orientation |
| Negative | Clockwise orientation |
| Zero | Collinear vectors |

## 5.3 Example

Suppose:

\[
\vec a=(2,0)
\]

\[
\vec b=(0,3)
\]

Then:

\[
cross=2(3)-0(0)
\]

\[
\boxed{6}
\]

Positive means counter-clockwise orientation. ↺

Now:

\[
\vec b=(0,-3)
\]

Then:

\[
cross=2(-3)-0
\]

\[
\boxed{-6}
\]

Negative means clockwise orientation. ↻

## 5.4 Orientation of Three Points

Suppose we have three points:

\[
A,\ B,\ C
\]

We want to know whether moving:

\[
A\rightarrow B\rightarrow C
\]

creates a left turn, right turn or straight movement. 🧠

Calculate:

\[
\boxed{
cross(B-A,C-A)
}
\]

Expanded formula:

\[
\boxed{
(B_x-A_x)(C_y-A_y)
-
(B_y-A_y)(C_x-A_x)
}
\]

## 5.5 C++20 Implementation

```cpp
#include <iostream>

struct Point {
    long long x, y;
};

__int128 cross(Point a, Point b, Point c) {
    __int128 abx = b.x - a.x;
    __int128 aby = b.y - a.y;

    __int128 acx = c.x - a.x;
    __int128 acy = c.y - a.y;

    return abx * acy - aby * acx;
}

int main() {
    Point a{0, 0};
    Point b{4, 0};
    Point c{4, 3};

    __int128 result = cross(a, b, c);

    if (result > 0) {
        std::cout << "Counter-clockwise";
    } else if (result < 0) {
        std::cout << "Clockwise";
    } else {
        std::cout << "Collinear";
    }
}
```

Output:

```text
Counter-clockwise
```

**Portability note:** `__int128` is a GNU/Clang compiler extension, not standard C++20. 📌

For completely portable implementations, use a suitable exact-arithmetic library or carefully bounded integer types. 🛡️

---

# 6. Collinearity — Are Three Points on One Straight Line? 📏

Three points are collinear when they lie on the same straight line. 📐

Example:

```text
A -------- B -------- C
```

These points are collinear. 🎯

But:

```text
       C
      /
     /
A -------- B
```

These points are not collinear. ❌

## 6.1 Mathematical Condition

For three points:

\[
A,\ B,\ C
\]

They are collinear if:

\[
\boxed{cross(B-A,C-A)=0}
\]

## 6.2 C++20

```cpp
bool areCollinear(Point a, Point b, Point c) {
    return cross(a, b, c) == 0;
}
```

## 6.3 Applications

- Detecting straight boundaries. 🧱
- Convex Hull. 🔷
- Line intersection. ✖️
- Polygon processing. 🔺
- Geometry optimisation. 📐

---

# 7. Lines and Line Segments 📏

A line extends infinitely in both directions. ♾️

A line segment has two endpoints. 📍

```text
Infinite line:

<------------------------------------>

Line segment:

          A *----------------* B
```

This distinction is extremely important. ⚠️

Two infinite lines may intersect even when their finite segments do not. 🧠

## 7.1 Line Equation

A common equation is:

\[
\boxed{Ax+By+C=0}
\]

Where \(A,B,C\) are constants and \(A,B\) are not both zero. 📐

## 7.2 Slope

For a non-vertical line through two points:

\[
A=(x_1,y_1)
\]

\[
B=(x_2,y_2)
\]

Slope:

\[
\boxed{
m=\frac{y_2-y_1}{x_2-x_1}
}
\]

If:

\[
x_2=x_1
\]

the line is vertical and its slope is undefined. 📌

## 7.3 Why Slope Is Not Always Ideal

Slope calculations involve division. ⚠️

This can cause problems:

- Vertical lines. 📏
- Floating-point precision. 🔢
- Comparing nearly parallel lines. 📐

For many computational geometry algorithms, cross products provide a more reliable approach than directly comparing slopes. 🧠

---

# 8. Line Segment Intersection — Do Two Roads Cross? ✖️

Imagine two roads on a map. 🛣️

You need to determine whether they intersect. 🤔

This is a classic computational geometry problem. 🚀

## 8.1 Orientation-Based Method

For segments:

\[
AB
\]

and:

\[
CD
\]

Calculate:

\[
o_1=orientation(A,B,C)
\]

\[
o_2=orientation(A,B,D)
\]

\[
o_3=orientation(C,D,A)
\]

\[
o_4=orientation(C,D,B)
\]

If the orientations indicate opposite sides for both segments, they intersect properly. 🎯

But collinear cases need additional checks. ⚠️

## 8.2 General Intersection Conditions

Two segments intersect if:

1. Their endpoints lie on opposite sides of the other segment, or
2. An endpoint lies on the other segment when the relevant points are collinear. 📌

## 8.3 Point on Segment

A point \(P\) lies on segment \(AB\) if:

- A, B and P are collinear. 📏
- P lies within the coordinate bounds of A and B. 📍

## 8.4 C++20 Implementation

```cpp
#include <algorithm>

bool onSegment(Point a, Point b, Point p) {
    if (cross(a, b, p) != 0) {
        return false;
    }

    return
        std::min(a.x, b.x) <= p.x &&
        p.x <= std::max(a.x, b.x) &&
        std::min(a.y, b.y) <= p.y &&
        p.y <= std::max(a.y, b.y);
}

int orientation(Point a, Point b, Point c) {
    __int128 value = cross(a, b, c);

    if (value > 0) return 1;
    if (value < 0) return -1;

    return 0;
}

bool segmentsIntersect(
    Point a,
    Point b,
    Point c,
    Point d
) {
    int o1 = orientation(a, b, c);
    int o2 = orientation(a, b, d);

    int o3 = orientation(c, d, a);
    int o4 = orientation(c, d, b);

    if (o1 != o2 && o3 != o4 &&
        o1 != 0 && o2 != 0 &&
        o3 != 0 && o4 != 0) {
        return true;
    }

    if (o1 == 0 && onSegment(a, b, c)) return true;
    if (o2 == 0 && onSegment(a, b, d)) return true;
    if (o3 == 0 && onSegment(c, d, a)) return true;
    if (o4 == 0 && onSegment(c, d, b)) return true;

    return false;
}
```

The function handles proper intersections, endpoint contact and collinear overlap for integer-coordinate segments, subject to the arithmetic fitting in `__int128`. 🛡️

---

# 9. Polygon Fundamentals 🔷

A polygon is a closed two-dimensional shape formed by connecting line segments. 📐

Examples:

- Triangle. 🔺
- Rectangle. ▫️
- Pentagon. ⬟
- Hexagon. ⬡

## 9.1 Polygon Terminology

| Term | Meaning |
|---|---|
| Vertex | Corner point |
| Edge | Segment connecting two vertices |
| Interior | Region inside the polygon |
| Exterior | Region outside the polygon |
| Boundary | Polygon edges |
| Diagonal | Segment joining non-adjacent vertices |

## 9.2 Simple Polygon

A simple polygon has a boundary that does not cross itself. 📌

```text
Simple:

      A
     / \
    /   \
   D-----B
    \   /
      C
```

A self-intersecting polygon is not simple. ⚠️

## 9.3 Convex Polygon

A polygon is convex if every line segment joining two points inside or on the polygon stays entirely inside or on the polygon. 📐

An equivalent useful property is that every interior angle of a simple convex polygon is at most 180 degrees. 🧠

## 9.4 Concave Polygon

A concave polygon has at least one interior angle greater than 180 degrees. 🔻

```text
Convex:

       A
      / \
     /   \
    D-----B
     \   /
       C


Concave:

     A------B
     |     /
     |    C
     |   /
     D--E
```

---

# 10. Polygon Area — Measuring the Space Inside 🔷

Suppose you have a polygon on a map. 🗺️

You want to calculate how much area it covers. 📐

For a triangle, you already know:

\[
Area=\frac12\times base\times height
\]

But what if the polygon has many vertices? 🤔

We can use the Shoelace Formula. 🚀

## 10.1 Shoelace Formula

Suppose the polygon has vertices:

\[
(x_1,y_1),(x_2,y_2),\ldots,(x_n,y_n)
\]

Then:

\[
\boxed{
Area=
\frac12
\left|
\sum_{i=1}^{n}
(x_i y_{i+1}-y_i x_{i+1})
\right|
}
\]

The indices wrap around, so:

\[
x_{n+1}=x_1,\quad y_{n+1}=y_1
\]

## 10.2 Example — Rectangle

Consider:

```text
A(0,0) -------- B(4,0)
   |                |
   |                |
D(0,3) -------- C(4,3)
```

Vertices in order:

\[
(0,0),(4,0),(4,3),(0,3)
\]

Calculate:

\[
S_1=0(0)+4(3)+4(3)+0(0)
\]

\[
S_1=24
\]

Calculate the reverse sum:

\[
S_2=0(4)+0(4)+3(0)+3(0)
\]

\[
S_2=0
\]

Therefore:

\[
Area=\frac12|24-0|
\]

\[
\boxed{12}
\]

## 10.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <cmath>

struct Point {
    double x, y;
};

double polygonArea(const std::vector<Point>& p) {
    int n = static_cast<int>(p.size());

    if (n < 3) {
        return 0.0;
    }

    double sum = 0.0;

    for (int i = 0; i < n; ++i) {
        int j = (i + 1) % n;

        sum += p[i].x * p[j].y
             - p[i].y * p[j].x;
    }

    return std::abs(sum) / 2.0;
}

int main() {
    std::vector<Point> polygon = {
        {0, 0},
        {4, 0},
        {4, 3},
        {0, 3}
    };

    std::cout << polygonArea(polygon);
}
```

Output:

```text
12
```

Complexity:

\[
\boxed{O(N)}
\]

Time and:

\[
\boxed{O(1)}
\]

auxiliary space, excluding the input polygon. ⚡

---

# 11. Point Inside Polygon — Is This Location Inside the Boundary? 📍

Imagine a game character entering a restricted region. 🎮

You need to determine whether its coordinates are inside a polygon. 🚧

There are three possibilities:

1. Inside. 🟢
2. Outside. 🔴
3. On the boundary. 🟡

## 11.1 Ray Casting Algorithm

Imagine drawing a horizontal ray from the point toward the right. ➡️

Count how many times the ray crosses the polygon boundary. 🔦

```text
             Polygon
          +-----------+
          |           |
    P ----+---------->|
          |           |
          +-----------+
```

For a point not on the boundary:

- Odd number of crossings means inside. 🟢
- Even number means outside. 🔴

## 11.2 Why Does It Work?

Every time the ray crosses a polygon boundary, it switches between inside and outside. 🔄

Starting outside, an odd number of crossings means the point ends up inside. 🧠

## 11.3 Boundary Handling

Before ray casting, test whether the point lies on any polygon edge. 📏

This avoids ambiguous cases involving vertices and horizontal edges. ⚠️

## 11.4 Applications

- Map region detection. 🗺️
- Game collision. 🎮
- Geofencing. 📍
- CAD software. 🏗️
- Geographic Information Systems. 🌍

---

# 12. Convex Hull — Building a Rubber Band Around Points 🎈

Now comes one of the most beautiful algorithms in computational geometry. 😭❤️

Imagine placing several nails on a wooden board. 🔨

Then stretch a rubber band around the outside nails. 🎈

The rubber band naturally surrounds all the points. 🧠

The shape formed by the rubber band is the Convex Hull. 🔷

## 12.1 Definition

The Convex Hull of a set of points is the smallest convex set containing all those points. 📐

## 12.2 Visualisation

```text
             P2
              *
           /     \
          /       \
     P1 *           * P3
         \         /
          \       /
       P5 *------* P4

          Convex Hull
```

Points inside the boundary do not become hull vertices. 📌

## 12.3 Why Is Convex Hull Useful?

- Geographic boundary analysis. 🌍
- Robotics. 🤖
- Collision detection. 🎮
- Image processing. 🖼️
- Spatial optimisation. 📐

## 12.4 Andrew's Monotonic Chain Algorithm

One of the most commonly taught Convex Hull algorithms is Andrew's Monotonic Chain. 🧠

It constructs:

1. Lower Hull. ⬇️
2. Upper Hull. ⬆️

### Step 1 — Sort Points

Sort by:

1. X-coordinate. ➡️
2. Y-coordinate if X is equal. ↕️

### Step 2 — Construct Lower Hull

Move from left to right. ➡️

For each new point:

- Check the last two hull points. 🔍
- Check the orientation. 📐
- Remove points that violate the chosen convexity condition. 🧹

### Step 3 — Construct Upper Hull

Repeat the process in reverse. ⬅️

### Step 4 — Combine

Join the two hulls to produce the final boundary. 🎯

## 12.5 C++20 Implementation

```cpp
#include <algorithm>
#include <vector>

struct Point {
    long long x, y;

    bool operator<(const Point& other) const {
        if (x != other.x) {
            return x < other.x;
        }

        return y < other.y;
    }

    bool operator==(const Point& other) const {
        return x == other.x && y == other.y;
    }
};

__int128 cross(Point a, Point b, Point c) {
    __int128 abx = static_cast<__int128>(b.x) - a.x;
    __int128 aby = static_cast<__int128>(b.y) - a.y;

    __int128 acx = static_cast<__int128>(c.x) - a.x;
    __int128 acy = static_cast<__int128>(c.y) - a.y;

    return abx * acy - aby * acx;
}

std::vector<Point> convexHull(std::vector<Point> points) {
    std::sort(points.begin(), points.end());

    points.erase(
        std::unique(points.begin(), points.end()),
        points.end()
    );

    int n = static_cast<int>(points.size());

    if (n <= 1) {
        return points;
    }

    std::vector<Point> hull;

    // Lower hull
    for (const Point& p : points) {
        while (
            hull.size() >= 2 &&
            cross(
                hull[hull.size() - 2],
                hull.back(),
                p
            ) <= 0
        ) {
            hull.pop_back();
        }

        hull.push_back(p);
    }

    // Upper hull
    std::size_t lowerSize = hull.size();

    for (int i = n - 2; i >= 0; --i) {
        while (
            hull.size() > lowerSize &&
            cross(
                hull[hull.size() - 2],
                hull.back(),
                points[i]
            ) <= 0
        ) {
            hull.pop_back();
        }

        hull.push_back(points[i]);
    }

    hull.pop_back();

    return hull;
}
```

This version removes intermediate collinear points along hull edges, retaining only extreme boundary vertices. 📌

If all points are collinear, it returns the two extreme endpoints when there are at least two distinct points. 🎯

### Complexity

Sorting:

\[
O(N\log N)
\]

Hull construction:

\[
O(N)
\]

Total:

\[
\boxed{O(N\log N)}
\]

Space:

\[
\boxed{O(N)}
\]

## 12.6 Important Thinking Point

Why do we sort first? 🤔

Because sorting gives us a consistent left-to-right order, allowing us to construct the lower and upper boundaries without checking every possible point combination. 🧠

---

# 13. Closest Pair of Points — Finding the Nearest Neighbours 📍

Imagine thousands of sensors placed across a city. 🌆

You need to find the two sensors that are closest to each other. 📡

A simple approach checks every pair. 😭

But that becomes expensive for large input sizes. 🐢

## 13.1 Brute Force

For \(N\) points, compare every pair. 🔍

Number of pairs:

\[
\frac{N(N-1)}2
\]

Therefore:

\[
\boxed{O(N^2)}
\]

## 13.2 Divide and Conquer

A more efficient approach divides points into two groups. ✂️

```text
              All Points
                  |
             Divide at
             Middle X
              /    \
             /      \
            v        v
         Left      Right
          Half      Half
            \        /
             \      /
              v    v
          Merge Results
```

### Step 1

Sort points by X-coordinate. ➡️

### Step 2

Divide into left and right halves. ✂️

### Step 3

Recursively find the closest pair in each half. 🔍

### Step 4

Check whether a closer pair crosses the dividing line. 📐

### Step 5

Return the minimum distance. 🎯

## 13.3 Complexity

The standard divide-and-conquer algorithm achieves:

\[
\boxed{O(N\log N)}
\]

with an appropriate implementation that maintains sorted orders efficiently. ⚡

## 13.4 Why Is the Middle Strip Important?

Suppose the best distance found so far is \(d\). 📏

Only points within distance \(d\) of the dividing line can potentially form a closer cross-boundary pair. 🧠

The algorithm examines a limited number of nearby candidates in Y-sorted order under the geometric packing argument. 📐

This is what makes the algorithm efficient. 🚀

---

# 14. Sweep Line Algorithms — Moving an Invisible Scanner Across Space 🧹

Imagine a vertical scanner moving from left to right across a city map. 🗺️

As it moves, it encounters geometric objects and updates its active set. 🔍

This is the central idea behind Sweep Line Algorithms. 🧠

## 14.1 Basic Idea

Instead of comparing every object with every other object, move an imaginary line across the plane. 📏

```text
       A ---------------- B
                 |
                 |
                 |  Sweep Line
                 |
                 v
       C --------+------- D

                 --->
               Movement
```

The algorithm processes events in sorted order. 📅

## 14.2 Typical Events

- Segment starts. ▶️
- Segment ends. ⏹️
- Intersection events. ✖️
- Point queries. 📍

## 14.3 Event Processing

```text
           Sort Events
                |
                v
        Process Next Event
                |
                v
        Update Active Set
                |
                v
       Detect Relevant Objects
                |
                v
         Process Next Event
```

## 14.4 Applications

- Segment intersection detection. ✖️
- Rectangle union area. ▫️
- Geometric range searching. 🔍
- Closest pair variants. 📍
- Computational map analysis. 🌍

## 14.5 Important Complexity Note

Sweep line algorithms do not all share one complexity. 📌

Their complexity depends on:

- Event count. 🔢
- Active-set structure. 📦
- Required output size. 🧾
- Intersection behaviour. ✖️

For example, a Bentley–Ottmann-style algorithm can report \(K\) intersections among \(N\) segments in:

\[
O((N+K)\log N)
\]

under its general-position and implementation assumptions. 📊

Degenerate cases such as overlapping or coincident segments require additional handling. ⚠️

---

# 15. Rectangle Intersection and Collision Detection ▫️

Imagine two rectangular objects moving in a game. 🎮

You need to know whether they overlap. 🤔

This is a common collision-detection problem. 💥

## 15.1 Axis-Aligned Bounding Boxes

An axis-aligned rectangle has edges parallel to the coordinate axes. 📐

Represent it using:

```text
minimumX
minimumY
maximumX
maximumY
```

## 15.2 Intersection Conditions

Two rectangles overlap if their horizontal and vertical intervals overlap. 🧠

They do not overlap if one is completely:

- Left of the other. ⬅️
- Right of the other. ➡️
- Above the other. ⬆️
- Below the other. ⬇️

Therefore:

\[
\boxed{
\text{Intersection}
=
\neg(\text{Separated})
}
\]

## 15.3 C++20 Implementation

```cpp
struct Rectangle {
    double minX, minY;
    double maxX, maxY;
};

bool intersects(
    const Rectangle& a,
    const Rectangle& b
) {
    return !(
        a.maxX < b.minX ||
        b.maxX < a.minX ||
        a.maxY < b.minY ||
        b.maxY < a.minY
    );
}
```

This version treats touching boundaries as intersection. 📌

If the application requires positive-area overlap, the comparison rules must be changed. 🧠

## 15.4 Applications

- 2D game physics. 🎮
- UI hit testing. 🖱️
- Map collision. 🗺️
- Object detection. 🤖
- CAD applications. 🏗️

---

# 16. Circle Geometry ⭕

Circles are among the most common geometric objects in computer applications. 🧠

A circle is the set of points at a fixed distance from a centre. 📐

## 16.1 Circle Representation

A circle is represented by:

\[
C=(h,k)
\]

and radius:

\[
r
\]

Its equation is:

\[
\boxed{
(x-h)^2+(y-k)^2=r^2
}
\]

## 16.2 Point Inside Circle

For a point:

\[
P=(x,y)
\]

Calculate squared distance:

\[
d^2=(x-h)^2+(y-k)^2
\]

Then:

| Condition | Result |
|---|---|
| \(d^2<r^2\) | Inside |
| \(d^2=r^2\) | On boundary |
| \(d^2>r^2\) | Outside |

## 16.3 Two Circle Intersection

For circles with centres \(C_1,C_2\) and radii \(r_1,r_2\), calculate centre distance \(d\). 📏

Their boundaries intersect when:

\[
\boxed{
|r_1-r_2|\le d\le r_1+r_2
}
\]

This assumes ordinary circles with positive radii and refers to boundary intersection. 📌

Special cases:

- \(d>r_1+r_2\): separate. ❌
- \(d<|r_1-r_2|\): one lies inside the other without touching. 🔵
- \(d=r_1+r_2\): external tangency. 🎯
- \(d=|r_1-r_2|\): internal tangency. 🎯
- \(d=0,r_1=r_2\): coincident circles with infinitely many common boundary points. ♾️

---

# 17. Three-Dimensional Computational Geometry 🧊

So far, we have mostly worked in 2D. 📐

But real engineering often involves 3D objects. 🌍

Examples:

- Robots. 🤖
- Buildings. 🏗️
- 3D games. 🎮
- Medical imaging. 🏥
- Computer-aided design. 💻

## 17.1 3D Point

\[
P=(x,y,z)
\]

## 17.2 3D Distance

For points:

\[
A=(x_1,y_1,z_1)
\]

\[
B=(x_2,y_2,z_2)
\]

Distance:

\[
\boxed{
d=
\sqrt{
(x_2-x_1)^2+
(y_2-y_1)^2+
(z_2-z_1)^2
}
}
\]

## 17.3 3D Cross Product

For:

\[
\vec a=(a_x,a_y,a_z)
\]

\[
\vec b=(b_x,b_y,b_z)
\]

Their cross product is:

\[
\boxed{
\vec a\times\vec b=
\begin{bmatrix}
a_yb_z-a_zb_y\\
a_zb_x-a_xb_z\\
a_xb_y-a_yb_x
\end{bmatrix}
}
\]

The resulting vector is perpendicular to both input vectors. 📐

## 17.4 Applications

- Surface normals. 🧊
- Lighting. 💡
- Camera orientation. 📷
- 3D collision. 💥
- Robotics. 🤖

---

# 18. Spatial Data Structures — Organising Space Efficiently 📦

Imagine a city with one million buildings. 🏙️

You need to find every building near a particular location. 📍

Checking every building would be expensive. 😭

Spatial data structures organise geometric objects to accelerate searches. 🚀

## 18.1 KD-Tree

A KD-Tree is a spatial data structure that recursively partitions points using coordinate dimensions. 🌳

In 2D, a common strategy alternates between:

- X-coordinate splits. ➡️
- Y-coordinate splits. ↕️

```text
                  All Points
                      |
                  Split by X
                  /       \
                 /         \
                v           v
             Left         Right
               |             |
           Split Y        Split Y
           /    \         /    \
          v      v       v      v
        Region Region Region Region
```

### Applications

- Nearest-neighbour search. 📍
- Robotics. 🤖
- Spatial databases. 🗄️
- Computer vision. 👁️

### Complexity

Construction and query complexity depend on balancing, dimensionality and data distribution. 📌

A balanced KD-Tree can provide efficient nearest-neighbour searches in low-dimensional settings, but worst-case queries may still visit many or all points. ⚠️

## 18.2 Quadtree

A Quadtree recursively divides a 2D region into four smaller regions. 🔷

```text
             +-------------+
             |      |      |
             |  NW  |  NE  |
             |------+------|
             |  SW  |  SE  |
             |      |      |
             +-------------+
```

Each node can represent:

- One region. 📦
- Four child regions. 🌳
- Stored points or spatial objects. 📍

### Applications

- Image processing. 🖼️
- 2D collision detection. 🎮
- Geographic information systems. 🌍
- Spatial indexing. 🗺️

## 18.3 Octree

An Octree is a 3D equivalent of a Quadtree. 🧊

It recursively divides a 3D region into eight smaller regions. 🔢

Applications:

- 3D graphics. 🎮
- Point-cloud processing. ☁️
- Robotics. 🤖
- Volumetric spatial indexing. 🧊

## 18.4 Bounding Volume Hierarchy — BVH

A BVH organises objects into a hierarchy of bounding volumes. 📦

Instead of testing every object, the algorithm first tests larger bounding regions. 🔍

If a region does not intersect the query, all objects inside it can be skipped. 🧠

Applications:

- Ray tracing. 🔦
- Game physics. 🎮
- Collision detection. 💥
- 3D rendering. 🖥️

---

# 19. Point-in-Region and Spatial Range Queries 🔍

Suppose a user selects a rectangular region on a map. 🗺️

You want to find all objects inside that region. 📍

This is a spatial range query. 🧠

## 19.1 Rectangular Range Query

Given:

\[
[x_{min},x_{max}]
\]

and:

\[
[y_{min},y_{max}]
\]

A point:

\[
P=(x,y)
\]

lies inside the rectangle if:

\[
x_{min}\le x\le x_{max}
\]

and:

\[
y_{min}\le y\le y_{max}
\]

## 19.2 Brute Force

Check every point. 🔍

For \(N\) points:

\[
O(N)
\]

per query. 📊

## 19.3 Spatial Indexing

KD-Trees, Quadtrees and R-Trees can reduce unnecessary searching for suitable workloads. ⚡

An R-Tree is particularly useful for indexing spatial objects using bounding rectangles. 📦

It is commonly associated with spatial database indexing. 🗄️

---

# 20. Voronoi Diagrams and Delaunay Triangulation 🌐

Now we enter a more advanced area of computational geometry. 🤯

Imagine several hospitals distributed across a city. 🏥

You want to divide the city into regions so that every location belongs to its nearest hospital. 📍

This creates a Voronoi Diagram. 🧠

## 20.1 Voronoi Diagram

A Voronoi Diagram partitions space according to the nearest site. 🌍

Each region contains points closer to its generating site than to the other sites. 📐

```text
       Site A       Site B
          *-----------*
         / \         / \
        /   \       /   \
       /     \_____/     \
       \     /     \     /
        \   /       \   /
         \ /         \ /
          *-----------*
       Site C       Site D
```

The diagram is schematic and not a mathematically constructed example. 📌

### Applications

- Nearest facility assignment. 🏥
- Geographic analysis. 🌍
- Cellular network planning. 📡
- Robotics. 🤖
- Spatial clustering. 📊

## 20.2 Delaunay Triangulation

Delaunay Triangulation connects points to form triangles while satisfying a special empty-circumcircle property. 🔺

For every triangle in a valid Delaunay triangulation, its circumcircle contains no other input point in its interior, under the standard general-position formulation. 📐

### Applications

- Mesh generation. 🧊
- Geographic modelling. 🗺️
- Surface reconstruction. 🏗️
- Scientific simulations. 🔬

## 20.3 Relationship

Voronoi Diagrams and Delaunay Triangulations are geometric dual structures. 🔗

A Voronoi vertex corresponds to a circumcentre of a Delaunay triangle in the non-degenerate planar case. 🧠

---

# 21. Geometric Predicates and Numerical Precision 🛡️

This is one of the most important engineering chapters. ⚠️

Geometric algorithms often make decisions using comparisons:

- Is a point left or right? 📐
- Do two segments intersect? ✖️
- Is a point inside a circle? ⭕
- Are two distances equal? 📏

If numerical calculations are inaccurate, the algorithm may make the wrong decision. 😭

## 21.1 Floating-Point Numbers

Computers cannot represent every real number exactly using finite binary floating-point storage. 🔢

For example, decimal values such as 0.1 do not generally have exact finite binary representations. ⚠️

Therefore:

```cpp
if (a == b)
```

may be unreliable for results obtained through floating-point calculations. 📌

## 21.2 Epsilon Comparison

For approximate floating-point equality, a common approach is:

\[
|a-b|<\epsilon
\]

Example:

```cpp
#include <cmath>

bool approximatelyEqual(
    double a,
    double b,
    double epsilon = 1e-9
) {
    return std::abs(a - b) < epsilon;
}
```

However, a fixed epsilon is not universally appropriate. ⚠️

The right tolerance depends on the scale and error characteristics of the calculation. 📐

## 21.3 Absolute and Relative Tolerance

A combined comparison can use:

\[
|a-b|
\le
\epsilon_{abs}
+
\epsilon_{rel}\max(|a|,|b|)
\]

This accounts for both absolute and relative error. 🧠

## 21.4 Integer Geometry

When coordinates are integers, exact arithmetic is often preferable. 🎯

For example, orientation can be calculated using cross products without division. 📐

But intermediate multiplication can overflow. ⚠️

Therefore, integer geometry still requires careful range analysis. 🛡️

## 21.5 Robust Geometry

Production-grade geometry libraries often use robust predicates and carefully designed arithmetic. 🧠

For demanding applications, consider established libraries such as CGAL rather than implementing every difficult geometric edge case independently. 📚

---

# 22. Algorithm Comparison and Selection 📊

Different geometric problems require different algorithms. 🧠

| Problem | Basic Approach | Advanced Approach |
|---|---|---|
| Point Distance | Euclidean Formula | Spatial nearest-neighbour structures |
| Orientation | Cross Product | Robust geometric predicates |
| Segment Intersection | Orientation Tests | Sweep Line |
| Polygon Area | Shoelace Formula | Advanced polygon processing |
| Point in Polygon | Ray Casting | Spatial indexing and robust predicates |
| Convex Hull | Brute Force | Monotonic Chain |
| Closest Pair | Brute Force | Divide and Conquer |
| Spatial Search | Linear Scan | KD-Tree / Quadtree / R-Tree |
| Collision Detection | Pairwise Testing | BVH and spatial partitioning |
| Nearest Site Region | Direct Distance Comparison | Voronoi Diagram |

## 22.1 Algorithm Selection Questions

Before selecting an algorithm, ask:

1. How many geometric objects exist? 🔢
2. Are coordinates integers or floating-point values? 📐
3. Can objects overlap or touch? 🤔
4. Are degenerate cases possible? ⚠️
5. Is the input static or changing? 🔄
6. Is exact correctness required? 🎯
7. How many queries will be performed? 📊
8. Is memory or execution time the main constraint? ⚖️

---

# 23. Computational Geometry in Real Engineering 🌍

## 23.1 Robotics 🤖

Robots need to understand their surroundings. 🧠

Computational geometry supports:

- Obstacle detection. 🚧
- Collision checking. 💥
- Path planning. 🛤️
- Spatial mapping. 🗺️

## 23.2 Game Development 🎮

Geometry is fundamental to:

- Character collision. 💥
- Projectile movement. 🔫
- Camera systems. 📷
- Lighting. 💡
- Object boundaries. 📦

## 23.3 Geographic Information Systems 🌍

GIS systems process geographic data. 🗺️

Applications include:

- City planning. 🏙️
- Land boundaries. 🏞️
- Route analysis. 🛣️
- Spatial search. 📍
- Environmental modelling. 🌳

## 23.4 Computer Graphics 🖥️

Geometry supports:

- Rendering. 🎨
- Transformations. 🔄
- Clipping. ✂️
- 3D modelling. 🧊
- Ray tracing. 🔦

## 23.5 CAD and Engineering 🏗️

Computer-Aided Design systems use geometry to represent physical objects. 🧠

Examples:

- Mechanical components. ⚙️
- Buildings. 🏢
- Product models. 📦
- Manufacturing layouts. 🏭

---

# 24. C++20 Geometry Engineering Architecture 💻

A professional geometry toolkit should separate mathematical primitives from algorithms. 🧠

Suggested architecture:

```text
GeometryCore/
|
+-- Point2D
|
+-- Vector2D
|
+-- Point3D
|
+-- Vector3D
|
+-- Distance
|
+-- DotProduct
|
+-- CrossProduct
|
+-- Orientation
|
+-- Segment
|
+-- Rectangle
|
+-- Circle
|
+-- Polygon
|
+-- ConvexHull
|
+-- ClosestPair
|
+-- SpatialIndex
|
+-- GeometryTests
|
+-- Benchmarks
```

## 24.1 Design Principles

- Use clear geometric types. 📦
- Separate calculations from input/output. 🧠
- Avoid unnecessary floating-point conversions. 📐
- Document coordinate assumptions. 📚
- Handle degenerate cases. ⚠️
- Use appropriate numeric types. 🔢
- Test boundary conditions. 🧪
- Benchmark realistic workloads. 📊

## 24.2 Reusable Point Type

```cpp
#include <compare>

struct Point2D {
    long long x;
    long long y;

    auto operator<=>(const Point2D&) const = default;
};
```

The defaulted three-way comparison compares members in declaration order. 📌

## 24.3 Geometry Testing

Test:

- Duplicate points. 📍
- Collinear points. 📏
- Vertical lines. ↕️
- Horizontal lines. ↔️
- Parallel segments. 🛣️
- Overlapping segments. ✖️
- Boundary points. 🟡
- Very large coordinates. 🔢
- Nearly coincident floating-point points. ⚠️

---

# 25. AKTU Examination Preparation 🎓

Important theoretical questions:

1. Define Computational Geometry. 📐
2. Explain Cartesian Coordinate System. 📍
3. Derive the Euclidean Distance Formula. 📏
4. Explain vectors and vector operations. ➡️
5. Explain Dot Product. 🧭
6. Explain Cross Product. 🔄
7. Define collinear points. 📏
8. Explain line and line-segment intersection. ✖️
9. Define convex and concave polygons. 🔷
10. Explain Shoelace Formula. 📐
11. Explain Point-in-Polygon testing. 📍
12. Explain Convex Hull. 🎈
13. Explain Andrew's Monotonic Chain Algorithm. 🔷
14. Explain Closest Pair of Points. 📏
15. Explain Divide and Conquer in computational geometry. ✂️
16. Explain Sweep Line Algorithms. 🧹
17. Explain KD-Trees. 🌳
18. Explain Quadtrees and Octrees. 📦
19. Explain Voronoi Diagrams. 🌍
20. Explain numerical precision issues. 🛡️

## Important Numerical Questions

- Calculate distance between two points. 📏
- Find orientation of three points. 📐
- Test collinearity. 📍
- Check segment intersection. ✖️
- Calculate polygon area. 🔷
- Find convex hull of a point set. 🎈
- Calculate point-to-circle relationships. ⭕
- Find closest pair of points. 🧭

---

# 26. GATE Preparation 🧠

Focus on mathematical foundations and algorithm analysis. 📚

Important areas:

- Coordinate geometry. 📐
- Vector arithmetic. ➡️
- Dot and cross products. 🔄
- Orientation. 🧭
- Distance calculations. 📏
- Geometric predicates. 🎯
- Divide and Conquer. ✂️
- Sorting and event processing. 📊
- Convex Hull. 🔷
- Complexity analysis. ⚡

### Practice Questions

**Q1.** What does a positive 2D cross product indicate? 🤔

**Answer:** Counter-clockwise orientation. ↺

**Q2.** What is the complexity of Andrew's Monotonic Chain Convex Hull algorithm? 🤔

**Answer:**

\[
O(N\log N)
\]

**Q3.** Why is squared distance useful? 🤔

**Answer:** It avoids square-root calculations when only distance comparisons are needed. ⚡

**Q4.** What is a KD-Tree used for? 🤔

**Answer:** Organising spatial points for queries such as nearest-neighbour search and range searching. 📍

**Q5.** What is the Shoelace Formula used for? 🤔

**Answer:** Calculating the area of a polygon from its ordered vertices. 🔷

---

# 27. Competitive Programming and Interview Preparation 🏆

Recommended problem-solving patterns:

| Pattern | Geometric Application |
|---|---|
| Sorting | Convex Hull |
| Cross Product | Orientation |
| Binary Search | Geometric optimisation problems |
| Divide and Conquer | Closest Pair |
| Sweep Line | Segment intersection |
| Hashing | Point deduplication and coordinate lookup |
| Spatial Partitioning | Collision detection |
| Mathematical Proof | Geometric correctness |

## Problem-Solving Workflow

```text
          Read the Problem
                 |
                 v
        Identify Geometric Objects
                 |
                 v
         Understand Constraints
                 |
                 v
       Derive Mathematical Properties
                 |
                 v
          Select an Algorithm
                 |
                 v
         Implement in C++20
                 |
                 v
       Test Degenerate Cases
                 |
                 v
        Analyse Complexity
```

---

# 28. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Coordinate Geometry | 10 |
| Distance and Vector Operations | 10 |
| Dot and Cross Product | 10 |
| Orientation and Collinearity | 10 |
| Line and Segment Intersection | 15 |
| Polygon Geometry | 10 |
| Convex Hull | 15 |
| Closest Pair of Points | 10 |
| Sweep Line | 10 |
| Spatial Data Structures | 10 |
| 3D Geometry | 5 |
| **Total** | **115** |

For every important problem, practise:

1. Understand the geometric model. 📐
2. Draw a small example. ✏️
3. Identify mathematical relationships. 🧠
4. Design a brute-force algorithm. 🐢
5. Find an efficient algorithm. ⚡
6. Prove correctness. 📚
7. Implement using C++20. 💻
8. Test edge cases. 🧪
9. Analyse time and space complexity. 📊

---

# 29. Engineering Project — GeoCore 🌍

## Project Name

**GeoCore — Computational Geometry and Spatial Analysis Toolkit**

## Objective

Build a reusable C++20 geometry library that can represent geometric objects and perform spatial operations. 🚀

## Component 1 — Coordinate Engine

Implement:

- Point2D. 📍
- Vector2D. ➡️
- Point3D. 🧊
- Vector3D. 📦
- Distance calculations. 📏

## Component 2 — Vector Engine

Implement:

- Vector addition. ➕
- Vector subtraction. ➖
- Scalar multiplication. ✖️
- Dot product. 🧭
- Cross product. 🔄
- Vector magnitude. 📐

## Component 3 — Intersection Engine

Implement:

- Point on segment. 📍
- Segment intersection. ✖️
- Rectangle intersection. ▫️
- Circle intersection. ⭕
- Line relationships. 📏

## Component 4 — Polygon Engine

Implement:

- Polygon area. 🔷
- Point in polygon. 📍
- Polygon perimeter. 📏
- Convexity testing. 🔍
- Convex Hull. 🎈

## Component 5 — Spatial Search Engine

Implement:

- Linear spatial search. 🔍
- KD-Tree. 🌳
- Quadtree. 🔷
- Rectangle range queries. 📦
- Nearest-neighbour search. 📍

## Component 6 — Advanced Geometry Engine

Implement:

- Closest Pair of Points. 📏
- Sweep Line demonstration. 🧹
- Voronoi Diagram exploration. 🌍
- Delaunay Triangulation exploration. 🔺

## Component 7 — Geometry Visualiser

Create a small visualisation application that can:

- Display points. 📍
- Draw lines and polygons. 📐
- Show convex hull boundaries. 🎈
- Demonstrate segment intersections. ✖️
- Visualise KD-Tree partitions. 🌳
- Compare brute-force and optimised algorithms. ⚡

## Evaluation

| Component | Weight |
|---|---:|
| Mathematical Correctness | 25% |
| Algorithm Implementation | 20% |
| Numerical Robustness | 20% |
| Testing | 15% |
| Performance | 10% |
| Documentation | 10% |

---

# 30. Testing and Debugging Laboratory 🧪

Computational geometry is full of edge cases. ⚠️

An algorithm may work for ordinary points but fail when points are duplicated or lie exactly on a boundary. 😭

## 30.1 Orientation Testing

Test:

```text
A = (0,0)
B = (4,0)
C = (4,3)
```

Expected:

```text
Counter-clockwise
```

Now test:

```text
A = (0,0)
B = (4,0)
C = (2,0)
```

Expected:

```text
Collinear
```

## 30.2 Segment Intersection Testing

Test:

- Proper crossing. ✖️
- Endpoint touching. 📍
- Parallel non-overlapping segments. ➖
- Collinear overlapping segments. 📏
- Identical segments. 🔄
- Zero-length segments. 📌

## 30.3 Convex Hull Testing

Test:

- One point. 📍
- Two points. 📍
- All points identical. 🔁
- All points collinear. 📏
- Duplicate points. 📦
- Points forming a rectangle. ▫️
- Points forming a concave arrangement. 🔻

## 30.4 Differential Testing

Compare the optimised implementation with a simple trusted implementation on small random inputs. 🧪

```text
         Generate Random Points
                  |
                  v
          Brute-Force Result
                  |
                  v
          Optimised Result
                  |
                  v
              Compare
                  |
           +------+------+
           |             |
           v             v
          Pass        Mismatch
           |             |
           v             v
        Continue      Debug
```

## 30.5 Precision Testing

Test:

- Very small coordinates. 🔬
- Very large coordinates. 🔢
- Nearly parallel lines. 📏
- Nearly touching circles. ⭕
- Nearly collinear points. 📐
- Coordinates with decimal fractions. 🧮

---

# 31. Thinking Skills Laboratory 🧠

## Challenge 1 — Distance

Find the distance between:

\[
A=(0,0)
\]

\[
B=(6,8)
\]

**Solution:**

\[
d=\sqrt{6^2+8^2}
\]

\[
d=\sqrt{36+64}
\]

\[
\boxed{10}
\]

## Challenge 2 — Cross Product

Given:

\[
a=(3,0)
\]

\[
b=(0,4)
\]

Calculate:

\[
cross(a,b)
\]

**Solution:**

\[
3(4)-0(0)=12
\]

Therefore, the orientation is counter-clockwise. ↺

## Challenge 3 — Collinearity

Are these points collinear?

\[
A=(1,1)
\]

\[
B=(2,2)
\]

\[
C=(3,3)
\]

**Solution:**

All points lie on:

\[
y=x
\]

Therefore, they are collinear. 📏

## Challenge 4 — Polygon Area

A rectangle has:

\[
Width=8
\]

\[
Height=5
\]

Calculate its area. 🔷

**Solution:**

\[
Area=8\times5
\]

\[
\boxed{40}
\]

## Challenge 5 — Convex Hull

Suppose five points are:

```text
A = (0,0)
B = (4,0)
C = (4,4)
D = (0,4)
E = (2,2)
```

Which point is inside the convex hull rather than on its boundary? 🤔

**Solution:** E is inside the rectangle and is not a hull vertex. 🎯

## Challenge 6 — Rectangle Intersection

Rectangle A:

```text
x: 0 to 5
y: 0 to 5
```

Rectangle B:

```text
x: 3 to 8
y: 3 to 8
```

Do they intersect? 🤔

**Solution:** Yes, because their horizontal and vertical ranges overlap. 🟢

## Challenge 7 — Algorithm Selection

You have 100,000 points and need their convex hull. 🎈

Which approach is more suitable?

A. Check every possible subset. 🐢  
B. Andrew's Monotonic Chain. ⚡

**Answer:** B. 🚀

## Challenge 8 — Closest Pair

You need to find the closest two points among one million points. 📍

Which general algorithm is appropriate?

**Answer:** Divide and Conquer Closest Pair, with an \(O(N\log N)\) implementation. 🧠

## Challenge 9 — Numerical Precision

Why should floating-point geometric calculations avoid blindly using exact equality? 🤔

**Answer:** Floating-point rounding can make mathematically equal values differ slightly in their stored representations. 🛡️

## Challenge 10 — Spatial Search

You need to repeatedly find nearby objects in a two-dimensional world. 🌍

Which structure may help?

**Answer:** KD-Tree, Quadtree or another spatial index, depending on the workload. 🌳

---

# 32. Mini Assessment 📝

### Q1

What represents the origin in a 2D Cartesian coordinate system? 📍

A. (1,1)  
B. (0,0)  
C. (2,2)  
D. (0,1)

### Q2

Which formula calculates Euclidean distance? 📏

A. \(x_1+x_2\)  
B. \(\sqrt{(x_2-x_1)^2+(y_2-y_1)^2}\)  
C. \(x_1y_1\)  
D. \(x_1-x_2\)

### Q3

What does a zero cross product indicate for two vectors? 📐

A. Perpendicular  
B. Collinear or parallel  
C. Always opposite  
D. Always equal

### Q4

Which formula is used to calculate polygon area from ordered vertices? 🔷

A. Euclidean Formula  
B. Shoelace Formula  
C. Binary Search  
D. Euclidean GCD

### Q5

Which algorithm constructs a convex hull efficiently? 🎈

A. Andrew's Monotonic Chain  
B. Bubble Sort  
C. Linear Search  
D. Floyd's Algorithm

### Q6

Which technique is commonly used for the efficient closest-pair problem? 📍

A. Divide and Conquer  
B. Selection Sort  
C. Stack  
D. Hashing only

### Q7

What is a KD-Tree used for? 🌳

A. Sorting integers  
B. Organising spatial points  
C. Encrypting passwords  
D. Calculating factorials

### Q8

What is a Quadtree's basic subdivision? 🔷

A. Two regions  
B. Three regions  
C. Four regions  
D. Eight regions

### Q9

What does a positive orientation cross product indicate? ↺

A. Clockwise  
B. Counter-clockwise  
C. Always collinear  
D. No relationship

### Q10

Why is robust geometric arithmetic important? 🛡️

A. It makes code shorter  
B. It prevents incorrect geometric decisions caused by numerical errors  
C. It removes all memory usage  
D. It eliminates sorting

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | B |
| Q4 | B |
| Q5 | A |
| Q6 | A |
| Q7 | B |
| Q8 | C |
| Q9 | B |
| Q10 | B |

---

# 33. Module 38 Completion Checklist ✅

## Foundations

- [ ] Understand Cartesian coordinates. 📍
- [ ] Understand 2D and 3D points. 🧊
- [ ] Calculate Euclidean distance. 📏
- [ ] Understand vectors. ➡️
- [ ] Implement vector addition and subtraction. ➕
- [ ] Understand Dot Product. 🧭
- [ ] Understand Cross Product. 🔄
- [ ] Understand orientation and collinearity. 📐

## Geometric Algorithms

- [ ] Implement line-segment intersection. ✖️
- [ ] Understand polygon fundamentals. 🔷
- [ ] Implement Shoelace Formula. 📏
- [ ] Implement point-in-polygon testing. 📍
- [ ] Understand Convex Hull. 🎈
- [ ] Implement Andrew's Monotonic Chain. 🔷
- [ ] Understand Closest Pair of Points. 📍
- [ ] Understand Sweep Line. 🧹
- [ ] Implement rectangle intersection. ▫️
- [ ] Understand circle geometry. ⭕

## Advanced Spatial Algorithms

- [ ] Understand KD-Tree. 🌳
- [ ] Understand Quadtree. 🔷
- [ ] Understand Octree. 🧊
- [ ] Understand BVH. 📦
- [ ] Understand Voronoi Diagrams. 🌍
- [ ] Understand Delaunay Triangulation. 🔺
- [ ] Understand spatial range queries. 🔍

## Engineering

- [ ] Understand floating-point precision. 🛡️
- [ ] Handle geometric edge cases. ⚠️
- [ ] Implement GeoCore. 💻
- [ ] Write automated geometry tests. 🧪
- [ ] Benchmark geometric algorithms. 📊
- [ ] Document mathematical assumptions. 📚

---

# 34. Final Mental Model — The Geometry Universe 🌌

```text
                 COMPUTATIONAL GEOMETRY
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
           POINTS        VECTORS        SHAPES
             |             |             |
             v             v             v
          DISTANCE       DOT/CROSS      POLYGONS
             |             |             |
             +-------------+-------------+
                           |
                           v
                  GEOMETRIC PREDICATES
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
        INTERSECTION    ORIENTATION    AREA
             |             |             |
             +-------------+-------------+
                           |
                           v
                  ADVANCED ALGORITHMS
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
        CONVEX HULL   CLOSEST PAIR   SWEEP LINE
             |             |             |
             +-------------+-------------+
                           |
                           v
                   SPATIAL STRUCTURES
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
           KD-TREE      QUADTREE        BVH
                           |
                           v
                    REAL ENGINEERING
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
           ROBOTICS      GRAPHICS       GIS
```

## The Most Important Mental Models ❤️

| Concept | Remember It As |
|---|---|
| Point | A location in space. 📍 |
| Vector | A direction with magnitude. ➡️ |
| Dot Product | Measures directional alignment. 🧭 |
| Cross Product | Measures orientation and signed area. 🔄 |
| Collinearity | Points on the same straight line. 📏 |
| Segment Intersection | Detecting whether two finite paths meet. ✖️ |
| Polygon | A closed shape made from connected segments. 🔷 |
| Shoelace Formula | Calculating polygon area from vertices. 📐 |
| Point-in-Polygon | Checking whether a location belongs to a region. 📍 |
| Convex Hull | The rubber band around the outermost points. 🎈 |
| Closest Pair | Finding the nearest two points. 📏 |
| Sweep Line | An imaginary scanner moving across geometry. 🧹 |
| KD-Tree | Dividing space using coordinate-based splits. 🌳 |
| Quadtree | Dividing 2D space into four regions. 🔷 |
| BVH | Organising objects inside bounding regions. 📦 |
| Voronoi Diagram | Assigning locations to their nearest sites. 🌍 |
| Delaunay Triangulation | Connecting points through geometric triangles. 🔺 |
| Robust Predicates | Making geometric decisions reliably. 🛡️ |

---

# Module 38 — Advanced Computational Geometry & Spatial Algorithms 📐

**Stage:** VII — Advanced Concepts  
**Previous Module:** Module 37 — Advanced Number Theory & Mathematical Algorithms 🔢  
**Next Module:** Module 39 — Advanced Graph Optimisation, Network Flow & Matching 🌐

> **Final Engineering Challenge:** Build GeoCore, a reusable computational geometry toolkit that can calculate distances, detect intersections, construct convex hulls, find closest points and organise spatial data efficiently. 🚀

Remember one thing: computers don't see shapes the way humans do. 🧠

They see coordinates, vectors, equations and mathematical relationships. 🔢

Your job as an engineer is to translate the physical world into those mathematical structures and teach the computer how to reason about them. 🌍❤️s
