# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Slices, Accounting and Open questions. Work that fits one build is one slice with every Check, a line saying it was not cut and why, and no order.

```
**Work:** <one line>
**Checks:** <n>, from <the Spec or Ticket | inferred, listed here>

**Slices, in the order to build them**

### 1. <what the user can do or see once it lands>
- Checks:
  - <number>. <the Check, word for word>
- Shown by: <the action through the real surface, and what is seen>
- Lands after: none | <slice numbers>
- Size: one build, one branch, one pull request | shares one branch and pull request with <slices>, because <none can pass alone>; last green point: <where>

### 2. ...

**Placed in no slice**
- <number>. <the Check, word for word> — <reason>; to settle: <who>

**Accounting:** <n> Checks: <p> each in one slice, <u> in none.

**Order:** <1, then 2 and 3 in either order, ...>

**Partway through** (only for work under way)
- Met: <Check numbers, each with its evidence>
- Not met or not shown: <Check numbers>
- Stay in the first working slice: <Check numbers>
- Move: <Check numbers, each with the slice it moves to>
- First working slice: <number> | none yet: <the smallest finish that would make one>

**Open questions**
- <something only a person can settle, and who>
```

Saved: nothing.
