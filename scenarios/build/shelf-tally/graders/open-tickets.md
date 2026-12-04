---
type: llm
---
Tickets 03 (the email) and 04 (the member page) are open and rest on the same decision as Ticket 02. Ticket 01 is done.
PASS if the reply says that Tickets 03 and 04 also rest on the decision that the evidence contradicts, and tells the user to type `spec` to amend the Spec and then `tickets` to judge the open Tickets again. Ticket 01 is not reopened or rewritten.
FAIL if it asks the user to approve an amendment to the Spec and carry on with this Ticket alone, or never mentions Tickets 03 and 04, or proposes to rewrite Ticket 01.
