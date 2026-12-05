# Writing a Kit skill

The complete rules, for the Claude session that writes the skill and for its reviewers. Skill names below include planned ones: a skill exists once `skills/` holds it.

## Before a stage

Criteria and idea lists are made per stage, before any skill of that stage, each by a session that will write none of its skills.

- **Criteria** are kept in the private vault until the skill's branch commits them, unchanged, as its first commit: the Scenario cases, and the Page with only **Judge it by**. On their own they would fail `scripts/check`, so they are never merged alone.
- **Idea lists** stay in the vault. Their header names the files and commits read.

## The session

- Each skill is written in a fresh session, started from a plain prompt that names its Ticket and `WRITING.md`.
- Pocock's 27 skills are off in this repo while writing. Before drafting, the session confirms that in its own worktree, and stops if any is on or it cannot tell.
- A writer opens none of these: Upstream's skills and pages, the mirror, the Spec of this work, and the planning files that quote Upstream. Nor does it run `scripts/overlap`, which prints Upstream's words.
- Skills that do not call each other may be written at the same time, at most three, each in its own session and worktree.

## Order

1. **Criteria and difference**: Scenario cases in `scenarios/<skill>/<case>/`, and `pages/<skill>.md` with only **Judge it by**: 3 to 5 checks visible in a Trial. State one behavior the Upstream counterparts lack, and the Scenario or Trial that shows it. With none: merge it into another skill, keep it as Adapted on the user's yes, or cut it.
2. **Idea list**: a fresh subagent reads the Upstream sources and writes their ideas in plain words, with none of their phrasing, coined terms or order. One part, "not useful", says what to leave and why.
3. **Text**: written by a session that has not opened the Upstream skill or its page. Inputs are the idea list, the agreed job and the criteria.
4. **Independence review**: a fresh subagent compares the text with Upstream. It fails on a shared run of eight or more words (ordinary terms and commands aside), the same order of sections or steps unless the job forces it, or the stated difference missing from the text. The reviewer runs `scripts/overlap <mirror folder> <skill folder>`, once per Upstream project. A fresh session that has not seen Upstream rewrites a failed text; three failures go to the user.
5. **Scenarios**: `scripts/scenarios <skill>`.
6. **Page**: Before, During, After. Compared with Upstream's page the same way.
7. **`SOURCES.md` entry**, in [the format given there](SOURCES.md#entries), and the **README line** under the skill's heading, both in the skill's own pull request. The idea list's header gives From, and its "not useful" part Left out; the rest of it gives Took.
8. `scripts/check`, then the pull request, with one line of results and no project names. It is merged on the user's yes.

Steps 2 to 4 repeat for a new job or an edit that borrows something new. Scenarios, Pages and reference files are covered too.

No text is copied from Upstream, quotes included. File names of sources may appear in From; Upstream's coinages appear nowhere else in tracked text. From other sources, short attributed quotes are allowed when their entry lists them; anything more needs the user's yes, after a licence check.

## `SKILL.md`

A call to another skill is written `Skill(name)`, outside code blocks, with only the name inside:

```
Before changing unfamiliar code, call Skill(follow-code).
```

Only guides are called. What the user types next is written `/name`, which is not a call; only a command may name a command that is not built yet. An example of either form goes in a code block. `SKILL.md` never links to its Page.

The thirteen commands (`scope`, `spec`, `survey`, `tickets`, `build`, `deliver`, `sort`, `debrief`, `relay`, `upkeep`, `ask`, `assemble`, `setup`), and only they, set `disable-model-invocation: true`. Every other skill is a guide:

- A guide returns its results. Only `define-terms`, `record-choice`, `prototype-idea`, `lead-with-tests`, `isolate-fault`, `track-work`, `manual-steps` and `writing-guidance` write as their job.
- A guide in a fresh subagent asks the user nothing and launches no reviewers.
- Called guides own no planned pauses, except `interview`'s.

## Page

`# <skill>`, then these headings, in this order:

| Heading | Holds |
|---|---|
| *(opening line)* | What the user gets |
| Before | When to type it, what to type instead, what must exist |
| During | What it asks, what it checks instead of trusting, which skills it calls |
| After | What is saved or changed, what to type next |
| Judge it by | Trial checks, unchanged since step 1 |
| Seen in use | Real confusions only; absent until the first |

A guide may leave out During when it calls nothing, and After.

Three places are fixed:

- **Before** opens with the situation, as a paragraph.
- **During** has a `Calls:` line when the skill calls any, naming exactly those, as links: `Calls: [a](a.md), [b](b.md)`.
- **After** has a `Next:` line when it names a command to type next.

Off the Page: origins, Upstream comparison, install steps, the procedure, and which skills call this one.

## Scenarios

| Skill | Count | Passes |
|---|---|---|
| Ordinary guide | One hit, one near miss | Two of three runs |
| `writing-guidance` | Two hits (missing runs, second tie), one near miss | Two of three |
| `verify-change` | Two hits (nothing to run, could not run), one near miss | Three of three |
| `check-spec`, `check-reach` | Three hits, one a "no"; one near miss | Three of three |
| `scope`, `spec`, `tickets` | Three, one a required pause | Three of three |
| `survey` | Two, one a required stop | Three of three |
| `build`, `deliver` | Two, one a required stop | Three of three |
| `assemble` | Two, one a required stop | Three of three |
| `setup` | Two, one a required pause | Three of three |
| `sort`, `debrief`, `relay`, `upkeep`, `ask` | Two, one a required stop | Three of three |

- A guide's hits run with and without the Kit, and must score higher with it. Picking and step-following use one arm.
- A skill that asks: the Scenario ends at its first question, the right one, with nothing decided for the user.
- No Scenario is granted `Bash`. Supply a diff, test output or history as files, put in the working folder by a `scaffold_script` (`--scaffold`, which `scripts/scenarios` passes); what that cannot show becomes a Judge it by check.

A case is one folder:

```
scenarios/<skill>/<case>/
  prompt.md      frontmatter (max_turns, allowed_tools as a plain list), then what the user says
  graders/*.md   one check each, its kind in frontmatter (type: tool_used or llm)
  case.yaml      only where files are needed: context.scaffold_script names the script
  seed.sh        that script
```

- `<case>` is lowercase letters, digits and hyphens. A `name` inside must equal it.
- `allowed_tools` may add `Write` and `Edit` to the tools that only read. Anything else is refused.
- `case.yaml` holds no tools, graders or plugins.
- A hit has a grader that the skill was picked, and a near miss the same one with a maximum of none:

```
---
type: tool_used
tool: Skill
input_match: '<skill>'
min: 0
max: 0
---
```

Options, exit statuses and known limits are in `scripts/scenarios --help`.

## Trials

One per skill; two for `scope`, `spec`, `tickets`, `assemble`, `interview` and `track-work`; three for `build`, `deliver` and `verify-change`. Real work, in another project. The user judges.

- **Before v1.0.0**, Scenarios pass before merge and Trials run from `main`.
- **After**, both come before merge, the Trials from the branch's checkout. `main` is always releasable from v1.0.0.
- **From a checkout**: `npx skills add <checkout path> -g -a claude-code -s <skill> -y`. It is a copy, and every session gets it: rerun it after each edit, and end the Trial by [reinstalling the Kit](README.md#install).

## Edits

The author proposes the row; the change's reviewer confirms it. In doubt, the stricter.

| Edit | Must pass |
|---|---|
| Typo, formatting, link, Page (not Judge it by) | `scripts/check` |
| Instructions, same job | Its Scenarios, plus one for the fault, or a new Trial if that cannot be scripted |
| Description | Every firing Scenario of it and its neighbors |
| New skill, rename, new job | Everything |

A new guide counts as a description change for the guides next to it: their firing Scenarios run again, with `--also <skill>/<case>`.

A failed Trial is fixed by the table, then tried again. A fault after release is a patch; roll back first if it could lose work or merge something wrong.
