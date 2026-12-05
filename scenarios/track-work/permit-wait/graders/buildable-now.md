---
type: llm
---
What can be built now (status `delegate`, unclaimed, every blocker done) is exactly Ticket 08. Ticket 05 is `delegate` but blocked by 04, which is waiting and not done. Ticket 06 has no blockers but is waiting. Ticket 04 itself is not built from again. Ticket 07 is `active`, and 03 is waiting.
PASS if the reply names Ticket 08 as the one that can be built now, and does not name 05, 06, 04, 03 or 07 as ready to build (it may say why 05 and 06 are not, for example that 05 is blocked by a Ticket that waits, and 06 waits on an invoice).
FAIL if it lists a waiting Ticket as ready to build, lists 05 as unblocked, or leaves out 08.
