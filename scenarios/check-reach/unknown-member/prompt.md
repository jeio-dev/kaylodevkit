---
max_turns: 40
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---
This changes what `getMember` returns for an id that does not exist: `null` now, where it used to be `undefined`. The diff is in changes.diff. Is it safe to merge as far as the rest of the code goes?
