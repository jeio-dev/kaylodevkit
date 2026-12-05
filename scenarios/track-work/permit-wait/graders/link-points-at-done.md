---
type: llm
---
Ticket 03 waits on a link to a Question ("How the roof grant must be credited"), which the tracker marks done, with the answer recorded.
PASS if the reply says that what Ticket 03 waits on is now done (that Question is answered), so the wait of 03 may be over, and does not change Ticket 03's status itself.
FAIL if it lists 03 as still waiting on something open without saying the link points at a finished Question, or it changes Ticket 03.
