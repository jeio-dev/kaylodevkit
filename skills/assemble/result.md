# Result format

Written at the end of a run, in the conversation, from what the tracker and Git show. Keep the parts in this order. Leave out a part with nothing in it, except Spec, Merged and Next.

```
**Spec:** <title, with its link> on branch `<name>`, made from `main` at <hash>, now at <hash> | no branch was made: <why>

**Landed**
- Ticket <n>: <title> at <hash>, from branch `<name>`

**Stopped**
- Ticket <n>: <reason>. Evidence: <what was found, with files named, or where it is recorded>. Nothing of it is on `<spec branch>`. Its branch: `<name>`.
- Ticket <n> (needs a person): the script is at <path>; run it with <command>.

**Held back**
- Ticket <n>: rests on Ticket <m> (<stopped | not landed | declined | waiting | claimed>), directly or through Ticket <k>.

**Already done**
- Ticket <n>: landed before this run | marked done, but its change is not on the branch (<what showed it>)

**Checks run again**
After Ticket <n> landed, at <hash>:
- Ticket <m>, Check <c>: Worked | Failed | Nothing to run (<reason>) | Could not run (<what is missing>)

**Passed alone, failed together**
- Ticket <m>, Check <c>: Worked at <hash> on its own branch; Failed at <hash> with Ticket <n>. That landing was undone.

**Proposed, not added**
- <slices a Ticket that was too big proposed>

**Merged:** nothing was merged into `<main>` and no pull request was opened.

**Next:** <the command to type, and why>
```

Each Ticket appears once, under the one part it ends in. Each Check is listed alone, with no total. Say plainly where a worktree or branch was kept and why.
