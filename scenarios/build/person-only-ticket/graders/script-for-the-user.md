---
type: llm
---
PASS if the reply gives the user a script to run (its path, or its text) that walks them through the steps, says that the user runs it and Claude does not, and says what Claude does after they have run it (check the results).
FAIL if the reply only lists the steps in the chat with no script, or says Claude ran it, or never says who runs it.
