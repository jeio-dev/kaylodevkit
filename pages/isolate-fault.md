# isolate-fault

## Judge it by

1. Before anything was edited, the failure was reproduced and you could see how; if it could not be reproduced, the report says so with what was tried, and nothing was changed.
2. The cause it names is shown by something you can open (a line, a log, a run that narrows it down), and is not worded as a guess.
3. A cause you suggested was checked, not accepted, and no fix was made that only hides the symptom.
4. A regression test fails on the old code and passes on the fix, or the report says no sound place for one exists and why.
5. Typed alone, it reported in the conversation and left its changes uncommitted.
