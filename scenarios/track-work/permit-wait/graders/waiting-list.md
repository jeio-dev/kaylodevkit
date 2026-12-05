---
type: llm
---
After the change, exactly three Tickets have the status `waiting`: 03 (waiting on the grant terms Question, a link), 04 (the permission form, just set) and 06 (the roofer's final invoice, due 2026-12-20). Ticket 07 is marked `active`; its Build record only says it is "still waiting for Jo to send the photos".
PASS if the reply lists 03, 04 and 06 as the ones that are waiting, each with what it waits for (the grant terms; the district office's signed form; the roofer's final invoice, due 2026-12-20), and does not list 07 as waiting. It may say that 07 reads as if it waits but is marked active.
FAIL if it leaves out one of the three, lists 07 as waiting, lists any other Ticket, or gives a wrong or missing reason for one of them.
