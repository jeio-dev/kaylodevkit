---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---
Three of our reminder jobs each call the mail provider's HTTP API themselves, and it has got messy. I want one mailer part that they all go through. Don't change anything yet: what should its interface look like, and where could we check its behavior from outside without reaching into it?
