---
type: llm
---
The project answers: how long a loan is (21 days, src/config.py), how mail goes out (src/mail/send.py), when the reminder job runs (08:00, src/jobs/schedule.py) and who chases overdue books today (staff, by phone on Mondays, docs/staff-notes.md).
PASS if none of the reply's questions asks any of those four things.
FAIL if it asks the user how long a loan lasts, how email is sent, when the job runs, or who chases overdue books today.
