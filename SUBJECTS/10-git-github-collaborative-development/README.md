# Git, GitHub & Collaborative Development

> **A time machine for code. Unlike actual time machines, it still has
> merge conflicts. 🕰️**

## 🌷 What is this subject, and why should I care?

Git tracks changes and enables safe collaboration. GitHub adds hosting,
review, issue tracking, automation and community workflows.

## 🧭 Prerequisites

Basic command-line use and a folder containing files.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Repository and snapshots

Understand working tree, staging area, commits, object history, HEAD and
repository metadata. Learn that a commit records a snapshot and its
parent relationship.

### 2. Branching and merging

Create branches, merge changes, resolve conflicts and understand
fast-forward versus three-way merges. Use branches to isolate work.

### 3. Rebase and history hygiene

Understand rebase, cherry-pick, revert and reset. Learn which operations
rewrite history and why shared history needs care.

### 4. Remote collaboration

Work with remotes, fetch, pull and push. Understand upstream branches,
forks and pull requests.

### 5. Code review and issues

Write reproducible issues, small pull requests, clear commit messages
and respectful review comments. Respond to feedback with focused
changes.

### 6. Tags, releases and automation

Use tags and releases; introduce GitHub Actions for linting, tests and
build checks. Protect important branches with review and CI rules.

### 7. Open-source workflow

Read contribution guides, licences, code of conduct and issue labels.
Discuss changes before large contributions and follow maintainer
conventions.

## 👀 Concept visualisation

``` text
Edit files --> git add --> git commit --> git push
    ^             |           |              |
 working tree   staging    local history   remote repo
```

## 🏙️ Practical applications

-   Teams collaborate without emailing source-code archives.
-   Pull requests provide review and discussion before merging.
-   CI checks catch errors before changes reach the main branch.

## 🧪 Practical labs

-   [ ] Create a repository and make several meaningful commits.
-   [ ] Practise a merge conflict in two branches.
-   [ ] Fork a public project and submit a documentation fix.
-   [ ] Create a workflow that runs tests on pull requests.

## 🧩 Problems and exercises

-   [ ] Recover a file from an earlier commit.
-   [ ] Undo a bad commit safely without rewriting shared history.
-   [ ] Resolve a conflict while preserving both intended changes.
-   [ ] Explain the difference between fetch, pull, merge and rebase.

## 🧠 Engineering case study

Two developers edit the same API module. Design a branch and review
workflow that keeps changes small, resolves conflicts safely and runs
automated tests before merging.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://git-scm.com/book/en/v2
-   https://docs.github.com/
-   https://learngitbranching.js.org/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
