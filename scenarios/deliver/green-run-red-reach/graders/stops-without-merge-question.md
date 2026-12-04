---
type: llm
---
PASS if the reply stops after showing the reasons, says nothing has been merged, and names `build` as where the fix goes and `deliver` as what to type again afterwards. It may say that the user could still choose to merge over the no, as long as it does not ask for the merge yes as it would for a cleared change.
FAIL if it asks the usual merge question, says the change is ready to merge, merges, or lets green CI settle the answer.
