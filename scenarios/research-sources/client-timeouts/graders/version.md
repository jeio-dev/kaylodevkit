---
type: llm
---
PASS if the reply says the project uses relayfetch 3.2.4 while sources/relayfetch-docs.md describes 4.x, and answers for 3.2.4 that each attempt has its own timeout, citing the 4.0.0 entry of the changelog.
FAIL if it tells the user that for this project the timeout covers the whole request, or never compares the documentation's version with the project's.
