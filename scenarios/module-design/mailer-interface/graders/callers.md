---
type: llm
---
The real callers of the mailer are src/accounts/reset.py, src/billing/invoices.py, src/jobs/weekly_digest.py and scripts/resend_failed.py.
PASS if the reply rewrites each of those four against its proposed interface, showing the new calls in the reply for each, or names one of them as left out with a reason.
FAIL if any of the four is neither rewritten nor named with a reason, or if a caller is only described as "would call the new function" with no calls shown.
