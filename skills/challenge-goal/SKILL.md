---
name: challenge-goal
description: Challenges a request by restating its goal, checking each claim it rests on against the project, and answering proceed, change or drop. Use when a request names its own fix, or asks whether a plan is the right one.
---

# Challenge the goal

A request often arrives with its cause and its fix already decided. Find out whether that is the right problem before anyone details or builds it. The project is the evidence: its code, docs, measurements, decision records and history. How likely a claim sounds is not evidence.

## 1. Restate the goal

Write, in one or two sentences, what the person wants to be true when this is done, without the fix they named. Name that fix on its own line.

If the request fits more than one goal, list them (two or three), with what in the project would tell them apart, then pick the likeliest and say why.

Ends when the goal is written and would still make sense if the named fix were dropped.

## 2. List the claims

Number every claim the idea depends on, stated or implied: the cause it blames, how it says the system behaves, the harm it reports (cost, users, sales), that the thing asked for does not exist yet, and that the named fix would reach the goal.

Ends when no claim is missing whose failure would sink the idea.

## 3. Check each claim against the project

Read and search for each one. Search by meaning, not only by the request's words. Mark it with exactly one of:

- **Supported**: name what supports it, with its path and line, or the output.
- **Contradicted**: quote the contradicting line word for word, with its path and line.
- **Only asserted**: nothing in the project shows it either way. Say where you looked.

A conclusion you reasoned your way to, rather than read, is only asserted, and is labelled as your inference. A measurement supports a claim only once you have checked what else it could reflect: errors, skipped work, another step, noise.

While searching, also note whether what is asked for already exists, and whether the same idea was turned down before; if it was, quote the reason.

Ends when every numbered claim carries one mark and its citation or the places searched.

## 4. List what is left open

Questions the project can answer, answer yourself in step 3. Choices that belong to a person (what the product should do, taste, priorities, trade-offs) go in the result as open decisions: what is already settled, then the exact question. Do not ask them.

Ends when each open decision is written as a question someone could answer in a line.

## 5. Answer

Give exactly one answer:

- **Proceed**: the claims the goal and the fix need are supported, or the rest do not change the choice. With nothing against it, say so; do not make up objections.
- **Change**: say to what. Name the smallest change that reaches the restated goal, and the claim marks that point to it. "Establish the claim first, then decide" is a change, with the check to make.
- **Drop**: the goal is already met, the case rests on a contradicted claim with no other reason left, or it was turned down before for a reason that still holds.

A fix that depends on a contradicted claim is never proceed.

Ends when the result closes on one answer and its reason.

## The result

Write it in the format in [result.md](result.md) and return it.

- Change nothing: no edits, no new files, no notes saved. Anything worth keeping goes in the result.
- Ask the user nothing. The caller, or the user reading the result, takes up the open decisions.
- In a fresh subagent, launch no reviewers or other agents; return the open questions with the result.
- Typed alone, report the result in the conversation and stop. Do not start the fix.
- Called by another skill, hand the result back to it.
