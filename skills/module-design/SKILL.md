---
name: module-design
description: Shapes one part's interface, depth and test seams, rewriting every real caller against the proposal and saying what each must still know. Use when the shape of an interface is in question, before any code changes; not for deciding which parts should exist.
---

# Module design

A part is well shaped when its callers learn little and get much from it. An interface is easy to sketch and hard to trust, so the proof is the callers: each real one rewritten against the proposal, with what it still has to know written beside it. All of that goes in the result, never in the code.

Work on the one part the request names. If it names several, or a whole system, take the one whose interface is in question and say which you left; if you cannot tell which, return that as an open question.

## 1. Find the real callers

A caller is code in the project that uses the part today. Search by the part's names and by what it does, since code can reach it another way:

- imports and calls by name, checks and tests included (list those apart: step 5 needs them);
- lookups made at run time: configuration, registries, names built from strings;
- scripts run by hand, scheduled jobs, and other tools or languages that read the files, tables, logs or formats the part writes;
- code further down the line that depends on its timing, its order, or a side effect it leaves.

Give each caller its `path:line` and one line on what it uses the part for.

A roadmap line, a TODO, a plan, or a guess that something will use the part later is not a caller. List such things apart as planned, with where each was said, and do not rewrite them.

With no real caller yet, say so at the top of the result and take the callers from the Spec if one is given, otherwise from the request. Mark each as taken from there. If neither names one, make none up: shape the part from its own job, rewrite nothing, and put the missing callers under open questions.

Ends when each real caller has a place in the project, and planned ones are listed apart.

## 2. Read what each caller must know today

For each caller, write what it has to do or know to use the part. That is more than signatures:

- which pieces it calls, and in what order;
- what it sets up first, and what it keeps between calls (an open connection, a cache, a count);
- how it handles failure, and which failures;
- what it reads that the part wrote;
- anything it depends on that is not in a call: timing, a file's name, a format.

Then note what every caller repeats, which could move inside, and where callers differ, which any new interface must still allow.

Ends when each caller has its list and the repeats and differences are written.

## 3. Propose the shape

If two or more shapes would fit and what the callers need pulls them apart, call Skill(compare-designs) once, giving it the callers' needs from step 2 as the criteria, and carry on from its pick. Do not call it when one shape clearly wins, or when you were reached from it. Otherwise propose one shape.

Write the interface out: names, arguments, what comes back, rules about order, how it fails, what must be configured. Shape it so that:

- there are fewer operations than callers use today, the inputs are simpler, and more of the difficulty sits inside;
- imagining the part gone shows where the difficulty returns: in many callers, and the part earns its place; nowhere, and it only passes calls on, so fold it into whatever it forwards to;
- a layer with one caller, or an adapter with a single implementation, is folded in;
- each piece of state has one owner, and each job has one way to be done;
- outside data is checked and converted once, where it enters, and framework or transport types do not show in what the part exposes;
- names come from the project's glossary, if it has one.

Judge by what a caller must learn for what it gets, not by how large the inside is. A part built inside from many small pieces can still be deep; one whose interface is about as big as its work is shallow.

Each difference between callers from step 2 either has a way through the new interface or is named as dropped, with the reason.

Ends when the interface is written, or the pick of the comparison is adopted and written out.

## 4. Rewrite every caller

For each real caller, write its code against the proposed interface, in the result: the calls it would now make, shown, with its failure handling and anything it keeps between calls carried over. "It would call the new function" is not a rewrite.

Under each, write **Still knows**: what that caller must still know about the part's insides, as one concrete thing (a file it reads, a failure it must handle, a reuse it relies on), or "nothing" with the reason. If a caller still needs much, the interface may be wrong: go back to step 3 once, then keep what you have and say so.

A caller you do not rewrite is named with the reason (dead code, generated, to be deleted, belongs to another part). Say what happens to today's pieces once every caller has moved: which go and which stay. This holds only when nothing outside the project uses them; say if you cannot tell.

Ends when every real caller is rewritten with its **Still knows**, or named with a reason.

## 5. Name the seams

A seam is a place where a check can meet the part without reaching inside it. Callers and checks should meet the part at the same place: a check that must reach past the interface means the shape is wrong, so go back to step 3 once if that has not been done.

For each seam, write where it is, what stands behind it in a check, what a check there catches and what it misses. Rules:

- Stand-ins go only at the outer edge: outside services, the clock, randomness, and sometimes the database or the file system. Never fake the project's own parts.
- Sort what the part depends on, since it decides the stand-in: pure work in memory is used as it is; a thing with a local stand-in runs against it; the project's own service over a network gets a real version and an in-memory one; a third party's service is handed in and replaced by a fake.
- A seam earns its place only when two versions can stand behind it, usually the real one and a check's. With only one it is an extra hop: drop it.
- A part may have a seam of its own inside, for its own checks. Do not expose it because checks use it.
- If no seam can reproduce a real problem as callers meet it, say so: that gap is a finding about the shape.

For each existing check that reaches inside (by patching names inside callers, for example), say what becomes of it: moved to a seam, or dropped because a seam covers it. Do not edit it.

Ends when the seams are named with what each catches and misses, and each existing check that reaches inside has its fate.

## The result

Write it in the format in [result.md](result.md) and return it.

- Change nothing and save nothing: no file in the project is created or edited.
- Ask the user nothing. Open questions go in the result.
- In a fresh subagent, launch no reviewers. A comparison's option makers are not reviewers.
- Typed alone, report the result in the conversation and stop. Do not make the change.
- Called by another skill, hand the result back to it.
