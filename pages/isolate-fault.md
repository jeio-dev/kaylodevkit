# isolate-fault

A failure seen happen, narrowed to a cause that is shown, then fixed behind a regression test, with a report of how each part was established.

## Before

Something fails and you do not know why, and a fix made on a guess would hide the symptom and leave the fault. Claude picks this up by itself when something fails for unclear reasons; you can also ask for it by name.

- Give it the failure: the message or wrong result, where you saw it, and any run, log or output you have. If you already suspect a cause, say so: it is checked like any other candidate and not followed on trust.
- If it cannot run code here, a run you supply, together with following the failing input through the code and data by hand, is what it reproduces from, and it says plainly that it ran nothing itself.
- To learn how code runs when nothing is failing, ask for that instead; to find out why code is the way it is, ask for that.

## During

Before anything is changed, it writes down the symptom exactly as seen and keeps any cause you suggested apart as a candidate. It then makes the failure happen and watches it, or uses a run that is on record: yours, a log or a failing test, checked to be of this case and to show this symptom. A run it only expects to fail does not count. If it cannot reproduce the failure, it stops, says what it tried and what is missing, and changes no file.

It shrinks the reproduction one element at a time until every piece left matters, lists three to five candidate causes in order, each with something checkable it predicts, and tests them with evidence from the running system or the data, changing one thing at a time. Temporary lines it adds carry a marker so they can all be removed. A retry, a guard, a skipped record or a swallowed error near the symptom is not accepted as a cause: it looks for the earliest point where the code went wrong. A cause it can show, it states with what to open; one it cannot show it calls the best-supported guess, says what would settle it, and makes no fix.

It then has the regression test written before the fix, at a place where the test drives the failure down its real path, and puts the fix at the cause. If no sound place for a test exists, it says so and why, and names the check it ran instead. Last, it runs the original reproduction again where the failure first showed, looks for the same fault elsewhere, and removes its temporary lines. A run it could not make is reported as not run.

Calls: [follow-code](follow-code.md), [search-history](search-history.md), [lead-with-tests](lead-with-tests.md)

It asks you nothing and starts no reviewers or other agents. A question only a person can answer comes back in its report.

## After

The regression test and the fix are in your files, uncommitted. You get a report with the failure, how it was reproduced and by whom, your suggested cause confirmed or refuted, the cause and what shows it, what was ruled out, the fix, the regression test with its run or why none, the original reproduction run again, and any same fault found elsewhere. Typed alone, it reports in the conversation and stops; when Claude called it, the report goes back to the work that asked.

## Judge it by

1. Before anything was edited, the failure was reproduced and you could see how; if it could not be reproduced, the report says so with what was tried, and nothing was changed.
2. The cause it names is shown by something you can open (a line, a log, a run that narrows it down), and is not worded as a guess.
3. A cause you suggested was checked, not accepted, and no fix was made that only hides the symptom.
4. A regression test fails on the old code and passes on the fix, or the report says no sound place for one exists and why.
5. Typed alone, it reported in the conversation and left its changes uncommitted.
