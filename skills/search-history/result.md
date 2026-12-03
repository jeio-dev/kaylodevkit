# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Target and Searched.

```
**Target:** <path>:<lines>, or the choice — <the question, in one line>
**Searched:** <Git commands run, or the saved files read; other places looked>

**Reasons**
1. "<the reason, word for word>" — <where: commit <id>, pull request, issue, <path>:<line>>
   - Diff: <matches | does not match | partly> — <what the diff of commit <id> does>
   - Today: <still holds | no longer holds | cannot tell> — <the evidence, with <path>:<line> and the commit that changed it; for cannot tell, what would settle it>

**Messages the diffs do not bear out**
- Commit <id> says "<claim>"; its diff <what it does instead>

**Not found:** no source states <what>; looked in <places>

**Open questions**
- <what only a person, or a check you could not run, can answer>
```

Anything you concluded rather than read is marked "my inference", and kept out of the quotes. Callers pass these marks on as written.
