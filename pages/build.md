# build

## Judge it by

1. Every Check of the Ticket ends with one of four results: worked, failed, nothing to run (with a one-line reason) or could not run. The Build record shows, for each, the action, what was expected and trimmed real output, with the commit it ran at. It never ends on a bare "done", and it calls the change verified only when every Check worked or the whole change has nothing to run.
2. Every finding from the reviews (standards, Spec and, where other code depends on the change, reach) was fixed or rejected with a reason. A fix that changed behavior was run again once. What is left is in the Build record, and a serious one stopped it for you instead of being carried forward.
3. When a Check could not run, it finished the rest and then stopped with the exact steps for you. A Check that failed and then passed with nothing changed was not counted as worked.
4. When the work showed the Spec to be wrong, nothing departed from it quietly: it stopped, showed the evidence, and amended the Spec only on your yes with a dated note. Where other Tickets were affected, it left the amending to `spec` and `tickets`.
5. It ended with a branch of commits and a Build record, opened no pull request, and named `deliver` for you to type. A Ticket that was already claimed, or one that is `hands-on`, was reported to you before anything was touched.
