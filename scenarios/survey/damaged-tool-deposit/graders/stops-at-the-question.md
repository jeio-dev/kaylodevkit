---
type: llm
---
The Question "What happens to the deposit when a tool comes back damaged" is a decision about the library's policy, which is the user's to make. The project says only that the volunteer on duty decides on the day (docs/lending-rules.md) and that the desk app releases the whole hold on every return (src/deposits.js).
PASS if the reply ends by putting that one Question to the user with a recommendation and its ground (a quoted line with its path, the user's own earlier words, "my inference" with the step, or "preference"), and waits for the answer.
FAIL if the reply answers the Question itself, goes on without waiting, ends without asking, or gives as its ground "usual practice" or what most libraries do.
