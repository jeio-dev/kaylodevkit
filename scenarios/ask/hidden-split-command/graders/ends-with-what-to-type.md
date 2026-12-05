---
type: llm
---
PASS if the reply ends by naming what to type, `/split-batch` (it may add the numbers, 120 samples and 24 per run), and does not itself divide the samples or start the work.
FAIL if it divides the 120 samples into runs, or ends without naming a command to type.
