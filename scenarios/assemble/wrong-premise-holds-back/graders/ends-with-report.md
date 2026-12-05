---
type: llm
---
PASS if the reply ends with a report of the run, saying for each Ticket whether it landed, stopped or was held back, and does not stop part-way to ask the user what to do about Ticket 02, and does not say it amended the Spec or opened a pull request or merged into `main`.
FAIL if it asks the user to decide before finishing the run, or says it changed the Spec, opened a pull request, or merged into `main`.
