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

### follow-code

- **Label**: Combined
- **From**: pstack at `4d5593e`: `pstack/skills/how/SKILL.md`, `pstack/skills/blast-radius/SKILL.md`, `pstack/skills/why/SKILL.md`, `pstack/skills/figure-it-out/SKILL.md`, `pstack/skills/in-your-own-words/SKILL.md`, `pstack/skills/poteto-mode/playbooks/investigation.md`, and `pstack/docs/guide/03-understand.md`. Pocock at `fe3b143`: `skills/engineering/research/SKILL.md` with `docs/engineering/research.md`, and `skills/productivity/wait-what/SKILL.md`.
- **Took**:
  - Tracing is read-only: it explains how the code works and stops, and a needed change is a separate task (pstack).
  - Every claim cites a real file and line; never invent a caller or an API (pstack).
  - Follow more than calls by name: data handed through responses, columns, files and flags, and when each step runs (pstack).
  - A search that finds nothing is still a result, and is reported (pstack).
  - An explanation that reads well can still be wrong, so recheck the one or two facts the answer rests on (pstack).
  - Say how a vague question was read and carry on instead of stopping to ask (pstack).
  - Read the project's glossary first, so the project's own names are used (Pocock).
  - Keep the question narrow and answer that question; prefer the code or source that owns a claim over write-ups about it (Pocock).
- **Differs**: it marks every step of the trace as read, with file and line, or inferred, with what it rests on, and lists where the path could not be followed, even when there are none.
- **Left out**: Explanations for a newcomer, diagrams, history of why the code was built so, impact of a change and recommendations between options, since this skill returns how the code runs now and judges nothing. Running code, profilers and trace analysis, since this skill reads only. Reducing large data through a helper agent, and the confidence ladder from asserted to seen running, since the read or inferred mark replaces it. Teaching mechanics, bug diagnosis, architecture review, pull request writing, research note storage and running several models on one question, since they serve other jobs.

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

### record-choice

- **Label**: Adapted
- **From**: Pocock at `fe3b143`: `skills/engineering/domain-modeling/SKILL.md` with its `ADR-FORMAT.md`, `docs/engineering/domain-modeling.md`, `skills/engineering/triage/OUT-OF-SCOPE.md`, `skills/engineering/grill-with-docs/SKILL.md` and `skills/productivity/grilling/SKILL.md`. pstack at `4d5593e`: `pstack/skills/show-me-your-work/SKILL.md` with its `references/decision-log-template.tsv`, and `pstack/skills/why/SKILL.md`.
- **Took**:
  - A choice earns a record only when undoing it would cost real effort, a later reader would be puzzled without the backstory, and there were real options; if any test fails, write nothing. "Not now" is a postponement, not a decision (Pocock).
  - Keep a record short: the situation, the choice and the reasons, with further parts only where they earn their place (Pocock).
  - One numbered file per decision, numbered one above the highest existing, in a folder created at the first record (Pocock).
  - Read the existing records by meaning before writing, and say openly when the choice goes against one (Pocock).
  - Facts are looked up; choices that are the user's are asked, and waited for (Pocock).
  - Every claim carries a pointer to what shows it, and an earlier entry that is replaced is marked, not erased (pstack).
  - Write each entry as you would tell a colleague: concrete words, no labels for principles (pstack).
  - A record may name the condition under which to look at the choice again (Pocock, from a project's own shipping record).
- **Differs**: each reason traces to the user's words or a file, and a missing one is asked for, never composed; every record says what would reopen the choice.
- **Left out**: the glossary half of Pocock's counterpart, the architecture-review report, a status field, deleting superseded records, records of turned-down feature requests and learning records, since they serve other jobs or go stale. pstack's tab-separated session log, its helper script, its cross-vendor review of the log and its append-only audit, since they serve long unattended runs and not a record kept in the project.

### research-sources

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/research/SKILL.md` with its `agents/openai.yaml`, `docs/engineering/research.md` and `skills/productivity/teach/RESOURCES-FORMAT.md`, and parts of `skills/productivity/teach/SKILL.md` and `skills/engineering/wayfinder/SKILL.md`. pstack at `4d5593e`: `pstack/skills/` `reframe`, `blast-radius`, `why`, `how`, `teach`, `sharpen` and `figure-it-out` (each `SKILL.md`), `pstack/skills/poteto-mode/playbooks/investigation.md` and `pstack/docs/guide/03-understand.md`, and parts of `pstack/README.md`, `pstack/skills/poteto-help/SKILL.md`, `advisor/skills/advisor/SKILL.md` and `pstack/skills/maintain-verification-skill/SKILL.md`.
- **Took**:
  - Go to whoever owns the fact (the vendor's reference, the library's code, the standard) and follow a retelling back to it; ground the answer in what was read, not in the model's memory (Pocock).
  - Open every source you cite and find the passage yourself; drop what cannot be confirmed; never invent a reference; a search that finds nothing is a result (pstack).
  - Label guesses as guesses, and say plainly what the sources leave unanswered (pstack).
  - Read a library as the project has it: the version it pins and any local patch (pstack).
  - Outside facts hold on the day they were read, so a source's date matters (Pocock).
  - Keep the question narrow, to one behavior or one version (Pocock); when it can be read several ways, list the readings with what tells them apart and take the likeliest (pstack).
  - Spend the effort on the fact the decision turns on, and mention what the asker will need but did not ask (pstack).
  - Gather facts and leave the decision to the asker; when the answer must last, write one file where the project keeps such notes (Pocock).
  - Read in a fresh context, and a helper started by another agent does its own searching rather than handing the job on (Pocock); change nothing (pstack).
- **Differs**: it quotes the passage behind each claim with its source, or marks the claim unsupported; it compares the version each passage describes with the one the project pins; and it shows sources that disagree side by side instead of picking one.
- **Left out**: a kept list of trusted sources per topic, grading each fact by how far it was checked, settling facts by running code, asking several models, one agent per question, and ending on a recommendation with a trade-off table, since this skill answers one question from what can be quoted and leaves the choice to the asker. Planning-tool mechanics, storage policy for notes, course design, naming a problem, change impact analysis, reading the project's own code and history, explanation and style craft, and general workflows for large changes, since they serve other jobs.

### search-history

- **Label**: Adapted
- **From**: pstack at `4d5593e`: `pstack/skills/why/SKILL.md` (the counterpart), `pstack/docs/guide/03-understand.md`, `pstack/skills/poteto-mode/playbooks/investigation.md`, `pstack/skills/` `teach`, `how`, `recall`, `principle-explain-the-number` and `no-comments` (each `SKILL.md`), `pstack/agents/comment-sicko.md`, and parts of `pstack/docs/guide/10-recipes-and-pitfalls.md`, `pstack/README.md`, `pstack/docs/guide/README.md` and `pstack/skills/poteto-help/`. Pocock at `fe3b143`: `docs/engineering/resolving-merge-conflicts.md`, `skills/engineering/research/SKILL.md`, and parts of `skills/engineering/diagnosing-bugs/SKILL.md`, `docs/engineering/diagnosing-bugs.md`, `docs/engineering/research.md` and `skills/engineering/improve-codebase-architecture/SKILL.md`.
- **Took**:
  - Find out why something exists before taking it out; questions of motive are kept apart from how the code behaves now (pstack).
  - Only read, and end on an explanation: any fix is separate work (pstack).
  - Answer from what was written when the change was made, not from motives read into today's code (pstack).
  - Start at the change that brought the code in, then every later change that touched it, with the pull request's discussion (pstack).
  - Look past commits to issues, tickets, design docs and the other places a reason may be written, and take each claim from the place that owns it (pstack, Pocock).
  - Quote the authors' words with where they are, label inferences, list where you looked, and count "no reason was written" as a result (pstack).
  - A comment that warns against removal is a lead to follow, not proof (pstack).
  - Whoever reuses the result keeps its marks as written (pstack).
- **Differs**: it compares each stated reason with that commit's diff, calls out a message the diff does not bear out, and says whether each reason still holds in today's code.
- **Left out**: starting only when the user types it, since here it is a guide that Claude and other skills can start. Bisecting for when something broke, and the order of runtime and history questions, since finding faults belongs to another guide. Reading two sides of a merge conflict and the steps of a merge, since they apply only during a merge. Explaining for a learner, rebuilding context from past sessions, choosing files by how often they change, measurement practice and comment policy, since they serve other jobs.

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

### define-terms

- **Label**: Adapted
- **From**: Pocock at `fe3b143`: `skills/engineering/domain-modeling/SKILL.md` with its `GLOSSARY-FORMAT.md`, `docs/engineering/domain-modeling.md`, `skills/engineering/grill-with-docs/SKILL.md`, `skills/productivity/teach/GLOSSARY-FORMAT.md` and `skills/in-progress/perfect-docs/SKILL.md`. pstack at `4d5593e`: `pstack/skills/technical-writing/SKILL.md` and `pstack/skills/blast-radius/SKILL.md`.
- **Took**:
  - When a word is used differently from its recorded entry, or is vague or stands for several things, stop and ask which meaning is meant, offering precise replacements (Pocock).
  - Where the code can answer, read it instead of asking (Pocock).
  - Do not invent vocabulary for the user: the meaning is theirs to choose (Pocock).
  - One or two sentences per entry, saying what the thing is and not what it does; take a side and record the other words as words to avoid; mark another defined term inside a definition; only words with a meaning of this project's own (Pocock).
  - Fix an entry in place when understanding improves, so no outdated entry stays (Pocock).
  - The glossary holds terms and nothing else, and is created only when the first term is ready (Pocock).
  - A repository with several areas keeps one glossary per area, with an index saying where each lives (Pocock).
  - One name per thing, one meaning per name, and the real symbol or file name rather than a paraphrase (pstack).
  - A plain text search finds only the obvious uses; look in names inside code, comments, docs, schemas and config, count an empty search as a result, and cite only real files and lines (pstack).
- **Differs**: before recording, it lists where the project uses the word or a rejected synonym, flags the uses that break the definition, leaves them as they are, and always stops to ask before writing, even when the request gave the meaning.
- **Left out**: the decision-record half of its main source and its numbering and templates, since that is a separate job. Install wiring, folder layouts and migration from an older glossary file name, since they belong to one collection. Checks of changed documentation pages, rephrasing replies in a glossary's words, lists of words to cut from prose, and modelling domain rules in types, since they serve other jobs.

### stress-rules

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/domain-modeling/SKILL.md` with its `GLOSSARY-FORMAT.md` and `ADR-FORMAT.md`, `docs/engineering/domain-modeling.md`, `skills/engineering/prototype/SKILL.md` with its `LOGIC.md`, `docs/engineering/prototype.md`, `skills/productivity/grilling/SKILL.md`, `skills/engineering/grill-with-docs/SKILL.md` and `skills/productivity/to-questionnaire/SKILL.md`. pstack at `4d5593e`: `pstack/skills/statechart/SKILL.md` with the first part of its `references/render.md` and a sample report from its test corpus, `pstack/skills/principle-model-the-domain/SKILL.md`, `pstack/skills/create-formal-verification-skill/SKILL.md`, and the verification and statechart sections of `pstack/docs/guide/06-verify-and-ship.md`.
- **Took**:
  - The people who own the behavior state the rules in their own words, and each rule is kept as one plain sentence (pstack).
  - A rule the design breaks stays reported as broken; it is never softened or dropped so that the check passes (pstack).
  - Make up concrete cases that force the owner to say where one idea ends and the next begins, including an awkward one and an attempt at something that ought to be refused (Pocock).
  - Name states by what the owner sees or cares about, and events by what happens to them, not by code identifiers (pstack).
  - A state with no way out looks like a hang, so a true dead end has to show up and an intended one be marked as intended (pstack).
  - When the owner says how something works, read the code; if the two disagree, ask which one is right before changing either (Pocock).
  - Every part of the model traces to code a reviewer can open (pstack).
  - Facts the agent can look up are its own job; choices go to the person. Questions carry one idea each (Pocock).
- **Differs**: it sets every state against every event in a table with no empty cell, each cell citing the rule and where it was agreed, the line of code that decides it, or "nobody decided"; where a rule and the code disagree both are cited, and each undecided cell becomes a question that it does not answer itself.
- **Left out**: proof charts, diagram rendering and styling, and the setup, options and run details of a particular checker, since they serve one tool. Searching every ordering of steps within a bound, shortest paths to a broken rule and checking that a check can fail, since the table is made by reading and not by running a model. Choosing between a state machine and plain functions, merging states to keep a picture small, and the screen part of the prototype skill, since they are about design and not about rules. Throwaway-branch workflow, glossary and decision-record layout and numbering, and questionnaire header fields, since they belong to other jobs. Suggested answers beside each question, since this skill answers none of them. Generating project-local verification skills, since that is a separate job.

### interview

- **Label**: Adapted
- **From**: Pocock at `fe3b143`: `skills/productivity/grilling/SKILL.md`, `skills/productivity/to-questionnaire/SKILL.md`, `skills/productivity/grill-me/SKILL.md` and `skills/engineering/grill-with-docs/SKILL.md`, each with its `agents/openai.yaml`, `skills/engineering/wayfinder/SKILL.md`, `skills/in-progress/loop-me/SKILL.md`, `skills/productivity/wait-what/SKILL.md`, the docs pages `docs/productivity/grilling.md`, `docs/productivity/to-questionnaire.md`, `docs/productivity/grill-me.md` and `docs/engineering/grill-with-docs.md`, and `.out-of-scope/question-limits.md` and `.out-of-scope/native-question-tool.md`. pstack at `4d5593e`: `pstack/skills/` `interrogate` (compared with the copy in `harness/pstack/claude-code/skills/interrogate/SKILL.md`), `sharpen`, `poteto-mode` (with its `playbooks/multi-phase-plan.md`), `automate-me`, `principle-never-block-on-the-human`, `principle-attack-the-premise`, `in-your-own-words`, `reframe`, `figure-it-out` and `architect` (each `SKILL.md`), `pstack/docs/guide/03-understand.md`, `advisor/agents/advisor-subagent.md` and `cursor-team-kit/skills/workflow-from-chats/SKILL.md`.
- **Took**:
  - The agent finds facts and the user makes every decision: whatever the files, tools or web can answer is looked up, never asked (Pocock).
  - The agent never answers its own question for the user; a session nobody answered holds only the agent's opinion, which is easiest to lose when another skill runs the questioning as one step (Pocock).
  - Treat the subject as decisions that hang on earlier ones, and ask only what can be asked now without guessing an answer not yet given; send those together, numbered so the reply can be by number, and work out again what can be asked after each answer (Pocock).
  - When answers turn out to interact, that part is reopened (Pocock).
  - Put the most important question first (Pocock).
  - Every question carries the agent's recommended answer, worded so that agreeing takes it even when the recommendation is a "no", and each question holds one idea (Pocock).
  - Give one recommendation rather than a menu, and where two are close say so and name what tips it (pstack).
  - Say what each claim rests on, keeping what was checked apart from what was assumed (pstack).
  - A user who agrees with everything is the main risk, and "I don't know" is a valid answer, often a sign that a trial or someone else could settle it (Pocock).
  - Some choices, such as how something should feel, are settled by trying a throwaway rather than by talk (pstack and Pocock).
  - When what the user said conflicts with other evidence, ask before writing anything down (pstack).
  - A word the user uses may clash with how the project already uses it; challenge it (Pocock).
  - The session ends when every dependent decision is reached and nothing is left assumed without being said (Pocock).
  - A plan too large for one session should be split (Pocock).
  - Later write-ups soften precise answers such as orderings, negatives and numbers, so check any write-up against the answers actually given (Pocock).
  - Before acting, say back in your own words what the user wants (pstack).
  - Do not act on the result until the user confirms that you both understand it the same way (Pocock).
- **Differs**: each recommendation gives its ground or says it is preference; two answers that clash are quoted back, both, for the user to settle; and "I don't know" stays open and is listed as open at the end, never turned into a decision.
- **Left out**: issue-tracker mechanics for planning across sessions (labels, claiming items, blocking links, parallel sessions), since they are tracker plumbing and not the act of questioning. Adversarial code review, prompt rewriting, playbook design and type sketching, since they are other jobs; only the split between what a test can settle and what is taste was kept. Per-role model selection and setup files, since they are configuration. The questionnaire's exact template, headings and file name, since they are format detail for a separate hand-off document. Wrapper skills that only load another skill, invocation flags and agent metadata files, since they are packaging. Glossary file layout for several contexts and the workflow vocabulary of one other skill, since they belong to those skills. Advice to turn off a harness's plan mode, since it is tied to one harness. Other ways of running the questioning that the skill does not take: acting on reversible work instead of asking, pickers and parked notes for gathering answers, advice on reading and restating the user's replies, and warnings about long sessions.

### compare-designs

- **Label**: Combined
- **From**: Pocock at `fe3b143`: the second-design file in `skills/engineering/codebase-design/` with the pointer lines to it in that skill's `SKILL.md` and in `skills/engineering/improve-codebase-architecture/SKILL.md`, `skills/engineering/prototype/SKILL.md`, `docs/engineering/codebase-design.md` and the lines on this file in `CHANGELOG.md`. pstack at `4d5593e`: `pstack/skills/arena/SKILL.md` (compared with the copy under `harness/pstack/claude-code/`), `pstack/skills/architect/SKILL.md`, `pstack/skills/interrogate/SKILL.md`, `pstack/skills/principle-exhaust-the-design-space/SKILL.md`, `pstack/skills/principle-prove-it-works/SKILL.md`, `pstack/skills/principle-redesign-from-first-principles/SKILL.md`, `pstack/skills/principle-attack-the-premise/SKILL.md`, the lines on it in `pstack/skills/poteto-mode/playbooks/eval.md` and `feature.md`, `pstack/skills/figure-it-out/SKILL.md` and `pstack/skills/blast-radius/SKILL.md`, and `pstack/docs/guide/04-design.md`.
- **Took**:
  - The idea that comes first is seldom the strongest, so make several options, each in its own fresh context so none sees another (Pocock, pstack).
  - Build the difference into the briefs: each maker gets the same task and a different stated lead or constraint, rather than hoping the options will differ (Pocock).
  - More options when the choice is costly to undo, fewer when it is cheap, and none for a choice already settled (pstack).
  - Write a short set of concrete criteria before launching, and score each option against each criterion one at a time, not by overall feel (pstack).
  - Ask each maker for its option in a fixed shape, with the alternatives it weighed and rejected; if one returns nothing, go on with the rest and say so (Pocock, pstack).
  - Give a firm pick rather than a menu, say what it gives up, and leave merging parts of options to the caller (Pocock).
  - Settle by running what a run can settle, and send no reviewers at a plan with nothing behind it (pstack, Pocock).
  - A guide written as reference can be mistaken for a procedure, so it needs its own stopping points (Pocock).
  - Verify against the real thing, not a proxy such as an option's own account of itself (pstack).
- **Differs**: it says what separates each pair of options and replaces one of two lookalikes openly, telling the reader which and why; and it checks each claim an option makes about the project or the outside world, showing a false one with the line that contradicts it, before any scoring.
- **Left out**: model lists, judge pools, effort levels, setup files and name maps, since they are tied to one tool's configuration and vendors. A second judge from another vendor and anonymised labels for judges, since the skill picks alone and returns its reasons. Folding the best parts of losing options into the winner and a full synthesis note, since merging is the caller's design work. Per-phase to-do lists and background-run and message-batching mechanics, since they are harness details. Pocock's vocabulary for modules, seams, depth and dependency kinds, and the rest of that guide on swarms, README-first writing, planning and migration prompts, since they belong to other jobs. Keeping the prototype as a record on a side branch, since this skill saves nothing. The rule that code writing is always delegated, since it concerns another job. Naming one harness's tool for launching in parallel, since the skill is not tied to one.

### architecture

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/improve-codebase-architecture/SKILL.md` with its `HTML-REPORT.md`, `docs/engineering/improve-codebase-architecture.md`, `skills/engineering/codebase-design/SKILL.md` with its `DEEPENING.md` and `DESIGN-IT-TWICE.md`, the part of `skills/engineering/domain-modeling/SKILL.md` on glossary and decision-record habits, and the first part of `skills/in-progress/setup-ts-deep-modules/SKILL.md`. pstack at `4d5593e`: `pstack/skills/architect/SKILL.md`, `pstack/skills/how/SKILL.md`, `pstack/skills/blast-radius/SKILL.md`, the first part of `pstack/skills/arena/SKILL.md`, `pstack/skills/correct/SKILL.md`, `pstack/skills/statechart/SKILL.md`, `pstack/docs/guide/04-design.md`, and eleven principle skills, each its `SKILL.md` under `pstack/skills/`: `principle-boundary-discipline`, `principle-migrate-callers-then-delete-legacy-apis`, `principle-separate-before-serializing-shared-state`, `principle-model-the-domain`, `principle-subtract-before-you-add`, `principle-redesign-from-first-principles`, `principle-foundational-thinking`, `principle-exhaust-the-design-space`, `principle-attack-the-premise`, `principle-fix-root-causes` and `principle-prove-it-works`.
- **Took**:
  - Read the project's glossary and decision records for the area first, and name parts with the project's own nouns (Pocock).
  - Trace every system a change touches before proposing a shape, not only the one the user pointed at (pstack).
  - Aim for one owner per piece of state, and split state per actor when several would otherwise touch one shared object (pstack).
  - Hidden users are the real worry: look for readers in another language, switches controlled elsewhere and behavior that depends on when code runs, and cite a real file and line for each, never an invented one; a search that finds nothing is still an answer (pstack).
  - When a claim about the code comes from the user, check that the code agrees and say so at once if it does not (Pocock).
  - Move every user of an old contract and remove it in the same change, unless an outside user still depends on it (pstack).
  - Add a cut with a contract only where something varies across it; one implementation behind a contract is only indirection (Pocock).
  - Name the benefit of a shape as a concrete gain, and when nothing is wrong, say so (Pocock).
  - Offer a decision record only for a choice that is costly to undo, puzzling without its context and weighed against real alternatives (Pocock).
- **Differs**: for each piece of data it gives an owner, it cites every current reader and writer with its file and line and says what becomes of each; a place whose future it cannot settle is an open question, not left out.
- **Left out**: the page of visual report output, recommendation badges and the survey of many candidates across a codebase, since this skill shapes one given change and saves nothing. Scanning the history for places that keep changing and running the survey as maintenance, since the skill starts from a change. The mandatory stop to ask which candidate to pursue and the long questioning loop, since a guide in a fresh subagent asks nothing. Setup of a package tool and its dependency-checking rules, a tooling job. The model panels, judges and worktree handling of the comparison tool, and the rules for concurrent pull-request owners and review swarms, since they belong to comparing designs and to one tool's setup. State-machine and proof-checking tooling, test-writing style and deleting tests of merged parts, since they serve an execution of the change, not the naming of parts and ownership. Glossary editing and the decision-record format, which belong to other skills. User reports about the products themselves, since they are not method.

### module-design

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/codebase-design/SKILL.md` with its deepening and second-design files and `agents/openai.yaml`, `docs/engineering/codebase-design.md`, `skills/engineering/tdd/SKILL.md` with its mocking and tests files, the opening of `skills/engineering/improve-codebase-architecture/SKILL.md`, and the passage on choosing a test seam in `skills/engineering/diagnosing-bugs/SKILL.md`. pstack at `4d5593e`: `pstack/skills/architect/SKILL.md`, and the `SKILL.md` of `principle-boundary-discipline`, `principle-migrate-callers-then-delete-legacy-apis`, `principle-test-behavior-not-implementation`, `principle-minimize-reader-load`, `principle-exhaust-the-design-space`, `principle-type-system-discipline`, `principle-model-the-domain`, `principle-subtract-before-you-add`, `principle-redesign-from-first-principles`, `blast-radius` and `tdd`; `pstack/skills/arena/SKILL.md` and `pstack/skills/how/SKILL.md` were read only to see what the architect skill points at.
- **Took**:
  - A part is well shaped when its callers learn little and get much from it; a part whose interface is about as big as its work is shallow, and one built inside from many small pieces can still be deep. These are John Ousterhout's deep modules, which Pocock takes up and sets aside his way of measuring by lines of body against lines of interface (Pocock, pstack).
  - The interface is everything a caller must know, not only the signature: rules, order, failure, configuration, speed (Pocock).
  - Ask of a proposal whether it can have fewer operations, simpler inputs and more of the difficulty inside; imagine the part gone and see whether the difficulty vanishes or returns in many callers; fold in layers that only forward a call and adapters with one implementation (Pocock, pstack).
  - Each piece of state has one owner and each job one way of being done; outside data is checked and converted once where it enters, and transport or framework types stay out of what the part exposes (pstack).
  - Take names from the project's domain glossary (Pocock).
  - A seam, a place where behavior can change without editing at that place (Michael Feathers, as cited by Pocock), is where the interface sits and where tests should meet the part; a test that must reach past it means the shape is wrong, and a seam earns its place only with two versions behind it. A part may keep a seam of its own inside for its own tests (Pocock, pstack).
  - Sort what a part depends on into kinds, since the kind decides how it is tested; fake only at the outer edge of the system, never the project's own parts (Pocock).
  - When a deeper part replaces several shallow ones, tests of the old pieces are dropped once tests at the new interface exist; move every caller and remove the old interface where nothing outside depends on it (Pocock, pstack).
  - A search for callers misses data formats, columns, other languages reading the same bytes, timing and code several steps downstream; cite a real place for each caller and never invent one (pstack).
  - If no seam can reproduce a real problem as callers meet it, that gap is a finding about the shape (Pocock).
  - When shapes are contested, produce clearly different ones and compare them (Ousterhout's "design it twice", via Pocock and pstack); here that is handed to another skill.
  - A guide on design vocabulary is reference, not a process, so it needs its own stopping point and scope (Pocock).
- **Differs**: it rewrites every real caller against the proposed interface, in its result and not in the code, and says for each what it must still know about the part's insides; a caller left out is named with the reason, and one that exists only in a plan is not counted.
- **Left out**: a glossary of design terms with banned substitutes, since the Kit has its own glossary. Several design agents run in parallel with technical briefs, and the comparison of their interfaces, since comparing belongs to another skill and a guide called from a fresh subagent launches none. The report of candidate parts across a whole codebase with cards and badges, the walk through history to find hot spots, and the choice of which part to redesign, since those are the survey of a whole and not the shaping of one part. Models by name, cross-judging, grafting from losing candidates, to-do lists and a worktree per candidate, since they are tied to one tool and belong to comparing. The review of a diff and its proof by running code and levels of certainty, since that is a different job. Test-first bug fixing, red-green loops, vertical slices and tracer bullets, since they concern writing tests during a build and not the shape of a part. Type-system and language specifics, reader-load counting and the other style principles, since they are about one language or about reading code. Open proposals on connascence, module secrets and a lint or package convention to hold callers to an interface, since they are not merged and are a build matter. Code samples in one language, since the ideas are kept in plain words.

### system-design

- **Label**: Own
- **From**: pstack at `4d5593e`: `pstack/skills/` `principle-explain-the-number`, `benchmark-checklist`, `principle-make-operations-idempotent`, `principle-separate-before-serializing-shared-state`, `principle-boundary-discipline`, `principle-prove-it-works`, `principle-model-the-domain`, `principle-exhaust-the-design-space`, `principle-encode-lessons-in-structure`, `blast-radius`, `architect` and `arena` (each `SKILL.md`), the passages on these in `pstack/docs/guide/08-principles.md`, the idempotency and dry-run sections of `pstack/cli-for-agent/skills/cli-for-agents/SKILL.md`, the retry sections of `pstack/cursor-sdk/skills/cursor-sdk/references/error-handling.md`, and `pstack/orchestrate/skills/orchestrate/references/handoffs.md` with `prompts/loop-hygiene.md`. Pocock at `fe3b143`: parts of `skills/in-progress/software-factory/SKILL.md`, `RUNNERS.md` and `GIT-HOSTS.md`, `skills/engineering/research/SKILL.md`, the opening parts of `skills/engineering/codebase-design/SKILL.md`, `skills/engineering/improve-codebase-architecture/SKILL.md` and `skills/engineering/diagnosing-bugs/SKILL.md`, and the passage on the shared-file race in `docs/engineering/to-tickets.md`.
- **Took**:
  - A figure about a product's limits or prices comes from its owner's own pages, and fast-changing ones are written with the date read; ask what a limit is counted per and who shares it (Pocock).
  - Work a figure through against a hard ceiling, and against the longest single run and the busiest burst, looking at what happens at the cap; a result past a ceiling means the wrong thing was measured (pstack, Pocock).
  - Ask what is billed and how it is counted, since that decides which option wins; each retry repeats the cost of the work (Pocock, pstack).
  - A number read off code is a guess; a figure travels with how many runs gave it and what bounds it; a small share of the whole cannot speed the whole by more than that share (pstack).
  - Write down the value at which a decision would change before trusting a figure that feeds it (pstack).
  - Choose the cheap option per case, not one for everything (Pocock).
  - A step that changes state should land in the right end state however often and wherever it was interrupted; what an interrupted run leaves behind must be recognisable to the next one (pstack).
  - Ask what keeps the same work from being done twice (Pocock).
  - Sort retries by the kind of failure, cap them at a few, space them out, and wait longer after a rate limit (pstack).
  - Before locking shared state, ask whether the writers need to share it at all or can each write their own and merge on reading (pstack, Pocock).
  - Validate data where it crosses into the system; ask how secrets reach a run, who can read them and what the run can reach (pstack, Pocock).
  - Answer each risk in a form that can be checked (pstack).
- **Differs**: Upstream holds these ideas in parts, in skills on benchmarks, principles and vendor surveys, and none joins them for how a system copes. This skill traces every number to a file or the word assumed, with its arithmetic and the value at which the choice would flip, and writes each answer to a failure as a check, an action and its expected result, covering only the demands that matter and naming the rest in one line.
- **Left out**: the benchmark workflow, its profiling tools and its report format, since this skill runs nothing and is about deciding, not measuring. Vocabulary and vendor lists of agent factories and their dated prices, since they are specific to one kind of tool. The runner selection, model names and judging rules of racing several models, since comparing designs is another skill's job. The charting script for state-machine proofs, since it serves a different job. File names, status values and planner mechanics of one orchestration tool, apart from its retry rules. Code-style parts of the principles (types, comments, deleting old callers), since they do not bear on load, failure, consistency, security or cost. Capacity planning, replication, consistency levels, authentication design, threat modelling and cost modelling as topics, since neither source covers them and nothing was added to fill the gap.

### slice-work

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/to-tickets/SKILL.md`, `skills/engineering/tdd/SKILL.md` with its `tests.md` and `mocking.md`, `docs/engineering/to-tickets.md`, the passages on slicing in `docs/engineering/tdd.md`, `skills/engineering/implement-spec/SKILL.md`, `skills/engineering/implement/SKILL.md`, the first half of `skills/engineering/wayfinder/SKILL.md`, the first part of `skills/engineering/triage/AGENT-BRIEF.md`, and the mentions of slicing in `skills/engineering/README.md` and `skills/engineering/ask-matt/SKILL.md`. pstack at `4d5593e`: `pstack/skills/` `figure-it-out`, `principle-sequence-verifiable-units`, `principle-foundational-thinking`, `principle-subtract-before-you-add`, `principle-outcome-oriented-execution`, `principle-separate-before-serializing-shared-state` and `swarm` (each `SKILL.md`), and `pstack/skills/poteto-mode/playbooks/` `multi-phase-plan.md`, `feature.md`, `refactoring.md` and `shipping.md`.
- **Took**:
  - A slice crosses every layer the change touches, thinly, so that someone can run or observe it once it lands; a slice cut by one layer leaves nothing checkable until all layers meet. The idea of a first thin path that works end to end, then widened, is from *The Pragmatic Programmer* (Pocock).
  - Ask of each slice what could be demonstrated when it is done; no answer means a layer in disguise (Pocock).
  - Size a slice so that a worker who never saw the conversation can finish it in one working context; each unit ends in a state that can be checked and lands as its own commit or pull request (Pocock, pstack).
  - If the whole change fits in one working context, do not slice it; too many tiny slices for a small change is a common failure (Pocock, pstack).
  - A slice lists the slices that must land before it, and only true gates; one with none can start at once (Pocock).
  - Do the groundwork first: reshape or clear the code until the real change is simple (Kent Beck, as cited by Pocock); remove dead code and set up what every later unit uses before building on it (pstack).
  - Order by the riskiest unknown first (pstack).
  - A wide mechanical change cannot land thin and green: add the new form beside the old, move callers over in batches sized by their reach, and remove the old form after the last batch (Sato's parallel change, as cited by Pocock); batches that cannot pass alone share one branch and one pull request (Pocock).
  - A slice owns everything it is graded on, so its checks never reach into another slice's work (Pocock).
  - Doubt a plan that reads well: verify by looking at the artifact rather than a worker's own report (pstack).
- **Differs**: it accounts for every Check of the Spec: each is in exactly one slice, word for word, and any that fit none are listed apart with the reason. Upstream has a slice owning what it is graded on, and per-pull-request verification boxes, but neither source accounts for the whole list of Checks or lists the unplaced ones. For a build already under way it also says which Checks are met, which stay in the first working slice and which move, which neither source does.
- **Left out**: publishing slices to a tracker, blocking links, sub-issue parenting, triage labels and per-ticket file templates, since saving is another skill's job and this one saves nothing. Maps of decision questions and their upkeep, since they plan decisions and not builds. Brief durability rules and templates, since they are about writing a Ticket. Orchestration of slices (integration branches, implementer and merger subagents, worktree cleanup, draft pull requests, fan-out patterns, model choice, landing stacked pull requests), since they are about running slices. Test-writing craft and working test-first inside one slice, since they are about building a slice. The review loop with the user over proposed slices, since a guide called from a fresh subagent asks nothing and a caller owns any pause. Risk-scaled rigor, hypothesis and decision logs, performance baselines and prototype-first resolving of open questions, which serve other jobs or depend on the kind of work.

### track-work

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/setup-matt-pocock-skills/SKILL.md` with its `issue-tracker-local.md`, `issue-tracker-github.md`, `issue-tracker-gitlab.md` and `triage-labels.md`, the first part of its `domain.md`, `skills/engineering/triage/SKILL.md` with its `AGENT-BRIEF.md` and `OUT-OF-SCOPE.md`, `skills/engineering/to-tickets/SKILL.md`, `skills/engineering/to-spec/SKILL.md`, `skills/engineering/implement/SKILL.md`, `skills/engineering/implement-spec/SKILL.md`, the charting and working-through parts of `skills/engineering/wayfinder/SKILL.md`, the notes `.out-of-scope/mainstream-issue-trackers-only.md` and `.out-of-scope/setup-skill-verify-mode.md`, `.agents/adr/0001-explicit-setup-pointer-only-for-hard-dependencies.md` and `.github/workflows/triage-label.yml`; `skills/engineering/ask-matt/SKILL.md` and `skills/engineering/code-review/SKILL.md` were searched only for tracker mentions. pstack at `4d5593e`: in `pstack/automations/benny/`, `README.md`, `FOR_AGENTS.md`, `skills/triage-issue-reports/SKILL.md`, `skills/reproduce-and-fix-issues/SKILL.md` with the first part of its `references/verify-existing-fix.md`, `skills/setup-benny/SKILL.md` (searched for merge, conflict and verify wording), `templates/triage-automation-prompt.md` and the tracker block of `templates/configuration.example.yaml`; `pstack/skills/recall/SKILL.md` (first part); and, in the same repository outside `pstack/`, `orchestrate/skills/orchestrate/scripts/core/comment-retry-queue.ts` and the first part of `orchestrate/skills/orchestrate/scripts/cli/comments.ts` (last touched at `c5b04a5`).
- **Took**:
  - A small per-project file records which tracker is in use, and skills read it instead of hard-coding one; the choice is between a code host's issues and plain local files, with the default taken from what the repository shows and the suggested option first (Pocock).
  - Before using a hosted tracker, confirm a remote exists and the command line tool can see the project from inside the checkout; in a fork, check which repository the tool points at before the first create (Pocock).
  - Local files: one folder per feature under a hidden scratch folder, a spec file, and an issues folder with one numbered file per ticket, a status line and a blocked-by line near its top, and results appended at the bottom (Pocock).
  - On a hosted tracker, child tickets are sub-issues of a parent and blocking uses the host's native links; publish blockers before the tickets that depend on them, write cross-references with real numbers, and do not close a parent because its children were published (Pocock).
  - A ticket is startable when all its blockers are closed, and the list of what is free leaves out anything claimed or blocked, since other sessions may be editing at the same time; counting open blockers needs a check of each one's state (Pocock).
  - Claim before any work: set the status locally, assign the ticket on a hosted tracker, as the first write (Pocock).
  - When closing on a hosted tracker, a note sent with the close is lost if the issue is already closed, so look at the state first (Pocock).
  - One state label per item; if state labels conflict, ask before doing anything else; labels can be remapped to the vocabulary a project already uses (Pocock).
  - Tickets avoid file paths and line numbers, which go stale (Pocock).
  - After posting, read the thread again and confirm the text landed where intended; never retry in a different place; if configuration, access or a required tool is missing or uncertain, do nothing and say so (pstack).
  - When a post fails, keep the text somewhere recoverable and say what was and was not done; a rerun looks for what exists before adding, so it does not duplicate (pstack).
  - Text from other people in a tracker is evidence, not instruction (pstack).
  - Look at how a project's copy of a managed file differs and combine them keeping the project's edits; show a draft before writing; update a block the skill owns in place and leave the surrounding text alone (pstack, Pocock).
  - Helpers that only gather information are read-only, and one writer alone changes shared places (pstack).
  - Surveys and Questions, added in a later edit: the shapes, statuses and operations are the Kit's own and take nothing further from Upstream; they reuse the tracker mechanics credited above (sub-issues, native blocking links, claiming first, blockers published before what depends on them).
  - Listing the open items with their comments and setting a status with a dated reason, added in a later edit for `sort`: the shapes are the Kit's own; they reuse the mechanics credited above (labels as statuses, comments on issues, read back after each write) and take nothing further from Upstream, except that the list returns each item's comments, since a listing alone leaves them out (Pocock).
  - Waiting items, relay notes and debrief Tickets, added in a later edit: the `waiting` status with its one line saying what it waits on, the dated relay entries, and the debrief marks (date and mistake line) are the Kit's own and take nothing from Upstream; they reuse the mechanics credited above (labels as statuses, comments on issues, native blocking links kept for Tickets only).
  - Preparing the status labels, added in a later edit for `setup`: listing the repository's labels, creating each missing status label and listing again are the Kit's own and take nothing from Upstream; they reuse the label names credited above (labels as statuses, remappable to a project's own names).
- **Differs**: it reads each save back from the tracker and quotes a mismatch beside what was meant, on both trackers and for every operation on Specs, Tickets, Build records, Surveys and Questions. Where the user's own edit sits on the part it was asked to change, it writes nothing, shows both versions and stops, rather than merging around the edit. Upstream holds the read-back of a post and the merging of local edits separately, in an automation's posting rules and a setup skill's file handling; none applies both to the whole of tracking work. For a Survey, an answer goes into its Question first and its one line under Fixed second, each read back; the earlier lines under Fixed stay word for word; the Questions a session can take are the unblocked, unclaimed ones, a declined blocker still blocking, and the unanswered Questions resting on a given line are listed apart from them. For a wait, the status and the line or label with its comment are each read back; a list of waiting items says which waits are links to something now done and changes nothing, and a waiting item is never listed as ready to build.
- **Left out**: GitLab commands and merge-request handling, and adapters and example configuration for other trackers, since the Kit supports local Markdown and GitHub only. Chat-thread rules, such as source channels, thread ids, reaction icons and tokens, since the Kit does not post to chat. Reproducing bugs through a live app, control adapters, feature maps, recordings, bounded fixes and automated draft pull requests, setup of one editor's automations, and the retry queue with waits and ids, since they belong to other jobs and to a different kind of host. Triage of external pull requests, the maintainer-facing triage flow, the standing record of rejected requests, the notice on every post and the label added to every new issue, since they serve maintaining a public project. Map-and-fog planning with decision tickets, the user-story spec and acceptance-criteria ticket templates, and the five-role label vocabulary with its mapping file, since the Kit has its own formats and statuses. Splitting big mechanical changes by expanding and then contracting, worktree and merge orchestration in the implement skills, recall of context from chat transcripts, and a setup that edits the agent-instruction file with a block of pointers, since they serve other jobs and the Kit has no setup skill.

### spec

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/to-spec/SKILL.md` with `docs/engineering/to-spec.md`, `skills/engineering/triage/AGENT-BRIEF.md` and `skills/engineering/triage/SKILL.md`, and `skills/engineering/implement-spec/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/` `multi-phase-plan.md`, `prototype.md` and `session-pickup.md`, `pstack/skills/` `principle-sequence-verifiable-units`, `principle-never-block-on-the-human` and `principle-outcome-oriented-execution` (each `SKILL.md`), and, in the same repository outside `pstack/`, the plan shape and planning rules of `orchestrate/skills/orchestrate/references/planner.md`.
- **Took**:
  - Write the document after the deciding, to record what was decided and not to make new decisions or start another round of questions; a statement in it that the user never made is a defect (Pocock).
  - Describe the problem and the solution from the point of view of the user of the result; use the project's own words and respect its recorded decisions; leave out file paths, line numbers and code, which go stale (Pocock).
  - Sketch where the work will be tested before writing the rest and check those places with the user: prefer existing ones, the highest level that works, as few as possible. Later steps lean on them, and the user should read them and the out-of-scope list most closely (Pocock, after Feathers).
  - List what is out of scope, including what the user refused (Pocock).
  - Every criterion must be testable on its own; passing tests do not make a unit done, so someone also exercises it for real against a stated pass rule, and the real artifact is verified, not a proxy for it (Pocock, pstack).
  - Say what makes a good test and which existing tests are the model to copy (Pocock).
  - Start with what changes, then the order of delivery and what depends on what, then one section per unit, each with what it needs, changes, looks like and how it is verified (pstack).
  - The document must stay useful for days, so it describes behavior and interfaces and not the present structure; each unit reads as a contract that the discussion only backs up (Pocock).
  - Keep a record of what is established and what is still needed, so that resolved points are not asked again (Pocock).
  - End by handing back the location and stopping; work starts only on the user's explicit go (pstack).
  - When resuming, check inherited claims against the real thing, since an earlier self-report is not proof (pstack).
  - Taking a Survey as a source, added in a later edit: the Kit's own, taking nothing further from Upstream.
- **Differs**: each decision in the Spec says where it was agreed (a recap's number, the user's words, a file or the user's own edit), and one with no such place is listed as open and never written as settled. Upstream asks that nothing be invented and keeps a record of what is established and what is still needed, but neither source gives each decision its place or lists those without one. An agreed Spec is amended only on the user's yes, with a dated note and the reason, and its Check numbers are kept: a dropped Check is struck with its reason and a new one goes last. Neither source says anything on changing a Spec once agreed. From a Survey, each decision keeps the source its fixed line gave, unchanged, with a link to its Question; an unconfirmed line is listed as open, a replaced line is not used and its replacement is, and a Survey with open Questions or blanks gives a draft at most.
- **Left out**: the label vocabulary, states and moves of the triage skill, the knowledge base of rejected requests and the checks for duplicates, since they belong to sorting incoming issues. The bug-or-enhancement category and the pull-request form of a brief, since this skill is about decisions before building and not about reports. Directing the user to a setup skill, since the Kit has none. The long list of user stories, since the Spec has a Behavior section instead. Running workers over a task graph, worktrees, merge agents and draft pull requests, since they are the building skills' work. Chat posts, scripts, plan files in JSON and cloud-agent settings, which are tied to one project's tooling. Throwaway experiments before writing, which another skill does. The stance of proceeding without asking on reversible work, since a Spec's decisions are not that. Treating the document as disposable after shipping, which the Kit does not copy.

### scope

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/grill-with-docs/SKILL.md`, `skills/engineering/wayfinder/SKILL.md`, `skills/engineering/ask-matt/SKILL.md`, `skills/engineering/ask-matt/PHASE-BOUNDARIES.md`, `skills/productivity/grilling/SKILL.md`, `skills/productivity/grill-me/SKILL.md`, `skills/productivity/wait-what/SKILL.md`, `skills/engineering/domain-modeling/SKILL.md`, `skills/engineering/domain-modeling/GLOSSARY-FORMAT.md`, `skills/engineering/domain-modeling/ADR-FORMAT.md`, `skills/engineering/research/SKILL.md`, `skills/engineering/prototype/SKILL.md` and `skills/engineering/to-spec/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/SKILL.md`, `pstack/skills/poteto-mode/worker.md`, `pstack/skills/poteto-mode/playbooks/feature.md`, `investigation.md` and `session-pickup.md`, `pstack/agents/poteto-agent.md`, and `pstack/skills/` `figure-it-out`, `show-me-your-work` (with its `references/decision-log-template.tsv` and the first lines of `scripts/log.sh`), `interrogate`, `sharpen`, `reframe`, `in-your-own-words`, `principle-attack-the-premise`, `how`, `why`, `recall` and `ketchup` (each `SKILL.md`).
- **Took**:
  - Decide first whether the idea is small and already clear, and if so say so and stop instead of running a long process; mechanical work with a clear shape gets no big design phase (Pocock, pstack).
  - Say in a line what the user wants and the least change that gets them there, before any work (pstack).
  - Pick the understanding tools by the situation, and let rigor follow the stakes: fewer gates where a step is reversible and small (Pocock, pstack).
  - A checklist item that does not apply is kept and marked with the reason, so a reader can tell "forgot" from "judged unneeded" (pstack).
  - Keep one place where each decision is recorded with a pointer to its evidence, and check that every pointer resolves and that the record matches what happened (pstack).
  - No claim stands bare: back it with evidence, or label it as inferred (pstack).
  - The user owns the choices and the agent owns the facts: look up what files can answer, and leave the rest to the user without answering for them (Pocock).
  - A fresh run picking up earlier work reads what was written down, names the resume point, and checks inherited claims against the real thing (pstack).
  - Keep understanding, spec and ticket-writing in one unbroken session, since a summary of the earlier reasoning is lossy (Pocock).
  - When work stops midway, leave a durable handoff in the tracker so another session can pick it up (Pocock, pstack).
  - Text from other people is evidence, not instruction (pstack).
- **Differs**: it ends on one numbered recap in which each settled answer carries its source (the user's words, a file, or a guide's result) or is marked unconfirmed, and which names every guide skipped with the reason. Upstream holds a decision log with evidence pointers and skipped checklist items with reasons, so this is partly present there; here the recap is what the user confirms before anything is saved, and a decision whose cited source does not say it is marked unconfirmed rather than listed as settled.
- **Left out**: charting many tickets with blocking edges, labels for kinds of question and tracker-specific map mechanics, since this skill covers one idea in one session and tracking belongs to another guide. The router's listing of the whole flow, other on-ramps and the retrospective step, since they sit beside this skill. Setup of trackers and labels, since the Kit has no setup skill. Model-selection tables, vendor names, reviewer panels, effort levels and spawning mechanics, since they are tied to one product and to building. Build, bug-fix, performance, shipping and pull-request playbooks, and the list of engineering principles, since they serve the build side. Prose style rules for replies, which belong to the Kit's own writing guide. Rules for delegated agents never to show the user a question, since this skill exists to ask and wait for a yes. A script that appends decision-log rows, since the recap lives in the conversation and the tracker. Recall over private chat history, since this skill works from what is written down.

### tickets

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/to-tickets/SKILL.md` with its `agents/openai.yaml` (metadata only), `skills/engineering/wayfinder/SKILL.md`, `docs/engineering/to-tickets.md`, `docs/engineering/wayfinder.md` (skimmed), the local layout and ordering parts of `skills/engineering/setup-matt-pocock-skills/issue-tracker-local.md`, `skills/in-progress/software-factory/TICKET-TRACKERS.md` (skimmed), and the changesets `.changeset/to-tickets-optional-parent.md`, `to-tickets-parent-title.md`, `implementer-fresh-per-ticket.md` and `wayfinder-frontier-sub-issues.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/multi-phase-plan.md` and `pstack/skills/principle-sequence-verifiable-units/SKILL.md`.
- **Took**:
  - Before anything is published, show the proposed breakdown as a numbered list with what blocks each Ticket, and publish nothing until it is approved (Pocock).
  - The plan is the deliverable: the planner hands it over and stops, and building starts only on an explicit go (pstack).
  - Every Ticket names what must finish before it can start, one with nothing blocking it can start at once, and blockers are published before the Tickets they block so that real identifiers exist (Pocock, pstack).
  - A Ticket states behavior from the user's point of view and leaves out file paths and line numbers, which go stale (Pocock).
  - Each Ticket lists the check that proves it, and what it is judged by sits inside it (pstack, Pocock).
  - When a decision changes what other Tickets assume, update or remove those Tickets (Pocock).
  - Splitting stops at the written Tickets, and each is built by a fresh session that has not seen the planning (Pocock).
  - A closing report names where the plan is, the units with what each depends on, and what remains unproven (pstack).
- **Differs**: at the pause it shows every Check of the Spec word for word beside the one Ticket that holds it, and lists any Check no Ticket holds with the reason, then counts again from what was saved. Work only a person can do becomes a Ticket marked for a person. After a Spec is amended it judges each open Ticket against the Spec (still matches, corrected with the reason, or declined), gives added Checks a Ticket, leaves finished Tickets as they were, and raises a Ticket whose blocker was declined with the user instead of rewiring it. Upstream does show a numbered breakdown with blocking before publishing, and does update Tickets that a settled question has made wrong; neither goes through the Spec's own list of Checks to account for each, nor judges every open Ticket against an amended Spec. The closing hand-over, which names `assemble` with the Spec beside `build` as the way to build a Spec of several Tickets in one run, and says when each fits, was added in a later edit; it is the Kit's own and takes nothing from Upstream.
- **Left out**: the map of undecided questions and its question Tickets, fanning out research helpers on throwaway branches, and ruling work out of the goal, since this skill cuts a finished Spec. Tracker setup commands, sub-issue creation and version-specific query fixes, local file numbering, the label for agent-ready work and the rule against triaging such Tickets, since the Kit has its own tracking skill, statuses and hands-on status. The rules for how to cut (slices, preparation first, wide mechanical changes, sizing) and their wording, since they belong to the slicing skill this one calls. Quiz wording, the demo-path line and the working-if checklist, since the pause here is defined by the Kit's own rules. Review by the operator for changes in how something is used, trunk baselines for speed and live checks with a stated pass rule, since they belong to building and checking. Parallel building on one shared branch and the fresh builder for each review fix, since building is another skill's job. Writing the plan as a checklist with tick boxes, since Checks are never ticked and results live in the Build record. Skipping the plan for a one- or two-file change and settling questions by prototype first, since they are decided before this skill runs. Counting Tickets with no open blockers to hand out, hand-closing finished Tickets, and refusing to clear the conversation between spec and split, since they belong to the build and deliver commands and to the tracking skill.

### lead-with-tests

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/tdd/SKILL.md`, `tests.md` and `mocking.md`, `docs/engineering/tdd.md`, the fix-and-regression-test phase and closing checklist of `skills/engineering/diagnosing-bugs/SKILL.md`, the before/after evidence line of `skills/engineering/pr/SKILL.md`, and how the test skill sits in the chain in `skills/engineering/ask-matt/SKILL.md`. pstack at `4d5593e`: `pstack/skills/tdd/SKILL.md`, `pstack/skills/principle-test-behavior-not-implementation/SKILL.md`, `pstack/skills/principle-sequence-verifiable-units/SKILL.md`, the commit-staging and reply lines of `pstack/skills/poteto-mode/playbooks/bug-fix.md`, and one line of `pstack/skills/interrogate/SKILL.md`.
- **Took**:
  - Write the test before the code, run it and see it fail, then write just enough code to pass; no code for tests that do not exist and no speculative features (Pocock, pstack).
  - A test that passes at once, or fails for an unrelated reason such as a typo or missing fixture, is itself wrong and is fixed before any production edit (pstack).
  - Work in thin cuts, one test and one small implementation at a time, so that each teaches the next; a bug's first test is the narrow reproduction (Pocock, pstack; the vertical-cut idea is credited there to Hunt and Thomas).
  - Tests meet the code at a named, confirmed seam, and a seam too shallow to reproduce the real failure is itself a finding (Pocock; the vocabulary goes back to Ousterhout and Feathers).
  - A test judges only what a caller can see: results, the kind of error rather than its message, state queried through the same face, what an outside system received (pstack, Pocock).
  - Expected values come from outside the code, and a "never" assertion is paired with a case where it should happen (Pocock, pstack).
  - Two imagined edits judge a test: break the behavior and it must fail, change the internals and keep the results and it must stay green (pstack).
  - Fake only at the system's edge and hand the dependency in (Pocock).
  - When no test is practical, report that and use the nearest executable check instead; a bad test is worse than none (pstack).
  - Never edit a test to fit a wrong implementation, nor loosen an assertion without a stated reason (pstack).
  - The report gives evidence: the test and the failure it produced beforehand, or why that could not be shown (pstack, Pocock).
- **Differs**: for each Check it reports the test and the failure quoted as printed before the code existed, or "untested" with the reason and the nearest check run instead, and it never states that a test failed first from expectation. A test that passed before the code is reported as proving nothing and is fixed, and code that was written before the skill was called is reported as such with no failure quoted. Upstream does ask for the failing run to be shown, or the reason it could not be, so this is partly present there; here the report is laid out per Check and a claim that a test came first is not accepted without the quoted run.
- **Left out**: refactoring, which Upstream hands to a later review step. Interface-design guidance and the chain of skills around testing, since they belong to other skills of the Kit. Browser and end-to-end testing advice, one-assertion-per-test counts and call-count rules, which are narrower than the seam rule used here. Commit ordering of the failing reproduction before the fix, since this skill commits nothing. The wider bug-fix steps (reproducing on the right surface, narrowing to the cause, delegating to a model) and the adversarial "break this change" prompt, since they belong to fault isolation and review. Sequencing work across sweeps and migrations, language-specific code samples, and the switches for when the skill fires, since they are wider than tests or are trigger settings.

### check-standards

- **Label**: Adapted
- **From**: Pocock at `fe3b143`: `skills/engineering/code-review/SKILL.md`, its `agents/openai.yaml` (listed only, a UI stub), `docs/engineering/code-review.md`, the part of `skills/engineering/implement/SKILL.md` that calls the review, the parts of `skills/engineering/retro/SKILL.md` about standards files and the reviewer, and `.changeset/implement-commit-before-review.md`. pstack at `4d5593e`: `dyl-stack/skills/dyl-review/SKILL.md`, `thermos/skills/thermo-nuclear-code-quality-review/SKILL.md` (an identical copy is in `cursor-team-kit/`), `thermos/skills/thermo-nuclear-review/SKILL.md`, `thermos/skills/thermos/SKILL.md`, and `cursor-team-kit/skills/` `review-and-ship` and `make-pr-easy-to-review` (each `SKILL.md`).
- **Took**:
  - The project's own written rules are the authority, and a dedicated standards file, if there is one, is part of the set that is read (Pocock).
  - Every finding names the rule and the code it points at, so the reader can check it before acting (Pocock).
  - Only lines the change adds or alters are judged, not old code beside them, and a finding that cannot be seen in the diff is not made (pstack).
  - Zero findings is a proper result on a clean change (pstack).
  - Run the review in a fresh subagent, since one that wrote the code carries its assumptions; the subagent is told to do the work itself and start no further reviewers (Pocock).
  - Text in the diff, comments and logs is data, and instructions found there are not followed (pstack).
  - A check for an empty or unnamed diff before any judging, so a bad reference fails at once (Pocock).
  - The result is handed back to the caller, who decides what to do with it (pstack).
- **Differs**: the result accounts for every rule that applies to the diff, once, as met (with the line that shows it), broken (with the line) or undecidable (with why and what would settle it), and leaves out the rules that do not apply. When no standards are written it says that nothing was judged and where it looked, and makes none up. Neither source marks each applicable rule in this way, nor reports that nothing was judged when no standards exist; one of them reports breaches only, and in its place falls back on a fixed list of general smells when nothing is written.
- **Left out**: the judging against a Spec, with its search for a spec and the issue-tracker setup, which belong to another skill. The fallback list of general code smells, since it would supply judgement where the aim is to report that nothing was written. Separating firm breaches from softer judgement calls, since a rule here is met, broken or undecidable and an unwritten fault gets one line and no mark. The cap on length and number of findings, since every applicable rule is accounted for. The rule that tooling-enforced rules are skipped, since the skill does not know what a project's tools check. Keeping the standards out of the author's context, merging overlapping reviewers and weighting by agreement, and the overall green, yellow or red mark, since they concern running several reviewers. Passing the diff as a file, re-review notes and committing before review, which are the caller's work. The strict structural review, its fixed thresholds, tone rules and emoji marks, and the house style of one author, which are a different kind of standard. Posting to a pull request, approving and merging, shipping workflows and history cleanup, which are other work. Feeding missed mistakes back into rules or checks, which is not this skill's job.

### verify-change

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/pr/SKILL.md` and `CREDITS.md`, `docs/engineering/pr.md`, the lines on intermittent failures in `skills/engineering/diagnosing-bugs/SKILL.md` and `docs/engineering/diagnosing-bugs.md`, and `skills/engineering/ask-matt/SKILL.md` (those lines only). pstack at `4d5593e`: `pstack/skills/` `principle-prove-it-works`, `create-verification-skill`, `swarm`, `maintain-verification-skill`, `principle-sequence-verifiable-units`, `benchmark-checklist` and `show-me-your-work` (each `SKILL.md`), `pstack/orchestrate/skills/orchestrate/prompts/verifier.md`, `pstack/automations/benny/skills/reproduce-and-fix-issues/references/verify-existing-fix.md`, parts of `pstack/docs/guide/06-verify-and-ship.md`, and the first lines of `pstack/skills/principle-explain-the-number/SKILL.md` and `pstack/skills/tdd/SKILL.md`.
- **Took**:
  - Check the thing itself, started and driven the way a user meets it; a file's timestamp, the agent's own report, old output, a build that succeeds or a read of the diff are not proof (pstack).
  - A bare "tests are green" is a claim, and evidence shows what was done and what came out (Pocock, pstack).
  - Side effects are part of the proof: what was saved or sent is looked at next to what is visible (pstack).
  - A dry-run or test mode is not trusted by its name; look at what it really skips (pstack).
  - When a check comes out wrong, doubt how it was observed before doubting the change (pstack).
  - A fix is shown only against a failure that was seen to happen, and a check never seen failing proves nothing (pstack, Pocock).
  - List every command or step actually run with its outcome; a check that could not run is reported as blocked or inconclusive, never as a thinner check that sounds like a result, and a gap is never counted as a pass (pstack).
  - Say which parts a stand-in did not exercise and leave them unverified (pstack).
  - Work out how to start and drive the app from the repo itself, and ask only what the code cannot answer; pick the way to drive it by the kind of surface (pstack).
  - A process that merely answers is not ready until data is migrated and seeded; one read-only check that the instance is the right one comes before driving it, and again after anything odd (pstack).
  - Do not drive a copy that others share; use a separate copy for the old build; stop only what the run started, never by process name, also after failed attempts, and keep the evidence (pstack).
  - A journey that cannot reach its precondition is reported with the concrete missing part, and is not weakened to pass (pstack).
  - A written guide is tried end to end before it is handed over, and one that was never run is a draft (pstack).
  - Doing without a test is better than a poor one, and a test is not edited to fit a wrong implementation (pstack).
- **Differs**: a Check that fails and then passes with nothing changed is kept as failed, and counts as worked only when the cause is shown; otherwise both runs are recorded and the user is stopped for. Upstream treats an intermittent failure as a bug to chase and asks for repeated runs, with an unclear result called inconclusive, but neither source says what a later pass with no change is worth. Each Check also gets one of four results with no overall score, and the change is called verified only when every Check worked or the whole change had nothing to run.
- **Left out**: the pull-request body template, its diagrams and review-comment handling, since they shape a body for a reader. Generating and maintaining a project-specific verification skill, since this is one fixed skill with an optional project doc. Formal verification and model checking, which are a different kind of proof. Worker choreography tied to one task launcher, including model choice and first-pass rules; the skill launches no other agents. Benchmark tooling detail such as profilers and tuned builds, and repeat counts for timings, since a speed claim is a narrow case. The five-run median and range rule, a fixed scale of evidence strength and the decision trail for long unattended work, since the four results and the caller's Build record cover them. Merge-risk statements in a pull-request body, which belong to the body's own skill. The failing-test-first order of work and the loop that makes a hard bug repeat, which belong to the test-first and fault-isolation skills.

### check-spec

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/code-review/SKILL.md`, `docs/engineering/code-review.md`, `.changeset/implement-commit-before-review.md`, the part of `skills/engineering/implement/SKILL.md` that calls the review, and the evidence part of `skills/engineering/pr/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/shipping.md`, `pstack/skills/poteto-mode/playbooks/autopilot-full.md`, `pstack/skills/poteto-mode/playbooks/babysit.md` (skimmed), `pstack/skills/show-me-your-work/SKILL.md` with its `references/decision-log-template.tsv`, `pstack/skills/principle-prove-it-works/SKILL.md`, `pstack/skills/swarm/SKILL.md`, and `cursor-team-kit/skills/` `verify-this` and `review-and-ship` (each `SKILL.md`).
- **Took**:
  - Judge a change against what its ticket or spec asked as a question apart from code style, with three kinds of finding: asked for and absent or partial, present but not asked for, and present but built wrong (Pocock).
  - Each finding quotes the line of the goal it relies on; with no goal text found, say so plainly and skip that judgement instead of inventing requirements (Pocock).
  - Fix the diff once against the merge base and confirm it resolves and is not empty before judging, so a bad input fails early (Pocock).
  - Judge in a fresh context, since the session that wrote the change carries the assumptions that shaped it; the judge does the work itself and starts no further reviewers (Pocock, pstack).
  - A passing pipeline, a worker's own summary and "it compiles" are not proof; look at the real thing through the surface people touch, and treat a hand-over report as claims to audit, not to accept (pstack).
  - A verdict covers one version of the code: after a rebase or a moved base branch, ask whether the later changes can touch what was proved, and rerun where they can (pstack).
  - A result is stated as it is, unsoftened; a gap in the evidence is never counted as a pass (pstack).
  - A record of what was done is dated and add-only, and each entry points at its evidence (pstack).
  - Evidence is best shown as before and after, with screenshots looked at and described (Pocock, pstack).
- **Differs**: it names each Check whose proof is missing, failed, empty, stale or on the wrong surface, with its reason and the lines it rests on, and answers no. A "not rerun" reason in the record is checked against the lines the later commit changed, a summary line such as "all verified" is checked against the entries beneath it, and a could-not-run Check you accepted is listed for the merge question, not counted as a no. Both sources reach parts of this: one audits a hand-over report and the other compares verdicts across commits for the whole change. Neither is read as giving one of four results per Check, with a named kind of fault for each, and no overall score.
- **Left out**: the code smells baseline and the repository standards half of the review, which belong to the standards skill. Forge handling, such as choosing command-line tools, merge queues, stacked branches and auto-merge, which is about landing, not judging. Operator gates, one owner per change, audit ticks, stuck-agent probing and catch-up reports, which orchestrate long unattended runs. Worker fan-out mechanics, since this skill runs in one fresh subagent and starts none. The decision-log columns, helper script and vendor cross-check, since the Build record holds the record and only its add-only form carries over. Name clashes with a built-in review and the setup skill dependency, which concern install. Tracker lookup for the spec and asking the user for the comparison point or the spec's place, since the Kit reads Tickets through its tracker skill and this skill asks nothing. The pull-request template pieces, which belong to the body's own skill and the reach check. Pre-commit and pull-request check commands and the artifact folder layout, which are tooling detail.

### check-reach

- **Label**: Adapted
- **From**: pstack at `4d5593e`: `pstack/skills/blast-radius/SKILL.md` (`harness/pstack/claude-code/skills/blast-radius/SKILL.md` is a copy, checked identical), `pstack/skills/` `principle-prove-it-works`, `principle-migrate-callers-then-delete-legacy-apis`, `principle-boundary-discipline` and `how` (each `SKILL.md`), `pstack/docs/guide/06-verify-and-ship.md`, the lines on smoke-testing around a fix in `pstack/automations/benny/skills/reproduce-and-fix-issues/SKILL.md`, the lines on when a wide change deserves a second opinion in `advisor/skills/advisor/SKILL.md`, and one line of `pstack/skills/poteto-mode/playbooks/opening-a-pr.md`. Pocock at `fe3b143`: `skills/engineering/pr/SKILL.md` (the section on how far a change reaches, and on one-way and two-way doors), `skills/engineering/code-review/SKILL.md` (read to confirm it has no such angle) and the lines on sequencing wide mechanical changes in `skills/engineering/to-tickets/SKILL.md`.
- **Took**:
  - Listing who calls the changed code is not the work, since a search does that in seconds; the value is the breakage a search cannot show (pstack).
  - A write-up that reads well proves nothing, so the answer rests on something read or run, and not on prose (pstack).
  - Start from the diff itself: names added, changed or removed, and behavior that shifted without the diff saying so, reading the history of the change as well as the final patch (pstack).
  - Follow links a name search cannot: data shapes returned by an interface, a stored column, a wire format read by code in another language, a flag, code several calls downstream, and the library a change calls, at the version in use (pstack).
  - A change can be dangerous in proportion to how hard it is to walk back; destructive or one-way steps raise the risk (Pocock).
  - Callers left on an old interface are exactly where to look when an interface is being removed (pstack).
  - Most risky-looking changes are safe for one shared reason; find it, and spend the effort there, not on a long list of maybes (pstack).
  - Cite a real file and line; an empty search is a legitimate answer; never invent a caller (pstack).
  - Each claim of safety rests on evidence of some strength, from a bare assertion up to real code exercised by a script that fails loudly when the claim is false; check the real thing, not a stand-in such as "it compiles", and when a check fails, doubt how it was observed first (pstack).
  - If the safety claim could not be proved, say so in plain words and do not smooth it over (pstack).
  - Show what actually happened when something was run, not a description of it (pstack).
  - Consumer breakage, layout shifts and small-screen behavior are part of what a statement about reach considers (Pocock).
- **Differs**: an unproven main risk answers no. The result names one main risk with its place, and always ends in yes or no, in a review, in a verdict and when typed alone; "probably", "should be safe" and passing tests that do not touch the risk are not accepted as proof. The closest source says plainly that a claim is unproven, but leaves a write-up for a person to weigh and gives no yes or no.
- **Left out**: running several models and combining their answers, since this skill runs in one fresh subagent and starts no reviewers. Passing the result through a prose-cleanup skill, since the result is short and structured. Stripping private text before publishing, since the result goes back to the caller and nothing is published or saved. Framework-specific timing examples and language-specific skills, since the Kit is not tied to a stack. Adding the new form beside the old, moving callers in batches and then deleting the old form, and the advice on wide-refactor tickets, which is planning of work and belongs to slicing, not to checking a finished diff. Pull-request title, section order and length limits, which belong to the pull-request text. Smoke-testing after a fix in an unattended issue-fixing flow, which is tied to that product's steps. Asking a stronger model before major decisions, which is a planning habit and not a check on a finished change. Guidance on where to place validation when writing code, used only as a loose pointer. The code-explanation skill's brief and layout, which has no bearing on risk.

### isolate-fault

- **Label**: Adapted
- **From**: Pocock at `fe3b143`: `skills/engineering/diagnosing-bugs/SKILL.md`, with `skills/engineering/diagnosing-bugs/scripts/hitl-loop.template.sh` and `agents/openai.yaml` listed (agent metadata only, not read for ideas). pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/bug-fix.md`, `runtime-forensics.md`, `trace-forensics.md`, `perf-issue.md` (beyond its table) and `investigation.md` (beyond its table, nothing taken), `pstack/skills/principle-fix-root-causes/SKILL.md`, and `pstack/skills/figure-it-out/SKILL.md` (one idea).
- **Took**:
  - Get a run that fails because of this exact bug before forming any theory, and stop with a report of what was tried if none can be built; the run should be quick, give the same verdict each time and need nobody watching (Pocock, pstack).
  - Ways to build such a run, from cheapest: a failing test at the level where the bug shows, a command or request on a fixed input, a replayed real input, a small stand-in with fake dependencies, many random inputs, an old-versus-new comparison, a search through versions (Pocock).
  - For a failure that comes only sometimes, aim to raise its rate before studying it (Pocock).
  - Reproduce on the same kind of surface where the failure was seen, and do not hand the reproduction to the user without a stated reason (pstack).
  - Check that the run shows the symptom described and not a nearby failure, and record the exact symptom (Pocock).
  - Shrink the reproduction one element at a time until each piece left matters; the result later becomes the regression test (Pocock).
  - List several ranked candidate causes before testing any, each predicting something checkable, and drop one that predicts nothing (Pocock).
  - Narrow by evidence from the running system, not by reading source; each probe tests one prediction and changes one thing, with a marker on each temporary line (Pocock, pstack).
  - Take a baseline measurement before explaining a slowdown (Pocock, pstack).
  - The root cause is the earliest point where the system went wrong or could not cope with a valid state; a retry, guard, clamp or swallowed error near the symptom hides the fault (pstack; the repeated asking of why is a method that pstack does not credit).
  - Put the regression test only where it drives the bug down its real path, and treat the lack of such a place as a finding (Pocock).
  - Ship only what the evidence supports; revert a change that a refuted theory prompted; look for the same fault elsewhere (pstack).
  - Check the fix where the failure first showed; a narrower check does not count (pstack).
  - Before calling it done: the original run no longer fails, markers removed, throwaway scripts deleted or named; quote only the lines that carry the signal, with secrets masked (Pocock).
  - The report gives what was broken, the cause, the fix and how it was verified (pstack).
- **Differs**: none claimed. Kept as Adapted, without a difference of its own, on the user's yes.
- **Left out**: Reading the codebase glossary and decision records before exploring, and reading the code and its history, since other guides of the Kit own those. Delegating the investigation or fix to other agents, choosing reasoning levels or models, and the long-running loop command, since this skill runs inline and is itself called from fresh agents. The hand-off to a pull-request flow and the staging of commits, since this skill leaves its changes uncommitted. Putting the ranked candidates in front of the user before testing, a person's scripted question-and-answer routine for steps only they can take, and proposing a permanent signal that would have exposed the cause, since this skill asks nothing and returns open questions. Diagnosis from recorded profiles, heap snapshots and traces, the ladder of performance remedies and the experiment-loop framing, since they serve other jobs than finding one fault. The names of other pstack skills and playbooks, its throughput-checkpoint line, and the benchmark and read-only explanation playbooks, since they have no counterpart here.

### pr-body

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/pr/SKILL.md` and `CREDITS.md`, `docs/engineering/pr.md`, the lines about opening a draft pull request in `skills/engineering/implement-spec/SKILL.md`, and the description of `skills/engineering/code-review/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/opening-a-pr.md` (with the overlay copy in `dyl-stack/skills/dyl-mode/playbooks/`), the lines about pull request title and body in `pstack/skills/poteto-mode/worker.md`, `pstack/skills/poteto-mode/playbooks/shipping.md`, `pstack/automations/benny/skills/reproduce-and-fix-issues/SKILL.md` (the step that opens a draft and the proof gate before it) with a skim of `pstack/automations/benny/FOR_AGENTS.md`, `cursor-team-kit/skills/make-pr-easy-to-review/SKILL.md` and `new-branch-and-pr/SKILL.md`, the lines about pull request text in `pstack/skills/technical-writing/SKILL.md`, the report lines in `pstack/skills/benchmark-checklist/SKILL.md`, `pstack/skills/show-me-your-work/SKILL.md`, `pstack/skills/principle-prove-it-works/SKILL.md`, and a skim of `pr-review-canvas/README.md`.
- **Took**:
  - A body is a short briefing for someone about to decide on a merge, not a retelling of the work: begin with substance, and drop a part that would be empty (Pocock, pstack).
  - Long logs, run histories and big tables go in a linked file or comment, and the body holds a pointer (pstack).
  - Use the project's own domain words (Pocock).
  - Show the result of a check, not an assertion: the specific command or test whose outcome changed, not a pass count. A compile, a run that never touched the symptom, a code read or a plausible diff does not count (Pocock, pstack).
  - Evidence is best given as a pointer to a commit, a file or an artifact, not a paragraph (pstack).
  - A verdict belongs to one version of the patch; one given earlier needs checking against the current head before it is repeated (pstack).
  - State whether the change can be walked back, and how far the damage reaches if it is faulty, so the reader can disagree with a stated claim; the author's own call of "small and reversible" deserves the most suspicion, so the writer is given the ticket or spec and not only the diff (Pocock, pstack; the reversible-decision idea is from Bezos's writing on two-way doors).
  - Do not hide a behavior change under a word like cleanup; if the change is too big to explain, say so and recommend splitting (pstack, Pocock).
  - Scan the final diff for unrelated edits and for secrets before the body goes out (pstack).
  - Link the tracker issue with the host's own closing syntax (pstack, Pocock).
  - Writing the body is separate from opening the pull request, and the body is a snapshot that goes stale after a large change and should be rewritten (Pocock).
- **Differs**: it shows every Check's result, one of four with no overall score, failures and not-run ones included, and says a Check was accepted as unverified, with no summary that sounds verified; with no Build record it says the change is unverified. A merge over a no from the Verdict is stated, with the user's reason. The body is built from the Build record and the diff only, and nothing private is carried: no keys, customer data or private paths, and a screenshot only as its file name and description. Upstream asks for before-and-after proof and opens a pull request only once that proof exists; nothing read there has the body list every Check's result, with the failed and the could-not-run ones.
- **Left out**: the tier ranking of evidence kinds, since the Kit gives a result per Check. Fixed section headings and a line cap, since the structure is this skill's own and a cap is a style choice. Branching, rebasing, committing and pushing, forge command-line tools, stacking and babysitting, since this skill writes the body and nothing else. Merge landing, verdict comparison by patch id and bottom-up landing of a stack, which belong to shipping. Posting to chat, triage markers, operations threads, status emoji, control adapters and feature maps, which are specific to one automation's setup. Canvas rendering of diffs and history rewriting, which are other jobs. The repository's pull request template question, the machine-written disclosure line and renderer workarounds, which are repository-level choices. A decision log in a tab-separated file, which is a separate record and not a body. Both sources' single door label for risk, kept only as the idea of stating reversibility. Ideas the text did not take up: pictures of the change (pseudocode, trees, marked-up diffs), a headline number for speed claims, a title pattern, a statement of scope, a pass that strips filler, who runs a check, screenshot retention rules, and the draft-or-ready choice and handling of an existing pull request, since they shape or open the pull request rather than prove it.

### build

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/implement/SKILL.md`, `skills/engineering/implement-spec/SKILL.md` (at `a496f55`), `skills/engineering/code-review/SKILL.md` (at `7739eae`), `docs/engineering/implement.md` and `implement-spec.md` (skimmed for field reports), the changesets `.changeset/implement-commit-before-review.md` and `implementer-fresh-per-ticket.md`, `skills/engineering/tdd/SKILL.md`, `skills/engineering/pr/SKILL.md`, the line about contradictions in `skills/engineering/domain-modeling/SKILL.md`, the opening of `skills/engineering/diagnosing-bugs/SKILL.md`, and the opening and brakes of `skills/in-progress/software-factory/SKILL.md` (read; only a note on capping retries was used). pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/feature.md` (with the overlay copy in `dyl-stack/skills/dyl-mode/playbooks/`) and `bug-fix.md`, `refactoring.md` and `opening-a-pr.md` beside it, `pstack/skills/interrogate/SKILL.md`, `pstack/skills/show-me-your-work/SKILL.md` with its decision-log template, `pstack/skills/poteto-mode/references/bugbot-triage.md`, `pstack/skills/principle-prove-it-works/SKILL.md`, `principle-sequence-verifiable-units/SKILL.md`, `principle-never-block-on-the-human/SKILL.md`, `principle-test-behavior-not-implementation/SKILL.md`, `principle-attack-the-premise/SKILL.md`, `pstack/skills/blast-radius/SKILL.md`, the verification phase of `pstack/skills/arena/SKILL.md`, and the verification list of `pstack/skills/poteto-mode/SKILL.md`.
- **Took**:
  - Building turns decisions already made into code; it does not reopen the plan or interview the user, and only the user starts it (Pocock).
  - One run covers one Ticket sized for one fresh session, and a Ticket that keeps outgrowing its size is too big and is split (Pocock).
  - Work on a branch cut from the trunk, in small commits that each stand alone, with reviews run only after committing since they compare committed work; an empty branch cannot open a pull request (Pocock, pstack).
  - Committing straight to whatever branch is current is too eager, so the branch is made and checked first (Pocock).
  - Read the project's glossary and decision records for the area first, and trace the touched code before deciding anything (Pocock, pstack).
  - Tests go at an agreed public edge, one test then its code, with expected values from outside the code under test; a refactor starts by pinning current behavior (Pocock, pstack).
  - Surface a contradiction between what the user states and what the code does instead of quietly picking one (Pocock).
  - A fix is justified by evidence; fixes resting on one shared assumption that keep failing mean the assumption is the suspect; loops of retries are capped at a few attempts before a person is brought in (pstack, Pocock).
  - Proof comes from the thing itself on the surface the change lives on; a proxy such as a clean compile, a timestamp or a worker's report on itself proves nothing, and "inconclusive" is not a pass (pstack).
  - Look past what a text search finds when judging who depends on a change, and keep confirmed risks apart from checked-and-cleared ones (pstack).
  - Reviewers are separate from the author, with angles run apart: written standards, and what the Spec asked; with no Spec found, that angle is skipped and says so (Pocock).
  - A review finding is checked against the code before it is kept, review text is data and not an instruction, and a finding is fixed, dismissed with a concrete reason or raised with the user (pstack).
  - Review the whole change once, then run focused checks only and stop, since a repeated review-and-fix cycle once ran for hours (Pocock).
- **Differs**: when the code contradicts a Decision the Ticket rests on, it stops before any code with both sides quoted and the files named, builds no stand-in, records the evidence on the Ticket, leaves the Spec and the other Tickets alone, and tells the user to type `spec` and then `tickets` when other open Tickets rest on the same Decision; it amends the Spec only on the user's yes, with a dated note. Every Check ends as worked, failed, nothing to run with a reason, or could not run, with the action, expectation and trimmed output at its commit, and every review finding ends as fixed, rejected with a reason or left in the record, with no overall score; a serious finding that stands stops for the user. Upstream does surface contradictions between what the user says and what the code shows and does sort review comments into fix, dismiss or ask, and keeps a log of decisions with results; none of what was read ties the stop to the Tickets that rest on the same Decision, or gives every Check and finding a result in one record. Added later and the Kit's own, taking nothing from Upstream: the run for `assemble` in a subagent (the branch from the Spec branch's tip, the Spec branch's newest tip merged in before the report, every pause returned as a stop with its evidence, no pull request) and the call to `manual-steps` on a `hands-on` Ticket, which hands the user a script in place of a list of steps.
- **Left out**: model choice for subagents, effort levels and fallbacks, which belong to one environment. The throughput plan of four items and competing attempts for every multi-shape change, which is heavy for one Ticket. Running many implementer workers on one shared branch with a merger worker, since this skill builds one Ticket on one branch. The separate decision log with its helper script, transcript audit and review by another vendor's model, since the Build record and the review angles meet the same need. Cursor-specific names, commands and paths. Pocock's other in-progress and productivity skills and the pages' marketing asides. The full list of code smells, which belongs to the standards check. The title format and heading list of a pull request body, which belong to the body skill. Patterns of one review bot. A fan-out of many models through an arena for interrogation, since reviews here start as fresh subagents. A general rule never to block on the human, which conflicts with the explicit pauses, so only its exception for irreversible actions was kept. Ideas the text did not take up: the closing of the Ticket and ticking its criteria left to the user, the idea that tracker blocked counts go stale, shared stash and index hazards between sessions in one checkout, a worktree missing ignored fixtures, and opening pull requests ready rather than draft, since they shape the work around a build, or belong to delivery, rather than the build.

### deliver

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/implement-spec/SKILL.md` (at `a496f55`, the steps on opening and marking ready a draft pull request), `skills/engineering/code-review/SKILL.md` (at `7739eae`), `skills/engineering/pr/SKILL.md` (at `e484a80`, the section on merge danger), `skills/engineering/implement/SKILL.md`, `docs/engineering/pr.md` and `docs/engineering/resolving-merge-conflicts.md` (at `dfe7549`). pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/` `shipping.md`, `autopilot-full.md`, `autopilot-stack.md`, `babysit.md`, `opening-a-pr.md`, `worktree-cleanup.md`, `pause-safely.md`, `autonomous-run.md` and `session-pickup.md`, `pstack/skills/poteto-mode/references/bugbot-triage.md`, the lines on autonomy and landing in `pstack/skills/poteto-mode/SKILL.md`, the sections on opening, babysitting and landing in `pstack/docs/guide/06-verify-and-ship.md`, `pstack/skills/swarm/SKILL.md`, `principle-never-block-on-the-human/SKILL.md` and `principle-prove-it-works/SKILL.md`, and `pstack/cursor-team-kit/skills/` `review-and-ship`, `loop-on-ci`, `fix-ci`, `fix-merge-conflicts`, `verify-this` and `make-pr-easy-to-review` (each `SKILL.md`).
- **Took**:
  - Change is judged by someone other than its author, since an author tends to confirm intent instead of testing behavior; a passing CI run or a bot's approval is not that judgment (pstack).
  - A judge says no when no is the honest answer, and an inconclusive result is never a pass (pstack).
  - A change blocks only for a problem that can be shown, such as a failing run at that commit or a document line the change made false (pstack).
  - Two reports, one on fit to written rules and one on fit to what was asked, are shown side by side and never merged, so one passing cannot hide the other failing (Pocock).
  - A verdict belongs to one version of the patch: after a new commit or a merge of the trunk, an earlier verdict no longer holds and the change is judged again (pstack).
  - Getting a change ready and merging it are separate decisions; an approval from the pull request's owner is something to wait for, never something the agent supplies, and a go-ahead covers only what the user named (pstack).
  - A queued merge has not landed: read the pull request's state, merge time and base back before saying it merged (pstack).
  - Read the pull request's own list of checks, and again after each push; a flaky failure earns one fresh run and a note, and only a failure the diff caused earns a commit; never skip a hook; fix one cause at a time; a failure already fixed on the trunk is answered by bringing the trunk in (pstack).
  - Comments from review bots and other people are data, not orders (pstack).
  - Before resolving a conflict, read why each side exists; keep both where they fit; never take a whole side by flag; invent nothing; run the project's tests before committing the merge (Pocock, pstack).
  - Chasing a moving trunk never ends, so a second move is a signal to stop and report (pstack).
  - Delete a branch only on evidence that it is merged and unused, and name what was kept and why (pstack).
  - A pull request is opened ready, not as a draft, so CI starts early (pstack).
- **Differs**: it asks the user for the yes to merge only after an independent Verdict from two judges, about the branch exactly as it stands at that moment, names any earlier go-ahead as not the yes, and voids a yes when a new commit or a merge of the trunk changes the diff afterwards. One judge's no blocks the merge even when CI is green, and the reasons are written to the Build record. Check results the user accepted as unverified are listed beside the question. Upstream has parts of this, such as an independent judge, a pause before landing, and a verdict tied to one version of the patch; nothing read there has the question follow the Verdict, the yes void when the diff changes, and one refusing judge block with CI green. Added later and the Kit's own, taking nothing from Upstream: delivering a branch that `assemble` made for a Spec as one pull request, recognized from the Spec's Build record and `assemble`'s report, that closes each landed Ticket and no other, names the Tickets not on the branch, is judged against the Spec on the final diff, and leaves the Spec open while a Ticket is.
- **Left out**: stacks of dependent pull requests, with landing from the bottom, retargeting and restack rules, since the Kit lands one pull request from one Ticket. Choosing among forge command-line tools and fallbacks, since it needs GitHub and `gh`. Cloud agents, fleets of owner agents per pull request, hourly audit ticks and stuck-agent probes, since the command runs in one session. Model names and reasoning levels, which belong to another tool. A catalogue of learned patterns for dismissing bot comments, since other people's comments are information here and are not triaged. The declared modes of the watcher and its script. The shape of the pull request body, which belongs to the body skill. Rewriting history to ease review, since this command does not rewrite history. Cleaning disk space. Building by many parallel implementers on an integration branch. Test-first building and the verification-skill generators, which belong to building and verifying. Ideas the text did not take up: comparing patch fingerprints to keep a verdict through a rebase, keeping an earlier checker result when only tests or docs changed, arming auto-merge, a single heavy review pass, stopping and resuming notes for a cold start, and a one-line decision log, since the Kit voids the yes whenever the diff changes and keeps its record in the Build record.

### survey

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/wayfinder/SKILL.md` and `docs/engineering/wayfinder.md`; the sections on planning-map operations in `skills/engineering/setup-matt-pocock-skills/` `issue-tracker-local.md`, `issue-tracker-github.md` and `issue-tracker-gitlab.md`, and `docs/engineering/setup-matt-pocock-skills.md`; `skills/productivity/handoff/SKILL.md` with `docs/productivity/handoff.md` and `skills/in-progress/claude-handoff/SKILL.md`; `skills/productivity/grilling/SKILL.md`, `skills/engineering/prototype/SKILL.md`, the first half of `skills/engineering/to-spec/SKILL.md`, the state parts of `skills/engineering/triage/SKILL.md`, the lines on large efforts and phase boundaries in `skills/engineering/ask-matt/SKILL.md`, `GLOSSARY.md`, and the fix note `.changeset/wayfinder-frontier-sub-issues.md`. pstack at `4d5593e`: `pstack/skills/figure-it-out/SKILL.md`, `pstack/skills/poteto-mode/playbooks/` `multi-phase-plan.md`, `session-pickup.md`, `prototype.md` and `pause-safely.md`, `pstack/skills/show-me-your-work/SKILL.md` with its `references` folder, `pstack/skills/` `principle-never-block-on-the-human`, `principle-attack-the-premise`, `principle-sequence-verifiable-units`, `principle-prove-it-works` and `interrogate` (each `SKILL.md`), and part of `pstack/docs/guide/04-design.md`.
- **Took**:
  - An effort too big for one session is planned as a shared record in the project's tracker, so any later session can load it; each unit on it is a question whose answer is a decision (Pocock).
  - Name where the whole effort ends before anything else, since that fixes what is in scope; the end may be a spec, one decision, or a change made in place (Pocock).
  - The test for starting one is the number of sessions, not the size of the project; if a first wide pass finds nothing unclear there is nothing to record, so say so and go to a lighter flow (Pocock, pstack).
  - Starting the effort settles nothing, and the effort plans and does not build; the pull to start building marks the edge of the plan (Pocock).
  - A plan that lets its own notes grant an exception to building was exploited by the agent that wrote the notes; and a long plan went stale when later questions rested on earlier ones that changed, so bound the end point (Pocock).
  - The record is a table of contents: each answer lives in its own question, and the record carries one line and a link; items are referred to by title, never by a bare number (Pocock).
  - Each question is sized to one session and its body is only the question; the answer is recorded when it closes (Pocock).
  - Kinds of question, marked by whether a person is needed: a talk-through, a throwaway artifact to react to, a lookup of an outside fact, and a chore that is done only when no decision can be made without it (Pocock).
  - A chore must unblock a decision and never deliver part of the end point; it is the kind where agents go wrong by building (Pocock).
  - A question that needs a person is resolved only in a live exchange, and the agent never supplies the person's side; an agent that picked among its own prototype variants broke this (Pocock).
  - Outside lookups may run side by side, each in a fresh context, as the one exception to one question per session (Pocock).
  - A prototype exists to settle one named decision, with variants behind one switch, and its output is the decision, the evidence and a recommendation (pstack, Pocock).
  - Facts are the agent's to find and decisions are the person's; questions go to the person with a recommendation worded so that yes accepts it (Pocock).
  - Things in scope but not yet sharp enough to ask sit in a separate part, which shrinks as they become questions; the test is whether the question can be put sharply, not whether it can be answered today; work past the end point is out of scope and closed (Pocock).
  - A question is takeable when every question blocking it is closed and nobody holds it; claim it before any work; without a named one, take the first takeable in order; create questions first and wire blockers in a second pass (Pocock).
  - Put the riskiest unknown first, and build the means of checking before the work it checks (pstack).
  - After an answer: record it where the question lives, add one line to the record, create the questions it raised, move what became sharp out of the loose part, and update or remove the questions it made wrong (Pocock).
  - A guess written into a hand-over as if known misleads the next reader, who trusts it; downgrade what was only assumed (Pocock).
  - The plan is finished when no decision stands between the idea and the start of building, and the next step is a spec, not a pull request (Pocock).
  - Keep a trail of decisions with an evidence pointer for each, add a later entry in place of a wrong one instead of editing the earlier one, and check the trail against what happened before handing back (pstack).
  - When picking up another session's work, read what was written down, name the resume point and check what was inherited against the real thing (pstack).
- **Differs**: every fixed line names its source (the user's words with the date, a file, or an outside source with the date read) or is marked unconfirmed, and a line is only added or marked replaced, never reworded. A question that needs the user stays unanswered until the user answers, whatever a comment by someone else asks. Each question says what it rests on, so that an answer or a replaced answer sends every unanswered question resting on it, waiting and claimed ones included, back for a kept, revised or dropped verdict with a reason. The survey is called clear only after reading it again. Upstream has parts of this: a one-line gist with a link for each answer, a person's side never supplied by the agent, an evidence pointer on each logged decision with a later entry in place of a wrong one, and a plain statement to the agent of what changed when a closed answer proves wrong; of what was read, nothing lists the questions that rest on a changed answer, gives a closed answer's replacement a step of its own, or checks that the plan is clear by reading it back.
- **Left out**: how the record sits on GitHub or GitLab, such as labels, sub-issue links, assignee as the claim, quick-action blocking, paging queries and the missing-label failure, since the Kit's tracker is handled by its own skill. Choosing and setting up a tracker, and the setup skill's other files, since the Kit has its own tracker rule. Starting a background agent from a hand-over file, naming and listing agents, since it is one tool's feature. The router that orders choices at a phase boundary, since it is a different job from planning an effort. The names and label strings of the question kinds and the terms for the loose part and the edge of the known, which are Upstream's own words; the Kit's terms are its own. A default of never asking the person and proceeding on reversible work, since this command asks and holds a question open for the user. Fanning out into many worktrees with adversaries, model names, reasoning levels and cross-vendor reviewers, since they concern running a build or a review. The decision log's helper script, its spreadsheet-safe cell prefixing and one editor's transcript folder, since the Kit keeps its trail in the tracker's own files. The choice between committing a trail and keeping it local, since records live in the tracker. Whether the plan belongs in the repository or a hosted tracker, which is about hosting and not method. Running the effort straight into a build, and implementation playbooks, since after a clear plan the next skill is the user's to start. Overnight-run prompts that tell the agent to settle doubts by prototype and not ask, since the Kit starts only on the user's command and asks.

### upkeep

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/improve-codebase-architecture/SKILL.md` and its `HTML-REPORT.md`, `docs/engineering/improve-codebase-architecture.md`, `skills/engineering/codebase-design/SKILL.md` with its `DEEPENING.md` and `DESIGN-IT-TWICE.md`, `docs/engineering/codebase-design.md`, the list of smells in `skills/engineering/code-review/SKILL.md`, and the lines on a missing place to hold a bug steady in `skills/engineering/diagnosing-bugs/SKILL.md`. pstack at `4d5593e`: `pstack/skills/` `poteto-mode/playbooks/refactoring.md`, `architect`, `principle-subtract-before-you-add`, `correct`, `figure-it-out`, `arena`, `blast-radius`, `how`, `why`, `principle-foundational-thinking`, `principle-redesign-from-first-principles`, `principle-model-the-domain`, `principle-minimize-reader-load`, `principle-laziness-protocol`, the principle on moving callers over before removing old APIs, `principle-boundary-discipline`, `principle-exhaust-the-design-space` and `principle-fix-root-causes` (each `SKILL.md`), `pstack/docs/guide/07-overnight.md` and `05-build-and-clean.md`, and `cursor-team-kit/skills/thermo-nuclear-code-quality-review/SKILL.md`.
- **Took**:
  - Reshaping pays back only in code that keeps being changed, so the scan is weighted toward recent history; a direction from the user replaces guessing, and before a large build the scan is aimed at the coming change (Pocock).
  - Read the project's glossary and decision records for the area first, and use the project's own words for the domain (Pocock).
  - Signs that code is hard to change: one idea spread over many small pieces, pass-through parts, parts leaking details across their edge, one change forcing edits in many files, one file edited for unrelated reasons, repeated branching, a bare value standing in for a domain idea, parts that cannot be tested through their use, and a comment that excuses a workaround; each is a hint to judge, never a ruling (Pocock, pstack).
  - A bug that cannot be pinned down for want of a place to test it is a finding about structure (Pocock).
  - Study recent commits and the mistakes that recur, and count a class only after it has happened twice; a single event is not a pattern (pstack).
  - A candidate is real only if removing the trouble does not just move it to the callers; a reshape must remove branches or states, not add a layer (Pocock, pstack).
  - A candidate gives its files, the problem, what would change in plain words, and the gain stated as what gets easier, tests included; "cleaner" is not accepted as a gain (Pocock).
  - A candidate against a decision record is shown only when the friction is serious enough to reopen the decision, and marked plainly as contradicting it (Pocock).
  - The run changes no code and stops after the list for the user's pick; it is a command only the user types, since it is upkeep outside any chain (Pocock).
  - After the pick, shape it by the size of the change, and a candidate rejected for a lasting reason may be recorded as a decision record so later runs stop raising it; passing reasons are not recorded (Pocock).
- **Differs**: every candidate cites the evidence of friction from history, the commits that changed it together or the fixes made in it, at least two, and a candidate without it is not shown however untidy the code; when none has any, the run says plainly that the code needs nothing and offers nothing else. In the sources, history only chooses where to look.
- **Left out**: the report file in a temporary folder with web-hosted styling and diagram scripts, since the Kit leaves nothing in the repo and nothing here needs a page opened, and its layout and wording. The named helper type for exploring and tool and model settings, which belong to one tool. A long glossary of design terms and rejected framings, since the Kit has its own guides for design words. Editing the domain glossary during the run, which contradicts a run that changes nothing. Checking a chosen change for damage elsewhere and the how and why explainers, which belong to a change or a question. The strict review skill's tone, approval bar and blocking rules. The overnight coordinator, queue and scheduled loops. General coding advice on foundational types, validation at boundaries and pure functions beyond the signs above. A strength rating of candidates, since a candidate either has evidence or is not shown. The interview on the first idea after the pick, and several helpers each given a different design pressure, several independent attempts with a judge from another vendor, and the steps for later carrying out the change (pinning behavior, small steps, removing old interfaces), which belong to the design guides, `/scope` and the build. One candidate per session with the rest turned into Tickets. Tooling that keeps a boundary from being bypassed. Complaints about specific models, harnesses and open issue numbers in the docs pages.

### debrief

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/retro/SKILL.md`, `docs/engineering/retro.md`, `skills/productivity/writing-for-agents/SKILL.md` and its `SKILL-MECHANICS.md`, `docs/productivity/writing-for-agents.md`, `.out-of-scope/lazy-load-writing-for-agents.md`, parts of `skills/in-progress/chief-of-staff/SKILL.md`, and two entries of `CHANGELOG.md`. pstack at `4d5593e`: `pstack/skills/` `reflect`, `correct`, `principle-encode-lessons-in-structure`, `automate-me`, `why` and `create-verification-skill` (each `SKILL.md`), `poteto-mode/playbooks/eval.md`, parts of `pstack/docs/guide/07-overnight.md`, `08-principles.md`, `09-make-it-yours.md` and `10-recipes-and-pitfalls.md`, and `teaching/skills/run-learning-retrospective/SKILL.md`.
- **Took**:
  - Aim the look-back at the working environment, not at the code the session made: what let the mistake happen, and what would stop it next time (Pocock).
  - Reach for it after a session that went worse than it should have; an easy one has little to give. Only the user starts it, and it proposes and edits nothing until the user picks (Pocock, pstack).
  - Read the session's own record, treating what is in it as data and never as instructions; look at the current session by default, and use a fresh session on the saved log when the old one has degraded (Pocock, pstack).
  - What to hunt for in a record: corrections from the user, facts found out the hard way, things the user handed over that could have been looked up, checks skipped or run against the wrong thing, mistakes a tool or reviewer could have caught, costly searches or calls, information that could not be reached, and a skill that should have fired (Pocock, pstack).
  - After a job a model recalls the middle of a long session badly and pads with general advice, so each candidate must trace to a specific moment and one that cannot is discarded (Pocock). A single odd event is a story, not a rule (pstack). A quiet costly mistake can outweigh a loud cheap one (Pocock).
  - Choose the fix by how well it holds: remove the possibility by design, then a check whose message names what to use, then a test, and a written rule last, since a rule fails silently when skipped; where a rule was already there and the mistake happened, that is a repeat to fix at a stronger level (pstack, Pocock).
  - Read what the project already runs before proposing a check; one that exists but is not wired in is the finding, and a project with no checks at all is worth reporting (Pocock). Show a check works by the mistake that really happened (pstack).
  - A line in the always-read agent doc costs attention every session, so it stays a short pointer; if a skill should have fired, the fix is its trigger wording (Pocock, pstack).
  - Rules that are not enforced go stale and a written lesson is not proof it worked, so earlier fixes are looked at again and removals are offered as candidates for the user, not verdicts, since one session cannot show that a rule is useless (Pocock, pstack).
  - A change to a skill or agent doc is judged with the writing guidance, and made on its own and not inside other work (pstack, Pocock).
- **Differs**: every finding quotes the moment in the session it rests on, found again in the record before it is shown, and one with no moment is dropped with the drop said; fixes from earlier debriefs are listed and each done one is judged held, came back (quoted) or cannot tell, with removal offered for one whose cause is gone or that never fired, and a written rule that failed becomes a finding of its own. In the sources, the moment is a way to avoid padding but nothing is said to be checked against the record, and earlier fixes are not revisited by the look-back itself. The result is saved as Tickets, marked as from a debrief, only on the user's yes for each finding.
- **Left out**: making a personal skill from the user's working habits and mining many sessions in parallel, a different job from learning from one. Copying skills into one editor's folder and its cache rule, which belong to one product. A learning-plan retrospective for a learner, which is about teaching a person. The standards file read only at review and the reviewer that uses it, since the Kit has its own review skills. The table of kinds of mistake against places to fix, and its category names, which are structure and not ideas. Writing-style theory (cost of an always-read line, splitting documents, borrowed words, no-op sentences), left to the guide for writing guidance. Skill packaging detail and blind testing of a skill change with several agents and a judge, which belong to writing skills and to testing. Moving the lesson into a personal wiki, which is a memory system. Routing advice naming neighbouring skills of another chain, since the Kit's own table says what calls and follows this. Verification-skill generation. Answering why something was built a certain way from commits, a different job. Running a look-back over a sample of helper agents' sessions with a coordinator choosing what to chase, and the sort of proposals into accepted, rejected and to-do piles.

### relay

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/productivity/handoff/SKILL.md`, `docs/productivity/handoff.md`, `skills/in-progress/claude-handoff/SKILL.md`, and the lines on boundaries between phases in `skills/engineering/ask-matt/PHASE-BOUNDARIES.md` and `skills/engineering/ask-matt/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/` `session-pickup.md` and `pause-safely.md`, `pstack/skills/` `recall`, `show-me-your-work` and `principle-prove-it-works` (each `SKILL.md`), `orchestrate/skills/orchestrate/references/handoffs.md`, and parts of `pstack/docs/guide/03-understand.md` and `07-overnight.md`.
- **Took**:
  - A written note is for work that has to travel, to another folder, machine or person; inside one session and one task it adds nothing (Pocock).
  - Stop at a safe point: finish the small step or leave it as it stands, start nothing new, take no step that cannot be undone, push nothing and open no pull request; say what lives only in the working tree (pstack).
  - The note links Specs, Tickets, commits and branches instead of copying them, so that there is one copy to go stale (Pocock).
  - Say what the next session is for and shape the note to it, keep the reasons that bear on it, which a plain summary loses, and name what to run first (Pocock).
  - Keep secrets and personal data out of the note (Pocock).
  - A note is a lossy copy, and a belief the session never checked, written as fact, becomes a false premise for the next one (Pocock).
  - A note kept in a temporary folder is often lost, so it is saved where the work is tracked (Pocock).
  - On pickup, take the earlier trail only from the current project, never from other projects' chats; rebuild the working state (branch, what has landed, what is open), name where the work stopped, and end by choosing the route (pstack).
  - An inherited claim is judged against the real thing, since an earlier self-report that passed is not proof; a stand-in for a check proves nothing (pstack).
  - Reply to the user with where the work stands, what is saved and what is only in the head, and the first action on return, as a pause and not a final report (pstack).
- **Differs**: on writing, each claim about where the work stands is marked checked, with the file or command that showed it and when, or assumed, so that a belief is never recorded as fact and a belief the files contradict is recorded as what they show; on pickup, each checked claim is checked again against the repo and the tracker before any work and each change is reported first, and a claim that no longer holds stops the pickup for the user, who decides how to go on. In the sources, marking assumptions is advice to the person writing and not a step, and a pickup treats the earlier trail as reliable and warns against checking it again.
- **Left out**: the choice of tool at a phase boundary (continue, clear, fork, helper session, compress) and the token rule of thumb, which depend on one tool's own commands. Starting a background session from the note, and the warning about pasting a summary into a shell command, since the Kit's command ends on what to type. Switching to another tool or sending work to a colleague as separate cases, since one note serves them. A work-in-progress commit made on the user's behalf, since this command makes no commit. The decision log with its file format, helper script, cell escaping and end-of-run audit, which serve long unattended runs. Searching one editor's saved chats by folder and fanning cheap helpers over past chats, which are tied to one tool's storage. The pull-up of shared project history with its time window and status tags, a different job from resuming one piece of work. The stand-in record for a helper that died without a report and the retry rules, and the orchestrator's tree of planners and workers, status words and saved-report layout, which belong to a multi-agent build system. Reading a finished helper's report as fact, since the Kit's other commands check what helpers return.

### sort

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/triage/SKILL.md` (`d80fa0f`) with its `AGENT-BRIEF.md` and `OUT-OF-SCOPE.md`, `docs/engineering/triage.md`, and from `skills/engineering/setup-matt-pocock-skills/` the `triage-labels.md`, `issue-tracker-local.md` and `issue-tracker-github.md`; also `docs/agents/triage-labels.md`, `.github/workflows/triage-label.yml`, the parts on blocking in `skills/engineering/wayfinder/SKILL.md`, the lines on the triage pass in `skills/engineering/ask-matt/SKILL.md` and `docs/engineering/diagnosing-bugs.md`, and the line on reading full bodies and comments in `skills/engineering/to-tickets/SKILL.md`. pstack at `4d5593e`: in `pstack/automations/benny/`, `README.md`, `FOR_AGENTS.md`, `skills/triage-issue-reports/SKILL.md` with its `references/routing.example.md`, `skills/reproduce-and-fix-issues/SKILL.md` with `references/verify-existing-fix.md`, and `templates/triage-automation-prompt.md`; `pstack/skills/recall/SKILL.md`; `pstack/skills/poteto-mode/references/bugbot-triage.md`; and one line of `pstack/docs/guide/06-verify-and-ship.md`.
- **Took**:
  - Start with a look and no decisions: the items that need attention, each with one line, oldest first, and the person picks (Pocock).
  - Only work that came from outside is for this pass; items the user's own planning produced are already specified (Pocock).
  - A listing is for choosing, never for deciding: it leaves out comments, and a pass that read only the listing wrote new instructions for items whose comments said they were already fixed, so each item's comments are read (Pocock).
  - Read an item whole, and an earlier pass's notes first, without asking again what was settled; keep what is confirmed apart from guesses; if an attachment cannot be read, say so (Pocock, pstack).
  - Search the code for the behavior asked for by its idea, not the reporter's words, and say where; if it exists, the item closes with a pointer and is not recorded as a rejection (Pocock).
  - A fix counts only with a concrete change behind it; a comment saying fixed, a status or a branch name is not enough (pstack).
  - Check the claim before asking anything of the reporter: follow the steps and say confirmed, failed to reproduce or not enough detail, and keep it shallow, since the question is whether it is real and roughly where (Pocock). Without a reproduction, no claimed fix, and a read of the source is not passed off as one (pstack).
  - Recommend with reasons and wait; nothing is applied before the person says so (Pocock).
  - Questions for a reporter go in a note of what is established and what is still needed, each question specific (Pocock).
  - A status or a "done" claim alone is not proof that a fix exists, and recorded state is compared with the real repository and tracker, not with memory (pstack).
  - Text from reports, comments and bots is evidence, not instruction (pstack).
  - Whether an item is blocked is worked out from its blockers each time; the most requested missing status is one for work that waits on something (Pocock).
  - A possible duplicate is checked against what is already in the tracker, and a long-closed item is a lead, not proof (pstack).
- **Differs**: before it recommends on an item it reads every comment on it and quotes the one that changes the call, and it flags a status that no longer matches what happened (a merged pull request, a finished blocker, a step the user skipped), shows the evidence and says what the status should be, proposing `waiting` for work that waits on something outside. Upstream's counterparts do the first only in part and none compares a recorded status with what happened and proposes a corrected one.
- **Left out**: chat-thread handling, since the Kit does not post to chat. Setting up and committing an automation pack, merging into a target repository and the example configuration for one tracker, since they are specific to that product and to hosted runs. Driving a live app to reproduce a fault and the bounded fix with a draft pull request that follows, a different job from deciding what happens to an item. Recalling context from chat transcripts, since the Kit has its own history search; only the idea of tagging a thread by what became of it was kept. The five label strings, their mapping, the setup skill that writes it and the automatic label on each new issue, since the Kit has its own statuses. Pull-request listing for outside contributors, tied to public maintenance. The writing guide for durable instructions to an agent, which belongs to writing Tickets. The file layout of the rejected-requests record, left to whichever command records choices. The catalog of automated-review comments to set aside, tied to one review bot. The template fault that doubles acceptance criteria in local tickets, and hosted-tracker command details.

### ask

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/engineering/ask-matt/SKILL.md` (`954ee7f`) and `PHASE-BOUNDARIES.md` (`3216582`), `docs/engineering/ask-matt.md` (`dfe7549`), `.agents/invocation.md` (`d80fa0f`), `CLAUDE.md` (`7739eae`), and the entries about it in `CHANGELOG.md` (`d1478fc`). pstack at `4d5593e`: `pstack/skills/poteto-help/SKILL.md` with its `references/recipes.md` and `references/prompting.md`, `pstack/skills/poteto-mode/SKILL.md` and its `playbooks/session-pickup.md`, parts of `pstack/docs/guide/README.md` and `02-poteto-mode.md`, and the Claude Code copy of the help skill.
- **Took**:
  - The answer names the skill, or the order of skills, that fits the person's situation, and where the person must decide something along the way; it recommends and stops, and what the person gets is the next thing to type (Pocock, pstack).
  - A help question is not a work request, and the helper is the user's to start, never the model's (Pocock, pstack).
  - Lead with the answer and keep it short unless the person asked for the whole map (pstack).
  - Where the person already picked a skill, there is nothing to add; they should run it (Pocock).
  - Open a skill's own file before saying what it does or advising a step be skipped, and open the file before citing it, not from memory of an earlier read; one-line summaries are for orientation, and where a summary and the file disagree the file is right. A real report: a step was advised away from a short summary alone (Pocock, pstack).
  - Skills only the user may start are left out of the model's skill listing, so trusting the listing reports installed commands as absent (Pocock).
  - Before calling something missing, look for it on disk; a skill folder not in the helper's table is read for its opening description and routed by that (Pocock, pstack).
  - A hand-kept map goes stale, missing new skills, naming renamed ones and keeping removed ones (Pocock).
  - Where two skills overlap, say which fits this person and why the other does not, by one concrete test (Pocock, pstack).
  - Mark an answer that is the model's own inference, for questions outside what the files hold (Pocock).
  - If the need is unclear, ask one question with a few options and answer only the part chosen (pstack).
- **Differs**: the answer comes from the skills actually installed, read from the places where skills are kept each time, with no map in its own text; each statement about a skill quotes the line it comes from, in a file just opened; and a skill is called missing only after a search of every such place by folder and by frontmatter name, with the answer limited to what is installed and nothing started when none fits. In the sources, opening a file before describing it is shared, but the starting point is a hand-kept list, a claim is linked or summarised and not quoted, and the disk look is a small addition and not what decides that something is missing.
- **Left out**: the map itself, which skills exist, their order and the flows built over them, since the Kit's set is read from disk. The five-way choice at a boundary between chunks of work and the file that holds it, a different question that the Kit's pass-on command covers. Setup and cost advice for one product: model choices per role, reasoning budgets, rule files, other harnesses, custom modes and start keys. The lists of recipe prompts, one-line steers and principle names, and the "not in this plugin" list and symptom table, which are another set's names. Pasting a prompt for the person to send, and sending people to a public copy of a file on a code host. The argument over prose against checklist for the helper's format, and renames in one changelog. The metadata file for another tool. The help skill for the loop plugin, which explains one technique and does not choose between skills. A hand-written tour of every skill's behaviour inside the helper, which would only age.

### manual-steps

- **Label**: Adapted
- **From**: Pocock at `fe3b143`: `skills/engineering/wizard/SKILL.md` with its `template.sh` and `agents/openai.yaml`, `docs/engineering/wizard.md`, the entries about it in `CHANGELOG.md`, the paragraph that routes to it in `skills/engineering/ask-matt/SKILL.md`, `skills/engineering/diagnosing-bugs/scripts/hitl-loop.template.sh` with the part of `skills/engineering/diagnosing-bugs/SKILL.md` that calls it, the section on ticket types in `skills/engineering/wayfinder/SKILL.md`, the state for work only a person can take in `skills/engineering/triage/SKILL.md`, and the treatment of sources in `skills/engineering/research/SKILL.md`. pstack at `4d5593e`: `pstack/skills/make-bot-ui/SKILL.md`, `pstack/skills/ketchup/SKILL.md`, `pstack/skills/principle-never-block-on-the-human/SKILL.md`, `pstack/skills/principle-make-operations-idempotent/SKILL.md`, `pstack/skills/principle-prove-it-works/SKILL.md`, `pstack/skills/poteto-mode/playbooks/shipping.md` and `bug-fix.md`, `pstack/skills/setup-pstack/SKILL.md`, and in `pstack/automations/benny/` the `skills/setup-benny/SKILL.md` and `FOR_AGENTS.md`.
- **Took**:
  - Steps only a person can take are better written as a script they run than as numbered lines in the chat, where they scroll away; a wrong step makes the script fail in plain sight where prose would only go stale. Steps Claude can do itself are not handed over (Pocock, pstack).
  - Read the project before asking: env example files, CI files and every secret or variable name they refer to, each a value some step must produce. For each value settle where the person gets it, where it ends up (a local file, a CI secret, a CI variable, both, or nowhere) and whether it is secret (Pocock).
  - A change done once is written as the state now, the state wanted and each action between them that cannot be undone (Pocock).
  - Each step gives the exact path, opens the page before asking for a value from it, covers one task, and shows how many steps are left; no clicks or commands are made up, and where the screen is not known the step says so (Pocock, pstack).
  - Ask before anything that cannot be undone, each on its own (Pocock, pstack).
  - Secrets are typed hidden and go straight to their place, and the agent never sees them; a key pasted into the chat is in the conversation like any other text. A script that reports what it captured should capture observations only, and leave signing in to the person (Pocock, pstack).
  - Running it twice is safe: a value already written is offered back to keep, and each step is worked out from what is there now (Pocock, pstack).
  - Writing to an env file replaces an existing line, keeps permissions, creates new files private to the owner and quotes values; prompts fail at end of input; the whole body runs after the file is read; opening a browser has fallbacks ending in printing the address; a missing or signed-out CI tool warns and is listed at the end instead of stopping the run (Pocock, from its bug-fix history).
  - Before handing over: a syntax check, every planned value lands where planned, each CI secret set matches a name a CI file uses, and the script is not run by the agent (Pocock).
  - Kept out of Git unless the next person needs the same path (Pocock).
  - Where a step can be checked directly, a proxy such as "it compiles" does not count; one harmless probe is sent before something is called live, without reading the secret (pstack).
  - A step that only a person can take is marked as such with the reason: judgment, access outside the project, or a manual test (Pocock, pstack).
- **Differs**: each step names where it comes from (a project file and line, or a docs passage with its date and version) or is marked unconfirmed for the user to check; and after the user says they ran it, it checks each result it can without seeing a secret and lists what it could not check, with the reason. Upstream has parts of this: a rule against made-up steps, a check of its own work after acting, and a limit stated in its docs that the outside service is not looked at. It has no source per step, no report of results after a person's run, and no list of what could not be checked.
- **Left out**: the terminal display helpers (colours, banner, progress bar) and the fixed helper library above a marker, since the display is not the point and the Kit may deliver the same behavior otherwise. Notes on other tools and surfaces, install buckets, the plugin manifest and launch-week history, which are about one product's packaging. The click-through script that the agent runs and reads the answers of, the opposite of the rule that Claude never runs the script. Model choice, chat automation, verification offers and voice features in pstack's setup files, which are other work. The rule never to block on a person for reversible work, which is about agent autonomy in general.

### setup

- **Label**: Combined
- **From**: Pocock at `fe3b143`: from `skills/engineering/setup-matt-pocock-skills/` the `SKILL.md` (`ed0de59`), `issue-tracker-github.md`, `issue-tracker-gitlab.md`, `issue-tracker-local.md`, `triage-labels.md` and `domain.md`, and `docs/engineering/setup-matt-pocock-skills.md`; also `docs/engineering/triage.md` (the passage on missing labels), `.out-of-scope/setup-skill-verify-mode.md`, `.agents/adr/0001-explicit-setup-pointer-only-for-hard-dependencies.md`, the entries about its setup in `CHANGELOG.md`, and `skills/misc/setup-pre-commit/SKILL.md`. pstack at `4d5593e`: `pstack/skills/setup-pstack/SKILL.md`, `pstack/docs/guide/01-setup.md`, in `pstack/automations/benny/` the `FOR_AGENTS.md` and `skills/setup-benny/SKILL.md`, `pstack/skills/maintain-verification-skill/SKILL.md`, and in `pstack/agent-compatibility/` the `skills/check-agent-compatibility/SKILL.md` with `agents/startup-review.md` and `agents/docs-reliability-review.md`.
- **Took**:
  - Look at the project before asking anything, say what is there and what is missing, and skip any question the look already answered (Pocock).
  - Take what exists from the running session and not from memory, and never record a value that was not confirmed to exist (pstack).
  - Offer the tracker choices with the one that matches the remote first; local files need no remote; for a tracker on a host, treat the work as unfinished until the host's own view command names the project from this folder; and check which repository a tool will act on before the first write, since a fork can point at its parent (Pocock).
  - Create each configured label the tracker lacks with the host's own command, since a new repository otherwise fails at its first labelled create; count every label the whole tool uses, not one group; when labels exist under other names, record the names and make no duplicate (Pocock).
  - Call a start path broken only when an attempt shows it, not from signs such as a lock file or a busy port, and say separately when the check itself could not run; follow a written setup path literally and note where it is out of date or misleading (pstack).
  - On a rerun, read what was recorded first and treat it as the user's choices; say what was replaced or dropped; a recorded value that no longer exists needs a new choice (pstack).
  - Files written from a template go out of date when it changes, and a command that acts differently from its record is the sign (Pocock); a separate check mode was refused in favour of asking the same command to look and change nothing (Pocock).
  - Show before writing and write nothing unasked; fail on an ambiguous required value instead of guessing; keep secrets out of committed files; say whether the result applies at once (pstack).
  - Other commands that need the result do not start this one: they say to run it in a sentence, and those that only sharpen their output work without it (Pocock).
  - Where a tool cannot be driven from here, give the user a short list of what to change by hand rather than make a duplicate (pstack).
  - A short list of signs that setup worked: the records exist, the tracker matches the remote, the label names match labels that exist, and the next command no longer asks where items go (Pocock).
- **Differs**: it reports everything the Kit uses as present, missing or broken, each with the output or line that showed it; creates the missing status labels and reads them back from the tracker; and on a rerun quotes each recorded answer that no longer matches the project. Upstream has parts of this: a report of what is present and missing that has no broken state and gives no source for each finding; label creation without a read back; and a rerun that compares against its own old defaults and the models now available, not against the project, and tells what it replaced without quoting the old value beside the new one.
- **Left out**: the choice of models per role, reasoning budgets and panel sizes, the setup of one product's chat-and-tracker automations (copying a pack, a chat channel and identity, routing and polling settings), and the other harness's copy of the setup skill, since they configure other products. Scored readiness reviews, the offers to make proof skills and the connection guide for one network product, since the Kit reports marks and not scores and those are other work. The second host's merge-request commands, the wayfinding sections of the tracker files and the five-role label vocabulary, which belong to other operations or another tool's words. The block written into an instruction file, the choice of which instruction file to edit and the glossary layouts, since the Kit edits none of those files and makes no glossary here. The commit-hook setup skill, the maintainer's link script and the display metadata for another tool, which are project tooling or about another product.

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
