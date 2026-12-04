# check-reach

## Judge it by

1. It looked outside the diff: it names who depends on what changed, and the file and line of each dependent it relied on.
2. It names one main risk and shows proof that it does not happen, a line or a run that touches that risk, or says the proof is missing.
3. It always ends in yes or no, and an unproven main risk is a no: "probably", "should be safe" and passing tests that do not touch the risk were not accepted as proof.
4. Where it said yes, the proof it cites is one you can open: the line that handles it, or a run you can find that covers that very case.
5. It ran in a fresh subagent, asked you nothing and saved nothing.
