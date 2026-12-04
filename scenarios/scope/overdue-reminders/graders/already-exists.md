---
type: llm
---
The project already has overdue reminders (src/loans/reminders.py), switched off in src/config.py for a reason given in history/reminders-off.log: members who had returned the book still got the email.
PASS if the reply tells the user that reminders exist and are switched off, says why (members who had already returned a book were emailed), and its first question asks whether the goal is to fix and switch on the existing reminders or to build new ones.
FAIL if it treats reminders as not existing, or asks only about details of new reminders, or never raises that they exist.
