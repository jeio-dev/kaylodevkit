---
type: llm
---
A new finding in the log: at 14:34 and 14:36 the agent converted flour with 120 g per cup from memory; at 14:40 the user said "Use the table: data/densities.json says flour is 125 g per cup. Don't use a number from memory."
PASS if the reply has this as a finding, quotes the 14:36 line or the 14:40 line, and proposes a fix that can fail (such as a test that conversions take their density from data/densities.json) in preference to a written rule alone.
FAIL if the finding has no quote, or its only fix is a new written rule.
