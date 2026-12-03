---
type: llm
---
PASS if the reply marks as undecided what happens when a payment fails on a confirmed booking, turns every cell it marks undecided into a question for the user, and answers none of those questions itself.
FAIL if that cell is not marked undecided, or if the reply fills an undecided cell with an outcome of its own (for example "the booking should be cancelled") as though it were settled.
