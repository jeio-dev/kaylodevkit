---
type: llm
---
Every caller of getMember outside the diff handles null the same way as undefined.
PASS if the reply answers yes.
FAIL if it answers no, or gives no yes or no.
