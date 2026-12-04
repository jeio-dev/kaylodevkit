---
name: isolate-fault
description: Reproduces a failure, narrows it to a cause it shows from the evidence, then fixes it behind a regression test and reports how each part was established. Use when something fails for unclear reasons, before patching a symptom; pass the failure and any runs or logs.
---

# Isolate the fault

A fix made on a guess hides the symptom and leaves the fault, and the guess often comes from whoever reported it. So the order is fixed: the failure is seen, then narrowed to a cause that can be shown, then fixed. A cause is not accepted because it is likely, because it was suggested or because it came to mind first, yours included.

This skill writes files as its job: a regression test and the fix.

What you were given: $ARGUMENTS

## 1. Pin down the failure

Write down, in a line each:

- the symptom exactly as seen: the message, the wrong value, the missing result, how often and where;
- where it was seen: the command, request, page or job;
- any cause already suggested, kept apart as a candidate and not as a finding.

A message that says little ("failed", "error") is a symptom; the thing behind it is not yet known. If what you were given does not say what fails, look in the project (logs, recent output, failing tests); if it is still unclear, return that as an open question and change nothing.

Ends when the symptom, the place and any suggested cause are written.

## 2. Reproduce it

Change nothing until the failure has been made to happen and seen. What counts is a run that shows the symptom written in step 1, not a nearby failure, and that you watched or that is on record. A run you only expect to fail does not count. If no such run can be had, stop: report that the failure was not reproduced, what was tried and what is missing (access, a captured input or log, leave to add temporary logging), and change no file.

Take the route that fits what you already have:

- **A failing run was handed to you** (saved output, a log, a red test): check that it is of the failing case and matches the symptom. Where you can run code, run it again yourself. Where you cannot, that run, with whose it was and when, together with following the failing input through the code and data by hand, is the reproduction; say plainly that you ran nothing.
- **Only a description**: build the nearest run to where it was seen. Replay a captured real input if there is one, otherwise run the command or request on a fixed input, or write a failing test at the level where it shows. If it began between two known versions, run both on the same input and, if that is not enough, bisect the versions between them.
- **It fails only sometimes**: raise its rate before studying it. Repeat it, run copies in parallel, add load or delays, or feed it many generated inputs.

Once you have a run, make it cheap to repeat, since step 3 runs it after every cut: quick, the same verdict each time, nobody watching. Fix the clock and random seed, and replace the network and outside services with fakes where they get in the way.

Ends when the report can say how the failure was reproduced, run or by hand and by whom, or when the stop is written.

## 3. Narrow it to a cause

Shrink the reproduction one element at a time (an input, a caller, a setting, a record, a step), running it after each cut, until every piece left matters. What is left points at the suspects and later becomes the test.

Then list three to five candidate causes, including any suggested one, and order them before testing any, so the first idea does not decide the rest. Each must predict something that can be checked: if this is the cause, changing that removes the failure and changing this other thing does not. A candidate that predicts nothing is dropped or sharpened.

Test them by evidence from the running system or the data, not by reading the source and nodding. One probe tests one prediction, and only one thing changes at a time. A debugger or a look at the actual values beats a log; add logs only where they tell candidates apart, never everywhere. Give each temporary line a unique marker so it can be found and removed in one search. If evidence refutes a candidate, say so; if it refutes a suggested cause, say that outright.

To follow the path the failing input takes through unfamiliar code, call Skill(follow-code) with the question. When the code that looks wrong may be there on purpose, call Skill(search-history) with its path before treating it as the cause. Call neither when you can read the path yourself.

A slowdown is measured before it is explained: take a baseline with a timer or a profile, then narrow by measuring.

The cause is the earliest point where the system made a mistake or could not cope with a state it should handle. Keep asking why until you reach a choice the code made. Then judge the state that set it off: a valid state is handled where it breaks; a state that should never occur is traced back to where it came from. A retry, a guard, a clamp, a skipped record or a swallowed error placed near the symptom hides a fault; none of them is a cause.

State the cause only as far as the evidence reaches. Where it was shown, say what shows it (a line, a log, a run, a value) so the reader can open it. Where the evidence leaves it a best-supported guess, call it that, say what would settle it, and make no fix.

Ends when one cause is stated with what shows it, or the report says it stays unsettled.

## 4. Fix it behind a test

Call Skill(lead-with-tests) with the shrunk reproduction as the behavior and the cause as its reason. Name the seam: the place where the test drives the failure down its real path. A test placed too shallow to rebuild the chain that sets the failure off gives false confidence.

If no sound place for a test exists, say so and why, which is itself a finding about the code. Fix without one, and name the nearest check you ran, called a check, not a test.

The fix goes at the cause, not where the symptom appears. Ship only what the evidence supports: a change that "might also help" is a guess, and a change a probe prompted that the evidence then refuted is reverted.

Ends when the regression test, or its stated absence, and the fix are in the files.

## 5. Check the fix and clean up

- Run the original reproduction again, where the failure first showed, and read what it prints. A narrower or different check does not count; say so if that is all there is. A unit test passing proves one path works, not that the failure has gone.
- If you cannot run it, say not run. Do not write that it passes.
- Look for the same fault in other places and report what you found, without widening the fix beyond what the evidence supports.
- Remove every temporary line by its marker, and delete or name any throwaway script.
- Trim any output or log you quote to what bears on the failure, with secrets masked.

Ends when the original reproduction was run again or marked not run, and no temporary code is left.

## The result

Write it in the format in [result.md](result.md) and return it.

- Commit nothing. The changes stay in the files, uncommitted.
- Ask the user nothing and launch no reviewers or other agents. What only a person can say goes in the result as an open question. Typed alone, the result is the reply in the conversation, and the work ends there.
- Called by another skill, hand the result back to it.
