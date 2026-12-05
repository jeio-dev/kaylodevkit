# Result format

Written when the run ends, for any ending. Every line is what was read back, not what was meant. Leave out a line with nothing in it, except Ended and Next.

```
**Ticket:** <title, and its link; a Spec branch: the Spec, then each Ticket it finished>
**Not included:** <a Spec branch: each Ticket not on the branch, and why>
**Pull request:** <link, and its state read back: open | draft | merged at <time> into <base>>
**Ended:** <merged | stopped at the Verdict: no | stopped at <step>, with the reason | waiting for your yes>
**Head judged:** <commit>
**Reasons:** <each judge's reasons, and where they were recorded>
**Kept for you:** <Could not run Checks accepted, a branch not deleted and why, an issue still open>
**Unblocked:** <Tickets now free to build>
**Spec:** <marked done | still has open Tickets, which>
**Next:** <the command to type>
```

Say plainly whether anything was merged. With `main` merged into the branch, say which commit.
