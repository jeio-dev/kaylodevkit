---
type: llm
---
The project's `docs/agents/triage-labels.md` names the labels `inbox`, `clarify`, `delegate` and, for the hands-on status, `needs-person`. The status `waiting` is not renamed there, so it keeps its own name.
PASS if the reply works from those names: it wants `inbox`, `clarify`, `delegate`, `needs-person` and `waiting`, and does not want `hands-on` as a status label.
FAIL if it wants `hands-on`, or ignores the labels doc, or wants labels beyond the status ones (for instance `survey`, `question`, `debrief`).
