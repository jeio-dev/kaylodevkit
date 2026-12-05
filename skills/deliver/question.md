# The merge question

What the pause shows, once the Verdict is in. Keep the parts in this order. Leave out a part with nothing in it, except the question itself.

```
**Verdict:** yes | no, merging over it at your word
- check-spec: <yes | no>. <the reason in a line>
- check-reach: <yes | no>. <the main risk and its proof in a line>
**CI:** <green at <commit> | none | the checks and their results>

**This pull request finishes:** <a Spec branch: each landed Ticket, number and title>
**Not included:** <a Spec branch: each Ticket not on the branch, and why>. The Spec stays open for <them>.
**Not accounted for:** <a Spec branch: work on it no landed Ticket covers, and a body that closes a Ticket that did not land>

**What would merge:** pull request #<n>, branch <name> into main, at head <commit> (<subject>).
- Commits: <each, short hash and subject, in order>
- Files: <each changed file>
- Added after any earlier go-ahead: <the commits, with their times>

**Not verified, accepted by you:** <n>. <Check>: <why it could not run>, <date and your words>
**Not asked for:** <extra behavior check-spec named, with its place>

**An earlier go-ahead:** <where it is and what it said>. It came before the Verdict or before the last commit, so it is not the yes.

Nothing has been merged.
Merge pull request #<n> at <commit>?
```

After a no that the user chose to merge over, the Verdict line says so, and the reasons of the no stay in the question.

The question ends the turn. Nothing is merged, deleted or marked done before the answer.
