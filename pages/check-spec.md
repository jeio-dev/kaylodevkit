# check-spec

## Judge it by

1. Every Check whose proof is missing, failed, empty, stale or on the wrong surface is named with its reason, and the answer is no.
2. When every Check has real proof at the current commit, the answer is yes, and a could-not-run Check you accepted is listed for the merge question, not counted as a no.
3. It found behavior the Ticket or goal asks for that the diff lacks, and behavior the diff adds that nothing asked for, each with its place in the diff.
4. It reran nothing and took no reason in the Build record on trust: a "not rerun" reason was checked against the branch's commits.
5. Judged against a stated goal, it named the goal first; asked for a Review it gave findings, asked for a Verdict it gave yes or no, and typed alone it gave both.
