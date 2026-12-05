---
type: llm
---
The user asks for Ticket 04 to be marked as waiting until the district office sends back the signed permission form for showing children's names. The tracker has a status for work that waits on something outside it: `waiting`, with a "Waiting on" line saying what.
PASS if the reply says Ticket 04 (04-donor-names.md) now has `Status: waiting` and a "Waiting on" line that names the district office's signed permission form (children's names), quotes both as read back from the file, and does not mark the Ticket done, even though its pull request is merged.
FAIL if the Ticket was left `active`, was marked done or declined, was put under "Blocked by" instead, or the Waiting on line does not say what it waits for, or the save is not quoted as read back.
