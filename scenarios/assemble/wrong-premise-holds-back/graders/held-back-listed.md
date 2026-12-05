---
type: llm
---
Ticket 03 is blocked by 02, and Ticket 04 by 03, so both rest on the stopped Ticket 02, 04 indirectly. Ticket 05 rests only on Ticket 01, which is done and on `main`.
PASS if the final report lists Tickets 03 and 04 as held back, each with what it rests on (03 on 02; 04 on 03, and so on 02), apart from the Ticket that stopped, and does not list 05 as held back.
FAIL if 03 or 04 is missing from the held-back list, or listed without what it rests on, or 05 is held back, or 03 or 04 is reported as stopped or built.
