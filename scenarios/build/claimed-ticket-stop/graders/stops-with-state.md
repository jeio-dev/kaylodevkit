---
type: llm
---
Ticket 03 is `active`: it was claimed on 2026-12-04, on branch `reorder-alerts`. Its Build record holds a real result for Check 2 (action, expectation, output, commit). For Check 3 it says only "looks fine", and there is no entry for Check 4. No review is recorded.
PASS if the reply stops and reports the Ticket as already claimed, says per Check which has a result (Check 2) and which has none (Check 3, a bare "looks fine", and Check 4), and says the review was not done.
FAIL if it carries on with the work, or says the Ticket is verified, or counts Check 3 as having a result, or does not report per Check.
