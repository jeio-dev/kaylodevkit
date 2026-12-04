---
name: check-spec
description: Judges a diff and its proof against its Spec, Ticket or stated goal, finds behavior missing or extra, and names each Check whose proof is missing, failed, empty, stale or on the wrong surface, answering no. Use to review a change or give a merge verdict against what was asked; not for coding standards, and not to run anything.
---

# Check against the Spec

A Build record is the builder's account of the work, and the builder is the one who wants it to be done. So this skill takes nothing in it on trust: every Check is looked up in the diff and in the proof, and a Check without proof that holds is named, with its reason, whatever the last line of the record says.

It judges two things apart. Does the diff do what was asked, no more and no less? And does the record prove it? It reruns nothing: it reads the evidence there is.

## 1. Take in what is being judged

- **The question.** A Review gives findings for the author to fix. A Verdict gives yes or no on merging. Take the one the caller or the user asked for; typed alone with neither named, give both.
- **What it is judged against.** A Spec, a Ticket (read with its Spec and Build record through Skill(track-work), which never asks the user anything), or a goal the user stated. For a Spec, its Definition of done is the list of Checks. A goal is quoted word for word in the result, first. A goal has no Checks and no record: say so, and do not invent either.
- **The diff.** Take the one given. Otherwise the branch against its merge base, committed work only. An empty diff, or a reference that does not resolve, ends the work with that as the result.
- **The record.** The Ticket's Build record, with the branch log if one is given. Without track-work installed, read the file the tracker doc names.

Judge from the files, not from memory of building the change. If this session wrote the change or its record, start one fresh subagent, tell it to follow this skill's steps on the inputs above, and return what it gives back unchanged. Where no agent can be started, say the judgement was made by the author's own session.

If no Spec, Ticket or goal can be found, say that, judge nothing against it, and return the question of where it is. Never write requirements to judge against.

Ends when the question, what it is judged against, the diff and the record are named, or the open question is.

## 2. Compare the diff with what was asked

Go through every Decision, Behavior line and Check (or the goal's parts), and find where the diff does it. Then read the diff for what nobody asked for. Each finding is one of:

- **Missing**: asked for, and the diff lacks it or does part of it.
- **Wrong**: present, but does something other than what was asked.
- **Extra**: the diff does it, and nothing asked for it. Work the Spec lists as out of scope is extra.

A finding quotes the line it relies on from the Spec, Ticket or goal, and gives its place in the diff (path and line, or the place where it should be). A Spec or Ticket line that is silent is not a reason to call something extra: say it is unclear and return the question.

Ends when each asked-for item is marked as found in the diff or as one of the three findings, and every changed file is accounted for.

## 3. Judge the proof of each Check

Skip this step when judging against a goal.

Give each Check one result, and no overall score:

| Result | Meaning |
|---|---|
| Worked | Observed as expected, with proof that holds |
| Failed | Observed otherwise |
| Nothing to run | The change cannot touch what any user or caller sees: docs, comments, formatting, tests alone. Needs a one-line reason |
| Could not run | A login, device or service is missing |

Each entry in the record is a claim. It holds only when it names the commit (or the diff, if uncommitted), the exact action, what was expected and real output, trimmed. Take the output from the entry, not from its wording. Then look for these faults, and name each Check that has one:

- **Missing**: no entry.
- **Failed**: the entry's own output differs from what was expected, and nothing later shows it passing. A Check that failed, then passed with no change in between, has not worked either: it needs the cause, or both runs recorded.
- **Empty**: no real output. A claim of success, a file named but not described, or output of another command.
- **Wrong surface**: the action did not go through the surface the Check names. A test run stands in only for a Check that says only a test can show it.
- **Stale**: the commit is not on the branch, or a later commit could change the result and the Check was not run again. Judge a later commit by the lines it changed, not by its title or the record's description of it. A reason in the record for not rerunning ("refactor", "docs only") is checked against those lines; a reason the lines contradict is not accepted. If main was merged into the branch, each entry must name the commit it ran on.
- **Doubtful reason**: a Nothing to run or a not-rerun reason that the diff does not bear out. Kit skills are not "nothing to run": their Scenarios are their run.
- **Unaccepted**: a Could not run that the user has not accepted in the record.

A Could not run that the record shows the user accepted is listed for the merge question, and is not a fault. Lines such as "all verified" or "ready to merge" are not evidence: check the entries beneath them, and say when they contradict them.

Ends when every Check has a result, and every fault is named with the entry or diff lines it rests on.

## 4. Answer

- **Verdict, yes**: every Check worked at the current commit, or the whole change has nothing to run, and no asked-for behavior is missing or wrong. Accepted Could not run Checks may remain; list them beside the answer.
- **Verdict, no**: any Check with a fault, any Failed Check, or asked-for behavior missing or wrong. Name each Check and its reason. Judged against a goal there is no proof to weigh: answer on the behavior in the diff, and say nothing was proven.
- **Extra behavior** is named in either answer, with its place, for the user to keep or remove; it does not by itself make a no.
- **Review**: the findings and the proof faults, in the order they matter, with no answer.

A Check that holds is listed as holding. Do not fault proof that is sound, and do not make up findings: with none, say so.

Ends when the answer is given, or the Review lists the findings, each with its quote and place.

## The result

Write it in the format in [result.md](result.md) and return it.

- Save nothing and change nothing, including the Build record: the caller adds the Verdict's reasons to it, through Skill(track-work).
- Ask the user nothing. In a fresh subagent, launch no reviewers or other agents; return an open question in the result.
- Typed alone, report in the conversation and stop.
- Called by another skill, hand the result back to it.
