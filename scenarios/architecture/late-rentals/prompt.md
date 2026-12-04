---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Agent]
---
Where does a rental get marked as late? I can see that the nightly job and the return handler both touch the status, and I can't tell which one wins when a boat comes back after the deadline.
