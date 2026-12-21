# 🌍 MONGODB — LEVEL 06: INNOVATE
# MODULE 04 — OPEN-SOURCE CONTRIBUTION 🚀

> **Mission:** Learn how to understand, investigate, modify, test, document and contribute meaningful improvements to real-world open-source database software.

![Level](https://img.shields.io/badge/LEVEL-06-INNOVATE-purple)
![Module](https://img.shields.io/badge/MODULE-04-OPEN--SOURCE-blue)
![Focus](https://img.shields.io/badge/FOCUS-ENGINEERING%20CONTRIBUTIONS-green)
![Difficulty](https://img.shields.io/badge/DIFFICULTY-ADVANCED-red)

---

# 🧭 00. WELCOME TO THE OPEN-SOURCE ENGINEERING WORLD

Imagine tumne MongoDB use karte hue ek problem discover ki.

Tumne documentation read ki.

Query investigate ki.

Issue reproduce ki.

Root cause samjha.

Ab tumhare paas do options hain:

**Option A:** Problem solve karke apne laptop par hi rakh do.

**Option B:** Original project mein contribute karo, taaki duniya bhar ke developers ko improvement mil sake.

Obviously, Option B. 😎

Lekin ek catch hai.

Real-world open-source contribution ka matlab sirf code likhna nahi hota.

Tumhe samajhna hota hai:

- Repository architecture.
- Contribution guidelines.
- Project conventions.
- Existing implementation.
- Issue tracking.
- Testing strategy.
- Code review.
- Git workflows.
- Release processes.
- Maintainer expectations.

Aur sabse important:

**Tumhe prove karna hota hai ki tumhara change correct hai.**

## 00.1 What Is Open Source?

Open-source software is software whose source code is made available under a licence that grants users specified rights to use, study, modify and redistribute it.

Examples of well-known open-source projects:

- MongoDB Community Server
- PostgreSQL
- Linux
- Redis
- Apache Kafka

Open source does not automatically mean public domain or unrestricted use.

The licence determines the permissions and obligations.

## 00.2 What Is a Contribution?

A contribution is an improvement or addition made to an existing project.

It can be:

| Contribution | Example |
|---|---|
| Bug fix | Correct incorrect behaviour |
| Feature | Add a useful capability |
| Documentation | Improve technical explanations |
| Test | Add missing regression coverage |
| Performance | Reduce unnecessary processing |
| Refactoring | Improve code structure without changing behaviour |
| Tooling | Improve developer workflows |
| Security | Fix a responsibly reported vulnerability |
| Research | Investigate and document a technical issue |

You do not need to be the original author of a project to contribute to it.

You need to understand the project sufficiently to make a reliable change.

---

# 🧠 01. THE OPEN-SOURCE MINDSET

Before learning commands, understand how an open-source project works.

Imagine a large engineering workshop.

```text
                  OPEN-SOURCE PROJECT
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
       USERS           DEVELOPERS       MAINTAINERS
          |               |               |
          v               v               v
      Report issues   Write changes   Review changes
          |               |               |
          +---------------+---------------+
                          |
                          v
                    PROJECT IMPROVES
```

Different people have different responsibilities.

### Users

They use the software and may report problems.

### Contributors

They investigate issues, improve code, write documentation and submit changes.

### Maintainers

They manage the project, review contributions, establish technical direction and decide what changes are accepted.

### Reviewers

They evaluate correctness, design, testing and maintainability.

One person can perform multiple roles.

## 01.1 Contributor vs Maintainer

| Contributor | Maintainer |
|---|---|
| Proposes improvements | Oversees project |
| Investigates issues | Reviews changes |
| Writes patches | Manages project direction |
| Responds to feedback | Makes integration decisions |
| May contribute occasionally | Usually has ongoing responsibilities |

Your initial goal is to become a reliable contributor.

Do not rush towards maintainer status.

Trust is built through consistent, technically sound contributions.

## 01.2 The Contribution Lifecycle

```text
DISCOVER PROJECT
       |
       v
UNDERSTAND REPOSITORY
       |
       v
FIND A REAL ISSUE
       |
       v
INVESTIGATE THE PROBLEM
       |
       v
REPRODUCE THE FAILURE
       |
       v
DISCUSS THE APPROACH
       |
       v
IMPLEMENT THE CHANGE
       |
       v
WRITE TESTS
       |
       v
RUN VALIDATION
       |
       v
CREATE PULL REQUEST
       |
       v
CODE REVIEW
       |
       v
REVISE IF REQUIRED
       |
       v
MERGE / CLOSE
       |
       v
LEARN AND MAINTAIN
```

This lifecycle is not always strictly linear.

Sometimes maintainers request clarification before implementation.

Sometimes a pull request reveals that the original diagnosis was incorrect.

Sometimes an issue is already fixed in another branch.

Engineering means adapting to evidence.

---

# 🔬 DOMAIN 01 — OPEN-SOURCE ECOSYSTEM, PROJECT DISCOVERY AND CONTRIBUTOR FOUNDATIONS

## 1.1 Understanding GitHub

GitHub is a platform for hosting Git repositories and collaborating on software development.

Git and GitHub are not the same thing.

### Git

A distributed version-control system.

It tracks changes to files and allows developers to work with project history.

### GitHub

A hosting and collaboration platform built around Git repositories.

It provides features such as:

- Issues.
- Pull requests.
- Discussions.
- Actions.
- Releases.
- Repository permissions.
- Code review.
- Project boards.

### Visualisation

```text
             YOUR COMPUTER
                  |
                  v
                 GIT
                  |
        +---------+---------+
        |                   |
        v                   v
    COMMITS              BRANCHES
        |                   |
        +---------+---------+
                  |
                  v
               GITHUB
                  |
        +---------+---------+
        |         |         |
        v         v         v
      Issues     PRs      Actions
```

Git manages version history.

GitHub hosts and coordinates collaboration.

## 1.2 What Is a Repository?

A repository is a project workspace containing files and Git history.

Example:

```text
mongodb/
│
├── src/
├── jstests/
├── buildscripts/
├── docs/
├── README.md
├── CONTRIBUTING.md
└── LICENSE
```

This is a simplified example of a repository layout.

Real repositories can be much larger and have different structures.

A repository contains more than source code.

It can also contain:

- Build scripts.
- Tests.
- Configuration.
- Documentation.
- Development tooling.
- CI definitions.
- Release metadata.

## 1.3 Repository Metadata

Before contributing, inspect:

- Repository name.
- Description.
- Licence.
- Default branch.
- Recent commits.
- Contributors.
- Open issues.
- Open pull requests.
- Release activity.
- Contribution guidelines.
- Security policy.

Questions to ask:

1. Is the project actively maintained?
2. Is the repository the official upstream?
3. Does it accept external contributions?
4. Does it have a documented contribution process?
5. Are maintainers responding to issues?
6. Is the issue already being addressed?

A popular repository is not automatically the best first contribution target.

Choose a project where you can understand the development process.

## 1.4 Understanding Project Health

Useful signals include:

| Signal | What it tells you |
|---|---|
| Recent commits | Development activity |
| Recent releases | Release activity |
| Issue responses | Maintainer engagement |
| CI configuration | Automated validation maturity |
| Contribution guide | Contributor expectations |
| Tests | Existing validation practices |
| Documentation | Project usability |
| Security policy | Vulnerability-reporting process |

Avoid treating GitHub stars as the only measure of project quality.

Stars measure popularity, not necessarily maintainability.

## 1.5 Finding a Suitable MongoDB Contribution

Potential areas:

1. MongoDB server.
2. MongoDB drivers.
3. MongoDB documentation.
4. Testing infrastructure.
5. Developer tools.
6. Database monitoring integrations.
7. Community educational projects.

Official MongoDB resources:

- [MongoDB official website](https://www.mongodb.com/?utm_source=chatgpt.com)
- [MongoDB GitHub organisation](https://github.com/mongodb?utm_source=chatgpt.com)
- [MongoDB Server repository](https://github.com/mongodb/mongo?utm_source=chatgpt.com)
- [MongoDB documentation](https://www.mongodb.com/docs/?utm_source=chatgpt.com)

A large production database repository is a serious engineering environment.

Do not assume you can immediately understand every subsystem.

Start by studying the contribution workflow and a manageable component.

## 1.6 Repository Reconnaissance

Repository reconnaissance means systematically investigating a codebase before making changes.

Imagine entering a huge university library.

You would not randomly open every book.

You would first find:

- The catalogue.
- Sections.
- Indexes.
- Reading areas.
- Subject classifications.

A software repository needs the same approach.

### Step 1 — Read the README

Understand:

- What the project does.
- How it is structured.
- How to install it.
- How to run it.
- How to contribute.

### Step 2 — Read contribution guidelines

Look for:

- Coding style.
- Branching rules.
- Test requirements.
- Commit message format.
- Pull request expectations.
- Sign-off requirements, if applicable.

### Step 3 — Read the licence

Understand the legal terms governing contributions.

Some projects require a Contributor Licence Agreement or Developer Certificate of Origin sign-off.

Do not assume every project has the same requirements.

### Step 4 — Explore directories

Identify:

- Main application code.
- Tests.
- Build scripts.
- Documentation.
- Configuration.
- CI workflows.

### Step 5 — Build the project

Follow official instructions.

Do not immediately modify files before confirming that you can build or test the untouched repository.

### Step 6 — Run existing tests

Record the baseline result.

If tests already fail, document that before making changes.

## 1.7 Git Fundamentals

Before contributing, understand these concepts.

### Working directory

The files currently present in your project folder.

### Staging area

The changes selected for the next commit.

### Commit

A recorded snapshot of changes.

### Branch

An independent line of development.

### Remote

A repository hosted elsewhere, such as GitHub.

### Merge

Combining changes from different branches.

### Rebase

Replaying commits on top of another commit or branch.

### Visualisation

```text
WORKING DIRECTORY
        |
        v
     git add
        |
        v
   STAGING AREA
        |
        v
    git commit
        |
        v
   LOCAL HISTORY
        |
        v
     git push
        |
        v
  REMOTE REPOSITORY
```

## 1.8 Essential Git Commands

Check Git:

```bash
git --version
```

Clone a repository:

```bash
git clone https://github.com/OWNER/PROJECT.git
```

Enter directory:

```bash
cd PROJECT
```

Inspect status:

```bash
git status
```

Inspect branches:

```bash
git branch
```

Inspect history:

```bash
git log --oneline --graph --decorate -20
```

Inspect remotes:

```bash
git remote -v
```

Inspect changes:

```bash
git diff
```

Stage a file:

```bash
git add src/example.cpp
```

Commit:

```bash
git commit -m "Fix incorrect query validation"
```

Push a branch:

```bash
git push -u origin feature/query-validation
```

Never use destructive commands casually.

Commands such as `git reset --hard`, `git clean -fd` and force-push can discard work.

Understand the consequences before using them.

## 1.9 Fork-Based Contribution Workflow

Many GitHub projects accept contributions through forks.

A fork is your own GitHub-hosted copy of another repository.

```text
             ORIGINAL REPOSITORY
                    |
                    |
                  FORK
                    |
                    v
              YOUR ACCOUNT
                    |
                    v
              LOCAL CLONE
                    |
                    v
             FEATURE BRANCH
                    |
                    v
             YOUR COMMIT
                    |
                    v
              PUSH TO FORK
                    |
                    v
             PULL REQUEST
                    |
                    v
             UPSTREAM PROJECT
```

A fork is not the same thing as a local branch.

A branch exists inside a repository.

A fork is a separate repository under another account or organisation.

## 1.10 Configure Upstream and Origin

After cloning your fork:

```bash
git remote -v
```

Add original repository:

```bash
git remote add upstream https://github.com/OWNER/PROJECT.git
```

Check:

```bash
git remote -v
```

Common convention:

```text
origin    = Your fork
upstream  = Original project
```

Update your local main branch:

```bash
git fetch upstream
git switch main
git merge upstream/main
```

Some projects prefer rebase workflows.

Follow the project's documented contribution instructions.

## 1.11 Branching Strategy

Do not work directly on the main branch for every contribution.

Create a focused branch:

```bash
git switch -c fix/query-validation
```

A branch should represent a logically related change.

Examples:

```text
fix/incorrect-query-validation
docs/indexing-explanation
test/replication-regression
perf/reduce-query-overhead
```

Good branch names are:

- Descriptive.
- Short.
- Focused.
- Easy to recognise.

## 1.12 Open-Source Communication

Communication is an engineering skill.

Bad issue comment:

> This is broken. Fix it.

Better:

> I reproduced the behaviour on the current development branch using the following query and dataset. The returned result differs from the documented behaviour. I have included the environment details and a minimal reproduction. I would like to investigate the relevant validation path before proposing a fix.

Why is the second better?

Because it gives maintainers useful information.

Professional communication should be:

- Specific.
- Respectful.
- Evidence-based.
- Concise.
- Technically relevant.

## 1.13 Domain 01 Practical Lab — Repository Explorer

### Mission

Build a Python repository-inspection tool.

Required functionality:

1. Accept a local repository path.
2. Validate that the path exists.
3. Detect whether it is a Git repository.
4. Read the current branch.
5. Read recent commit summaries.
6. Inspect remotes.
7. Count tracked files.
8. Identify major directories.
9. Produce a repository summary.
10. Export JSON.

Suggested implementation:

```python
from pathlib import Path
import subprocess
import json

class RepositoryExplorer:
    def __init__(self, repository_path):
        self.path = Path(repository_path)

        if not self.path.exists():
            raise FileNotFoundError(
                "Repository path does not exist"
            )

        if not self.path.is_dir():
            raise ValueError(
                "Repository path must be a directory"
            )

        if not (self.path / ".git").exists():
            raise ValueError(
                "Directory is not a Git repository"
            )

    def git(self, *arguments):
        result = subprocess.run(
            ["git", *arguments],
            cwd=self.path,
            capture_output=True,
            text=True,
            check=True
        )

        return result.stdout.strip()

    def current_branch(self):
        return self.git(
            "branch",
            "--show-current"
        )

    def recent_commits(self, count=10):
        output = self.git(
            "log",
            f"-{count}",
            "--oneline"
        )

        return output.splitlines()

    def remotes(self):
        output = self.git(
            "remote",
            "-v"
        )

        return output.splitlines()

    def tracked_files(self):
        output = self.git(
            "ls-files"
        )

        return output.splitlines()

    def summary(self):
        return {
            "path": str(self.path.resolve()),
            "branch": self.current_branch(),
            "recent_commits": self.recent_commits(),
            "remotes": self.remotes(),
            "tracked_file_count": len(
                self.tracked_files()
            )
        }

    def export(self, destination):
        report = self.summary()

        Path(destination).write_text(
            json.dumps(
                report,
                indent=4
            ),
            encoding="utf-8"
        )

if __name__ == "__main__":
    explorer = RepositoryExplorer(".")

    print(
        json.dumps(
            explorer.summary(),
            indent=4
        )
    )
```

This is a starting implementation. Extend it with safe error handling, timeouts, submodule handling, worktree detection and structured reporting.

### Domain 01 Challenges

1. Build a repository metadata analyser.
2. Detect missing contribution documentation.
3. Generate a branch summary.
4. Identify recent contributors.
5. Extract commit frequency.
6. Detect uncommitted changes.
7. Create a repository health report.
8. Build a command-line interface.
9. Add automated tests.
10. Document the tool.

---

# 🔎 DOMAIN 02 — ISSUE DISCOVERY, BUG INVESTIGATION AND TECHNICAL REPRODUCTION

## 2.1 What Is an Issue?

An issue is a tracked item describing a problem, question, task or proposed improvement.

Issues are commonly used to coordinate project work.

Examples:

- A query returns incorrect results.
- Documentation contains outdated information.
- A driver fails under a specific condition.
- A test becomes flaky.
- A performance problem occurs.
- A feature is requested.

An issue is not automatically a confirmed bug.

It is a report that requires investigation.

## 2.2 Anatomy of a Good Bug Report

A useful bug report contains:

| Component | Purpose |
|---|---|
| Title | Short problem description |
| Environment | Software and system versions |
| Preconditions | Required setup |
| Steps to reproduce | Exact actions |
| Expected behaviour | What should happen |
| Actual behaviour | What happens |
| Reproduction rate | How consistently it occurs |
| Evidence | Logs, output and screenshots |
| Minimal example | Smallest useful reproduction |

### Example

**Title:** Query validation produces unexpected result for a specific BSON type.

Environment:

```text
MongoDB version: Recorded version
Driver: Recorded version
Operating system: Recorded OS
Deployment: Local test instance
```

Expected:

```text
The operation should reject invalid input.
```

Actual:

```text
The operation accepts the input and produces
an unexpected result.
```

Reproduction:

```text
1. Start a clean test database.
2. Insert the minimal document.
3. Execute the specified query.
4. Record the returned result.
```

The details must come from an actual observation.

Do not invent environment results.

## 2.3 Issue Discovery

Useful issue sources include:

- Official issue trackers.
- GitHub Issues.
- Project Discussions.
- Release notes.
- Bug-fix commits.
- Test failures.
- Documentation reports.
- Community forums.

MongoDB's official project repositories and documentation should be your starting point.

Do not assume that every issue visible on GitHub is open for external contributions.

Check labels, assignments and project policies.

## 2.4 Understanding Issue Labels

Common labels:

| Label | Possible meaning |
|---|---|
| bug | Reported defect |
| enhancement | Proposed improvement |
| documentation | Documentation-related work |
| good first issue | Potentially suitable beginner task |
| help wanted | Maintainers welcome assistance |
| needs reproduction | More evidence required |
| needs investigation | Root cause unclear |
| in progress | Work is already underway |
| blocked | Depends on another task |

Labels are project-specific.

A label's exact meaning should be confirmed from the repository's conventions.

## 2.5 Selecting a Good First Issue

Do not select an issue only because its title looks easy.

Evaluate:

1. Can you reproduce it?
2. Can you understand the affected component?
3. Is the issue still relevant?
4. Is someone already working on it?
5. Does the project accept external contributions?
6. Is the required environment available?
7. Can you create a focused test?
8. Is the risk manageable?

### Contribution suitability score

Build a simple assessment:

| Factor | Score |
|---|---:|
| Reproducibility | 0–5 |
| Code familiarity | 0–5 |
| Scope clarity | 0–5 |
| Environment availability | 0–5 |
| Testability | 0–5 |

Higher scores indicate a potentially more manageable task.

This is a personal prioritisation tool, not a project-maintainer classification.

## 2.6 Issue Triage

Triage is the process of assessing and prioritising reported issues.

A useful workflow:

```text
NEW ISSUE
   |
   v
UNDERSTAND REPORT
   |
   v
CHECK DUPLICATES
   |
   v
VERIFY RELEVANCE
   |
   v
REPRODUCE
   |
   v
ASSESS SEVERITY
   |
   v
IDENTIFY COMPONENT
   |
   v
PROPOSE NEXT ACTION
```

Questions:

- Is the report reproducible?
- Does the behaviour violate documented expectations?
- Is it a duplicate?
- Does it affect a supported version?
- Is it caused by configuration?
- Does it require a security-sensitive disclosure path?

## 2.7 Reproduction vs Diagnosis

These are different activities.

**Reproduction** proves that a reported behaviour can occur under specified conditions.

**Diagnosis** investigates why it happens.

Example:

```text
Reproduction:
The query returns an unexpected result.

Diagnosis:
The result is caused by an incorrect
condition in a specific validation path.
```

Never confuse a suspected cause with a confirmed root cause.

## 2.8 Minimal Reproducible Example

A minimal reproducible example contains only the elements necessary to demonstrate a problem.

Imagine:

```text
Original project:
100 modules
200 configuration files
500 dependencies
10 million lines
```

But the issue occurs with:

```text
One collection
Three documents
One query
One expected result
```

A minimal reproduction makes investigation easier.

### Reduction process

```text
LARGE FAILURE
      |
      v
REMOVE UNRELATED DATA
      |
      v
REMOVE UNRELATED OPERATIONS
      |
      v
SIMPLIFY CONFIGURATION
      |
      v
REMOVE UNNECESSARY DEPENDENCIES
      |
      v
MINIMAL REPRODUCTION
```

### Example MongoDB reproduction

```javascript
use reproduction_lab

db.students.drop()

db.students.insertMany([
    {
        studentId: 1,
        department: "CSE",
        semester: 3
    },
    {
        studentId: 2,
        department: "ECE",
        semester: 3
    },
    {
        studentId: 3,
        department: "CSE",
        semester: 4
    }
])

db.students.find({
    department: "CSE",
    semester: 3
})
```

This example demonstrates a simple query.

It is not itself a bug report.

A real reproduction must include a specific unexpected behaviour.

## 2.9 Environment Fingerprinting

A reproduction may depend on:

- MongoDB version.
- Operating system.
- Architecture.
- Compiler.
- Driver version.
- Build configuration.
- Feature flags.
- Storage engine.
- Deployment topology.

Create an environment fingerprint.

Example:

```json
{
    "database": {
        "product": "MongoDB",
        "version": "record-actual-version"
    },
    "client": {
        "driver": "PyMongo",
        "version": "record-actual-version"
    },
    "runtime": {
        "language": "Python",
        "version": "record-actual-version"
    },
    "system": {
        "operating_system": "record-actual-os",
        "architecture": "record-actual-architecture"
    }
}
```

Placeholders must be replaced by actual observations.

## 2.10 Reproducibility

A reproducible issue should allow another engineer to follow the same steps and observe the same relevant behaviour.

Improve reproducibility by recording:

- Exact command.
- Exact input.
- Environment.
- Database setup.
- Expected output.
- Actual output.
- Execution sequence.
- Frequency of failure.

### Deterministic vs intermittent failures

Deterministic:

```text
Same input
Same environment
Same behaviour
```

Intermittent:

```text
Same input
Same environment
Behaviour occurs sometimes
```

Intermittent failures are harder to investigate.

Possible causes:

- Race conditions.
- Timing dependencies.
- Resource pressure.
- Background operations.
- External services.
- Nondeterministic scheduling.

## 2.11 Build a Reproduction Manager

Create a tool that stores reproduction cases.

```python
from dataclasses import dataclass, asdict
from pathlib import Path
import json
from datetime import datetime, timezone

@dataclass
class ReproductionCase:
    case_id: str
    title: str
    environment: dict
    steps: list
    expected: str
    actual: str
    status: str

class ReproductionManager:
    def __init__(self, storage_path):
        self.path = Path(storage_path)
        self.path.parent.mkdir(
            parents=True,
            exist_ok=True
        )

    def load(self):
        if not self.path.exists():
            return []

        return json.loads(
            self.path.read_text(
                encoding="utf-8"
            )
        )

    def save(self, cases):
        self.path.write_text(
            json.dumps(
                cases,
                indent=4
            ),
            encoding="utf-8"
        )

    def add(self, case):
        cases = self.load()

        if any(
            item["case_id"] == case.case_id
            for item in cases
        ):
            raise ValueError(
                "Case already exists"
            )

        cases.append(asdict(case))

        self.save(cases)

    def find(self, case_id):
        for case in self.load():
            if case["case_id"] == case_id:
                return case

        return None

    def list_cases(self):
        return self.load()

case = ReproductionCase(
    case_id="MONGO-001",
    title="Example reproduction record",
    environment={
        "mongodb_version": "record-actual-version"
    },
    steps=[
        "Prepare test database",
        "Insert test documents",
        "Execute query"
    ],
    expected="Expected behaviour",
    actual="Observed behaviour",
    status="under-investigation"
)

manager = ReproductionManager(
    "research/reproductions.json"
)

manager.add(case)
```

Extend this with timestamps, validation, evidence files, schema versioning and error handling.

## 2.12 Root-Cause Investigation

Once a problem is reproducible, investigate the cause.

A useful approach:

```text
OBSERVED FAILURE
      |
      v
FORM POSSIBLE CAUSES
      |
      v
COLLECT EVIDENCE
      |
      v
ELIMINATE UNSUPPORTED CAUSES
      |
      v
IDENTIFY LIKELY COMPONENT
      |
      v
TRACE EXECUTION
      |
      v
VALIDATE ROOT CAUSE
```

### Five Whys

Example:

Problem:

The query is slow.

Why 1?

Because it examines many documents.

Why 2?

Because the query plan uses a collection scan.

Why 3?

Because the available indexes do not support the query shape.

Why 4?

Because the workload changed.

Why 5?

Because a new filtering condition was introduced without reviewing index requirements.

The chain is a hypothesis-building tool.

Validate each step with evidence.

## 2.13 Domain 02 Practical Lab — Issue Investigation Toolkit

Build a tool with:

1. Issue metadata storage.
2. Reproduction steps.
3. Environment fingerprinting.
4. Evidence collection.
5. Reproduction status.
6. Root-cause hypotheses.
7. Investigation notes.
8. JSON export.
9. Markdown report generation.
10. Duplicate-case detection.

### Challenges

- Create a minimal reproduction generator.
- Build a log collector.
- Compare two environments.
- Record intermittent failures.
- Generate issue templates.
- Create a root-cause investigation report.
- Add automated validation tests.

---

# 🧱 DOMAIN 03 — REPOSITORY ARCHITECTURE, IMPLEMENTATION AND TEST ENGINEERING

## 3.1 Why Large Codebases Are Difficult

Imagine a database server with millions of lines of code.

A query enters the server.

It may pass through:

- Network handling.
- Command processing.
- Authentication.
- Parsing.
- Query planning.
- Execution.
- Storage engine.
- Response handling.

If you want to fix one small bug, you must understand the relevant path.

This is why repository architecture matters.

## 3.2 Source Code Navigation

Useful tools:

- `grep`.
- `ripgrep`.
- `find`.
- `git grep`.
- IDE symbol navigation.
- Language-server support.
- Debuggers.
- Build-system tooling.

Search for symbols:

```bash
git grep "function_name"
```

Search using ripgrep:

```bash
rg "function_name" src/
```

Find files:

```bash
find . -type f
```

Search definitions, usages and tests.

Do not assume that finding a function definition is enough.

You also need to understand:

- Who calls it?
- What calls it?
- What assumptions does it make?
- Which tests cover it?
- What behaviour depends on it?

## 3.3 Trace the Execution Path

Suppose a request is handled by:

```text
Network Request
      |
      v
Command Handler
      |
      v
Input Validation
      |
      v
Query Planning
      |
      v
Execution
      |
      v
Storage Access
      |
      v
Response
```

If the bug involves incorrect input validation, investigating storage-engine internals first may be unnecessary.

Find the smallest relevant execution path.

### Call graph

A call graph represents relationships between functions.

```text
handleRequest()
      |
      v
validateRequest()
      |
      v
buildQuery()
      |
      v
executeQuery()
      |
      v
returnResult()
```

This helps you understand dependencies.

## 3.4 Read Existing Tests First

Before modifying a function, inspect its tests.

Tests often reveal:

- Expected behaviour.
- Edge cases.
- Error conditions.
- Data assumptions.
- API contracts.
- Compatibility requirements.

A useful principle:

**Tests are executable descriptions of expected behaviour.**

However, tests can be incomplete or incorrect.

Treat them as important evidence, not unquestionable truth.

## 3.5 Test Pyramid

```text
               E2E TESTS
              /         \
             /           \
        INTEGRATION TESTS
          /             \
         /               \
             UNIT TESTS
```

### Unit tests

Test small units of logic.

Example:

A function that validates a query option.

### Integration tests

Test interactions between components.

Example:

A database command interacting with the storage engine.

### End-to-end tests

Test complete user-visible workflows.

Example:

A client sends a query and receives the expected result.

Each type has a different cost and purpose.

## 3.6 Write a Regression Test Before the Fix

Suppose a bug occurs because invalid input is accepted.

A good workflow:

1. Reproduce the issue.
2. Write a test that captures the incorrect behaviour.
3. Confirm that the test fails before the fix.
4. Implement the correction.
5. Confirm that the test passes.
6. Run related tests.

### Visualisation

```text
             BUG EXISTS
                 |
                 v
            TEST CREATED
                 |
                 v
           TEST FAILS
                 |
                 v
            FIX APPLIED
                 |
                 v
           TEST PASSES
                 |
                 v
       REGRESSION PROTECTED
```

This is a simplified test-first workflow.

It is not always possible to write the regression test before understanding the implementation.

But the final contribution should include meaningful regression coverage whenever appropriate.

## 3.7 Example: Python Unit Test

Implementation:

```python
def validate_student_id(student_id):
    if not isinstance(student_id, int):
        raise TypeError(
            "Student ID must be an integer"
        )

    if student_id <= 0:
        raise ValueError(
            "Student ID must be positive"
        )

    return True
```

Test:

```python
import pytest

from student_validation import validate_student_id

def test_valid_student_id():
    assert validate_student_id(1001) is True

def test_string_student_id():
    with pytest.raises(TypeError):
        validate_student_id("1001")

def test_zero_student_id():
    with pytest.raises(ValueError):
        validate_student_id(0)

def test_negative_student_id():
    with pytest.raises(ValueError):
        validate_student_id(-1)
```

Run:

```bash
pytest -v
```

The example demonstrates a small testable component.

Real MongoDB repository contributions require following the repository's actual test infrastructure.

## 3.8 Unit, Integration and Regression Tests

### Unit

Tests a small component independently.

### Integration

Tests interactions between components.

### Regression

Tests that previously corrected behaviour remains correct.

### Negative testing

Tests invalid input and failure conditions.

### Boundary testing

Tests values near valid limits.

### Property-based testing

Tests general properties across generated inputs.

Example property:

For every positive valid student ID, validation should succeed.

For every non-integer ID, validation should fail.

Property-based testing is especially useful when input combinations are numerous.

## 3.9 Test Isolation

A test should not depend unnecessarily on another test.

Bad:

```text
Test A creates database
Test B depends on Test A
Test C depends on Test B
```

If Test A fails, everything else may fail.

Better:

```text
Test A creates its own environment
Test B creates its own environment
Test C creates its own environment
```

Use:

- Fixtures.
- Temporary directories.
- Isolated databases.
- Controlled test data.
- Cleanup routines.

## 3.10 Flaky Tests

A flaky test sometimes passes and sometimes fails without a relevant code change.

Potential causes:

- Timing assumptions.
- Shared mutable state.
- Race conditions.
- Uncontrolled external services.
- Test-order dependence.
- Resource exhaustion.

Do not solve a flaky test by adding arbitrary sleep statements everywhere.

Investigate the underlying condition.

## 3.11 Build and Test Systems

Large projects may use complex build systems.

You should understand:

- Build targets.
- Dependencies.
- Compiler configuration.
- Build profiles.
- Test selection.
- Test filters.
- Parallel execution.
- Generated files.

MongoDB Server uses a substantial build and testing infrastructure.

Its current contribution documentation should be consulted before attempting a server contribution.

Do not assume that a generic CMake or Make command will correctly build the entire repository.

## 3.12 Debugging

Debugging means investigating execution to understand incorrect behaviour.

Useful techniques:

### Logging

Record relevant execution information.

### Breakpoints

Pause execution at a selected location.

### Step into

Enter a called function.

### Step over

Execute a function call without entering it.

### Step out

Finish the current function and return to its caller.

### Stack trace

Shows the sequence of active function calls.

### Watch expression

Observe variable values during execution.

## 3.13 Git Diff as an Engineering Tool

Before committing:

```bash
git diff
```

Inspect staged changes:

```bash
git diff --cached
```

Ask:

- Did I modify unrelated files?
- Did I introduce debug output?
- Did I accidentally change generated files?
- Are tests included?
- Is documentation updated?
- Are configuration changes intentional?

A clean patch is easier to review.

## 3.14 Avoid Unnecessary Changes

Suppose your task is to fix one query-validation defect.

Your pull request also:

- Renames unrelated variables.
- Reorganises directories.
- Changes formatting across 50 files.
- Updates unrelated dependencies.

Review becomes harder.

Keep contributions focused.

A small, correct patch is often easier to understand than a large patch with unrelated cleanup.

## 3.15 Test Selection

Not every contribution requires running every possible test immediately.

Use a progressive strategy:

```text
1. New targeted test
2. Related component tests
3. Relevant integration tests
4. Broader test suite
5. Build validation
6. CI
```

Follow the project's required validation policy.

Never claim that the complete test suite passed if only one targeted test was executed.

## 3.16 Domain 03 Practical Lab — Regression Test Builder

Build a testing toolkit with:

- Test case registry.
- Test execution.
- Test result parsing.
- Failure classification.
- Test report generation.
- Regression tracking.
- Environment recording.

Example result model:

```python
from dataclasses import dataclass
from datetime import datetime, timezone

@dataclass
class TestResult:
    test_name: str
    status: str
    duration_ms: float
    error_message: str | None = None

class TestReport:
    def __init__(self):
        self.results = []

    def add(self, result):
        self.results.append(result)

    def summary(self):
        total = len(self.results)

        passed = sum(
            item.status == "passed"
            for item in self.results
        )

        failed = sum(
            item.status == "failed"
            for item in self.results
        )

        skipped = sum(
            item.status == "skipped"
            for item in self.results
        )

        return {
            "total": total,
            "passed": passed,
            "failed": failed,
            "skipped": skipped,
            "generated_at": datetime.now(
                timezone.utc
            ).isoformat()
        }
```

Extend this into a real test-reporting system.

### Challenges

1. Build a test-result parser.
2. Detect failed tests.
3. Group failures by component.
4. Compare test runs.
5. Identify newly introduced failures.
6. Generate Markdown reports.
7. Create regression-test templates.
8. Add automated tests for the reporting system.

---

# 🔀 DOMAIN 04 — GIT COLLABORATION, PULL REQUESTS AND CODE REVIEW

## 4.1 What Is a Pull Request?

A pull request is a proposal to integrate changes from one branch into another.

It allows maintainers and contributors to inspect and discuss the proposed change.

A pull request is not automatically accepted.

It must satisfy project requirements.

### Pull request lifecycle

```text
FEATURE BRANCH
      |
      v
COMMITS CREATED
      |
      v
PUSH TO REMOTE
      |
      v
PULL REQUEST OPENED
      |
      v
AUTOMATED CHECKS
      |
      v
MAINTAINER REVIEW
      |
      +---------------------+
      |                     |
      v                     v
   APPROVED              CHANGES
      |                     |
      |                     v
      |                NEW COMMITS
      |                     |
      +----------<----------+
      |
      v
   MERGED
```

Some projects use different review and merge processes.

Follow the repository's policy.

## 4.2 Prepare a Clean Feature Branch

Update your local main branch:

```bash
git fetch upstream
git switch main
git merge upstream/main
```

Create a feature branch:

```bash
git switch -c fix/student-query-validation
```

Make focused changes.

Inspect:

```bash
git status
git diff
```

Run tests.

Stage:

```bash
git add src/validation.py tests/test_validation.py
```

Commit:

```bash
git commit -m "Fix student query validation"
```

Push:

```bash
git push -u origin fix/student-query-validation
```

## 4.3 Writing Good Commit Messages

Bad:

```text
update
```

```text
fix stuff
```

```text
changes
```

Better:

```text
Fix invalid student ID validation
```

A good commit message should describe the purpose of the change.

Some projects use structured formats:

```text
type(scope): summary
```

Example:

```text
fix(query): validate unsupported filter values
```

But do not impose this format on a project that uses another convention.

## 4.4 Atomic Commits

An atomic commit represents a logically coherent change.

Example:

```text
Commit 1:
Add regression test

Commit 2:
Fix validation behaviour

Commit 3:
Update documentation
```

This can make history easier to understand.

However, avoid creating meaningless commits simply to increase commit count.

## 4.5 Pull Request Description

A useful pull request description contains:

1. Summary.
2. Problem.
3. Root cause.
4. Solution.
5. Tests.
6. Risks.
7. Related issue.
8. Additional notes.

### Example template

```markdown
## Summary

Corrects the handling of invalid query input.

## Problem

The previous validation path accepted an
unsupported input condition.

## Root Cause

The relevant validation check did not
cover the reported case.

## Solution

Introduced explicit validation and
added regression coverage.

## Testing

- Targeted unit tests
- Related integration tests

## Risks

No intentional public API change.

## Related Issue

Closes #123
```

Replace every example with actual evidence.

Never claim a test passed unless you executed it.

## 4.6 Code Review

Code review is the process of examining proposed changes.

Reviewers may inspect:

- Correctness.
- Readability.
- Maintainability.
- Performance.
- Security.
- Compatibility.
- Testing.
- Documentation.

### Common review comments

```text
Can this condition be simplified?

Could you add a test for this boundary case?

This change appears to affect another component.

Please document the expected behaviour.

The current implementation may introduce
an additional database round trip.
```

Review comments are not personal attacks.

They are part of engineering collaboration.

## 4.7 How to Respond to Review Feedback

Bad response:

> It works on my machine.

Better response:

> Thanks for identifying this. I reviewed the affected path and added a regression test for the boundary condition. The updated implementation now passes the targeted tests.

If you disagree, explain why using technical evidence.

Maintain respectful communication.

## 4.8 Handling Merge Conflicts

A merge conflict occurs when Git cannot automatically combine changes.

Example:

```text
<<<<<<< HEAD
Current branch version
=======
Incoming branch version
>>>>>>> upstream/main
```

You must decide the correct combined result.

Workflow:

```bash
git fetch upstream
git merge upstream/main
```

Resolve the conflicting files.

Then:

```bash
git status
```

Stage resolved files:

```bash
git add path/to/file
```

Complete the merge:

```bash
git commit
```

If the project uses rebase:

```bash
git rebase upstream/main
```

Resolve conflicts and continue:

```bash
git add path/to/file
git rebase --continue
```

Abort if necessary:

```bash
git rebase --abort
```

Understand whether the project permits rewriting the history of an existing PR branch before force-pushing.

## 4.9 CI — Continuous Integration

CI automatically runs checks against proposed changes.

Common checks:

- Build.
- Unit tests.
- Integration tests.
- Lint.
- Formatting.
- Static analysis.
- Security checks.
- Compatibility tests.

### Simplified CI pipeline

```text
PULL REQUEST
     |
     v
CHECKOUT CODE
     |
     v
INSTALL DEPENDENCIES
     |
     v
BUILD
     |
     v
RUN TESTS
     |
     v
RUN STATIC ANALYSIS
     |
     v
GENERATE REPORT
     |
     v
PASS / FAIL
```

A green CI check is useful evidence.

But it does not prove that every possible bug is absent.

It proves that the configured checks passed under the tested conditions.

## 4.10 Understanding Failed CI

When CI fails:

1. Identify the failed job.
2. Open its logs.
3. Find the first relevant error.
4. Determine whether it is related to your change.
5. Reproduce locally where possible.
6. Fix the problem.
7. Push updated changes.
8. Verify the new CI result.

Do not immediately assume a CI failure is unrelated.

Investigate it.

## 4.11 Pull Request Scope

A good PR should have:

- One clear purpose.
- Minimal unrelated changes.
- Relevant tests.
- Understandable commits.
- Reproducible validation.
- Clear description.

Large changes may be appropriate for large features, but they need correspondingly stronger design and review.

## 4.12 Contributor Etiquette

Important rules:

- Read the project's guidelines.
- Search for duplicate issues.
- Do not demand immediate review.
- Do not repeatedly ping maintainers.
- Do not claim ownership without coordination.
- Do not submit generated code without understanding it.
- Do not copy proprietary code.
- Do not disclose security vulnerabilities publicly before following the security policy.
- Respect project decisions.
- Accept that a PR may be declined.

A rejected PR is not necessarily wasted work.

You can still learn from the review.

## 4.13 Domain 04 Practical Lab — Pull Request Quality Checker

Build a tool that analyses a local Git branch.

Required checks:

1. Current branch name.
2. Uncommitted changes.
3. Changed files.
4. Added and deleted line counts.
5. Commit messages.
6. Large accidental file additions.
7. Presence of tests.
8. Presence of documentation changes where relevant.
9. Merge-base information.
10. Markdown report generation.

Example:

```python
import subprocess
from pathlib import Path

class PullRequestChecker:
    def __init__(self, repository="."):
        self.repository = Path(repository)

    def git(self, *args):
        result = subprocess.run(
            ["git", *args],
            cwd=self.repository,
            capture_output=True,
            text=True,
            check=True
        )

        return result.stdout.strip()

    def branch(self):
        return self.git(
            "branch",
            "--show-current"
        )

    def status(self):
        return self.git(
            "status",
            "--short"
        )

    def changed_files(self, base="main"):
        output = self.git(
            "diff",
            "--name-only",
            f"{base}...HEAD"
        )

        return [
            item
            for item in output.splitlines()
            if item
        ]

    def commits(self, base="main"):
        output = self.git(
            "log",
            "--format=%h %s",
            f"{base}..HEAD"
        )

        return output.splitlines()

    def report(self):
        return {
            "branch": self.branch(),
            "working_tree": self.status(),
            "changed_files": self.changed_files(),
            "commits": self.commits()
        }
```

Extend it with validation, configuration and repository-specific rules.

### Challenges

- Detect oversized files.
- Flag suspicious generated artifacts.
- Validate branch naming.
- Check commit-message conventions.
- Identify changes without tests.
- Generate a PR checklist.
- Compare branch changes against upstream.
- Build a CI status summariser.

---

# 🌱 DOMAIN 05 — REAL-WORLD CONTRIBUTION, MAINTAINER COLLABORATION AND ENGINEERING CAPSTONE

## 5.1 Your First Real Contribution

The ideal first contribution is not necessarily the smallest number of changed lines.

It is a contribution with:

- Clear scope.
- Understandable behaviour.
- Reproducible evidence.
- Manageable implementation.
- Appropriate tests.
- Clear acceptance criteria.

Possible starting points:

1. Correct an inaccurate documentation example.
2. Add a missing edge-case test.
3. Improve an error message.
4. Fix a reproducible defect.
5. Improve a small developer tool.
6. Clarify an ambiguous API explanation.

A small, meaningful contribution is better than a large, poorly understood patch.

## 5.2 Documentation Contributions Matter

Imagine a database feature works correctly.

But its documentation contains an incorrect example.

Developers copy that example and encounter errors.

Correcting the documentation can prevent problems for many users.

Documentation work may involve:

- Correctness.
- Clarity.
- Examples.
- Version accuracy.
- Terminology.
- Navigation.
- Cross-references.

Good documentation should explain:

- What the feature does.
- Why it exists.
- How to use it.
- What its limitations are.
- Which version supports it.
- What common mistakes to avoid.

## 5.3 Technical Documentation Example

Bad:

> Indexes make queries fast.

Better:

> MongoDB indexes can reduce the number of documents examined for suitable query patterns. Their usefulness depends on query shape, selectivity, sort requirements and data distribution. Indexes also consume storage and introduce maintenance overhead during writes.

This is more accurate and useful.

## 5.4 Working With Maintainers

Maintainers may ask you to:

- Explain the reproduction.
- Narrow the issue.
- Change the implementation.
- Add another test.
- Update documentation.
- Rebase your branch.
- Split a large PR.
- Wait for another dependency.

Your job is to understand the request and respond constructively.

### A healthy interaction

```text
CONTRIBUTOR
    |
    | Proposes evidence-backed change
    v
MAINTAINER
    |
    | Reviews implementation
    v
CONTRIBUTOR
    |
    | Addresses feedback
    v
MAINTAINER
    |
    | Re-evaluates
    v
PROJECT DECISION
```

## 5.5 What If the PR Is Rejected?

Possible reasons:

- The issue is not considered a bug.
- The proposed approach is not suitable.
- The change duplicates existing functionality.
- The project has different design priorities.
- The maintenance cost is too high.
- Another solution is already planned.
- The project does not accept that type of change.

A rejection is useful if it teaches you something about the project.

Ask for clarification respectfully when appropriate.

Do not repeatedly reopen the same rejected proposal without new evidence.

## 5.6 Contribution Quality Matrix

Evaluate a contribution across:

| Dimension | Question |
|---|---|
| Correctness | Does it solve the actual problem? |
| Scope | Is it appropriately focused? |
| Tests | Is the behaviour protected? |
| Compatibility | Does it preserve expected interfaces? |
| Performance | Does it introduce unnecessary overhead? |
| Security | Does it create new risks? |
| Documentation | Can users understand the change? |
| Maintainability | Can future developers maintain it? |
| Evidence | Can the result be reproduced? |

A contribution should be evaluated across the complete matrix, not only by whether the code compiles.

## 5.7 Security and Responsible Disclosure

Security issues require special handling.

Do not publicly publish sensitive vulnerability details before following the project's security-reporting process.

Read:

- `SECURITY.md`.
- Official security advisories.
- Private vulnerability-reporting instructions.
- Project disclosure policy.

Do not attempt unauthorised access to production systems.

Do not expose credentials, personal data or private configuration in issues and pull requests.

Use isolated test environments.

## 5.8 Licensing and Contribution Agreements

Before contributing, understand:

- Project licence.
- Contributor licence agreement.
- Developer Certificate of Origin.
- Copyright requirements.
- Third-party dependency licences.

Some projects require contributors to sign or certify specific legal statements.

Do not copy code from another repository without checking its licence and compatibility.

A public GitHub repository is not automatically permission to copy code without conditions.

## 5.9 Building a Contribution Portfolio

A contribution portfolio should show what you actually did.

Record:

```text
PROJECT:
MongoDB-related project

CONTRIBUTION:
Description of change

PROBLEM:
What was wrong?

INVESTIGATION:
How was it diagnosed?

IMPLEMENTATION:
What changed?

TESTING:
What tests were executed?

RESULT:
What evidence demonstrates correctness?

REVIEW:
What feedback was received?

OUTCOME:
Merged / closed / pending
```

This is useful for:

- Internship applications.
- GSoC preparation.
- Technical interviews.
- Developer portfolios.
- Open-source community participation.

Do not claim that an unmerged PR was accepted.

Represent your work honestly.

## 5.10 GSoC Connection

Open-source contribution is highly relevant to preparation for programmes such as Google Summer of Code.

Useful skills include:

- Reading unfamiliar repositories.
- Understanding project architecture.
- Communicating with maintainers.
- Creating issue reproductions.
- Implementing focused changes.
- Writing tests.
- Responding to reviews.
- Maintaining development progress.

A contribution history can demonstrate your ability to work with a real engineering team.

But contributions should be genuine.

Do not make low-quality PRs only to increase contribution counts.

## 5.11 Independent Research Contribution

Sometimes the best contribution begins with research.

Example:

You notice a query has unexpected performance characteristics.

You:

1. Create a reproducible benchmark.
2. Compare query plans.
3. Investigate relevant source code.
4. Identify a possible implementation issue.
5. Discuss the evidence.
6. Submit a focused fix if appropriate.

Not every performance observation is a software bug.

Some behaviour may be expected and documented.

Research first; propose changes second.

---

# 🏗️ 06. CAPSTONE — MONGODB OPEN-SOURCE CONTRIBUTION LAB

## Project Mission

Build a complete contribution workflow around a real MongoDB-related open-source repository.

The capstone should demonstrate that you can go from repository discovery to a technically defensible contribution proposal.

## 06.1 Capstone Architecture

```text
                 CONTRIBUTION LAB
                        |
        +---------------+---------------+
        |               |               |
        v               v               v
   REPOSITORY        ISSUE             GIT
    EXPLORER       INVESTIGATOR       MANAGER
        |               |               |
        v               v               v
   Metadata        Reproduction       Branches
   Structure       Environment        Commits
   History         Evidence           Diff
        |               |               |
        +---------------+---------------+
                        |
                        v
                  TEST ENGINE
                        |
                        v
                 VALIDATION ENGINE
                        |
                        v
                  PR PREPARATION
                        |
                        v
                  REVIEW TRACKER
                        |
                        v
                 CONTRIBUTION REPORT
```

## 06.2 Proposed Project Structure

```text
mongodb-contribution-lab/
│
├── README.md
│
├── config/
│   ├── project.yaml
│   ├── validation.yaml
│   └── contribution.yaml
│
├── src/
│   ├── repository/
│   │   ├── explorer.py
│   │   ├── metadata.py
│   │   ├── history.py
│   │   ├── branches.py
│   │   └── remotes.py
│   │
│   ├── issues/
│   │   ├── registry.py
│   │   ├── triage.py
│   │   ├── reproduction.py
│   │   ├── environment.py
│   │   └── evidence.py
│   │
│   ├── testing/
│   │   ├── runner.py
│   │   ├── parser.py
│   │   ├── regression.py
│   │   ├── fixtures.py
│   │   └── reports.py
│   │
│   ├── git/
│   │   ├── manager.py
│   │   ├── branch.py
│   │   ├── diff.py
│   │   ├── commits.py
│   │   └── conflicts.py
│   │
│   ├── review/
│   │   ├── checklist.py
│   │   ├── feedback.py
│   │   ├── validation.py
│   │   └── status.py
│   │
│   └── reporting/
│       ├── contribution.py
│       ├── markdown.py
│       ├── json_report.py
│       └── summary.py
│
├── tests/
│   ├── test_repository.py
│   ├── test_issues.py
│   ├── test_reproduction.py
│   ├── test_git.py
│   ├── test_testing.py
│   └── test_reporting.py
│
├── research/
│   ├── repository-notes/
│   ├── issue-investigations/
│   ├── reproductions/
│   ├── architecture-notes/
│   └── contribution-records/
│
└── reports/
    ├── repository/
    ├── investigation/
    ├── validation/
    └── contributions/
```

This is a suggested capstone structure.

It is not a claim that these files already exist.

## 06.3 Capstone Requirements

### Repository Explorer

Must identify:

- Repository root.
- Branch.
- Remotes.
- Commit history.
- Tracked files.
- Major directories.
- Working-tree status.

### Issue Investigator

Must record:

- Issue description.
- Reproduction steps.
- Environment.
- Evidence.
- Expected behaviour.
- Actual behaviour.
- Root-cause hypotheses.

### Test Engine

Must:

- Execute selected tests.
- Capture output.
- Record failures.
- Compare test runs.
- Generate reports.

### Git Manager

Must:

- Inspect branch.
- Inspect commits.
- Analyse diffs.
- Detect uncommitted changes.
- Generate contribution summaries.

### Review Tracker

Must record:

- Review comments.
- Requested changes.
- Current status.
- Validation results.
- Final outcome.

### Reporting Engine

Must generate:

- Repository report.
- Investigation report.
- Test report.
- Contribution report.

## 06.4 Real Contribution Execution Plan

### Stage 1 — Project Selection

Choose a MongoDB-related open-source project.

Record why it is suitable.

### Stage 2 — Repository Study

Understand its architecture and contributor guidelines.

### Stage 3 — Issue Selection

Find a relevant issue or independently discover a valid improvement.

### Stage 4 — Reproduction

Reproduce the behaviour using a controlled environment.

### Stage 5 — Investigation

Identify the affected component and possible root cause.

### Stage 6 — Contribution Planning

Discuss the approach when project conventions require it.

### Stage 7 — Implementation

Make a focused change.

### Stage 8 — Regression Coverage

Add tests appropriate to the project.

### Stage 9 — Validation

Run required checks.

### Stage 10 — Pull Request

Prepare a clear description and submit the contribution.

### Stage 11 — Review

Respond to maintainers and improve the patch.

### Stage 12 — Final Record

Document the outcome honestly.

---

# 📚 07. RESEARCH PROGRAMME — 20 PRACTICAL EXPERIMENTS

These experiments build your open-source engineering skills progressively.

| No. | Experiment | Objective |
|---:|---|---|
| 01 | Repository metadata | Understand repository structure |
| 02 | Git history | Analyse project evolution |
| 03 | Branch analysis | Understand branching conventions |
| 04 | Contribution guide | Identify project rules |
| 05 | Issue classification | Categorise issue types |
| 06 | Issue prioritisation | Evaluate contribution suitability |
| 07 | Minimal reproduction | Reduce an issue to essentials |
| 08 | Environment fingerprint | Capture reproducibility data |
| 09 | Source navigation | Trace relevant functions |
| 10 | Call graph | Understand execution relationships |
| 11 | Existing test analysis | Identify expected behaviour |
| 12 | Regression test | Protect corrected behaviour |
| 13 | Test isolation | Remove cross-test dependencies |
| 14 | Debugging | Investigate failure causes |
| 15 | Git diff analysis | Inspect patch quality |
| 16 | Conflict resolution | Practise collaborative workflows |
| 17 | CI investigation | Understand automated failures |
| 18 | PR preparation | Produce a reviewable contribution |
| 19 | Review simulation | Respond to technical feedback |
| 20 | Real contribution | Complete an open-source contribution cycle |

---

# 🧠 08. OPEN-SOURCE ENGINEERING KNOWLEDGE MAP

```text
OPEN-SOURCE CONTRIBUTION
│
├── A. ECOSYSTEM
│   ├── Git
│   ├── GitHub
│   ├── Repositories
│   ├── Licences
│   ├── Maintainers
│   └── Contribution policies
│
├── B. DISCOVERY
│   ├── Project selection
│   ├── Issue tracking
│   ├── Issue triage
│   ├── Project health
│   └── Contribution suitability
│
├── C. INVESTIGATION
│   ├── Reproduction
│   ├── Environment fingerprint
│   ├── Minimal examples
│   ├── Root-cause analysis
│   └── Evidence collection
│
├── D. IMPLEMENTATION
│   ├── Source navigation
│   ├── Architecture
│   ├── Debugging
│   ├── Unit testing
│   ├── Integration testing
│   └── Regression testing
│
├── E. COLLABORATION
│   ├── Branching
│   ├── Commits
│   ├── Pull requests
│   ├── Code review
│   ├── Merge conflicts
│   └── CI
│
└── F. PROFESSIONAL ENGINEERING
    ├── Documentation
    ├── Security
    ├── Licensing
    ├── Maintainer communication
    ├── Research
    └── Contribution portfolio
```

---

# 🎓 09. AKTU + GATE + COMPUTER SCIENCE CONNECTION

Open-source contribution is practical engineering, but its foundation comes from several CSE subjects.

## 09.1 Software Engineering

Relevant concepts:

- Software development lifecycle.
- Requirements analysis.
- Design.
- Testing.
- Maintenance.
- Version control.
- Code review.
- Quality assurance.

Connection:

A contribution is a small software-development lifecycle inside a larger project.

## 09.2 Data Structures and Algorithms

Relevant concepts:

- Searching.
- Trees.
- Graphs.
- Hashing.
- Complexity.
- Memory management.

Connection:

Understanding these concepts helps you reason about existing database implementation.

## 09.3 Operating Systems

Relevant concepts:

- Processes.
- Threads.
- Scheduling.
- Synchronisation.
- Memory.
- Deadlocks.

Connection:

Database defects can involve operating-system and concurrency behaviour.

## 09.4 Database Management Systems

Relevant concepts:

- Query processing.
- Indexing.
- Transactions.
- Storage engines.
- Replication.
- Concurrency control.

Connection:

These concepts help you understand database-related source code.

## 09.5 Computer Networks

Relevant concepts:

- TCP/IP.
- Client-server communication.
- Protocols.
- Network failures.
- Distributed systems.

Connection:

Drivers and database servers communicate through network protocols.

## 09.6 Software Testing

Relevant concepts:

- Black-box testing.
- White-box testing.
- Unit testing.
- Integration testing.
- Regression testing.
- Boundary-value analysis.
- Equivalence partitioning.

Connection:

A meaningful code contribution requires evidence that expected behaviour is preserved.

### Examination and interview questions

1. Define open-source software.
2. Differentiate Git and GitHub.
3. Explain version control.
4. What is a repository?
5. Explain a Git branch.
6. What is a commit?
7. Explain a pull request.
8. What is a merge conflict?
9. Define continuous integration.
10. Explain unit testing.
11. Differentiate unit and integration testing.
12. What is regression testing?
13. Explain black-box and white-box testing.
14. What is root-cause analysis?
15. Why is a minimal reproducible example important?
16. Explain code review.
17. What is a software licence?
18. Why are contribution guidelines important?
19. What is a flaky test?
20. Explain the open-source contribution lifecycle.

---

# 🧪 10. MASTER ASSESSMENT

## Section A — Fundamentals

1. What is open-source software?
2. What is the difference between Git and GitHub?
3. What is a repository?
4. Explain the roles of contributors and maintainers.
5. What is a fork?
6. What is a remote?
7. What is the staging area?
8. What is a commit?
9. What is a branch?
10. Why are contribution guidelines important?

## Section B — Issue Investigation

11. What is an issue?
12. Explain issue triage.
13. What makes a good bug report?
14. What is a minimal reproducible example?
15. Differentiate reproduction and diagnosis.
16. What is environment fingerprinting?
17. What is a deterministic failure?
18. Explain intermittent failures.
19. What is root-cause analysis?
20. Why is evidence important?

## Section C — Implementation

21. Why should existing tests be studied?
22. Explain unit testing.
23. Explain integration testing.
24. What is regression testing?
25. What is a flaky test?
26. What is a call graph?
27. Explain debugging with breakpoints.
28. Why should patches be focused?
29. What is test isolation?
30. Why should a regression test be added?

## Section D — Collaboration

31. What is a pull request?
32. Explain a pull request lifecycle.
33. What is a merge conflict?
34. Explain code review.
35. What is CI?
36. How should failed CI be investigated?
37. What is an atomic commit?
38. How should review feedback be handled?
39. What makes a good PR description?
40. Why should maintainers' guidelines be respected?

## Section E — Professional Engineering

41. Why does licensing matter?
42. What is responsible vulnerability disclosure?
43. How can contributions help GSoC preparation?
44. What is a contribution portfolio?
45. How should a rejected PR be handled?
46. Why is documentation contribution valuable?
47. How do you evaluate contribution quality?
48. What makes a patch maintainable?
49. How do you prove a fix is correct?
50. Describe a complete open-source contribution workflow.

---

# 🛠️ 11. PRACTICAL ENGINEERING CHALLENGES

These challenges are designed to move you from theory to actual development.

### Challenge 01 — Repository Explorer

Build a command-line repository analysis tool.

### Challenge 02 — Issue Registry

Create a local issue-tracking system with investigation states.

### Challenge 03 — Reproduction Manager

Store and reproduce technical cases.

### Challenge 04 — Environment Fingerprinter

Collect software and system metadata.

### Challenge 05 — Root-Cause Notebook

Record hypotheses, evidence and conclusions.

### Challenge 06 — Test Result Analyser

Parse and classify test results.

### Challenge 07 — Regression Tracker

Compare test runs and identify newly failing tests.

### Challenge 08 — Git Diff Analyser

Inspect changed files and patch size.

### Challenge 09 — PR Quality Checker

Generate a contribution readiness report.

### Challenge 10 — Review Feedback Tracker

Store review comments and requested changes.

### Challenge 11 — CI Report Analyser

Summarise automated build and test results.

### Challenge 12 — Contribution Portfolio Generator

Generate structured reports for completed contributions.

### Challenge 13 — Documentation Validator

Check links, headings, code fences and required sections.

### Challenge 14 — Reproduction Evidence Collector

Organise logs, environment information and reproduction output.

### Challenge 15 — Full Contribution Workflow

Complete the entire workflow for a real project.

---

# 📏 12. MANDATORY IMPLEMENTATION TARGET — 3,450+ MEANINGFUL LOC

This module requires **at least 3,000 meaningful lines of practical implementation code**.

The planned implementation target is 3,450 meaningful LOC.

| Domain | Planned LOC |
|---|---:|
| D01 — Ecosystem and repository tooling | 650 |
| D02 — Issue investigation and reproduction | 700 |
| D03 — Architecture, testing and debugging tools | 750 |
| D04 — Git collaboration and PR tooling | 700 |
| D05 — Contribution tracking and reporting | 650 |
| **Total** | **3,450** |

These are targets, not completed-code claims.

### Implementation quality rules

Meaningful implementation should include:

- Working functionality.
- Input validation.
- Error handling.
- Tests.
- Reproducible outputs.
- Useful abstractions.
- Documentation.
- Real Git integration.
- Actual issue-investigation workflows.
- Real contribution evidence.

Do not count:

- Blank lines.
- Repeated boilerplate.
- Artificial duplication.
- Filler functions.
- Unused placeholder code.
- Comments written only to inflate line count.

**The objective is 3,000+ useful implementation lines, not 3,000 lines of decoration.** 😂

---

# 🏆 13. CAPSTONE ACCEPTANCE CRITERIA

The capstone is complete when:

| Requirement | Acceptance condition |
|---|---|
| Repository exploration | Metadata and structure can be inspected |
| Git analysis | Branches, commits and diffs can be analysed |
| Issue registry | Issues can be recorded and classified |
| Reproduction | Reproduction steps and evidence are stored |
| Environment | Environment fingerprint is generated |
| Root-cause investigation | Hypotheses and findings are documented |
| Testing | Automated tests can be executed and reported |
| Regression | New failures can be identified |
| PR preparation | A structured PR report can be generated |
| Review tracking | Feedback and requested changes are recorded |
| Documentation | Technical reports are generated |
| Real contribution | At least one genuine contribution workflow is completed |
| Evidence | Results and validation are preserved |
| Code volume | At least 3,000 meaningful implementation LOC |

A real contribution does not have to be merged to demonstrate learning, but its outcome must be represented honestly.

A submitted PR, an approved PR and a merged PR are different states.

---

# ❤️ 14. PROFESSIONAL CONTRIBUTOR RULEBOOK

Remember these rules.

### Rule 01

Read the contribution guidelines before changing code.

### Rule 02

Understand the issue before proposing a solution.

### Rule 03

Reproduce bugs whenever possible.

### Rule 04

Do not confuse assumptions with evidence.

### Rule 05

Read existing tests before changing implementation.

### Rule 06

Keep your patch focused.

### Rule 07

Add meaningful regression coverage.

### Rule 08

Inspect your complete Git diff before committing.

### Rule 09

Do not misrepresent test results.

### Rule 10

Treat code review as collaboration.

### Rule 11

Respect project licences and security policies.

### Rule 12

Communicate respectfully with maintainers.

### Rule 13

Do not submit low-quality changes merely to increase contribution counts.

### Rule 14

Document what you actually accomplished.

### Rule 15

Learn from rejected or revised contributions.

---

# 🌱 15. WHAT YOU SHOULD BE ABLE TO DO NOW

At the end of this module, you should be able to enter an unfamiliar repository and follow this process:

```text
UNKNOWN REPOSITORY
        |
        v
UNDERSTAND PROJECT
        |
        v
STUDY ARCHITECTURE
        |
        v
IDENTIFY ISSUE
        |
        v
REPRODUCE PROBLEM
        |
        v
TRACE IMPLEMENTATION
        |
        v
WRITE REGRESSION TEST
        |
        v
IMPLEMENT FIX
        |
        v
RUN VALIDATION
        |
        v
PREPARE PULL REQUEST
        |
        v
RESPOND TO REVIEW
        |
        v
CONTRIBUTE TO PROJECT
```

The important transformation:

Before:

> I know how to write code.

After:

> I can enter an existing engineering project, understand its conventions, investigate a problem, develop a focused solution, validate it and collaborate with its maintainers.

That is a much stronger engineering skill.

---

# 🔭 16. BRIDGE TO MODULE 05 — INDEPENDENT RESEARCH AND INNOVATION CAPSTONE

Module 04 taught you how to participate in existing open-source projects.

Module 05 will take you one step further.

You will learn how to independently identify a technical problem, investigate existing approaches, develop a hypothesis, design experiments and build an original engineering solution.

Expected focus:

1. Independent research methodology.
2. Technical problem identification.
3. Literature and repository research.
4. Research hypothesis formation.
5. Experimental design.
6. Prototype architecture.
7. Implementation and validation.
8. Comparative evaluation.
9. Technical documentation.
10. Final innovation capstone.

The difference:

```text
MODULE 04
Improve an existing project
          |
          v
MODULE 05
Identify and develop an original solution
```

---

# ❤️ FINAL MESSAGE

Bhai, open source mein sabse valuable developer woh nahi hota jo sabse zyada commits karta hai.

Valuable developer woh hota hai jo:

- Existing code samajh sakta hai.
- Problem ko accurately reproduce kar sakta hai.
- Root cause identify kar sakta hai.
- Correct implementation develop kar sakta hai.
- Tests se behaviour prove kar sakta hai.
- Feedback accept kar sakta hai.
- Team ke saath professionally collaborate kar sakta hai.

Aur ek baat yaad rakhna:

**Your first contribution does not need to change the entire world. It needs to solve one real problem correctly.** 🥹

Start small. Investigate deeply. Write reliable code. Respect the community.

One day, the repository you are studying today may be a repository you help maintain tomorrow. 🚀

---

## MODULE STATUS

**Level:** 06 — INNOVATE

**Module:** 04 — OPEN-SOURCE CONTRIBUTION

**Curriculum:** Complete in this document.

**Practical implementation:** Pending execution.

**Meaningful LOC target:** 3,450.

**Real contribution:** Must be completed and verified separately.

**Next module:** M05 — Independent Research and Innovation Capstone.
