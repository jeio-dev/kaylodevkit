# Document formats

The shape of each document this skill saves. Use these shapes on both trackers; [local.md](local.md) and [github.md](github.md) say what is added around them. A part the caller did not give is asked for, never written from a guess.

## Spec

```
# <Title>

## Goal
## Decisions
## Behavior
## Seams
## Definition of done
## Out of scope
## Unconfirmed
## Amendments
```

- **Decisions** are numbered, and **Definition of done** is a numbered list of Checks.
- **Unconfirmed** is present only when there are any: one line for each Survey line marked Unconfirmed, as the Survey gives it, with its Question link. No Decision, Behavior line or Check rests on one.
- **Amendments** is dated entries, each with what changed and the reason. Until the first, it says "None yet."
- Amendment entry: `- 2026-12-04: Check 3 reworded, "Buy more passes" to "Top up". Reason: the shop renamed the button.`

## Draft Spec

```
# <Title>

## Goal
## Decisions
## Open questions
```

Publishing replaces it with the Spec shape above.

## Ticket

```
# <NN>: <Title>

Spec: <link to the Spec>
Blocked by: <Ticket numbers, or none>

## Change
## Checks
## Seams
## Out of scope
## Build record
```

- **Change** says the behavior wanted, with no file-by-file steps.
- **Seams** and **Out of scope** appear only when there is something to say.
- **Build record** is added at the first entry, and is always the last section.
- A Ticket that waits also has `Waiting on:`, one line, in the same place as `Blocked by`: a link to another item in the tracker, a date, or a plain description. A Ticket that came from a debrief also has `From debrief:` (a date) and `Mistake:` (one line, as quoted). All three lines are present only when they apply. A debrief Ticket may have no Spec: it then has no `Spec:` line, and its `From debrief:` and `Mistake:` lines stand in for one. No other Ticket lacks a Spec.

## Checks

- Numbered. Each is an action through the real surface and the result expected; one that only a test can show says so.
- Numbers never change. A dropped Check is struck through, with the reason beside it; a new Check goes last.
- Never ticked off. Results go in the Build record.

## Build record

What was verified and how, review findings with what became of them, and departures from the Ticket. One dated entry for each, added after the last and never rewritten, the Verdict's reasons included.

```
- 2026-12-04: <what was verified, found or departed from>
- 2026-12-05: Relay note: <what the next session needs to know>
```

A relay note is one more dated entry, marked `Relay note:`. A wait that ended is one too: `- 2026-12-06: Wait over. It waited on <the old line>.`

## Survey

```
# Survey: <Title>

## Target
## Fixed
## Out of scope
## Blank
## Notes
```

- **Target** is what the effort should end with, in a sentence that can be checked.
- **Fixed** is one line for each answered Question: the gist, its source, and a link to the Question. Until the first, it says "None yet."
- A source is the user's words quoted with the date, a file quoted, or an outside source quoted with the date it was read. A line that has none says `Unconfirmed:` and what was said and by whom. A line never lacks both.
- Fixed line: `- Times show in the club's local time only. Source: the user, 2026-12-02: "club time, always". Question: [[tide-times/questions/01-time-zone|Which time zone the times show in]]`
- Unconfirmed line: `- Offers go out by email only. Unconfirmed: the user said "probably email" on 2026-12-03, and no file says so. Question: <link>`
- Replaced line: the old line struck through, then `Replaced on 2026-12-04 by <link to the replacing Question>.` with its words kept. The new line ends with `Replaces: <link to the old Question>.`
- A line under Fixed is never reworded. It is added, or marked replaced.
- **Out of scope** is one line for each item left out, with who dropped it, the date and their words, and a link to its Question where it had one.
- **Blank** is what nobody has said yet. **Notes** are facts found, each with where it was found.

## Question

```
# <the question, as a title>

Kind: <talk it through | try it | look it up | a chore>
Rests on: <fixed lines or Questions, by title, or "nothing">

## Question
## Answer
```

- A Question settles one decision. **Kind** says how it is settled; a chore does work and is not a decision. **Rests on** names what its answer depends on, so that a change to that line points back to it.
- Before it has an answer, **Answer** says "None yet."
- An answer says what was settled, then its source in the same form as a Fixed line.
- Answer of a declined Question: `Not answered. Dropped by the user, 2026-12-02: "not for now".`
- Answer of a replaced one: `Replaced. It first read: <earlier answer>. Replaced on 2026-12-04 by the Question "<title>".`
- A claim adds `## Claimed` as the last section, with `- <date>: Claimed by <who>.`
- A Question that waits has `Waiting on:` as a Ticket does. Relay notes and the entry for a wait that ended are dated lines at the end of the Answer, below "None yet." or the answer; an answer is written above them and never over them.

## Relay note file

Used only when no item is in flight: `relay/<date>-<slug>.md`, with the slug from what the note is about.

```
# Relay note: <what it is about>

- 2026-12-05: Relay note: <what the next session needs to know>
```

A second note on the same date and slug is one more line at the end of the file; a note on another date is another file. Nothing in a file is rewritten.

## Tracker doc

`docs/agents/issue-tracker.md`, written at the first save:

```
# Issue tracker

Tracker: <local Markdown, in `.scratch/` at the project root | GitHub Issues, in <owner>/<repo>>.

<Rules only this project has, if any.>
```
