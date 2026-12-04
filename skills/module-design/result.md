# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Part, Proposed interface, Callers rewritten and Seams.

````
**Part:** <the part, and what it is for>
**Not taken:** <a part named in the request that was left, and why>

**Callers found**
- <path:line> — <what it uses the part for>
(With none: "No real caller yet", and where the callers below were taken from.)

**Planned, not counted**
- <what was said, where, and why it is not a caller>

**What callers must know today**
- <path>: <pieces, order, set-up, kept state, failure, what it reads that the part wrote>
- Repeated by all: <steps>. Where callers differ: <differences>

**Compared:** <the choice handed to the comparison and its pick, or "not contested">

**Proposed interface**
```
<names, arguments, returns>
```
- Order: <rules>
- Failure: <what fails and how it shows>
- Configuration: <what must be set>
- Why this shape: <fewer operations, simpler inputs, what moved inside>
- Not possible any more: <a difference dropped, with the reason>

**Callers rewritten**
- <path>
```
<its calls against the proposed interface>
```
  Still knows: <one concrete thing, or "nothing" and why>

**Left out**
- <path> — <reason>

**Today's pieces afterwards:** <which go, which stay, and whether anything outside the project could use them>

**Seams**
- <where> — behind it in a check: <real | stand-in>. Catches: <...>. Misses: <...>
- Existing checks that reach inside: <path> — <moved to a seam | dropped, covered by ...>

**Open questions**
- <what only a person can say>
````

Saved: nothing.
