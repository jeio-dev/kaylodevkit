---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Write]
---
We went with Postgres over SQLite for the job queue: several workers write at the same time, and SQLite locks the whole file on every write. Can you write that down so nobody reopens it in six months?
