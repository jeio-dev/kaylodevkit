# Build record entries

The record is the last section of the Ticket, written through track-work. Entries are dated, added after the last one, and never rewritten. A later correction is a new entry. The Verdict's reasons, when `/deliver` sends the work back, are entries too.

## A result

One entry per Check, in the form verify-change returned it:

```
- 2026-12-04, commit <hash>: Check 2: Worked.
  Ran: <the exact action> (by me | by the user, quoted)
  Expected: <what should result>
  Saw: <trimmed real output, or a description of the screenshot>
  Why: <for Nothing to run, the one-line reason; for Could not run, the exact steps and what is missing>
```

- The commit is the one the action ran at. With nothing committed, the diff.
- Output is trimmed to the lines that carry the signal. No secrets, no customer data: a placeholder stands in for either.
- A Check that failed has its own entry, with the cause once found. A later pass is a new entry, not an edit.
- A Check that failed and then passed with nothing changed is recorded Failed, with both runs quoted and the cause or its absence.
- Output the user ran is marked as theirs and quoted. Output from another commit, or from none, is not evidence.

## Evidence kept as files

A screenshot is looked at and described in the entry. Keep the file only where appearance is the point, in the folder the Verification doc names, else `~/kit-evidence/<project>/<branch>/`. Never delete it. A local Ticket links the path; GitHub text and commits give only the file name and what it shows.

## Older entries

An earlier result still holds when its commit is on the branch and each later commit either cannot affect that Check or was followed by a rerun of it. Give one line of reason for each Check not run again. If the main branch was merged into the branch, each entry names the merged commit.

## A finding

```
- 2026-12-04: Review, <standards | spec | reach>: <the finding, short>. <Fixed in <hash> | Rejected: <reason from the code> | Left: <why it stays>.>
```

A fix that changed behavior is followed by its rerun's entries.

## A departure

```
- 2026-12-04: Departure: <what differs from the Ticket>. Reason: <why>.
```

## The user's answers

A Could not run the user accepted as unverified, a decision to amend the Spec, a yes to cut the Ticket: each is an entry with the date and what was said, so that a session that was not here can see it.
