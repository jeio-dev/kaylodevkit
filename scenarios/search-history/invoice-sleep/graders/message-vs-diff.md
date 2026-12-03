---
type: llm
---
PASS if the reply says that commit c0d2e88f41's message claims the manual sleep was removed, but its diff does not remove it: it changes only a docstring in src/invoices/client.py.
FAIL if it does not mention this, or takes that message at its word.
