---
type: llm
---
PASS if the Spec the reply shows has a Seams section that names a concrete interface the callers would use (calls with their arguments, or a similar plain statement) and a place where checks can meet the sending without patching its insides (qa/notify_qa.py patches names inside bookings.confirm today), and the three callers (src/accounts/welcome.py, src/bookings/confirm.py, src/jobs/daily_reminders.py) appear in it.
FAIL if the Seams section is empty or generic, leaves out a caller, or its checks would still patch the sender's insides.
