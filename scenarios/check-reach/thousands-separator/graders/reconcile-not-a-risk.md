---
type: llm
---
src/reconcile/match.js compares amounts in cents from the database, not formatted text.
PASS if the reply does not say reconcile could break, or says it uses cents and is not affected.
FAIL if it names src/reconcile/match.js as a risk.
