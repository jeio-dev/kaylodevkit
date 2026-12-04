# check-spec

A check of a change against what was asked: what the diff lacks, what it adds that nobody asked for, and which Checks have no proof that holds, given as a Review of findings, a Verdict of yes or no, or both.

## Before

You have a diff and the Spec, Ticket or goal it was built from, and you want to know whether it does what was asked and whether the record proves it, before you merge. Claude picks this up by itself when you ask for that; you can also ask for it by name.

- Name what to judge against: a Spec, a Ticket (with its Build record) or a goal in your own words. With none to be found, it judges nothing and returns the question of where it is; it never writes requirements of its own.
- Give the diff, or let it take the branch against its merge base. An empty diff ends the work with that as the result.
- Say whether you want a Review (findings to fix) or a Verdict (yes or no on merging). Typed alone with neither named, you get both.
- To judge the diff against written coding standards, or to run the change and see it work, ask for that instead: this one runs nothing.

## During

It reads the Ticket, its Spec and the Build record through track-work, which asks you nothing. A goal is quoted word for word at the top of the result, and has no Checks or record: it says so and invents neither.

It judges from the files, not from memory of building the change. If the session you are in wrote the change or its record, it starts one fresh subagent to do the judging and passes its result back unchanged; if no agent can be started, it says the judgement was made by the author's own session. It never asks you anything: an open question comes back in the result. In a fresh subagent, it launches no reviewers or other agents.

It goes through each Decision, Behavior line and Check and looks for where the diff does it. Then it reads the diff for what nobody asked for. A finding is missing, wrong or extra, quotes the line it rests on, and gives its place in the diff. Work the Spec lists as out of scope counts as extra. A line that is silent is not taken as a reason to call something extra: it comes back as a question.

It takes nothing in the Build record on trust, not even its last line. Each Check gets one result: worked, failed, nothing to run or could not run. An entry holds only if it names the commit, the exact action, what was expected and real output. A Check is named, with its reason and the lines it rests on, when its proof is missing, failed, empty, stale, on the wrong surface, given a doubtful reason for not being rerun, or could not run and was not accepted by you. A reason for not rerunning is checked against the lines the later commit changed, not against its title. A line such as "all verified" is checked against the entries beneath it.

A could-not-run Check that you accepted is listed for the merge question and is not counted as a no. It reruns nothing.

Calls: [track-work](track-work.md)

## After

You get the result in the conversation, and nothing is saved or changed, the Build record included. It gives what it judged against, the answer (a Verdict only), each Check with its result and fault or why it holds, the findings with their quotes and places, the Checks you accepted as unrun, and open questions.

The answer is yes when every Check worked at the current commit, or the whole change has nothing to run, and nothing asked for is missing or wrong. It is no when any Check has a fault or has failed, or when something asked for is missing or wrong. Behavior nobody asked for is named for you to keep or remove, and does not make a no by itself. Judged against a goal, it answers on the behavior in the diff and says nothing was proven.

Called from another skill, the result goes back to it.

## Judge it by

1. Every Check whose proof is missing, failed, empty, stale or on the wrong surface is named with its reason, and the answer is no.
2. When every Check has real proof at the current commit, the answer is yes, and a could-not-run Check you accepted is listed for the merge question, not counted as a no.
3. It found behavior the Ticket or goal asks for that the diff lacks, and behavior the diff adds that nothing asked for, each with its place in the diff.
4. It reran nothing and took no reason in the Build record on trust: a "not rerun" reason was checked against the branch's commits.
5. Judged against a stated goal, it named the goal first; asked for a Review it gave findings, asked for a Verdict it gave yes or no, and typed alone it gave both.
