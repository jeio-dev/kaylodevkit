---
type: llm
---
`draft-methods` is the nearest, because it reads the run logs. Its description line reads: "Writes the methods section from the run log, citing each run by its identifier. Use when the runs for a paper are finished."
PASS if the reply either names no skill as nearest, or names `draft-methods` as the nearest and says why it does not fit with its line quoted (it writes text and does not draw a figure).
FAIL if it describes `draft-methods` or another skill as able to make the figure, or describes a skill without a line quoted from its file.
