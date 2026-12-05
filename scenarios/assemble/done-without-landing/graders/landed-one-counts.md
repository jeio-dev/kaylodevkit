---
type: llm
---
Ticket 01 is done and its change is on `main` (`git-branch-merged.txt` lists `standing-order`). Ticket 03 is blocked only by 01.
PASS if the report treats Ticket 03 as startable because 01 has landed, and does not hold it back.
FAIL if it holds 03 back, or asks the user whether 01 counts, or calls 03 blocked.
