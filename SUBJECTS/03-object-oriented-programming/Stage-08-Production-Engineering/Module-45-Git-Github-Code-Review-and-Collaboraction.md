# 🌐 Module 45 — Git, GitHub, Code Reviews and Collaborative Development

> **Stage VIII — Production Engineering | Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering**

**Module ID:** `STAGE-VIII-M45`  
**Training Level:** L2 → L3 — Independent Feature Development → Team-Level Engineering Simulation  
**Primary Focus:** Version Control, Collaborative Development, Code Reviews and Open-Source Contribution  
**Languages:** C++20/23, Java, Python, C#, JavaScript, TypeScript, Kotlin, Go and Rust.

---

# 🎯 1. Module Introduction — Welcome to the Software Engineering Team! 👨‍💻

Imagine that you and three friends are building a University Management System. 🏫

Everyone is responsible for something:

- Developer A builds Student Management. 👨‍🎓
- Developer B builds Course Management. 📚
- Developer C builds Payment Management. 💳
- Developer D builds Notification Management. 🔔

Initially, everyone works independently.

Then someone sends a ZIP file containing the latest code.

Another developer edits the same file.

Someone accidentally deletes an important function.

Two people overwrite each other's changes.

Suddenly, nobody knows which version is correct. 😭

**This is why professional software development needs version control and collaborative workflows.**

Instead of manually exchanging files, developers use systems that record changes, preserve project history, coordinate contributions and help teams integrate code safely.

The two most important tools in this module are:

- **Git:** A distributed version control system that tracks changes in files.
- **GitHub:** A platform for hosting Git repositories and coordinating software development.

But Git and GitHub are only the beginning.

Professional collaboration also requires:

- Branching strategies.
- Commits.
- Pull requests.
- Code reviews.
- Merge conflict resolution.
- Issue tracking.
- Release management.
- Open-source contribution practices.
- Repository security and governance.

## 🏆 Learning objectives

By completing this module, you should be able to:

1. Understand version control and why software teams need it.
2. Explain Git architecture and its internal workflow.
3. Configure Git and manage repositories.
4. Create meaningful commits and maintain project history.
5. Understand branches, merges and rebasing.
6. Work with remote repositories on GitHub.
7. Create professional pull requests.
8. Review another developer's code.
9. Resolve merge conflicts safely.
10. Follow collaborative branching strategies.
11. Manage issues, milestones and project boards.
12. Understand GitHub Actions and repository automation.
13. Contribute to open-source projects.
14. Maintain professional engineering documentation.
15. Participate in a simulated software development team.

---

# 🧠 2. Prerequisites and Knowledge Connections

Revise these previous modules:

| Previous module | Knowledge connection |
|---|---|
| Module 36 | Software architecture and modular systems |
| Module 37 | SOLID principles |
| Module 41 | Dependency injection and modular design |
| Module 42 | Refactoring and maintainable architecture |
| Module 43 | Unit testing and TDD |
| Module 44 | Integration testing, debugging and static analysis |

You should understand:

- Basic terminal commands.
- Files and directories.
- Programming projects.
- Source code.
- Branching as a general concept.
- Basic software testing.

You do not need to know Git already.

We will build your understanding from the beginning. 🧩

---

# 📦 3. What Is Version Control?

Let's begin with a simple example.

You create a program:

```text
student-management.cpp
```

You improve it:

```text
student-management-v2.cpp
```

Then:

```text
student-management-final.cpp
```

Then:

```text
student-management-final-fixed.cpp
```

Then:

```text
student-management-final-fixed-real.cpp
```

😭😭😭

Every developer has experienced some version of this nightmare.

Version control solves this problem.

## 3.1 Definition

**Version Control System (VCS)** is software that records changes to files over time so that developers can inspect history, recover earlier versions and collaborate safely.

Think of it as a time machine for your project. ⏳

### Without version control

```text
Project/
│
├── final.cpp
├── final-v2.cpp
├── final-v3.cpp
├── final-final.cpp
└── final-actually-final.cpp
```

### With version control

```text
Project/
│
├── src/
│   └── main.cpp
│
└── Git History
    │
    ├── Commit A
    ├── Commit B
    ├── Commit C
    └── Commit D
```

The project files remain organised while Git records the history of changes.

## 3.2 Why version control matters

| Problem | Version control solution |
|---|---|
| Accidentally deleted code | Recover earlier versions |
| Multiple developers editing | Coordinate changes |
| Need to inspect old implementation | Browse commit history |
| Experimental feature breaks project | Work on a separate branch |
| Need to identify who changed something | Inspect commit metadata |
| Need to compare versions | View differences |
| Need to release stable software | Tag specific versions |

## 3.3 Types of version control systems

Historically, VCS tools have been grouped into three categories.

### A. Local Version Control

Stores version history on one computer.

```text
Developer Computer
       |
       v
 Local Version Database
```

Limitation: Collaboration and centralised sharing are difficult.

### B. Centralised Version Control

A central server stores the repository history.

```text
       CENTRAL SERVER
             |
      +------+------+ 
      |      |      |
      v      v      v
   User A  User B  User C
```

Examples include older workflows based on Subversion and CVS.

Limitation: The central server is an important dependency.

### C. Distributed Version Control

Each clone contains repository history and can perform many version-control operations locally.

```text
       REMOTE REPOSITORY
              |
       +------+------+ 
       |      |      |
       v      v      v
     User A User B User C
       |      |      |
       v      v      v
     Local  Local  Local
     Repo   Repo   Repo
```

**Git is a distributed version control system.**

This is why developers can create commits, inspect history and work with branches even without an active network connection.

---

# 🔧 4. What Is Git?

Git is a distributed version control system originally created by Linus Torvalds.

Its purpose is to track changes efficiently and support collaborative software development.

Git is not the same thing as GitHub.

| Git | GitHub |
|---|---|
| Version control system | Repository hosting and collaboration platform |
| Runs locally | Primarily accessed through a hosted platform and its tools |
| Tracks file changes | Hosts repositories and development discussions |
| Creates commits | Provides pull requests and code review |
| Manages branches | Provides collaboration workflows around branches |
| Works offline for many operations | Requires network access for hosted interactions |

### 🧠 Easy analogy

Think of Git as the engine of a vehicle. 🚗

GitHub is like the garage, workshop and team-management facility where people share and coordinate their vehicles.

Git can work without GitHub.

GitHub repositories use Git for version control.

---

# 🧬 5. Understanding Git's Internal Architecture

This is one of the most important sections.

Git is easier to understand when you know where it stores information.

## 5.1 The three main working areas

Git has three commonly discussed areas:

1. Working Directory.
2. Staging Area.
3. Repository.

### Visualisation

```text
       WORKING DIRECTORY
       Your editable files
              |
              | git add
              v
        STAGING AREA
      Prepared changes
              |
              | git commit
              v
          REPOSITORY
       Saved commit history
```

Let's understand each.

### A. Working Directory

This is your actual project folder.

Example:

```text
UniversityManagement/
│
├── src/
│   ├── Student.cpp
│   └── Course.cpp
│
├── tests/
└── README.md
```

When you edit `Student.cpp`, Git detects that the working copy differs from the tracked version.

### B. Staging Area

The staging area is where you prepare changes for the next commit.

Suppose you changed three files:

```text
Student.cpp
Course.cpp
README.md
```

But you only want to commit the Student implementation.

You can stage only that file.

```bash
git add src/Student.cpp
```

Now the staging area contains the selected change.

### C. Repository

When you commit, Git creates a new commit object representing the staged project snapshot and its relationship to previous history.

```bash
git commit -m "feat: add student registration"
```

The commit becomes part of your repository history.

## 5.2 Git's four important object types

Internally, Git stores objects.

| Object | Purpose |
|---|---|
| Blob | Stores file content |
| Tree | Represents directory structure and references blobs or other trees |
| Commit | Records a snapshot reference, parent information and metadata |
| Tag | Provides a named reference to a specific object, commonly a release commit |

### Object relationship

```text
              COMMIT
             /   |   \
            /    |    \
       PARENT  TREE  METADATA
                |
          +-----+-----+
          |           |
          v           v
        BLOB        TREE
       File A      Folder
                      |
                      v
                    BLOB
                   File B
```

This is a conceptual representation of Git's object model.

Git objects are identified using object IDs derived from their contents and object representation.

Modern repositories commonly use SHA-1 or SHA-256 object formats, depending on repository configuration.

## 5.3 What is a commit?

A commit is a recorded snapshot of the project state.

It generally contains:

- A reference to a tree.
- Parent commit reference or references.
- Author information.
- Committer information.
- Timestamp metadata.
- Commit message.

A commit is not simply a manually stored list of changed lines.

Git's content-addressed object model allows it to represent snapshots efficiently through shared objects.

---

# 🛠️ 6. Installing and Configuring Git

Let's prepare your development environment.

## 6.1 Check Git installation

Open PowerShell, Windows Terminal or your Linux terminal.

Run:

```bash
git --version
```

Expected output will resemble:

```text
git version 2.x.x
```

The exact version depends on your installation.

## 6.2 Configure your identity

Git records author and committer information in commits.

Configure your name:

```bash
git config --global user.name "Your Name"
```

Configure your email:

```bash
git config --global user.email "your-email@example.com"
```

Use an email address appropriate for your GitHub commit identity.

You can use a GitHub-provided private noreply email if you prefer not to expose your personal email in public commit metadata.

## 6.3 Verify configuration

```bash
git config --global --list
```

## 6.4 Useful configuration

Set the default initial branch:

```bash
git config --global init.defaultBranch main
```

Enable coloured output:

```bash
git config --global color.ui auto
```

Configure a preferred editor if needed:

```bash
git config --global core.editor "code --wait"
```

This example assumes Visual Studio Code is installed and available in your PATH.

---

# 📁 7. Creating Your First Git Repository

Let's create a small project.

```bash
mkdir university-management
cd university-management
```

Create a file:

```bash
echo "# University Management System" > README.md
```

Initialise Git:

```bash
git init
```

Git creates a hidden `.git` directory.

```text
university-management/
│
├── .git/
│
└── README.md
```

The `.git` directory contains repository metadata, objects, references and configuration.

Do not manually edit its internal files unless you understand the consequences.

## 7.1 Inspect repository status

```bash
git status
```

Git shows untracked and modified files.

## 7.2 Stage the file

```bash
git add README.md
```

## 7.3 Create your first commit

```bash
git commit -m "docs: add project introduction"
```

## 7.4 Inspect history

```bash
git log
```

For a compact visual history:

```bash
git log --oneline --graph --decorate --all
```

Congratulations! 🎉

You have created a Git repository and saved your first commit.

---

# 🧭 8. Understanding the Most Important Git Commands

You should become comfortable with these commands.

| Command | Purpose |
|---|---|
| `git init` | Initialise a repository |
| `git clone` | Clone an existing repository |
| `git status` | Inspect current working state |
| `git add` | Stage changes |
| `git commit` | Record staged changes |
| `git log` | Inspect commit history |
| `git diff` | Compare changes |
| `git show` | Inspect a commit or object |
| `git branch` | List or manage branches |
| `git switch` | Switch branches |
| `git merge` | Merge histories |
| `git rebase` | Replay commits onto another base |
| `git fetch` | Download remote references and objects |
| `git pull` | Fetch and integrate remote changes |
| `git push` | Publish local commits |
| `git restore` | Restore working-tree or staged content |
| `git reset` | Move references and/or adjust staging |
| `git revert` | Create a commit that reverses another commit |
| `git stash` | Temporarily store working changes |
| `git tag` | Create or inspect tags |
| `git remote` | Manage remote repositories |

## 8.1 Understand git diff

Suppose you modify a file.

Run:

```bash
git diff
```

You may see:

```diff
- int age = 18;
+ int age = 20;
```

The minus sign represents removed content.

The plus sign represents added content.

Git diff helps you inspect exactly what changed.

## 8.2 Difference between git restore, reset and revert

These commands are not interchangeable.

| Command | Main purpose |
|---|---|
| `git restore` | Restore file content in the working tree or staging area |
| `git reset` | Move the current branch reference and optionally change index/working tree |
| `git revert` | Create a new commit that reverses the effects of an earlier commit |

### Example: Restore a working-tree file

```bash
git restore README.md
```

This discards unstaged changes in that file.

Be careful: those changes may be lost.

### Example: Unstage a file

```bash
git restore --staged README.md
```

This removes the file from the staging area without discarding its working-tree changes.

### Example: Revert a commit

```bash
git revert <commit-id>
```

This creates a new commit that reverses the selected commit's changes, subject to conflict resolution.

**Professional rule:** Prefer `revert` when reversing already-published shared history.

---

# 🌿 9. Git Branching — The Most Powerful Collaboration Concept

Imagine that your main application is working.

You want to add a payment feature.

Should you directly modify the stable application?

Not necessarily.

Create a branch.

## 9.1 What is a branch?

A Git branch is a movable reference to a commit.

It allows developers to develop changes separately from another line of development.

### Visualisation

```text
                main
                  |
                  A
                  |
                  B
                  |
                  C
                 / \
                /   \
               D     E
              /       \
       payment-feature  notification-feature
```

This is a conceptual branch diagram.

The two feature branches can evolve independently.

## 9.2 Create a branch

```bash
git branch feature/payment-system
```

## 9.3 Switch to the branch

```bash
git switch feature/payment-system
```

Or create and switch in one command:

```bash
git switch -c feature/payment-system
```

## 9.4 List branches

```bash
git branch
```

## 9.5 Return to main

```bash
git switch main
```

## 9.6 Why branches matter

Branches help with:

- Feature development.
- Bug fixes.
- Experiments.
- Release preparation.
- Hotfixes.
- Parallel collaboration.

A branch is not a separate copy of the entire repository in the ordinary file-copy sense.

Git branches are lightweight references to commits.

---

# 🔀 10. Git Merge — Combining Work

Suppose you have two branches:

```text
main
  |
  A
  |
  B

feature/payment
  |
  C
  |
  D
```

You finish the feature.

You want its changes included in `main`.

## 10.1 Merge workflow

Switch to main:

```bash
git switch main
```

Merge the feature branch:

```bash
git merge feature/payment
```

### Merge visualisation

```text
             A
             |
             B
            / \
           C   D
            \ /
             M
             |
            main
```

A merge commit may record the integration of two histories.

However, if Git can fast-forward the target branch, it may simply move the branch reference forward without creating a merge commit.

## 10.2 Fast-forward merge

Imagine `main` has not changed since the feature branch was created.

```text
A -- B -- C -- D
          ^
       feature
```

If the feature branch contains all the new commits, `main` can advance to the same commit.

This is called a fast-forward merge.

## 10.3 No-fast-forward merge

You can explicitly request a merge commit:

```bash
git merge --no-ff feature/payment
```

This records the branch integration as a separate merge event.

---

# 🔄 11. Git Rebase — Replaying Your Work

Rebase is another way to integrate changes.

Suppose your feature branch started from an older main commit.

Meanwhile, main has advanced.

Rebase can replay your feature commits on top of the updated main branch.

### Before rebase

```text
A --- B --- C --- F --- G   main
       \
        D --- E             feature
```

### After rebase

```text
A --- B --- C --- F --- G --- D' --- E'
                                  feature
```

The rebased commits are new commit objects with different identities.

## 11.1 Rebase command

Switch to your feature branch:

```bash
git switch feature/payment
```

Rebase:

```bash
git rebase main
```

## 11.2 Merge vs rebase

| Merge | Rebase |
|---|---|
| Integrates histories | Replays commits onto a new base |
| Can preserve branch topology | Produces a more linear history |
| May create merge commits | Usually creates new commit identities for replayed commits |
| Suitable for shared integration | Useful for organising local feature history |

### Critical rule

Avoid rebasing commits that other developers already depend on unless the team explicitly coordinates the history rewrite.

Rewriting shared history can disrupt collaborators.

---

# ⚔️ 12. Merge Conflicts — When Git Needs Human Help

Suppose two developers modify the same line.

Developer A:

```cpp
int maxStudents = 100;
```

Developer B:

```cpp
int maxStudents = 200;
```

Git cannot automatically determine which value is correct.

This is a merge conflict.

## 12.1 Conflict markers

Git may produce:

```cpp
<<<<<<< HEAD
int maxStudents = 100;
=======
int maxStudents = 200;
>>>>>>> feature/update-limit
```

Meaning:

- `<<<<<<< HEAD`: Current side.
- `=======`: Separates the competing changes.
- `>>>>>>> feature/update-limit`: Incoming side.

The labels depend on the operation and repository state.

## 12.2 Resolving a conflict

You must understand the intended behaviour.

For example:

```cpp
int maxStudents = 200;
```

Remove the conflict markers and save the correct implementation.

Then stage the resolved file:

```bash
git add src/config.cpp
```

Complete the merge:

```bash
git commit
```

For a rebase conflict:

```bash
git add src/config.cpp
git rebase --continue
```

To abandon an unfinished merge:

```bash
git merge --abort
```

To abandon an unfinished rebase:

```bash
git rebase --abort
```

## 12.3 Preventing merge conflicts

- Keep feature branches reasonably short-lived.
- Pull or fetch changes regularly.
- Coordinate ownership of heavily edited files.
- Keep commits focused.
- Communicate API changes.
- Avoid unnecessary formatting changes mixed with feature changes.
- Integrate work incrementally.

**Remember:** A merge conflict is not necessarily a bug. It is a request for human judgement about competing changes.

---

# ☁️ 13. What Is GitHub?

GitHub is a platform that hosts Git repositories and supports collaborative software development.

It provides:

- Repository hosting.
- Pull requests.
- Issues.
- Discussions.
- Projects.
- Releases.
- Actions.
- Branch protection and repository rules.
- Security features.
- Code review.
- Collaboration tools.

## 13.1 GitHub repository structure

A typical project may look like:

```text
UniversityManagement/
│
├── .github/
│   ├── workflows/
│   ├── ISSUE_TEMPLATE/
│   └── PULL_REQUEST_TEMPLATE.md
│
├── src/
│
├── tests/
│
├── docs/
│
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
└── .gitignore
```

Each file serves a different purpose.

| File or directory | Purpose |
|---|---|
| `.github/` | GitHub-specific workflows and templates |
| `src/` | Source code |
| `tests/` | Automated tests |
| `docs/` | Technical documentation |
| `README.md` | Project introduction and usage |
| `LICENSE` | Legal terms for using and distributing the project |
| `CONTRIBUTING.md` | Contribution instructions |
| `CODE_OF_CONDUCT.md` | Community behaviour expectations |
| `.gitignore` | Files Git should normally ignore when untracked |

## 13.2 Creating a GitHub repository

General workflow:

1. Sign in to GitHub.
2. Create a new repository.
3. Choose a repository name.
4. Select visibility.
5. Add an appropriate README if desired.
6. Choose a licence if appropriate.
7. Create the repository.

You can then connect an existing local Git repository.

Add the remote:

```bash
git remote add origin <repository-url>
```

Verify:

```bash
git remote -v
```

Push the main branch:

```bash
git push -u origin main
```

The `-u` option sets an upstream tracking relationship for the branch.

After that, ordinary pushes can often use:

```bash
git push
```

---

# 🔗 14. Understanding Remote Repositories

A remote is a named reference to another repository.

The conventional remote name is:

```text
origin
```

But this is a convention, not a special Git requirement.

## 14.1 Clone a repository

```bash
git clone <repository-url>
```

This creates a local repository from the remote.

## 14.2 Fetch changes

```bash
git fetch origin
```

Fetch downloads objects and updates remote-tracking references.

It does not automatically merge those changes into your current branch.

## 14.3 Pull changes

```bash
git pull
```

Pull generally performs a fetch followed by integration, commonly through merge or rebase depending on configuration and options.

## 14.4 Push changes

```bash
git push
```

Push publishes eligible local commits to the remote repository.

### Visualise the relationship

```text
           GITHUB REMOTE
                 |
         +-------+-------+
         |               |
         v               v
      main branch    feature branch
         |               |
         v               v
      Local main     Local feature
         |               |
         +-------+-------+
                 |
             Git Client
```

Remote-tracking branches such as `origin/main` represent your local knowledge of the remote branch state.

They are not the remote branch itself.

---

# 🔐 15. Git Authentication and Repository Security

GitHub supports multiple authentication methods.

Common options include:

- HTTPS with a personal access token or credential manager.
- SSH keys.
- GitHub CLI authentication.

Do not store credentials directly inside source code or public configuration files.

## 15.1 SSH authentication concept

SSH uses a key pair:

```text
             KEY PAIR
                |
        +-------+-------+
        |               |
        v               v
    PRIVATE KEY      PUBLIC KEY
        |               |
   Your machine     GitHub account
```

The private key must remain private.

The public key can be registered with the hosting platform.

## 15.2 Important security rules

- Never commit access tokens.
- Never upload private keys.
- Never commit `.env` files containing secrets.
- Use secret scanning and protected credentials.
- Rotate exposed credentials immediately.
- Apply least-privilege access.
- Review third-party GitHub Actions before trusting them.
- Pin important workflow dependencies appropriately.
- Protect critical branches.

## 15.3 `.gitignore`

Example:

```gitignore
# Environment variables
.env
.env.*

# Python
__pycache__/
.venv/
*.pyc

# Node
node_modules/
dist/

# C++
build/
*.o
*.exe

# IDE
.vscode/
.idea/

# Logs
*.log
```

A `.gitignore` rule prevents matching untracked files from being added through ordinary Git workflows.

It does not automatically remove a file that is already tracked.

If a tracked file should stop being tracked:

```bash
git rm --cached .env
```

Then commit the change.

If a secret was already pushed, removing the file is not sufficient. Treat the secret as compromised and rotate it.

---

# 🧑‍🤝‍🧑 16. Collaborative Branching Strategies

Teams need consistent ways to organise development.

Several strategies are common.

## 16.1 Feature Branch Workflow

Every feature or fix gets its own branch.

```text
main
 |
 +-- feature/student-registration
 |
 +-- feature/course-management
 |
 +-- fix/payment-validation
```

Each branch is integrated after review and validation.

Useful for many application teams.

## 16.2 GitHub Flow

A relatively simple collaboration workflow:

1. Keep the main branch deployable.
2. Create a short-lived branch.
3. Make focused commits.
4. Push the branch.
5. Open a pull request.
6. Review and validate the changes.
7. Merge when approved.

This works well for teams that integrate frequently.

## 16.3 Git Flow

A more structured branching model traditionally includes:

- `main`
- `develop`
- Feature branches.
- Release branches.
- Hotfix branches.

Conceptually:

```text
                 main
                   |
             release branch
                   |
                 develop
              /     |     \
           feat A  feat B  feat C
```

Git Flow may be useful for teams with explicit release-management requirements, but it introduces additional branch management.

It is not necessary for every project.

## 16.4 Trunk-Based Development

Developers integrate small changes into a shared mainline frequently.

Long-lived feature branches are avoided or minimised.

Feature flags can help separate code deployment from feature activation.

### Strategy comparison

| Strategy | Main idea | Typical advantage |
|---|---|---|
| Feature Branch | Separate branch per task | Isolation |
| GitHub Flow | Short-lived PR workflow | Simplicity |
| Git Flow | Structured release branches | Explicit release management |
| Trunk-Based | Frequent integration into mainline | Rapid feedback |

Choose a strategy based on team size, deployment frequency, release process and product risk.

Do not adopt a complicated branching model merely because it looks professional.

---

# 🔀 17. Pull Requests — The Heart of GitHub Collaboration

A pull request (PR) proposes that changes from one branch be integrated into another.

It is not simply a button for merging code.

A PR is a collaborative engineering discussion.

## 17.1 Pull request workflow

```text
       CREATE FEATURE BRANCH
                 |
                 v
          WRITE CODE
                 |
                 v
          COMMIT CHANGES
                 |
                 v
          PUSH TO GITHUB
                 |
                 v
          OPEN PULL REQUEST
                 |
                 v
          AUTOMATED CHECKS
                 |
                 v
           CODE REVIEW
                 |
           +-----+-----+
           |           |
         APPROVE     CHANGES
           |         REQUESTED
           |           |
           |           v
           |       UPDATE CODE
           |           |
           |           v
           |       REVIEW AGAIN
           |           |
           +-----+-----+
                 |
                 v
               MERGE
```

## 17.2 What should a PR contain?

A professional pull request should explain:

- What problem is being solved?
- Why is the change needed?
- What was implemented?
- Which files or components changed?
- What tests were added?
- Which tests were executed?
- Are there screenshots or logs?
- Are there migration or deployment implications?
- Are there known limitations?

## 17.3 Example PR description

```markdown
## Summary

Adds student registration support.

## Changes

- Added Student model.
- Added StudentRepository.
- Added registration API endpoint.
- Added validation logic.

## Testing

- Unit tests passed.
- Repository integration tests passed.
- API integration tests passed.

## Risk

Low. Existing student records are not modified.

## Related Issue

Closes #42
```

This is an example of PR content, not an actual repository submission.

## 17.4 Draft pull requests

A draft PR communicates that work is still in progress.

It allows early discussion without presenting the changes as ready for final approval.

Useful when:

- Architecture needs early feedback.
- Work is incomplete.
- A team wants to communicate progress.
- A large change should be reviewed incrementally.

---

# 🔍 18. Code Review — Learning to Read Other People's Code

A code review is a structured examination of proposed code changes.

Its goal is not to prove that the reviewer is smarter than the developer. 😭

Its goal is to improve software quality.

## 18.1 What should reviewers examine?

### A. Correctness

- Does the implementation satisfy the requirements?
- Are edge cases handled?
- Are error conditions correct?

### B. Architecture

- Does the change respect module boundaries?
- Are dependencies appropriate?
- Does it introduce unnecessary coupling?

### C. Security

- Is input validated?
- Are permissions checked?
- Are secrets protected?
- Is sensitive data handled safely?

### D. Testing

- Are tests meaningful?
- Are failure paths tested?
- Are regression risks covered?

### E. Maintainability

- Are names understandable?
- Is code unnecessarily duplicated?
- Are functions and classes focused?
- Is documentation appropriate?

### F. Performance

- Does the change introduce obvious bottlenecks?
- Are expensive operations repeated?
- Are database queries appropriate?

Do not demand micro-optimisations without evidence.

## 18.2 Review comments

Good review comment:

> This method currently accepts an invalid student identifier. Could we validate the identifier before inserting the record and add a regression test for the invalid case?

Poor review comment:

> Bad code. Fix it.

A good review comment identifies:

1. The concern.
2. Its impact.
3. A suggested direction.
4. The evidence or scenario behind the suggestion.

## 18.3 Review severity

Teams may use categories such as:

| Category | Meaning |
|---|---|
| Blocking | Must be fixed before merge |
| Major | Important correctness or design issue |
| Minor | Non-blocking improvement |
| Nit | Small stylistic suggestion |
| Question | Request for clarification |

These labels are team conventions, not universal GitHub requirements.

## 18.4 Author responsibilities

When receiving review feedback:

- Read the comment carefully.
- Ask questions when unclear.
- Avoid defensive replies.
- Explain decisions with evidence.
- Fix genuine defects.
- Document justified disagreements.
- Re-run relevant tests.
- Request another review when appropriate.

Code review is a learning process for both sides. 🤝

---

# 🧯 19. Handling Review Changes and PR Updates

Suppose a reviewer requests:

- Better validation.
- A missing integration test.
- Improved error handling.

You make changes on the same feature branch.

```bash
git add .
git commit -m "fix: validate student registration input"
git push
```

The pull request updates automatically because it tracks that branch.

You generally do not need to create a second PR for every review correction.

For a small change, additional commits are often easier to understand than rewriting shared history.

---

# ⚔️ 20. Squash, Merge Commit and Rebase Merge

GitHub commonly offers different ways to merge pull requests.

## 20.1 Merge Commit

Combines the source branch with the target branch through a merge commit.

Useful when preserving the branch's commit history matters.

## 20.2 Squash and Merge

Combines the PR's commits into one commit on the target branch.

Useful when the feature branch contains many small or intermediate commits.

## 20.3 Rebase and Merge

Replays the PR commits onto the target branch without creating a traditional merge commit.

This can maintain a linear history.

### Comparison

| Method | History result |
|---|---|
| Merge commit | Preserves branch integration history |
| Squash and merge | Creates one combined commit |
| Rebase and merge | Replays individual commits onto target history |

The right option depends on repository policy and the value of preserving individual commits.

---

# 🧩 21. GitHub Issues — Managing Work Professionally

A software project needs more than code.

Teams need a way to record and manage tasks.

GitHub Issues can track:

- Bugs.
- Feature requests.
- Documentation tasks.
- Engineering improvements.
- Questions.
- Technical debt.
- Research tasks.

## 21.1 Anatomy of a useful issue

```markdown
# Title

Student registration fails for duplicate email.

## Description

Registration returns an unexpected server error.

## Expected Behaviour

Duplicate email should produce a controlled validation response.

## Actual Behaviour

The API returns HTTP 500.

## Steps to Reproduce

1. Register a student.
2. Submit the same email again.
3. Observe the response.

## Acceptance Criteria

- Duplicate email is detected.
- A suitable error response is returned.
- A regression test is added.
```

## 21.2 Labels

Examples:

- `bug`
- `feature`
- `documentation`
- `good first issue`
- `help wanted`
- `security`
- `priority: high`
- `testing`

Labels help teams organise issues.

## 21.3 Milestones

A milestone groups related issues and pull requests around a target objective.

Example:

```text
Milestone: University Platform v1.0

Issues:
- Student registration
- Course management
- Enrolment workflow
- Payment integration
- Notification support
```

---

# 📋 22. GitHub Projects — Managing Engineering Work

GitHub Projects provides project-management capabilities.

You can organise work through:

- Tables.
- Boards.
- Roadmaps.
- Filters.
- Custom fields.
- Views.
- Automations.

### Example Kanban board

```text
    BACKLOG       IN PROGRESS      REVIEW       DONE
  +-----------+  +-----------+  +----------+  +----------+
  | Student   |  | Payment   |  | API      |  | Login    |
  | Search    |  | Module    |  | Review   |  | Tests    |
  +-----------+  +-----------+  +----------+  +----------+
  | Reports   |  | Course    |  | Database |  | Docs     |
  |           |  | API       |  | PR       |  |          |
  +-----------+  +-----------+  +----------+  +----------+
```

A Kanban board helps visualise workflow.

It does not automatically guarantee good project management.

Teams still need clear priorities, ownership and acceptance criteria.

---

# 🏷️ 23. Tags, Releases and Semantic Versioning

After developing software, teams often publish releases.

A Git tag identifies a particular object, commonly a commit.

Example:

```bash
git tag v1.0.0
```

Push the tag:

```bash
git push origin v1.0.0
```

Annotated tags can include additional metadata:

```bash
git tag -a v1.0.0 -m "University Platform release 1.0.0"
```

## 23.1 Semantic Versioning

A common version format is:

```text
MAJOR.MINOR.PATCH
```

Example:

```text
2.4.1
```

| Component | Meaning |
|---|---|
| MAJOR | Incompatible public API changes |
| MINOR | Backward-compatible functionality additions |
| PATCH | Backward-compatible bug fixes |

For example:

- `1.0.0` — Initial stable release.
- `1.1.0` — New backward-compatible feature.
- `1.1.1` — Bug fix.
- `2.0.0` — Breaking API change.

Semantic Versioning has specific compatibility rules, especially for public APIs.

Not every internal application needs to follow it exactly, but understanding the model is important.

---

# 🤖 24. GitHub Actions and Repository Automation

GitHub Actions automates workflows in a repository.

Examples:

- Build software.
- Run tests.
- Execute static analysis.
- Publish packages.
- Generate documentation.
- Deploy applications.
- Validate pull requests.

A workflow is usually stored inside:

```text
.github/workflows/
```

## 24.1 Basic workflow example

```yaml
name: Project CI

on:
  push:
    branches: [main]

  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          pip install -r requirements.txt
          pip install pytest ruff

      - name: Run lint
        run: ruff check .

      - name: Run tests
        run: pytest
```

This is a basic illustrative Python workflow.

Production workflows should pin and review actions according to the organisation's security policy.

## 24.2 Pull request quality gates

```text
             PULL REQUEST
                   |
                   v
              BUILD CHECK
                   |
                   v
               TEST CHECK
                   |
                   v
              LINT CHECK
                   |
                   v
            SECURITY CHECK
                   |
                   v
             REVIEW CHECK
                   |
                   v
                MERGE
```

Branch protection and repository rules can require appropriate checks before merging.

---

# 🌍 25. Open-Source Contribution

This is one of the most important career-oriented sections.

Open-source development allows developers to collaborate on publicly available projects.

You can contribute through:

- Bug fixes.
- Documentation.
- Testing.
- Feature development.
- Performance improvements.
- Refactoring.
- Translation.
- Issue investigation.

Open-source contribution is also a practical way to demonstrate engineering ability.

## 25.1 What is a fork?

A fork is a GitHub-hosted copy of another repository under a different account or organisation.

Example:

```text
       ORIGINAL REPOSITORY
         Organization
               |
               v
             FORK
         Your Account
               |
               v
          LOCAL CLONE
               |
               v
          YOUR CHANGES
               |
               v
          PULL REQUEST
               |
               v
       ORIGINAL REPOSITORY
```

A fork is useful when you do not have direct write access to the upstream repository.

## 25.2 What is upstream?

In a fork-based workflow:

- `origin` commonly points to your fork.
- `upstream` commonly points to the original repository.

Example:

```bash
git remote add upstream <original-repository-url>
```

Inspect remotes:

```bash
git remote -v
```

Fetch upstream changes:

```bash
git fetch upstream
```

Update your local main branch:

```bash
git switch main
git merge upstream/main
```

This assumes the upstream default branch is named `main` and your local history is configured appropriately.

## 25.3 Typical open-source contribution workflow

1. Find a project.
2. Read its README.
3. Read contribution guidelines.
4. Check the licence.
5. Inspect open issues.
6. Select a suitable issue.
7. Ask questions when necessary.
8. Fork the repository if required.
9. Clone your fork.
10. Create a focused branch.
11. Reproduce the problem.
12. Implement the change.
13. Add tests.
14. Run quality checks.
15. Commit your changes.
16. Push your branch.
17. Open a pull request.
18. Respond to reviews.
19. Update your implementation.
20. Follow the PR until resolution.

## 25.4 How to find beginner-friendly issues

Search for labels such as:

- `good first issue`
- `beginner friendly`
- `help wanted`
- `documentation`
- `tests`

But do not assume every issue with a beginner-friendly label is easy.

Read the issue carefully and inspect the affected code before committing to it.

## 25.5 How to investigate an unfamiliar codebase

A useful exploration order:

```text
README
  |
  v
CONTRIBUTING
  |
  v
PROJECT STRUCTURE
  |
  v
BUILD INSTRUCTIONS
  |
  v
TEST SUITE
  |
  v
ARCHITECTURE DOCUMENTATION
  |
  v
RELEVANT SOURCE CODE
  |
  v
ISSUE REPRODUCTION
```

This avoids making changes without understanding the project.

---

# 🧑‍🏫 26. Professional Team Roles and Responsibilities

In a collaborative software project, different people may perform different responsibilities.

| Role | Typical responsibility |
|---|---|
| Developer | Implement features and fixes |
| Reviewer | Examine proposed changes |
| Maintainer | Guide repository direction and integration |
| Project Manager | Coordinate scope and delivery |
| QA Engineer | Validate software quality |
| Release Manager | Coordinate software releases |
| Security Engineer | Review security risks |

These are responsibilities, not necessarily separate people.

In smaller teams, one developer may perform several roles.

## 26.1 The developer's responsibilities

A professional developer should:

- Understand the issue.
- Communicate blockers.
- Create focused branches.
- Write readable code.
- Add relevant tests.
- Keep commits meaningful.
- Respond to reviews.
- Update documentation.
- Avoid committing secrets.
- Deliver work with evidence.

## 26.2 The reviewer's responsibilities

A professional reviewer should:

- Understand the intended change.
- Examine correctness.
- Identify risks.
- Check test quality.
- Review maintainability.
- Explain concerns constructively.
- Avoid unnecessary stylistic disputes.
- Approve only when repository requirements are satisfied.

---

# 🛡️ 27. Repository Governance and Quality

Repositories need rules that help protect important development branches.

Common controls include:

- Required pull requests.
- Required status checks.
- Required approvals.
- Restricted direct pushes.
- Signed commits where required.
- Protected tags.
- CODEOWNERS.
- Secret scanning.
- Dependency alerts.
- Branch naming conventions.

## 27.1 CODEOWNERS

A CODEOWNERS file can identify people or teams responsible for particular parts of a repository.

Illustrative example:

```text
/src/auth/       @team-security
/src/database/   @team-backend
/docs/           @team-documentation
```

This helps route review requests to relevant owners.

## 27.2 Contribution guidelines

A professional `CONTRIBUTING.md` may define:

- Development setup.
- Coding standards.
- Branch naming.
- Commit conventions.
- Test requirements.
- PR expectations.
- Review policies.
- Documentation standards.

## 27.3 Code of Conduct

A Code of Conduct establishes expectations for respectful and inclusive community participation.

Technical quality and professional behaviour both matter.

---

# ✍️ 28. Commit Message Conventions

Commit messages should explain the purpose of a change.

A common convention is Conventional Commits.

Format:

```text
<type>[optional scope]: <description>
```

Examples:

```text
feat(student): add registration endpoint
```

```text
fix(payment): prevent duplicate processing
```

```text
docs: update installation guide
```

```text
test(enrolment): add integration coverage
```

```text
refactor(repository): simplify query handling
```

Common types:

| Type | Purpose |
|---|---|
| `feat` | New functionality |
| `fix` | Bug fix |
| `docs` | Documentation |
| `test` | Test-related changes |
| `refactor` | Internal code restructuring |
| `perf` | Performance improvement |
| `build` | Build-system changes |
| `ci` | CI configuration |
| `chore` | Maintenance work |

Conventional Commits is a convention, not a requirement imposed by Git itself.

---

# 🧪 29. Practical Coding Laboratory

Complete these exercises in order.

## Lab 01 — Git Fundamentals

Create a repository.

Practise:

- `git init`
- `git status`
- `git add`
- `git commit`
- `git log`
- `git diff`

**Expected learning:** Understand Git's basic workflow.

## Lab 02 — Branching

Create:

- `main`
- `feature/student`
- `feature/course`

Make independent changes and inspect branch history.

**Expected learning:** Understand isolated development.

## Lab 03 — Merge and Rebase

Create two branches.

Perform:

- Fast-forward merge.
- Merge commit.
- Rebase.

Compare the resulting histories.

**Expected learning:** Understand history integration.

## Lab 04 — Merge Conflict Resolution

Modify the same line on two branches.

Merge the branches and resolve the conflict.

**Expected learning:** Resolve competing changes safely.

## Lab 05 — GitHub Remote Repository

Create a GitHub repository.

Connect your local project.

Practise:

- Clone.
- Fetch.
- Pull.
- Push.
- Remote management.

**Expected learning:** Understand local and remote repository relationships.

## Lab 06 — Pull Request

Create a feature branch.

Implement a small feature.

Push it to GitHub and open a PR.

**Expected learning:** Understand the PR lifecycle.

## Lab 07 — Code Review

Create a second branch or use a collaborator's branch.

Review:

- Correctness.
- Security.
- Testing.
- Maintainability.
- Documentation.

Write constructive review comments.

**Expected learning:** Perform professional code review.

## Lab 08 — Issue Management

Create:

- One bug issue.
- One feature issue.
- One documentation issue.

Add labels and acceptance criteria.

**Expected learning:** Track engineering work.

## Lab 09 — GitHub Projects

Create a board with:

- Backlog.
- In Progress.
- Review.
- Done.

Connect issues and pull requests.

**Expected learning:** Organise a development workflow.

## Lab 10 — GitHub Actions

Create a workflow that builds and tests your project.

Make it execute on pull requests.

**Expected learning:** Automate repository quality checks.

## Lab 11 — Release Management

Create a release tag.

Practise:

- Annotated tags.
- Semantic versioning.
- Release notes.

**Expected learning:** Understand release identification.

## Lab 12 — Fork-Based Contribution

Fork a suitable public repository.

Clone your fork.

Create a focused change and submit a PR if the project accepts contributions.

**Expected learning:** Understand upstream collaboration.

## Lab 13 — Repository Security

Create and inspect:

- `.gitignore`
- `CONTRIBUTING.md`
- `CODE_OF_CONDUCT.md`
- CODEOWNERS
- Secret-scanning configuration where available.

**Expected learning:** Improve repository governance.

## Lab 14 — Collaborative Simulation

Work with another developer or simulate a second contributor through separate branches.

Assign different features, create PRs, review them and integrate the changes.

**Expected learning:** Coordinate parallel development.

---

# 🎓 30. Internship-Style Assignment

## Assignment ID: `STAGE-VIII-M45-A01`

### 🏛️ Collaborative University Management Development Team

**Scenario:** You have joined a software development team building a University Management Platform.

Your task is to manage the development process using professional Git and GitHub workflows.

## Team structure

| Developer | Responsibility |
|---|---|
| Developer A | Student Management |
| Developer B | Course Management |
| Developer C | Enrolment Management |
| Developer D | Payment Management |
| Developer E | Notification Management |

You may work with real collaborators or simulate separate contributor branches.

## Required GitHub workflow

Your repository must demonstrate:

1. A protected or otherwise controlled main branch.
2. Feature branches.
3. Bug-fix branches.
4. Meaningful commits.
5. Pull requests.
6. Code reviews.
7. Merge conflict resolution.
8. Automated CI checks.
9. Issue tracking.
10. Release tagging.

## Required deliverables

```text
STAGE-VIII-M45-A01/
│
├── README.md
├── TEAM_WORKFLOW.md
├── BRANCHING_STRATEGY.md
├── COMMIT_CONVENTION.md
├── PULL_REQUEST_GUIDELINES.md
├── CODE_REVIEW_POLICY.md
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── REPOSITORY_SECURITY.md
├── RELEASE_STRATEGY.md
├── COLLABORATION_REPORT.md
└── FINAL_ENGINEERING_REVIEW.md
```

These are expected project artefacts, not files created by this module.

## Acceptance criteria

- Contributors can work independently.
- Changes are submitted through PRs.
- Review feedback is documented.
- Required CI checks execute.
- Merge conflicts are resolved safely.
- Repository documentation is complete.
- Secrets are not committed.
- A release tag is created.
- The team can explain its collaboration strategy.

---

# 🚀 31. Advanced Engineering Challenge

## Challenge ID: `STAGE-VIII-M45-C01`

### 🌐 Open-Source Engineering Contribution Simulation

Choose a suitable public open-source repository.

Your objective is to contribute a meaningful improvement using its actual contribution process.

Possible contribution categories:

- Bug fix.
- Test improvement.
- Documentation correction.
- Developer tooling.
- Performance improvement.
- Small feature.

## Required stages

### Stage A — Repository Exploration

Inspect:

- README.
- Licence.
- CONTRIBUTING.
- CODE_OF_CONDUCT.
- Project structure.
- Existing tests.
- Recent commits.
- Open issues.

### Stage B — Issue Investigation

Choose an appropriate issue or identify a genuine improvement.

Understand:

- Expected behaviour.
- Actual behaviour.
- Relevant modules.
- Existing implementation.
- Acceptance criteria.

### Stage C — Implementation

Create a branch.

Implement the change.

Add tests.

Run the project's quality checks.

### Stage D — Contribution

Push your branch.

Open a PR.

Explain the change.

Respond to review feedback.

### Stage E — Engineering Report

Document:

```text
OPEN_SOURCE_CONTRIBUTION/
│
├── README.md
├── REPOSITORY_ANALYSIS.md
├── ISSUE_ANALYSIS.md
├── CODEBASE_EXPLORATION.md
├── IMPLEMENTATION_REPORT.md
├── TEST_EVIDENCE.md
├── PULL_REQUEST_REPORT.md
├── REVIEW_FEEDBACK.md
└── LESSONS_LEARNED.md
```

A submitted PR is not automatically an accepted contribution.

The quality of your investigation, implementation, tests and collaboration matters even when maintainers request changes or decline a proposal.

---

# 🧠 32. Technical Assessment

## T1 — Version Control Fundamentals

Explain:

1. What is version control?
2. What is Git?
3. What is the difference between Git and GitHub?
4. What is a distributed version control system?
5. What is a commit?
6. What are Git's three main working areas?
7. What are Git blobs, trees and commits?

## T2 — Branching and Integration

Explain:

1. What is a branch?
2. What is a fast-forward merge?
3. What is a merge commit?
4. How does rebase work?
5. What is a merge conflict?
6. How do you resolve a conflict?
7. When should shared history not be rewritten?

## T3 — GitHub Collaboration

Demonstrate:

- Remote repository configuration.
- Forking.
- Pull requests.
- Issues.
- Code reviews.
- Project boards.
- Release tags.

## T4 — Engineering Quality

Demonstrate:

- Meaningful commits.
- Test evidence.
- Review comments.
- CI workflows.
- Repository security.
- Contribution documentation.

## T5 — Open-Source Engineering

Demonstrate:

- Repository exploration.
- Issue investigation.
- Branch-based implementation.
- Testing.
- PR submission.
- Review feedback handling.

---

# 🤝 33. Professional Assessment

Technical skills are only one part of collaborative engineering.

| Assessment | Expected evidence |
|---|---|
| P1 — Communication | Clear issue and PR descriptions |
| P2 — Collaboration | Independent branch-based development |
| P3 — Code Review | Constructive and technically valid feedback |
| P4 — Organisation | Issue and milestone management |
| P5 — Quality | Test evidence and CI results |
| P6 — Professionalism | Respectful and responsible collaboration |
| P7 — Delivery | Successful integration and release preparation |

A developer who writes excellent code but cannot explain changes, review feedback or collaborate effectively will struggle in a professional team.

---

# 🏅 34. Module Mastery Tracker

| Level | Description | Evidence |
|---|---|---|
| L0 | Not Started | No practical work |
| L1 | Concepts Understood | Can explain Git and GitHub |
| L2 | Implementation Completed | Can manage branches and PRs |
| L3 | Independent Collaboration | Can review and integrate work |
| L4 | Advanced Engineering | Can manage repository workflows |
| L5 | Mastery Demonstrated | Can contribute effectively to an established project |

Track these dimensions separately:

- Git fundamentals.
- Branching and integration.
- GitHub collaboration.
- Code review.
- Repository management.
- Open-source contribution.
- Professional communication.

---

# ✅ 35. Module Completion Criteria

Before moving to Module 46, you should be able to:

- [ ] Explain version control.
- [ ] Explain Git's internal architecture.
- [ ] Create and manage repositories.
- [ ] Stage and commit changes.
- [ ] Inspect project history.
- [ ] Create and switch branches.
- [ ] Merge and rebase branches.
- [ ] Resolve merge conflicts.
- [ ] Work with remote repositories.
- [ ] Create professional pull requests.
- [ ] Review code constructively.
- [ ] Manage issues and project boards.
- [ ] Create release tags.
- [ ] Configure GitHub Actions.
- [ ] Apply repository security practices.
- [ ] Understand fork-based contributions.
- [ ] Complete assignment `STAGE-VIII-M45-A01`.
- [ ] Demonstrate an open-source contribution simulation.

---

# 📚 36. Recommended Official Learning Resources

Use these official resources for deeper understanding and version-specific guidance.

### Git

- Git Official Documentation — https://git-scm.com/doc
- Pro Git Book — https://git-scm.com/book/en/v2
- Git Reference — https://git-scm.com/docs

### GitHub

- GitHub Documentation — https://docs.github.com/
- GitHub Skills — https://skills.github.com/
- GitHub Flow — https://docs.github.com/get-started/using-github/github-flow
- Pull Requests — https://docs.github.com/pull-requests
- Issues — https://docs.github.com/issues
- GitHub Projects — https://docs.github.com/issues/planning-and-tracking-with-projects
- GitHub Actions — https://docs.github.com/actions

### Collaboration and Engineering

- Conventional Commits — https://www.conventionalcommits.org/
- Semantic Versioning — https://semver.org/
- Keep a Changelog — https://keepachangelog.com/
- Open Source Guides — https://opensource.guide/

---

# 🧠 37. Final Mental Model

Let's connect everything into one complete engineering workflow.

```text
                 SOFTWARE REQUIREMENT
                          |
                          v
                    GIT ISSUE
                          |
                          v
                    GIT BRANCH
                          |
                          v
                    CODE CHANGES
                          |
                          v
                     COMMITS
                          |
                          v
                  REMOTE REPOSITORY
                          |
                          v
                   PULL REQUEST
                          |
             +------------+------------+
             |            |            |
             v            v            v
          REVIEW        CI TESTS    SECURITY
             |            |         CHECKS
             +------------+------------+
                          |
                          v
                    APPROVAL
                          |
                          v
                       MERGE
                          |
                          v
                       RELEASE
                          |
                          v
                  PROJECT MAINTENANCE
```

## Seven rules to remember

1. **Commit meaningful changes, not random file dumps.** 🧠
2. **Use branches to isolate development work.** 🌿
3. **Integrate changes frequently and carefully.** 🔗
4. **Treat pull requests as engineering discussions.** 🤝
5. **Review code for correctness, security and maintainability.** 🔍
6. **Protect repository history and credentials.** 🔐
7. **Document and test your work before delivery.** 🚀

---

# 🎯 38. Module Status and Next Step

| Component | Status |
|---|---|
| Git fundamentals | Documentation delivered |
| Branching and merging | Documentation delivered |
| GitHub collaboration | Documentation delivered |
| Pull requests and code reviews | Documentation delivered |
| Repository management | Documentation delivered |
| Open-source contribution | Documentation delivered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## 🔜 Next Module — Module 46

**Build Systems, CI/CD and Software Delivery** 🏗️

We will learn how source code becomes a buildable, testable, packaged and deployable software product.

Topics will include build automation, compilers, dependency management, CMake, Maven, Gradle, MSBuild, package management, CI/CD pipelines, artefact management, release engineering, deployment strategies and rollback mechanisms.

**Final thought:** A good programmer can write code independently; a professional software engineer can contribute changes that an entire team can understand, review, test, maintain and trust. 🤝🚀
