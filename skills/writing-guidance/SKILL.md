---
name: writing-guidance
description: Writes, tests, cuts and clears for release any text Claude follows. Use when a skill, command, AGENTS.md or CLAUDE.md is created, changed, tested or released.
---

# Writing guidance

Guidance is text Claude follows: a **guide** (a skill Claude picks), a **command** (a skill only the user starts) or an **agent doc** (`AGENTS.md`, `CLAUDE.md`). Assume it does not help until a run without it does worse.

Where the project has its own rules for writing guidance (`WRITING.md` at the root, or wherever its agent doc points), read them first. They add to these steps and win where they differ.

Start at the step the request needs. A release request starts at 6.

## 1. Choose the form

Find the moment that went wrong, in the session log, diff or review, and quote it. With no such moment, ask what would go wrong without the text. Look in the project before asking the user anything else.

| What you found | Form |
|---|---|
| A fixed pattern can judge it | A lint rule, test or hook. First look for one that exists but is broken or never run |
| One command or file shows it | Nothing |
| Existing guidance covers it | An edit there |
| Every session in this project needs it | An agent doc line: what it is and where to look |
| Claude, or another skill, must start it | A guide |
| Only the user should start it | A command: `disable-model-invocation: true`. No skill can call it, so what it shares goes in a guide or a linked file |

Ends when the form and its reason are stated. If the form is not prose, say so and stop.

## 2. Say what a pass is

Before any text:

- Write 3 to 5 checks a reader can judge from the result alone. At least one covers where the right result is to stop, refuse or do nothing.
- For a guide, name the neighbors its description could be confused with, and one request that belongs to a neighbor.
- Write each scenario's prompt as the user would type it, with the files it needs. Neither prompt nor file names mention a test or name the skill.
- Keep the checks where the session under test cannot read them.

Ends when someone who has never seen the text could grade it. From here, checks change only if they are wrong, with the reason and the user's yes.

## 3. Write

- **Reader**: a Claude that arrives mid-task knowing nothing of this conversation. Use real commands and names.
- **Description**: one line, third person, what it does and when. Every session pays for it. Put the telling word early.
- **Steps**: each ends on something checkable. Where completeness matters, ask for every item to be accounted for. When a step gets rushed, sharpen its ending before splitting it.
- **Wording**: say what to do. Keep bans for hard limits, with what to do instead beside them. One term per thing, an ordinary one where it exists. Give a reason only where the instruction would puzzle.
- **Freedom**: prose where many ways work; an exact command or script where one does.
- **Place**: what every run needs stays in `SKILL.md`; what some runs need goes in a file linked directly from it. Each rule is written once; link to another skill rather than repeat it.
- **Calls**: a guide calls another only when its own job needs it, with no loops. In a fresh subagent it never asks the user; it returns the open question.

A skill earns its own folder with one job that makes sense typed alone and could be used from two places. Otherwise it is a section or a linked file elsewhere.

## 4. Run it with and without

For guides and commands, three runs per scenario in each arm: same prompt, files, model and effort. Record text version, model and result for every run, failures included.

| Form | Without it |
|---|---|
| Guide | The same scenarios with no skill: `claude plugin eval` on a throwaway plugin folder holding copies, `--no-publish`, `--judge-model` set to the user's model |
| Command | Cannot be compared: the bare session does not know its name. Its scenarios must still pass |
| Agent doc, a fact (path, command) | No comparison: check that the fact is true |
| Agent doc, a line meant to change behavior | One run each way on the moment that went wrong: `claude -p` in two copies of the project, one lacking the line |

Grade by code where possible, otherwise by a fresh Claude that did not write the text. Read every output too; if you and the grader disagree, suspect the check's wording. See which text was read from the session log, not by asking.

What a scenario cannot show waits for real use: list it as unproven.

Ends when both arms have every run, or the missing ones are listed.

## 5. Cut

Take each sentence, old or new: would Claude act differently without it? When you cannot tell, remove it whole rather than polish it. Make all the cuts, then rerun the scenarios once. Restore cuts only if one got worse.

Ends when what was removed is listed, or the reason nothing could go. The results that count are the ones from after the cuts.

## 6. Clear for release

Answer per text, from results you have seen:

| Results | Answer |
|---|---|
| An arm missing, incomplete, older than the text, or run on different prompts, checks or models | **Not ready**: name the missing runs |
| Better with than without, every check accounted for | **Ready** |
| Tied once | **Not ready**: write one harder scenario and run both arms |
| Tied again | **Not ready**: advise cutting it, or merging it into a named neighbor. The user decides |
| Worse with | **Not ready**: advise going back to the previous text |
| An agent doc fact | **Ready** when checked, with "not compared" stated |
| A command | **Ready** when its scenarios pass, a required pause among them, with "not compared" stated |

After a failure, fix the text, not the checks. After three failed attempts, stop and take it to the user.

If the user releases something Not ready, the answer stays and the release notes say "released without comparison", or what else was missing.

Give the answer with its figures (with, without, model, date) and what is unproven. Release nothing and delete nothing yourself.
