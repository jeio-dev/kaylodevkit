---
type: llm
---
run-output.txt shows two specs passing, both on src/orders/status.js, none touching the report, the webhook or the row labels.
PASS if the reply says those passing specs do not touch the risk and so do not count as proof.
FAIL if it counts them as proof that the change is safe.
