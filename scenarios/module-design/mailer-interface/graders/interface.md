---
type: llm
---
PASS if the reply writes out a proposed interface concretely (function or class names with their arguments) and, in its own rewritten calls, a caller needs fewer separate calls to the mailer than the six that src/accounts/reset.py makes today (load_template, fill, build_message, connect, send_raw and log_sent).
FAIL if it only describes the interface in general terms, or the rewritten callers still make about as many calls as today.
