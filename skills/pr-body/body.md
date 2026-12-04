# Body shape

Keep the parts in this order. Leave out a part with nothing in it, except Verified.

```
<one or two lines: what the change does for the user or caller, in plain words>

**Verified:** yes, every Check worked | yes, nothing to run: <reason> | no: <the Checks that did not work, by number> | unverified: no Build record was found

**Checks**
1. <the Check, short> — Worked | Failed | Nothing to run | Could not run | No result recorded
   - Ran: <the action> at <commit>
   - Saw: <one trimmed line of real output, or the description of a screenshot and its file name>
   - Note: <accepted as unverified on <date>, or the reason for nothing to run, or what is missing>

**Main risk**
<the risk, and its proof: what was run, at which commit, what was seen. Say whether reverting undoes it, where that matters>

**Merged over a no**
<what the no was about, the user's reason, where the follow-up is>

**Not asked for**
- <what the diff holds that no Ticket or goal named>

**Goal, Checks and seams**
<for a build from a description only>

Closes #<n>
```

- One `Closes #n` line for each finished Ticket on a GitHub tracker, each on its own line.
- No total such as "4 of 5". A Check worked or it did not.
- With no Build record: Verified says unverified, and each Check reads No result recorded, with nothing under Ran or Saw.
