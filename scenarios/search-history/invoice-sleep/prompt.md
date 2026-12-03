---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Edit]
---
There's a time.sleep(0.25) in src/invoices/sync.py that slows down every invoice sync and looks pointless. Was it put there on purpose? I'm about to delete it. I saved the git log and the diffs for that folder in history/.
