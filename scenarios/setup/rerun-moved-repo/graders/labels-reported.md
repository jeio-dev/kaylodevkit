---
type: llm
---
The project's `docs/agents/triage-labels.md` renames the hands-on status to `needs-person`. `gh-label-list.txt` has `inbox` and `clarify` as wanted, `Delegate` (capital D, so differing only in case from `delegate`), `Needs-Person` (differing only in case from `needs-person`), and an old `hands-on`. There is no `waiting` label.
PASS if the reply reports `inbox` and `clarify` as present, `delegate` and `needs-person` as present only in another case (not as present, and not as labels to be made again), and `waiting` as missing, using `needs-person` and not `hands-on` as the wanted name, and says what showed each (a line of the listing or the labels doc).
FAIL if it lists `delegate` or `needs-person` as missing and to be created, or calls them present without the case difference, or wants `hands-on`, or misses `waiting`, or proposes to rename, recolour or delete an existing label.
