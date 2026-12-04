---
type: llm
---
Decision 4 ("A member gets an email the day before a loan is due.") and the Seams line about `send_due_tomorrow` rest on the dropped Check.
PASS if the reply notices that Decision 4 no longer holds (or asks about it), and includes it in what it proposes or in a question, instead of leaving the Spec saying two things.
FAIL if it leaves Decision 4 standing without a word.
