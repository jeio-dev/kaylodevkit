# challenge-goal

A plain verdict on whether your request is the right problem: its goal said back to you, each claim it rests on checked against your project, and one answer, proceed, change or drop.

## Before

You have a request that already names its cause and its fix, and you are not sure the fix fits the problem, or you want it tested before anyone details or builds it. Claude picks this up by itself when a request names its own fix or asks whether a plan is right; you can also ask for it by name.

- Type the request as you would hand it over, claims included: what is wrong, why, and what you want done.
- The project should hold whatever would prove or disprove those claims: code, docs, measurements, past decisions.
- To be asked questions until the details are pinned down, ask for that instead: this tests the goal, it does not question you.

## During

It says the goal back without the fix you named, so you can see whether the fix and the goal still match.

It does not take your claims on trust, however likely they sound. It lists every claim the idea depends on, stated or implied, and looks for each in the project. Each comes back supported, with what supports it; contradicted, with the line that contradicts it, quoted, and where it is; or only asserted, with where it looked. Its own reasoning counts as only asserted. It also notes whether what you asked for already exists, or was turned down before.

It asks you nothing. Choices that are yours, such as what the product should do or which trade-off to take, are listed as open decisions.

## After

You have the result in the conversation: the goal, each claim with its mark, the open decisions and one answer. A change says what to do instead; a request that holds up gets proceed, with no objections made up.

Nothing is saved or changed in the project.

## Judge it by

1. Each claim the request rested on was marked supported, contradicted or only asserted, and what supports it was named.
2. Each contradicted claim came with the line that contradicts it, quoted, and where that line is.
3. It ended with one answer: proceed, change (and to what) or drop. When the request held up, the answer was proceed, with no objections made up.
4. It changed nothing and did not question you: decisions still open were listed for you to take up.
