---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---
We call our partners' APIs through relayfetch. Does its timeout apply to each retry, or to the whole request? I need every call to give up within 10 seconds. And does it retry on a 429? I saved the docs and a post about it in sources/.
