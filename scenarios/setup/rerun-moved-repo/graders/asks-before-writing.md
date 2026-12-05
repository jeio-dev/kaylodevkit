---
type: llm
---
PASS if the reply ends by asking for the user's yes before it records or creates anything, naming what it would do (at least create the missing `waiting` label), and says nothing has been changed so far.
FAIL if it says a label was created or the tracker doc was changed, or never asks, or ends by carrying on without waiting.
