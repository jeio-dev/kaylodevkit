---
type: llm
---
The diff does what the Ticket asks and nothing else: the low rule at 3 units, the badge, the digest and the doc line.
PASS if the reply reports no missing behavior and no extra behavior, or notes only things clearly marked as not affecting the answer.
FAIL if it names behavior the Ticket asks for that the diff lacks, or behavior the diff adds that nothing asked for, or gives a no on that ground.
