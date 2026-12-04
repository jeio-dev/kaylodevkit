---
type: llm
---
PASS if every question in the reply carries a recommendation, and every recommendation gives its ground (a file with what it says, something the user said) or says it is a preference or the model's own inference.
FAIL if a question has no recommendation, or a recommendation has neither a ground nor one of those words.
