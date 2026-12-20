# Module 03 — Open-Source Contribution, Pull Requests, Code Review and Independent Engineering Research 🌍

**Subject:** Database Management Systems & Database Engineering  
**Technology:** PostgreSQL  
**Tier:** A — Deep Engineering  
**Mastery Level:** L6 — Innovate  
**Module:** 03 of 03  
**Filename:** `03-open-source-contribution-pull-requests-code-review-and-independent-engineering-research.md`

---

# 1. Welcome to the Open-Source Engineering World! 🌎

Imagine that you have learned how to repair a machine.

You understand its internal components, can identify defects, reproduce problems, write tests and develop corrections.

But there is one more question:

**How do you contribute your improvement to the people who build and maintain that machine?**

That is the world of open-source contribution.

Consider PostgreSQL.

Millions of developers and organisations depend on it, but no single developer can independently maintain every subsystem, test every platform and investigate every possible defect.

The project depends on collaboration.

```text
              YOU
               │
               ▼
       Learn the codebase
               │
               ▼
       Investigate a problem
               │
               ▼
       Develop an improvement
               │
               ▼
       Submit a contribution
               │
               ▼
       Maintainers review it
               │
               ▼
       Discussion and revision
               │
               ▼
       Accepted / revised / declined
```

This is professional open-source engineering.

And yes, your first contribution might be a documentation correction rather than a complicated C implementation.

That is completely fine. 😎

---

# 2. What Is Open-Source Software? 🧠

Software normally consists of instructions written by developers.

These instructions are called source code.

For example:

```c
#include <stdio.h>

int main(void)
{
    printf("Hello, PostgreSQL world!\n");
    return 0;
}
```

In open-source software, the source code is made available under a licence that grants specified rights to use, study, modify and redistribute it.

The exact permissions and obligations depend on the licence.

## 2.1 Open source does not simply mean free software

Consider three different ideas:

| Concept | Meaning |
|---|---|
| Source available | Source code can be inspected under the applicable terms |
| Open source | The licence satisfies the recognised open-source criteria |
| Free of charge | No purchase price is charged for a particular offering |

These concepts are related but not identical.

A product can be free of charge without being open source.

Open-source software can also be sold commercially.

## 2.2 Why do developers contribute?

People contribute because they want to:

- Fix problems.
- Improve software quality.
- Learn engineering.
- Help a community.
- Develop professional skills.
- Improve tools they depend on.
- Conduct technical research.
- Build a credible public portfolio.

For you, open-source contribution is especially valuable because it connects theoretical CSE knowledge with real software engineering.

---

# 3. Understanding an Open-Source Project as a City 🏙️

Imagine PostgreSQL as a large city.

It has:

| City component | Software equivalent |
|---|---|
| Roads | APIs and interfaces |
| Buildings | Modules and subsystems |
| Electricity | Infrastructure and runtime services |
| City rules | Coding conventions and contribution policies |
| Engineers | Developers and contributors |
| City administration | Project governance and maintainers |
| Inspection department | Testing and code review |
| Construction proposals | Patches and pull requests |

You cannot randomly destroy a road because you believe a new road would look better.

You need to understand the existing system, explain the problem, propose a change and let the responsible people evaluate it.

That is why contribution guidelines matter.

---

# 4. Understanding the PostgreSQL Project 🌐

PostgreSQL is a mature open-source relational database system.

Its development involves many technical areas:

- SQL processing.
- Query planning.
- Execution.
- Storage.
- Transactions.
- Memory management.
- Replication.
- Recovery.
- Extensions.
- Testing.
- Documentation.
- Platform compatibility.

Important project resources include:

**Official PostgreSQL website**

https://www.postgresql.org/

**Official PostgreSQL source repository**

https://git.postgresql.org/git/postgresql.git

**GitHub source mirror**

https://github.com/postgres/postgres

**PostgreSQL documentation**

https://www.postgresql.org/docs/

The official Git repository and project mailing lists are important parts of the development workflow.

GitHub is useful for browsing the source mirror, but do not assume that every GitHub workflow is the project's official contribution or review mechanism.

Always follow the project's current instructions.

---

# 5. Who Does What in an Open-Source Project? 👥

A large project needs different responsibilities.

Let's understand the people involved.

## 5.1 Contributors

Contributors propose improvements.

They may:

- Report defects.
- Write documentation.
- Submit tests.
- Fix bugs.
- Improve performance.
- Review existing work.
- Investigate new ideas.

You can become a contributor without being an expert in every subsystem.

## 5.2 Reviewers

Reviewers examine proposed changes.

They ask questions such as:

- Is the implementation correct?
- Is the approach maintainable?
- Are edge cases covered?
- Is the patch too complicated?
- Does it introduce regressions?
- Does it follow project conventions?

## 5.3 Maintainers

Maintainers help preserve project quality and direction.

Their responsibilities may include:

- Reviewing changes.
- Coordinating development.
- Maintaining subsystems.
- Resolving technical disagreements.
- Managing releases and project processes.

The exact responsibilities depend on the project.

## 5.4 Users and testers

Users provide practical feedback.

They may discover problems that developers did not encounter during development.

A database engine is tested under many different workloads and environments.

That makes user feedback valuable.

### Collaboration structure

```text
                 PROJECT
                    │
       ┌────────────┼────────────┐
       ▼            ▼            ▼
  Contributors   Reviewers    Maintainers
       │            │            │
       └────────────┼────────────┘
                    │
                    ▼
              Better Software
```

---

# 6. The Contribution Ladder — Start Small, Grow Strong 🪜

Many beginners make one mistake.

They think their first open-source contribution must be a major algorithmic improvement.

Not true.

A good contribution journey has stages.

| Stage | Contribution | Skills developed |
|---|---|---|
| 1 | Documentation correction | Reading and technical communication |
| 2 | Reproduction report | Problem analysis |
| 3 | Test improvement | Testing and verification |
| 4 | Small bug fix | Debugging and implementation |
| 5 | Performance investigation | Benchmarking |
| 6 | Subsystem improvement | Architecture understanding |
| 7 | Independent research | Engineering innovation |

The ladder is not a strict rule.

You can enter at a level appropriate to your knowledge and the project's needs.

## 6.1 Why documentation contributions matter

Suppose a documentation example contains an incorrect command.

A user follows it and encounters a problem.

Correcting the example may help thousands of future users.

A documentation contribution still requires:

- Understanding the intended behaviour.
- Checking technical accuracy.
- Following project conventions.
- Explaining the correction.

It is real engineering work.

---

# 7. Finding a Good First Contribution 🔍

Finding a contribution is itself an engineering task.

You should not randomly search for something to modify.

Start by understanding the project.

## Step 1 — Explore the repository

```bash
git clone https://git.postgresql.org/git/postgresql.git
```

Enter the repository:

```bash
cd postgresql
```

Inspect the current state:

```bash
git status
```

Inspect recent commits:

```bash
git log --oneline -20
```

Inspect top-level directories:

```bash
ls
```

## Step 2 — Explore documentation

Look for:

- Development instructions.
- Testing instructions.
- Coding conventions.
- Contribution guidelines.
- Mailing-list information.
- Patch submission procedures.

Do not assume that every project uses the same process.

## Step 3 — Understand the problem

Before modifying code, establish:

1. What is the problem?
2. Can it be reproduced?
3. Is the behaviour actually incorrect?
4. Has the issue already been reported?
5. Is someone already working on it?
6. Is the proposed change within your current ability?

## Step 4 — Select a suitable task

Good early tasks include:

- Reproducing a documented issue.
- Improving an inaccurate example.
- Adding a missing test for an established behaviour.
- Correcting a small, well-understood defect.
- Investigating a performance difference.

Avoid taking ownership of a complex subsystem defect without understanding its impact.

---

# 8. Contribution Opportunity Matrix 🎯

Use this matrix when evaluating possible work.

| Factor | Beginner-friendly opportunity | Difficult opportunity |
|---|---|---|
| Scope | One focused issue | Multiple subsystems |
| Reproduction | Reliable | Difficult to reproduce |
| Documentation | Clear expected behaviour | Ambiguous behaviour |
| Tests | Existing test pattern | New testing architecture required |
| Dependencies | Few dependencies | Complex infrastructure |
| Risk | Limited impact | Potential data-integrity impact |
| Review | Easy to explain | Requires deep architectural discussion |

A good first task is usually narrow, reproducible and supported by existing project conventions.

---

# 9. Understanding Git, Forks, Branches and Remotes 🌿

Before contributing, understand the basic Git workflow.

Imagine the original project is a central workshop.

You want to experiment without directly changing its original materials.

A fork or personal repository gives you an independent copy where supported by the project's hosting workflow.

A branch creates an isolated line of development.

## 9.1 Repository

A repository stores project files and their version history.

## 9.2 Remote

A remote is a named reference to another Git repository.

Common names include:

- `origin`
- `upstream`

Their meaning depends on how your local repository was configured.

## 9.3 Branch

A branch represents a line of development.

Example:

```bash
git switch -c docs/improve-example
```

## 9.4 Commit

A commit records a change in the repository history.

Example:

```bash
git add doc/src/sgml/
```

```bash
git commit -m "Clarify a documentation example"
```

The file path is illustrative; use the actual path for your change.

### Visual model

```text
          UPSTREAM PROJECT
                 │
                 ▼
             CLONE/FORK
                 │
                 ▼
          LOCAL DEVELOPMENT
                 │
                 ▼
           CREATE BRANCH
                 │
                 ▼
            MAKE CHANGE
                 │
                 ▼
              COMMIT
                 │
                 ▼
          SUBMIT CONTRIBUTION
```

---

# 10. Keeping Your Development Branch Healthy 🔄

Large projects continue changing while you work.

Your local branch may become outdated.

Before submitting a contribution, understand the relationship between your branch and the current upstream development history.

Inspect remotes:

```bash
git remote -v
```

Fetch updates:

```bash
git fetch upstream
```

Inspect branches:

```bash
git branch -a
```

Review changes before integrating them:

```bash
git log --oneline --graph --decorate --all -20
```

Rebase or merge only after understanding the project's workflow and your branch state.

Do not force-push or rewrite shared history without understanding the consequences.

Also remember that PostgreSQL development uses specific branch and release practices.

The correct target branch depends on the type of change and the project's current policy.

---

# 11. What Is a Pull Request or Patch Submission? 📦

A contribution needs a way to be presented for review.

Many projects use pull requests.

A pull request proposes that changes from one branch be integrated into another branch.

Other projects use email-based patch submission or different review systems.

PostgreSQL has a development workflow that includes mailing-list discussion and patch review.

Do not assume that creating a GitHub pull request automatically submits a change through the official PostgreSQL development process.

## 11.1 Anatomy of a contribution

A well-prepared contribution normally includes:

- Problem description.
- Technical background.
- Proposed approach.
- Implementation.
- Tests.
- Validation results.
- Limitations.
- Discussion of relevant alternatives.

## 11.2 Example contribution description

Imagine correcting a documentation example.

A useful description might explain:

```text
Problem:
The example does not clearly explain the required setup.

Change:
Clarify the setup instructions and expected output.

Validation:
Reviewed the surrounding documentation and verified
the example against the relevant PostgreSQL behaviour.

Scope:
Documentation only.
```

The goal is to help reviewers understand what changed and why.

---

# 12. Writing a Professional Contribution Description ✍️

A contribution description should answer four basic questions.

### 1. What is the problem?

Explain the observed issue.

### 2. Why does it matter?

Explain the impact.

### 3. What did you change?

Describe the implementation.

### 4. How did you verify it?

Describe the tests and experiments.

A more complete structure:

```text
Title:

Problem:

Background:

Root Cause:

Proposed Change:

Implementation Details:

Testing:

Performance Impact:

Compatibility Considerations:

Limitations:

Related Discussion:
```

Not every change needs every section.

A one-line documentation correction does not require a research paper.

A complex transaction or storage modification may require much more evidence.

---

# 13. Code Review — The Most Valuable Learning Experience 🤝

Imagine submitting your first patch.

A reviewer replies:

"Why did you change this condition?"

You explain your reasoning.

The reviewer identifies an edge case you missed.

You investigate and improve the patch.

This is not failure.

This is engineering collaboration.

## 13.1 What is code review?

Code review is the systematic examination of proposed source-code changes.

It helps evaluate:

- Correctness.
- Design.
- Maintainability.
- Security.
- Performance.
- Test coverage.
- Compatibility.

## 13.2 How reviewers think

Suppose you submit:

```c
if (count > 0)
{
    process_items();
}
```

A reviewer might ask:

- What happens when count is zero?
- Can count be negative?
- Is count guaranteed to be initialised?
- Is the condition sufficient?
- Is there an existing helper function?
- Does this change preserve existing behaviour?

Reviewers are trying to understand the full consequences of the change.

## 13.3 Review comments are technical feedback

A review comment may request:

- A clearer variable name.
- A smaller implementation.
- An additional test.
- Better error handling.
- A different algorithm.
- Documentation.
- A revised benchmark.

Respond with evidence rather than emotion.

And yes, sometimes a reviewer will find something you missed.

That is why code review exists. 😅

---

# 14. How to Respond to Review Feedback 💬

A professional response should be:

- Respectful.
- Specific.
- Evidence-based.
- Technically clear.

Poor response:

```text
It works on my machine.
```

Better response:

```text
I reproduced the reported condition.

The original implementation did not handle the boundary case.

I have updated the implementation and added a regression test.
The test now passes on the development build.
```

If you disagree with a review comment, explain why.

Provide:

- Documentation.
- Test evidence.
- Benchmark results.
- Relevant source references.
- A clear technical argument.

The objective is not to win an argument.

The objective is to produce better software.

---

# 15. Continuous Integration — The Automated Quality Gate ⚙️

Imagine asking 100 people to test every patch manually.

That would be slow and expensive.

Continuous Integration, or CI, automates parts of the validation process.

A CI system may:

- Build the software.
- Run tests.
- Check formatting.
- Detect compilation problems.
- Execute static analysis.
- Validate supported environments.

A simplified pipeline:

```text
              PATCH
                │
                ▼
          SOURCE CHECKS
                │
                ▼
             BUILD
                │
                ▼
             TESTS
                │
                ▼
        ADDITIONAL VALIDATION
                │
                ▼
          REVIEW RESULTS
                │
          ┌─────┴─────┐
          ▼           ▼
         PASS        FAIL
          │           │
          ▼           ▼
      CONTINUE     INVESTIGATE
```

CI is useful, but passing CI does not guarantee that a patch is correct in every possible environment.

It validates the conditions covered by the configured pipeline.

---

# 16. PostgreSQL Testing and CI Responsibilities 🧪

Your previous module introduced PostgreSQL regression testing.

Now connect it with contribution engineering.

A patch may require:

| Change type | Possible validation |
|---|---|
| Documentation | Documentation build and technical review |
| SQL behaviour | Regression tests |
| Concurrency | Isolation tests |
| Process behaviour | TAP tests |
| C implementation | Build and relevant tests |
| Performance | Controlled benchmarks |
| Platform-specific code | Relevant platform builds |
| Extension behaviour | Extension-specific tests |

The correct test strategy depends on the change.

A small documentation correction does not need a full benchmark suite.

A query planner modification may require extensive regression and performance validation.

---

# 17. Understanding Maintainer Feedback and Project Discussion 🧑‍💻

Open-source development involves discussion.

A technically strong patch may still require revisions.

Reasons include:

- The approach is too complicated.
- The behaviour is already implemented elsewhere.
- The API is not appropriate.
- The test strategy is incomplete.
- The change introduces compatibility problems.
- The proposal does not fit project direction.

A declined patch is not necessarily a judgement of your ability.

Sometimes the problem is real but the proposed solution is unsuitable.

The correct response is to learn from the reasoning and improve your next contribution.

---

# 18. PostgreSQL Contribution Etiquette 📜

When contributing to a mature project:

1. Read the current development instructions.
2. Search for existing discussions.
3. Understand the subsystem.
4. Reproduce defects where possible.
5. Keep patches focused.
6. Add appropriate tests.
7. Explain the reasoning.
8. Respond to review comments.
9. Do not claim tests you did not run.
10. Do not submit speculative changes as confirmed fixes.
11. Respect maintainers and other contributors.
12. Keep personal disagreements separate from technical discussions.

For PostgreSQL, pay particular attention to its official development documentation and mailing-list conventions.

The project has its own practices; follow the current official process rather than copying an unrelated GitHub project's workflow.

---

# 19. Independent Engineering Research — Going Beyond Fixing Bugs 🔬

Now we reach the most interesting part.

An engineer does not only repair existing problems.

An engineer can also ask:

"Can this system work better?"

That question begins research.

## 19.1 What is engineering research?

Engineering research is a structured investigation into a technical question.

Examples:

- Can a particular query workload be executed more efficiently?
- Can a specific memory allocation pattern be improved?
- How does an indexing strategy behave under different data distributions?
- Does a change improve performance without affecting correctness?
- Can an existing subsystem be made easier to maintain?

Research requires evidence.

A strong idea is not enough.

## 19.2 Research workflow

```text
       OBSERVE A PROBLEM
               │
               ▼
       DEFINE RESEARCH QUESTION
               │
               ▼
       STUDY EXISTING WORK
               │
               ▼
       FORM A HYPOTHESIS
               │
               ▼
       DESIGN EXPERIMENT
               │
               ▼
       COLLECT DATA
               │
               ▼
       ANALYSE RESULTS
               │
               ▼
       DRAW A CONCLUSION
               │
               ▼
       PUBLISH FINDINGS
```

## 19.3 Example research question

"How does the performance of a particular PostgreSQL query change when the data distribution becomes highly skewed?"

This is a useful research question because it can be investigated.

You can:

1. Create controlled datasets.
2. Vary the data distribution.
3. Execute the same workload.
4. Record query plans.
5. Measure latency.
6. Compare results.
7. Explain limitations.

You do not need to invent a new database algorithm to conduct meaningful research.

---

# 20. The Difference Between an Idea, Hypothesis and Result 🧠

These terms are important.

| Term | Meaning | Example |
|---|---|---|
| Idea | Possible improvement | Improve query execution |
| Hypothesis | Testable prediction | This change may reduce execution time |
| Experiment | Controlled investigation | Run the same workload on two builds |
| Observation | Recorded measurement | Candidate latency was lower |
| Result | Analysed evidence | Candidate improved the tested workload |
| Conclusion | Interpretation | The change appears beneficial under tested conditions |

Never convert an idea into a claimed result without experimentation.

---

# 21. Research Notebook — Your Technical Memory System 📓

A research notebook records what you did and why.

Without one, you may repeat experiments or forget important conditions.

Use this structure:

```text
Research ID:

Research Title:

Problem Statement:

Research Question:

Background:

Existing Implementations:

Hypothesis:

Experimental Environment:

Hardware:

Software Version:

Dataset:

Workload:

Methodology:

Measurements:

Results:

Limitations:

Conclusion:

Future Work:
```

Keep raw measurements separate from your interpretation.

For example:

```text
Observation:
Candidate build completed the test workload
with a lower measured median latency.

Interpretation:
The candidate may improve this workload.

Limitation:
Only one dataset distribution was tested.
```

That is better than declaring universal performance improvement.

---

# 22. Engineering Research and Benchmark Ethics ⚖️

Research can become misleading if experiments are not reported honestly.

Avoid:

- Hiding unsuccessful experiments.
- Selecting only favourable measurements.
- Comparing different hardware without disclosure.
- Changing configurations without recording them.
- Claiming statistical certainty without sufficient evidence.
- Publishing results that cannot be reproduced.
- Presenting hypothetical measurements as real.

Good research reports what happened, including inconvenient results.

An experiment that disproves your hypothesis is still useful.

---

# 23. Building Your Open-Source Engineering Portfolio 🏆

Your public work should demonstrate actual engineering ability.

A good portfolio is not just a collection of repository stars.

It should show:

- What you investigated.
- What you understood.
- What you implemented.
- How you tested it.
- What you learned.
- What limitations remain.

## 23.1 Suggested portfolio structure

```text
postgresql-open-source-journey/
│
├── README.md
│
├── 01-source-code-exploration/
│   ├── architecture-notes.md
│   └── source-investigation.md
│
├── 02-bug-investigation/
│   ├── reproduction-report.md
│   └── root-cause-analysis.md
│
├── 03-testing/
│   ├── regression-testing.md
│   └── isolation-testing.md
│
├── 04-debugging/
│   ├── gdb-experiments.md
│   └── memory-debugging.md
│
├── 05-benchmarking/
│   ├── methodology.md
│   └── results.md
│
├── 06-patch-development/
│   ├── patch-design.md
│   └── validation.md
│
├── 07-open-source-contributions/
│   ├── contributions.md
│   └── review-feedback.md
│
└── 08-independent-research/
    ├── research-proposal.md
    └── research-report.md
```

## 23.2 What makes a strong portfolio entry?

A strong entry contains:

1. Problem.
2. Technical context.
3. Investigation.
4. Implementation or proposed solution.
5. Tests.
6. Results.
7. Limitations.
8. Learning.

A small verified contribution can be more impressive than a large project with no evidence of correctness.

---

# 24. GSoC Preparation Connection 🚀

Google Summer of Code is an open-source development programme.

It connects contributors with participating organisations and experienced mentors.

Your PostgreSQL learning journey develops several relevant skills:

| Skill | How this module develops it |
|---|---|
| Source-code reading | Understanding large repositories |
| Debugging | Reproducing and investigating defects |
| Testing | Building reliable regression tests |
| C programming | Working with low-level implementation |
| Git | Managing changes and development history |
| Communication | Writing technical proposals and reports |
| Research | Designing controlled experiments |
| Collaboration | Responding to reviews and feedback |

These skills are valuable beyond PostgreSQL.

They transfer to many open-source projects.

However, completing this module does not guarantee GSoC selection.

Selection depends on the programme's current structure, participating organisations, project needs, contribution history and proposal quality.

The best preparation is to become a useful contributor before application season.

---

# 25. Practical Laboratory — Your First Open-Source Contribution Journey 🧪

We will divide this into six labs.

## Lab 1 — Repository exploration

Clone the PostgreSQL repository.

```bash
git clone https://git.postgresql.org/git/postgresql.git
```

Explore:

```bash
cd postgresql
```

```bash
git log --oneline -20
```

```bash
git branch -a
```

```bash
git remote -v
```

Deliverable:

`repository-exploration.md`

Explain the repository structure, branch information and recent commit history.

## Lab 2 — Contribution process research

Find the current official PostgreSQL development and contribution instructions.

Record:

- Where patches are discussed.
- How patches are submitted.
- What conventions apply.
- How reviewers communicate.
- What validation is expected.

Deliverable:

`postgresql-contribution-workflow.md`

## Lab 3 — Find a suitable contribution

Select one real documentation issue, test improvement or reproducible defect.

Do not invent an issue.

Check whether it is already reported or being worked on.

Deliverable:

`contribution-opportunity-analysis.md`

## Lab 4 — Prepare a contribution

Create a separate development branch.

Implement a small justified change if appropriate.

Inspect:

```bash
git diff
```

```bash
git diff --check
```

Record the exact tests and validation performed.

Deliverable:

`contribution-preparation-report.md`

## Lab 5 — Review your own patch

Pretend you are the maintainer.

Ask:

- Is the problem clear?
- Is the change necessary?
- Is the patch focused?
- Are tests appropriate?
- Are there hidden assumptions?
- Are limitations documented?

Deliverable:

`self-review.md`

## Lab 6 — Independent research proposal

Choose one small PostgreSQL engineering question.

Prepare:

- Research question.
- Background.
- Hypothesis.
- Methodology.
- Required environment.
- Measurements.
- Expected limitations.

Deliverable:

`independent-research-proposal.md`

No claim of implementation or contribution should be made until the corresponding work has actually been completed.

---

# 26. Advanced Challenge — Become a PostgreSQL Contributor 🧠

You have identified a potential problem in a PostgreSQL subsystem.

Your task is to take it from observation to contribution.

### Phase A — Discovery

1. How will you establish that the problem is real?
2. How will you find existing discussions?
3. How will you identify the relevant subsystem?
4. How will you verify expected behaviour?

### Phase B — Investigation

5. How will you create an MRE?
6. What source files will you inspect?
7. What tests are relevant?
8. How will you investigate Git history?

### Phase C — Engineering

9. What correction do you propose?
10. What alternatives did you consider?
11. What regression test will you add?
12. What performance risks exist?

### Phase D — Collaboration

13. How will you explain the patch?
14. How will you respond to review feedback?
15. How will you revise the implementation?
16. How will you report validation limitations?

### Phase E — Research

17. What broader question does the problem reveal?
18. Can you design an experiment?
19. What measurements are needed?
20. What would disprove your hypothesis?

The objective is not to finish with the biggest patch.

The objective is to demonstrate independent engineering judgement.

---

# 27. Professional Communication Practice 💬

Open-source engineering requires clear communication.

Practise writing these four documents.

## A. Issue report

Describe:

- Problem.
- Environment.
- Reproduction.
- Expected result.
- Actual result.
- Evidence.

## B. Technical proposal

Describe:

- Problem significance.
- Proposed approach.
- Alternatives.
- Risks.
- Testing strategy.

## C. Review response

Describe:

- What feedback you received.
- What you investigated.
- What changed.
- Why the revision is appropriate.

## D. Research summary

Describe:

- Research question.
- Method.
- Results.
- Limitations.
- Conclusion.

Clear communication makes technical work easier to evaluate.

---

# 28. Common Open-Source Contribution Mistakes 😂

| Mistake | Better approach |
|---|---|
| Submitting a huge unexplained patch | Keep the scope focused |
| Ignoring contribution instructions | Read the official process first |
| Assuming GitHub is the only workflow | Follow the target project's conventions |
| Claiming tests passed without running them | Report exact validation |
| Arguing emotionally in review | Respond with technical evidence |
| Rewriting unrelated code | Avoid unnecessary changes |
| Ignoring existing discussions | Search before starting |
| Treating rejection as personal failure | Learn from technical feedback |
| Inventing a bug to contribute | Investigate real behaviour |
| Publishing unsupported benchmark claims | Document methodology and limitations |

---

# 29. AKTU and GATE Preparation 🎓

## AKTU-oriented questions

**Q1. What is open-source software?**

Software distributed under a licence that grants the rights to use, study, modify and redistribute it according to the licence terms.

**Q2. Who is a contributor?**

A person who provides improvements to an open-source project.

**Q3. What is code review?**

The systematic examination of proposed source-code changes to assess their quality and correctness.

**Q4. What is a pull request?**

A proposal to integrate changes from one branch into another through a review workflow.

**Q5. What is continuous integration?**

An automated development practice that builds and tests changes to detect problems early.

**Q6. What is engineering research?**

A structured investigation of a technical question using experiments and evidence.

**Q7. What is a research hypothesis?**

A testable prediction about the expected outcome of an experiment.

**Q8. Why is documentation important in open-source projects?**

It helps users and developers understand how software works and how to use or contribute to it.

## GATE-oriented conceptual questions

**Q1.** Why is a focused patch easier to review?

Because reviewers can understand its scope, assumptions and consequences more easily.

**Q2.** Does passing CI prove that a patch is correct?

No. CI validates only the checks and conditions covered by its configured pipeline.

**Q3.** Why should a contribution describe its testing limitations?

Because reviewers need to understand the strength and scope of the available evidence.

**Q4.** What is the difference between a hypothesis and a result?

A hypothesis is a prediction to be tested; a result is an observation obtained from an experiment.

**Q5.** Why is technical review valuable?

It identifies defects, improves maintainability and exposes assumptions that the original author may have missed.

---

# 30. Knowledge Check — Open-Source Engineering Examination 🧠

1. Define open-source software.
2. Differentiate open source from free of charge.
3. What is the role of a contributor?
4. What are maintainers?
5. What is a code review?
6. What is a patch?
7. What is a pull request?
8. What is a Git branch?
9. What is a remote repository?
10. Why should a contributor read project guidelines?
11. What is continuous integration?
12. Does passing CI guarantee correctness?
13. What is a technical proposal?
14. What is a research hypothesis?
15. Why should benchmark results be reproducible?
16. Why should a contribution include tests?
17. How should a contributor respond to review feedback?
18. What is an independent engineering investigation?
19. Why is documentation contribution valuable?
20. What makes a technical portfolio credible?

---

# 31. Module 03 Mastery Checklist ✅

## Open-source fundamentals

- [ ] I understand open-source licensing at a basic level.
- [ ] I understand contributor, reviewer and maintainer responsibilities.
- [ ] I can navigate a large repository.
- [ ] I can identify the official contribution workflow.
- [ ] I can evaluate suitable contribution opportunities.

## Git and collaboration

- [ ] I understand branches and remotes.
- [ ] I can create a focused development branch.
- [ ] I can inspect commits and diffs.
- [ ] I understand patch submission.
- [ ] I can prepare a contribution description.
- [ ] I can respond to technical review feedback.

## Engineering quality

- [ ] I can connect tests with a proposed change.
- [ ] I understand the purpose and limits of CI.
- [ ] I can perform a self-review.
- [ ] I can document validation honestly.
- [ ] I understand project-specific contribution conventions.

## Research

- [ ] I can define a research question.
- [ ] I can formulate a hypothesis.
- [ ] I can design an experiment.
- [ ] I can collect and interpret measurements.
- [ ] I can document limitations.
- [ ] I can produce an independent technical report.

---

# 32. Final PostgreSQL L6 Assessment 🏆

You have now studied all three L6 modules.

| Module | Engineering capability |
|---|---|
| Module 01 | Explore PostgreSQL source code and architecture |
| Module 02 | Reproduce defects, debug, test, benchmark and develop patches |
| Module 03 | Contribute to open source, collaborate, review and conduct research |

## Final practical project — PostgreSQL Engineering Research and Contribution Portfolio

Prepare a portfolio containing:

1. A PostgreSQL source-code architecture investigation.
2. A documented bug investigation.
3. A minimal reproducible example.
4. A regression-testing study.
5. A GDB debugging report.
6. A controlled benchmark.
7. A patch design and validation report.
8. A contribution workflow study.
9. A self-review report.
10. An independent research proposal.

An actual accepted upstream contribution is a valuable advanced milestone, but it is not required to demonstrate that you have completed the learning exercises.

## Final assessment rubric

| Area | Weight |
|---|---:|
| Source-code understanding | 15% |
| Defect investigation | 15% |
| Testing and debugging | 15% |
| Benchmarking | 10% |
| Patch engineering | 15% |
| Open-source collaboration | 15% |
| Independent research | 15% |
| **Total** | **100%** |

A high score should be supported by actual work and evidence, not merely completed reading.

---

# 33. Congratulations — PostgreSQL L6 Learning Curriculum Completed! 🎉

Let's look at your journey.

```text
                    POSTGRESQL
                         │
                         ▼
                 L1 — UNDERSTAND
             Learn how the database works
                         │
                         ▼
                 L2 — IMPLEMENT
              Build working database systems
                         │
                         ▼
                  L3 — ENGINEER
            Diagnose and solve difficult issues
                         │
                         ▼
                  L4 — EVALUATE
           Compare systems and justify decisions
                         │
                         ▼
                   L5 — OPERATE
          Deploy, secure and maintain production
                         │
                         ▼
                  L6 — INNOVATE
          Investigate, improve and contribute
```

## What does completing L6 mean?

It means you have studied a pathway that connects database fundamentals to source-code exploration, engineering investigation, production operations and open-source collaboration.

It does not automatically mean that you have mastered every PostgreSQL subsystem.

Mastery comes from completing the practical work, understanding failures, building evidence and repeatedly applying the concepts.

And that is the real difference between knowing the names of technologies and becoming an engineer who can work with them. 🧠

---

# 34. Final Bridge — What Comes After PostgreSQL? 🚀

PostgreSQL is only one database technology in Tier A.

The next technology in our Subject 04 programme is:

**MySQL — Deep Database Engineering.**

We will reuse the six-level mastery framework:

- L1 — Understand.
- L2 — Implement.
- L3 — Engineer.
- L4 — Evaluate.
- L5 — Operate.
- L6 — Innovate.

But we will not simply copy PostgreSQL lessons and replace the word PostgreSQL with MySQL.

We will investigate MySQL's own:

- Architecture.
- Storage engines.
- InnoDB internals.
- SQL behaviour.
- Transaction model.
- Indexing.
- Query optimiser.
- Replication.
- Backup and recovery.
- Operational ecosystem.
- Source code and contribution process.

The aim is to understand not just one database engine, but the engineering principles that connect different database systems.

**PostgreSQL L6 — Module 03: Learning material complete.** 🎓

**Practical status:** Evidence-based mastery and any real upstream contribution remain to be earned through implementation and participation. 🌱
