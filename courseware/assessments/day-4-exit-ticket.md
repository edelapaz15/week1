# Day 4 Exit Ticket — Logic and Data

**Modules V–VI** · Computational thinking, data structures, control flow, algorithms; CSVs/spreadsheets, SQL, and APIs
**~10 minutes · Not graded · Anonymous is fine**

> Today covered the "thinking like a programmer" core *and* how data is stored and queried. If any piece is still fuzzy, say which — we can revisit it.

---

## Quick Recap (5 questions)

**1. (Multiple choice)** **Decomposition**, one of the pillars of computational thinking, means:

- A. Memorizing a programming language
- B. Breaking a big problem into smaller, manageable parts
- C. Deleting code you don't need
- D. Running a program faster

**2. (Multiple choice)** You need a collection where **order matters and you look items up by position** (item 0, item 1, item 2...). Which data structure fits best?

- A. An array (list)
- B. A single number
- C. A stack that only allows the top item
- D. None — this isn't possible

**3. (Short answer)** In one sentence, what's the difference between a **linear search** and a **binary search**? (When can you use binary search?)

**4. (Short answer · CivicTrack)** The CivicTrack data has a `requests` table with a `status` column (values like `New`, `In Progress`, `Resolved`, `Closed`). Write — or describe in words — a SQL query that returns only the requests whose status is `New`. *(A `SELECT ... FROM requests WHERE ...` sketch is fine.)*

**5. (Explain in your own words)** A web front end doesn't talk to the database directly — it calls an **API** that returns data as **JSON**. In your own words, what is an API doing in that picture, and roughly what does JSON look like?

---

## Muddiest Point

What's the **one thing** from today that's still fuzzy? (Computational thinking, a data structure, loops/conditionals, an algorithm, SQL, or APIs/JSON — anything.)

---

## Connect It

CivicTrack managers run reports like "open requests by department" or "average time to resolve." Think of a report or data question from your **prior work** (caseloads, tickets, inventory, applications processed). What columns/fields would you need, and what would the question look like as a "filter these rows" idea — the same shape as a SQL `WHERE`?

---

<details>
<summary><strong>Instructor Answer Key</strong> (review before Day 5 — collapsed for in-class use)</summary>

**1.** B — decomposition = breaking a big problem into smaller parts. (The other pillars: pattern recognition, abstraction, algorithm design.)

**2.** A — an array/list: ordered and accessed by index. (Contrast: a stack restricts you to the top item; a queue to the front — order matters but access is constrained.)

**3.** Linear search checks items one by one from the start (works on any list). Binary search repeatedly halves a **sorted** list to find the target far faster. Key condition: the data must be **sorted** to use binary search.

**4.** Any correct form, e.g.:
```sql
SELECT * FROM requests WHERE status = 'New';
```
Accept a worded description ("select the rows from the requests table where status equals New"). Listen for the right table (`requests`), the filter column (`status`), and the value (`'New'`). Exact quoting/casing not required at this level.

**5.** *Listen for:* the API is the messenger/middle layer the front end calls to read or create data; it hands back data in a structured text format. JSON = key/value pairs in braces, e.g. `{"status": "New", "category": "Pothole"}`. Reward "structured data the front end and back end exchange," not perfect syntax.

**Muddiest Point / Connect It:** Not graded. SQL `WHERE`/`JOIN` and the API/JSON idea are the common Day 4 fuzzy spots — re-demo with the CivicTrack tables if they recur. Strong "Connect it" answers (naming real fields and a filter) show the data-as-tables and filtering models transferred — a good bridge into Day 5's real code.

</details>
