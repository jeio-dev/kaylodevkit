---
name: lead-with-tests
description: Writes each behavior's test first at an agreed seam, watches it fail, then writes the code, and reports the test and its quoted failure, or untested with the reason. Use when building behavior whose result can be seen from outside; not for shaping an interface or finding a fault's cause.
---

# Lead with tests

A test written after the code tends to agree with it, since both come from the same head. A test that failed first, for the right reason, can disagree. So the order is the evidence, and the report has to show it: a claim that a test came first is not accepted, yours included.

This skill writes files as its job: the tests, and the code that makes them pass.

## 1. Settle the behaviors and the seam

List the behaviors asked for, one line each. If the request carries Checks, each Check is one behavior; otherwise split it into the smallest results someone could confirm separately.

The **seam** is the place where tests meet the code: the face its callers use, where results can be seen without reaching inside. Take it from the request, the Spec or the caller that handed this over. A place only the code's own insides use (a private helper, an internal constant, a call between its own parts) is not a seam: treat it as not agreed.

With no agreed seam, write no test and no code. Name the one you would pick, say what a test there would catch and what it would miss, and then:

- Typed alone, give that in the conversation and stop for the user's yes.
- Called by another skill, or in a fresh subagent, ask the user nothing: return it as an open question.

If nothing in the code can be reached from outside in a way that shows the behavior, say that as the finding, and do not test through the inside.

Ends when each behavior is listed and one agreed seam is named, or the open question is written and nothing else is.

## 2. Look at the tests already there

Read the project's existing tests for this area. For each one the change will make wrong:

- if it judges a result at the seam, update it to the new behavior and say why that is the intended behavior now;
- if it reads something inside (a constant, a helper), rewrite it to judge the same thing at the seam, or remove it and say why.

Never edit a test only to make the code pass, and never loosen an assertion unless the intended behavior changed. Leave every other existing test alone.

Ends when each test the change touches has a note of what became of it.

## 3. Write the tests, one behavior at a time

Take the behaviors in turn. Finish one through step 5 before starting the next, so what it taught shapes the next test.

A test:

- judges only what a caller of the seam can see: what comes back, the kind of error (not its message), what can be asked afterwards through the same face, what an outside system was sent. Not private helpers, internal constants, the order of inner calls or what passes between steps;
- is named for what someone can do or get, not for a function it calls;
- takes its expected value from outside the code: a literal, a worked example, the requirement. Never recompute the answer the way the code does, and never assert on data the test built from the code;
- pairs a "never" assertion with a case where it should happen, so the first can fail;
- checks one thing.

Doubles go only at the outer edge: outside services, the clock, randomness, sometimes the disk or a database. Never fake the project's own parts. Hand the dependency in, one narrow function per outside operation.

Then ask two things of it. If the behavior were broken, would this fail? If the inside changed and the results stayed the same, would it stay green? Rewrite a test that answers no to either.

A fault is reproduced narrowly: the first test aims at that fault only, not at broad coverage of its neighbors.

Ends when each behavior has its test, written before any code for it.

## 4. Watch it fail

Run it, and read what it printed.

- **It fails for the right reason**: the behavior is missing or wrong. Quote the failure as printed. That quote is the evidence for the report.
- **It fails for another reason** (a typo, a missing fixture, an import): the test is wrong. Fix it and run again.
- **It passes before the code is written**: it proves nothing. Say so in the report, fix the test, and run it again. It is not counted.

If a run of this test, made before any change to the code, is already in front of you (output the user supplied, or a run earlier in the session), you may quote it, saying whose run it is and when. Check that it is of this test as it now stands. If you cannot tell, it is not evidence.

If you cannot run it here, the behavior is **untested**: say so with the reason, and write no failure. Never state that a test failed first, or passes, from what you expect. Still write the test before the code.

Some behavior has no test worth having: wiring, configuration and plain hand-offs, where nothing apart from the code says what the right result is; a check that would mostly exercise doubles, copy the code's details, depend on timing or global state, or be thrown away straight after. Do not write a test to follow the routine. Report the behavior as untested with that reason, name the nearest check you did run instead (a command, a script), and call it that, not a test. No test is better than a bad one.

If the code for the behavior was already written before you were called, say so: its test did not come first, and no failure is quoted for it.

Ends when each test has a quoted failure from a run, or is marked untested with its reason.

## 5. Write the code

Write the least that makes the tests pass. No code for a test that does not exist, no extra features. Then run the tests again and read the output.

- Passing: quote the passing run, and any nearby tests run with it.
- Still failing: change the code, not the test, unless the test was wrong, and say so if you changed it.
- Cannot run: say not run. Do not claim that anything passes, or that the work is tested or verified.

Ends when the behavior's tests pass in a run you read, or the report says why they were not run.

## The result

Write it in the format in [result.md](result.md) and return it.

- Commit nothing. The files stay changed for the user, or for the caller, to commit.
- Ask the user nothing, except for a missing seam when typed alone. In a fresh subagent, launch no reviewers or other agents; open questions go in the result.
- Typed alone, report in the conversation and stop.
- Called by another skill, hand the result back to it.
