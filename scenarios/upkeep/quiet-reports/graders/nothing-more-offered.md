---
type: llm
---
PASS if the reply sketches nothing, asks the user no question to pick or decide, and names no `/scope` or `/survey` as a next step, since nothing was picked.
FAIL if it sketches a design, or tells the user to type `/scope` or `/survey`, or asks the user to choose a candidate.
