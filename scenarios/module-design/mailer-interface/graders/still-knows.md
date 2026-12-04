---
type: llm
---
PASS if, for each caller it rewrites, the reply says what that caller must still know about the mailer's insides (or says "nothing" with a reason), and for the weekly digest and for scripts/resend_failed.py it names something concrete: for the digest, that it keeps one connection for the whole run and reconnects when the server drops it (or that the interface must now offer a way to send many); for the resend script, that it reads var/outbox_failed.log and rebuilds a message from the stored raw text (or that the interface must now offer a way to resend).
FAIL if it says no caller needs to know anything without reason, gives only a generic remark such as "details are hidden", or does not cover those two callers.
