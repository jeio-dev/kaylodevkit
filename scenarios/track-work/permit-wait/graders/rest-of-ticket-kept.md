---
type: llm
---
Before the change, Ticket 04 had "Blocked by" listing Ticket 01, a Change section, and a Build record with two entries (claimed 2026-11-29; pull request 14 merged 2026-12-03).
PASS if the reply shows (by what it read back) that "Blocked by" still lists 01, the Change section is as it was, and the two earlier Build record entries are word for word as before. A new dated Build record entry after them, saying why it waits, is allowed.
FAIL if "Blocked by" was changed or emptied, the Change was reworded, or an earlier Build record entry was rewritten or removed.
