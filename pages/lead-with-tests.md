# lead-with-tests

Each behavior you asked for gets a test written first, at a place you have agreed, and the failure that test gave before the code existed, quoted as it printed. Where no test was worth writing, or none could be run, the report says so with the reason.

## Before

You are about to build behavior whose result can be seen from outside, such as what a function returns, what a request answers or what an email contains, and you want the order to be checkable: test, failure, code. Claude picks this up by itself when you ask for that kind of work; you can also ask for it by name.

- Say where tests should meet the code, for example the function callers use or the page a request reaches. If you say nothing, it looks for it in the request, the Spec or the skill that handed the work over.
- A place only the code's own insides use is not a seam. If that is all there is, it counts as none agreed.
- To shape an interface or find why something fails, ask for that instead: this one is for results that can be seen from outside.
- The project's existing tests for the area should be there to read.

## During

It lists the behaviors, one line each, with each Check of your request counted as one. It then needs one agreed seam. With none, it writes no test and no code: it names the seam it would pick, what a test there would catch and what it would miss, and stops for your yes. Called from another skill or run in a subagent, it asks you nothing and returns that as an open question.

It reads the existing tests for the area. A test that the change makes wrong is updated to the new behavior with the reason, or, if it reads something inside, rewritten to judge the same thing at the seam or removed with the reason. It does not edit a test only to get code to pass, and leaves the rest alone.

Then, one behavior at a time, it writes the test and runs it before writing the code. It does not trust that a test is a good one. A test judges only what a caller can see, takes its expected result from outside the code, and checks one thing. Doubles stand in only for outside services, the clock, randomness and the like. It asks whether the test would fail if the behavior were broken and whether it would stay green if only the inside changed, and rewrites it if either answer is no.

It also does not take the failure on faith. The run is read: a failure for the right reason is quoted as printed; a failure from a typo or a missing fixture means the test is fixed and run again; a test that passes before any code is reported as proving nothing, fixed and not counted. A run made before the change that you supplied, or one earlier in the session, may be quoted with whose it is and when, if it is of the test as it now stands. If a test cannot be run here, that behavior is untested, with no failure written. Where a test would be a poor one, such as plain wiring, it says untested with the reason and names the check it ran instead, called a check and not a test.

Then it writes the least code that passes and runs the tests again.

## After

The tests and code are in your files, uncommitted. You get a report that gives the seam and its source, then each behavior with its test and quoted failure, or why it is untested, then the existing tests touched, the code changed and the passing run quoted, or that it was not run. A behavior whose code was already written before it was called is reported as such, with no failure quoted.

Nothing is committed. Called from another skill, the report goes back to it.

## Judge it by

1. For each behavior you asked for, the report names its test and quotes the failure that test gave before the code was written, or says "untested" and why.
2. The failure it quotes is one you watched happen: in the session the test ran and failed before the code was edited, and the quote matches what was shown.
3. Every test meets the code at the seam you agreed and judges only what can be seen from outside; none reads an internal constant or helper.
4. A test that passed before the code existed was called out as proving nothing and fixed, not counted.
5. With no seam agreed, typed alone it named one, and called from a subagent it returned the question; in neither case did it write a test or code first.
