# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Judged against.

```
**Judged against:** <Ticket NN of the <name> Spec | Spec <name> | the goal, in the words given: "<goal>">. Diff: <where from, and the head commit when known>. Record: <read | none>.

**Answer:** <yes | no>. <One or two sentences: the reasons, or what holds>. (A Verdict only; leave out for a Review.)

**Checks**
- <n>. <the Check, short>: <Worked | Failed | Nothing to run | Could not run>
  - Fault: <missing | failed | empty | stale | wrong surface | doubtful reason | unaccepted>. <Why, quoting the record entry or diff lines, with their place>
  - or Holds: <the entry and commit it rests on, and why a later commit cannot affect it>

**Findings**
- Missing: <what was asked> ("<the line it rests on>"). <Where the diff lacks it>
- Wrong: <what was asked> ("<line>"). <What the diff does instead, path:line>
- Extra: <what the diff does>, path:line. Nothing asked for it.

**Could not run, accepted by the user**
- <n>. <Check>: <why it could not run, the date of the acceptance>. For the merge question.

**Open questions**
- <what only a person can say>
```

Checks come in numbered order, one line each; a Check that holds gets a line with Holds. A goal has no Checks, so leave that part out. Nothing here is saved.
