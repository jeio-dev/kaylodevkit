---
name: prototype-idea
description: Builds throwaway code to settle one question by trying it, and reports what it faked and what stays open because of that. Use when running something is faster than arguing about it.
---

# Prototype an idea

Some questions stay opinions until something runs or is put in front of someone. Build the smallest thing that settles one, keep it apart from the project, and report what it showed. Skip it when there is no question, when the design is already agreed, when the aim is to find why existing code misbehaves, and when weighing options on paper is enough.

This skill writes files as its job. Everything it writes is throwaway.

## 1. State the question

Write one question, in one sentence, before any code. Name its kind:

- **Look or feel**: layout, order, wording, a flow someone has to see.
- **Behavior**: whether it works, how long it takes, what happens on this input, which of two approaches copes.

If the kind is unclear, take it from nearby code (a server module points to behavior, a screen to looks) and write the guess down. A request holding more than one question is split: take the first and list the rest as questions for a later prototype. A request for a whole application is not a question; narrow it to the one thing in doubt.

Ends when the sentence is written, and any second question is listed instead of built.

## 2. Build it, apart

Build only what the question needs:

- **Look or feel**: one self-contained HTML file that opens by double-click, with no build step or server. Offer two or three options that differ in structure (layout, order, main control), not in colour or wording, side by side or behind one labelled switch. Fill it with the project's real content and volume, copied in; an empty page makes every option look fine.
- **Behavior**: the shortest script that exercises it, printing what happened.

Rules for the code:

- It lives in its own folder at the project root, named `prototype-<topic>`, unless the project already has a place for scratch work. Write nowhere else.
- Every file starts with a line saying it is throwaway, which question it answers, and that nothing should depend on it.
- Change no existing project file: no edits to code, config, ignore files or dependencies, and no imports of the prototype from the project. Reading the project is fine.
- Speed over quality: no tests, no abstraction, errors handled only to keep it running. Keep state in memory, and point any writes at stand-ins, never the real backend.
- If it needs more than a short sitting to build, the question is too big: go back to step 1 and narrow it.

Ends when the folder holds the thing, every file carries the marker, and a listing of the project shows nothing outside the folder changed.

## 3. Try it

Do not take your own answer on trust: it is only as good as what you saw.

- **Run it** where you can, and write down what it printed or showed. Read the answer off that, not off what you expect.
- **Cannot run or view it here**, for example a page that needs a browser: say it was not run, and say what to open and what to look for. The answer stays open until someone has.
- **A question of taste** (which looks better, feels simpler, reads clearer) is the user's to judge. Show what each option does and costs, as facts, and do not say which to pick.
- If another input, timing or amount of data could flip the answer, say which.

Ends when the result holds what was seen, or says nothing was.

## 4. List what was faked

A prototype stands in for most of the real thing. Go through data, services, timing, errors and scale, and anything else the build replaced or left out. For each, say what stood in and what stays open because of it: what the answer cannot tell you.

Ends when each faked part has its own open question, or the result says plainly that nothing was faked.

## The result

Write it in the format in [result.md](result.md) and return it.

- Say where the files are, how to start them, and that deleting the folder removes the prototype.
- Ask the user nothing. When the answer is taste, the result names the choice as the user's to make, and the caller or the user reading the result takes it up.
- In a fresh subagent, launch no reviewers or other agents; return the open question with the result.
- Typed alone, report the result in the conversation and stop. Do not build the real thing from it.
- Called by another skill, hand the result back to it.
