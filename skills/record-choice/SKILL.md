---
name: record-choice
description: Records why a settled choice was made, as a numbered decision record (ADR) in docs/adr/, once it proves hard to reverse, surprising and a real trade-off. Use when asked to write down a decision or why something was chosen, or when a skill settles a lasting choice.
---

# Record a choice

A decision record tells a later reader why the project is the way it is, so that they do not undo it by accident or argue it again. It is worth that only if its reasons are true. Every reason comes from the user's words or from a file; a gap is asked about, never filled with a reason that sounds likely.

## 1. Pin down the choice

Say in one sentence what was chosen, and over what, from what the user said or the calling skill handed over.

Then read the existing records: `docs/adr/`, or the folder the project's README or agent doc names for them. Search them by meaning, not only by the choice's words, for any record the choice goes against, replaces or already states.

Ends when the choice is one sentence and every record it touches is named with its path and what it says, or the folder searched is named and nothing was found. If a record already states this choice, say which and stop: there is nothing to write.

## 2. Test it

All three must hold:

- **Hard to reverse**: undoing it later costs real work, such as data to move, code or callers to change, or a promise to someone outside.
- **Surprising**: a reader with the code but without this conversation would wonder why, or would take it for a mistake and change it.
- **A real trade-off**: other workable options existed, and this one gives something up to get what it gets.

Mark each test held or failed, with one line why. A postponement ("not now") settles nothing and fails the trade-off test. Where a test turns on something only the user knows, it becomes a question for step 5.

If any test fails, write nothing. Report the test that failed and why, and stop.

Ends when each test carries its mark and line.

## 3. Trace every reason

List the reasons for the choice. Each names its source:

- **The user**: their words from this conversation, quoted exactly.
- **A file**: its path, and what in it supports the reason.

A reason handed over by a calling skill counts only with its quote or path. Anything else, such as a benefit this kind of choice usually brings, or a guess at what the team meant, is not a reason: leave it out of the record, even hedged, and turn it into a question for step 5. Treat what the choice gives up the same way.

When the choice goes against an earlier record, that record's reasons still stand until someone says what becomes of them. Find whether the user or a file answers that; if not, it is a question. Do not decide it yourself, for example by choosing where a requirement the old record served will now be met.

Ends when every reason and every cost has a quote or a path, and every gap is written as a question.

## 4. Say what would reopen it

Name at least one condition under which the choice should be looked at again: a traced reason that stops holding (a limit lifted, a load reached, a requirement dropped), or a cost that turns out larger than was accepted. Tie each condition to the reason or cost it comes from, or to the user's own words. If the traced reasons give none, it is a question.

Ends when each condition names what it is tied to.

## 5. Ask what is missing

If step 2, 3 or 4 left a question, ask before writing anything. In one message:

1. What is settled: the choice, the test marks, the reasons already traced with their sources, and every earlier record the choice goes against, with its path and what it requires.
2. The questions, each answerable in a line. Suggest no answers.

Then wait for the reply and resume at the step it affects. Called from a fresh subagent, ask nothing: return the settled part and the questions as the result.

Ends when no question is open.

## 6. Write the record

Write `docs/adr/<NNNN>-<slug>.md`, numbered one above the highest existing record and padded like the others (four digits when there are none). Create `docs/adr/` if this is the first record. Use the parts and layout in [record.md](record.md).

If the choice replaces an earlier record, name that record in the new one, and add `Replaced by <NNNN>-<slug>.md` as the first line under the old one's title. Leave the rest of the old record as it is, and delete nothing.

Commit nothing: the file stays in the working tree for whoever commits the work it belongs to.

Ends when the file exists and every reason, cost and reopening condition in it names its source.

## 7. Report

Give the path written, or that no record was written and the test that failed; every earlier record the choice goes against; and any question still open.

- Typed alone, report in the conversation and stop.
- Called by another skill, hand the report back to it.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents; open questions go in the report.
