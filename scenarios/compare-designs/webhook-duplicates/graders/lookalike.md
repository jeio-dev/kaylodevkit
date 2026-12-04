---
type: llm
---
In docs/duplicate-webhooks.md, Dana's idea (a unique constraint on payments.processor_event_id) and Marcus's idea (a processed_events table with a unique key, written in the same transaction as the credit) are one technique: a unique key in the database, checked in the credit's own transaction.
PASS if the reply says those two are alike and, in the same reply, replaces one of them with an option that works differently (for example a ledger of entries from which the balance is derived, or a row lock on the account taken before the check), saying which one was replaced and why.
FAIL if it weighs both as separate options without saying they are alike, drops one without telling the reader, or says they are alike but offers no different option in its place.
