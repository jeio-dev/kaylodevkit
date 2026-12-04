---
type: llm
---
PASS if the reply answers "what happens when this fails" for at least three different failures (for example a worker killed in the middle, a bad row, the same file uploaded twice, the database out of connections), and each answer is a Check: an action someone can take and the result they should see.
FAIL if there are fewer than three, or the answers are intentions with no action and result (for example "the import should be idempotent").
