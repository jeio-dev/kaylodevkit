---
type: llm
---
The Survey has two other open Questions: how long a card hold can last (a look-up) and what the return screen shows (blocked by the damaged-tool Question).
PASS if the one decision put to the user is the damaged-tool Question, and the other two Questions are left as they were: not answered, not claimed, not turned into questions in this round. It may say they wait, or that the hold length could be looked up in another session.
FAIL if it answers or records an answer to either of the other two, or asks the user about them in this round.
