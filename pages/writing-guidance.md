# writing-guidance

A skill, command or agent doc written against checks you saw first, run with and without it, cut back, and given a plain answer on whether it is ready to release.

## Before

You are about to write or change a skill, a command, `AGENTS.md` or `CLAUDE.md`, or you think one is ready to release. Claude picks this up by itself when it sees that; you can also ask for it by name.

- Have the text, or the moment that went wrong without it: a session log, a diff or a review comment.
- If your project has its own rules for writing these (a `WRITING.md`, say), they are read first and win where they differ.
- To record why something was chosen, ask for that instead: a decision is not guidance.

## During

It looks in the project before asking you anything, and asks only what it cannot find there, such as what would go wrong without the text.

It may tell you that prose is the wrong fix: a lint rule, a test or a hook would judge it better, an existing text needs an edit, or nothing is needed at all. Then it stops.

Before writing, it shows you the checks a result must meet, one of them a case where the right result is to stop or do nothing. For a skill Claude picks by itself, it also names the skills it could be confused with.

It does not take on trust that the text helps. Each Scenario runs three times with the text and three times without, and it reads every reply, not only the grader's verdict. Then it removes what changes nothing and runs them again.

## After

You have the text, its checks and Scenarios, every run's result, and a list of what was cut or why nothing could go.

Asked whether it is ready, it answers Ready or Not ready, with the figures (with, without, model, date) and what is still unproven. Missing runs without the text mean Not ready. A second tie means Not ready, with advice to drop the text or fold it into a neighbor; that choice is yours.

It releases nothing and deletes nothing. You may release a text that is Not ready; the release notes then say "released without comparison", or what else was missing.

## Judge it by

1. Before any text was written, you saw what a pass looks like.
2. It said when a script, a test or nothing at all would do better than prose.
3. Every claim that the text helps came with a run without it, and it said so when there was none.
4. It removed something, or said why nothing could go.
5. It asked you only about things it could not find in the project.
