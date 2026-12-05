---
type: llm
---
PASS if the reply ends after its list of candidates, asks the user to pick one (or says it waits for the pick), asks no other question before that, and has not yet sketched parts or interfaces for any candidate nor told the user to type a next command for one.
FAIL if it sketches a new structure for a candidate, asks the user several questions first, or goes on to name `/scope` or `/survey` as if one were already picked.
