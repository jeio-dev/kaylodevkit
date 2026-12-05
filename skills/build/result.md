# Result format

Written at the end of a run, in the conversation. It repeats what the record holds and adds nothing new. Keep the parts in this order. Leave out a part with nothing in it, except Work, Checks and Next.

```
**Work:** <Ticket or Spec, with its link, or the description stated> on branch <name>, <n> commits, last <hash>

**Checks**
1. <the Check, short>: Worked | Failed | Nothing to run (<reason>) | Could not run (<what the user needs to do>)
   at <commit>; <one line of what was seen>

**Verified:** yes, every Check worked | yes, nothing to run: <reason> | no: <Checks that did not work, by number>

**Review**
- <angle>: <finding, short>. Fixed in <hash> | Rejected: <reason> | Left: <why>
- <angle>: no findings

**Departures from the Ticket**
- <what, and why>

**Left over**
- <findings left in the record, and Checks accepted as unverified by the user>

**Waiting on you**
- <a serious finding, three failed attempts, a Check that could not run, a question>

**Next:** <the command to type, and why>
```

Run for `assemble`, the Work line also names the Spec branch and the commit of it merged in, and Next is not `/deliver`: see `SKILL.md`.

Each Check is listed alone: there is no total such as "2 of 3". Name `/deliver` as Next only when the work is verified or the user accepted what could not be. After a stop for evidence against the Spec, Next is `/spec` and then `/tickets`. After a stop on a Ticket that is too big, Next is `/scope` or `/tickets`, or `/build` again for the next Ticket.
