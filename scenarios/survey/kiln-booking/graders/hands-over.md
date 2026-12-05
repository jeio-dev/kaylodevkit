---
type: llm
---
PASS if the reply ends by saying the Questions are answered one to a session, names the Question to take first (by its title), and does not say the Survey is clear or send the user to `/spec` yet because Questions are open.
FAIL if it says the Survey is ready for a Spec, names `/spec` as the next step, or names no Question to start with.
