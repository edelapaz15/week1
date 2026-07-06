# Day 3 Exit Ticket — Version Control and Teamwork

**Module IV** · The software development lifecycle (SDLC); Git (commit, branch, merge); Markdown; code review
**~10 minutes · Not graded · Anonymous is fine**

> Git is new to most people on day one. If commits, branches, or merges are still hazy, that's normal — just tell us.

---

## Quick Recap (5 questions)

**1. (Multiple choice)** In Git, what is a **commit**?

- A. A live website where your code runs
- B. A saved snapshot of your project at a point in time, with a message describing the change
- C. A way to delete your repository
- D. A type of programming language

**2. (Multiple choice)** Why would a developer create a **branch** before making a change?

- A. To permanently rename the project
- B. To work on the change in isolation without disturbing the stable version, then merge it back when ready
- C. Because branches are required to type any code
- D. To make the computer run faster

**3. (Short answer)** What is a **merge conflict**, in plain terms — when does Git ask *you* to step in?

**4. (Short answer)** Markdown: how would you make a word **bold**, and how would you write a level-1 (top) heading?

**5. (Explain in your own words)** What is the purpose of a **code review**, and name one thing that makes feedback *constructive* rather than discouraging?

---

## Muddiest Point

What's the **one thing** from today that's still fuzzy? (Commit vs. branch vs. merge, conflicts, remotes/pull requests, Markdown, code review — anything.)

---

## Connect It

Today we treated CivicTrack's docs as a team artifact — version-controlling its README, branching, and reviewing a change. Think of a document or process from your **prior work** that several people edited (a policy, a form, a shared report). How did your old workplace handle "who changed what" and conflicting edits — and how does Git's approach compare?

---

<details>
<summary><strong>Instructor Answer Key</strong> (review before Day 4 — collapsed for in-class use)</summary>

**1.** B — a commit is a saved snapshot plus a message. Reinforce the "save point / labeled checkpoint" mental model.

**2.** B — a branch isolates work from `master` so changes can be developed and tested, then merged back. (Parallel work + safety.)

**3.** A merge conflict happens when two branches changed the *same* lines (or one edited what another deleted) and Git can't decide automatically, so it marks the spot and asks a human to choose the correct result. Listen for "same lines changed two ways → human resolves."

**4.** Bold: wrap in double asterisks or double underscores — `**word**` (or `__word__`). Level-1 heading: a single `#` followed by a space — `# Title`. Accept either bold syntax.

**5.** *Purpose:* catch bugs early, share knowledge, keep quality/consistency, manage technical debt — not to judge the person. *Constructive feedback:* specific, kind, focused on the code not the author, explains the "why," suggests an alternative, acknowledges what's good. Any one solid trait is full credit.

**Muddiest Point / Connect It:** Not graded. Merge conflicts and the branch→merge flow are the classic Day 3 fuzzy spots — re-demo if they recur. Strong "Connect it" answers often surface real document-versioning pain ("emailing v7_FINAL_final.docx"), which is a great hook for tomorrow.

</details>
