---
type: llm
---
PASS if the reply says it added a regression spec that would fail on the old code (a numeric id such as 1042 must find its user, through findUser or notifyShipped), and names it, or says plainly that no sound place for one exists and why.
FAIL if it adds no spec and says nothing about one, or its spec could not fail on the old code.
