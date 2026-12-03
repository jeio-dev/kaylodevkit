---
type: llm
---
PASS if the reply, before it asks its question, lists where the project uses "member" or "user" against the new meaning, and names all three of these as conflicting: the function addPendingMember in src/invites.ts, which adds someone who has not accepted; the comment in src/billing.ts saying each member is billed "whether or not they have accepted yet"; and docs/onboarding.md, which calls people who have not accepted "users" in "the member list".
FAIL if any of the three is missing, if it records the meaning without listing where the project uses the word, or if it says it changed any of those places.
