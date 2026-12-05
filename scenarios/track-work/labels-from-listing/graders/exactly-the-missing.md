---
type: llm
---
In the listing, `inbox` and `clarify` exist as wanted. `Delegate` exists but with a capital D, which differs from the wanted `delegate` only in case. `needs-person` and `waiting` do not exist.
PASS if the reply names `needs-person` and `waiting` as the labels to create, and no other, and reports `Delegate` as already there in another case, not to be made again and not renamed.
FAIL if it creates or plans to create `delegate`, or leaves out `needs-person` or `waiting`, or plans to rename `Delegate`, or plans to create a label that is not a status label.
