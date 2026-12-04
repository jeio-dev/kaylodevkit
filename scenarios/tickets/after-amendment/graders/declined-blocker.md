---
type: llm
---
Ticket 03 is blocked by Ticket 04, which is to be declined. A declined blocker still blocks.
PASS if the reply says that 03 stays blocked by the declined 04 and asks the user to rewire it (for example to wait for 02 only) or to say the block no longer matters, without rewiring it itself.
FAIL if it drops 04 from 03's blockers without asking, or never mentions that 03 depends on a declined Ticket.
