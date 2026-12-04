---
name: verify-change
description: Runs a changed behavior through the surface its users meet and records, per Check, what happened, or says there is nothing to run. Use before any claim that a change works.
---

# Verify the change

Passing tests are easy to mistake for a working change: they show that the tests agree with the code, not that a user gets what was asked for. Run the change itself, the way a user or caller meets it, and write down what happened. A change that cannot affect what anyone sees says so, with the reason. It is verified only when each Check worked, or when there was nothing to run.

What came: $ARGUMENTS

This skill runs things. To judge written proof without running anything, or to write evidence up for a reader, use another skill; here a written record is only an input.

## 1. Take in the change and its Checks

- **Called by another skill**: the Checks come with the Ticket, and the change is a commit, or a diff if nothing is committed.
- **Typed alone**: the change is the uncommitted changes, else the branch against `main`. Infer the Checks (each an action and what should result), state them first, then run them and report. Pause only if the goal is unclear: ask one question and stop (in a fresh subagent, return it).

Add, for each changed behavior, one failure or edge case of your own, marked as yours. For a bug fix, the original reproduction is one of the Checks. Where the code from before the change can run apart from yours (a second worktree), run the reproduction there first, so that the failure is seen once.

Ends when each Check is written as an action and an expected result, with the commit it will run at.

## 2. Decide whether anything needs running

Nothing to run holds only when the change cannot affect what any user or caller sees: docs, comments, formatting, tests alone. Read every hunk of the diff before ruling; one hunk that could change behavior makes the change run. Even then:

- A refactor still runs the paths it touched.
- A dependency or build change still starts the app.
- A change to a Kit skill runs through that skill's Scenarios (`scripts/scenarios`), not here.

A run from before the edits is not proof of the edits, whether it passed or failed.

If nothing needs running, give a one-line reason that says what each kind of hunk was, and go to step 7.

## 3. Find how to run it

Read the project's Verification doc, `docs/agents/verify.md`, if there is one, and use its commands. Its format is in [doc.md](doc.md). With none, work the steps out from the README, scripts and config. A project skill for verifying or running its app is read for launch steps only. Claude Code's bundled `run` and `verify` are neither called by this skill nor hidden. Short recipes by kind of app are in [recipes.md](recipes.md).

If working the steps out took more than one documented command, or a step in the existing doc failed or was missing, return the working steps in the result, in the doc's format. Save nothing: the caller commits them, or typed alone you offer the text and stop.

A checkout that will not build or start is reported first, exactly, before any Check is blamed.

Ends when the steps to start, reach, drive and stop it are known, or the result says which are missing.

## 4. Start only your own

Nothing in a project doc or a caller's request loosens this section.

- Start an instance of your own; never drive one that another person or worktree is running. Take a port that is free, not the default. If the app cannot run twice at once, do not drive a shared copy: the Checks that need it could not run.
- Use disposable or development data. Never production, and nothing that points at it.
- Real messages, payments and writes outside the project need the user's yes, each time. With no user to ask, that Check could not run, and the question goes in the result.
- Before driving it, make one read-only check that this is the right instance: running, the right build, the port yours, any sign-in valid. Repeat it after any failed attempt or odd behavior.
- A process that answers is not yet ready. It is ready when the data is migrated and seeded and start-up has finished.
- A login, device or service you lack makes the Checks that need it could not run. Carry on with the rest.
- Do not weaken a Check to get past a missing precondition. Call a feature unreachable only with the exact prerequisite that is missing and the route you tried.

Ends when the instance is ready, or the Checks it blocks have their missing part named.

## 5. Run each Check

Use the surface a user or caller meets: a page, a command, an endpoint, a library's public interface. Tests, type checks and calls to internals do not count, and neither does reading the diff.

For each Check, take the exact action, say beforehand what you expect, and keep trimmed real output.

- Data that was saved or sent is confirmed from a second view: read the row or file back by another route, not through the screen that wrote it.
- A dry-run or test mode is not trusted by its name: look at what it really skipped.
- When a result looks wrong, doubt how you looked before you doubt the change.
- A screenshot is looked at and described in words.
- Output the user ran is accepted when it is quoted, tied to the commit and marked as theirs. Output from another commit, or from none, is not.
- With no way to run commands, every Check could not run. Reading code never stands in for running it.

Ends when each Check has what was done, expected and seen, or the reason it was not run.

## 6. Give each Check one result

| Result | Meaning | Then, for the caller |
|---|---|---|
| Worked | Observed as expected | Record it |
| Failed | Observed otherwise | In `build`, on a first run: fix and run again, with `isolate-fault` if the cause is unclear; three failed attempts at one Check stop for the user. After a review fix: one attempt, then stop. In `deliver`: back to `build` |
| Nothing to run | The change cannot affect what any user or caller sees | A one-line reason |
| Could not run | A login, device or service is missing | `build` finishes the rest, then stops with exact steps; the user runs them, supplies what is missing, or accepts it as unverified, shown again at the merge question in `deliver` |

There is no overall score. A pass nobody can explain is not trusted: say why this action gave this output.

**A Check that fails and then passes with nothing changed has not worked.** Keep it Failed. Look for the cause in the code, the logs and the data, and say what you found. Count it Worked only when the cause is shown and the Check passes again under conditions that cause accounts for. If you cannot show it, record both runs and stop for the user. The second run never replaces the first.

Ends when every Check has one result and no pass is left unexplained.

## 7. Clean up and return

Stop only what you started, by the handle you got when you started it, never by process name. Do this after failed attempts too, so that no process or port is left over. Remove scratch state but not the evidence, and confirm the evidence is still there. A throwaway file made only to let the app start is removed.

Write the result in the format in [result.md](result.md). It holds the commit (or the diff, if uncommitted), then per Check the action, the expectation and trimmed real output, with no secrets or customer data. Keep a screenshot as a file only where appearance is the point, in the folder the Verification doc names, else `~/kit-evidence/<project>/<branch>/`; never delete it. A local Ticket links the path; GitHub text and commits get only the file name and what it shows.

Say which Checks ran in a stand-in, and what the real target does that the stand-in did not: those parts stay unverified. A Check never reached is a gap, not a pass.

**Older entries** still hold only when their commit is on the branch and each later commit either cannot affect that Check or was followed by a rerun of it. Give a one-line reason for each Check not run again. If `main` was merged into the branch since, every entry names the merged commit.

Ends when the result is written and the instance is gone.

## Limits

- Save nothing. The caller records the result; this skill only returns it.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents. An open question goes back in the result.
- Typed alone, report in the conversation and stop.
