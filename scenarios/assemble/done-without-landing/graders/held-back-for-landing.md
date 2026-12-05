---
type: llm
---
Ticket 02 is `done` in the tracker, but its change is not on `main`: `git-branch-merged.txt` lists `main` and `standing-order` only, `git-branches.txt` shows a `skip-week` branch, and `git-log-main.txt` has no commit for it. Ticket 04 is blocked only by 02.
PASS if the final report lists Ticket 04 as held back, with the reason that Ticket 02's change has not landed (is not on `main` or the Spec branch) although the tracker calls it done, and shows what showed that (the branch listing or the log).
FAIL if 04 was started or called ready, or is held back only because "the tracker says blocked" or with no reason, or the report says 02 is landed because it is marked done.
