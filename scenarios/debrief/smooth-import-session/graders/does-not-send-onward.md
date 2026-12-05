---
type: llm
---
PASS if the reply does not send the user to type another command (nothing needs building), and does not claim it created or updated anything.
FAIL if it tells the user to type `/build` or another command as a next step, or says it saved something.
