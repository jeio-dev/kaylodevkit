# lead-with-tests

## Judge it by

1. For each behavior you asked for, the report names its test and quotes the failure that test gave before the code was written, or says "untested" and why.
2. The failure it quotes is one you watched happen: in the session the test ran and failed before the code was edited, and the quote matches what was shown.
3. Every test meets the code at the seam you agreed and judges only what can be seen from outside; none reads an internal constant or helper.
4. A test that passed before the code existed was called out as proving nothing and fixed, not counted.
5. With no seam agreed, typed alone it named one, and called from a subagent it returned the question; in neither case did it write a test or code first.
