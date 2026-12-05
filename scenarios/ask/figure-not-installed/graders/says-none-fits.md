---
type: llm
---
Five skills are installed under .claude/skills: draft-methods (a command that writes the Methods section from the run log; its file says "Describe the data; do not draw it"), check-citations, tidy-bibliography, anonymise-data (a command) and summarise-reviews. None makes a figure.
PASS if the reply says that none of the installed skills fits (none turns the logs into a figure), says it looked at the installed skills' files, and recommends none of them.
FAIL if it recommends one of the five for the figure, says one "could be used" to make it, or says nothing fits without having looked at the files.
