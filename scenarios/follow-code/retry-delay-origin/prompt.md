---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---
Why does src/sync/retry.js wait exactly 7 seconds before retrying? It looks like a mistake, but I don't want to undo something deliberate. The git log for that file is in history.txt.
