# CLAUDE.md — Courseware Architecture & Authoring Guide

This file orients an AI agent (Claude Code, GitHub Copilot, or any assistant) working on this
courseware repository. It documents **how the course is designed, how the parts relate, and the
conventions every change must preserve**. Read it before editing anything.

> **Portability:** This file is written to be copied into sibling courseware repositories (the
> follow-on courses in the same program) to bring them into conformance with this project's
> structure. Sections marked **[PATTERN]** are the reusable conventions that should hold in any
> course built this way. Sections marked **[THIS COURSE]** describe values specific to *How Modern
> Programmers Think* and must be re-derived when adapting the file to another course.

---

## 1. What this repository is — [THIS COURSE]

- **Course:** *How Modern Programmers Think*
- **Course code:** `PT28604`
- **Duration:** 5 days, ~35 instructional hours
- **Audience:** Adult career-changers new to programming — government professionals being reskilled.
  Prerequisite is only computer literacy (navigate a file system, edit files).
- **Position in program:** This is **week 1 of a 6-week program**. It is the conceptual on-ramp;
  five hands-on coding courses (Web Dev, JavaScript, Node REST APIs, Angular, Java/Spring Boot)
  follow it. Design decisions point *toward* those courses.
- **Delivery:** Instructor-led with live coding, live drawing, demos, and activities. The written
  docs are a **reference**, not a script the instructor reads aloud (see the note in the root
  `README.md`).

This is a **content repository**, not a software application. There is no build step for the course
itself; the only automated pipeline is slide generation (§7). "Correctness" here means pedagogical
soundness, internal consistency, and conformance to the conventions below — not passing tests.

---

## 2. Repository map — [PATTERN]

```
/
├── README.md                 # Public landing page: schedule, day/module summary, links to everything
├── LICENSE                   # MIT for instructor code; docs are for enrolled students only
├── CLAUDE.md                 # This file
├── .github/copilot-instructions.md   # Copilot pointer to this file
└── courseware/
    ├── teaching-plan.md      # ⭐ MASTER ORCHESTRATION DOC — the single source of truth for
    │                         #   how modules → topics → demos → activities → days fit together
    ├── HowModernProgrammersThinkOutline.pdf   # Original course outline (source of record)
    ├── docs/                 # The reading — one folder per module, chaptered topic files
    │   ├── README.md         # Module directory / index (mirrors teaching-plan)
    │   ├── glossary.md        # "The Decoder Ring" — plain-English term definitions
    │   └── Module-0X-Name/
    │       ├── 00-overview.md         # Module overview: objectives, topic list, themes
    │       └── NN-topic-slug.md       # One chapter per topic
    ├── activities/           # 20 hands-on/reflective student exercises
    │   ├── README.md         # Activity directory + progression narrative
    │   └── activity-NN-slug.md
    ├── demos/                # 38 instructor-performed live demonstrations
    │   ├── README.md         # Demo directory (by number and by day)
    │   ├── Instructor-Demo-List.md
    │   └── demo-NN-slug.md
    ├── assessments/          # Daily formative exit tickets (not graded)
    │   ├── README.md
    │   └── day-N-exit-ticket.md
    ├── course-project/       # The running example threaded through the whole week
    │   ├── README.md
    │   └── data/             # Sample datasets + relational schema
    └── slides/
        ├── md/               # ⭐ SOURCE: one Markdown deck per module (pandoc)
        ├── pptx/             # GENERATED — do not hand-edit
        ├── pdf/              # GENERATED — do not hand-edit
        └── utils/            # Containerized md → pptx → pdf → merged-pdf toolchain
```

---

## 3. The five content types and how they relate — [PATTERN]

The course is one body of material seen through five artifact types. **They are cross-referenced,
not independent** — a change to one usually implies a change to others.

| Artifact | Folder | Audience | Purpose |
|----------|--------|----------|---------|
| **Docs (topics)** | `docs/Module-0X/` | Student (reference) | The prose "textbook" — one chapter per topic |
| **Slides** | `slides/md/` | Instructor (projected) | The lecture spine, one deck per module |
| **Demos** | `demos/` | Instructor (performs live) | Verbatim scripts for live coding/tool demonstrations |
| **Activities** | `activities/` | Student (does) | Hands-on or reflective exercises that apply the docs |
| **Assessments** | `assessments/` | Both | End-of-day formative checks for understanding |

### The relationship graph

- **`teaching-plan.md` is the hub.** It maps every module → its topics → the demos and activities
  that attach to each topic → which day they run on → time budgets. **When you add, remove, renumber,
  or re-scope any demo/activity/topic, `teaching-plan.md` must be updated in the same change.** It is
  the first place to look to understand the course and the last place to reconcile after editing.
- **A module** (docs folder) contains **topics** (`NN-*.md` chapters). Each topic may have **demos**
  (instructor shows it) and **activities** (student does it) hanging off it.
- **Cross-links are load-bearing.** Demos and activities carry a `Related reading:` link back to the
  docs topic they support. Docs overviews link forward to the course project. Keep these links valid
  when moving/renaming files.
- **Numbering is global and sequential**, not per-module:
  - **Demos:** 1–38, single continuous sequence across all days.
  - **Activities:** 1–20, single continuous sequence.
  - **Modules:** Roman numerals I–VIII in prose; zero-padded Arabic (`Module-01`) in folder names.
  - **Topic files:** zero-padded two-digit prefix (`00-overview.md`, `01-...`, `02-...`).
  - **Days:** 1–5.
- **Index tables exist in multiple places and must agree:** the root `README.md`, each subfolder's
  `README.md`, and `teaching-plan.md` all list the same demos/activities/modules. Renumbering means
  editing all of them. Treat divergence between these tables as a bug.

### [THIS COURSE] The day/module layout

| Day | Modules | Theme | Demos | Activities |
|-----|---------|-------|-------|------------|
| 1 | I, II | Foundations and Mindset | — | 1–5 |
| 2 | III | Tools of the Trade | 1–8 | 6–7 |
| 3 | IV | Version Control and Teamwork | 9–16 | 8–10 |
| 4 | V, VI | Logic and Data | 17–26 | 11–15 |
| 5 | VII, VIII | Real Code and Next Steps | 27–38 | 16–20 |

Module list: I Introduction to Modern Programming · II Productivity, Focus & Well-Being ·
III Development Environments & Efficiency · IV SDLC & Collaboration · V Computational Thinking,
Data Structures & Algorithms · VI Data Management · VII Programming Syntax & Logic ·
VIII Building for the Future.

---

## 4. The pedagogical spine — [PATTERN + THIS COURSE]

Two design principles govern content decisions. **[PATTERN]** the *idea* of a progression and a
running example is reusable; **[THIS COURSE]** the specific bands and example are not.

### 4a. Code-example progression — [THIS COURSE]

Complexity of code examples ramps deliberately across the week. Match new content to its band:

- **Modules I–III** — plain English and **pseudocode** as the primary vehicle.
- **Modules IV–VI** — **transitional**: real commands (Git, SQL) appear alongside pseudocode.
- **Modules VII–VIII** — **real code** in JavaScript and Java, fully explained.

These bands describe the *primary* teaching vehicle of each phase, not a hard ban on real syntax
appearing earlier. Two deliberate exceptions are allowed and already used: (1) brief, **clearly-labeled
"same idea in a real language" preview** sidebars in the earlier bands, and (2) code-**reading/review**
exercises that use real code (reading code is a first-class beginner skill, distinct from writing it —
e.g., Activity 10 in Module IV). What to avoid is unlabeled, unexplained JS/Java that a learner is
expected to *write from scratch* before Module VII. Keep the Java material (Module VII, topic 05)
**preview-level** — it is contrast, not a mastery target.

### 4b. The running project: CivicTrack — [THIS COURSE]

`course-project/` defines **CivicTrack**, a 311-style citizen service-request system for the fictional
City of Rivervale. It is the default example whenever a topic needs one, so students understand **one**
application end-to-end by Friday. Each day is another lens on it (take it apart → set up its workspace →
version-control its docs → model & query its data → write a piece of its logic → map it to the follow-on
courses). It is also the bridge to weeks 2–6.

When authoring an example and CivicTrack fits, **use CivicTrack** rather than inventing a new domain.
The sample datasets (`course-project/data/`: a messy raw CSV, a clean CSV, and a relational `schema.md`)
are the concrete backing for the Day 4 data work (Activities 14–15, Demos 21–26) — keep them internally
consistent (the schema, the clean CSV, and the SQL must describe the same tables and rows).

### 4c. Cross-cutting motifs — [PATTERN]

These recurring conventions tie the week together. Preserve them when editing and reuse them when adding:

- **🤖 Working with AI** — a consistent motif (canonical form: a `> **🤖 Working with AI:**`
  blockquote) that appears across Modules III, V, VI, VII and Demos 7, 38. Always pairs an AI
  capability with a **verify-the-output** discipline. In the glossary, a 🤖 marks AI-related terms.
- **🔗 Course Project Thread** — a blockquote callout in every module `00-overview.md` (Modules III–VII)
  that ties that module back to CivicTrack.
- **Business/prior-career analogies** — the audience are career-changers; concepts are routinely
  anchored to operations, finance, project management, etc. Keep this voice.
- **Review/Discussion questions** at the end of doc topics; **Reflection Questions** in activities.
- **The Glossary is the decoder ring** — when you introduce a jargon term in the docs, add it to
  `docs/glossary.md` (grouped by the module where it first appears).

---

## 5. Authoring conventions per artifact — [PATTERN]

Match the existing template exactly when adding a new file. The quickest way to conform is to copy the
nearest existing sibling and adapt it.

### Doc topic (`docs/Module-0X/NN-slug.md`)
- H1 title `# Topic N: <Title>`. Prose-first "textbook chapter" with `##`/`###`/`####` structure.
- Analogies to prior careers; examples obey the progression band (§4a).
- Ends with review/discussion questions. Introduce a jargon term → add it to the glossary.

### Module overview (`docs/Module-0X/00-overview.md`)
- Sections: intro paragraph, a `> **🔗 Course Project Thread**` callout, **Learning Objectives**
  (numbered, bolded lead verb), **Topic List** (with file names + key concept), How to Use, Prerequisites,
  Key Themes, and a closing "Ready to Begin?".

### Demo (`demos/demo-NN-slug.md`)
- Header block: `**Module:**`, `**Topic:**`, `**Estimated Time:**` (~12–20 min, beginner-paced — quick observational demos ~12, foundational/setup-heavy ones up to 20), `**Related reading:**` (link).
- Sections: **Objective** · **Setup/Prerequisites** · **Step-by-Step Script** (timed parts, each with
  `**Talking Point:**` lines and fenced commands/code) · **Key Points to Emphasize** · **Common Questions**
  (`**Q:**`/`A:`). Written to be delivered verbatim.

### Activity (`activities/activity-NN-slug.md`)
- Header block: `**Module:**`, `**Difficulty:**`, `**Estimated time:**`, `**Format:**` (Individual/…),
  `**Related reading:**` (link).
- Sections: **Objective** · **Background** · numbered **Part / Step** structure with fenced code ·
  **Expected Deliverable** · **Reflection Questions** · **Tips for Success**.

### Exit ticket (`assessments/day-N-exit-ticket.md`)
- Header: day theme, modules covered, `~10 minutes · Not graded`. **5 recap questions** (mixed
  MC/short/"explain in your own words") · **Muddiest Point** · **Connect It** (ties to prior work or
  CivicTrack) · a collapsed `<details>` **Instructor Answer Key** that says *what to listen for*, not
  just one right answer. Formative and non-punitive — never introduce grading/ranking.

### Slide deck (`slides/md/Module-0X-Slides.md`) — see §7 for the pipeline
- YAML front matter (`title`, `subtitle`, `author`) → title slide.
- Authored for **pandoc `--slide-level=2`**: `#` = section-divider slide (title only);
  `##` = content slide (bullets/code/tables beneath it are its body).
- **No `---` rules, no images** — headings alone drive slide breaks. Keep bullets terse.

---

## 6. Platform & tooling conventions — [PATTERN]

- **Primary teaching platform is Windows.** Terminal examples default to **PowerShell**
  (`Get-ChildItem`, etc.); the course explicitly teaches Windows Essentials (Module III).
- **Git examples use the `master` branch name** in teaching content, deliberately and consistently
  (a past change standardized `main` → `master` across the docs). Keep git *teaching* examples on
  `master`. (Note: the *repository's own* default branch is `main` — that governs repo operations,
  not lesson content.)
- **Cross-platform scripts ship in pairs:** a `.sh` (macOS/Linux) and a `.ps1` (Windows) wrapper for
  the same task (see `slides/utils/`).
- **Containers use podman by default** (Docker supported via `CONTAINER_ENGINE=docker`). Prefer Linux
  containers with host wrappers over local tool installs.
- **Line endings:** files executed *inside* the Linux container (`entrypoint.sh`, `convert.sh`,
  `Containerfile`) are forced to **LF** via `slides/utils/.gitattributes`. Do not let them become CRLF.

---

## 7. The slide pipeline — the one build step — [PATTERN]

`slides/md/*.md` (source, hand-edited) → `slides/pptx/*.pptx` → `slides/pdf/*.pdf` → merged
`slides/pdf/How-Modern-Programmers-Think-All-Slides.pdf`. The `pptx/` and `pdf/` outputs are
**generated — never hand-edit them.**

Regenerate after editing any deck, from `slides/utils/`:

```bash
./convert.sh              # macOS/Linux: build image (first run) + convert all decks
./convert.sh --no-build   # re-convert only
```
```powershell
.\convert.ps1             # Windows (PowerShell 7+)
.\convert.ps1 -NoBuild    # re-convert only
```

The pipeline is **file-driven**: every `*.md` in `md/` is converted and PDFs merge in filename
(module-number) order. Adding `Module-0X-Slides.md` needs no script edits — just re-run. Requires a
running container engine (`podman machine start` on Windows/macOS the first time).

---

## 8. Working rules for an agent editing this repo

1. **Read `teaching-plan.md` first.** It is the map. Reconcile it last.
2. **Conform to the nearest sibling.** Copy an existing file of the same type and adapt; do not invent
   a new structure. Section §5 is the checklist.
3. **Keep the index tables in sync.** Any add/remove/renumber of a demo, activity, topic, or module
   means editing every table that lists it: root `README.md`, the subfolder `README.md`, and
   `teaching-plan.md`. Divergence is a defect.
4. **Respect the progression band (§4a).** Lead with pseudocode in Modules I–VI; real JS/Java that a
   learner must *write from scratch* waits for Module VII. Clearly-labeled real-language previews and
   code-*reading/review* exercises may appear earlier.
5. **Prefer CivicTrack** for new examples; keep the datasets/schema/SQL mutually consistent.
6. **Preserve the motifs** (🤖 verify-the-output, 🔗 course-project callouts, prior-career analogies,
   glossary upkeep) and the formative, non-punitive tone of assessments.
7. **Never hand-edit generated slide outputs** (`pptx/`, `pdf/`); edit `slides/md/` and re-run the pipeline.
8. **Fix cross-links when moving/renaming files** (`Related reading:`, README links, project-thread links).
9. **Match voice:** plain-English, encouraging, analogy-driven, aimed at an anxious beginner. Avoid
   unexplained jargon — define it or link the glossary.
10. **Global numbering is sequential** — inserting a demo/activity mid-sequence is a renumbering event;
    prefer appending, or renumber everything and update all tables if insertion is required.

---

## 9. Adapting this file to a sibling course — [PATTERN]

When copying `CLAUDE.md` into another course in the program to bring it into conformance:

1. Replace all **[THIS COURSE]** values: title, course code, duration, module/day layout, the
   progression bands (§4a), and the running-project description (§4b).
2. Keep all **[PATTERN]** sections — repository map (§2), the five artifact types and their
   relationship graph (§3), the authoring templates (§5), platform/tooling conventions (§6), the slide
   pipeline (§7), and the working rules (§8) — these define what "conformance" means.
3. Re-point file/URL references and regenerate the index tables and `teaching-plan.md` for the new course.
4. Update `.github/copilot-instructions.md` only if its pointer path changes (its body should stay a
   thin reference to this file).
```
