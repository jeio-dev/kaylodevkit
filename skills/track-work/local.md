# Local Markdown

Specs, Tickets, Build records, Surveys and Questions are Markdown files. Everything here works with a file reader and editor alone; commands are used only where they are quicker.

## Where

The main checkout's `.scratch/`, also when working from a worktree. From a worktree, the main checkout is the parent of the folder `git rev-parse --path-format=absolute --git-common-dir` prints; without a shell, read the `.git` file in the worktree, whose `gitdir:` line points into it. The tracker doc may name another place, and wins.

- `.scratch/<slug>/spec.md`
- `.scratch/<slug>/issues/<NN>-<slug>.md`, numbered from 01 in dependency order, two digits.
- `.scratch/<effort>/survey.md` for a Survey, and `.scratch/<effort>/questions/<NN>-<slug>.md` for its Questions, numbered from 01 in the order they were added, two digits.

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
- **List unblocked**: read every Ticket's frontmatter in the Spec's folder. Unblocked means every number in `Blocked by` has `Status: done`; `declined` still blocks.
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

Read the file again after the change. Find the changed part, and compare it with what was meant, word for word. Check that the lines around it, the frontmatter, and the Build record's earlier entries match what was there before. In a Survey, every other line under Fixed, and Target, Out of scope, Blank and Notes, must be word for word as before. Quote the changed line as read. A recorded answer is two reads: the Question file, then `survey.md`.

A failed write (tool error, a link that stopped opening): the text goes to a file outside the repository, such as in the system temp folder; give its path and stop.
