---
name: follow-code
description: Traces how existing code runs now, marking each step read (file and line) or inferred, and listing where the path could not be followed. Use before changing unfamiliar code, or to answer how some behavior happens; pass the question as the argument.
context: fork
---

# Follow the code

Question: $ARGUMENTS

Answer it from the project's code by following the path the program takes, one step at a time. A trace that reads well can still be wrong, so every step says how you know it.

If no question came with this, return a result saying so, with nothing traced. If the question can be read more than one way, pick the likelier reading, write it down, and go on.

## 1. Find where it starts

Find the point where the behavior in the question begins: a route, a command, a job, an event, a public function. Search by the names in the question and by what the code would have to do, since the project may call it something else. Read the README and any glossary first if they name things.

Ends when the starting point is named with its file and line, or the result says where you searched and found none.

## 2. Follow the path

From the start, open each next piece of code and read it before you describe it. Each step is one thing that happens, with exactly one mark:

- **read**: you opened the code and it says this. Give `path:line` (or a line range).
- **inferred**: you did not read it. Say what it rests on: a name, a comment, a config value, a convention, documentation.

A step you reasoned your way to is inferred, even when you are sure of it.

Calls by name are only part of the path. Also follow:

- lookups that pick the next code at run time: config files, registries, event names, string-built `require` or import paths, dependency injection. Read the lookup and cite it alongside the code it leads to;
- data handed on through a database table, a queue, a file, an environment variable or a flag;
- timing: whether each step is awaited, runs later (event, timer, queue), or can fail without the caller knowing.

Keep the steps that answer the question. A side branch the question does not need gets one line, or none.

Ends when the path reaches what the question asks about, or stops at a place you cannot follow.

## 3. List where the path was lost

For each place you could not follow, write where it is, why, and what would settle it. The usual reasons:

- dispatch whose target you could not pin down;
- generated code that is not in the project;
- another service, a library or an outside system whose code you do not have;
- missing source: a file or dependency the code names that is not there;
- a value known only at run time.

If the whole path was read, write "none".

Ends when the list is written, "none" included.

## 4. Recheck what the answer rests on

Pick the one or two steps the answer depends on most. Open their lines again and confirm that each line says what your step says and that the number is right. Fix or re-mark any step that fails.

Ends when those steps are confirmed or corrected.

## 5. Write the result

Use the format in [result.md](result.md). Describe how the code works and stop there. Behavior that looks surprising or risky is described as behavior, with its line. Leave out ratings, fixes, refactors and suggestions, even if the code looks wrong.

Questions the code could not answer and only a person can (intent, what an outside team runs) go under Open questions.

## Limits

- Read only. Change no file, create none, save nothing. Everything goes in the result.
- Ask the user nothing and start no other agents or reviewers. Return open questions in the result.
- Return the result to whoever asked. Typed alone, the result is the reply, and the work ends there.
