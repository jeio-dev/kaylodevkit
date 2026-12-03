# search-history

Why a piece of code or a choice is the way it is: each reason someone wrote down, checked against what its commit actually changed, and whether it still holds in today's code.

## Before

Some code looks wrong or pointless, and you are about to change or delete it, but it may be there on purpose. Claude picks this up by itself when code looks deliberate but odd, or when you ask why something was done; you can also ask for it by name.

- Name the code (its file, and the lines if you know them) or the choice, and what puzzles you about it.
- It reads the project's Git history. Where Git cannot be run, save the log and the diffs for that code as files in the project and say where they are.
- To learn how code works now rather than why it was written that way, ask for a walkthrough instead.

## During

It runs in a separate subagent and asks you nothing.

It does not take commit messages on trust. For each reason it finds, in a commit message, a pull request, an issue, a comment or a doc, it reads that commit's diff and says whether the diff bears the reason out. A later commit whose message claims to have changed the code, but whose diff does not, is called out.

It then checks each reason against the code as it is now: still holds, no longer holds (with what changed it and what handles it now), or cannot tell (with what would settle it). Where no one wrote a reason down, it says it found none and where it looked, rather than guessing.

## After

You have the result in the conversation: the reasons, each with where it is written, the diff check and today's check, plus any messages their diffs do not bear out and any questions left open.

Nothing is saved or changed. Whether to keep, change or remove the code is left to you.

## Judge it by

1. Each reason came with where it is stated, whether its commit's diff matches it, and whether it still holds in today's code.
2. A commit message that its diff does not bear out was called out.
3. Where no reason is written anywhere, it said none was found instead of offering a likely one.
4. It changed no code: what to do with the finding was left to you.
