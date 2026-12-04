# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Seam and Behaviors.

```
**Seam:** <where tests meet the code> (<from the request | from the Spec | from the caller | named by me>). A test here catches <...> and misses <...>.

**Behaviors**
- <behavior or Check> — Test: <path, name>
  - Failed first: "<the failure as printed>" (<my run | the user's run, when>)
  - or Untested: <why>, and the nearest check run instead, if any
  - or Passed before the code, so proved nothing: <what was changed in the test>
  - or Code came first: <who wrote it>; no failure quoted

**Existing tests touched**
- <path, name> — <updated | rewritten to the seam | removed>: <why>

**Code changed**
- <path> — <what changed>

**Now:** <the passing run quoted, with nearby tests> | not run: <why>

**Open questions**
- <what only a person can say; a missing seam goes here when called, not typed alone>
```

Saved: the tests and code above, uncommitted.
