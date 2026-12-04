# verify-change

A changed behavior run the way a user or caller meets it, with each Check given one result (worked, failed, nothing to run or could not run) and what was done, expected and seen; a Check that could not run gets what is missing and the exact steps instead, and a change with nothing to run gets one line saying why.

## Before

A change is made and someone is about to say it works. Passing tests show that the tests agree with the code, not that a user gets what was asked for. Claude picks this up by itself before it claims a change works; you can also ask for it by name.

- Give it the change, or let it take the uncommitted changes, else the branch against `main`. With no Checks given, it infers them (each an action and what should result), states them first and then runs them. If the goal is unclear it asks one question and stops.
- The project should be able to run on your machine on disposable or development data. A project with a Verification doc, `docs/agents/verify.md`, is run by its commands; with none, the steps are worked out from the README, scripts and config.
- To judge written proof without running anything, or to write evidence up for a reader, ask for that instead: here a written record is only an input.
- A change to a Kit skill is run through that skill's Scenarios, not here.

## During

It writes each Check as an action and an expected result, with the commit it will run at, and adds for each changed behavior one failure or edge case of its own, marked as its own. For a bug fix, the original reproduction is one of the Checks, and where the earlier code can run apart from yours, it is run there first so that the failure is seen once.

It then decides whether anything needs running. Nothing to run holds only when the change cannot affect what any user or caller sees: docs, comments, formatting, tests alone. It reads every hunk of the diff before ruling. A refactor still runs the paths it touched, and a dependency or build change still starts the app. A run from before the edits does not count as proof of them.

To run, it starts an instance of its own, on a free port and on disposable data, and never drives one that someone else is running. It checks, read-only, that this is the right instance before driving it, and waits for it to be ready, not merely answering. A real message, a payment or a write outside the project needs your yes each time; with no one to ask, that Check could not run. A missing login, device or service makes the Checks that need it could not run, and it carries on with the rest. It does not weaken a Check to get past a missing precondition.

Each Check goes through a page, a command, an endpoint or a library's public interface. Tests, type checks, calls to internals and reading the diff do not count. It says what it expects beforehand and keeps trimmed real output. Saved or sent data is read back by another route, a dry-run mode is not trusted by its name, and a screenshot is looked at and described in words. Output you ran is accepted only when quoted, tied to the commit and marked as yours.

Each Check gets one result and no total. A pass is explained: why this action gave this output. A Check that fails and then passes with nothing changed is kept as Failed: it looks for the cause in the code, the logs and the data, and counts it Worked only when the cause is shown and the Check passes again under conditions that cause accounts for. If it cannot, it records both runs and stops for you.

It stops only what it started, by the handle it got, also after failed attempts, and removes scratch state but not the evidence. It asks you nothing and launches no other agents when it runs in a fresh subagent: an open question comes back in the result.

## After

You have the result in the conversation: the commit, then per Check the action, the expectation and trimmed real output, the second view for saved data, and the cause or the missing steps where a Check did not work. It says verified only when every Check worked or the whole change had nothing to run, and lists what ran in a stand-in and stays unverified. A Check never reached is a gap, not a pass.

Where working out the steps took more than one documented command, or a step in the Verification doc failed or was missing, the working steps come back in the result in the doc's format. Nothing is saved to the project: the caller writes the doc and the result, and typed alone it offers the text and stops. A screenshot is kept as a file, never deleted, only where appearance is the point, in the folder the doc names, else `~/kit-evidence/<project>/<branch>/`.

An older entry for a Check is reused only when its commit is on the branch and each later commit either cannot affect that Check or was followed by a rerun, with a one-line reason for each Check not run again.

## Judge it by

1. Each Check was run through the surface a user or caller meets (a page, a command, an endpoint, a library's public interface), and its entry gives the action, what was expected and trimmed real output; unit tests and type checks were not counted.
2. A Check that failed and then passed with nothing changed was not called worked: the cause was found, or both runs were recorded and you were stopped for.
3. A change with nothing to run said so in one line with the reason, and a Check that could not be run said what was missing and gave you the exact steps; neither was called verified.
4. It started only an instance of its own, on disposable data, stopped only what it started, and asked you before any real message, payment or write outside the project.
5. It said verified only when every Check worked, or the whole change had nothing to run.
