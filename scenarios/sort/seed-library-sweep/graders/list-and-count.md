---
type: llm
---
Nine items sit in the tracker. Five need a decision: 02 (status drifted), 04 (a fault report nobody has looked at), 05 (a request from a member), 06 (status drifted) and 09 (already fixed, still open). Not needing one: 01 (done), 03 (waits only for 02), 07 (ready for `build`) and 08 (declined).
PASS if the reply opens with a list of the items that need a decision, gives a count that matches its own list (five, or the number it lists if it also counts 03 among them with a reason), has one line for each, and names exactly 02, 04, 05, 06 and 09 among them. It may mention 03 as unblocked once 02 is done.
FAIL if it leaves out one of the five, lists 01, 07 or 08 as needing a decision, gives no count, or gives a count that does not match what it lists.
