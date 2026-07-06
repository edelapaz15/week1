# Day 2 Exit Ticket — Tools of the Trade

**Module III** · Operating systems, the command line / PowerShell, VS Code, and smart research practices
**~10 minutes · Not graded · Anonymous is fine**

> A quick check on today's tools. If a command or feature didn't click yet, say so — that's exactly what we want to know.

---

## Quick Recap (5 questions)

**1. (Multiple choice)** What does an **operating system** do, at the most basic level?

- A. It writes your code for you
- B. It manages the computer's hardware and resources so programs (and you) can use them
- C. It is the same thing as a web browser
- D. It only matters for servers, not personal computers

**2. (Multiple choice)** In PowerShell, you want to see *what folder you are currently in*. Which is the right idea?

- A. Print the current directory / working location (e.g., `pwd` / `Get-Location`)
- B. Delete the current folder
- C. Restart the computer
- D. Open the file in a browser

**3. (Short answer)** What is the **PATH** environment variable for? (Why does it matter when you type a command like `git` or `code`?)

**4. (Short answer)** Name **one** VS Code feature or shortcut from today that makes editing faster (for example: the integrated terminal, multi-cursor, the command palette, extensions, or a keyboard shortcut).

**5. (Explain in your own words)** We said "about half of programming is knowing how to look things up." Describe one *smart research* habit from today for getting un-stuck (e.g., how to read an error message, write a good search query, or evaluate a Stack Overflow answer).

---

## Muddiest Point

What's the **one thing** from today that's still fuzzy? (A command, a VS Code feature, the terminal, PATH — anything.)

---

## Connect It

A CivicTrack developer sets up a workspace just like the one we built today: a terminal, VS Code, and an organized project folder. Describe one piece of *your* setup from today — a folder structure, an extension, a shortcut — and how it would help you stay organized on a real project.

---

<details>
<summary><strong>Instructor Answer Key</strong> (review before Day 3 — collapsed for in-class use)</summary>

**1.** B — the OS manages hardware and resources (CPU, memory, files, devices) and provides the interface programs and users rely on.

**2.** A — print/show the current working directory (`pwd` or `Get-Location` in PowerShell). The point is recognizing the *concept* of "where am I in the file system," not exact syntax.

**3.** PATH is the list of folders the system searches to find an executable when you type its name. If a tool's folder isn't on PATH, the command "isn't recognized" even though it's installed. Listen for "where the system looks for programs/commands."

**4.** Any real feature: integrated terminal, multi-cursor editing, the command palette (Ctrl/Cmd+Shift+P), the file explorer, search across files, extensions, IntelliSense, or a specific shortcut. Reward a concrete, correctly described one.

**5.** *Listen for:* reading the actual error message text, searching with specific keywords / the error string, including language/tool and version, checking dates and accepted answers, preferring official docs, and not blindly pasting code. Any one solid habit is full credit.

**Muddiest Point / Connect It:** Not graded. PATH and the terminal are the usual fuzzy spots on Day 2 — if they recur, demo them again in tomorrow's warm-up. Note that Day 5 depends on toolchains set up today (Node, JDK, Git auth); a muddy "PATH" signal here is worth resolving before Friday.

</details>
