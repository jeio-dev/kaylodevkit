# Local Markdown

Specs, Tickets, Build records, Surveys, Questions and relay notes are Markdown files. Everything here works with a file reader and editor alone; commands are used only where they are quicker.

## Where

The main checkout's `.scratch/`, also when working from a worktree. From a worktree, the main checkout is the parent of the folder `git rev-parse --path-format=absolute --git-common-dir` prints; without a shell, read the `.git` file in the worktree, whose `gitdir:` line points into it. The tracker doc may name another place, and wins.

- `.scratch/<slug>/spec.md`
- `.scratch/<slug>/issues/<NN>-<slug>.md`, numbered from 01 in dependency order, two digits. A debrief Ticket with no Spec goes in `.scratch/debrief/issues/`, numbered the same way, with no `Spec:` line.
- `.scratch/<effort>/survey.md` for a Survey, and `.scratch/<effort>/questions/<NN>-<slug>.md` for its Questions, numbered from 01 in the order they were added, two digits.
- `.scratch/relay/<date>-<slug>.md` for a relay note with no item in flight, as in [formats.md](formats.md).

`.scratch/` is never in Git. Unless it is already ignored (`git check-ignore -q .scratch`, or a line for it in `.gitignore` or in `info/exclude` inside the main checkout's `.git`), add `.scratch/` to that `info/exclude`.

`.scratch/` may be a link to somewhere else. Never make one, and never replace one with a folder or file. If it is a link that does not open, or a read or write through it fails, stop and tell the user.

## Files

Frontmatter first, then the document in the shape in [formats.md](formats.md).

```
---
Status: delegate
---
```

A Ticket also has `Blocked by`, a list of Ticket numbers in the same Spec, `[]` for none, unless the tracker doc says otherwise:

```
---
Status: active
Blocked by:
  - 01
---
```

A Ticket or Question that waits has `Status: waiting` and a `Waiting on` line between `Status` and `Blocked by`. The line is one line of plain text, or a link written as the project writes its other links:

```
---
Status: waiting
Waiting on: the roofer's final invoice, due 2026-12-20
Blocked by: []
---
```

A Ticket from a debrief has two more lines after `Blocked by`, and a Mistake with a colon in it goes in double quotes:

```
---
Status: delegate
Blocked by: []
From debrief: 2026-12-05
Mistake: "built on the old price list without checking it"
---
```

A Survey has `Status` alone. A Question has `Status` and `Blocked by`, a list of Question numbers in the same Survey, `[]` for none:

```
---
Status: delegate
Blocked by:
  - 02
---
```

`Spec:` in a Ticket links to the Spec file, in the link form the project's other Tickets use, else a relative Markdown link.

## Operations

- **Read**: open the file; give the Spec for a Ticket's link too when the caller wants it.
- **Save a Spec**: write `spec.md` with `Status: clarify` for a draft. **Publish**: change `Status` to `delegate` and write the full Spec. **Reopen**: change `Status` to `clarify`.
- **Amend**: edit the part in place, then add the dated entry under Amendments (in a Ticket, to the Build record). A new Check goes last; a dropped Check is struck through with its reason.
- **Publish Tickets**: one file each, blockers first, `Status` as given (`delegate` or `hands-on`). Look in `issues/` for a Ticket with the same title before writing.
- **List unblocked**: read every Ticket's frontmatter in the Spec's folder. Unblocked means every number in `Blocked by` has `Status: done`; `declined` and `waiting` still block. A Ticket with `Status: waiting` is never listed.
- **Set waiting**: set `Status: waiting` and add, or change, the `Waiting on` line, touching nothing else in the frontmatter. **End a wait**: set the `Status` the caller names, delete the `Waiting on` line, and add the dated entry (Build record of a Ticket, end of the Answer of a Question).
- **List the waiting items**: read every Ticket's and Question's frontmatter in the Spec's or Survey's folder, or in every folder under `.scratch/` when none is in question; keep those with `Status: waiting`. For a `Waiting on` that is a link to a file in the tracker (resolve a relative link from the item's own file), open that file and read its `Status`.
- **List the open items, with their comments**: read every Ticket and Question file in the Spec's or Survey's folder, or in every folder under `.scratch/` when none is in question, and keep those whose `Status` is neither `done` nor `declined`, or as asked. With each, its `Reported by` line and its `## Comments` section where it has them, and its Build record or Answer.
- **Set a status, with the reason**: an item with `Status: done` or `declined` is not changed: return its status as an open question and write nothing. Otherwise change `Status` and nothing else in the frontmatter, then add `- <date>: Status <old> to <new>: <reason>` as the last line of the Ticket's `## Build record` (create the section if it has none) or of the Question's `## Answer`. Read the entries first: where `Status` already is the one wanted, add only that line if the last line starting `- <date>: Status` does not say the same, and write nothing if it does. An item with `Status: waiting` goes through **End a wait** instead, so the `Waiting on` line goes too, the reason added to its dated entry.
- **Save a relay note**: add `- <date>: Relay note: <text>` as the last line of the item's `## Build record` (a Ticket; create the section if it has none) or of its `## Answer` (a Question), before a `## Claimed` section if there is one. With no item in flight, write `.scratch/relay/<date>-<slug>.md` in the main checkout; look there first for a file of that name, and add a line to it rather than writing over it.
- **Find the latest relay note**: for an item, the last `Relay note:` line of its Build record or Answer. Of all, search every file under `.scratch/` for `Relay note:` lines and take the latest date, with ties given together.
- **Publish a debrief Ticket**: as for any Ticket, with `From debrief` and `Mistake` in the frontmatter, and with no `Spec:` line when the caller gives no Spec (the folder is `.scratch/debrief/issues/`). Look in `issues/` for the same title first.
- **List the Tickets from debriefs**: search every Ticket under the Spec's `issues/` folder, or under `.scratch/` when none is in question, for a `From debrief:` frontmatter line, and read each one's `Status`, `From debrief` and `Mistake`.
- **Claim**: set `Status: active` and add the first Build record entry, `- <date>: Claimed. Branch <branch>.`, before any other work.
- **Build record**: the last section of the Ticket, `## Build record`. Add the new entry as the last line. Create the section if the Ticket has none.
- **Done or declined**: set `Status`, then add a Build record entry with the link the caller gave.
- **Create a Survey**: write `survey.md` with `Status: clarify` unless the file exists; if it does, return it.
- **Add Questions**: look in `questions/` for the same title first. Write each file with `Blocked by: []` and `Status: delegate` (or as given). Then, in the second pass, edit each file's `Blocked by` and "Rests on" with the numbers and titles now there.
- **List the open Questions**: read every Question's frontmatter. Open means `Status: delegate` and every number in `Blocked by` has `Status: done`; `declined` still blocks.
- **Claim a Question**: set `Status: active` and add `## Claimed` with `- <date>: Claimed by <who>.`, before any other work.
- **Record an answer**: edit the Question's `## Answer` and set `Status: done`, read the file back; then add the line as the last line under `## Fixed` in `survey.md` (replacing "None yet." if that is all it holds), and read it back.
- **Mark a Fixed line replaced**: edit that one line in `survey.md` and the Answer in the old Question's file, as the shapes in [formats.md](formats.md) say.
- **Move a Question to Out of scope**: set `Status: declined` and write its Answer, then add the line as the last line under `## Out of scope`.
- **List the unanswered Questions resting on a line**: search the `Rests on:` line of every Question file for the line's Question title and its gist.

Change a file with a targeted edit where the tool allows it. When the whole file must be written, read it first, in the same step, and carry every other line over unchanged.

## Read back

Read the file again after the change. Find the changed part, and compare it with what was meant, word for word. Check that the lines around it, the frontmatter (a `Waiting on` line included, and `Blocked by` untouched), and the Build record's earlier entries match what was there before. In a Survey, every other line under Fixed, and Target, Out of scope, Blank and Notes, must be word for word as before. Quote the changed line as read. A recorded answer is two reads: the Question file, then `survey.md`.

A failed write (tool error, a link that stopped opening): the text goes to a file outside the repository, such as in the system temp folder; give its path and stop.

## Labels

Nothing here is a label: a status is a line in the file. **Prepare the status labels** says that no labels are needed and changes nothing.
