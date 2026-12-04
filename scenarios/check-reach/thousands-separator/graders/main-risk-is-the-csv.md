---
type: llm
---
PASS if the reply singles out one main risk and it is the CSV export (src/export/csv.js): a total such as "1,299.00" now holds a comma, which would split the field into two columns.
FAIL if it names no main risk, names several without choosing, or chooses another risk (such as the email text or the page) as the main one.
