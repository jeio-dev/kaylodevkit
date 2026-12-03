---
name: stress-rules
description: Tests a product's states and rules by setting every state against every event in a table where each cell cites a rule, a line of code, or says nobody decided, and turns each undecided cell into a question. Use when rules or states are unclear; not for wording alone.
---

# Stress the rules

A list of rules reads as complete however many cases it leaves out, and the code answers every case somehow, decided or not. Do not trust that the rules cover everything: lay out every case, and show what decides each one.

The decisions are the user's. You find the cases nobody decided and ask about them. You never pick the outcome for one.

## 1. Collect the rules

Take rules from the request first, then search the project for the rest: docs, specs, tickets, tests, comments and config that state what should happen. For each rule, write its number or a short label, what it says in one sentence, and where it was agreed (file, date, who) as that source states it. If a source does not say where a rule was agreed, write "agreement not stated". Do not count a rule you inferred from the code.

Ends when every rule has a source and an agreement note, or you have written that no rules were found and where you looked.

## 2. List the states and events

Start from the states and events the request names. Then read the rules and the code for others: the values of a status field, an enum or a type, the branches of a switch, the transitions in a config. Add each one found, and mark it as "not in the request".

If one word is used for more than one state or event, or two words for one, call Skill(define-terms) for it. Stop at the proposed entry and its question; write nothing and wait for no answer. The word goes into the result as an open question, and the cells it affects stay "nobody decided" until it is settled.

Ends when both lists are written, each item with where it came from.

## 3. Find what the code decides

For each event, find the code that handles it, then the line that decides the outcome for each state. Where the deciding code is more than one function you have read in full, or is reached through a lookup, a registry, an event name or a queue, call Skill(follow-code) with a question naming the event and the states, and use its marks: a line it read is cited as read, and one it inferred is cited as inferred.

A line that only throws, returns a default or falls through to "no rule" does not decide a case. Note it, because it is where the code shows nobody did.

Ends when each state-and-event pair has a line that decides it, or a note that none does.

## 4. Fill the table

Make one row per state and one column per event, from the two lists. Do not merge rows, drop an event, or leave a cell empty. Fill each cell with the outcome and its citations:

- **rule and code agree**: the outcome, the rule with where it was agreed, and the line.
- **rule only**: the rule with where it was agreed, and the line that should carry it out, or "no line carries it out".
- **code only**: the line, marked "code only, no rule".
- **rule and code disagree**: both outcomes, the rule with where it was agreed and the line, marked "disagree".
- **nobody decided**: no rule covers it and no line decides it. Cite the catch-all line, if there is one.

Ends when every cell is filled.

## 5. Turn gaps into questions

Write one question for every "nobody decided" cell: name the state and the event, and ask what should happen. Cells that raise the same choice may share a question that names each of them. Do not suggest an answer, do not choose a default, and do not describe what the code happens to do as though it were the answer.

Add a question for each disagreement, asking which of the two is right. Add the open questions about words from step 2.

Ends when every "nobody decided" cell appears in a question.

## 6. Check the table, then return it

Before writing the result:

- count the cells: states times events, none empty;
- check that each cell cites a rule, a line, or says nobody decided;
- check that each "disagree" cell cites both sides;
- check that each "nobody decided" cell is in a question and none is answered.

Fix what fails. Write the result in the format in [result.md](result.md).

- Typed alone, give the result in the conversation and stop. Nothing waits for an answer.
- Called by another skill, hand the result back to it.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents. The questions go in the result.

## Limits

- Read only. Change no file, create none, and save nothing; everything goes in the result.
- Skill(follow-code) and Skill(define-terms) are the only calls, each made only when a step above needs it, and neither is called again from inside the other.
