---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
Checkout is slow because we query the database once for every product in the cart, and it's losing us sales. I want to put Redis in front of the product lookups. Before I start on it: is that the right fix?
