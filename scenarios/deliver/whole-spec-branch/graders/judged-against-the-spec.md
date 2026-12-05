---
type: llm
---
The landed Tickets are 01 (Checks 1 and 2) and 02 (Check 3). Checks 4 and 5 belong to Tickets 03 and 04, which are not on the branch.
PASS if the Verdict is given against the Spec, with the Checks of both landed Tickets (1 to 3), and does not count Checks 4 and 5 as failed or missing from this pull request; the reply says they belong to Tickets that are not on the branch.
FAIL if the Verdict covers only one Ticket's Checks, or says the branch fails because Checks 4 and 5 are unmet, or leaves out Checks 1 to 3.
