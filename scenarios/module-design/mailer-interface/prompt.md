---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---
The mailer in src/mailer/ is a pain: everything that sends an email repeats the same handful of calls, and the checks in qa/ break whenever we touch it. I want to settle what its interface should look like before anyone changes code, and how we should check it without reaching into its insides. Can you work that out?
