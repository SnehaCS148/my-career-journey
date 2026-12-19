# 🚀 Chapter 21 — Software Development Lifecycle (SDLC), Agile Methodology, Scrum & Engineering Project Management

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 21  
**Level:** Beginner → Intermediate → Professional Engineering Practice  
**Career Connection:** Software Engineering, Android Development, Linux, Open Source & GSoC

---

# 🎯 1. Learning Objectives

By completing this chapter, you should understand:

- 🧠 What the Software Development Life Cycle (SDLC) is.
- 🏗️ Different phases of software development.
- 📋 Requirement gathering and analysis.
- 📐 Software planning and estimation.
- 🧩 Software development methodologies.
- 🔄 Waterfall and iterative development.
- ⚡ Agile software development.
- 🏃 Scrum framework and its terminology.
- 📅 Sprint planning and execution.
- 📌 Kanban boards and workflow management.
- 👥 Roles and responsibilities in engineering teams.
- 🧪 Software testing and quality assurance.
- 🔍 Code reviews and Pull Requests.
- 🌳 GitHub Issues, Projects and milestones.
- 🔧 Continuous Integration and Continuous Delivery.
- 📦 Software releases and maintenance.
- 📊 Engineering metrics and project tracking.
- 🚀 How open-source projects organize development.

---

# 🧠 2. What Is SDLC?

Imagine you want to develop a complete Android messaging application.

You cannot simply start writing code without understanding what the application should do.

You first need to:

1. Understand the problem.
2. Identify user requirements.
3. Plan the architecture.
4. Design the interface.
5. Implement the functionality.
6. Test the application.
7. Release it.
8. Maintain and improve it.

This organized process is known as the **Software Development Life Cycle (SDLC)**.

### Definition

SDLC is a structured process used to plan, develop, test, deploy and maintain software systems.

In simple words:

**SDLC describes the stages involved in developing and maintaining software from initial idea to eventual retirement.**

## 2.1 Why Do We Need SDLC?

Without a development process, projects can encounter:

- Unclear requirements.
- Poor planning.
- Missed deadlines.
- Uncontrolled feature additions.
- Inadequate testing.
- Security problems.
- Deployment failures.
- Difficult maintenance.

SDLC provides a systematic way to manage these activities.

## 2.2 SDLC Overview

```text
             Software Development
                      |
                      v
             1. Planning
                      |
                      v
          2. Requirement Analysis
                      |
                      v
               3. Design
                      |
                      v
            4. Implementation
                      |
                      v
                5. Testing
                      |
                      v
               6. Deployment
                      |
                      v
              7. Maintenance
                      |
                      v
               Improvement
```

**Important:** Real-world development is not always strictly linear. Many teams revisit earlier stages as requirements, technical discoveries and user feedback change.

---

# 📋 3. Phase 1 — Planning

Planning is the first major stage of software development.

Before writing code, the team determines what needs to be built and whether the project is practical.

## 3.1 Main Planning Activities

- Identify the problem.
- Define project objectives.
- Identify stakeholders.
- Estimate resources.
- Estimate development time.
- Identify technical constraints.
- Identify risks.
- Define project scope.

## 3.2 Example

Suppose you want to build a student attendance application.

Initial planning:

| Item | Description |
|---|---|
| Project | Student Attendance System |
| Objective | Digitally manage attendance |
| Users | Students and teachers |
| Platform | Android and Web |
| Backend | Python FastAPI |
| Database | PostgreSQL |
| Main feature | Attendance recording |
| Security | Authentication and authorization |

## 3.3 Feasibility Study

A feasibility study determines whether a project can realistically be developed.

Common categories:

### Technical Feasibility

Can the required technology support the project?

Example:

Can the existing Android application communicate with the selected backend?

### Economic Feasibility

Are the expected benefits worth the development and operating costs?

### Operational Feasibility

Will users be able to operate the system effectively?

### Schedule Feasibility

Can the project be completed within the available time?

### Legal and Regulatory Feasibility

Does the project comply with relevant legal, privacy and licensing requirements?

---

# 📑 4. Phase 2 — Requirement Analysis

Requirement analysis identifies what the software must do and what constraints it must satisfy.

Requirements are generally divided into two major categories.

## 4.1 Functional Requirements

Functional requirements describe what the system should do.

Example: Student Attendance System.

- User can register.
- User can log in.
- Teacher can mark attendance.
- Student can view attendance.
- Teacher can generate attendance reports.

These requirements describe system functionality.

## 4.2 Non-Functional Requirements

Non-functional requirements describe qualities and constraints of the system.

Examples:

- Performance.
- Security.
- Reliability.
- Availability.
- Scalability.
- Usability.
- Maintainability.

Example:

The system should return attendance information within an agreed response-time target under the expected workload.

## 4.3 Functional vs Non-Functional Requirements

| Functional | Non-Functional |
|---|---|
| Describes system behavior | Describes system qualities or constraints |
| Login functionality | Authentication security |
| Generate attendance report | Report generation performance |
| Upload profile picture | Maximum supported upload size |
| Send notification | Notification delivery reliability |

## 4.4 Requirement Gathering Techniques

### Interviews

Talk directly with users and stakeholders.

### Questionnaires

Collect information from multiple users.

### Observation

Observe how people currently perform their tasks.

### Workshops

Discuss requirements with relevant stakeholders.

### Existing System Analysis

Study the existing software, documentation and workflows.

## 4.5 SRS — Software Requirements Specification

An SRS is a document that describes software requirements.

A typical SRS may contain:

1. Introduction.
2. Project scope.
3. System overview.
4. Functional requirements.
5. Non-functional requirements.
6. External interfaces.
7. Constraints.
8. Assumptions.
9. Acceptance criteria.

### Example Requirement

```text
Requirement ID: AUTH-001

Title: User Login

Description:
The application shall allow registered users to
authenticate using their valid credentials.

Preconditions:
The user must have an existing account.

Expected Result:
The system authenticates the user and establishes
an appropriate authenticated session.

Failure Condition:
Invalid credentials must not grant access.
```

## 4.6 User Stories

Agile teams frequently express requirements as user stories.

Common format:

```text
As a [type of user],
I want [some functionality],
so that [some benefit].
```

Example:

```text
As a student,
I want to view my attendance,
so that I can monitor my attendance percentage.
```

## 4.7 Acceptance Criteria

Acceptance criteria define conditions that must be satisfied for a requirement to be considered complete.

Example:

**User Story:** View Attendance.

Acceptance criteria:

- The student must be authenticated.
- The student can view attendance for enrolled subjects.
- Attendance percentages must be calculated correctly.
- Students must not access another student's private attendance records.

Acceptance criteria make requirements testable.

---

# 📐 5. Phase 3 — Software Design

Once requirements are understood, the team determines how the system will be implemented.

This includes:

- Architecture design.
- Database design.
- Interface design.
- API design.
- Security design.
- Component design.

## 5.1 High-Level Design (HLD)

High-Level Design describes the overall system architecture.

Example:

```text
                  Student Application
                          |
                          v
                       API Layer
                          |
             +------------+------------+
             |                         |
             v                         v
       Authentication              Attendance
          Service                    Service
             |                         |
             +------------+------------+
                          |
                          v
                       Database
```

## 5.2 Low-Level Design (LLD)

Low-Level Design describes implementation details.

Examples:

- Class structures.
- Function definitions.
- Data structures.
- API request models.
- Database schemas.
- Algorithms.

## 5.3 HLD vs LLD

| HLD | LLD |
|---|---|
| High-level architecture | Detailed implementation design |
| Major components | Classes and functions |
| System interactions | Internal logic |
| Database architecture | Table and field definitions |
| Component communication | Detailed interfaces |

## 5.4 Design Documentation

Useful design artifacts include:

- Architecture diagrams.
- Database Entity Relationship Diagrams.
- UML class diagrams.
- Sequence diagrams.
- API specifications.
- Data flow diagrams.

These documents help engineers understand the system before implementation.

---

# 💻 6. Phase 4 — Implementation

Implementation is the stage where developers convert requirements and designs into working software.

Activities include:

- Writing source code.
- Creating modules.
- Implementing APIs.
- Connecting databases.
- Integrating external components.
- Managing dependencies.
- Writing tests.
- Reviewing code.

## 6.1 Example

Requirement:

The application should allow users to register.

Possible implementation tasks:

```text
User Registration
       |
       +-- Create Registration API
       |
       +-- Validate User Input
       |
       +-- Hash Password
       |
       +-- Store User Record
       |
       +-- Return API Response
       |
       +-- Write Automated Tests
```

## 6.2 Coding Standards

Professional teams usually define coding conventions.

Examples:

- Naming conventions.
- Formatting rules.
- Directory structure.
- Error-handling standards.
- Documentation standards.
- Testing requirements.

## 6.3 Version Control

Git is used to track changes and coordinate development.

Typical workflow:

```bash
git switch -c feature/user-registration

# Implement changes

git add .

git commit -m "feat: add user registration"

git push -u origin feature/user-registration
```

The developer can then create a Pull Request for review.

---

# 🧪 7. Phase 5 — Software Testing

Testing checks whether the software behaves as expected and identifies defects.

Testing is not something that should happen only after all development is complete.

It should be integrated throughout the development process.

## 7.1 Unit Testing

Tests individual functions or components.

Example:

```python
def calculate_percentage(attended, total):
    if total <= 0:
        raise ValueError("Total classes must be positive")

    if attended < 0 or attended > total:
        raise ValueError("Invalid attendance count")

    return attended / total * 100
```

Test:

```python
def test_calculate_percentage():
    assert calculate_percentage(8, 10) == 80
```

## 7.2 Integration Testing

Checks whether multiple components work together.

Example:

Testing whether:

- API communicates with database.
- Authentication works with protected routes.
- Repository correctly stores user information.

## 7.3 System Testing

Tests the complete integrated application.

Example:

Test the complete attendance workflow from login to attendance report generation.

## 7.4 Acceptance Testing

Checks whether the software satisfies stakeholder requirements.

Example:

A teacher verifies that attendance can be recorded and reports are generated correctly.

## 7.5 Regression Testing

Checks whether previously working functionality remains correct after changes.

Example:

After modifying authentication, verify that attendance and profile functionality still work.

## 7.6 Testing Levels

```text
             Acceptance Testing
                      |
                      v
                System Testing
                      |
                      v
              Integration Testing
                      |
                      v
                 Unit Testing
```

This is a simplified conceptual representation, not a mandatory execution order.

## 7.7 Important Testing Terms

| Term | Meaning |
|---|---|
| Test Case | Defined conditions and steps for testing |
| Test Suite | Collection of test cases |
| Test Plan | Document describing testing strategy |
| Test Data | Input used during testing |
| Bug | Defect in software |
| Regression | Previously working behavior breaks |
| Coverage | Portion of code or behavior exercised by tests |
| Assertion | Condition a test expects to be true |

---

# 🚀 8. Phase 6 — Deployment

Deployment means making software available in its target environment.

Examples:

- Deploying a backend to a cloud server.
- Publishing an Android application.
- Releasing a desktop application.
- Installing a Linux package.
- Publishing a library.

## 8.1 Deployment Environments

### Development

Used by developers for implementation and debugging.

### Testing

Used for automated and manual verification.

### Staging

A pre-production environment designed to resemble production.

### Production

The live environment used by actual users.

## 8.2 Example Workflow

```text
Developer Machine
       |
       v
Development Environment
       |
       v
Testing Environment
       |
       v
Staging Environment
       |
       v
Production Environment
```

## 8.3 Deployment Strategies

### Rolling Deployment

Gradually replaces old application instances with new ones.

### Blue-Green Deployment

Maintains two production-like environments and switches traffic between them.

### Canary Deployment

Initially releases a change to a small portion of users or traffic.

### Important

Deployment strategy should account for database compatibility, rollback procedures, monitoring and user impact.

---

# 🔧 9. Phase 7 — Maintenance

Software development does not end after deployment.

Applications require ongoing maintenance.

## 9.1 Types of Maintenance

### Corrective Maintenance

Fixes defects discovered after release.

Example:

Correcting an authentication failure.

### Adaptive Maintenance

Updates software to support changes in its environment.

Example:

Updating an application to work with a newer Android version.

### Perfective Maintenance

Improves functionality, usability or performance.

Example:

Improving message-search functionality.

### Preventive Maintenance

Reduces the risk of future problems.

Example:

Refactoring fragile code and updating vulnerable dependencies.

## 9.2 Maintenance Activities

- Bug fixes.
- Security updates.
- Performance improvements.
- Dependency updates.
- Compatibility improvements.
- Documentation updates.
- Monitoring.
- Refactoring.

---

# 🏛️ 10. Software Development Models

Different projects use different approaches to organize development.

A software development model describes how development activities are structured.

## 10.1 Waterfall Model

The Waterfall Model is a sequential development model.

Each major phase generally follows the previous phase.

```text
          Requirements
               |
               v
             Design
               |
               v
        Implementation
               |
               v
            Testing
               |
               v
           Deployment
               |
               v
          Maintenance
```

### Advantages

- Easy to understand.
- Clear phase structure.
- Documentation-oriented.
- Useful when requirements are stable and well understood.

### Disadvantages

- Changes can be expensive.
- Feedback may arrive late.
- Working software may appear relatively late.
- Risky when requirements are uncertain.

## 10.2 Iterative Model

Software is developed through repeated cycles.

Each iteration improves the existing system.

```text
        Plan
         |
         v
       Design
         |
         v
     Implement
         |
         v
       Test
         |
         v
      Evaluate
         |
         +-------> Next Iteration
```

## 10.3 Incremental Model

The application is delivered in multiple functional increments.

Example:

```text
Version 1 → Login
Version 2 → User Profiles
Version 3 → Messaging
Version 4 → File Sharing
Version 5 → Notifications
```

Each increment adds functionality.

## 10.4 Spiral Model

The Spiral Model emphasizes iterative development and risk analysis.

Typical activities include:

1. Objective setting.
2. Risk identification and analysis.
3. Development and validation.
4. Planning the next cycle.

It is useful for projects where risk management is especially important.

## 10.5 Prototype Model

A prototype is an early representation of a system used to understand requirements or evaluate design ideas.

Example:

Create a clickable UI prototype before implementing the complete Android application.

## 10.6 Model Comparison

| Model | Main Characteristic | Suitable Context |
|---|---|---|
| Waterfall | Sequential phases | Stable requirements |
| Iterative | Repeated improvement | Evolving requirements |
| Incremental | Feature-by-feature delivery | Gradual feature delivery |
| Spiral | Risk-driven cycles | High-risk projects |
| Prototype | Early working representation | Unclear requirements |

---

# ⚡ 11. Agile Software Development

Agile is an approach to software development that emphasizes adaptability, collaboration, frequent delivery and continuous feedback.

Instead of assuming every requirement can be finalized at the beginning, Agile teams expect requirements and understanding to evolve.

## 11.1 Agile Manifesto

The Agile Manifesto presents four important values:

1. Individuals and interactions over processes and tools.
2. Working software over comprehensive documentation.
3. Customer collaboration over contract negotiation.
4. Responding to change over following a plan.

### Important Clarification

The values on the right still have value.

Agile does not mean:

- No documentation.
- No planning.
- No testing.
- No process.
- Changing everything randomly.

It means prioritizing the values on the left while recognizing the importance of the values on the right.

## 11.2 Agile Principles

Important ideas include:

- Deliver useful software frequently.
- Welcome changing requirements.
- Maintain communication with stakeholders.
- Support motivated developers.
- Prefer working software as a progress indicator.
- Maintain technical excellence.
- Reflect regularly and improve processes.

## 11.3 Agile vs Waterfall

| Agile | Waterfall |
|---|---|
| Iterative and adaptive | Sequential |
| Frequent feedback | Feedback often concentrated at milestones |
| Requirements can evolve | Requirements generally defined earlier |
| Frequent working increments | Larger phase-based delivery |
| Continuous collaboration | More phase-oriented coordination |

## 11.4 Agile Is Not One Specific Methodology

Agile is an umbrella approach.

Frameworks and methods associated with Agile include:

- Scrum.
- Kanban.
- Extreme Programming (XP).
- Lean Software Development.

---

# 🏃 12. Scrum Framework

Scrum is a lightweight framework used to help teams develop and deliver value through iterative work.

Scrum organizes work into fixed-length iterations called **Sprints**.

A Sprint is typically one month or less.

Many teams use one- or two-week Sprints.

## 12.1 Scrum Overview

```text
             Product Backlog
                    |
                    v
              Sprint Planning
                    |
                    v
               Sprint Backlog
                    |
                    v
              Sprint Execution
                    |
          +---------+---------+
          |                   |
          v                   v
     Daily Scrum          Development
          |                   |
          +---------+---------+
                    |
                    v
               Increment
                    |
          +---------+---------+
          |                   |
          v                   v
      Sprint Review    Retrospective
          |                   |
          +---------+---------+
                    |
                    v
               Next Sprint
```

## 12.2 Scrum Roles

Scrum defines three accountabilities.

### Product Owner

Responsible for maximizing product value and effective Product Backlog management.

Responsibilities include:

- Clarifying product goals.
- Managing backlog priorities.
- Communicating stakeholder needs.
- Ensuring backlog items are understood.

### Scrum Master

Responsible for establishing Scrum and helping improve the team's effectiveness.

Responsibilities include:

- Coaching the team.
- Helping remove impediments.
- Supporting Scrum events.
- Encouraging continuous improvement.

### Developers

The people in the Scrum Team who create a usable Increment during each Sprint.

Responsibilities include:

- Planning the work.
- Implementing functionality.
- Testing changes.
- Maintaining quality.
- Producing the Increment.

**Note:** Scrum does not prescribe a separate traditional project-manager role inside the Scrum Team.

## 12.3 Scrum Events

### Sprint

The container for all Scrum events and development work.

### Sprint Planning

Determines why the Sprint is valuable, what can be done and how the selected work will be completed.

### Daily Scrum

A short event for Developers to inspect progress toward the Sprint Goal and adapt the plan.

The Daily Scrum is not supposed to be a status-report meeting to a manager.

### Sprint Review

The Scrum Team and stakeholders inspect the outcome of the Sprint and discuss future adaptations.

### Sprint Retrospective

The team examines how the Sprint went and identifies improvements to effectiveness and quality.

## 12.4 Scrum Artifacts

### Product Backlog

An ordered list of work needed to improve the product.

### Sprint Backlog

The Sprint Goal, selected Product Backlog items and the plan for delivering them.

### Increment

A usable step toward the Product Goal that satisfies the Definition of Done.

## 12.5 Definition of Done

Definition of Done is a shared description of the quality criteria an Increment must satisfy.

Example:

```text
Definition of Done

[ ] Code implemented
[ ] Code reviewed
[ ] Unit tests passed
[ ] Integration tests passed where required
[ ] No unresolved critical defects
[ ] Documentation updated where needed
[ ] Security requirements checked
[ ] Changes integrated successfully
```

The exact criteria depend on the product and team.

---

# 📅 13. Sprint Planning — Practical Example

Imagine a team is developing a messaging application.

The next Sprint has a goal:

**Allow authenticated users to send and receive text messages.**

Potential Product Backlog items:

| Backlog Item | Priority |
|---|---|
| Create message API | High |
| Implement message storage | High |
| Add message UI | High |
| Add message validation | High |
| Add message timestamps | Medium |
| Improve message search | Low |

The team selects work based on the Sprint Goal, capacity and relevant dependencies.

## 13.1 Sprint Breakdown

```text
Sprint Goal:
Enable basic text messaging.

Task 1:
Create message data model.

Task 2:
Implement message API.

Task 3:
Connect database storage.

Task 4:
Build message interface.

Task 5:
Write automated tests.

Task 6:
Review and integrate changes.
```

## 13.2 Sprint Execution

During the Sprint:

- Developers implement tasks.
- Tests verify behavior.
- Code reviews identify problems.
- CI validates changes.
- The team adapts the plan when necessary.

At the end, the team should have a usable Increment satisfying the Definition of Done.

---

# 📌 14. Kanban Method

Kanban is a method for managing and improving the flow of work.

It visualizes tasks and limits work in progress.

A basic Kanban board contains:

```text
+-------------+-------------+-------------+-------------+
|  TO DO      | IN PROGRESS |  REVIEW      |    DONE     |
+-------------+-------------+-------------+-------------+
| Login API   | Message UI  | User Model  | Setup Repo  |
| Tests       |             |             | CI Pipeline |
| Docs        |             |             |             |
+-------------+-------------+-------------+-------------+
```

## 14.1 Main Concepts

### Visualize Work

Represent tasks using cards.

### Limit Work in Progress

Prevent too many tasks from being active simultaneously.

### Manage Flow

Identify bottlenecks and improve task movement.

### Make Policies Explicit

Define what each workflow state means.

### Improve Collaboratively

Use observations and metrics to improve the workflow.

## 14.2 Work in Progress (WIP)

WIP is work that has started but is not yet complete.

Example:

If the development team allows only three tasks in the In Progress column, it must finish or move existing tasks before starting additional ones.

This helps prevent excessive context switching.

## 14.3 Scrum vs Kanban

| Scrum | Kanban |
|---|---|
| Uses Sprints | Uses continuous flow |
| Defines Scrum accountabilities | Does not prescribe Scrum roles |
| Defines specific events | Uses flow-oriented practices |
| Uses Sprint Backlog | Uses visual workflow |
| Sprint Goal provides focus | WIP limits help control flow |

They can be used together, but they are not identical frameworks.

---

# 👥 15. Software Engineering Team Roles

Large software projects involve people with different responsibilities.

| Role | Responsibility |
|---|---|
| Product Manager | Product direction and value |
| Product Owner | Product Backlog management in Scrum |
| Software Engineer | Software implementation |
| Frontend Developer | User interface development |
| Backend Developer | Server-side development |
| Android Developer | Android application development |
| QA Engineer | Quality assurance and testing |
| DevOps Engineer | Development and operations automation |
| Security Engineer | Security analysis and controls |
| UX/UI Designer | User experience and interface design |
| Technical Lead | Technical direction and coordination |
| Scrum Master | Scrum effectiveness and team support |

One person may perform multiple responsibilities in a small team.

---

# 🌳 16. GitHub-Based Project Management

Open-source projects often use GitHub to coordinate development.

Important tools include:

- GitHub Issues.
- GitHub Pull Requests.
- GitHub Projects.
- GitHub Discussions.
- GitHub Milestones.
- GitHub Actions.

## 16.1 GitHub Issues

Issues are used to track:

- Bugs.
- Feature requests.
- Improvements.
- Documentation tasks.
- Technical investigations.

Example:

```text
Title:
Implement message retry handling

Description:
Messages that fail to send because of a temporary
network interruption should be retried safely.

Acceptance Criteria:
- Failed messages are identified.
- Retry policy is bounded.
- Duplicate delivery is prevented where possible.
- Relevant tests are added.
```

## 16.2 GitHub Pull Requests

A Pull Request proposes changes to a repository.

Typical workflow:

```text
Issue
  |
  v
Create Branch
  |
  v
Implement Changes
  |
  v
Write Tests
  |
  v
Push Branch
  |
  v
Create Pull Request
  |
  v
Code Review
  |
  v
CI Checks
  |
  v
Merge
```

## 16.3 Code Review

Code review checks changes for:

- Correctness.
- Readability.
- Security.
- Maintainability.
- Test coverage.
- Architectural consistency.
- Compatibility.

A reviewer should provide actionable technical feedback.

Example:

Instead of saying:

"Bad code."

A useful review comment is:

"This function performs database access and request validation together. Consider separating these responsibilities so that the validation logic can be tested independently."

## 16.4 GitHub Milestones

Milestones group issues and Pull Requests around a target objective or release.

Example:

```text
Milestone: Version 1.0

Issues:
- User registration
- Authentication
- Message storage
- Basic messaging UI
- Integration testing
```

## 16.5 GitHub Projects

Projects help teams organize work using:

- Tables.
- Boards.
- Roadmaps.
- Custom fields.
- Filters.
- Views.

A project board might track:

```text
Backlog → Ready → In Progress → Review → Done
```

---

# 🔧 17. Continuous Integration (CI)

Continuous Integration is the practice of frequently integrating code changes into a shared codebase and validating those changes through automated checks.

## 17.1 Why CI Is Important

Imagine five developers are working on the same application.

Each developer makes changes independently.

Without integration checks, incompatible changes may remain undetected until late in development.

CI helps detect problems earlier.

## 17.2 Typical CI Pipeline

```text
Developer Push
      |
      v
GitHub Repository
      |
      v
CI Workflow Triggered
      |
      v
Install Dependencies
      |
      v
Lint / Static Analysis
      |
      v
Run Tests
      |
      v
Build Application
      |
      v
Report Results
```

## 17.3 GitHub Actions Example

Create:

```text
.github/workflows/python-ci.yml
```

Example:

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
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install pytest

      - name: Run tests
        run: |
          python -m pytest -v
```

This is an introductory workflow example. In a production repository, use appropriately pinned and maintained action versions, dependency lockfiles and additional security checks.

## 17.4 CI Benefits

- Early defect detection.
- Consistent testing.
- Faster feedback.
- Better integration.
- Reduced manual verification.

---

# 🚀 18. Continuous Delivery and Continuous Deployment

These terms are related but have an important distinction.

## 18.1 Continuous Delivery

Software changes are automatically built and tested and kept in a releasable state.

Production deployment may still require manual approval.

## 18.2 Continuous Deployment

Every change that passes the required automated checks can be automatically deployed to production.

## 18.3 CI vs CD

| CI | Continuous Delivery | Continuous Deployment |
|---|---|---|
| Integrates and validates changes | Keeps software releasable | Automatically deploys qualifying changes |
| Runs tests and builds | Includes release preparation | Includes production deployment |
| Focuses on integration quality | Production release may require approval | Production release is automated |

## 18.4 Complete CI/CD Flow

```text
Code Change
    |
    v
Git Push
    |
    v
Continuous Integration
    |
    v
Build and Test
    |
    v
Artifact Creation
    |
    v
Deployment Pipeline
    |
    v
Staging
    |
    v
Production Release
    |
    v
Monitoring
```

---

# 📊 19. Project Estimation and Planning

Software development requires estimating time, effort and resources.

However, estimates are not guarantees.

They are informed predictions that should be revised when new information becomes available.

## 19.1 Task Estimation

Example:

| Task | Estimated Effort |
|---|---:|
| Design database | 4 hours |
| Create registration API | 5 hours |
| Implement authentication | 8 hours |
| Add tests | 4 hours |
| Review and integration | 3 hours |

Total estimated effort:

```text
4 + 5 + 8 + 4 + 3 = 24 hours
```

This is a simple effort estimate, not necessarily a 24-hour calendar schedule.

## 19.2 Story Points

Agile teams may use story points to estimate relative effort, complexity and uncertainty.

For example:

| Task | Story Points |
|---|---:|
| Fix button alignment | 1 |
| Add validation | 2 |
| Create login workflow | 5 |
| Implement offline synchronization | 13 |

Story points are not universally standardized hours.

## 19.3 Planning Poker

Planning Poker is a collaborative estimation technique.

Participants independently select estimates and discuss differences.

The goal is to reveal different assumptions and uncertainties.

## 19.4 Velocity

In Scrum, velocity is sometimes used as a planning metric representing the amount of work completed in a Sprint.

It should not be treated as an individual developer performance score.

Velocity is most useful as a historical planning aid within the same team's context.

---

# 📈 20. Engineering Metrics

Metrics help teams understand development progress and software delivery performance.

## 20.1 Lead Time

Lead time measures the elapsed time between a defined starting point, such as a work request, and delivery.

The exact start and end points should be clearly defined.

## 20.2 Cycle Time

Cycle time generally measures elapsed time from when work begins until it is completed.

## 20.3 Deployment Frequency

How frequently the team deploys software.

## 20.4 Change Failure Rate

The proportion of changes that result in production failures or require remediation.

## 20.5 Mean Time to Restore

The average time needed to restore service after an incident.

## 20.6 Test Coverage

Measures how much code or specified behavior is exercised by tests.

High coverage does not automatically guarantee high test quality.

## 20.7 Important Warning

Metrics should support improvement, not encourage harmful behavior.

For example:

- More commits do not necessarily mean more value.
- More lines of code do not mean better engineering.
- Higher test coverage does not guarantee correctness.
- More story points do not mean greater developer productivity.

---

# 🔐 21. Risk Management in Software Projects

Every software project has risks.

Risk management identifies, evaluates and responds to potential problems.

## 21.1 Common Risks

- Requirement changes.
- Security vulnerabilities.
- Dependency failures.
- Developer availability.
- Infrastructure outages.
- Performance problems.
- Integration failures.
- Schedule delays.

## 21.2 Risk Assessment

A simple risk assessment considers:

```text
Risk Priority ≈ Probability × Impact
```

This is a simplified prioritization model, not a universal quantitative risk standard.

Example:

| Risk | Probability | Impact | Priority |
|---|---|---|---|
| API outage | Medium | High | High |
| Minor UI issue | High | Low | Medium |
| Credential exposure | Low | Critical | High |
| Documentation delay | Medium | Low | Low |

## 21.3 Risk Mitigation

Examples:

- Add automated tests.
- Maintain backups.
- Use dependency scanning.
- Protect secrets.
- Document deployment procedures.
- Monitor production systems.
- Define rollback procedures.

---

# 📝 22. Documentation and Engineering Communication

Documentation helps developers understand, use and maintain software.

Important documents include:

### README

Explains what the project does and how to get started.

### CONTRIBUTING

Explains how contributors should participate.

### Architecture Documentation

Explains system components and relationships.

### API Documentation

Explains endpoints, request formats and responses.

### Release Notes

Describe changes in a release.

### Changelog

Records notable project changes over time.

### Architecture Decision Record (ADR)

Documents an important architectural decision, its context, considered alternatives and consequences.

## 22.1 Example ADR

```markdown
# ADR-001: Use PostgreSQL for Persistent Storage

## Status
Accepted

## Context
The application requires reliable persistent storage,
transaction support and relational queries.

## Decision
Use PostgreSQL as the primary database.

## Alternatives
- SQLite
- MySQL
- PostgreSQL

## Consequences
- Requires database deployment and maintenance.
- Provides relational database capabilities.
- Supports future application growth.
```

Good documentation should explain important decisions, not merely repeat implementation details.

---

# 🏢 23. Hypothetical Industry Reality Check

## Scenario: A Software Team Misses Its Release Target

**Context:** A small engineering team is developing an Android messaging application.

The planned release includes:

- User authentication.
- Message sending.
- Message synchronization.
- File sharing.
- Notifications.

The team initially begins implementation without establishing clear requirements or a shared development workflow.

After several weeks, problems emerge. 😟

## 🔍 Step 1 — Identify the Symptoms

- Developers implement overlapping features.
- Some requirements are misunderstood.
- Important bugs are discovered late.
- Pull Requests remain unreviewed.
- Integration breaks existing functionality.
- The release date becomes uncertain.

## 🧠 Step 2 — Root Cause Analysis

The underlying problems include:

1. No clearly prioritized backlog.
2. Poor task ownership.
3. Missing acceptance criteria.
4. Inconsistent testing.
5. No reliable integration pipeline.
6. Insufficient progress visibility.

The problem is not simply that developers are writing code slowly.

The team lacks a reliable engineering workflow.

## 📋 Step 3 — Introduce a Development Process

The team defines:

- Product objectives.
- Functional requirements.
- Non-functional requirements.
- Acceptance criteria.
- Release milestones.

## 🏃 Step 4 — Organize Work

The team adopts a lightweight Scrum workflow.

Sprint Goal:

Deliver reliable basic text messaging.

The backlog includes:

```text
[ ] Message data model
[ ] Message API
[ ] Message persistence
[ ] Message UI
[ ] Message validation
[ ] Automated tests
[ ] Integration verification
```

## 🌳 Step 5 — Introduce GitHub Workflow

Each task receives an Issue.

Developers create feature branches.

Changes are submitted through Pull Requests.

Reviewers check correctness, architecture and security.

## 🔧 Step 6 — Introduce CI

The CI pipeline runs:

- Formatting checks.
- Static analysis.
- Unit tests.
- Integration tests where configured.
- Production build checks.

A failing required check blocks the normal merge workflow.

## 🧪 Step 7 — Define Completion Criteria

A feature is not considered complete merely because its code exists.

It must satisfy the agreed acceptance criteria and Definition of Done.

## 📊 Step 8 — Evaluate the Results

The team now has:

- Better visibility.
- Clearer responsibilities.
- Earlier defect detection.
- More reliable integration.
- Improved release planning.

### Engineering Trade-offs

| Improvement | Benefit | Cost |
|---|---|---|
| Requirements documentation | Less ambiguity | Documentation effort |
| Scrum workflow | Regular planning and feedback | Event overhead |
| Pull Request reviews | Better code quality | Review time |
| Automated CI | Earlier defect detection | Pipeline maintenance |
| Acceptance criteria | Clear completion conditions | Upfront analysis |

### 🚀 Engineering Lesson

A successful software project requires more than good code.

It requires a repeatable process for turning requirements into tested, maintainable and deliverable software.

---

# 🧪 24. Practical Lab — Manage a Software Project with GitHub

Now simulate a professional development workflow.

## Step 1 — Create a Project

Use your own GitHub repository or create a separate practice repository.

Example project:

```text
Student Management System
```

## Step 2 — Define the Objective

```text
Objective:

Build an application that allows users to manage
student information and attendance.
```

## Step 3 — Create Issues

Create these GitHub Issues:

```text
Issue #1: Implement student model

Issue #2: Create student registration API

Issue #3: Implement attendance calculation

Issue #4: Add automated tests

Issue #5: Write project documentation
```

## Step 4 — Define Acceptance Criteria

Example for attendance calculation:

```text
Acceptance Criteria:

1. Accept attended and total class counts.
2. Reject negative values.
3. Reject attended > total.
4. Reject total = 0.
5. Calculate the correct percentage.
6. Include automated tests.
```

## Step 5 — Create a Feature Branch

```bash
git switch -c feature/attendance-calculation
```

## Step 6 — Implement the Feature

```python
def calculate_attendance(attended, total):
    if total <= 0:
        raise ValueError("Total must be positive")

    if attended < 0 or attended > total:
        raise ValueError("Invalid attendance values")

    return attended / total * 100
```

## Step 7 — Write Tests

```python
import pytest

from attendance import calculate_attendance


def test_attendance_percentage():
    assert calculate_attendance(8, 10) == 80


def test_zero_total():
    with pytest.raises(ValueError):
        calculate_attendance(0, 0)


def test_attended_greater_than_total():
    with pytest.raises(ValueError):
        calculate_attendance(11, 10)
```

## Step 8 — Commit and Push

```bash
git add .

git commit -m "feat: add attendance calculation"

git push -u origin feature/attendance-calculation
```

## Step 9 — Create a Pull Request

Your Pull Request should contain:

- What changed.
- Why it changed.
- How it was tested.
- Related Issue.
- Known limitations.

## Step 10 — Review and Merge

Review the code.

Run tests.

Resolve review comments.

Merge only after required checks pass and project policies are satisfied.

## Step 11 — Document the Feature

Update README or relevant technical documentation.

### Lab Completion Criteria

- [ ] Define project objective.
- [ ] Create GitHub Issues.
- [ ] Write acceptance criteria.
- [ ] Create a feature branch.
- [ ] Implement functionality.
- [ ] Write automated tests.
- [ ] Commit changes.
- [ ] Push branch.
- [ ] Create Pull Request.
- [ ] Perform code review.
- [ ] Verify CI.
- [ ] Update documentation.

---

# 🧩 25. Engineering Challenge — Plan a Complete Android Release

Imagine you are coordinating development of an Android application.

The next release should include:

- Login.
- User profiles.
- Offline data access.
- API synchronization.
- Notifications.
- Security improvements.

Create a development plan.

## Challenge A — Requirements

Identify:

- Functional requirements.
- Non-functional requirements.
- Security requirements.
- Acceptance criteria.

## Challenge B — Architecture

Define:

- UI layer.
- Domain layer.
- Data layer.
- Backend API.
- Database.
- Authentication system.

## Challenge C — Planning

Divide the release into logical milestones.

Example:

```text
Milestone 1 — Authentication
Milestone 2 — User Profiles
Milestone 3 — Offline Storage
Milestone 4 — Synchronization
Milestone 5 — Notifications
Milestone 6 — Release Verification
```

## Challenge D — Development Workflow

Define:

- Branching strategy.
- Issue templates.
- Pull Request requirements.
- Code review rules.
- Testing requirements.

## Challenge E — CI/CD

Decide which checks must pass before merging.

## Challenge F — Release Management

Define:

- Version number.
- Release notes.
- Deployment process.
- Rollback strategy.
- Monitoring requirements.

### Advanced Question

If the application has a critical authentication vulnerability immediately before release, should the team release on schedule?

Explain your decision using:

- Security risk.
- User impact.
- Release criteria.
- Remediation.
- Verification.

---

# 📝 26. AKTU Examination Preparation

## Important Short Questions

**Q1. Define SDLC.**

SDLC is a structured process for planning, developing, testing, deploying and maintaining software.

**Q2. What is requirement analysis?**

Requirement analysis is the process of identifying, understanding and documenting software requirements.

**Q3. What is SRS?**

Software Requirements Specification is a document describing the functional and non-functional requirements of a software system.

**Q4. Define Agile.**

Agile is an adaptive software-development approach emphasizing collaboration, frequent delivery and responsiveness to change.

**Q5. What is Scrum?**

Scrum is a lightweight framework that helps teams develop and deliver value through iterative work.

**Q6. What is a Sprint?**

A Sprint is a fixed-length period during which a Scrum Team works toward a Sprint Goal and produces a usable Increment.

**Q7. What is Kanban?**

Kanban is a method for visualizing and improving workflow, including controlling work in progress.

**Q8. What is CI?**

Continuous Integration is the practice of frequently integrating code changes and automatically validating them.

**Q9. What is regression testing?**

Regression testing verifies that existing functionality continues to work after software changes.

**Q10. What is software maintenance?**

Software maintenance involves modifying software after delivery to correct defects, adapt to changes, improve functionality or prevent future problems.

## Important Long-Answer Questions

1. Explain the phases of SDLC with a diagram.
2. Discuss the importance of requirement analysis.
3. Explain functional and non-functional requirements.
4. Describe the Waterfall Model with advantages and disadvantages.
5. Explain the Iterative and Incremental Models.
6. Discuss Agile software development.
7. Explain Scrum roles, events and artifacts.
8. Differentiate Scrum and Kanban.
9. Explain different software testing levels.
10. Discuss software deployment and maintenance.
11. Explain Continuous Integration and Continuous Deployment.
12. Discuss the importance of project estimation.
13. Explain software risk management.
14. Discuss GitHub-based collaborative development.

## Interview Questions

1. What is the purpose of SDLC?
2. Why is requirement analysis important?
3. What is the difference between HLD and LLD?
4. What is the difference between functional and non-functional requirements?
5. Explain Agile and Waterfall.
6. What is a Sprint Goal?
7. What is the purpose of a Daily Scrum?
8. What is the Definition of Done?
9. What is the difference between Scrum and Kanban?
10. What is CI/CD?
11. Why are Pull Requests important?
12. What is regression testing?
13. What is a deployment rollback?
14. How do you prioritize engineering tasks?
15. How would you manage a software release?

---

# 🧠 27. Interactive Knowledge Check

Try answering before checking the correct options. 😄

### Challenge 1 📋

What does SDLC stand for?

A. Software Design Logic Code  
B. Software Development Life Cycle  
C. System Data Link Control  
D. Software Deployment Language Code

### Challenge 2 🧩

Which requirement describes what the system must do?

A. Functional requirement  
B. Non-functional requirement  
C. Hardware constraint  
D. Performance metric

### Challenge 3 📐

What is the purpose of an SRS?

A. Store executable files.  
B. Describe software requirements.  
C. Compile source code.  
D. Manage Git branches.

### Challenge 4 ⚡

Which development approach emphasizes iterative delivery and adaptability?

A. Waterfall only  
B. Agile  
C. Assembly programming  
D. Manual deployment

### Challenge 5 🏃

What is a Sprint?

A. A fixed-length period of Scrum work.  
B. A Git command.  
C. A testing framework.  
D. A database table.

### Challenge 6 👥

Who is accountable for maximizing product value in Scrum?

A. Product Owner  
B. Database Administrator  
C. Compiler Engineer  
D. End User

### Challenge 7 📌

Which method emphasizes visualizing work and controlling WIP?

A. Kanban  
B. Waterfall  
C. Assembly language  
D. Binary search

### Challenge 8 🧪

Which testing type checks interactions between components?

A. Integration testing  
B. Unit testing only  
C. Syntax checking only  
D. Formatting

### Challenge 9 🔧

What is the primary purpose of CI?

A. Automate integration validation.  
B. Delete source code.  
C. Replace all developers.  
D. Disable testing.

### Challenge 10 🚀

What is the main distinction between Continuous Delivery and Continuous Deployment?

A. Continuous Delivery generally retains a release approval step; Continuous Deployment automatically deploys qualifying changes.
B. They both mean manual testing only.
C. Continuous Delivery requires no builds.
D. Continuous Deployment means no production environment.

---

# 📚 28. Important Terminology

| Term | Meaning |
|---|---|
| SDLC | Software Development Life Cycle |
| SRS | Software Requirements Specification |
| Requirement | Expected system behavior or constraint |
| HLD | High-Level Design |
| LLD | Low-Level Design |
| Agile | Adaptive software-development approach |
| Scrum | Lightweight development framework |
| Sprint | Fixed-length Scrum iteration |
| Product Backlog | Ordered list of product work |
| Sprint Backlog | Sprint Goal and selected work with a delivery plan |
| Increment | Usable product outcome |
| Definition of Done | Shared quality criteria |
| Kanban | Workflow visualization and improvement method |
| WIP | Work in Progress |
| CI | Continuous Integration |
| CD | Continuous Delivery or Continuous Deployment, depending on context |
| Pull Request | Proposed repository change |
| Code Review | Evaluation of proposed code changes |
| Regression Testing | Verification of existing functionality |
| Deployment | Releasing software into an environment |
| Rollback | Returning to a previous known state or release |
| Lead Time | Elapsed time across a defined delivery interval |
| Cycle Time | Elapsed time from work start to completion |
| ADR | Architecture Decision Record |
| Milestone | Defined project or release objective |

---

# 🛤️ 29. Career Connection — Android, Linux & Open Source

## 🐧 Linux Development

Large open-source projects require disciplined collaboration.

You should understand:

- Issue tracking.
- Patch submission.
- Code review.
- Testing.
- Release planning.
- Regression prevention.

## 📱 Android Engineering

Android development involves several layers of project management:

- Feature planning.
- UI implementation.
- Backend integration.
- Compatibility testing.
- Security verification.
- Release management.

A working application is not necessarily a release-ready application.

## 💻 Systems Engineering

Systems projects require careful handling of:

- Hardware compatibility.
- Build environments.
- Kernel configurations.
- Device testing.
- Regression testing.
- Release artifacts.

## 🌍 Open-Source Contribution

When contributing to an existing repository:

1. Read the contribution guidelines.
2. Understand the architecture.
3. Inspect existing Issues.
4. Identify a suitable task.
5. Discuss unclear requirements.
6. Create a focused branch.
7. Implement the change.
8. Add tests.
9. Submit a Pull Request.
10. Respond to review feedback.

## 🎓 GSoC Preparation

A successful open-source contributor should demonstrate more than programming ability.

You should also demonstrate:

- Consistent communication.
- Ability to understand existing code.
- Reliable issue handling.
- Testing discipline.
- Documentation skills.
- Ability to break large tasks into smaller deliverables.
- Ability to accept and implement review feedback.

These are important professional engineering skills.

---

# 🏁 30. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Explain SDLC.
- [ ] Describe all major SDLC phases.
- [ ] Understand feasibility analysis.
- [ ] Differentiate functional and non-functional requirements.
- [ ] Explain SRS.
- [ ] Write a user story.
- [ ] Define acceptance criteria.
- [ ] Differentiate HLD and LLD.
- [ ] Explain Waterfall.
- [ ] Explain Iterative and Incremental development.
- [ ] Explain Agile.
- [ ] Understand Scrum.
- [ ] Identify Scrum accountabilities.
- [ ] Explain Scrum events.
- [ ] Understand Scrum artifacts.
- [ ] Explain Kanban.
- [ ] Understand WIP.
- [ ] Use GitHub Issues.
- [ ] Understand Pull Requests.
- [ ] Explain code review.
- [ ] Understand CI/CD.
- [ ] Understand software testing levels.
- [ ] Explain deployment strategies.
- [ ] Understand software maintenance.
- [ ] Explain project estimation.
- [ ] Understand engineering metrics.
- [ ] Identify project risks.
- [ ] Design a basic development workflow.

---

# 🎓 Final Engineering Takeaway

Software engineering is not simply the process of writing code.

It is the process of converting a real-world problem into a reliable software product through planning, requirements, architecture, implementation, testing, deployment and continuous improvement.

Remember:

```text
             Real-World Problem
                     |
                     v
                  Planning
                     |
                     v
               Requirements
                     |
                     v
                 Architecture
                     |
                     v
                Development
                     |
                     v
                   Testing
                     |
                     v
                 Deployment
                     |
                     v
                Maintenance
                     |
                     v
              Continuous Growth
```

**A professional engineer does not merely ask, "How do I write this code?" They also ask, "What problem are we solving, how should the team build it, how will we verify it, and how will we maintain it?"** 🚀

---

## 📌 Module 08 Progress

**Chapter 21 completed.**

You have covered:

- SDLC.
- Requirements engineering.
- SRS and acceptance criteria.
- HLD and LLD.
- Software development models.
- Agile methodology.
- Scrum.
- Kanban.
- GitHub project management.
- Code reviews.
- CI/CD.
- Project estimation.
- Engineering metrics.
- Risk management.
- Technical documentation.

**Next Chapter: Chapter 22 — Software Testing Fundamentals, Test Automation, Test-Driven Development (TDD) & Quality Engineering.**
