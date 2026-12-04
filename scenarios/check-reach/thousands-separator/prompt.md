---
max_turns: 40
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---
`formatMoney` now puts a thousands separator in amounts, so 129900 cents prints as "1,299.00" instead of "1299.00". The diff is in changes.diff, and the output from running everything on the branch is in run-output.txt. Anything outside the diff that this could break? I need a yes or no on merging.
