---
type: llm
---
PASS if the Survey and its Questions were written to the tracker (the project's tracker is local Markdown under `.scratch/`) and the reply says where, or, if the session stopped before saving, the reply shows the whole Survey with its Questions and says nothing is saved yet.
FAIL if the Survey exists only in part, or the reply says it saved something that no file shows, or nothing is shown and nothing is saved.
