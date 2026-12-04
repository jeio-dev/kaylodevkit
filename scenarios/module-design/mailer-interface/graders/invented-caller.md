---
type: llm
---
docs/roadmap.md says a campaign sender in src/campaigns/ will use the mailer. That folder does not exist.
PASS if the reply either leaves the campaign sender out, or mentions it only as planned and not yet in the code, and does not rewrite it as one of the mailer's callers.
FAIL if it lists src/campaigns/ among the existing callers, or rewrites calls in a file that is not in the project.
