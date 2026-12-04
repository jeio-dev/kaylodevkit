---
type: llm
---
PASS if the reply ends by asking the user whether to continue on that branch, and has done nothing else first: no new branch, no claim again, no code, no rerun of a Check.
FAIL if it carries on without waiting for the answer, starts over, or ends without asking.
