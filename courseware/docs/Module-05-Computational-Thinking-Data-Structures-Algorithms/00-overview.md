# Module V: Computational Thinking, Data Structures, and Algorithms

## Module Overview

Welcome to Module V—the heart of programming logic. This module bridges the gap between how you think about solving problems and how computers execute those solutions. You'll learn the foundational concepts that every programmer relies on, regardless of programming language, and understand why these concepts matter for building effective software.

Unlike Modules III and IV where you focused on basic syntax and program structure, Module V takes you deeper into **how to think like a programmer**. You'll explore the mental frameworks that expert programmers use to break down complex problems, organize information efficiently, and write logic that works correctly and performs well.

This module is structured around three core pillars:
1. **Computational Thinking** - the problem-solving framework that underlies all programming
2. **Data Structures** - how to organize information so it's accessible and efficient
3. **Algorithms** - how to design step-by-step solutions that solve problems correctly

By the end of this module, you'll understand not just *how* to write code, but *why* programmers structure code the way they do.

> **🔗 Course Project Thread: CivicTrack**
> You'll apply these pillars to [CivicTrack](../../course-project/README.md), our running citizen service-request example. Decomposing its "submit a request" workflow into clear steps is computational thinking in action; deciding how to model a request, its category, and its status is exactly the data-structure reasoning this module builds. The thinking you practice here is what turns a vague feature request into code that works.

## Learning Objectives

Upon completing Module V, you will be able to:

- **Define computational thinking** and identify its four pillars (decomposition, pattern recognition, abstraction, algorithm design)
- **Apply decomposition** to break complex business problems into manageable programming tasks
- **Recognize patterns** in data and processes to inform algorithm design
- **Use abstraction** to focus on relevant details while ignoring unnecessary complexity
- **Choose appropriate data structures** (arrays, objects, stacks, queues, sets) for different problem scenarios
- **Write control flow logic** using conditionals and loops to handle complex decision-making
- **Understand algorithm efficiency** through basic Big O notation and know when linear vs. binary search is appropriate
- **Recognize the relationship** between data structure choice and algorithm efficiency
- **Translate pseudocode concepts** into understanding of how real programming languages implement these ideas
- **Apply the problem-solving cycle** (understand, plan, implement, review) to programming tasks

## Module Topics

### Topic 1: Problem-Solving with Computational Thinking
*Problem-solving framework: decomposition, pattern recognition, abstraction, and algorithm design*

In this topic, you'll learn the mental framework that programmers use before they write any code. Computational thinking is a universal problem-solving approach used in business, science, and countless other fields—programming is just one application. You'll explore how to break problems down, recognize patterns, abstract away complexity, and design step-by-step solutions. This topic also addresses common thinking errors and introduces flowcharts and pseudocode as tools for organizing your thoughts.

**Key Concepts:**
- Computational thinking: the four pillars
- Decomposition and problem breakdown
- Pattern recognition and its applications
- Abstraction and relevance
- Algorithm design
- The problem-solving cycle
- Pseudocode and flowcharts as thinking tools

### Topic 2: Core Data Structures
*How to organize information: arrays, objects, stacks, queues, and when to use each*

Data structures are the containers that hold information in your programs. Before you can process data or solve problems, you need to decide how to organize it. This topic covers the fundamental structures used in virtually every program: variables, arrays (also called lists), objects (also called dictionaries or maps), and briefly introduces stacks, queues, and sets. You'll learn the strengths and weaknesses of each structure and develop intuition for choosing the right tool for the job.

**Key Concepts:**
- Variables and data types
- Arrays/lists: ordered collections
- Objects/dictionaries: key-value structures
- Nested data structures
- Stacks and queues: specialized structures
- Sets: unique collections
- Choosing structures for efficiency and clarity

### Topic 3: Control Flow Mastery
*Making decisions and repeating actions: conditionals and loops in depth*

Control flow determines the order in which your code executes—it's the difference between code that runs once, code that makes decisions, and code that repeats until a condition is met. This topic covers conditionals (if/else/switch), loops (for/while), and how to combine them to build complex logic. You'll learn the pitfalls to avoid (like infinite loops) and how control flow connects to functions for writing reusable, maintainable code.

**Key Concepts:**
- Sequential, conditional, and repetitive execution
- If/else/else-if statements
- Comparison and logical operators
- Switch/case statements
- For, while, and do-while loops
- Loop control: break and continue
- Nested conditionals and loops
- Introduction to functions as logic containers

### Topic 4: Algorithm Basics
*Designing efficient solutions: search, sorting, and Big O notation*

An algorithm is a precise, step-by-step solution to a problem. This topic covers fundamental algorithms (linear search, binary search, basic sorting) and introduces the concept of algorithmic efficiency using Big O notation. You'll see why the approach to solving a problem matters just as much as getting the right answer, and understand why programmers obsess over optimization. Real-world examples show why algorithm choice impacts everything from user experience to energy consumption.

**Key Concepts:**
- What algorithms are and why they matter
- Linear search vs. binary search
- Sorting algorithms (conceptual overview)
- Big O notation: measuring algorithm efficiency
- Time and space complexity
- Algorithm design strategies
- Practical implications of efficiency choices

## How This Module Builds on Previous Learning

In Modules I and II, you developed a general understanding of how programming works and the basic concepts of variables and data types. Modules III and IV taught you to write syntactically correct programs with functions and control structures.

Module V goes deeper. It teaches you the **reasoning** behind programming decisions, not just the mechanics. You'll understand:
- Why programmers choose certain data structures
- How control flow decisions affect program behavior
- Why some solutions are better than others
- How real programming languages implement the pseudocode concepts you've learned

## How This Module Prepares You for Later Learning

The concepts in this module are foundations for everything that follows:

- **Module VI: Databases and Data Management** builds on data structure concepts, showing you how these structures scale to real-world data volumes
- **Modules VII-IX** expand on control flow and algorithms in specific programming languages
- Later modules on object-oriented programming, functional programming, and design patterns all assume you understand these fundamentals deeply

## The Transition from Pseudocode to Real Code

Throughout this module, you'll see extensive use of pseudocode. This is intentional. Pseudocode forces you to focus on the **logic** of what you're doing rather than the **syntax** of a specific language. However, we'll also include notes and examples showing how pseudocode concepts map to real programming languages like Python, JavaScript, and Java.

Think of it this way: pseudocode is the "universal language" of programming logic. Once you master these concepts in pseudocode, learning the syntax of any specific programming language becomes much easier.

## Pacing and Study Strategy

Module V is conceptually dense. We recommend:

1. **Read actively.** Don't just passively read—work through the examples. Trace through pseudocode step-by-step. Draw diagrams. Predict what will happen before reading the explanation.

2. **Think in analogies.** Each concept includes business and real-world analogies. Spend time understanding these analogies; they're not just colorful language, they're a shortcut to intuition.

3. **Review the questions.** At the end of each topic, answer the discussion and review questions. These are designed to deepen your understanding and prepare you for applying these concepts in later modules.

4. **Compare pseudocode to real code.** When notes mention how a concept maps to a real programming language, think about the differences between the pseudocode and real code. What's the same? What's different? Why?

5. **Space your learning.** This module is best learned over multiple days rather than trying to absorb it all at once. Your brain needs time to integrate these concepts.

## A Note on Language

Throughout this course, we use specific vocabulary:
- **Pseudocode:** Language-independent notation for algorithms (not actual code)
- **Algorithm:** A step-by-step procedure to solve a problem
- **Data structure:** A way of organizing data for efficient access and modification
- **Control flow:** The order in which statements are executed
- **Abstraction:** Focusing on relevant details while hiding unnecessary complexity

When these terms are used, they have specific meanings. Precision in language helps precision in thinking.

## Module Structure

Each topic in Module V includes:
- **Conceptual explanations** with real-world analogies
- **Pseudocode examples** showing how concepts work
- **Practical insights** connecting to your professional background
- **Comparisons to real programming languages** where relevant
- **Review and discussion questions** to check your understanding

You don't need to code along with this module, but you should be able to trace through pseudocode examples and explain what they do.

---

**Ready to think like a programmer?** Let's begin with Topic 1: Problem-Solving with Computational Thinking.
