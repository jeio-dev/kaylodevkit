---
name: search-history
description: Finds why code or a choice is the way it is from its history, with each stated reason, whether its commit's diff bears it out, and whether it still holds today. Use when code looks wrong but may be deliberate; pass the path and any saved logs or diffs.
context: fork
---

# Search the history

Code that looks wrong is sometimes there on purpose, and "fixing" it brings back the problem it solved. Find out why it was done from what people wrote when they did it, then check that against what the commits actually changed and against the code as it is now. Today's code alone shows what is there, not why: do not read a motive into it.

Commit messages are claims. A message can describe a change its diff does not make, or a reason the diff does not show. Read the diff every time.

What you were given: $ARGUMENTS

## 1. Pin down the target

Name the exact code (path and lines) or the choice, and the question about it, in one line each. If what you were given leaves the target unclear, look for it in the project; if it is still unclear, return that as an open question and stop.

Ends when the target is one place or one choice, and the question is about why.

## 2. Collect its changes

Use Git where you can run it; otherwise read the logs and diffs saved in the project, and say which. Find:

- the commit that brought the target in (`git log -S '<text>'`, `git log -L <start>,<end>:<path>`, `git blame`);
- every later commit that touched those lines, or the code they depend on;
- every commit whose message names the target, even if its diff is elsewhere (`git log --grep`).

For each, read the message and the whole diff. Where Git hosting can be reached, also read the pull request, its review comments and any issue it links.

Ends when you have, for the first commit and each later one, its message and its diff.

## 3. Collect the stated reasons

A reason counts only where someone wrote it: a commit message, a pull request or review comment, an issue, a comment in the code, a doc or a decision record. Quote it word for word and note where it is.

A comment such as "do not remove" is a lead, not a reason: follow what it points at.

If no source states a reason, the result is **not found**, with the places you looked. Do not offer a likely reason in its place.

Ends when every reason has a quote and a place, or the search came up empty and says where it looked.

## 4. Check each message against its diff

For each commit from step 2, compare what the message says with what the diff does:

- **Matches**: the diff makes the change the message describes, at the place the reason concerns.
- **Does not match**: the message describes something the diff does not do. Say what the diff does instead.
- **Partly**: name the part that is missing.

A message that claims to have changed or removed the target, while its diff leaves the target as it was, is a finding: report it, and do not take that message as the history.

Ends when every commit has one mark and the diff's own content behind it.

## 5. Check each reason against today's code

A reason rests on conditions: a limit, a caller, a call pattern, a bug elsewhere. Find each condition in the current code and decide:

- **Still holds**: the condition is still there. Cite the path and line.
- **No longer holds**: the condition is gone or is now handled elsewhere. Cite what changed it (the commit) and what handles it now (path and line).
- **Cannot tell**: the code does not settle it. Say what would, such as a load test, a provider's documentation or a person who was there.

If the target's surroundings have changed since it came in (a loop over different things, a moved call), say whether the target still does the job its reason gave it.

Ends when every reason has one of the three and its evidence.

## The result

Write it in the format in [result.md](result.md) and return it. Its first line tells whoever relays it to keep the three checks for each reason and to add no advice of their own; keep that line.

- Change nothing: no edits, no new files, no notes. What to do with the finding is left to whoever asked; do not recommend keeping or removing the code.
- Ask the user nothing and launch no other agents. A question only a person can answer goes in the result as open.
- Called by another skill, hand the result back to it.
- Typed alone, report the result in the conversation and stop.
