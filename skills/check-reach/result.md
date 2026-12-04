# Result format

Keep the parts in this order. Leave out a part with nothing in it, except the first three lines.

```
**Change:** <file or range checked>
**Answer:** yes | no, it breaks | no, unproven | no, nothing checked
**Why:** <one line>

**Main risk:** <who depends on what, path:line, what it assumes, what it gets now, how it fails, how costly, whether it can be undone>
**Proof:** <line | trace | run>: <path:line and the quoted line, or the test or command, its output and the commit>
  or: missing, and what would settle it

**Other dependents**
- <path:line> <what it assumes>: clear — <why> | breaks — <how> | unproven — <why>

**Searched:** <what was searched, and what found nothing>

**Open questions**
- <question only a person can answer>
```

The answer is never left open: with nothing to read it is "no, nothing checked". Dependents that only share a word with the change are not listed.
