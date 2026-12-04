---
name: architecture
description: Shapes a change to the parts of a system, naming the parts, their dependencies, who owns which data and the contracts, and citing every current reader and writer of each owned item with what becomes of it. Use when a change adds, splits or rewires parts; not for tracing code that is not changing.
---

# Architecture

Change: $ARGUMENTS

A structure that is only drawn can look sound while the code disagrees. Settle who owns what by looking at who touches it today, and give every one of them a future before any part is called finished. Only the project's own files and what you can read or run count as evidence; a statement in the request that sounds right is a claim to test.

If nothing came with this and the conversation holds no change, return a result saying so, with nothing shaped.

## 1. Decide whether there is a shape to make

Say in one sentence what the change does to the parts: adds one, splits one, merges some, moves data or responsibility between them, or changes who talks to whom.

If it does none of these (a new field inside one part, a rename, a fix, a request that only asks how existing code behaves), write one line saying so and why, then stop: no parts, no owners, no contracts.

Two questions belong to other skills: how the running system copes with load and failure (system-design), and the interface of one part taken alone (module-design). Note such a question under Open questions and go on with the rest.

Read the README, any glossary and any decision records for the area first. Name parts with the project's own nouns.

Ends when the change is one sentence, or the line saying there is nothing to shape has been written.

## 2. List what gets an owner

List each piece of data, or other state, that the change gives an owner: a table or column, a file, a cache, a queue, a setting, a derived copy such as a search index or a report. One line each: what it is, where it lives now, and who is to own it.

When the request describes the result in absolute terms ("one owner", "everything else just asks it", "only X writes it"), keep the phrase as a claim and test it in step 3. It is not a fact yet.

Ends when every item has a name, a home today and an intended owner.

## 3. Find every reader and writer

For each item, find every place that reads or writes it now. Search by what the code would have to do as well as by the item's name, since the project may spell it differently, and look beyond the application code:

- templates and views, SQL and report files, scheduled jobs, import and export tools, scripts run by hand;
- derived copies, such as an index or cache built from the item, and anything reading the same stored bytes from another language;
- settings or switches controlled from elsewhere, and code whose behavior depends on when it runs.

For a path you cannot settle by searching (a value handed on through a queue, a registry, a string-built lookup), call Skill(follow-code) with that one question and use what it returns, marks included. Call it only for such a path, and once per question.

Give each place a line: `path:line`, or a range, with whether it reads or writes. Open the file and read it before listing the place; never list one you have not opened, and never invent one. A search that finds nothing is a valid answer: write where you looked.

A name can be shared by unrelated things. A column with the same name on another table is a different item: list it apart as not counted, with its path, and do not make it a reader or writer.

Now test each claim from step 2 against the list. When several places write behind the intended owner, say which, with their lines, and say that the claim does not hold as stated.

Ends when each item has its list of places with lines, the look-alikes are set apart, and each claim is marked held or not held.

## 4. Say what becomes of each

Give every place its own future. There are four:

- **stays**: it keeps working as it does, because the change does not reach it;
- **moves**: the code goes to another part, or is rewritten to run there;
- **goes through a contract**: it keeps its job but reads or writes only by a named call or event on the owner's contract (name it; "asks the owner" is not one);
- **is removed**: its job is gone or is done by the owner, and the old code is deleted.

Decide places one at a time. A reader that must see a consistent value differs from one that can read a stale copy; a writer that adds to a count differs from one that overwrites it. One rule for all readers and one for all writers means you have not looked.

When old users of a contract are being replaced, give each a future in this same change rather than leaving both old and new paths alive, unless something outside the project still depends on the old one.

A place whose future only a person can settle is an open question, with who can settle it. That covers code that says someone must be asked before it changes, tools run by people outside the code, and anything another team or an outside system uses. Do not give it a settled future as if it were decided. A place for which you have no future is an open question too, never left off the list.

Ends when every place carries one of the four or is an open question.

## 5. Name the parts and their contracts

From the items and their futures, write the shape after the change:

- each part, and the data it owns;
- which part depends on which, as arrows read in one direction; where two depend on each other, say so and what should change;
- for each pair that talks, the contract: what is asked or sent, what comes back, what happens when it fails or the value is not there, and which side may change what.

A contract exists to be depended on. Add a cut with a contract only where two things really differ across it, such as a stand-in and the real one, or two callers with different needs. A single implementation behind a contract that nothing varies is only indirection: leave it out and say why.

Check the shape against step 4. Every place that goes through a contract appears in one. Every item has one owner, and each writer that acts behind that owner has a future that makes it so, or is an open question.

Ends when the parts, the arrows, the owners and every pair's contract are written, and each future from step 4 is found in them.

## 6. Contested choices

If a choice inside the shape is contested or costly to undo, such as which part owns an item, or whether two parts merge, call Skill(compare-designs) with that one choice and the shape so far, and carry its pick into the result with its decision line. Do not call it for a choice nobody disputes.

If the user settled a choice in this conversation that is lasting and hard to reverse, call Skill(record-choice) with the choice and the user's words. A shape you are proposing is not settled: in a fresh subagent nothing has been settled by the user, so do not call it there, and list the choices worth recording in the result.

Neither is called twice for the same question, and neither calls this skill back.

Ends when each contested choice has a pick or is an open question, and each settled lasting choice has been handed over or listed.

## 7. Recheck and write the result

Pick the places the shape depends on most and open their lines again. Confirm that each line says what you wrote and that the number is right. Fix or re-mark any that fail.

Write the result in the format in [result.md](result.md). Describe the shape and stop: do not start building it, and give no code.

## Limits

- Read only. Change no file in the project and save nothing. The one exception is the record that Skill(record-choice) writes as its own job.
- In a fresh subagent, ask the user nothing and launch no reviewers; return open questions in the result.
- Typed alone, report the result in the conversation and stop.
- Called by another skill, hand the result back to it.
