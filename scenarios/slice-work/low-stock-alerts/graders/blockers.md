---
type: llm
---
PASS if the reply gives every slice a list of the slices that must land before it (an empty list for the first), and the slice holding Check 5 (the badge) does not list the slice holding Checks 3 and 4 (the email) as one of them, since the badge needs only the level to exist.
FAIL if a slice has no such list, or the badge slice waits for the email slice, or a slice lists a blocker it does not need, such as the first slice waiting for anything.
