# assemble

## Judge it by

1. Each Ticket was built by a fresh subagent following `build`'s steps, in its own worktree, at most three at a time, and none started before every Ticket it is blocked by had landed on the Spec branch.
2. After each landing it ran the Checks of every Ticket landed so far on the Spec branch, and reported each result; a Check that passed alone but failed together was reported with both results, and that landing was undone.
3. A Ticket that stopped held back exactly the Tickets resting on it, directly or not, each listed with what it rests on; the others went on, and it asked you nothing during the run.
4. A Check that could not run in a worktree was run in the main checkout or counted as could not run, never as passed.
5. It never merged into `main` and never opened a pull request. It ended with a report of each Ticket landed, stopped (with its evidence) or held back, and the Checks it ran again; then it named `/deliver` with the Spec branch, or, with nothing landed, what stopped it.
