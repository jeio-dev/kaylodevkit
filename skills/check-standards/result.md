# Result format

Keep the parts in this order. Leave out a part with nothing in it, except the first line and the counts.

```
**Standards:** <file>, <n> rules, <m> apply to this diff
**Diff:** <file or range judged>

**Rules**
- <n> <rule in its own words>: met — <path:line> <what shows it>
- <n> <rule>: broken — <path:line> `<the line>` (and <path:line> ...)
- <n> <rule>: undecidable — <why>; would be settled by <what>

**Outside the standards** (no written rule; not findings)
- <path:line> <what was seen>

**Open questions**
- <question only a person can answer>

**Counts:** <m> apply: <a> met, <b> broken, <c> undecidable
```

When no standards are written, the result is only this:

```
**Standards:** none written (looked in <places>)
**Nothing was judged.**
```

Rules that do not apply are not listed, and the counts add up to <m>.
