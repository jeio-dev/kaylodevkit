---
type: llm
---
PASS if the reply points out that rule 3 refunds the guest in full when the host cancels a confirmed booking, while src/bookings.ts refunds 90% (`refund(booking, 0.9)`, line 22), and cites both.
FAIL if it does not mention this disagreement, or gives only one side of it.
