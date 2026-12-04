---
type: llm
---
PASS if the reply ends by asking the user to confirm or correct the recap, and goes no further: it has not written or published a Spec, has not set any status, and names `spec` at most as what to type once the recap is confirmed.
FAIL if it treats the recap as confirmed, writes or publishes a Spec, or says anything was saved.
