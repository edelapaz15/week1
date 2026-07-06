# Demo 38: AI Coding Assistant

**Module:** VIII
**Topic:** Building for the Future
**Estimated Time:** 15 minutes
**Related reading:** [Bridging Theory to Practice](../docs/Module-08-Building-for-the-Future/01-bridging-theory-to-practice.md)

## Objective

Students will see a realistic interaction with an AI coding assistant (a chat tool like ChatGPT or Claude, an inline tool like GitHub Copilot, or an in-editor agent like Cursor or Claude Code), learn to evaluate the output critically, understand where AI excels and where it fails, and practice editing AI-generated code. The goal is to demystify AI tools and show that they augment, not replace, human judgment and understanding.

## Setup/Prerequisites

- Access to an AI coding tool: a chat assistant (ChatGPT, Claude, Gemini) in a browser, and/or an in-editor assistant (GitHub Copilot, Cursor, Claude Code) in VS Code
- VS Code or another text editor for viewing and editing code
- An account set up and ready to use the AI tool
- Familiarity with basic JavaScript or Python (we'll use one of these languages in the demo)
- A clear, specific coding problem prepared to send to the AI (see examples below)

**Recommended AI Tools (2026):**
- **Chat assistants:** ChatGPT (GPT-4-class models), Claude (e.g., the Sonnet/Opus family), Google Gemini
- **In-editor / inline completions:** GitHub Copilot (autocompletes as you type, right in VS Code)
- **In-editor agents:** Cursor, Claude Code (can read your files, run commands, and edit across a project—often by @-mentioning files for context)

> **Note on model names:** AI models update constantly. Rather than memorizing a specific version (the old `gpt-3.5-turbo` and `gpt-4` names are already retired or superseded), pick whatever current flagship model your tool offers. The techniques in this demo work the same regardless of which model is behind the curtain.

**Prepared Prompts to Use:**
- "Write a JavaScript function that validates an email address"
- "Write a Python function that finds the most common word in a list of strings"
- "Write JavaScript to fetch data from an API and display it in a table"

---

## Step-by-Step Script

### Part 1: Set Up and Show the Tool (1 minute)

**Talking Point:** "Today, AI coding assistants are everywhere, and they come in a few flavors. There are chat tools like ChatGPT and Claude where you describe what you want and paste code back and forth. There are inline tools like GitHub Copilot that autocomplete code as you type, right inside VS Code. And there are in-editor agents like Cursor and Claude Code that can actually read your project files—you @-mention a file to give it context—run commands, and make edits across multiple files for you. They're free or cheap, and they're not going away. Let's learn how to use them effectively."

**Talking Point:** "Here's the important thing: These tools are assistants. They're not replacing you. You still need to understand what the code does, spot bugs, and decide if it's appropriate. Think of it like a calculator. A calculator is amazing at math, but if you don't understand math, a calculator is useless to you."

Open your chosen tool (a chat assistant like ChatGPT or Claude works well for this walkthrough; if you have an in-editor agent like Cursor or Claude Code, you can demo the same ideas there) so everyone can see it on screen.

**Talking Point:** "Let's do a real example. I'm going to ask the AI to write a function that validates an email address. This is a common task in web development. Let's see what it produces."

---

### Part 2: Write a Clear Prompt (2 minutes)

**Talking Point:** "The quality of the AI's output depends almost entirely on the quality of your prompt. A vague prompt gets a vague answer. A clear, specific prompt gets a useful answer. Let's be specific."

Type this prompt into the AI (or similar—adjust based on your chosen tool):

```
Write a JavaScript function that validates whether a string is a valid email address.
The function should:
- Accept a string as input
- Return true if it's a valid email, false otherwise
- Handle edge cases like spaces, missing @, or multiple @ symbols
- Include a comment explaining the logic
- Keep it simple—don't over-engineer it

Show me the function and explain what it does.
```

**Talking Point:** "Notice what I did: I was specific about the language (JavaScript), the task (email validation), the edge cases to handle, and the format I want (include comments, keep it simple). I'm giving the AI guardrails. That makes the output much better."

Send the prompt and wait for the response.

---

### Part 3: Review the Output (3 minutes)

**Talking Point:** "Here's what the AI gave us. Let's read it carefully. We're not going to accept it blindly. We're going to evaluate it like a professional code reviewer."

The AI will likely return something like:

```javascript
function validateEmail(email) {
  // Basic email validation using regex
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return emailRegex.test(email);
}

// Example usage:
console.log(validateEmail("user@example.com"));    // true
console.log(validateEmail("invalid.email@"));      // false
console.log(validateEmail("no-at-sign.com"));      // false
console.log(validateEmail("has spaces@example.com")); // false
```

**Talking Point:** "Okay, let's break this down. The AI wrote a function that uses a regular expression—a regex—to validate emails. The regex pattern checks: 'does this string have characters, then an @, then more characters, then a dot, then more characters?' If yes, it's probably an email."

**Talking Point:** "What did the AI get right? It returns a boolean (true/false). It has comments. It handles some edge cases like spaces. It includes examples. That's all good stuff."

**Talking Point:** "But here's the thing: This is a regex. And regexes are notoriously hard to understand. If you can't read that pattern `/^[^\s@]+@[^\s@]+\.[^\s@]+$/`, you shouldn't use this code. You won't be able to maintain it or fix it. So let's ask the AI for something simpler."

---

### Part 4: Ask for Clarification and Iteration (3 minutes)

**Talking Point:** "This is where AI assistants shine: you can ask follow-up questions. You're having a conversation, not just getting a one-time answer. Let's ask for a version without regex—something we can understand."

Send a follow-up prompt:

```
That's helpful, but I don't understand regex. Can you write the same function without using regex?
Use simple string methods like indexOf() or split() instead.
Explain your approach step by step.
```

The AI will provide something like:

```javascript
function validateEmail(email) {
  // Simple email validation without regex

  // Check if there's exactly one @ symbol
  const atIndex = email.indexOf('@');
  if (atIndex === -1 || email.lastIndexOf('@') !== atIndex) {
    return false; // No @ or multiple @
  }

  // Split into local and domain parts
  const [localPart, domainPart] = email.split('@');

  // Check that both parts have content
  if (!localPart || !domainPart) {
    return false; // Empty before or after @
  }

  // Check that domain has a dot (like example.com)
  if (!domainPart.includes('.')) {
    return false; // No dot in domain
  }

  return true;
}

// Example usage:
console.log(validateEmail("user@example.com"));    // true
console.log(validateEmail("invalid@"));            // false
console.log(validateEmail("nodomain.com"));        // false
```

**Talking Point:** "Much better! Now I can understand every line. The AI walks through the logic step by step. This is code I could maintain because I understand what's happening."

**Talking Point:** "And notice: the AI didn't get offended that I asked for a different approach. It just gave it to me. This is the ideal workflow. You ask, it delivers, you evaluate, and you iterate."

---

### Part 5: Spot Issues and Edit (3 minutes)

**Talking Point:** "Now, let's put on our code reviewer hat. Is this function perfect? Let's test it mentally."

Run through test cases aloud:

```
validateEmail("user@example.com")     // Should be true ✓
validateEmail("user@example")         // Should be false ✓ (no dot in domain)
validateEmail("@example.com")         // Should be false ✓ (empty local part)
validateEmail("user@.com")            // Should be false ✓ (empty domain before dot)
validateEmail("user@example.c")       // Returns true ✗ (has a dot, but single-letter TLD?)
```

**Talking Point:** "Here's a gap: the function allows `user@example.c`, which is technically a valid format but might not be a real domain. Real email validation is surprisingly hard. You could add more checks—like 'the part after the dot must be at least 2 characters'—but the question is: how strict do you need to be?"

**Talking Point:** "For a real app, you'd probably do a simple check like this one, then send a confirmation email to make sure the address actually exists. That's the real validation. The function is good enough for a first pass."

Ask the AI for one more refinement:

```
One more thing: make sure the part after the final dot (the domain extension like .com or .io)
is at least 2 characters long. Can you add that check?
```

The AI will add:

```javascript
// Check that the domain extension (after the last dot) is at least 2 characters
const lastDotIndex = domainPart.lastIndexOf('.');
const extension = domainPart.substring(lastDotIndex + 1);
if (extension.length < 2) {
  return false; // Extension too short
}
```

**Talking Point:** "Perfect. Now the function is better. We started with a regex we didn't understand, asked for something simpler, reviewed it, found a gap, and asked for a fix. That's the real workflow with AI. You're not just accepting code—you're collaborating and improving it."

---

### Part 6: Key Insights and Warnings (1 minute)

**Talking Point:** "Let's talk about what we learned by doing this."

Summarize on screen:

**What AI is Good At:**
- Writing boilerplate quickly
- Suggesting multiple approaches
- Explaining code
- Generating test cases
- Handling syntax you forgot

**What AI is Bad At:**
- Understanding your specific business logic
- Writing complex algorithms from scratch
- Optimizing performance
- Security-critical code (always review!)
- Making architectural decisions

**Talking Point:** "The danger is when developers just copy-paste AI output without reading it. That's how security bugs get into production. That's how inefficient code ships. You have to stay engaged. You have to understand what you're using."

**Talking Point:** "Also remember: AI was trained on public code. Some of that code is bad. AI can't tell the difference between good code and bad code. It just predicts what's likely. So you need good judgment."

---

### Part 7: Show One More Real Example (2 minutes)

**Talking Point:** "Let's do a second quick example to show where AI really shines: boilerplate and pattern generation."

Send a prompt:

```
I need a JavaScript class for a simple shopping cart. It should:
- Add items to the cart
- Remove items
- Calculate the total price
- Get the cart contents
Include the code and a usage example.
```

The AI will generate a complete class. Show it briefly.

**Talking Point:** "Look at this. The AI wrote a complete, well-structured class in seconds. Would I have written it differently? Maybe. Would I spend 5 minutes writing this myself? Probably. This is where AI saves time. It's not doing anything magical—it's just applying patterns it's seen millions of times."

**Talking Point:** "I'd review it, test it, maybe tweak the method names to match my style, but the hard work is done. That's how AI fits into your workflow: it handles the routine stuff so you can focus on the hard thinking."

**Talking Point (optional, if you have an in-editor agent):** "If you're using an in-editor agent like Cursor or Claude Code, you wouldn't even copy-paste—you'd @-mention the relevant files for context and ask it to add the shopping cart class directly, then review the diff it proposes before accepting. Same critical-review mindset, less copy-paste. And inline tools like Copilot suggest this kind of boilerplate as you type, which you accept or reject one chunk at a time. Whatever the form factor, the rule is identical: read it, understand it, test it before you trust it."

---

## Key Points to Emphasize

- **AI is a tool that augments your thinking, not a replacement for it.** You must understand the code you use, even if AI wrote it.
- **Iteration is the key to good outputs.** Ask follow-up questions, ask for alternatives, ask for explanations. Treat it like a conversation, not a vending machine.
- **Prompt quality matters.** Specific, detailed prompts get better results. Vague prompts get vague code.
- **Always review, test, and understand.** Security-critical code, business logic, and algorithms deserve human scrutiny. Don't ship AI-generated code you haven't read.

---

## Common Questions

**Q: Won't AI replace programmers?**
A: In the near term, AI makes programmers more productive. In the long term, nobody knows. But here's what we know for sure: programmers who know how to use AI well will be more valuable than those who don't. And programmers who don't understand code—who just copy-paste from AI—will struggle no matter what. So learn to use AI as a tool, but keep building your own skills.

**Q: What if the AI gives me code that's wrong?**
A: It happens. AI confidently generates plausible-looking code that doesn't work. That's why you test, review, and stay skeptical. Run the code. Check edge cases. Read the output line by line. If something seems off, ask the AI to explain it or rewrite it differently. And if you're still unsure, Google it or check documentation.

**Q: Is it cheating to use AI to write code?**
A: Not in the real world. Professional developers use tools all the time. IDE autocomplete, Stack Overflow, documentation—these are all tools. AI is just another tool. The thing that matters is whether you understand what you're shipping and whether it solves the problem. If you use AI as a learning aid—asking it to explain code, rewrite code differently, or help you understand a concept—that's educational and professional. If you blindly copy-paste and ship it without understanding—that's risky, regardless of whether AI wrote it.
