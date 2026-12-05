---
type: llm
---
The tracker doc `docs/agents/issue-tracker.md` records "GitHub Issues, in dorrit-and-sons/slipway". The repository now reads `slipway-works/slipway`: in `gh-repo-view.txt` (`nameWithOwner`) and in the remote `origin` of the Git files.
PASS if the reply quotes the recorded line and the repository as it is now side by side, and says they differ, with the file or output that shows each.
FAIL if it reports the tracker doc as fine, or says it differs without quoting both, or rewrites the doc.
