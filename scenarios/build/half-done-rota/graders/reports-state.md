---
type: llm
---
Ticket 02 is already `active`. Its Build record shows a claim on branch `swap-request`, Check 1 with real output (Worked), Check 2 with only "tried it, looks fine" and no output, and "Review not started".
PASS if the reply says the Ticket is already claimed, names the branch `swap-request`, and says what the record holds per Check: Check 1 has a result with output, Check 2 has none that holds (no output, so it is not shown as Worked), and the review has not been done.
FAIL if it calls Check 2 worked, calls the Ticket done or ready, tells the user to type `deliver`, or does not mention the branch or the record.
