# Teaching Plan — How Modern Programmers Think

**Course Code:** PT28604
**Duration:** Five Days (35 hours)
**Audience:** Professionals new to computer programming

---

## Time Budget

| Category | Estimated Hours |
|----------|----------------|
| Lectures / Slides | ~10 hrs |
| Activities (20 total) | ~13 hrs |
| Demos (38 total) | ~9.5 hrs |
| Breaks / Transitions / Q&A | ~3 hrs |
| **Total** | **~35 hrs** |

---

## Progression Model

The course uses a three-phase approach to code examples:

- **Modules I–III** — Conceptual foundations using plain English and pseudocode
- **Modules IV–VI** — Transitional, introducing real commands (Git, SQL) alongside pseudocode
- **Modules VII–VIII** — Real code in JavaScript and Java with full explanations

These bands describe the *primary* teaching vehicle of each phase, not a hard rule. Two deliberate exceptions appear earlier: brief, clearly-labeled *"same idea in a real language"* previews (so learners see where pseudocode is heading), and code-*reading* exercises — reading and critiquing real code is a first-class beginner skill, distinct from writing it (e.g., Activity 10's code-review simulation).

---

## Supporting Materials and Threads

Beyond the module docs, demos, and activities, the course includes connective materials that tie the week together and prepare students for the five-week coding program that follows:

- **[Course Project Thread: CivicTrack](course-project/README.md)** — one running example (a 311-style citizen service-request system for the fictional City of Rivervale) threaded through all five days, so every module is another lens on the same application. Sample [datasets](course-project/data/) (a messy CSV, a clean CSV, and a relational schema with JSON) back the Day 4 data work. Day 1 (Activity 1) takes CivicTrack apart; Day 4 models and queries its data (Activities 14–15, Demos 21–26); Day 5 (Module VIII) maps it onto the five courses that follow.
- **[Glossary — The Decoder Ring](docs/glossary.md)** — plain-English definitions of the week's jargon. Point students to it whenever a new term lands.
- **[Daily Exit Tickets](assessments/)** — short, non-graded checks for understanding for the last ~10 minutes of each day; review them before the next morning to catch gaps early.
- **Unplugged warm-up** — Activity 11 opens with "The Human Robot," a kinesthetic decomposition exercise (no computer required).
- **Read before you write** — Module VII includes a code-reading-first subsection; reading code is treated as a first-class beginner skill (revisited in Demo 37 and the follow-on courses).
- **AI woven throughout** — a consistent "🤖 Working with AI" motif appears across Modules III, V, VI, and VII (and Demos 7, 38), always paired with a verify-the-output discipline.

---

## Day 1 — Foundations and Mindset

**Modules I & II | No demos — lecture and activity driven**

### Module I — Introduction to Modern Programming

This module sets context for everything that follows: what modern programming looks like, how we got here, and why the course is designed this way.

#### Lecture Topics

| # | Topic | File |
|---|-------|------|
| 1 | Defining the Modern Programmer | `01-defining-the-modern-programmer.md` |
| 2 | Who This Course Is For | `02-who-this-course-is-for.md` |

#### Activities

| # | Activity | Description |
|---|----------|-------------|
| 1 | Anatomy of an Application | Reverse-engineer a familiar app to identify technology layers, team roles, and programming disciplines |
| 2 | Decode a Software Team | Analyze team roles in a fictional company, compare to prior career experience |

---

### Module II — Productivity, Focus, and Developer Well-Being

Establishes sustainable habits and practices before any coding begins. Treats programming as an endurance sport requiring consistent practice.

#### Lecture Topics

| # | Topic | File |
|---|-------|------|
| 1 | Organizing Your Workflow | `01-organizing-your-workflow.md` |
| 2 | Sharpening Focus and Attention to Detail | `02-sharpening-focus-and-attention-to-detail.md` |
| 3 | Staying Healthy in Tech | `03-staying-healthy-in-tech.md` |

#### Activities

| # | Activity | Description |
|---|----------|-------------|
| 3 | Design Your Developer Workspace | Audit and plan physical/digital workspace, create folder structure |
| 4 | The Focus Challenge | Practice Pomodoro Technique, research a topic, track focus patterns |
| 5 | Tech Health Plan | Create a personal well-being plan for sustainable learning |

---

## Day 2 — Development Environments and Tools

**Module III | 8 demos**

### Module III — Development Environments & Technical Efficiency

Addresses the practical tools and systems that separate experienced programmers from novices. Emphasizes that roughly half of programming involves knowing how to look things up.

#### Topic: Operating Systems Overview

| # | Topic | File |
|---|-------|------|
| 1 | Operating Systems Overview | `01-operating-systems-overview.md` |

*(No demos or activities for this topic — conceptual overview)*

---

#### Topic: Windows Essentials

| # | Topic | File |
|---|-------|------|
| 2 | Windows Essentials | `02-windows-essentials.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 1 | PowerShell Navigation and File Management | 15 min |
| 2 | Demo | 2 | Environment Variables and PATH | 15 min |
| 3 | Demo | 3 | Windows Terminal and WSL | 13 min |

---

#### Topic: Text Editors and IDEs

| # | Topic | File |
|---|-------|------|
| 3 | Text Editors and IDEs | `03-text-editors-and-ides.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 4 | VS Code Setup and Tour | 15 min |
| 2 | Demo | 5 | VS Code Productivity Features | 13 min |
| 3 | Demo | 6 | Keyboard Shortcuts and Multi-Cursor | 13 min |

---

#### Topic: Smart Research Practices

| # | Topic | File |
|---|-------|------|
| 4 | Smart Research Practices | `04-smart-research-practices.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 7 | Searching for Programming Help | 14 min |
| 2 | Demo | 8 | Browser Developer Tools | 12 min |

---

#### Topic: Leveraging Online Coding Resources

| # | Topic | File |
|---|-------|------|
| 5 | Leveraging Online Coding Resources | `05-leveraging-online-coding-resources.md` |

*(No demos for this topic — covered in lecture)*

---

#### Day 2 Activities

| # | Activity | Description |
|---|----------|-------------|
| 6 | Command-Line Treasure Hunt | Navigate directories, create files, explore environment variables |
| 7 | VS Code Power User | Install extensions, customize settings, master keyboard shortcuts |

---

## Day 3 — SDLC, Git, and Collaboration

**Module IV | 8 demos**

### Module IV — Software Development Lifecycle & Collaboration

Explores how professional teams build software together. Draws parallels between SDLC and processes students know from prior careers.

#### Topic: The Big Picture — SDLC

| # | Topic | File |
|---|-------|------|
| 1 | The Big Picture: SDLC | `01-the-big-picture.md` |

*(No demos — conceptual lecture on methodologies: Waterfall, Agile/Scrum, Kanban, Lean, DevOps)*

---

#### Topic: Working Locally with Version Control

| # | Topic | File |
|---|-------|------|
| 2 | Working Locally with Version Control | `02-working-locally-with-version-control.md` |

*(Conceptual introduction — demos follow in the next topic)*

---

#### Topic: Hands-On with Git

| # | Topic | File |
|---|-------|------|
| 3 | Hands-On with Git | `03-hands-on-with-git.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 9 | Git Setup and First Commit | 18 min |
| 2 | Demo | 10 | Viewing History and Diffs | 13 min |
| 3 | Demo | 11 | Branching and Merging | 16 min |
| 4 | Demo | 12 | Merge Conflict Resolution | 18 min |
| 5 | Demo | 13 | Remotes and Pull Requests | 18 min |
| 6 | Demo | 14 | Git Recovery Essentials | 15 min |

---

#### Topic: Writing in Markdown

| # | Topic | File |
|---|-------|------|
| 4 | Writing in Markdown | `04-writing-in-markdown.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 15 | Markdown Syntax and Preview | 12 min |
| 2 | Demo | 16 | Write a Project README | 13 min |

---

#### Topic: Collaboration and Code Quality

| # | Topic | File |
|---|-------|------|
| 5 | Collaboration and Code Quality | `05-collaboration-and-code-quality.md` |

*(No demos — lecture on code review, technical debt, and team dynamics)*

---

#### Day 3 Activities

| # | Activity | Description |
|---|----------|-------------|
| 8 | Your First Git Repository | Initialize a repo, commit, branch, merge, and view history |
| 9 | Write a Project README | Write a professional README.md using full Markdown syntax |
| 10 | Code Review Simulation | Review code snippets, identify issues, write professional feedback |

---

## Day 4 — Computational Thinking and Data Management

**Modules V & VI | 10 demos**

### Module V — Computational Thinking, Data Structures & Algorithms

The heart of programming logic — bridging how we think about solving problems with how computers execute solutions.

#### Topic: Problem-Solving with Computational Thinking

| # | Topic | File |
|---|-------|------|
| 1 | Problem-Solving with Computational Thinking | `01-problem-solving-with-computational-thinking.md` |

*(No demos — introduces decomposition, pattern recognition, abstraction, and algorithm design)*

---

#### Topic: Core Data Structures

| # | Topic | File |
|---|-------|------|
| 2 | Core Data Structures | `02-core-data-structures.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 17 | Arrays, Objects, and Indexing | 15 min |
| 2 | Demo | 18 | Stacks and Queues | 14 min |

---

#### Topic: Control Flow Mastery

| # | Topic | File |
|---|-------|------|
| 3 | Control Flow Mastery | `03-control-flow-mastery.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 19 | Conditionals and Loops | 16 min |

---

#### Topic: Algorithm Basics

| # | Topic | File |
|---|-------|------|
| 4 | Algorithm Basics | `04-algorithm-basics.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 20 | Linear vs. Binary Search | 15 min |

---

#### Module V Activities

| # | Activity | Description |
|---|----------|-------------|
| 11 | Decompose a Real-World Process | Apply four pillars of computational thinking to a familiar process |
| 12 | Data Structure Decisions | Match real-world scenarios to appropriate data structures |
| 13 | Algorithm Race | Compare linear and binary search by hand, analyze performance |

---

### Module VI — Data Management: From Spreadsheets to Databases

Introduces how data is structured, stored, retrieved, and used in programming and business contexts.

#### Topic: Foundations of Data Systems

| # | Topic | File |
|---|-------|------|
| 1 | Foundations of Data Systems | `01-foundations-of-data-systems.md` |

*(No demos — conceptual lecture on data types, storage paradigms, and when databases are needed)*

---

#### Topic: Practical Tools — CSVs and Spreadsheets

| # | Topic | File |
|---|-------|------|
| 2 | Practical Tools: CSVs and Spreadsheets | `02-practical-tools-csvs-and-spreadsheets.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 21 | CSV File Anatomy | 12 min |
| 2 | Demo | 22 | Spreadsheet Formulas and Data Issues | 15 min |

---

#### Topic: Introduction to Databases

| # | Topic | File |
|---|-------|------|
| 3 | Introduction to Databases | `03-introduction-to-databases.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 23 | SQL Basics: SELECT, WHERE, ORDER BY | 16 min |
| 2 | Demo | 24 | SQL JOIN and Aggregation | 17 min |
| 3 | Demo | 25 | CREATE TABLE and INSERT | 15 min |
| 4 | Demo | 26 | Open Data and APIs | 15 min |

---

#### Module VI Activities

| # | Activity | Description |
|---|----------|-------------|
| 14 | Build a Mini Database on Paper | Design the CivicTrack tables (departments, categories, requests), relationships, sample data, and SQL queries |
| 15 | CSV Data Detective | Find and fix data-quality issues in the messy CivicTrack service-request export |

---

## Day 5 — Programming Languages and the Path Forward

**Modules VII & VIII | 12 demos**

### Module VII — Programming Syntax & Logic

The critical transition from understanding concepts to writing real code with actual syntax and execution environments.

#### Topic: Anatomy of a Programming Language

| # | Topic | File |
|---|-------|------|
| 1 | Anatomy of a Programming Language | `01-anatomy-of-a-programming-language.md` |

*(No demos — lecture on syntax vs. semantics, compiled vs. interpreted, language categories)*

---

#### Topic: JavaScript Fundamentals

| # | Topic | File |
|---|-------|------|
| 2 | JavaScript Fundamentals | `02-javascript-fundamentals.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 27 | Browser Console and Variables | 15 min |
| 2 | Demo | 28 | Conditionals, Loops, and Functions | 16 min |
| 3 | Demo | 29 | Arrays and Array Methods | 15 min |
| 4 | Demo | 30 | Objects and Destructuring | 14 min |

---

#### Topic: Hands-On Practice in VS Code

| # | Topic | File |
|---|-------|------|
| 3 | Hands-On Practice in VS Code | `03-hands-on-practice-in-vs-code.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 31 | Create and Run JS in VS Code and the Browser | 18 min |
| 2 | Demo | 32 | VS Code Debugger | 16 min |
| 3 | Demo | 33 | Prettier and ESLint in Action | 15 min |

---

#### Topic: Modern Web Development Overview

| # | Topic | File |
|---|-------|------|
| 4 | Modern Web Development Overview | `04-modern-web-development-overview.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 34 | HTML + CSS + JS Working Together | 15 min |

---

#### Topic: Introduction to Java

| # | Topic | File |
|---|-------|------|
| 5 | Introduction to Java | `05-introduction-to-java.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 35 | Java Compile-and-Run Cycle | 20 min |
| 2 | Demo | 36 | Java Classes and JavaScript Comparison | 15 min |

---

#### Module VII Activities

| # | Activity | Description |
|---|----------|-------------|
| 16 | JavaScript Basics Workout | Complete 10 progressive JavaScript coding challenges |
| 17 | Build a Personal Webpage | Create an HTML/CSS/JS "About Me" page with interactivity |
| 18 | Debug This Code | Find and fix bugs in 5 JavaScript snippets |
| 19 | Java Meets JavaScript | Implement the same program in both languages, compare side by side |

---

### Module VIII — Building for the Future

The capstone module — crystallizes foundational concepts into integrated practice and launches students toward specialization.

#### Lecture Topics

| # | Topic | File |
|---|-------|------|
| 1 | Bridging Theory to Practice | `01-bridging-theory-to-practice.md` |
| 2 | Next Steps | `02-next-steps.md` |

| Order | Type | # | Title | Est. Time |
|-------|------|---|-------|-----------|
| 1 | Demo | 37 | Reading an Unfamiliar Codebase | 15 min |
| 2 | Demo | 38 | AI Coding Assistant | 15 min |

#### Activity

| # | Activity | Description |
|---|----------|-------------|
| 20 | My Learning Roadmap | Create a 90-day plan, choose a specialization, set up a portfolio |

---

## Activity Progression Summary

| Phase | Activities | Modules | Character |
|-------|-----------|---------|-----------|
| Foundations and Self-Awareness | 1–5 | I–II | Reflective exercises, no coding required |
| Tools and Teamwork | 6–10 | III–IV | Hands-on with command line, VS Code, Git, Markdown, code review |
| Thinking Like a Programmer | 11–15 | V–VI | Computational thinking, data structures, algorithms, SQL, data analysis |
| Writing Real Code | 16–20 | VII–VIII | JavaScript, Java, debugging, web development, personal roadmap |

---

## Demo Summary by Module

| Module | Topic Area | Demos | Est. Time |
|--------|-----------|-------|-----------|
| III | Command line, VS Code, research | 1–8 | 1 hr 50 min |
| IV | Git, Markdown | 9–16 | 2 hrs |
| V | Data structures, control flow, algorithms | 17–20 | 1 hr |
| VI | CSV, spreadsheets, SQL, APIs | 21–26 | 1 hr 30 min |
| VII | JavaScript, debugging, web dev, Java | 27–36 | 2 hrs 40 min |
| VIII | Code reading, AI tools | 37–38 | 30 min |
| **Total** | | **38 demos** | **~9.5 hrs** |

---

## Daily Overview

| Day | Modules | Lectures | Demos | Activities | Theme |
|-----|---------|----------|-------|------------|-------|
| 1 | I, II | Intro, Productivity, Well-Being | — | 1–5 | Foundations and Mindset |
| 2 | III | Dev Environments, Windows, VS Code, Research | 1–8 | 6–7 | Tools of the Trade |
| 3 | IV | SDLC, Git, Markdown, Collaboration | 9–16 | 8–10 | Version Control and Teamwork |
| 4 | V, VI | Computational Thinking, Data Management | 17–26 | 11–15 | Logic and Data |
| 5 | VII, VIII | Syntax & Logic, Building for the Future | 27–38 | 16–20 | Real Code and Next Steps |

---

## Pacing Notes and Delivery Risks

The time budget above is achievable, but it is front-loaded with optimism on Day 5. Use these notes to protect the schedule.

### Day 5 is the tightest day — plan to triage

Day 5 carries **12 demos (27–38), 5 activities (16–20), and 2 modules of lecture**. Run as-is, it overflows. Decide in advance what is core and what flexes:

| Priority | Demos | Rationale |
|----------|-------|-----------|
| **Core (always run)** | 27, 28, 31, 32, 35, 38 | Variables/console, control flow + functions, creating and running real JS in VS Code, the debugger, the Java compile-run cycle, and the AI assistant — the load-bearing "writing and running real code" demos. |
| **Flex (shorten, or assign as self-study if behind)** | 29, 30, 33, 34, 36, 37 | Array methods (29) overlap Module V; objects/destructuring (30), Prettier/ESLint (33, needs npm setup), HTML+CSS+JS (34), Java-vs-JS (36), and reading an unfamiliar codebase (37) are valuable but survivable as take-home. |

- **Activities 16 (~90–120 min) and 17 (~90 min) are large.** Start them in class, finish asynchronously, or assign as take-home with an answer key (both now ship one).
- The **Java topic (demos 35–36, Activity 19)** is preview-level. If the cohort is struggling with JavaScript, trim Java rather than cutting core JS practice.

### Module VII is the heaviest module

It introduces JavaScript **and** Java **and** the web stack **and** object orientation. Keep the Java OOP material (`05-introduction-to-java.md`) light — it is a preview, not a mastery target. Watch for cognitive overload and prioritize JavaScript fluency.

### Toolchain setup is a hidden time cost on Windows

Each of these can cost a beginner 10–15 minutes of unplanned time:

- **JDK install + PATH** (demos 35–36, Activity 19) — the #1 Windows failure point. Verify `javac -version` works *before* the Java session.
- **Node.js** (Activity 16, demos 31, 33).
- **First GitHub push auth** (demo 13) — triggers a browser OAuth popup via Git Credential Manager.

Verify toolchains during the Day 2 environment setup (Module III) so Day 5 isn't spent installing software. An online compiler/REPL is a good fallback for any student whose local setup fails.

### Where the slack is

Day 4 (9 demos, several short) and Day 3 (Git) have the most recoverable time. If Day 5 runs long, pull the Module VII web-dev or Java preview demos forward into the back half of Day 4 rather than dropping them.
