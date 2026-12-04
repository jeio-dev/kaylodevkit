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
## Amendments
```

- **Decisions** are numbered, and **Definition of done** is a numbered list of Checks.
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

## Checks

- Numbered. Each is an action through the real surface and the result expected; one that only a test can show says so.
- Numbers never change. A dropped Check is struck through, with the reason beside it; a new Check goes last.
- Never ticked off. Results go in the Build record.

## Build record

What was verified and how, review findings with what became of them, and departures from the Ticket. One dated entry for each, added after the last and never rewritten, the Verdict's reasons included.

```
- 2026-12-04: <what was verified, found or departed from>
```

## Tracker doc

`docs/agents/issue-tracker.md`, written at the first save:

```
# Issue tracker

Tracker: <local Markdown, in `.scratch/` at the project root | GitHub Issues, in <owner>/<repo>>.

<Rules only this project has, if any.>
```
