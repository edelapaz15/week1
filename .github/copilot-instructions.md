# GitHub Copilot Instructions

This is the **courseware repository** for *How Modern Programmers Think* (course `PT28604`) — a
5-day, ~35-hour introductory programming course for adult career-changers, and week 1 of a 6-week
program. It is **content, not an application**: there is no app build or test suite. "Correct" means
pedagogically sound, internally consistent, and conformant to the conventions below.

> **📖 The authoritative guide is [`CLAUDE.md`](../CLAUDE.md) in the repo root.** Read it before making
> non-trivial changes. This file is a condensed companion; `CLAUDE.md` is the source of truth.

## Repository shape

```
README.md · CLAUDE.md
courseware/
  teaching-plan.md          ⭐ master orchestration doc — modules → topics → demos → activities → days
  docs/Module-0X-Name/      00-overview.md + NN-topic-slug.md  (the "textbook")
  docs/glossary.md          "The Decoder Ring" — term definitions
  activities/               activity-NN-slug.md   (20, student exercises)
  demos/                    demo-NN-slug.md        (38, verbatim instructor scripts)
  assessments/              day-N-exit-ticket.md   (5, formative, not graded)
  course-project/           CivicTrack running example + data/ (CSVs + schema.md)
  slides/  md/(source) pptx/(generated) pdf/(generated) utils/(container toolchain)
```

## The parts relate — change one, reconcile the others

- **`teaching-plan.md` is the hub.** Read it first, reconcile it last. Adding/removing/renumbering any
  demo, activity, topic, or module means updating it **and** the index tables in the root `README.md`
  and the relevant subfolder `README.md`. These tables must always agree.
- **Numbering is global and sequential:** demos 1–38, activities 1–20, modules I–VIII (Roman in prose,
  `Module-0X` zero-padded in folders), topic files `NN-` zero-padded. Prefer appending; inserting
  mid-sequence is a renumber-everything event.
- **Cross-links are load-bearing:** demos/activities carry a `Related reading:` link to their docs
  topic. Fix all links when moving or renaming files.

## Conventions to preserve

- **Progression bands — match new examples to the band:** Modules I–III lead with plain
  English/pseudocode; IV–VI = transitional (real Git/SQL commands + pseudocode); VII–VIII = real
  JavaScript/Java. These describe the *primary* vehicle, not a hard ban — brief, clearly-labeled
  "same idea in a real language" previews and code-*reading/review* exercises (e.g., Activity 10) may
  use real code earlier. Avoid unlabeled JS/Java a learner must *write from scratch* before Module VII.
  Keep Java preview-level.
- **CivicTrack** (in `course-project/`) is the default example — a 311-style city service-request
  system. Prefer it over inventing new domains; keep its schema, CSVs, and SQL mutually consistent.
- **Motifs:** `🤖 Working with AI` always pairs a capability with a verify-the-output discipline;
  `🔗 Course Project Thread` callouts open module overviews; anchor concepts to prior careers; add new
  jargon to `docs/glossary.md`.
- **Voice:** plain-English, encouraging, analogy-driven, for an anxious beginner. Define jargon.
- **Assessments are formative and non-punitive** — never add grading or ranking.
- **Conform to the nearest sibling file** of the same type; copy its structure (headers, section order).
  See `CLAUDE.md` §5 for the per-artifact templates.

## Platform & tooling

- Windows-first; terminal examples default to **PowerShell**. Git *teaching* examples use the
  **`master`** branch name (the repo's own default branch is `main`).
- Cross-platform scripts ship as `.sh` + `.ps1` pairs. Containers use **podman** by default.
- **Slides:** edit only `slides/md/*.md` (pandoc `--slide-level=2`: `#` = section divider, `##` =
  content slide; no `---` rules, no images). `pptx/` and `pdf/` are **generated — never hand-edit**.
  Regenerate from `slides/utils/` via `./convert.sh` or `.\convert.ps1`.
