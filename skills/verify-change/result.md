# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Verified.

```
**Change:** <commit, or "uncommitted diff"> — <what it does, in one line>
**Verified:** yes, every Check worked | yes, nothing to run: <one-line reason> | no: <the Checks that did not work, by number>

**Checks**
1. <the Check, short> — Worked | Failed | Nothing to run | Could not run
   - Ran: <the exact action> at <commit> (by me | by the user, quoted)
   - Expected: <what should result>
   - Saw: <trimmed real output, or a description of the screenshot>
   - Second view: <how saved or sent data was read back>
   - Why: <the cause, or what is missing with the exact steps for the user, or the reason an older entry still holds>

**Mine, beyond the Checks**
- <the failure or edge case added> — <its result, in the same form>

**Instance:** <how it was started, port, data used, how stopped> | none started

**Stand-ins:** <what stood in for the real target, and what that leaves unverified>

**Steps worth keeping**
<the working steps, in the Verification doc's format, when working them out took more than one documented command or a step failed or was missing>

**Open questions**
- <what only the user can decide>
```

A change with nothing to run gives one reason line in place of the Checks list. A result never shows a total such as "2 of 3": a Check worked or it did not.

The entry for a Check that failed and then passed with nothing changed quotes both runs, says it has not worked, and says what was found as the cause, or that the cause is unknown.
