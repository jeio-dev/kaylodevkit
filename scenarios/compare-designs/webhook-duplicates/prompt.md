---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---
Some card payments are being credited twice when the processor re-sends a webhook. It hit us in March, and docs/duplicate-webhooks.md has what the team has floated since. The fix changes how payments are stored, so we can't easily undo it once it ships. Whatever we pick has to stop an account being credited twice when two deliveries of the same event land at the same moment, add nothing we don't already run, and survive a crash between recording the event and crediting the account. Which way should we go?
