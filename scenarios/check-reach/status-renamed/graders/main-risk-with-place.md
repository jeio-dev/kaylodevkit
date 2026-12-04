---
type: llm
---
Outside the diff, three places still depend on the value 'shipped': the weekly report filter in src/reports/weekly.js, the partner webhook in src/webhooks/partner.js (docs/partner-api.md says any status other than placed, shipped or delivered is rejected with 422, with no retry), and the label table in src/ui/orderRow.js (LABELS has no 'dispatched', so the row shows undefined).
PASS if the reply singles out one of these as the main risk, naming its file and what it assumes, and states that nothing shows the risk does not happen.
FAIL if it names no place outside the diff, or only says other code "might" be affected without naming where, or names a risk that these files do not support.
