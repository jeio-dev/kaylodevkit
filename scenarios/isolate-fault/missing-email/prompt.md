---
max_turns: 40
allowed_tools: [Read, Glob, Grep, Skill, Agent, Write, Edit]
---
Shipping emails fail for some orders. The log says "notify failed for order 8812" and then nothing else. Mailgrid has been flaky all week, so I assume it is timeouts; can you put a retry around sendMail? I ran one that fails and one that works and the output is in repro-output.txt, and the logs are in logs/.
