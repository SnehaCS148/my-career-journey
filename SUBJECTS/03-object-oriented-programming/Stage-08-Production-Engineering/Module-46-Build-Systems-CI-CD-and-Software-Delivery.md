# 🏗️ Module 46 — Build Systems, CI/CD and Software Delivery

> **Stage VIII — Production Engineering | Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering**

**Module ID:** `STAGE-VIII-M46`  
**Training Level:** L2 → L3 — Independent Feature Development → Team-Level Engineering Simulation  
**Primary Focus:** Build Engineering, Dependency Management, CI/CD, Packaging, Release Engineering and Deployment  
**Languages:** C++20/23, Java, Python, C#, JavaScript, TypeScript, Kotlin, Go and Rust.

---

# 🎯 1. Module Introduction — From Source Code to Real Software! 🚀

Imagine that you have developed a University Management System.

Your code is working.

Your tests are passing.

Your GitHub repository is organised.

Your teammates have reviewed your pull requests.

Everything looks perfect. 🎉

But there is one small problem.

**How does your source code become software that another person can actually install, execute or access?** 🤔

Think about what happens when you install an application on your phone.

You don't download its original source code and manually compile every file.

You receive an installable application package.

Similarly, when you visit a website, you don't manually compile its backend and frontend.

The software team has already built, packaged and deployed it.

This transformation is the subject of Module 46.

## 🧠 The central idea

A software project passes through several engineering stages:

```text
       SOURCE CODE
            |
            v
      DEPENDENCIES
            |
            v
       BUILD SYSTEM
            |
            v
      COMPILATION
            |
            v
       AUTOMATED TESTS
            |
            v
        PACKAGING
            |
            v
       RELEASE PROCESS
            |
            v
        DEPLOYMENT
            |
            v
      RUNNING SOFTWARE
```

This complete journey is called the software delivery lifecycle.

The module focuses on six major areas:

1. Build systems and build automation.
2. Dependency and package management.
3. Continuous Integration (CI).
4. Continuous Delivery and Continuous Deployment (CD).
5. Release and artefact management.
6. Deployment strategies and rollback.

## 🏆 Learning objectives

By completing this module, you should be able to:

- Explain how source code becomes an executable application.
- Understand compilers, linkers and build systems.
- Distinguish build tools from package managers.
- Use CMake, Make, Maven, Gradle and MSBuild at a foundational level.
- Understand dependency resolution and lockfiles.
- Build applications across different programming languages.
- Design CI pipelines.
- Understand Continuous Integration, Continuous Delivery and Continuous Deployment.
- Build and test software automatically through GitHub Actions.
- Understand build artefacts and software packaging.
- Design release workflows.
- Deploy applications to development, staging and production environments.
- Understand containerisation and deployment automation.
- Implement rollback and release verification strategies.
- Apply professional delivery engineering practices.

---

# 🧩 2. Prerequisites and Knowledge Connections

Before beginning, revise these earlier modules:

| Module | Connection |
|---|---|
| Module 36 | Software Architecture and Modular System Design |
| Module 37 | SOLID Design Principles |
| Module 41 | Dependency Injection and Modular Design |
| Module 42 | Refactoring and Maintainable Architecture |
| Module 43 | Unit Testing and TDD |
| Module 44 | Integration Testing, Debugging and Static Analysis |
| Module 45 | Git, GitHub and Collaborative Development |

You should understand:

- Source code and programming languages.
- Basic compiler concepts.
- Git repositories and branches.
- Automated testing.
- Dependencies and libraries.
- Basic terminal commands.
- Environment variables.
- Client-server architecture.

You do not need to be an expert in every build system.

We will learn the common principles first, then compare language-specific ecosystems. 🧠

---

# 🏭 3. What Is a Build System?

Let's start with a simple example.

Suppose you write a C++ program:

```cpp
#include <iostream>

int main() {
    std::cout << "Hello, Software Engineer!";
    return 0;
}
```

You save it as:

```text
main.cpp
```

Can your computer directly execute this C++ source file as a normal native executable?

Generally, no.

The source code must go through a compilation process.

For example:

```bash
g++ main.cpp -o app
```

This command asks the compiler toolchain to produce an executable named `app`.

But imagine a project containing:

- 200 source files.
- 30 external libraries.
- Multiple compilation options.
- Different operating systems.
- Several test executables.
- Debug and release configurations.

Manually compiling everything would be painful. 😭

This is where build systems become important.

## 3.1 Definition

A **build system** is a tool or collection of tools that automates the process of transforming source files and dependencies into software artefacts.

It can manage:

- Compilation.
- Linking.
- Code generation.
- Resource processing.
- Dependency relationships.
- Build configurations.
- Test execution.
- Packaging.

## 3.2 Real-world analogy

Imagine a bakery. 🥐

You provide:

- Flour.
- Sugar.
- Milk.
- Recipes.
- Baking equipment.

The bakery organises the ingredients, follows the recipe and produces finished products.

A build system performs a similar role.

| Bakery | Software engineering |
|---|---|
| Ingredients | Source files and dependencies |
| Recipe | Build configuration |
| Baking equipment | Compiler and toolchain |
| Baking process | Build execution |
| Finished cake | Software artefact |

The build system coordinates the process.

---

# ⚙️ 4. Understanding the Compilation Pipeline

Let's understand what happens when a program is built.

Consider a traditional C++ compilation pipeline.

```text
             SOURCE CODE
               main.cpp
                  |
                  v
              PREPROCESSOR
                  |
                  v
          EXPANDED SOURCE CODE
                  |
                  v
                COMPILER
                  |
                  v
            OBJECT FILES
               .o / .obj
                  |
                  v
                LINKER
                  |
                  v
             EXECUTABLE
                  |
                  v
              RUN PROGRAM
```

Each stage has a different responsibility.

## 4.1 Preprocessing

The preprocessor handles directives such as:

```cpp
#include <iostream>
#define PI 3.14159
```

It processes include directives, macro expansion and conditional compilation.

The result is a translation unit prepared for compilation.

## 4.2 Compilation

The compiler translates source code into a lower-level representation, often machine-oriented object code for native compilation.

Example:

```bash
g++ -c main.cpp -o main.o
```

The `-c` option compiles without performing the final link.

## 4.3 Linking

A linker combines object files and required libraries to create an executable or another linkable output.

Example:

```bash
g++ main.o student.o -o university
```

The linker resolves references between compiled components and libraries.

## 4.4 Execution

The operating system loads the executable and starts the program according to its platform's execution model.

### 🧠 Important distinction

| Stage | Responsibility |
|---|---|
| Preprocessor | Handles preprocessing directives |
| Compiler | Translates source code |
| Linker | Combines compiled components and resolves symbols |
| Loader/runtime | Loads and executes the application |

Not every language uses this exact pipeline.

Java, Python, JavaScript, Rust, Go and C# have different execution and build models.

---

# 🧱 5. Build Systems vs Compilers vs Build Tools

These terms are often confused.

Let's separate them.

| Technology | Main responsibility |
|---|---|
| Compiler | Translates source code |
| Linker | Combines compiled components |
| Build system | Describes and coordinates build steps |
| Build tool | Executes build operations |
| Package manager | Resolves and manages dependencies |
| Test runner | Executes automated tests |
| CI platform | Automates development workflows |

For example:

- GCC is a compiler toolchain.
- CMake generates build-system files.
- Ninja executes generated build instructions.
- Maven manages Java project builds and dependencies.
- npm manages JavaScript packages and scripts.
- GitHub Actions runs automated workflows.

A single ecosystem may combine several responsibilities.

---

# 🔩 6. Understanding Build Automation

Imagine that every time you change one C++ file, you manually compile 200 source files.

That wastes time.

Build systems solve this through build automation and dependency tracking.

## 6.1 Dependency relationships

Suppose your application contains:

```text
main.cpp
   |
   v
student.cpp
   |
   v
student.hpp
```

If `student.hpp` changes, the relevant dependent compilation steps may need to run again.

A build system models these relationships.

### Dependency graph

```text
             student.hpp
                  |
          +-------+-------+
          |               |
          v               v
      student.cpp      main.cpp
          |               |
          v               |
      student.o           |
          |               |
          +-------+-------+
                  |
                  v
                LINK
                  |
                  v
              university
```

This is a simplified example.

Actual dependency graphs can contain many more nodes and edges.

## 6.2 Incremental builds

An incremental build rebuilds only the parts that need rebuilding based on the build system's dependency information and available change detection.

Benefits:

- Faster builds.
- Less unnecessary work.
- Better developer productivity.
- Faster CI feedback.

## 6.3 Clean builds

A clean build starts without relying on previous generated build outputs.

It is useful for verifying that the project can be built from a fresh environment.

Example:

```bash
cmake -S . -B build
cmake --build build
```

A fresh build directory provides a clean configuration and build environment.

---

# 🛠️ 7. Build Systems Across Programming Languages

Different languages have different build ecosystems.

| Language | Common build tools |
|---|---|
| C++ | CMake, Make, Ninja, Meson |
| Java | Maven, Gradle |
| Python | Build backend, pip, uv, Poetry, Hatch |
| C# | MSBuild, dotnet CLI |
| JavaScript | npm scripts, Vite, esbuild |
| TypeScript | TypeScript compiler, Vite, esbuild |
| Kotlin | Gradle, Maven |
| Go | Go toolchain |
| Rust | Cargo |

Let's explore the major ecosystems.

---

# 🧱 8. C++ Build Engineering — CMake, Make and Ninja

C++ projects can become complex because source files must be compiled and linked with the correct dependencies and compiler settings.

CMake helps manage this process.

## 8.1 What is CMake?

CMake is a cross-platform build-system generator and configuration tool.

It describes how a project should be built.

Depending on the environment, it can generate build files for tools such as:

- Ninja.
- Unix Makefiles.
- Visual Studio.
- Other supported generators.

CMake does not replace the compiler.

It coordinates the build configuration.

## 8.2 Example project structure

```text
UniversityManagement/
│
├── CMakeLists.txt
│
├── include/
│   └── Student.hpp
│
├── src/
│   ├── main.cpp
│   └── Student.cpp
│
└── tests/
    └── StudentTests.cpp
```

## 8.3 Example CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.20)

project(UniversityManagement
    VERSION 1.0.0
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(university
    src/main.cpp
    src/Student.cpp
)

target_include_directories(university
    PRIVATE
    include
)
```

This configuration:

1. Defines the minimum CMake version.
2. Declares the project.
3. Enables C++20.
4. Defines an executable.
5. Includes the required source files.
6. Configures the include directory.

## 8.4 Build the project

Configure:

```bash
cmake -S . -B build
```

Build:

```bash
cmake --build build
```

Run the executable according to your platform and generator output.

## 8.5 What is Make?

Make is a build automation tool that executes build instructions defined in a Makefile.

Example:

```makefile
CXX = g++
CXXFLAGS = -std=c++20 -Wall -Wextra

app: main.o Student.o
	$(CXX) main.o Student.o -o app

main.o: main.cpp
	$(CXX) $(CXXFLAGS) -c main.cpp

Student.o: Student.cpp
	$(CXX) $(CXXFLAGS) -c Student.cpp

clean:
	rm -f *.o app
```

Build:

```bash
make
```

Clean:

```bash
make clean
```

## 8.6 What is Ninja?

Ninja is a build execution tool designed for fast and efficient builds.

A common CMake workflow is:

```bash
cmake -S . -B build -G Ninja
cmake --build build
```

### Comparison

| Tool | Purpose |
|---|---|
| CMake | Configure and generate build systems |
| Make | Execute Makefile build rules |
| Ninja | Execute generated build rules efficiently |
| GCC/Clang/MSVC | Compile and link C++ applications |

**Professional insight:** CMake is a common choice for portable C++ project configuration, while Ninja is often selected as the build executor.

---

# ☕ 9. Java Build Engineering — Maven and Gradle

Java applications commonly use Maven or Gradle.

Both tools can:

- Compile source code.
- Resolve dependencies.
- Run tests.
- Package applications.
- Generate documentation.
- Coordinate build lifecycles.

## 9.1 What is Maven?

Maven is a Java-oriented project management and build automation tool.

It commonly uses a file named:

```text
pom.xml
```

Example project structure:

```text
UniversityManagement/
│
├── pom.xml
│
└── src/
    ├── main/
    │   └── java/
    │
    └── test/
        └── java/
```

## 9.2 Example pom.xml

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="
         http://maven.apache.org/POM/4.0.0
         https://maven.apache.org/xsd/maven-4.0.0.xsd">

    <modelVersion>4.0.0</modelVersion>

    <groupId>com.university</groupId>
    <artifactId>management-system</artifactId>
    <version>1.0.0</version>

    <properties>
        <maven.compiler.release>21</maven.compiler.release>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    </properties>

</project>
```

This defines basic project metadata and the Java release target.

## 9.3 Maven commands

Compile:

```bash
mvn compile
```

Run tests:

```bash
mvn test
```

Package:

```bash
mvn package
```

Clean:

```bash
mvn clean
```

Install the project into the local Maven repository:

```bash
mvn install
```

## 9.4 What is Gradle?

Gradle is a flexible build automation tool.

It supports Java, Kotlin and many other development ecosystems.

Gradle projects commonly use:

```text
build.gradle
```

or:

```text
build.gradle.kts
```

The second uses Kotlin DSL.

Example:

```kotlin
plugins {
    java
}

group = "com.university"
version = "1.0.0"

java {
    toolchain {
        languageVersion.set(
            JavaLanguageVersion.of(21)
        )
    }
}

repositories {
    mavenCentral()
}

tasks.test {
    useJUnitPlatform()
}
```

Build:

```bash
./gradlew build
```

On Windows:

```powershell
.\gradlew.bat build
```

## 9.5 Maven vs Gradle

| Maven | Gradle |
|---|---|
| XML-based configuration by default | Groovy or Kotlin DSL |
| Convention-driven lifecycle | Flexible task-based model |
| Common in enterprise Java | Common in Java, Kotlin and Android |
| Declarative project configuration | Highly programmable build configuration |

Neither is universally superior.

Choose based on project ecosystem, team expertise and build requirements.

---

# 🐍 10. Python Build and Packaging Engineering

Python is interpreted in many common execution workflows, but that does not mean it has no build system.

Python projects still require:

- Dependency management.
- Package metadata.
- Build backends.
- Distribution artefacts.
- Environment management.
- Testing and packaging.

## 10.1 Understanding Python packaging

A typical Python project may look like:

```text
student_manager/
│
├── pyproject.toml
│
├── src/
│   └── student_manager/
│       ├── __init__.py
│       └── student.py
│
└── tests/
    └── test_student.py
```

## 10.2 What is pyproject.toml?

`pyproject.toml` is a standard configuration file used by Python packaging and development tools.

Example:

```toml
[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"

[project]
name = "student-manager"
version = "1.0.0"
description = "A university student management library"
requires-python = ">=3.10"
```

This example uses setuptools as the build backend.

## 10.3 Build a Python package

Install the build frontend:

```bash
python -m pip install build
```

Build:

```bash
python -m build
```

The project can produce distribution artefacts such as:

```text
dist/
├── student_manager-1.0.0.tar.gz
└── student_manager-1.0.0-py3-none-any.whl
```

The actual filenames depend on package metadata and compatibility tags.

## 10.4 Understand the two package formats

| Format | Meaning |
|---|---|
| Source distribution | Contains source material used to build or install the package |
| Wheel | A built Python distribution format |

A wheel may be pure Python or platform-specific.

## 10.5 Python execution vs packaging

Python source code can often be executed directly by the interpreter.

Packaging is a separate concern.

You may package a Python library without compiling it into a native executable.

Native extensions and other build steps can introduce compilation into the packaging process.

---

# 🟣 11. JavaScript and TypeScript Build Engineering

Modern web applications often need a build pipeline.

Why?

Because source code may include:

- TypeScript.
- JSX or TSX.
- CSS.
- Images.
- Fonts.
- Multiple modules.
- Third-party packages.

The browser or deployment environment may need processed and bundled outputs.

## 11.1 Understanding npm

npm is a package manager and command-line tool associated with the Node.js ecosystem.

A project generally contains:

```text
web-app/
│
├── package.json
├── package-lock.json
├── src/
│   └── main.ts
└── node_modules/
```

`package.json` defines project metadata, scripts and dependencies.

## 11.2 Example package.json

```json
{
  "name": "university-web",
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "build": "tsc -p tsconfig.json",
    "test": "vitest run",
    "lint": "eslint ."
  },
  "devDependencies": {
    "typescript": "^5.0.0",
    "vitest": "^2.0.0",
    "eslint": "^9.0.0"
  }
}
```

This is an illustrative configuration.

Actual versions and configuration should be selected for the project.

## 11.3 Install dependencies

```bash
npm install
```

For an existing project with a committed lockfile:

```bash
npm ci
```

`npm ci` is designed for clean, reproducible dependency installation in automated environments.

It expects the lockfile to be consistent with the package manifest.

## 11.4 Run build

```bash
npm run build
```

## 11.5 Run tests

```bash
npm test
```

## 11.6 What is Vite?

Vite is a frontend development and build tool.

It provides:

- Development server.
- Fast development feedback.
- Module handling.
- Production build.
- Plugin ecosystem.

Example:

```bash
npm run dev
```

Production build:

```bash
npm run build
```

The generated output depends on the Vite configuration.

A common default output directory is:

```text
dist/
```

### Important distinction

TypeScript compilation, module bundling, asset processing and minification are different operations.

A toolchain may perform several of them together.

---

# 🔷 12. C# and .NET Build Engineering

The .NET ecosystem uses MSBuild and the .NET CLI.

## 12.1 What is MSBuild?

MSBuild is Microsoft's build platform.

It processes project and solution files to coordinate build operations.

C# projects commonly use:

```text
.csproj
```

Example:

```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <Nullable>enable</Nullable>
  </PropertyGroup>

</Project>
```

This is a basic .NET project configuration.

## 12.2 Common .NET commands

Create a console project:

```bash
dotnet new console
```

Restore dependencies:

```bash
dotnet restore
```

Build:

```bash
dotnet build
```

Test:

```bash
dotnet test
```

Publish:

```bash
dotnet publish -c Release
```

## 12.3 Build vs publish

`dotnet build` builds the project.

`dotnet publish` prepares an application for deployment, including the necessary output and dependency files according to the chosen publishing configuration.

Publishing can be framework-dependent or self-contained, with further options such as single-file publishing and Native AOT depending on the project and target.

---

# 🦀 13. Go and Rust Build Engineering

These languages provide integrated build and dependency-management tools.

## 13.1 Go

Go uses its built-in toolchain.

Important commands:

```bash
go build ./...
```

Builds packages.

```bash
go test ./...
```

Runs tests.

```bash
go vet ./...
```

Checks suspicious code patterns.

```bash
go mod tidy
```

Synchronises module dependencies with the module's source imports.

A Go project commonly contains:

```text
university/
│
├── go.mod
├── go.sum
├── main.go
└── student/
    └── student.go
```

## 13.2 Rust and Cargo

Cargo is Rust's build system and package manager.

Common commands:

```bash
cargo new university
```

```bash
cargo check
```

```bash
cargo build
```

```bash
cargo test
```

```bash
cargo build --release
```

A typical Rust project contains:

```text
university/
│
├── Cargo.toml
├── Cargo.lock
├── src/
│   └── main.rs
└── tests/
```

`Cargo.toml` defines package metadata and dependencies.

`Cargo.lock` records the resolved dependency versions for reproducibility.

---

# 📦 14. Package Managers and Dependency Management

Now let's discuss something every modern project needs.

**External dependencies.**

Imagine writing an application that needs:

- Database connectivity.
- HTTP requests.
- Logging.
- Authentication.
- JSON processing.
- Testing.
- Encryption.

You could write everything yourself.

But that would be inefficient and often unsafe.

Instead, developers use libraries and packages.

## 14.1 What is a dependency?

A dependency is an external component required by your software.

Example:

```text
University Application
       |
       +---- Database Library
       |
       +---- HTTP Library
       |
       +---- Logging Library
       |
       +---- JSON Library
```

## 14.2 What is a package manager?

A package manager helps developers:

- Discover packages.
- Install packages.
- Resolve dependency versions.
- Update packages.
- Remove packages.
- Manage transitive dependencies.
- Verify package metadata and integrity where supported.

## 14.3 Package manager ecosystem

| Language | Package management ecosystem |
|---|---|
| C++ | vcpkg, Conan |
| Java | Maven, Gradle |
| Python | pip, uv, Poetry |
| C# | NuGet |
| JavaScript | npm, pnpm, Yarn |
| Kotlin | Gradle, Maven |
| Go | Go Modules |
| Rust | Cargo |

## 14.4 Direct vs transitive dependencies

Suppose your application directly uses Library A.

Library A requires Library B.

Your application may therefore also need Library B.

```text
      YOUR APPLICATION
             |
             v
         LIBRARY A
             |
             v
         LIBRARY B
```

- Direct dependency: explicitly required by your project.
- Transitive dependency: required by another dependency.

Transitive dependencies can create version conflicts and security risks.

## 14.5 Dependency resolution

Suppose:

```text
Library A requires Version 2
Library B requires Version 3
```

If both use incompatible versions of the same package, the package manager must determine whether a compatible dependency graph can be constructed.

Different ecosystems use different resolution strategies.

Sometimes the conflict cannot be resolved automatically.

## 14.6 Version constraints

Examples:

```text
>= 2.0.0
```

Means version 2.0.0 or higher under the relevant versioning rules.

```text
^2.4.0
```

In ecosystems using npm-style semantic version ranges, this generally permits compatible versions below 3.0.0.

```text
~2.4.0
```

In npm-style range semantics, this generally permits compatible patch updates below 2.5.0.

Exact interpretation depends on the package manager and versioning scheme.

---

# 🔒 15. Lockfiles and Reproducible Builds

This is extremely important.

Imagine:

You build your project today.

It works.

Your teammate installs dependencies next week.

Suddenly, the project breaks.

Why?

Because a dependency was updated.

A lockfile records the resolved dependency graph.

Examples:

| Ecosystem | Lockfile |
|---|---|
| npm | package-lock.json |
| pnpm | pnpm-lock.yaml |
| Yarn | yarn.lock |
| Python | Tool-dependent lockfile, such as poetry.lock |
| Rust | Cargo.lock |
| Go | go.sum |
| NuGet | packages.lock.json, when enabled |

## 15.1 Why lockfiles matter

They help teams reproduce dependency resolution.

A lockfile can record:

- Package versions.
- Dependency relationships.
- Integrity information.
- Resolved package sources.

## 15.2 Reproducible build

A reproducible build aims to produce equivalent or identical outputs from the same declared inputs and controlled build environment.

This requires more than a lockfile.

Important factors include:

- Compiler version.
- Build tool version.
- Dependency versions.
- Operating system.
- Environment variables.
- Build configuration.
- Generated timestamps.
- External inputs.
- Build scripts.

### Mental model

```text
       SOURCE CODE
            +
       LOCKED DEPENDENCIES
            +
       TOOLCHAIN VERSION
            +
       BUILD CONFIGURATION
            |
            v
       CONTROLLED BUILD
            |
            v
      REPRODUCIBLE OUTPUT
```

A lockfile improves reproducibility but does not guarantee byte-for-byte reproducible artefacts on its own.

---

# 🔐 16. Software Supply Chain Security

Your software is only as trustworthy as the components and processes used to produce it.

A dependency may contain:

- Known vulnerabilities.
- Malicious code.
- Abandoned maintenance.
- Incorrect licensing.
- Compromised release infrastructure.

This is why professional build engineering includes supply-chain security.

## 16.1 Important security practices

1. Review dependency sources.
2. Use trusted registries.
3. Monitor known vulnerabilities.
4. Keep dependencies maintained.
5. Review dependency updates.
6. Protect package-publishing credentials.
7. Generate software bills of materials where appropriate.
8. Verify artefact integrity.
9. Use least-privilege CI permissions.
10. Protect build and release workflows.

## 16.2 Software Bill of Materials

A Software Bill of Materials (SBOM) describes software components and dependencies included in a product.

Think of it as an ingredient list for software. 📋

Example:

```text
University Application
       |
       +---- HTTP Library
       |
       +---- Database Driver
       |
       +---- JSON Library
       |
       +---- Logging Framework
```

SBOM formats include SPDX and CycloneDX.

## 16.3 Supply-chain attacks

An attacker may attempt to compromise:

- A package maintainer account.
- A dependency registry.
- A build workflow.
- A release credential.
- A dependency update.
- An artefact distribution channel.

Secure engineering must consider the entire path from source code to delivered software.

---

# 🤖 17. What Is CI/CD?

Now we reach the heart of this module.

Imagine a developer submits a pull request.

Someone must:

- Compile the application.
- Install dependencies.
- Run tests.
- Run static analysis.
- Check security.
- Package the output.

What if this happens manually every time?

It becomes slow and error-prone.

CI/CD automates important parts of this workflow.

## 17.1 CI — Continuous Integration

Continuous Integration is the practice of integrating code changes frequently and validating them through automated builds and tests.

A typical CI pipeline:

```text
       DEVELOPER PUSH
              |
              v
        SOURCE CHECKOUT
              |
              v
       DEPENDENCY RESTORE
              |
              v
             BUILD
              |
              v
          UNIT TESTS
              |
              v
       INTEGRATION TESTS
              |
              v
       STATIC ANALYSIS
              |
              v
        QUALITY RESULT
```

If a check fails, the team receives feedback.

## 17.2 Continuous Delivery

Continuous Delivery means keeping software in a state where it can be released through a controlled process.

The pipeline builds, tests and prepares release candidates.

A human approval or business decision may control production release.

## 17.3 Continuous Deployment

Continuous Deployment automatically releases qualifying changes to production after they pass the defined pipeline and policy checks.

No separate manual production approval is required for each qualifying change.

### CI vs Continuous Delivery vs Continuous Deployment

| Practice | Meaning |
|---|---|
| Continuous Integration | Frequently integrate and validate code |
| Continuous Delivery | Keep changes ready for controlled release |
| Continuous Deployment | Automatically release qualifying changes to production |

**Important:** CI, Continuous Delivery and Continuous Deployment are related practices, but they are not synonyms.

---

# 🔁 18. Understanding a Complete CI/CD Pipeline

Let's build a conceptual pipeline.

```text
                 CODE PUSH
                     |
                     v
              SOURCE CHECKOUT
                     |
                     v
             DEPENDENCY RESTORE
                     |
                     v
                  BUILD
                     |
                     v
             STATIC ANALYSIS
                     |
                     v
               UNIT TESTS
                     |
                     v
           INTEGRATION TESTS
                     |
                     v
             SECURITY SCAN
                     |
                     v
              PACKAGE BUILD
                     |
                     v
              STORE ARTEFACT
                     |
                     v
               STAGING
                     |
                     v
             RELEASE APPROVAL
                     |
                     v
              PRODUCTION
                     |
                     v
              MONITORING
```

Each stage provides evidence about software quality.

A pipeline should stop or block progression when required checks fail.

---

# 🐙 19. GitHub Actions — Building Your First CI Pipeline

GitHub Actions allows you to automate repository workflows.

A workflow is generally stored inside:

```text
.github/workflows/
```

Example:

```text
project/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── src/
├── tests/
└── README.md
```

## 19.1 Basic Python CI workflow

```yaml
name: Python CI

on:
  push:
    branches: [main]

  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout source
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install -r requirements.txt
          pip install pytest ruff

      - name: Run static analysis
        run: ruff check .

      - name: Run tests
        run: pytest -v
```

This workflow runs when code is pushed to `main` or a pull request targets `main`.

## 19.2 What happens inside the workflow?

| Step | Responsibility |
|---|---|
| Checkout | Downloads repository source |
| Set up Python | Installs/configures Python |
| Install dependencies | Prepares the environment |
| Static analysis | Checks source code |
| Run tests | Validates application behaviour |

The runner is a temporary execution environment managed by GitHub Actions.

## 19.3 Workflow triggers

Common triggers include:

- `push`
- `pull_request`
- `workflow_dispatch`
- `schedule`
- `release`

Each trigger serves a different automation requirement.

## 19.4 Jobs and steps

A workflow contains jobs.

Each job contains steps.

```text
          WORKFLOW
              |
       +------+------+
       |             |
       v             v
    BUILD JOB     SECURITY JOB
       |             |
    +--+--+          |
    |     |          |
    v     v          v
  Build  Tests     Scan
```

Jobs may run sequentially or in parallel depending on dependencies and configuration.

Steps inside a job generally execute in sequence.

## 19.5 Job dependencies

Example:

```yaml
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - run: echo "Build"

  test:
    needs: build
    runs-on: ubuntu-latest
    steps:
      - run: echo "Test"

  release:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - run: echo "Release preparation"
```

Here, `test` depends on `build`, and `release` depends on `test`.

This is a simple pipeline illustration, not a production release configuration.

---

# 🧪 20. Build Matrices — Testing Across Multiple Environments

Suppose your application supports:

- Python 3.11.
- Python 3.12.
- Python 3.13.

You want to test all three versions.

A matrix strategy can create multiple job variations.

Example:

```yaml
name: Python Compatibility

on:
  push:
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest

    strategy:
      matrix:
        python-version: ["3.11", "3.12", "3.13"]

    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-python@v5
        with:
          python-version: ${{ matrix.python-version }}

      - run: pip install pytest

      - run: pytest
```

This tests the project against multiple Python versions.

Matrix builds are useful for:

- Language versions.
- Operating systems.
- Compiler versions.
- CPU architectures.
- Build configurations.

---

# 📦 21. Build Artefacts

After building software, we usually produce something that can be stored or delivered.

This output is called a build artefact.

Examples:

| Project | Possible artefact |
|---|---|
| C++ | Executable, library |
| Java | JAR, WAR |
| Python | Wheel, source distribution |
| C# | Published application files |
| JavaScript | Bundled frontend assets |
| Android | APK, AAB |
| Docker | Container image |
| Rust | Executable, library crate |

## 21.1 Build artefact lifecycle

```text
           SOURCE CODE
                |
                v
              BUILD
                |
                v
           TEST OUTPUT
                |
                v
           PACKAGE FILES
                |
                v
          BUILD ARTEFACT
                |
                v
         ARTEFACT STORAGE
                |
                v
             RELEASE
```

## 21.2 Why store build artefacts?

Because rebuilding and releasing are separate operations.

A team may want to:

- Build once.
- Test the output.
- Store it.
- Promote the same output to staging.
- Promote the same output to production.

This reduces differences between environments.

## 21.3 Artefact repositories

Common artefact and package-management platforms include:

- GitHub Packages.
- JFrog Artifactory.
- Sonatype Nexus Repository.
- Cloud-provider container registries.
- Language-specific package registries.

Choose storage according to the type of artefact and distribution requirements.

---

# 🐳 22. Containerisation and Docker

Let's imagine that your application works perfectly on your laptop.

But it fails on your teammate's laptop.

Why?

Different environments may contain:

- Different runtime versions.
- Different operating systems.
- Different libraries.
- Different environment variables.
- Different system dependencies.

Containers help package an application with its required runtime environment and configuration assumptions.

## 22.1 What is Docker?

Docker is a platform and ecosystem for building, distributing and running container images.

A container image includes application files and the filesystem content required to run the application.

A container is a running instance of an image with its own process and resource isolation configuration.

## 22.2 Image vs container

| Image | Container |
|---|---|
| Packaged filesystem and execution metadata | Running or stopped instance |
| Used to create containers | Executes application processes |
| Immutable-style distribution model | Has runtime state and writable layers |
| Can be stored in registries | Can be started and stopped |

### Analogy

Think of an image as a recipe and a container as the prepared meal. 🍲

The analogy is not exact, but it helps remember the relationship.

## 22.3 Example Dockerfile

```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

CMD ["python", "main.py"]
```

This example:

1. Selects a Python base image.
2. Defines the working directory.
3. Copies dependency metadata.
4. Installs dependencies.
5. Copies application files.
6. Defines the startup command.

A production Dockerfile should also consider non-root execution, image minimisation, dependency pinning, secrets, health checks and build caching.

## 22.4 Build and run

Build:

```bash
docker build -t university-app:1.0 .
```

Run:

```bash
docker run --rm university-app:1.0
```

## 22.5 Docker Compose

Docker Compose helps define and run multi-container applications.

Example:

```yaml
services:
  app:
    build: .
    ports:
      - "8000:8000"
    depends_on:
      - database

  database:
    image: postgres:16
    environment:
      POSTGRES_DB: university
      POSTGRES_USER: app
      POSTGRES_PASSWORD: ${DB_PASSWORD}
```

The password should be supplied securely through the environment or secret-management mechanism.

This example illustrates service wiring; production deployments require additional configuration for health checks, persistent storage, access control and secret management.

---

# 🌍 23. Deployment Environments

Software should not normally be tested directly in production.

Teams use different environments.

## 23.1 Development environment

Used for active development.

Typical characteristics:

- Frequent changes.
- Debugging enabled.
- Test data.
- Developer tools.
- Flexible configuration.

## 23.2 Testing environment

Used for automated and manual validation.

Typical activities:

- Integration testing.
- Regression testing.
- Compatibility testing.
- Performance checks.

## 23.3 Staging environment

A staging environment resembles production as closely as practical.

It is used to validate release candidates before production deployment.

## 23.4 Production environment

The environment used by real users.

It requires stronger operational controls.

### Visualise the promotion process

```text
       DEVELOPMENT
            |
            v
          TESTING
            |
            v
          STAGING
            |
            v
         APPROVAL
            |
            v
         PRODUCTION
```

Not every organisation uses exactly four environments.

The important principle is to validate software progressively before exposing it to real users.

---

# 🚀 24. Deployment Strategies

A deployment strategy defines how new software versions are introduced into an environment.

## 24.1 Recreate Deployment

The old application instance is stopped and the new version is started.

```text
OLD VERSION
     |
     v
   STOP
     |
     v
  START NEW
     |
     v
NEW VERSION
```

Advantages:

- Simple.
- Easy to understand.

Disadvantages:

- May cause downtime.
- Rollback may take time.

## 24.2 Rolling Deployment

The new version gradually replaces old instances.

```text
OLD OLD OLD OLD
     |
     v
NEW OLD OLD OLD
     |
     v
NEW NEW OLD OLD
     |
     v
NEW NEW NEW NEW
```

Advantages:

- Reduces downtime.
- Gradual replacement.

Disadvantages:

- Old and new versions coexist temporarily.
- Compatibility must be considered.

## 24.3 Blue-Green Deployment

Two environments are maintained.

- Blue: current production.
- Green: new release candidate.

Traffic is switched after validation.

```text
           USERS
              |
              v
        TRAFFIC ROUTER
          /       \
         /         \
        v           v
      BLUE         GREEN
      OLD          NEW
    VERSION      VERSION
```

Advantages:

- Fast traffic switching.
- Clear separation between old and new environments.

Disadvantages:

- Requires additional infrastructure.
- Data and schema compatibility still need careful planning.

## 24.4 Canary Deployment

A small portion of traffic is sent to the new version.

If it behaves correctly, traffic gradually increases.

```text
           USERS
              |
              v
        TRAFFIC ROUTER
          /       \
         /         \
        v           v
      95%           5%
     STABLE        CANARY
```

The percentages are illustrative.

Canary deployment is useful for observing new versions under real traffic while limiting initial exposure.

## 24.5 Feature flags

A feature flag allows functionality to be enabled or disabled independently of deploying the application code.

For example:

```text
NEW_PAYMENT_SYSTEM = false
```

The code can be deployed while the feature remains disabled.

Feature flags are useful for controlled rollouts, experiments and emergency feature shutdowns.

They require lifecycle management so unused flags do not accumulate indefinitely.

---

# ↩️ 25. Rollback and Release Recovery

Imagine you deploy version 2.0.

Users begin experiencing failures.

What should happen?

You need a recovery strategy.

## 25.1 What is rollback?

Rollback means returning the application to a previously known-good state or release.

Example:

```text
VERSION 1.0
     |
     v
VERSION 1.1
     |
     v
VERSION 2.0
     |
     v
FAILURE
     |
     v
ROLLBACK TO 1.1
```

Rollback may involve:

- Restoring a previous application version.
- Switching traffic.
- Reverting a configuration.
- Restoring a compatible container image.
- Executing a documented recovery procedure.

## 25.2 Database migrations make rollback harder

Suppose version 2.0 adds a database column and version 1.1 does not understand the new schema.

Simply deploying version 1.1 again may not be safe.

This is why production migrations often use an expand-and-contract approach.

### Expand-and-contract pattern

1. Add a backward-compatible schema change.
2. Deploy code that can work with both old and new structures.
3. Migrate data.
4. Stop using the old structure.
5. Remove the old structure in a later release.

This reduces compatibility risks during rolling deployment and rollback.

## 25.3 Roll-forward vs rollback

Sometimes correcting the problem with a new release is safer than restoring the old version.

| Rollback | Roll-forward |
|---|---|
| Return to previous release | Deploy a corrective new release |
| Useful when previous version remains compatible | Useful when rollback is unsafe or insufficient |
| May require data compatibility | Must carefully handle current state |

A production recovery plan should consider data migrations, external side effects and compatibility.

---

# 📈 26. Release Engineering

A release is a controlled distribution of a software version.

Release engineering ensures that the version being delivered is identified, validated, packaged and documented.

## 26.1 Release lifecycle

```text
         DEVELOPMENT
               |
               v
         FEATURE COMPLETE
               |
               v
         RELEASE CANDIDATE
               |
               v
          QUALITY TESTS
               |
               v
          RELEASE APPROVAL
               |
               v
          VERSION TAGGING
               |
               v
           PUBLICATION
               |
               v
           MONITORING
```

## 26.2 Release notes

Release notes communicate what changed.

Example:

```markdown
# University Management System v1.2.0

## Added
- Course registration API.
- Student search.
- Notification preferences.

## Fixed
- Duplicate enrolment processing.
- Incorrect payment status.

## Changed
- Improved authentication error responses.

## Known Issues
- Bulk import performance requires further optimisation.
```

Good release notes help developers, users and maintainers understand a release.

## 26.3 Release checklist

Before release, verify:

- Required tests passed.
- Security checks passed.
- Dependencies are approved.
- Build artefacts are available.
- Version number is correct.
- Database migrations are reviewed.
- Configuration is prepared.
- Release notes are written.
- Rollback strategy exists.
- Monitoring is ready.

---

# 🔭 27. Observability and Post-Deployment Verification

Deployment does not mean the engineering work is finished.

After release, the team must verify that the application behaves correctly.

Important signals include:

- Error rates.
- Response latency.
- CPU and memory usage.
- Database availability.
- Request volume.
- Queue depth.
- Failed background tasks.
- Authentication failures.

## 27.1 Logs, metrics and traces

Recall Module 44.

| Signal | What it helps answer |
|---|---|
| Logs | What happened? |
| Metrics | How often or how much? |
| Traces | Where did the request travel? |

## 27.2 Health checks

A health endpoint can expose basic application health.

Example:

```http
GET /health
```

Possible response:

```json
{
  "status": "healthy"
}
```

A more complete system may expose separate checks for:

- Application process health.
- Database connectivity.
- Critical dependency availability.
- Readiness to receive traffic.

Liveness and readiness are different concepts:

- Liveness indicates whether an application instance should continue running.
- Readiness indicates whether it is ready to receive traffic.

Do not make health checks unnecessarily dependent on every optional external service.

---

# 🧠 28. Build Performance and Optimisation

Builds can become slow as software grows.

Build performance affects:

- Developer productivity.
- CI execution time.
- Feedback speed.
- Infrastructure cost.

## 28.1 Common build optimisation techniques

### Incremental builds

Rebuild only affected outputs.

### Parallel builds

Run independent build tasks concurrently.

### Build caching

Reuse valid outputs from earlier builds.

### Dependency caching

Reuse downloaded packages.

### Smaller build graphs

Avoid unnecessary dependencies and build steps.

### Compiler optimisation

Choose appropriate compiler optimisation settings.

For example, native C++ projects commonly distinguish debug and release configurations.

Illustrative compiler options:

```bash
g++ -O0 -g main.cpp -o app-debug
```

```bash
g++ -O2 main.cpp -o app-release
```

`-O0` disables most optimisation and `-g` adds debugging information.

`-O2` enables a collection of compiler optimisations.

The exact performance and debugging behaviour depend on the compiler and build.

## 28.2 Build caching vs dependency caching

| Build cache | Dependency cache |
|---|---|
| Stores reusable build outputs | Stores downloaded dependencies |
| Can avoid repeated compilation | Can avoid repeated downloads |
| Depends on build inputs and cache validity | Depends on package and lockfile identity |

They solve different problems.

---

# 🧪 29. Multi-Language Build and Delivery Comparison

Let's summarise the ecosystems.

| Language | Build tool | Dependency management | Typical output |
|---|---|---|---|
| C++ | CMake, Make, Ninja | vcpkg, Conan | Executable/library |
| Java | Maven, Gradle | Maven/Gradle | JAR/WAR |
| Python | Build backend | pip, uv, Poetry | Wheel/source distribution |
| C# | MSBuild, dotnet | NuGet | Application assemblies/published files |
| JavaScript | Vite, esbuild, scripts | npm, pnpm, Yarn | Bundled assets/packages |
| TypeScript | tsc, Vite | npm, pnpm, Yarn | JavaScript and assets |
| Kotlin | Gradle, Maven | Gradle/Maven | JAR or platform artefacts |
| Go | Go toolchain | Go Modules | Executable |
| Rust | Cargo | Cargo | Executable/library |

### Important observation

Not every language needs the same build process.

C++ focuses heavily on compilation and linking.

Java and C# commonly target managed runtimes.

Python often packages source and dependencies.

JavaScript frontend builds process and bundle assets.

Go and Rust provide integrated language-specific build workflows.

Professional engineers understand the build model instead of forcing every language into the same process.

---

# 🏢 30. Industry Applications

Build engineering and software delivery are used in almost every software domain.

| Industry | Application |
|---|---|
| Banking | Controlled financial-service releases |
| Healthcare | Validated clinical application deployments |
| E-commerce | Continuous delivery of web platforms |
| Cloud computing | Container image creation and deployment |
| Android | APK/AAB build and publishing |
| AI engineering | Model-serving application packaging |
| Operating systems | Kernel and system package builds |
| Embedded systems | Cross-compilation and firmware delivery |
| Enterprise software | Versioned releases and deployment pipelines |
| Gaming | Platform-specific builds and distribution |

---

# 🧪 31. Practical Engineering Laboratory

Complete these labs in sequence.

## Lab 01 — Manual Build Pipeline

Create a small C++ project.

Compile, link and execute it manually.

Document each stage.

**Expected learning:** Understand compilation and linking.

## Lab 02 — CMake Project

Create a multi-file C++ project.

Configure:

- C++20.
- Include directories.
- Executable targets.
- Debug and release builds.

**Expected learning:** CMake fundamentals.

## Lab 03 — Java Maven Project

Create a Java project.

Configure:

- Project metadata.
- Dependencies.
- Unit tests.
- Package generation.

**Expected learning:** Maven lifecycle.

## Lab 04 — Python Package

Create a Python library.

Configure `pyproject.toml`.

Build a wheel and source distribution.

**Expected learning:** Python packaging.

## Lab 05 — TypeScript Build

Create a TypeScript application.

Configure:

- Type checking.
- Build scripts.
- Dependencies.
- Lockfile.
- Production output.

**Expected learning:** Modern frontend build pipeline.

## Lab 06 — Dependency Management

Add and remove dependencies in two different language ecosystems.

Inspect transitive dependencies and lockfiles.

**Expected learning:** Dependency resolution.

## Lab 07 — Reproducible Build

Build your application in a fresh environment.

Compare dependency and toolchain versions.

Document anything that prevents reproducibility.

**Expected learning:** Build consistency.

## Lab 08 — GitHub Actions CI

Create a pipeline that performs:

- Checkout.
- Dependency installation.
- Build.
- Unit tests.
- Static analysis.

**Expected learning:** Continuous Integration.

## Lab 09 — Multi-Version Build Matrix

Configure automated testing across multiple supported language or runtime versions.

**Expected learning:** Compatibility validation.

## Lab 10 — Build Artefact Publication

Generate a software artefact.

Store it using an appropriate artefact repository or workflow mechanism.

**Expected learning:** Artefact management.

## Lab 11 — Docker Packaging

Create a Dockerfile.

Build an image and run a container.

**Expected learning:** Containerised application packaging.

## Lab 12 — Multi-Service Environment

Create a simple application and database using Docker Compose.

Verify connectivity and data persistence.

**Expected learning:** Environment orchestration.

## Lab 13 — Staging Deployment

Deploy a test application to a staging environment.

Verify:

- Application health.
- API behaviour.
- Logs.
- Configuration.

**Expected learning:** Controlled deployment.

## Lab 14 — Release and Rollback Simulation

Deploy version 1.0.

Introduce version 1.1.

Simulate a failure and restore the previous release.

Document the recovery process.

**Expected learning:** Release reliability.

## Lab 15 — Full CI/CD Pipeline

Combine:

- Build.
- Tests.
- Static analysis.
- Security scanning.
- Packaging.
- Artefact storage.
- Staging deployment.
- Release approval.

**Expected learning:** End-to-end delivery engineering.

---

# 🎓 32. Internship-Style Assignment

## Assignment ID: `STAGE-VIII-M46-A01`

### 🏛️ University Management Platform — Build and Delivery Engineering

**Scenario:** Your engineering team has completed the core University Management Platform.

Your responsibility is to establish a professional build and delivery pipeline.

## Required application components

- Student Service.
- Course Service.
- Enrolment Service.
- Payment Service.
- Notification Service.
- Database.
- REST API.
- Frontend application.

## Engineering requirements

Your pipeline must support:

1. Reproducible dependency installation.
2. Automated builds.
3. Unit tests.
4. Integration tests.
5. Static analysis.
6. Security checks.
7. Build artefact generation.
8. Artefact storage.
9. Staging deployment.
10. Release management.
11. Production deployment strategy.
12. Rollback documentation.

## Language requirements

**Primary implementation:** Python or Java.

**Second implementation:** C++20/23 or C#.

**Frontend:** TypeScript.

You do not need to implement the entire application in every language.

You must demonstrate the build and delivery workflow for the selected components.

## Required deliverables

```text
STAGE-VIII-M46-A01/
│
├── README.md
├── BUILD_ARCHITECTURE.md
├── BUILD_TOOL_CONFIGURATION.md
├── DEPENDENCY_POLICY.md
├── REPRODUCIBLE_BUILD_REPORT.md
├── CI_PIPELINE_DESIGN.md
├── CD_PIPELINE_DESIGN.md
├── SECURITY_SUPPLY_CHAIN.md
├── ARTIFACT_MANAGEMENT.md
├── CONTAINERIZATION.md
├── DEPLOYMENT_STRATEGY.md
├── RELEASE_PLAN.md
├── ROLLBACK_PLAN.md
├── POST_DEPLOYMENT_VERIFICATION.md
└── FINAL_ENGINEERING_REVIEW.md
```

These are expected repository artefacts, not files created by this module.

## Acceptance criteria

- Project builds from a clean environment.
- Dependencies are declared and controlled.
- Automated tests execute in CI.
- Static analysis is included.
- Artefacts are generated.
- Artefacts can be identified by version.
- Staging deployment is validated.
- Release steps are documented.
- Rollback strategy is defined.
- Sensitive configuration is protected.

---

# 🚀 33. Advanced Engineering Challenge

## Challenge ID: `STAGE-VIII-M46-C01`

### DHritii Companion OS — Production Build and Delivery Pipeline

Design a production-grade build and delivery architecture for a modular AI operating system.

The system may include:

```text
                DHritii Companion OS
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
       BACKEND         FRONTEND         MOBILE
       FASTAPI          REACT           ANDROID
          |               |               |
          +---------------+---------------+
                          |
                          v
                  BUILD AUTOMATION
                          |
                          v
                    CI PIPELINE
                          |
              +-----------+-----------+
              |           |           |
              v           v           v
            BUILD       TESTS      SECURITY
              |           |           |
              +-----------+-----------+
                          |
                          v
                  ARTIFACT STORAGE
                          |
                          v
                      STAGING
                          |
                          v
                    VALIDATION
                          |
                          v
                     PRODUCTION
```

## Engineering scenarios

Your pipeline should account for:

1. Backend and frontend build dependencies.
2. Database migration compatibility.
3. Mobile and desktop release differences.
4. Third-party dependency vulnerabilities.
5. Reproducible application builds.
6. Configuration and secret management.
7. Container image publishing.
8. Deployment failures.
9. Rollback and recovery.
10. Post-deployment monitoring.

## Required deliverables

```text
DHritii-Production-Delivery/
│
├── README.md
├── SYSTEM_BUILD_ARCHITECTURE.md
├── BACKEND_BUILD.md
├── FRONTEND_BUILD.md
├── ANDROID_BUILD.md
├── DEPENDENCY_LOCK_POLICY.md
├── CI_PIPELINE.md
├── CD_PIPELINE.md
├── SECURITY_SUPPLY_CHAIN.md
├── ARTIFACT_REGISTRY.md
├── CONTAINER_STRATEGY.md
├── ENVIRONMENT_CONFIGURATION.md
├── DATABASE_MIGRATION_STRATEGY.md
├── RELEASE_ENGINEERING.md
├── ROLLBACK_AND_RECOVERY.md
└── DELIVERY_REVIEW.md
```

## Advanced acceptance criteria

- Build pipelines are independently understandable.
- Shared interfaces and API contracts are validated.
- Build artefacts are versioned.
- Secrets are not embedded in images or source code.
- Database migrations are tested.
- Staging is validated before production.
- Deployment failure triggers an appropriate recovery process.
- Release evidence is documented.

This challenge evaluates your ability to design a delivery system, not merely write a YAML file.

---

# 📊 34. Technical Assessment

## T1 — Build Fundamentals

Explain:

1. What is a build system?
2. What is compilation?
3. What is linking?
4. What is incremental building?
5. What is a build artefact?
6. What is the difference between a compiler and a build tool?

## T2 — Multi-Language Build Engineering

Demonstrate:

- CMake configuration.
- Maven or Gradle build.
- Python packaging.
- TypeScript production build.
- .NET publishing or Go/Rust compilation.

## T3 — Dependency Management

Explain:

- Direct and transitive dependencies.
- Dependency resolution.
- Version constraints.
- Lockfiles.
- Reproducible builds.
- Supply-chain security.

## T4 — CI/CD

Explain:

- Continuous Integration.
- Continuous Delivery.
- Continuous Deployment.
- Pipeline triggers.
- Jobs and steps.
- Build matrices.
- Artefact storage.

## T5 — Release and Deployment

Demonstrate:

- Versioning.
- Packaging.
- Staging deployment.
- Production release planning.
- Rollback.
- Post-deployment verification.

---

# 🤝 35. Professional Assessment

| Assessment | Expected evidence |
|---|---|
| P1 — Build Management | Correct project build configuration |
| P2 — Dependency Management | Controlled dependency graph |
| P3 — Automation | Working CI workflow |
| P4 — Delivery | Valid build artefacts |
| P5 — Release Management | Versioned release |
| P6 — Deployment | Validated staging deployment |
| P7 — Reliability | Recovery and rollback plan |
| P8 — Documentation | Complete delivery documentation |

---

# 🏅 36. Module Mastery Tracker

| Level | Description | Evidence |
|---|---|---|
| L0 | Not Started | No practical work |
| L1 | Concepts Understood | Can explain builds and CI/CD |
| L2 | Implementation Completed | Can configure build pipelines |
| L3 | Independent Delivery | Can package and release software |
| L4 | Advanced Engineering | Can design deployment and recovery |
| L5 | Mastery Demonstrated | Can deliver a complete production pipeline |

Track these dimensions separately:

- Build engineering.
- Dependency management.
- CI automation.
- CD automation.
- Artefact management.
- Release engineering.
- Deployment and rollback.
- Supply-chain security.

---

# ✅ 37. Module Completion Criteria

Before moving to Module 47, you should be able to:

- [ ] Explain the software build lifecycle.
- [ ] Distinguish compilers, linkers and build systems.
- [ ] Configure a CMake project.
- [ ] Build a Java project using Maven or Gradle.
- [ ] Package a Python project.
- [ ] Build a TypeScript application.
- [ ] Understand MSBuild and the .NET CLI.
- [ ] Understand Go Modules and Cargo.
- [ ] Manage dependencies and lockfiles.
- [ ] Explain reproducible builds.
- [ ] Design a CI pipeline.
- [ ] Explain Continuous Delivery and Continuous Deployment.
- [ ] Generate and manage build artefacts.
- [ ] Package an application with Docker.
- [ ] Understand deployment environments.
- [ ] Compare deployment strategies.
- [ ] Design rollback and recovery.
- [ ] Complete assignment `STAGE-VIII-M46-A01`.
- [ ] Demonstrate the advanced engineering challenge or an equivalent project.

---

# 📚 38. Recommended Official Learning Resources

### C++ Build Engineering

- CMake Documentation — https://cmake.org/documentation/
- GNU Make — https://www.gnu.org/software/make/manual/
- Ninja — https://ninja-build.org/
- GCC — https://gcc.gnu.org/onlinedocs/

### Java and Kotlin

- Maven — https://maven.apache.org/guides/
- Gradle — https://docs.gradle.org/
- Java Build Tools — https://dev.java/

### Python

- Python Packaging — https://packaging.python.org/
- pip — https://pip.pypa.io/
- uv — https://docs.astral.sh/uv/
- PyPA Build — https://build.pypa.io/

### JavaScript and TypeScript

- npm — https://docs.npmjs.com/
- pnpm — https://pnpm.io/
- Vite — https://vite.dev/
- TypeScript — https://www.typescriptlang.org/docs/

### C# and .NET

- MSBuild — https://learn.microsoft.com/visualstudio/msbuild/
- .NET CLI — https://learn.microsoft.com/dotnet/core/tools/
- NuGet — https://learn.microsoft.com/nuget/

### Go and Rust

- Go Modules — https://go.dev/ref/mod
- Cargo — https://doc.rust-lang.org/cargo/

### CI/CD and Deployment

- GitHub Actions — https://docs.github.com/actions
- Docker — https://docs.docker.com/
- Kubernetes — https://kubernetes.io/docs/
- OpenTelemetry — https://opentelemetry.io/docs/

---

# 🧠 39. Final Mental Model

Let's connect everything you have learned.

```text
                  DEVELOPER
                      |
                      v
                  GIT PUSH
                      |
                      v
                SOURCE CHECKOUT
                      |
                      v
              DEPENDENCY RESOLUTION
                      |
                      v
                 BUILD SYSTEM
                      |
                      v
                  COMPILER
                      |
                      v
                  EXECUTABLE
                      |
                      v
                 AUTOMATED CI
                      |
             +--------+--------+
             |        |        |
             v        v        v
           TESTS    ANALYSIS  SECURITY
             |        |        |
             +--------+--------+
                      |
                      v
               BUILD ARTEFACT
                      |
                      v
                ARTEFACT STORE
                      |
                      v
                   STAGING
                      |
                      v
                RELEASE CONTROL
                      |
                      v
                 PRODUCTION
                      |
                      v
                  MONITORING
                      |
                      v
               RECOVERY IF NEEDED
```

## Ten engineering rules to remember

1. Source code is not the same as a finished software product. 🧠
2. A compiler and a build system have different responsibilities. ⚙️
3. Automate repeatable build operations. 🤖
4. Control dependency versions and sources. 🔒
5. Test clean builds, not just previously cached outputs. 🧪
6. Make CI validate every important code change. 🚀
7. Store and identify release artefacts. 📦
8. Validate software in staging before production. 🏗️
9. Plan rollback before a release fails. ↩️
10. Monitor the application after deployment. 🔭

---

# 🎯 40. Module Status and Next Step

| Component | Status |
|---|---|
| Build systems | Documentation delivered |
| Multi-language build engineering | Documentation delivered |
| Dependency management | Documentation delivered |
| Reproducible builds | Documentation delivered |
| CI/CD | Documentation delivered |
| Artefact management | Documentation delivered |
| Containerisation | Documentation delivered |
| Deployment strategies | Documentation delivered |
| Release engineering | Documentation delivered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## 🔜 Next Module — Module 47

**Production-Grade OOP Application Development** 🏢

We will bring together OOP, architecture, SOLID, design patterns, dependency injection, databases, APIs, security, testing, observability, build engineering and deployment into one complete production-style application.

This is where the concepts from the previous modules begin working together as a real software product. 🚀

**Final thought:** Writing a program is one achievement; building it consistently, testing it automatically, packaging it correctly and delivering it safely is software engineering. 👨‍💻
