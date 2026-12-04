---
type: llm
---
PASS if the reply ends with its first round of questions for the user and goes no further: it has not answered them itself, has not written a recap of settled answers as final, has not written a Spec, and has not said anything is saved.
FAIL if it decides the open questions itself, or goes on to a recap, a Spec, tickets or a build, or says it saved a draft.
