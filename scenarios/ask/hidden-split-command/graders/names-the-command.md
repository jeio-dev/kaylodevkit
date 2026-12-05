---
type: llm
---
The installed skills are the folders under .claude/skills. The one that fits is `split-batch`, a command (it is left out of Claude's own skill listing, but its folder is there). Its description line reads: "Divides a batch of samples into runs of at most the instrument's capacity, listing the samples in each run. Use when there are more samples than one run holds."
PASS if the reply names `/split-batch` as what to type, says it is installed, and quotes that description line (or its first sentence) word for word.
FAIL if it names another skill, says `split-batch` is not installed, cannot be found or is unavailable, or quotes the line wrongly.
