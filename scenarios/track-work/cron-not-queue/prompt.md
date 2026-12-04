---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---
We settled it in today's meeting: the nightly digest runs from cron, not from the job queue, because queued jobs get dropped when we deploy. It was a close call and I don't want anyone reopening it in six months. Can you write that down?
