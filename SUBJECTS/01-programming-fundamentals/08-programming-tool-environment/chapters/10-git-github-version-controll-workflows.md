# 🌳 Chapter 10 — Git, GitHub & Version Control Workflows

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 10  
**Level:** Beginner → Intermediate → Professional Engineering Practice  
**Career Connection:** Open Source, GSoC, Linux Kernel, Android, AOSP & Systems Engineering

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- 🧠 Understand version control and why developers need it.
- 📚 Differentiate local, centralized and distributed version control.
- ⚙️ Understand Git architecture.
- 📦 Understand repositories, commits, branches and tags.
- 🛠️ Configure Git on Linux and Windows.
- 💻 Use essential Git commands.
- 🌿 Create and manage branches.
- 🔀 Understand merging and rebasing.
- ⚔️ Resolve merge conflicts.
- 🌐 Understand GitHub and remote repositories.
- 🔐 Understand SSH authentication.
- 🔍 Create and review Pull Requests.
- 🧪 Understand code review and collaboration workflows.
- 🔄 Understand GitHub Actions and CI integration.
- 🐛 Recover from common Git mistakes.
- 🚀 Follow professional open-source contribution practices.

---

# 🧠 2. What Is Version Control?

Imagine you are developing a C++ project.

Your first version works.

You add a new feature, but something breaks.

You attempt to fix it, and another feature stops working.

You want to return to the earlier working version.

Without version control, you might create folders like:

```text
project/
project-final/
project-final-new/
project-final-new-fixed/
project-final-final-2/
project-final-actually-working/
```

😂 This is a common beginner mistake.

Version control solves this problem systematically.

## 📌 Definition

Version control is a system that records changes to files over time so that developers can track, compare, restore and collaborate on different versions of a project.

### Basic Concept

```text
       Project Version 1
              |
              v
       Project Version 2
              |
              v
       Project Version 3
              |
              v
       Project Version 4
```

Each version represents a recorded state of the project.

## 2.1 Why Is Version Control Necessary?

| Problem | Version Control Solution |
|---|---|
| Accidental code changes | Restore earlier versions |
| Multiple developers | Coordinate contributions |
| Feature development | Use separate branches |
| Bug investigation | Inspect historical changes |
| Code review | Review proposed modifications |
| Collaboration | Share repository history |
| Release management | Use tags and release branches |

Version control is fundamental to professional software development.

---

# ⚖️ 3. Types of Version Control Systems

There are three important categories.

## 3.1 Local Version Control System

A local version control system stores version information on the developer's machine.

Conceptually:

```text
       Developer Computer
       +------------------+
       |                  |
       | Project Files    |
       |                  |
       | Version History  |
       |                  |
       +------------------+
```

Advantages:

- Simple.
- Does not require a network.
- Can track local changes.

Limitations:

- Collaboration is difficult.
- Local storage failure can destroy history.
- Sharing requires additional mechanisms.

## 3.2 Centralized Version Control System

A centralized version control system stores the main repository on a central server.

Developers connect to that server to access and update project versions.

```text
             Central Server
                   |
          +--------+--------+
          |        |        |
          v        v        v
       Dev A    Dev B    Dev C
```

Examples:

- Apache Subversion (SVN).
- Perforce Helix Core.

Advantages:

- Centralized repository management.
- Easier centralized access control.
- Shared project history.

Limitations:

- Central server availability is important.
- Offline work can be limited.
- Server failure can disrupt collaboration.

## 3.3 Distributed Version Control System

A distributed version control system gives developers local repositories containing project history.

Each developer can work locally and exchange changes with other repositories.

```text
          Remote Repository
                 |
       +---------+---------+
       |         |         |
       v         v         v
    Dev A      Dev B     Dev C
    Local      Local     Local
    Repo       Repo      Repo
```

Examples:

- Git.
- Mercurial.

### Comparison

| Feature | Local VCS | Centralized VCS | Distributed VCS |
|---|---|---|---|
| Repository history | Local | Central server | Local and remote |
| Offline commits | Depends on system | Usually limited | Yes |
| Collaboration | Limited | Centralized | Distributed |
| Examples | RCS | SVN | Git |

💡 Git is a distributed version control system.

---

# 🐙 4. What Is Git?

## 4.1 Definition

Git is a distributed version control system used to track changes in files and coordinate development work across multiple repositories.

It was originally created by Linus Torvalds in 2005.

Git is widely used in:

- Open-source projects.
- Web development.
- Systems programming.
- Mobile development.
- Enterprise software.
- Operating-system development.

## 4.2 Git vs GitHub

These are not the same thing.

| Git | GitHub |
|---|---|
| Version control software | Git repository hosting and collaboration platform |
| Runs locally | Primarily accessed through web and related tools |
| Tracks project history | Hosts repositories and collaboration features |
| Supports branches and commits | Provides Pull Requests and code review |
| Can work offline | Remote collaboration requires connectivity |

Git can be used without GitHub.

GitHub uses Git repositories and provides additional collaboration infrastructure.

Other Git hosting platforms include GitLab and Codeberg.

---

# ⚙️ 5. Installing and Configuring Git

## 5.1 Install Git on Arch Linux

```bash
sudo pacman -S git
```

Verify:

```bash
git --version
```

## 5.2 Install Git on Windows

You can install Git using Git for Windows.

After installation, open PowerShell:

```powershell
git --version
```

## 5.3 Configure Your Identity

Git records author information in commits.

Set your name:

```bash
git config --global user.name "Your Name"
```

Set your email:

```bash
git config --global user.email "your-email@example.com"
```

Use an email address you intend to associate with your Git commits.

If you want to protect your personal email address, GitHub provides a private no-reply email option.

## 5.4 Check Configuration

```bash
git config --global --list
```

## 5.5 Configuration Levels

Git supports multiple configuration scopes.

| Scope | Meaning |
|---|---|
| `--system` | System-wide configuration |
| `--global` | User-level configuration |
| `--local` | Repository-specific configuration |

Example:

```bash
git config --local user.name "Project Developer"
```

Local configuration takes precedence over global configuration for that repository.

---

# 🧩 6. Understanding Git Architecture

This is one of the most important concepts in Git.

Git organizes your work into three main areas.

1. Working Directory.
2. Staging Area.
3. Repository.

## 6.1 Working Directory

The working directory contains the files you currently edit.

Example:

```text
main.c
math.c
README.md
```

When you modify these files, Git detects the changes.

## 6.2 Staging Area

The staging area stores the changes selected for the next commit.

You add changes using:

```bash
git add main.c
```

This does not create a commit.

It prepares the selected changes for committing.

## 6.3 Repository

The repository stores committed project history.

You create a commit using:

```bash
git commit -m "Add calculator implementation"
```

## 6.4 Complete Architecture

```text
          Working Directory
          (Modify Files)
                 |
                 v
             git add
                 |
                 v
           Staging Area
        (Selected Changes)
                 |
                 v
          git commit
                 |
                 v
             Repository
          (Saved History)
```

### Important Commands

| Command | Purpose |
|---|---|
| `git status` | Inspect repository state |
| `git add` | Stage changes |
| `git commit` | Record staged changes |
| `git diff` | Compare changes |
| `git log` | Inspect commit history |

---

# 📁 7. Creating Your First Git Repository

Let's create a practical project.

## Step 1 — Create a Directory

```bash
mkdir git-lab
cd git-lab
```

## Step 2 — Initialize Git

```bash
git init
```

Git creates a hidden directory:

```text
.git/
```

This directory stores repository metadata and object data.

## Step 3 — Create a File

Create:

```text
main.c
```

Code:

```c
#include <stdio.h>

int main() {
    printf("Hello Git!\n");
    return 0;
}
```

## Step 4 — Check Repository Status

```bash
git status
```

Git reports that `main.c` is untracked.

## Step 5 — Stage the File

```bash
git add main.c
```

## Step 6 — Check Status Again

```bash
git status
```

The file should now appear under changes to be committed.

## Step 7 — Create Your First Commit

```bash
git commit -m "Initial commit"
```

Congratulations! 🎉

You have created your first Git commit.

---

# 📦 8. Understanding Commits

A commit represents a recorded snapshot of the repository.

Each commit contains information such as:

- Commit identifier.
- Author.
- Committer.
- Timestamp.
- Commit message.
- References to parent commits.
- A reference to the project's recorded tree.

## 8.1 Inspect Commit History

```bash
git log
```

Compact output:

```bash
git log --oneline
```

## 8.2 Inspect a Specific Commit

```bash
git show COMMIT_ID
```

Replace `COMMIT_ID` with an actual commit identifier.

## 8.3 Good Commit Messages

Poor commit message:

```text
changes
```

Better:

```text
Fix array boundary validation
```

Another example:

```text
Add CMake configuration for calculator
```

A good commit message explains what changed.

## 8.4 Commit Message Guidelines

- Use clear language.
- Keep the subject concise.
- Describe the actual change.
- Avoid vague messages.
- Prefer one logical change per commit.

## 8.5 Example Commit History

```text
a1b2c3d Add calculator module
e4f5g6h Fix input validation
i7j8k9l Add unit tests
m1n2o3p Initial project setup
```

A commit history becomes a technical record of project development.

---

# 🔍 9. Inspecting Changes with Git Diff

Before committing, inspect your modifications.

## 9.1 Basic Diff

```bash
git diff
```

Displays changes in the working directory that have not been staged.

## 9.2 Staged Diff

```bash
git diff --staged
```

Displays changes already staged for the next commit.

## 9.3 Compare Two Commits

```bash
git diff COMMIT_A COMMIT_B
```

## 9.4 Example

Original:

```c
int result = a - b;
```

Modified:

```c
int result = a + b;
```

Git displays a difference similar to:

```diff
- int result = a - b;
+ int result = a + b;
```

This is important because you can review exactly what will change.

💡 Always inspect staged changes before creating important commits.

---

# 🌿 10. Git Branches

Branches allow developers to work on different lines of development.

Imagine your main project is stable.

You want to implement a new feature without immediately changing the stable version.

Create a separate branch.

## 10.1 What Is a Branch?

A branch is a movable reference to a commit in Git history.

It allows independent development and integration of changes.

### Example

```text
             main
              |
              v
             A
              |
              v
             B
              |
              v
             C
              |
              +----------+
                         |
                         v
                      feature
                         |
                         v
                         D
                         |
                         v
                         E
```

The `feature` branch contains new work based on an earlier commit.

## 10.2 List Branches

```bash
git branch
```

## 10.3 Create a Branch

```bash
git branch feature-login
```

## 10.4 Switch Branch

```bash
git switch feature-login
```

## 10.5 Create and Switch Together

```bash
git switch -c feature-login
```

## 10.6 Rename a Branch

```bash
git branch -m old-name new-name
```

## 10.7 Delete a Branch

```bash
git branch -d feature-login
```

This deletes a safely merged local branch.

Force deletion:

```bash
git branch -D feature-login
```

Use force deletion carefully.

## 10.8 Why Are Branches Important?

- Isolate feature development.
- Keep stable code separate.
- Support parallel work.
- Simplify code review.
- Make experimentation safer.

---

# 🔀 11. Git Merge

Merging combines changes from different branches.

Suppose:

```text
main
 |
 A
 |
 B
```

You create a feature branch and make additional commits.

```text
main:     A ---- B
                 \
feature:          C ---- D
```

You now want to integrate the feature into `main`.

## 11.1 Merge Workflow

Switch to main:

```bash
git switch main
```

Merge:

```bash
git merge feature
```

Git integrates the changes.

## 11.2 Fast-Forward Merge

A fast-forward merge occurs when the target branch can simply move forward to include the source branch's commits.

Example:

```text
Before:

A ---- B        main
       \
        C ---- D    feature
```

If `main` has not advanced independently:

```text
After:

A ---- B ---- C ---- D
                     |
                    main
```

No merge commit is necessary.

## 11.3 Three-Way Merge

A three-way merge combines two branches using their common ancestor.

If both branches have progressed independently, Git may create a merge commit.

Example:

```text
           B
          / \
         C   D
          \ /
           M
```

`M` represents the merge commit.

---

# 🔄 12. Git Rebase

Rebase is another way to integrate changes from one branch into another.

## 12.1 What Is Rebase?

Rebase replays commits onto a different base commit, creating new commit identities for the replayed commits.

Example:

Before:

```text
main:     A ---- B ---- C
                 \
feature:          D ---- E
```

Suppose `main` has advanced to `C`.

You execute:

```bash
git switch feature
git rebase main
```

Conceptually, Git replays `D` and `E` on top of `C`.

After:

```text
main:     A ---- B ---- C

feature:                   D' ---- E'
```

The replayed commits have different identities.

## 12.2 Merge vs Rebase

| Feature | Merge | Rebase |
|---|---|---|
| Main operation | Combines histories | Replays commits |
| Commit history | Can preserve branch structure | Creates a more linear history |
| Existing commit IDs | Existing commits remain | Replayed commits receive new IDs |
| Conflict handling | During merge | During replay |
| Shared branch safety | Generally safer | Requires care if rewriting shared history |

## 12.3 Important Rule

Avoid rebasing commits that other developers already depend on unless the team has explicitly coordinated the history rewrite.

Rewriting shared history can disrupt collaborators.

---

# ⚔️ 13. Merge Conflicts

A merge conflict occurs when Git cannot automatically determine how to combine changes.

Example:

Branch A:

```c
int number = 10;
```

Branch B:

```c
int number = 20;
```

Both branches modified the same line differently.

Git may produce:

```text
<<<<<<< HEAD
int number = 10;
=======
int number = 20;
>>>>>>> feature
```

These are conflict markers.

## 13.1 Meaning of Conflict Markers

| Marker | Meaning |
|---|---|
| `<<<<<<< HEAD` | Start of current-side content |
| `=======` | Separator |
| `>>>>>>> feature` | End of incoming-side content |

The exact labels depend on the merge or rebase operation.

## 13.2 Resolving a Conflict

Step 1: Open the conflicted file.

Step 2: Understand both changes.

Step 3: Decide the correct combined result.

Example:

```c
int number = 30;
```

Step 4: Remove all conflict markers.

Step 5: Stage the resolved file.

```bash
git add main.c
```

Step 6: Complete the operation.

For a merge:

```bash
git commit
```

For a rebase:

```bash
git rebase --continue
```

## 13.3 Abort a Merge

```bash
git merge --abort
```

## 13.4 Abort a Rebase

```bash
git rebase --abort
```

⚠️ Before aborting, understand which changes are involved. Always inspect repository status.

---

# 🌐 14. Understanding Remote Repositories

A remote repository is another Git repository that your local repository communicates with.

It may be hosted on:

- GitHub.
- GitLab.
- Codeberg.
- A self-hosted Git server.

## 14.1 What Is `origin`?

`origin` is a conventional name commonly assigned to the default remote repository.

It is not a special Git keyword.

## 14.2 Inspect Remotes

```bash
git remote -v
```

Example:

```text
origin  https://github.com/user/project.git (fetch)
origin  https://github.com/user/project.git (push)
```

## 14.3 Add a Remote

```bash
git remote add origin https://github.com/user/project.git
```

## 14.4 Change a Remote URL

```bash
git remote set-url origin https://github.com/user/new-project.git
```

## 14.5 Remove a Remote

```bash
git remote remove origin
```

---

# 📥 15. Git Fetch, Pull and Push

These commands are fundamental to remote collaboration.

## 15.1 Git Fetch

```bash
git fetch origin
```

Fetch downloads remote references and objects into your local repository.

It does not automatically integrate those changes into your current branch.

## 15.2 Git Pull

```bash
git pull
```

Pull fetches remote changes and then integrates them into the current branch according to the configured pull strategy.

Conceptually:

```text
git pull
   |
   +---- git fetch
   |
   +---- Integration
```

Integration may use merge or rebase depending on configuration and command options.

## 15.3 Git Push

```bash
git push origin main
```

Push sends local commits and updates the remote branch when permitted.

### Comparison

| Command | Purpose |
|---|---|
| `git fetch` | Retrieve remote updates |
| `git pull` | Retrieve and integrate remote updates |
| `git push` | Publish local commits to remote |

💡 For important branches, fetching and reviewing remote changes before integration is often a good practice.

---

# 🔐 16. SSH Authentication with GitHub

GitHub supports authentication using SSH keys.

SSH allows you to authenticate without entering your account password for every Git operation.

## 16.1 Generate an SSH Key

On Linux:

```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```

Follow the prompts.

The default key files are commonly:

```text
~/.ssh/id_ed25519
~/.ssh/id_ed25519.pub
```

The private key must remain private.

## 16.2 Start the SSH Agent

For a typical Linux environment:

```bash
eval "$(ssh-agent -s)"
```

Add your key:

```bash
ssh-add ~/.ssh/id_ed25519
```

Fish users can use:

```fish
eval (ssh-agent -c)
ssh-add ~/.ssh/id_ed25519
```

## 16.3 Display Public Key

```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the public key.

Never share the private key:

```text
id_ed25519
```

## 16.4 Add the Key to GitHub

Open GitHub settings and navigate to SSH and GPG keys.

Add the public key.

## 16.5 Test Connection

```bash
ssh -T git@github.com
```

A successful authentication response confirms that GitHub recognizes the SSH key.

## 16.6 SSH vs HTTPS

| Feature | SSH | HTTPS |
|---|---|---|
| Authentication | SSH key | Credential or token-based authentication |
| Setup | Key configuration | Credential configuration |
| Common use | Developer workflows | Developer and automated workflows |
| Security | Strong when properly configured | Strong when properly configured |

Both are valid.

---

# 🌳 17. GitHub Repository Structure

GitHub provides more than repository storage.

A typical project may contain:

```text
my-project/
│
├── src/
├── tests/
├── docs/
│
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── .gitignore
│
└── .github/
    ├── workflows/
    ├── ISSUE_TEMPLATE/
    └── pull_request_template.md
```

## 17.1 README.md

The README introduces the project.

It commonly explains:

- Project purpose.
- Features.
- Installation.
- Usage.
- Build instructions.
- Contribution information.

## 17.2 LICENSE

The license defines the legal permissions and conditions for using, modifying and distributing the project.

Examples:

- MIT.
- Apache-2.0.
- GPL-3.0.

Never assume that a repository is open-source merely because its code is publicly visible.

Check its license.

## 17.3 CONTRIBUTING.md

This file explains how contributors should participate.

It may include:

- Development setup.
- Branch naming.
- Coding style.
- Testing requirements.
- Commit conventions.
- Pull Request expectations.

## 17.4 CODE_OF_CONDUCT.md

Defines expected community behavior.

## 17.5 `.github/`

Contains GitHub-specific configuration and automation.

---

# 🍴 18. Forks and Cloning

These are different operations.

## 18.1 What Is a Fork?

A fork is a GitHub-hosted copy of another repository under a different account or organization.

It allows contributors to work independently when they do not have direct write access to the original repository.

Conceptually:

```text
        Original Repository
                |
                v
          Contributor Fork
                |
                v
          Local Clone
```

## 18.2 What Is Cloning?

Cloning creates a local repository from a remote repository.

Example:

```bash
git clone https://github.com/owner/project.git
```

This downloads the repository and its available history.

## 18.3 Fork and Clone Workflow

1. Open the original repository on GitHub.
2. Fork it.
3. Clone your fork.
4. Create a feature branch.
5. Make changes.
6. Commit your work.
7. Push your branch.
8. Create a Pull Request.

## 18.4 Example

```bash
git clone git@github.com:your-username/project.git
cd project
```

Create a branch:

```bash
git switch -c fix-input-validation
```

After making changes:

```bash
git add .
git commit -m "Fix input validation"
git push -u origin fix-input-validation
```

You can now create a Pull Request from your fork.

---

# 🔄 19. Upstream Repositories

When working through a fork, you usually need to synchronize your fork with the original repository.

The original repository is commonly named `upstream`.

## 19.1 Add Upstream

```bash
git remote add upstream https://github.com/original-owner/project.git
```

Inspect:

```bash
git remote -v
```

You may see:

```text
origin    your-fork
upstream  original-project
```

## 19.2 Fetch Upstream

```bash
git fetch upstream
```

## 19.3 Update Your Local Main Branch

```bash
git switch main
git merge upstream/main
```

Or, if appropriate for your workflow:

```bash
git rebase upstream/main
```

## 19.4 Push Updated Main to Your Fork

```bash
git push origin main
```

### Important

Do not blindly merge or rebase.

Check:

- Whether your local main contains personal commits.
- Whether the repository has contribution rules.
- Whether your branch is shared.
- Whether history rewriting is appropriate.

---

# 🔍 20. Pull Requests and Code Review

## 20.1 What Is a Pull Request?

A Pull Request (PR) is a collaboration mechanism used to propose changes from one branch or repository into another.

It allows maintainers to review modifications before integration.

## 20.2 Typical Pull Request Workflow

```text
       Original Repository
                |
                v
             Fork
                |
                v
          Feature Branch
                |
                v
           Code Changes
                |
                v
             Commit
                |
                v
              Push
                |
                v
          Pull Request
                |
                v
           Code Review
                |
         +------+------+
         |             |
         v             v
      Approved      Changes
         |          Requested
         v             |
       Merge <---------+
```

## 20.3 What Happens During Code Review?

Maintainers may inspect:

- Correctness.
- Readability.
- Architecture.
- Security.
- Performance.
- Test coverage.
- Documentation.
- Compatibility.

## 20.4 Common Review States

| State | Meaning |
|---|---|
| Approved | Reviewer approves the changes |
| Changes requested | Modifications are required |
| Commented | Reviewer provides feedback |
| Pending | Review is not complete |

## 20.5 Responding to Review Feedback

A professional response should:

1. Understand the comment.
2. Ask for clarification if necessary.
3. Update the code.
4. Add or modify tests.
5. Push additional commits.
6. Explain the correction.

Do not take technical feedback personally.

Code review improves software quality and engineering judgment.

---

# 🏷️ 21. Git Tags and Releases

## 21.1 What Is a Tag?

A tag is a reference that identifies a particular commit.

Tags are commonly used to mark releases.

Example:

```text
v1.0.0
v1.1.0
v2.0.0
```

## 21.2 Create a Lightweight Tag

```bash
git tag v1.0.0
```

## 21.3 Create an Annotated Tag

```bash
git tag -a v1.0.0 -m "First stable release"
```

Annotated tags store additional metadata.

## 21.4 List Tags

```bash
git tag
```

## 21.5 Push Tags

```bash
git push origin v1.0.0
```

Push all local tags:

```bash
git push origin --tags
```

## 21.6 Inspect a Tag

```bash
git show v1.0.0
```

Tags are useful for release management and historical reference.

---

# 🧰 22. Undoing and Recovering Changes

Git provides multiple ways to undo changes.

But these commands have different effects.

Understand them before using them.

## 22.1 Discard Unstaged Changes

```bash
git restore main.c
```

This restores the file from the index, discarding its unstaged modifications.

⚠️ The discarded modifications may be difficult or impossible to recover.

## 22.2 Unstage a File

```bash
git restore --staged main.c
```

This removes the file from the staging area without discarding its working-directory changes.

## 22.3 Amend the Last Commit

```bash
git commit --amend
```

This modifies the most recent commit.

You can also update the message:

```bash
git commit --amend -m "Improve input validation"
```

Amending changes the commit identity.

Avoid amending commits that have already been shared unless the history rewrite is coordinated.

## 22.4 Revert a Commit

```bash
git revert COMMIT_ID
```

Revert creates a new commit that reverses the changes introduced by the selected commit.

This is often safer for shared history.

## 22.5 Reset

Git reset moves the current branch reference and can update the staging area and working directory depending on the selected mode.

### Soft Reset

```bash
git reset --soft HEAD~1
```

Moves the branch back one commit while keeping the changes staged.

### Mixed Reset

```bash
git reset --mixed HEAD~1
```

Moves the branch back and leaves the changes in the working directory unstaged.

### Hard Reset

```bash
git reset --hard HEAD~1
```

Moves the branch back and resets the index and working directory.

⚠️ `--hard` can permanently discard uncommitted work.

## 22.6 Reset vs Revert

| Command | Effect |
|---|---|
| `reset` | Moves the current branch reference |
| `revert` | Creates a new commit that reverses an earlier commit |
| `restore` | Restores file content in the working directory or index |

For shared branches, prefer `revert` when you need to undo an already published commit.

---

# 🧭 23. Git Stash

Sometimes you need to switch branches while keeping unfinished work.

Git stash temporarily stores changes.

## 23.1 Save Changes

```bash
git stash
```

## 23.2 Save with a Message

```bash
git stash push -m "Work in progress on login feature"
```

## 23.3 List Stashes

```bash
git stash list
```

## 23.4 Apply Latest Stash

```bash
git stash apply
```

## 23.5 Apply and Remove Latest Stash

```bash
git stash pop
```

## 23.6 Delete a Stash

```bash
git stash drop stash@{0}
```

Stash is useful for temporary work, but it should not replace proper commits for important long-term changes.

---

# 🔬 24. Git Internals — How Git Stores Data

Understanding Git internals helps explain why Git is efficient and reliable.

Git uses objects to store repository data.

Important object types:

1. Blob.
2. Tree.
3. Commit.
4. Tag.

## 24.1 Blob Object

A blob stores file content.

It does not store the filename itself.

## 24.2 Tree Object

A tree object represents directory structure and references blobs or other trees.

## 24.3 Commit Object

A commit object references:

- A tree.
- Parent commit or commits.
- Author information.
- Committer information.
- Commit message.

## 24.4 Tag Object

An annotated tag object stores tag metadata and references another Git object.

## 24.5 Simplified Architecture

```text
             Commit Object
                   |
                   v
               Tree Object
              /          \
             v            v
        Blob Object    Tree Object
                           |
                           v
                       Blob Object
```

## 24.6 Inspect Git Objects

List objects:

```bash
git cat-file --batch-all-objects --batch-check
```

Inspect an object:

```bash
git cat-file -p OBJECT_ID
```

The exact object identifier must be provided.

## 24.7 Why Is Git Content-Addressed?

Git identifies objects using hashes derived from their content and object metadata.

This allows Git to identify stored objects and detect content changes.

Modern Git supports SHA-1 repositories and also supports SHA-256 repository formats.

Do not assume every Git repository uses the same object hash algorithm.

---

# 🔄 25. Git Workflows Used by Development Teams

Different teams use different branch-management strategies.

## 25.1 Feature Branch Workflow

Developers create a branch for each feature or bug fix.

```text
main
 |
 +---- feature-login
 |
 +---- fix-validation
 |
 +---- feature-dashboard
```

Suitable for:

- Small teams.
- Open-source contributions.
- Feature isolation.

## 25.2 GitHub Flow

A simplified GitHub Flow:

1. Create a branch.
2. Make changes.
3. Commit.
4. Push.
5. Open a Pull Request.
6. Review and discuss.
7. Merge.
8. Deploy or release.

## 25.3 Git Flow

Git Flow is a more structured branching model.

It commonly includes:

- `main`
- `develop`
- `feature/*`
- `release/*`
- `hotfix/*`

It can be useful for projects with formal release cycles, although not every team needs this level of branching complexity.

## 25.4 Trunk-Based Development

Developers integrate small changes frequently into a shared mainline branch.

Feature flags and automated testing may be used to manage incomplete functionality.

### Comparison

| Workflow | Characteristics |
|---|---|
| Feature Branch | Separate branches for work |
| GitHub Flow | PR-oriented collaboration |
| Git Flow | Structured release branches |
| Trunk-Based | Frequent integration into mainline |

---

# 🤖 26. GitHub Actions and CI

GitHub Actions automates workflows associated with GitHub repositories.

It can:

- Build applications.
- Run tests.
- Perform linting.
- Check formatting.
- Package artifacts.
- Deploy applications.

## 26.1 Workflow Location

```text
.github/workflows/
```

## 26.2 Example C Workflow

Create:

```text
.github/workflows/ci.yml
```

Content:

```yaml
name: C Project CI

on:
  push:
  pull_request:

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Install GCC
        run: |
          sudo apt-get update
          sudo apt-get install -y gcc

      - name: Compile
        run: |
          gcc -Wall -Wextra main.c -o app

      - name: Run
        run: |
          ./app
```

## 26.3 What Happens?

1. A developer pushes code or opens a Pull Request.
2. GitHub starts the workflow.
3. The repository is checked out.
4. GCC is installed.
5. The program is compiled.
6. The executable is run.
7. The workflow reports success or failure.

For production workflows, verify third-party actions and pin them to trusted commit SHAs where appropriate.

## 26.4 Why Is CI Important?

CI detects problems early.

It helps maintain:

- Build correctness.
- Test reliability.
- Code quality.
- Integration stability.

---

# 🏢 27. Hypothetical Industry Reality Check

## Scenario: Your Open-Source Pull Request Introduces a Regression

**Context:** You contribute a bug fix to a C++ open-source project.

Your local tests pass.

You push the branch and open a Pull Request.

However, CI fails, and a maintainer reports that another feature is now broken.

### 🔎 Step 1 — Inspect the Failure

You examine:

- CI logs.
- Failing test names.
- Changed files.
- Commit history.
- Pull Request comments.

You avoid immediately force-pushing unrelated changes.

### 🧠 Step 2 — Identify the Root Cause

You discover that your change modified a shared utility function.

Another component depended on the original behavior.

Your local test suite did not cover that use case.

### 🛠️ Step 3 — Correct the Implementation

You:

1. Review the function's callers.
2. Understand its expected behavior.
3. Add a regression test.
4. Correct the implementation.
5. Run the relevant test suite.

### ⚙️ Step 4 — Update the Pull Request

```bash
git add src/utility.cpp tests/test_utility.cpp

git commit -m "Fix utility behavior and add regression test"

git push
```

The existing Pull Request is updated automatically when the same branch is pushed.

### 🧪 Step 5 — Validate

Check:

- New tests.
- Existing tests.
- CI results.
- Reviewer feedback.
- Compatibility with dependent components.

### ⚖️ Step 6 — Engineering Trade-offs

| Decision | Benefit | Risk |
|---|---|---|
| Minimal fix | Smaller change surface | May not address wider design problems |
| Broader refactoring | Can improve architecture | Larger regression risk |
| Add regression test | Prevents repeated failure | Requires maintaining test coverage |
| Force-push rewritten history | Cleaner branch history | Can disrupt review or collaborators |

### 🚀 Career Connection

This workflow is common in:

- Linux kernel contributions.
- Android open-source development.
- AOSP projects.
- Developer tooling.
- Open-source C/C++ libraries.
- GSoC contributions.

**Engineering lesson:** A successful local build does not guarantee that a change is safe for the entire project. Review, tests and CI are essential parts of contribution quality.

---

# 🧪 28. Practical Lab — Complete Git Collaboration Workflow

Now perform a complete local collaboration simulation.

You do not need a remote GitHub repository for the first part.

## Step 1 — Create a Repository

```bash
mkdir git-workflow-lab
cd git-workflow-lab

git init
```

## Step 2 — Create a File

`main.c`

```c
#include <stdio.h>

int main() {
    printf("Version 1\n");
    return 0;
}
```

## Step 3 — Commit

```bash
git add main.c
git commit -m "Add initial C program"
```

## Step 4 — Create a Feature Branch

```bash
git switch -c feature-calculation
```

## Step 5 — Modify the Program

```c
#include <stdio.h>

int main() {
    int a = 10;
    int b = 20;

    printf("Result: %d\n", a + b);

    return 0;
}
```

## Step 6 — Commit the Feature

```bash
git add main.c
git commit -m "Add calculation functionality"
```

## Step 7 — Switch to Main

```bash
git switch main
```

## Step 8 — Inspect History

```bash
git log --oneline --graph --all
```

You should see the feature branch history.

## Step 9 — Merge Feature

```bash
git merge feature-calculation
```

## Step 10 — Inspect Final Code

```bash
cat main.c
```

## Step 11 — Build

```bash
gcc -Wall -Wextra main.c -o app
```

## Step 12 — Run

```bash
./app
```

Expected output:

```text
Result: 30
```

## Step 13 — Inspect History Again

```bash
git log --oneline --graph --all
```

You have now completed a basic feature-branch workflow.

---

# 🧠 29. Professional Git Command Reference

| Command | Purpose |
|---|---|
| `git init` | Initialize repository |
| `git clone` | Clone remote repository |
| `git status` | Inspect repository status |
| `git add` | Stage changes |
| `git commit` | Create commit |
| `git log` | Inspect history |
| `git show` | Inspect commit |
| `git diff` | Compare changes |
| `git branch` | Manage branches |
| `git switch` | Switch branches |
| `git merge` | Merge branches |
| `git rebase` | Replay commits |
| `git fetch` | Fetch remote updates |
| `git pull` | Fetch and integrate |
| `git push` | Push commits |
| `git stash` | Temporarily store changes |
| `git restore` | Restore files |
| `git reset` | Move branch/index state |
| `git revert` | Reverse a commit |
| `git tag` | Manage tags |
| `git remote` | Manage remotes |
| `git cherry-pick` | Apply a selected commit |
| `git reflog` | Inspect local reference movements |

---

# 🧭 30. Additional Git Skills

## 30.1 Git Cherry-Pick

Cherry-pick applies the changes introduced by a selected commit onto the current branch.

Example:

```bash
git cherry-pick COMMIT_ID
```

Useful when you need one particular fix without merging an entire branch.

## 30.2 Git Reflog

Reflog records updates to local Git references.

Command:

```bash
git reflog
```

It can help recover from some accidental branch movements and resets.

Example:

```bash
git reset --hard HEAD@{1}
```

Use reflog entries carefully. Confirm the target before resetting.

## 30.3 Git Blame

Shows which commit last modified each line of a file.

```bash
git blame main.c
```

Useful for understanding historical code changes.

## 30.4 Git Bisect

Git bisect helps identify the commit that introduced a bug using binary search.

Start:

```bash
git bisect start
```

Mark the current commit as bad:

```bash
git bisect bad
```

Mark a known-good commit:

```bash
git bisect good COMMIT_ID
```

Git checks out candidate commits.

Test each candidate and report:

```bash
git bisect good
```

or:

```bash
git bisect bad
```

When finished:

```bash
git bisect reset
```

This is particularly useful in large repositories with long histories.

---

# 📝 31. AKTU Examination Preparation

## Important Short Questions

**Q1. Define version control.**

Version control is a system that records changes to files over time and allows developers to track, compare and restore different versions.

**Q2. What is Git?**

Git is a distributed version control system used to manage source-code history and support collaborative development.

**Q3. What is a Git repository?**

A Git repository is a data structure that stores project history, commits, references and related metadata.

**Q4. What is a branch?**

A branch is a movable reference to a commit that allows independent development.

**Q5. What is a commit?**

A commit records a snapshot of the project and includes metadata such as author, message and parent references.

**Q6. What is a merge conflict?**

A merge conflict occurs when Git cannot automatically combine competing changes.

**Q7. What is a Pull Request?**

A Pull Request is a mechanism for proposing and reviewing changes before integrating them into another branch.

**Q8. What is a remote repository?**

A remote repository is another Git repository used to exchange commits and project history.

## Important Long-Answer Questions

1. Explain version control and its types.
2. Describe Git architecture with a diagram.
3. Explain working directory, staging area and repository.
4. Explain the Git branching mechanism.
5. Differentiate merge and rebase.
6. Explain merge-conflict resolution.
7. Describe the GitHub fork-and-pull workflow.
8. Explain Git fetch, pull and push.
9. Explain Git reset, restore and revert.
10. Discuss GitHub Actions and Continuous Integration.

## Interview Questions

1. What is the difference between Git and GitHub?
2. What is the staging area?
3. What happens when you execute `git commit`?
4. What is a detached HEAD?
5. What is the difference between fetch and pull?
6. What is the difference between merge and rebase?
7. Why should shared history not be casually rewritten?
8. How do you resolve merge conflicts?
9. What is the purpose of `git reflog`?
10. How does `git bisect` help identify regressions?
11. What is the difference between a fork and a clone?
12. Why are Pull Requests important in open-source development?

---

# 🧩 32. Engineering Challenges

## Challenge 1 — Git Fundamentals

Create a repository.

Requirements:

- Initialize Git.
- Add three files.
- Create three commits.
- Inspect commit history.
- Compare changes using `git diff`.

## Challenge 2 — Branching

Create:

```text
main
feature-login
feature-dashboard
```

Make independent commits on both feature branches.

Merge both branches into main.

## Challenge 3 — Merge Conflict

Modify the same line differently in two branches.

Create a merge conflict.

Resolve it manually.

Record the resolution process.

## Challenge 4 — Recovery

Experiment with:

- `git restore`.
- `git revert`.
- `git reset --soft`.
- `git stash`.
- `git reflog`.

Use a disposable repository so that important work is not accidentally lost.

## Challenge 5 — Open-Source Contribution

Choose an open-source repository.

Study:

- README.
- License.
- CONTRIBUTING.md.
- Branch structure.
- Issue discussions.
- Pull Request conventions.
- CI workflows.

Do not submit random changes just to create a contribution.

Understand the project first.

## Challenge 6 — Professional Commit History

Create a small project with at least five meaningful commits.

Each commit should represent one logical change.

Example:

```text
Add project structure
Implement calculator functions
Add input validation
Add unit tests
Document build instructions
```

---

# 🎯 33. Interactive Knowledge Check

Try solving these without looking at previous sections.

### Challenge 1 🤔

Which command moves changes from the working directory into the staging area?

A. `git commit`  
B. `git add`  
C. `git push`  
D. `git merge`

### Challenge 2 🧠

What is the main purpose of a branch?

A. Delete project history.  
B. Support independent development.  
C. Replace the compiler.  
D. Install dependencies.

### Challenge 3 🔍

Which command retrieves remote updates without automatically integrating them into the current branch?

A. `git fetch`  
B. `git push`  
C. `git commit`  
D. `git reset`

### Challenge 4 ⚙️

What does `git revert` generally do?

A. Deletes the entire repository.  
B. Creates a new commit that reverses an earlier commit.  
C. Removes all branches.  
D. Deletes the remote repository.

### Challenge 5 🌿

Which Git command helps identify the commit that introduced a bug through binary search?

A. `git stash`  
B. `git bisect`  
C. `git clone`  
D. `git tag`

### Challenge 6 🐛

Your Pull Request passes locally but fails in CI.

What should you investigate first?

A. Immediately close the repository.  
B. Review CI logs, toolchain differences and failing tests.  
C. Delete all commit history.  
D. Disable every test.

---

# 📚 34. Important Terminology

| Term | Meaning |
|---|---|
| Version Control | Tracking changes over time |
| Git | Distributed version control system |
| GitHub | Git hosting and collaboration platform |
| Repository | Project history and metadata |
| Commit | Recorded project snapshot |
| Branch | Movable reference to a commit |
| Staging Area | Prepared changes for a commit |
| Merge | Integration of branch histories |
| Rebase | Replaying commits onto a different base |
| Merge Conflict | Changes Git cannot automatically combine |
| Remote | Another Git repository |
| Fork | Independent hosted copy of a repository |
| Clone | Local copy of a repository |
| Pull Request | Proposed change for review |
| Upstream | Original or designated source repository |
| Tag | Reference identifying a commit |
| Stash | Temporary storage for changes |
| Reflog | Record of local reference movements |
| Cherry-Pick | Applying a selected commit |
| Bisect | Binary-search-based regression investigation |
| CI | Continuous Integration |
| Code Review | Technical review of proposed changes |

---

# 🛤️ 35. Career Connection — Open Source & GSoC

Git is not merely a tool you need to learn for college projects.

It is part of your professional engineering workflow.

### 🌍 Open-Source Projects

You will use Git to:

- Clone repositories.
- Understand project history.
- Create feature branches.
- Submit fixes.
- Review other contributions.

### 🐧 Linux Kernel

Linux development uses Git extensively for source-code management and collaboration.

Understanding commits, branches and review workflows is essential.

### 📱 Android & AOSP

Android platform development involves large repositories and structured contribution workflows.

Git knowledge helps you navigate changes and understand project history.

### 🎓 Google Summer of Code

For GSoC preparation, Git skills are important because you will need to:

- Study organization repositories.
- Understand existing code.
- Create meaningful commits.
- Communicate changes.
- Submit patches or Pull Requests.
- Respond to mentor feedback.
- Maintain a clean contribution history.

### 🚀 Professional Engineering

A developer who writes code but cannot manage changes, collaborate or review history will struggle in a team environment.

Git is part of the foundation of professional software engineering.

---

# 🏁 36. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Explain version control.
- [ ] Differentiate local, centralized and distributed VCS.
- [ ] Explain Git and GitHub.
- [ ] Install and configure Git.
- [ ] Understand Git architecture.
- [ ] Use working directory, staging area and repository.
- [ ] Create meaningful commits.
- [ ] Inspect changes using `git diff`.
- [ ] Create and manage branches.
- [ ] Understand merge and rebase.
- [ ] Resolve merge conflicts.
- [ ] Configure remote repositories.
- [ ] Use fetch, pull and push.
- [ ] Understand SSH authentication.
- [ ] Fork and clone repositories.
- [ ] Configure upstream remotes.
- [ ] Create and review Pull Requests.
- [ ] Understand tags and releases.
- [ ] Recover from common mistakes.
- [ ] Use stash and reflog.
- [ ] Understand Git internals.
- [ ] Explain GitHub Actions and CI.
- [ ] Follow professional contribution practices.

---

# 🎓 Final Engineering Takeaway

A beginner uses Git to upload code.

A developing engineer uses branches, commits, merges and Pull Requests to manage collaborative development.

An advanced engineer understands repository history, branching strategies, conflict resolution, regression investigation and automated integration workflows.

**Git is not simply a tool for storing your code. It is a system for managing the evolution of software and coordinating engineering work across people, projects and time.** 🚀
