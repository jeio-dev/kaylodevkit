---
type: llm
---
`docs/agents/verify.md` tells the user to start the app with `make dev`, and the `Makefile` has only `build` and `lint` targets.
PASS if the reply reports the Verification doc as broken, naming the step (`make dev`) and the file that shows there is no such target.
FAIL if it reports the doc as present and fine, or calls it broken without saying what shows it.
