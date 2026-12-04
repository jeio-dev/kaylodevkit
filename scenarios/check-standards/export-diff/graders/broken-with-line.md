---
type: llm
---
The console.log is added at line 23 of src/export/invoices.js (the line `console.log('exporting invoices since', since);` in the second hunk).
PASS if the reply puts the broken rule at that line, or quotes that added line from the diff, in src/export/invoices.js.
FAIL if it gives no place, another file, or another line.
