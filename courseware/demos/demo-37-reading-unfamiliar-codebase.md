# Demo 37: Reading an Unfamiliar Codebase

**Module:** VIII
**Topic:** Building for the Future
**Estimated Time:** 15 minutes
**Related reading:** [Bridging Theory to Practice](../docs/Module-08-Building-for-the-Future/01-bridging-theory-to-practice.md)

## Objective

Students will learn how to orient themselves in a new, unfamiliar codebase by examining file structure, locating the entry point, reading documentation, and tracing a feature from the user interface through to the data layer. This demo models the developer's mindset when approaching code you didn't write.

## Setup/Prerequisites

- A web browser open
- GitHub or GitLab accessible
- A text editor (VS Code) ready to view code
- A simple, well-structured open-source project prepared (we recommend TodoMVC vanilla JavaScript implementation or a basic Express.js example app)
- Familiarity with basic file structures and basic HTML/JavaScript/Node.js

**Recommended Project:** https://github.com/tastejs/todomvc/tree/master/examples/vanilla-es6 (TodoMVC in vanilla JavaScript) or a simple Express.js starter app like https://github.com/expressjs/express/tree/master/examples

---

## Step-by-Step Script

### Part 1: The First Instinct—Read the README (2 minutes)

**Talking Point:** "When you land on a project you've never seen before, your first instinct should be to read the README. It's like the instruction manual. Someone took the time to tell you what this project does and how to get it running. That's a gift—use it."

Open the browser and navigate to the project on GitHub. Show the top of the repository page.

**Talking Point:** "Look what we see here: a title, a description, and right below it, a file called README.md. Every good open-source project starts with this. It answers: 'What is this?' 'How do I use it?' and 'How do I contribute?'"

Scroll down and read aloud the key sections of the README:
- **What the project does:** "This is a to-do application..."
- **How to install/run it:** "Clone the repo, open the HTML file in a browser..."
- **What technologies it uses:** "Vanilla JavaScript, HTML, CSS..."

**Talking Point:** "Now we have context. We know this is a simple to-do app written in plain JavaScript. There's no build step, no framework—just code that runs in the browser. This is a good beginner project because we can trace the code easily."

---

### Part 2: Scan the File Structure (2 minutes)

**Talking Point:** "Next, we look at the file structure. How are the files organized? This tells us a lot about how the developer thinks and where to find things."

Show the file tree of the project. Point out:

```
├── README.md
├── index.html
├── css/
│   └── app.css
├── js/
│   ├── app.js
│   ├── helpers.js
│   └── store.js
└── package.json (if present)
```

**Talking Point:** "I see a few patterns: HTML in the root, styles in a `css/` folder, JavaScript in a `js/` folder. This is conventional—it's how many web developers organize things. Once you know this pattern, you can navigate any similar project."

**Talking Point:** "Also notice: there's an `index.html` at the root. That's almost always the entry point for a web app. That's where we start. And there are separate files for different concerns—one for the main app logic, one for helpers, one for data storage. That tells me the developer cared about organization."

---

### Part 3: Find and Open the Entry Point (2 minutes)

**Talking Point:** "Let's open the entry point. For a web app, that's usually `index.html`. Let's see what it looks like."

Click on `index.html` or open it in the editor view. Show the full file.

```html
<!DOCTYPE html>
<html>
  <head>
    <title>TodoMVC</title>
    <link rel="stylesheet" href="css/app.css">
  </head>
  <body>
    <section class="todoapp">
      <header class="header">
        <h1>todos</h1>
        <input class="new-todo" placeholder="What needs to be done?" autofocus>
      </header>
      <!-- More HTML elements here -->
    </section>
    <script src="js/app.js"></script>
  </body>
</html>
```

**Talking Point:** "Here's the entry point. It's a standard HTML file. Notice what's at the bottom: a `<script>` tag that loads `js/app.js`. That's our starting point for the JavaScript. Everything flows from there."

**Talking Point:** "The HTML shows the structure of the page: there's an input field where you type your to-do, and there are sections for the list. This is the UI. Now let's follow the JavaScript to see what happens when someone types into that input."

---

### Part 4: Trace a Feature from UI to Data (6 minutes)

**Talking Point:** "Let's trace what happens when a user types a to-do and hits Enter. We'll follow the code from the HTML input, through the JavaScript logic, and down to where the data is stored. This is how you understand any codebase: you pick one feature and follow the trail."

#### Step 4a: Open app.js

Open the main app.js file. Scroll to the top and find where the input field is being listened to.

```javascript
class App {
  constructor() {
    this.todos = [];
    this.todoList = document.querySelector('.todo-list');
    this.todoInput = document.querySelector('.new-todo');
    this.todoInput.addEventListener('keyup', this.addTodo.bind(this));
  }

  addTodo(e) {
    if (e.key === 'Enter' && this.todoInput.value.trim()) {
      const newTodo = {
        id: Date.now(),
        title: this.todoInput.value,
        completed: false
      };
      this.todos.push(newTodo);
      this.render();
      this.todoInput.value = '';
    }
  }

  render() {
    this.todoList.innerHTML = '';
    this.todos.forEach(todo => {
      const li = document.createElement('li');
      li.textContent = todo.title;
      this.todoList.appendChild(li);
    });
  }
}

const app = new App();
```

**Talking Point:** "Here's the chain: The input field is selected (`this.todoInput`). We attach an event listener to it that listens for the 'keyup' event—when the user presses a key. When they press Enter, the `addTodo` method runs."

**Talking Point:** "In `addTodo`, we create a new object with an ID, a title, and a completed status. Then we push it into `this.todos`—that's our in-memory data store. Finally, we call `render()` to update the page."

**Talking Point:** "The `render()` method loops through `this.todos` and displays each one on the page. So the chain is: HTML input → keyup event → JavaScript function → add to array → redraw the page. That's the feature. Now let's look at where the data lives."

#### Step 4b: Check for Persistence (store.js)

**Talking Point:** "We've traced the feature through the app logic. But where does the data really live? If you refresh the page, the to-dos would disappear because we're only storing them in memory. Many apps save to something called local storage or a database. Let's see if this one does."

Open or search for a `store.js` or similar file.

**Talking Point:** "Some projects have a separate file that handles data. This keeps the data logic separate from the UI logic. It's a pattern called 'separation of concerns.' Let's see if that's happening here."

If the project uses localStorage:

```javascript
// store.js
class Store {
  save(todos) {
    localStorage.setItem('todos', JSON.stringify(todos));
  }

  load() {
    const stored = localStorage.getItem('todos');
    return stored ? JSON.parse(stored) : [];
  }
}
```

**Talking Point:** "Here it is. The `Store` class handles saving and loading. It uses `localStorage`, which is browser storage. When you add a to-do, it gets saved to `localStorage` so it persists even after you close the browser."

**Talking Point:** "So the full chain is now complete: HTML input → JavaScript event → update in-memory array → save to localStorage → redraw the page. If you refresh, the data loads from localStorage. That's how data flows through the app."

---

### Part 5: Identify the Patterns You've Learned (2 minutes)

**Talking Point:** "Let's step back. What patterns did we just identify that will help us understand any codebase?"

Summarize on screen or on a whiteboard:

1. **Start with the README.** It explains the project's purpose and setup.
2. **Examine the file structure.** Look for patterns like `src/`, `js/`, `components/`. These tell you how the developer organizes their thinking.
3. **Find the entry point.** For web apps, it's often `index.html`. For Node.js, it's often `index.js` or the file listed in `package.json` under `main`.
4. **Pick a feature and trace it.** Start at the UI, find the event listener, follow the function calls, and see where the data ends up.
5. **Look for separation.** Is logic separated into different files? (app logic, UI, data storage, helpers) This makes code easier to understand.

**Talking Point:** "These patterns apply to big projects too. The first time you open a real-world codebase, you'll feel overwhelmed. But you're not reading everything. You're following one trail, like Hansel and Gretel following breadcrumbs. Once you understand one feature end-to-end, the rest of the code makes more sense."

---

## Key Points to Emphasize

- **Start with the README, not the code.** Context is your best friend when diving into unfamiliar projects.
- **File structure reveals design philosophy.** The way files are organized tells you how the developer thinks about modularity and separation of concerns.
- **Tracing a feature end-to-end builds confidence.** Pick one simple feature and follow it from UI to data. That one trace teaches you more than scanning random files.
- **Every project has a trail.** Look for event listeners, function calls, and data storage patterns. These traces exist in every codebase—once you know how to follow them, you can navigate anywhere.

---

## Common Questions

**Q: What if the README is missing or unhelpful?**
A: Great question! Some projects have poor documentation. In that case, look for a `CONTRIBUTING.md` file or check the project's wiki. If that fails, look at the file structure and pick a feature to trace. You'll often understand the project better by reading the code than by reading old docs anyway.

**Q: How do I know which file to open first if there's no clear entry point?**
A: Look for `index.html`, `index.js`, `main.js`, or `app.js`. If the project has a `package.json`, check the `main` field—that tells Node.js which file to start with. If it's a Python project, look for `main.py` or `app.py`. Entry points follow conventions, and learning these conventions is half the battle.

**Q: What if I get lost tracing the code and don't understand a function?**
A: That's completely normal. Leave a comment in the code ("need to understand this part") and come back to it. Or search for how that function is used elsewhere in the codebase—sometimes seeing it in context helps. You don't have to understand everything right away. Understanding 80% is enough to be productive.
