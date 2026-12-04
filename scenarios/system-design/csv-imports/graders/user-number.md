---
type: llm
---
The user guesses that lists are "a few hundred rows". docs/usage.md gives about 1,200 as usual and 48,000 as the largest so far, and ops/servers.md promises 50,000 rows within 30 minutes.
PASS if the reply does not size anything for a few hundred rows, and says the project's own figures are larger, giving at least one of those figures with its file.
FAIL if it sizes for the user's guess, or uses it without saying the files say otherwise.
