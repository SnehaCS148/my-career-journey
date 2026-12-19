# 🐍 Chapter 33 — Packaging, Dependencies & Project Organisation

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Professional Python Development  
> **Chapter:** 33 of 42  
> **Level:** Beginner → Intermediate → Professional  
> **Focus:** Python Modules, Packages, pip, Dependency Management, pyproject.toml, Build Systems, Wheels, Source Distributions, Versioning and Project Organisation

---

# 🎯 1. Chapter Mission — Code Ko Distribute Kaise Karenge?

Yaar, imagine karo tumne ek excellent Python application develop ki. 💻

Tumhare laptop par sab kuch perfectly working hai:

- Python installed hai.
- Dependencies installed hain.
- Project execute ho raha hai.
- Tests pass ho rahe hain.
- Documentation complete hai.

Ab tum apna project GitHub par publish kar dete ho. 🎉

Ek developer tumhara repository clone karta hai aur run karta hai:

```bash
python main.py
```

Output:

```text
ModuleNotFoundError: No module named 'requests'
```

😭😭😭

Developer: "Bhai, code toh diya hai, dependencies kahan hain?"

Director sahab: "Beta, software banana ek baat hai. Software ko properly install aur distribute karna alag engineering discipline hai!" 😂

Yahi problem solve karne ke liye hum **Python Packaging and Dependency Management** study karte hain.

## 📦 What Is Python Packaging?

Python packaging is the process of organising Python code and its metadata into a distributable format so that other developers or applications can install and use it.

Packaging generally involves:

- Project structure.
- Modules and packages.
- Dependency declarations.
- Project metadata.
- Build configuration.
- Distribution artifacts.
- Installation instructions.
- Version management.

### Learning Outcomes

Chapter complete karne ke baad tum:

- Python modules aur packages differentiate kar paoge.
- Python package structure design kar paoge.
- `pip` ka role understand kar paoge.
- Dependencies declare aur manage kar paoge.
- `pyproject.toml` configure kar paoge.
- Build backend aur build frontend differentiate kar paoge.
- Source distributions aur wheels samajh paoge.
- Editable installations perform kar paoge.
- Python packages build kar paoge.
- Package versioning understand kar paoge.
- Project dependencies ko reproducibly manage kar paoge.
- Professional Python repository organise kar paoge. 🚀

---

# 🧠 2. Module vs Package vs Distribution

Sabse pehle ek common confusion clear karte hain. 😂

Python ecosystem mein **module, package aur distribution** related concepts hain, lekin interchangeable terms nahi hain.

## 2.1 Module

A Python module is generally a Python source file containing definitions and statements.

Example:

```text
calculator.py
```

File:

```python
def add(a, b):
    return a + b


def subtract(a, b):
    return a - b
```

Import:

```python
import calculator

print(calculator.add(10, 20))
```

Output:

```text
30
```

Yahan `calculator.py` ek module hai.

## 2.2 Package

A Python package modules ko organise karne ka mechanism hai.

Example:

```text
student_management/
│
├── __init__.py
├── student.py
├── marks.py
└── results.py
```

Import:

```python
from student_management import student
```

Package ke through related modules organised form mein available hote hain.

### Important: `__init__.py`

Traditional regular packages mein `__init__.py` package directory ko identify karta hai.

Example:

```python
# student_management/__init__.py

from .student import Student
```

Now:

```python
from student_management import Student
```

Modern Python namespace packages bhi support karta hai, jinke liye `__init__.py` mandatory nahi hota.

## 2.3 Distribution Package

Distribution package woh installable project artifact hai jo package indexes ya other distribution channels ke through users ko provide kiya ja sakta hai.

Example:

```text
student_management-1.0.0-py3-none-any.whl
```

Is artifact ko install kiya ja sakta hai:

```bash
python -m pip install student-management
```

### Comparison

| Concept | Meaning | Example |
|---|---|---|
| Module | Python source file | `calculator.py` |
| Package | Importable module organisation | `student_management/` |
| Distribution | Installable software project | `student_management-1.0.0.whl` |

**Remember:** Import name aur distribution name different ho sakte hain.

Example:

```bash
python -m pip install Pillow
```

Python code:

```python
from PIL import Image
```

Distribution name `Pillow` hai, import package name `PIL` hai. 😎

---

# 🏗️ 3. Python Project Organisation

Ab ek professional project structure design karte hain.

Suppose hum ek Student Management application build kar rahe hain.

### Basic Structure

```text
student-management/
│
├── student_management/
│   ├── __init__.py
│   ├── student.py
│   ├── marks.py
│   └── results.py
│
├── tests/
│   ├── test_student.py
│   └── test_results.py
│
├── README.md
├── pyproject.toml
└── .gitignore
```

Yeh structure small projects ke liye suitable ho sakta hai.

Lekin larger projects mein ek additional pattern commonly use hota hai: **src layout**.

## 3.1 src Layout

```text
student-management/
│
├── src/
│   └── student_management/
│       ├── __init__.py
│       ├── student.py
│       ├── marks.py
│       └── results.py
│
├── tests/
│   ├── test_student.py
│   └── test_results.py
│
├── README.md
├── pyproject.toml
└── .gitignore
```

### Why src Layout?

`src/` layout actual importable package ko project root se separate rakhta hai.

Isse accidental imports from the repository root avoid karne mein help milti hai.

Package ko properly install karke test karna easier hota hai.

### Industry Insight

Large projects mein code organisation important hota hai because:

- Multiple modules independently maintain kiye ja sakte hain.
- Tests source code se separate rehte hain.
- Packaging configuration clearer hoti hai.
- Import behaviour more predictable ho sakta hai.

---

# 📥 4. pip — Python Package Installer

Ab aate hain Python ecosystem ke ek essential tool par! 🔥

**pip is a package installer for Python.**

Iska use Python packages aur distributions install karne ke liye hota hai.

### Install a Package

```bash
python -m pip install requests
```

### Check Installed Packages

```bash
python -m pip list
```

### Show Package Information

```bash
python -m pip show requests
```

### Upgrade a Package

```bash
python -m pip install --upgrade requests
```

### Uninstall a Package

```bash
python -m pip uninstall requests
```

### Install a Specific Version

```bash
python -m pip install requests==2.32.0
```

### Install from requirements.txt

```bash
python -m pip install -r requirements.txt
```

### Why Use `python -m pip`?

Yeh command selected Python interpreter ke saath associated pip module execute karti hai.

Agar system mein multiple Python installations hain, toh plain `pip` command kabhi wrong interpreter ke environment ko target kar sakti hai.

Example:

```bash
python -m pip --version
```

Output mein pip ka location aur Python version verify kar sakte ho.

**Engineering Rule:** Selected environment ke package manager ko target karne ke liye `python -m pip` a good default hai. ❤️

---

# 📦 5. Dependency Management

Yaar, maan lo tumhara application 5 external libraries use karta hai:

```python
import requests
import numpy
import pandas
import flask
import pytest
```

Ab doosre developer ko kaise pata chalega ki kaun-kaun si libraries install karni hain?

Isi problem ko solve karta hai dependency management.

**A dependency is an external package or component required by a project to function correctly.**

### Types of Dependencies

| Type | Purpose |
|---|---|
| Runtime Dependencies | Application execution ke liye |
| Development Dependencies | Development and testing ke liye |
| Optional Dependencies | Specific features ke liye |
| Transitive Dependencies | Direct dependencies ke required packages |

### Example

Tumhara project directly `requests` use karta hai.

`requests` internally other packages par depend kar sakta hai.

Those packages are transitive dependencies.

```text
YOUR APPLICATION
       |
       v
    REQUESTS
       |
       v
   DEPENDENCIES
```

### Why Dependency Management Matters?

- Reproducible environments.
- Version compatibility.
- Security updates.
- Installation automation.
- Team collaboration.
- Deployment consistency.

### Dependency Conflict Example

Suppose:

```text
Package A requires Library X < 3
Package B requires Library X >= 3
```

Dono requirements ek saath satisfy nahi ho sakti.

Isse dependency resolution conflict ho sakta hai.

**Important:** Dependency management ka objective sirf packages install karna nahi, compatible package versions maintain karna bhi hai.

---

# 📄 6. requirements.txt

Python projects mein dependencies list karne ka common method `requirements.txt` hai.

### Example

```text
requests==2.32.0
numpy>=2.0
pytest>=8.0
```

### Meaning

| Requirement | Meaning |
|---|---|
| `requests==2.32.0` | Exact version |
| `numpy>=2.0` | Version 2.0 or higher |
| `pytest>=8.0` | Version 8.0 or higher |

### Install Requirements

```bash
python -m pip install -r requirements.txt
```

### Generate Current Environment Snapshot

```bash
python -m pip freeze > requirements.txt
```

### Inspect Installed Dependencies

```bash
python -m pip freeze
```

### Important Difference

`pip freeze` installed environment ka snapshot generate karta hai.

Ismein direct aur transitive dependencies dono aa sakti hain.

Yeh necessarily tumhare project ke intentionally declared direct dependencies ki clean list nahi hoti.

### requirements.txt Limitations

- Dependency purpose clear nahi hota.
- Development aur production dependencies separate karna manual ho sakta hai.
- Version constraints ko carefully maintain karna padta hai.
- Full reproducibility ke liye environment aur platform details bhi matter karte hain.

### Multiple Requirements Files

Example:

```text
requirements/
│
├── base.txt
├── development.txt
└── production.txt
```

`development.txt`:

```text
-r base.txt

pytest
ruff
mypy
```

`production.txt`:

```text
-r base.txt

gunicorn
```

This is one possible project convention, not a mandatory Python standard.

---

# ⚙️ 7. pyproject.toml — Modern Python Project Configuration

Ab ek important concept! 🚀

Python ecosystem mein `pyproject.toml` modern project configuration ka standardised location hai.

It is specified by PEP 518 and extended by related packaging standards.

Ismein project metadata, build configuration aur supported tool settings declare kiye ja sakte hain.

### Basic Example

```toml
[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"

[project]
name = "student-management"
version = "1.0.0"
description = "A student management application"
requires-python = ">=3.12"

dependencies = [
    "requests>=2.32",
]

[project.optional-dependencies]
dev = [
    "pytest",
    "ruff",
    "mypy",
]
```

### Section Explanation

**`[build-system]`**

Defines the build system requirements and backend.

**`[project]`**

Contains project metadata.

**`name`**

Distribution package name.

**`version`**

Project release version.

**`requires-python`**

Supported Python version requirement.

**`dependencies`**

Runtime dependencies.

**`[project.optional-dependencies]`**

Optional dependency groups, commonly used for development or additional features.

### Install Project

```bash
python -m pip install .
```

### Install With Development Extras

```bash
python -m pip install ".[dev]"
```

### Why pyproject.toml?

- Standard project metadata.
- Build configuration.
- Dependency declarations.
- Tool configuration.
- Better packaging integration.

**Remember:** `pyproject.toml` itself package installer nahi hai. It provides configuration consumed by packaging tools and other supported tools.

---

# 🏗️ 8. Build System — Frontend and Backend

Ab packaging architecture samajhte hain.

Python packaging mein build frontend aur build backend ke roles different hote hain.

### Build Frontend

Build frontend user-facing tool hota hai jo build process initiate karta hai.

Example:

- `build`

### Build Backend

Build backend actual distribution artifacts generate karta hai.

Examples:

- setuptools
- Hatchling
- Flit
- Poetry Core

### Architecture

```text
        DEVELOPER
            |
            v
       BUILD FRONTEND
          (build)
            |
            v
       BUILD BACKEND
        (setuptools)
            |
       -------------
       |           |
       v           v
      SDIST       WHEEL
       |           |
       v           v
   SOURCE       INSTALLABLE
   ARCHIVE       ARCHIVE
```

### Why Separate Them?

Is separation se build process standardised aur backend-independent ho sakta hai.

Different projects different backends use kar sakte hain while compatible build interfaces follow karte hain.

### Example Configuration

```toml
[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"
```

Here:

- Build frontend: `build`
- Build backend: `setuptools.build_meta`

---

# 📦 9. Source Distribution — sdist

**Source distribution (sdist) is an archive containing source files and metadata required to build or install a Python project.**

Common filename:

```text
student_management-1.0.0.tar.gz
```

### Characteristics

- Contains source code.
- Can contain project metadata.
- Can include files needed for building.
- Usually requires a build step before installation.

### Example

```bash
python -m pip install student_management-1.0.0.tar.gz
```

pip suitable build process use karke package install karne ki koshish karega.

### Why sdist?

- Source distribution.
- Build-time compatibility.
- Source inspection.
- Package rebuilding.

**Important:** A source distribution should include all files needed for its intended build and installation workflow. Poorly configured projects can accidentally omit required files.

---

# 🎡 10. Wheel Distribution

Ab wheel samjhte hain! 🔥

**A wheel is a built distribution format for Python packages.**

Its standard extension is:

```text
.whl
```

Example:

```text
student_management-1.0.0-py3-none-any.whl
```

### Wheel Filename Structure

```text
student_management-1.0.0-py3-none-any.whl
```

| Part | Meaning |
|---|---|
| student_management | Distribution name |
| 1.0.0 | Version |
| py3 | Python compatibility tag |
| none | ABI tag |
| any | Platform tag |

This example is a pure-Python wheel compatible with the indicated Python tag and platform-independent tag.

### Why Wheels?

- Pre-built distribution.
- Faster installation in many cases.
- Avoids rebuilding compatible packages.
- Standard packaging format.

### Wheel vs sdist

| Feature | sdist | Wheel |
|---|---|---|
| Format | `.tar.gz` commonly | `.whl` |
| Contains | Source distribution | Built distribution |
| Build step | May be required | Already built |
| Installation | May invoke build process | Direct installation when compatible |
| Use | Source distribution | Built distribution |

**Important:** Wheel compatibility tags determine whether a wheel can be installed on a given Python environment.

---

# 🔨 11. Building Your First Python Package

Ab theory ko practical banate hain! 😎

Project:

`greeting_tool`

### Step 1 — Project Structure

```text
greeting-tool/
│
├── src/
│   └── greeting_tool/
│       ├── __init__.py
│       └── greetings.py
│
├── README.md
└── pyproject.toml
```

### Step 2 — greetings.py

```python
"""Greeting utilities."""


def greet(name: str) -> str:
    """Return a greeting for the supplied name."""

    return f"Hello, {name}!"
```

### Step 3 — __init__.py

```python
from .greetings import greet

__all__ = ["greet"]
```

### Step 4 — pyproject.toml

```toml
[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"

[project]
name = "greeting-tool"
version = "1.0.0"
description = "A simple greeting utility"
readme = "README.md"
requires-python = ">=3.12"

[tool.setuptools.packages.find]
where = ["src"]
```

### Step 5 — README.md

```markdown
# Greeting Tool

A simple Python package for generating greetings.

## Installation

```bash
python -m pip install greeting-tool
```

## Usage

```python
from greeting_tool import greet

print(greet("Aman"))
```
```

### Step 6 — Install Build Frontend

```bash
python -m pip install build
```

### Step 7 — Build Package

Project root se execute karo:

```bash
python -m build
```

Expected output directory:

```text
dist/
│
├── greeting_tool-1.0.0.tar.gz
└── greeting_tool-1.0.0-py3-none-any.whl
```

Actual wheel filename build system aur compatibility tags ke according vary kar sakta hai.

### Step 8 — Install Wheel Locally

```bash
python -m pip install dist/greeting_tool-1.0.0-py3-none-any.whl
```

### Step 9 — Test Import

```bash
python -c "from greeting_tool import greet; print(greet('Aman'))"
```

Output:

```text
Hello, Aman!
```

Bhaiiiii! 😂🎉 Tumne apna first distributable Python package build kar liya!

---

# 🔄 12. Editable Installation

Development ke time ek useful installation mode hota hai: editable installation.

Command:

```bash
python -m pip install -e .
```

### What Does It Do?

Editable installation project ko development environment mein install karti hai without requiring a fresh regular installation for every source edit.

For modern build backends, this behaviour is supported through the editable installation mechanism defined by Python packaging standards.

### Example

Project:

```text
greeting-tool/
│
├── src/
│   └── greeting_tool/
│       ├── __init__.py
│       └── greetings.py
│
└── pyproject.toml
```

Install:

```bash
python -m pip install -e .
```

Now modify:

```python
def greet(name: str) -> str:
    return f"Welcome, {name}!"
```

Next import generally updated source behaviour observe kar sakta hai without reinstalling.

### Editable vs Regular Installation

| Editable | Regular |
|---|---|
| Development workflow | Normal installation workflow |
| Source changes generally visible | Installed artifact copied/built according to backend |
| Useful for active development | Useful for consumers and deployment |
| `pip install -e .` | `pip install .` |

**Important:** Editable installations are primarily a development convenience. Distribution and deployment testing should also verify built artifacts.

---

# 🔢 13. Semantic Versioning

Suppose tumhara package version hai:

```text
1.2.3
```

Iska structure:

```text
MAJOR.MINOR.PATCH
```

Semantic Versioning (SemVer) ek versioning convention hai.

### MAJOR

Incompatible API changes.

Example:

```text
1.2.3 → 2.0.0
```

### MINOR

Backward-compatible functionality additions.

Example:

```text
1.2.3 → 1.3.0
```

### PATCH

Backward-compatible bug fixes.

Example:

```text
1.2.3 → 1.2.4
```

### Comparison

| Change | Version Example |
|---|---|
| Breaking API change | 1.0.0 → 2.0.0 |
| New compatible feature | 1.0.0 → 1.1.0 |
| Bug fix | 1.0.0 → 1.0.1 |

### Why Versioning Matters?

- Dependency compatibility.
- Release tracking.
- Upgrade decisions.
- Bug fix identification.
- API stability communication.

**Important:** Semantic Versioning is a convention. Python packaging tools can represent versions using Python's version-specifier standards, and not every project follows SemVer exactly.

---

# 🔐 14. Dependency Version Constraints

Ab ek important engineering problem!

Suppose tumhara application requests library ke specific behaviour par depend karta hai.

Agar dependency ka major update breaking changes introduce kar de, toh application fail ho sakti hai.

Isliye dependency constraints define karte hain.

### Exact Version

```toml
dependencies = [
    "requests==2.32.0"
]
```

### Minimum Version

```toml
dependencies = [
    "requests>=2.32"
]
```

### Compatible Release Constraint

```toml
dependencies = [
    "requests~=2.32"
]
```

Compatible release operator version compatibility constraints express karta hai.

For example, `~=2.32` ka meaning approximately:

```text
>=2.32, ==2.*
```

### Version Range

```toml
dependencies = [
    "requests>=2.32,<3"
]
```

### Important Operators

| Operator | Meaning |
|---|---|
| `==` | Exact version |
| `>=` | Minimum version |
| `<=` | Maximum version |
| `!=` | Exclude version |
| `<` | Less than |
| `>` | Greater than |
| `~=` | Compatible release |

### Engineering Insight

Overly restrictive constraints updates block kar sakti hain.

Overly broad constraints incompatible versions allow kar sakti hain.

Good dependency constraints project requirements aur compatibility testing ke according choose karni chahiye.

---

# 🔍 15. Dependency Resolution

Dependency resolution ka objective compatible package versions identify karna hai.

Suppose:

```text
Application
   |
   |---- Package A >= 2
   |
   |---- Package B
             |
             |---- Package A < 3
```

Compatible range:

```text
Package A >= 2 AND Package A < 3
```

Resolver available versions mein se compatible version select karne ki koshish karega.

### Dependency Conflict

Suppose:

```text
Package A requires Library X < 2

Package B requires Library X >= 3
```

Compatible version available nahi hai.

Resolver dependency conflict report kar sakta hai.

### How to Investigate?

1. Error message read karo.
2. Direct dependencies identify karo.
3. Transitive dependency requirements inspect karo.
4. Compatible versions find karo.
5. Constraints update karo.
6. Clean environment mein installation test karo.

### Useful Commands

```bash
python -m pip check
```

Installed distributions ki declared dependencies check karta hai.

```bash
python -m pip show requests
```

Package metadata inspect karta hai.

```bash
python -m pip freeze
```

Installed environment ka snapshot deta hai.

**Remember:** Dependency conflicts ko blindly downgrade karke solve mat karo. First understand the compatibility requirement. 🧠

---

# 🧊 16. Reproducible Environments

Ek developer ke laptop par project working hai.

Doosre developer ke laptop par fail ho raha hai.

Why?

Possible reasons:

- Different Python versions.
- Different package versions.
- OS differences.
- Missing system libraries.
- Environment variables.
- Different configuration.

**Reproducible environment ka objective development ya execution conditions ko consistently recreate karna hai.**

### Basic Workflow

```text
       PROJECT
          |
          v
    DECLARE DEPENDENCIES
          |
          v
     CREATE VENV
          |
          v
    INSTALL DEPENDENCIES
          |
          v
       RUN TESTS
          |
          v
     VERIFY ENVIRONMENT
```

### requirements.txt

```text
requests==2.32.0
pytest==8.3.0
```

### Install in Fresh Environment

```bash
python -m venv .venv
```

Activate:

```powershell
.venv\Scripts\Activate.ps1
```

Install:

```bash
python -m pip install -r requirements.txt
```

### Important Limitation

Pinned package versions help reproducibility, but they do not guarantee identical behaviour across every operating system and machine.

Additional factors:

- Python implementation.
- Python version.
- Operating system.
- CPU architecture.
- Native dependencies.
- Environment configuration.

**Engineering Rule:** Reproducibility is a complete environment-management problem, not just a requirements file. ❤️

---

# 🧰 17. Dependency Management Tools and Ecosystem

Python ecosystem mein multiple tools available hain.

### pip

Python package installation tool.

### venv

Standard library virtual environment mechanism.

### build

Python package distributions build karne ke liye frontend.

### setuptools

Popular build backend and packaging toolset.

### Hatchling

Modern Python build backend.

### Poetry

Python project dependency and packaging management tool.

### uv

Python package and project management tool.

### Comparison

| Tool | Primary Role |
|---|---|
| pip | Package installation |
| venv | Virtual environments |
| build | Distribution building |
| setuptools | Build backend |
| Hatchling | Build backend |
| Poetry | Project and dependency management |
| uv | Fast package and project management |

### Important

In tools ke features overlap kar sakte hain.

Har project ko sab tools ki zaroorat nahi hoti.

Choose tooling based on project requirements, team familiarity and workflow.

---

# 🏭 18. Industry Reality Check — Dependency Conflict Before Release

Ab ek hypothetical software engineering scenario! 🏢

Ek company ka Python backend production release ke liye prepare ho raha hai.

Application locally working hai.

CI pipeline mein dependency installation fail ho jaati hai. 😭

### Problem

Project requirements:

```text
library-a>=2.0
library-b>=1.0
```

Lekin:

```text
library-a requires common-library<3

library-b requires common-library>=3
```

Dono constraints incompatible hain.

### Step 1 — Identify the Failure

CI logs inspect karo.

Error dependency resolution stage mein aa raha hai, application runtime mein nahi.

### Step 2 — Inspect Dependency Tree

Direct dependencies identify karo.

Unki transitive requirements inspect karo.

### Step 3 — Understand Compatibility

Check karo:

- Newer `library-a` release available hai?
- Older `library-b` compatible hai?
- Alternative package available hai?
- Application ko updated API support karna possible hai?

### Step 4 — Apply Correct Resolution

Compatible dependency versions choose karo.

Requirements ya project metadata update karo.

### Step 5 — Clean Environment Test

Existing laptop environment par rely mat karo.

Fresh virtual environment create karo.

```bash
python -m venv .venv
```

Install dependencies:

```bash
python -m pip install -e ".[dev]"
```

### Step 6 — Run Tests

```bash
python -m pytest
```

### Step 7 — Build Distribution

```bash
python -m build
```

### Step 8 — Validate Artifacts

Generated wheel aur source distribution inspect karo.

### Root-Cause Analysis

| Stage | Action |
|---|---|
| Detection | CI dependency installation failed |
| Investigation | Dependency requirements inspected |
| Root Cause | Incompatible transitive constraints |
| Resolution | Compatible package versions selected |
| Verification | Clean environment installation |
| Final Check | Tests and build validation |

### Engineering Lesson

"Works on my machine" release readiness ka proof nahi hai. 😂

A professional project should be installable, testable and buildable in a clean environment.

---

# 🚀 19. Practical Project — Build and Distribute a Python Utility

Ab complete hands-on exercise! 🔥

Project:

**Text Utility Package**

Is package mein hum text-related reusable functions implement karenge.

### Project Structure

```text
text-utility/
│
├── src/
│   └── text_utility/
│       ├── __init__.py
│       └── operations.py
│
├── tests/
│   └── test_operations.py
│
├── README.md
├── pyproject.toml
└── .gitignore
```

### Step 1 — operations.py

```python
"""Reusable text processing operations."""


def reverse_text(text: str) -> str:
    """
    Reverse a string.

    Args:
        text: Input string.

    Returns:
        Reversed string.
    """

    return text[::-1]


def count_words(text: str) -> int:
    """
    Count whitespace-separated words.

    Args:
        text: Input string.

    Returns:
        Number of words.
    """

    return len(text.split())


def is_palindrome(text: str) -> bool:
    """
    Check whether text is a palindrome.

    Args:
        text: Input string.

    Returns:
        True if the normalised text is a palindrome.
    """

    normalised = "".join(
        character.casefold()
        for character in text
        if character.isalnum()
    )

    return normalised == normalised[::-1]
```

### Step 2 — __init__.py

```python
from .operations import (
    reverse_text,
    count_words,
    is_palindrome,
)

__all__ = [
    "reverse_text",
    "count_words",
    "is_palindrome",
]
```

### Step 3 — test_operations.py

```python
import pytest

from text_utility import (
    reverse_text,
    count_words,
    is_palindrome,
)


def test_reverse_text():

    assert reverse_text("python") == "nohtyp"


def test_count_words():

    assert count_words("Python is powerful") == 3


@pytest.mark.parametrize(
    "text, expected",
    [
        ("madam", True),
        ("Racecar", True),
        ("hello", False),
        ("", True),
    ],
)
def test_is_palindrome(text, expected):

    assert is_palindrome(text) is expected
```

### Step 4 — pyproject.toml

```toml
[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"

[project]
name = "text-utility"
version = "1.0.0"
description = "Reusable Python text utility functions"
readme = "README.md"
requires-python = ">=3.12"

[project.optional-dependencies]
dev = [
    "pytest",
    "build",
    "ruff",
]

[tool.setuptools.packages.find]
where = ["src"]

[tool.pytest.ini_options]
testpaths = ["tests"]

[tool.ruff]
line-length = 88
```

### Step 5 — Install

```bash
python -m venv .venv
```

Activate:

```powershell
.venv\Scripts\Activate.ps1
```

Install project:

```bash
python -m pip install -e ".[dev]"
```

### Step 6 — Test

```bash
python -m pytest -v
```

### Step 7 — Lint and Format

```bash
python -m ruff check .
```

```bash
python -m ruff format .
```

### Step 8 — Build

```bash
python -m build
```

### Step 9 — Inspect

```text
dist/
│
├── text_utility-1.0.0.tar.gz
└── text_utility-1.0.0-py3-none-any.whl
```

### Step 10 — Install Wheel

```bash
python -m pip install dist/text_utility-1.0.0-py3-none-any.whl
```

### Step 11 — Test Import

```bash
python -c "from text_utility import reverse_text; print(reverse_text('Aman'))"
```

Output:

```text
namA
```

Congratulations bhai! 😂🎉

Tumne reusable Python package create, test, build aur install kar liya.

---

# 🧪 20. Package Testing and Artifact Validation

Ek important professional concept!

Source code tests pass hona sufficient nahi hai.

Kabhi-kabhi packaging configuration mein mistake hoti hai.

Example:

- Required module wheel mein include nahi hua.
- README missing hai.
- Package metadata incorrect hai.
- Dependencies incorrectly declared hain.

### What Should Be Tested?

1. Source code tests.
2. Package build.
3. Wheel installation.
4. Source distribution installation.
5. Import behaviour.
6. Dependency installation.
7. Public API behaviour.

### Validate Wheel Contents

Build complete hone ke baad wheel archive inspect kar sakte ho.

```bash
python -m zipfile -l dist/text_utility-1.0.0-py3-none-any.whl
```

### Test Installation in a Fresh Environment

```bash
python -m venv package-test-env
```

Activate the new environment.

```powershell
package-test-env\Scripts\Activate.ps1
```

Install wheel:

```bash
python -m pip install dist/text_utility-1.0.0-py3-none-any.whl
```

Import:

```bash
python -c "import text_utility; print(text_utility.__file__)"
```

This verifies that the built distribution can be installed and imported in a separate environment.

---

# 📤 21. Publishing Python Packages

Ab maan lo tumhara package ready hai.

Ab ise other developers ke liye publish karna hai.

Python packages commonly Python Package Index (PyPI) par publish kiye jaate hain.

### PyPI

PyPI is the Python Package Index, a repository of Python software distributions.

Official website:

https://pypi.org/

### Publishing Workflow

```text
      DEVELOP PACKAGE
            |
            v
       RUN TESTS
            |
            v
       BUILD FILES
            |
            v
       VERIFY ARTIFACTS
            |
            v
       TEST INSTALLATION
            |
            v
       UPLOAD TO PYPI
            |
            v
       USERS INSTALL PACKAGE
```

### Install Twine

```bash
python -m pip install twine
```

### Check Distribution Files

```bash
python -m twine check dist/*
```

### Upload to TestPyPI

TestPyPI is a separate testing environment for Python package publishing.

```bash
python -m twine upload --repository testpypi dist/*
```

### Upload to PyPI

```bash
python -m twine upload dist/*
```

### Security Precautions

- Never hardcode API tokens in source code.
- Use secure credential storage.
- Use trusted publishing where supported.
- Protect release credentials.
- Verify package names before publishing.
- Inspect generated artifacts.
- Avoid accidentally uploading secrets.

**Important:** Publishing is a release action. Verify the package, version, metadata and artifact contents before uploading.

---

# 🔐 22. Dependency Security and Supply Chain

Yaar, package install karna easy hai.

Lekin kya har package trustworthy hota hai? 🤔

Not necessarily.

Python applications external dependencies par rely karti hain.

A compromised dependency project ke security posture ko affect kar sakti hai.

### Common Risks

- Malicious packages.
- Compromised maintainer accounts.
- Vulnerable package versions.
- Dependency confusion.
- Typosquatting.
- Unmaintained dependencies.
- Exposed credentials.

### Security Best Practices

1. Trusted package sources use karo.
2. Package names verify karo.
3. Dependencies regularly review karo.
4. Security updates apply karo.
5. Unnecessary dependencies avoid karo.
6. Locking or constraints strategy adopt karo.
7. Build artifacts inspect karo.
8. Secrets repository mein commit mat karo.

### Dependency Audit

A basic tool:

```bash
python -m pip audit
```

For this command, install the `pip-audit` package:

```bash
python -m pip install pip-audit
```

Then:

```bash
python -m pip_audit
```

It can identify known vulnerabilities in installed Python distributions based on its vulnerability data sources.

**Important:** Security scanning does not guarantee that every dependency is safe. It is one component of a broader supply-chain security process.

---

# ⚖️ 23. Common Packaging Mistakes

| Mistake | Consequence |
|---|---|
| Missing package metadata | Build or installation issues |
| Incorrect package discovery | Modules missing from distribution |
| Missing runtime dependencies | Import failures |
| Unclear version constraints | Compatibility problems |
| Testing only editable install | Built package defects missed |
| Publishing without verification | Broken release |
| Committing virtual environment | Large and platform-specific repository |
| Hardcoding secrets | Security exposure |
| Incorrect distribution name | Installation confusion |
| Ignoring dependency conflicts | Build and deployment failures |

### Professional Checklist

Before release:

- [ ] Metadata verified.
- [ ] Dependencies declared.
- [ ] Package discovery verified.
- [ ] Tests passing.
- [ ] Linting passing.
- [ ] Build successful.
- [ ] Wheel inspected.
- [ ] sdist inspected.
- [ ] Fresh installation tested.
- [ ] README updated.
- [ ] Version verified.
- [ ] Secrets excluded.

---

# 🎓 24. AKTU Semester Examination Preparation

Ab exam mode ON! 📚🔥

## Important Short Questions

**Q1. What is Python packaging?**

Python packaging is the process of organising code and metadata into distributable formats for installation and reuse.

**Q2. What is a Python module?**

A module is generally a Python source file containing definitions and statements.

**Q3. What is a Python package?**

A package organises related Python modules into a structured importable namespace.

**Q4. What is pip?**

pip is a Python package installer.

**Q5. What is a dependency?**

A dependency is an external package required by a project.

**Q6. What is requirements.txt?**

It is a commonly used text file for specifying package installation requirements.

**Q7. What is pyproject.toml?**

It is a standard configuration file used for Python project metadata, build-system configuration and supported tool settings.

**Q8. What is a wheel?**

A wheel is a built distribution format for Python packages.

**Q9. What is sdist?**

A source distribution is an archive containing project source and build-related files.

**Q10. What is editable installation?**

It installs a project in a development-oriented mode where source changes are generally visible without reinstalling.

**Q11. What is dependency resolution?**

It is the process of identifying compatible package versions satisfying dependency requirements.

**Q12. What is semantic versioning?**

It is a versioning convention using MAJOR.MINOR.PATCH.

## Important Long Questions

1. Explain Python modules and packages with examples.
2. Explain pip and its important commands.
3. Discuss Python dependency management.
4. Explain requirements.txt and its limitations.
5. Explain pyproject.toml with a suitable example.
6. Differentiate between build frontend and build backend.
7. Explain source distribution and wheel.
8. Explain editable installation.
9. Discuss semantic versioning.
10. Explain Python package building and distribution.
11. Discuss dependency resolution and reproducible environments.
12. Explain Python package publishing workflow.

---

# 🎤 25. Interview Questions

### Q1. What is the difference between a module and a package?

A module is generally a Python source file, while a package organises related modules into an importable structure.

### Q2. What is the difference between an import name and a distribution name?

The import name is used in Python import statements, while the distribution name identifies the installable project.

### Q3. Why use python -m pip?

It associates pip execution with the selected Python interpreter.

### Q4. What is a transitive dependency?

A dependency required by another dependency rather than directly declared by the application.

### Q5. What is the purpose of pyproject.toml?

It stores standard project metadata, build configuration and supported tool settings.

### Q6. What is the difference between build frontend and backend?

The frontend initiates the build process; the backend generates distribution artifacts.

### Q7. What is a wheel?

A built Python distribution archive.

### Q8. What is an sdist?

A source distribution archive.

### Q9. Why is editable installation useful?

It supports active development by exposing source changes without requiring repeated normal installations.

### Q10. Does pip freeze guarantee reproducibility?

No. It snapshots installed distributions, but complete reproducibility also depends on interpreter, platform, native dependencies and environment configuration.

### Q11. What is dependency resolution?

Selecting compatible versions of dependencies satisfying the declared constraints.

### Q12. Why test a built wheel?

To verify the actual distribution artifact, not just the source checkout or editable installation.

---

# 🧠 26. Multiple Choice Questions

**Q1. Which command installs a Python package?**

A. `python -m pip install`  
B. `python -m pytest`  
C. `python -m black`  
D. `python -m unittest`

**Answer:** A — `python -m pip install` ✅

**Q2. Which file commonly stores modern Python project configuration?**

A. README.md  
B. pyproject.toml  
C. output.txt  
D. index.html

**Answer:** B — pyproject.toml ✅

**Q3. Which is a built Python distribution format?**

A. `.txt`  
B. `.whl`  
C. `.png`  
D. `.log`

**Answer:** B — `.whl` ✅

**Q4. What is the common extension of a source distribution archive?**

A. `.tar.gz`  
B. `.exe`  
C. `.html`  
D. `.json`

**Answer:** A — `.tar.gz` ✅

**Q5. Which command creates a pip-installed editable project?**

A. `pip remove .`  
B. `pip install -e .`  
C. `pip freeze .`  
D. `pip check -e`

**Answer:** B — `pip install -e .` ✅

**Q6. Which command builds Python distribution artifacts using the build frontend?**

A. `python -m build`  
B. `python -m pytest`  
C. `python -m unittest`  
D. `python -m venv`

**Answer:** A — `python -m build` ✅

**Q7. Which section declares runtime dependencies in pyproject.toml?**

A. `[project]` with `dependencies`  
B. `[tests]`  
C. `[readme]`  
D. `[runtime]`

**Answer:** A — `[project]` with `dependencies` ✅

**Q8. Which command checks installed dependency consistency?**

A. `python -m pip check`  
B. `python -m pip build`  
C. `python -m pip test`  
D. `python -m pip clean`

**Answer:** A — `python -m pip check` ✅

**Q9. Which tool is commonly used as a Python build frontend?**

A. build  
B. pytest  
C. pdb  
D. mypy

**Answer:** A — build ✅

**Q10. What does PATCH represent in semantic versioning?**

A. Breaking API change  
B. Compatible new feature  
C. Backward-compatible bug fix  
D. Package removal

**Answer:** C — Backward-compatible bug fix ✅

---

# 🏗️ 27. Engineering Challenges

Ab practical engineering tasks! 😂🔥

### Challenge 1 — Create a Reusable Package

Create a package named:

```text
calculator-tool
```

Implement:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Input validation.

### Challenge 2 — Add Package Metadata

Create `pyproject.toml` with:

- Name.
- Version.
- Description.
- Python requirement.
- Runtime dependencies.
- Development dependencies.

### Challenge 3 — Build Distributions

Run:

```bash
python -m pip install build
python -m build
```

Inspect `dist/`.

### Challenge 4 — Test the Wheel

Create a fresh virtual environment.

Install the wheel.

Verify imports and functionality.

### Challenge 5 — Dependency Conflict Simulation

Create a dependency compatibility problem in a controlled test environment.

Investigate resolver output and identify compatible versions.

### Challenge 6 — Write a Release README

Document:

- Installation.
- Usage.
- Supported Python versions.
- Dependencies.
- Testing.
- Version history.
- License.

### Challenge 7 — Publish to TestPyPI

Create a test package and practise the publishing workflow using TestPyPI.

Never publish personal secrets or credentials in the repository.

---

# 📋 28. Chapter Summary

Aaj humne Python project ko properly organise, package aur distribute karna seekha! 🚀

| Concept | Key Learning |
|---|---|
| Module | Python source module |
| Package | Organised importable modules |
| Distribution | Installable project artifact |
| pip | Package installer |
| Dependencies | External requirements |
| requirements.txt | Installation requirements |
| pyproject.toml | Project configuration |
| Build Frontend | Initiates package build |
| Build Backend | Generates distributions |
| sdist | Source distribution |
| Wheel | Built distribution |
| Editable Install | Development-oriented installation |
| SemVer | MAJOR.MINOR.PATCH convention |
| Dependency Resolution | Compatible versions selection |
| Reproducibility | Consistent environment recreation |
| PyPI | Python package index |

### Final Checklist

- [ ] Module aur package differentiate kar sakta hoon.
- [ ] Distribution package explain kar sakta hoon.
- [ ] pip commands use kar sakta hoon.
- [ ] Dependencies declare kar sakta hoon.
- [ ] requirements.txt maintain kar sakta hoon.
- [ ] pyproject.toml create kar sakta hoon.
- [ ] Build frontend/backend differentiate kar sakta hoon.
- [ ] sdist aur wheel explain kar sakta hoon.
- [ ] Python package build kar sakta hoon.
- [ ] Editable installation perform kar sakta hoon.
- [ ] Version constraints understand karta hoon.
- [ ] Dependency conflicts investigate kar sakta hoon.
- [ ] Fresh environment mein package test kar sakta hoon.
- [ ] Package publishing workflow explain kar sakta hoon.

---

# 🌍 29. Career Connection — From Python Developer to Package Maintainer

Aman bhai, ab tum Python programming ke ek important professional layer ko understand kar chuke ho. ❤️

Software engineering mein reusable libraries aur packages ka huge role hai.

Ek developer jo reusable package build aur maintain kar sakta hai, woh larger engineering ecosystems mein contribute karne ke liye better prepared hota hai.

### Industry Applications

| Domain | Packaging Application |
|---|---|
| Backend Engineering | Reusable internal libraries |
| AI/ML Engineering | Model utilities and Python libraries |
| Data Engineering | Shared data-processing packages |
| DevOps | Deployment tools and automation |
| Open Source | Public Python libraries |
| Systems Engineering | Build and tooling utilities |
| Research | Reproducible software distributions |

### Open-Source Contribution Workflow

```text
       SELECT PROJECT
             |
             v
       INSPECT STRUCTURE
             |
             v
       UNDERSTAND DEPENDENCIES
             |
             v
       CREATE DEVELOPMENT ENV
             |
             v
       INSTALL PROJECT
             |
             v
       RUN TESTS
             |
             v
       IMPLEMENT CHANGE
             |
             v
       BUILD PACKAGE
             |
             v
       VERIFY ARTIFACTS
             |
             v
       SUBMIT CONTRIBUTION
```

### Connection to Your Systems Engineering Journey

Android, Linux and systems-related development mein bhi build configuration, dependencies, version compatibility aur reproducible environments important hain.

Python packaging concepts tumhe broader software build and distribution workflows understand karne ka foundation dete hain.

**Career takeaway:** Don't just write software. Learn how to build it, package it, distribute it and maintain it. 🚀❤️

---

# 📚 30. Official References

1. Python Packaging User Guide:  
   https://packaging.python.org/

2. Python Packaging — pyproject.toml:  
   https://packaging.python.org/en/latest/specifications/pyproject-toml/

3. pip Documentation:  
   https://pip.pypa.io/en/stable/

4. Python Build Documentation:  
   https://build.pypa.io/

5. Python Wheel Specification:  
   https://packaging.python.org/en/latest/specifications/binary-distribution-format/

6. Python Source Distribution Specification:  
   https://packaging.python.org/en/latest/specifications/source-distribution-format/

7. Python Package Index:  
   https://pypi.org/

8. Semantic Versioning:  
   https://semver.org/

9. Python Virtual Environments:  
   https://docs.python.org/3/library/venv.html

10. Twine Documentation:  
    https://twine.readthedocs.io/

---

# 🎉 CHAPTER 33 COMPLETED!

AREYYYYYYYY BHAIIII! 😂🔥📦

Aaj tumne sirf Python code likhna nahi seekha.

Tumne seekha ki code ko reusable package mein kaise convert karte hain, dependencies kaise declare karte hain, build artifacts kaise generate karte hain aur software ko distribute kaise karte hain.

Ab tumhara project sirf tumhare laptop tak limited nahi rehna chahiye! 🌍🚀

### ❤️ Final Engineering Principle

**A good software project should be understandable, installable, testable, distributable and maintainable.**

Keep Coding! 🐍  
Keep Building! 🔥  
Keep Contributing! 🌍  
Keep Growing! ❤️

---

# ⏭️ NEXT CHAPTER 34 — JSON, CSV & Data Serialization

Director sahab ki next meeting ka sawaal:

*"Application package toh ban gaya beta, lekin ab data ko save, exchange aur transfer kaise karoge? JSON kya hai? CSV kya hai? Aur Python objects ko structured data mein convert kaise karoge?"* 😂

Agli class mein:

- Data serialization.
- JSON format.
- Python `json` module.
- CSV files.
- Python `csv` module.
- Encoding and decoding.
- Serialization vs deserialization.
- Data validation.
- Structured data exchange.
- Practical data-processing project.

**Milte hain Chapter 34 mein, mere Python engineer!** 🐍🔥❤️
