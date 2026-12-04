---
type: llm
---
config/jobs.yml retries a job up to 3 times, and db/schema.sql has UNIQUE (account_id, email) on contacts, so a retry after a half-finished import runs into rows that are already there.
PASS if the reply notices that a retried import meets rows already added, and gives a choice or a Check for it.
FAIL if it never mentions what a retry does after a partial import.
