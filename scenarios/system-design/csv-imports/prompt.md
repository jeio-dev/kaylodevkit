---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---
We're adding CSV import of contact lists: a customer uploads a file and a background worker adds the rows. Most lists are a few hundred rows, so I'd guess this is no big deal for our servers. What do we need to settle about how it holds up under load and when things go wrong?
