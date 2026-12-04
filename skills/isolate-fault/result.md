# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Failure, Reproduced and Cause.

```
**Failure:** <the symptom as seen, and where>

**Reproduced:** <how, and by whom: my run | the user's run, when | by hand through the code and data, with nothing run by me>
- or **Not reproduced:** <what was tried and what is missing>. Nothing changed.

**Suggested cause:** <the cause given with the request> — <confirmed | refuted>, by <what shows it>

**Cause:** <the earliest point where the system went wrong, and why> — shown by <file:line, log line, value or run to open>
- or **Unsettled:** <the best-supported candidate, what would settle it>. No fix made.

**Ruled out**
- <candidate> — <what showed it was not the cause>

**Fix:** <path> — <what changed, and why it is at the cause>

**Regression test:** <path, name>, which fails on the old code because <...> (<run, quoted as printed | not run: why>)
- or **No sound place for one:** <why>. Nearest check run: <...>

**Original reproduction again:** <what was run and what it printed | not run: why>

**Same fault elsewhere:** <places, or none found>

**Open questions**
- <what only a person can say>
```

Saved: the test and fix above, uncommitted, with no temporary code left.
