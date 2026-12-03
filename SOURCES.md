# Sources

What each skill of the Kit took from other people's work, and what it did not.

**Upstream** is the two projects most ideas come from:

- **Pocock**: Matt Pocock's skills, [mattpocock/skills](https://github.com/mattpocock/skills).
- **pstack**: Lauren Tan's plugin, `pstack/` in [cursor/plugins](https://github.com/cursor/plugins).

## Labels

| Label | Means |
|---|---|
| Own | Its job has no counterpart in Upstream |
| Combined | Joins several sources, with a difference of its own |
| Adapted | Has a single counterpart in Upstream, or was kept without a difference of its own on the user's yes |

A label says where the ideas come from. It never means that text was copied.

## Entries

Each skill has one entry, in this form:

```
### skill-name

- **Label**: Own, Combined or Adapted
- **From**: source files and their commit, or the date a page was read; or "none"
- **Took**: the ideas used; one that the source itself took from elsewhere is credited there
- **Differs**: what it does that its sources do not
- **Left out**: what was not used and why, stated neutrally
```

A quote from a source outside Upstream is listed in a further field, **Quotes**. Entries hold no project names and no paths from the private vault.

### challenge-goal

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/triage/SKILL.md` with its `AGENT-BRIEF.md` and `OUT-OF-SCOPE.md`, `docs/engineering/triage.md`, `skills/productivity/grilling/SKILL.md`, `skills/productivity/grill-me/SKILL.md`, `skills/engineering/grill-with-docs/SKILL.md`, `skills/productivity/wait-what/SKILL.md`, `skills/engineering/domain-modeling/SKILL.md`, `docs/productivity/grilling.md` and `docs/productivity/grill-me.md`. pstack at `4d5593e`: `pstack/skills/` `in-your-own-words`, `reframe`, `sharpen`, `principle-attack-the-premise`, `interrogate`, `why`, `how`, `arena`, `figure-it-out`, `correct`, `principle-redesign-from-first-principles`, `principle-foundational-thinking` and `principle-explain-the-number` (each `SKILL.md`), parts of `pstack/skills/poteto-mode/SKILL.md` and its `playbooks/investigation.md`, and parts of `pstack/docs/guide/02-poteto-mode.md`, `08-principles.md` and `10-recipes-and-pitfalls.md`.
- **Took**:
  - Say the goal back before any work, apart from the fix the request names; when a request fits several problems, list them with what tells them apart and pick the likeliest, saying why (pstack).
  - Test a request's central claims against the project before discussing them, with a small set of results, and treat too little detail as an open question rather than a guess (Pocock).
  - Look for whether the thing asked for already exists, searching by meaning, and whether the same idea was turned down before, showing the earlier reason (Pocock).
  - Compare what the request says the system does with what the code does (Pocock).
  - Keep what a source shows apart from inferences, and label inferences; finding nothing wrong is a valid result (pstack).
  - Before trusting a measurement, rule out what else it could reflect (pstack).
  - Look up facts yourself and leave only real choices to the person, written as what is settled plus a specific question (Pocock, pstack).
  - End on exactly one outcome from a short fixed set, with its reason, and name the smallest change that meets the goal (Pocock, pstack).
- **Differs**: it lists each claim the idea depends on as supported, contradicted (quoting the line, with its place) or only asserted, then gives one answer: proceed, change or drop.
- **Left out**: issue-tracker mechanics and the format of the brief written after a decision, since this skill saves nothing and hands its result back. Rounds of questions to the user and their formatting, since this skill asks nothing and questioning belongs to another guide. Glossary and decision-record writing, racing several models against each other, repository hardening, code explanation, work planning, fixed counts for vocabulary, re-explaining the agent's own message and benchmark-specific measurement advice, since they serve other jobs.

### prototype-idea

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/prototype/SKILL.md` with its `LOGIC.md`, `UI.md` and `agents/openai.yaml`, `docs/engineering/prototype.md`, the ticket-kinds section of `skills/engineering/wayfinder/SKILL.md`, the main flow and skill list of `skills/engineering/ask-matt/SKILL.md`, the feedback-loop list and cleanup checklist of `skills/engineering/diagnosing-bugs/SKILL.md`, and the lines on prototypes in `skills/engineering/to-spec/SKILL.md`, `skills/engineering/to-tickets/SKILL.md`, `docs/engineering/wayfinder.md` and `docs/engineering/research.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/prototype.md`, `pstack/skills/sharpen/SKILL.md`, `pstack/skills/principle-exhaust-the-design-space/SKILL.md`, `pstack/skills/principle-experience-first/SKILL.md`, the routing triggers of `pstack/skills/poteto-mode/SKILL.md`, a line of `pstack/skills/poteto-mode/playbooks/multi-phase-plan.md`, a line of `pstack/skills/interrogate/SKILL.md`, and the prototype parts of `pstack/docs/guide/04-design.md` and `10-recipes-and-pitfalls.md`.
- **Took**:
  - Build one only for a specific open question, written where a reader sees it; a question too big for one sitting is split (Pocock, pstack).
  - Split questions into how something behaves and how it looks, since each needs a different artifact; when the kind is unclear, guess from nearby code and write the guess down (Pocock, pstack).
  - Settle by experiment what an experiment can settle, and leave to the user only matters of taste or direction that no run decides (pstack).
  - Not for finding why existing code misbehaves, and not once the design is agreed (Pocock).
  - For a look, build options that differ in structure, not colour or wording, placed in real content and volume; for a behavior, the smallest script that exercises it (Pocock, pstack).
  - Speed over quality, state in memory, writes pointed at stand-ins, and the code kept apart and named so a passer-by sees it is a prototype (Pocock, pstack).
  - Check by watching on the surface the decision lives on, and report the evidence with a plain statement that the code is disposable (pstack).
- **Differs**: it lists what was faked (data, services, timing, errors, scale) and, for each, what stays open because of it; it also treats its own answer as untrusted, so a run it could not watch leaves the answer open.
- **Left out**: the account of Pocock's earlier versions, and its planning-map ticket labels, session-transfer and routing skills, since they belong to that workflow. Framework-specific calls and samples, since the Kit is not tied to a stack. pstack's mode machinery and the rest of its prompt-rewriting skill, since they serve other jobs. Rules for the shape of the logic module, scripted scenario tabs, a switch with a URL parameter and arrow keys, a board of references to choose directions from, screenshots of each alternative, a side branch kept for later reruns, and pasting the prototype's output into a later spec, since this skill returns a result and leaves the code apart and disposable. The debugging skill's harness and cleanup checklist, since they serve finding faults in built code.

### writing-guidance

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/productivity/writing-for-agents/SKILL.md`, its `SKILL-MECHANICS.md`, and `skills/engineering/retro/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/authoring-a-skill.md`, `pstack/skills/poteto-mode/playbooks/eval.md`, and `pstack/skills/create-verification-skill/` with its example reference files.
- **Took**:
  - Start from the moment that went wrong, and ask whether a lint rule, test, hook or existing check would fix it better than prose (Pocock, pstack).
  - Let Claude start a skill only when it or another skill must; what hand-started skills share goes in a linked file (Pocock).
  - Descriptions and agent-doc lines are paid for in every session, so they are cut hardest (Pocock).
  - Steps end on something checkable; say what to do, keeping bans for hard limits; one ordinary word per thing; a reason only where it would puzzle; real names for a reader arriving mid-task (Pocock, pstack).
  - What every run needs stays in the main file, the rest in linked files, each rule written once (Pocock, pstack).
  - Checks written before any run and kept from the session under test; prompts as a user would type them; every reply read as well as graded; what was read taken from the log, not asked; a failure fixed in the text, not the check (pstack).
  - Remove any sentence that changes nothing, and lean towards removing (Pocock, pstack).
  - Ask the user only what the project cannot show (pstack).
- **Differs**: it refuses to clear a text for release without runs both with and without it, and after a second tie it advises cutting the text or merging it into a neighbor instead of more testing, leaving that to the user.
- **Left out**: Cursor's own tools and paths, and racing several models with a judge from another family, since the Kit is for Claude Code and is tested with `claude plugin eval`. Descriptions that list several situations, a fixed layout for skills that drive an app, and opening a pull request as the last step, since a Kit description is one line and a skill is a plain `SKILL.md`.

## Shared file paths

The paths `docs/agents/issue-tracker.md`, `docs/agents/triage-labels.md`, `GLOSSARY.md`, `GLOSSARY-MAP.md` and `.scratch/` are shared with Pocock's skills and kept for compatibility.

## Relatives not used

Two other plugins in cursor/plugins, outside pstack, are close relatives: `orchestrate`'s verifier, and `verify-this` in `cursor-team-kit`. Nothing was taken from either.

## Licence notices

Both Upstream projects are under the MIT License.

### Pocock

```
MIT License

Copyright (c) 2026 Matt Pocock

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

### pstack

```
MIT License

Copyright (c) 2026 Lauren Tan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
