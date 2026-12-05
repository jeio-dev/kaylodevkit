# kaylodevkit

**Nothing is taken on trust.** The Kit is to be a set of Claude Code skills made around that idea:

- **For your work**: a requirement becomes a numbered check in the spec. The same check must hold in the ticket, in the running result and before an independent reviewer who gives a yes or no.
- **For the skills themselves**: one that Claude can pick by itself (a guide) must beat not having it, in written test situations kept under `scenarios/`, before it is released. Release notes name any exception.

That is what is different. The ideas borrowed along the way come from [Matt Pocock's skills](https://github.com/mattpocock/skills) and Lauren Tan's pstack, a folder of [cursor/plugins](https://github.com/cursor/plugins); no text is copied, and [SOURCES.md](SOURCES.md) is the record, skill by skill, of what was taken, what differs and what was left out.

The Kit is personal and unsupported: made for one person, public to be read. It is being built one skill at a time. **A skill exists once it is listed, by name, under one of the next seven headings**; while none is, there is nothing to install.

## Loop

When taking an idea to a merged change: settle what is wanted, write down what was agreed, cut it into tickets if it is too big for one build, then build each ticket and deliver it as a pull request. Skills here and under Around the loop are commands, which only the user starts, by typing their name; all others are guides.

- [assemble](pages/assemble.md): builds every Ticket of a Spec in one run, each in a fresh subagent following `build`'s steps, onto one branch for the Spec; after each landing it runs every landed Ticket's Checks again and reports any that passed alone and fail together, only landed Tickets count toward what can start next, and a Ticket that stops holds back just the Tickets resting on it; it ends by naming `deliver`.
- [build](pages/build.md): takes one Ticket, small Spec or description to a committed change on its own branch, tests the Spec against the code before writing any and stops with the evidence in front of you if it is wrong, gives every Check one of four results and every review finding an outcome, and ends by naming `deliver`.
- [deliver](pages/deliver.md): brings `main` in, waits for CI, gets a Verdict from fresh check-spec and check-reach runs, and asks to merge only afterwards, about the branch as it stands then; an earlier go-ahead is not taken as the yes, a changed diff voids it, and one refusing judge stops it even when CI is green.
- [scope](pages/scope.md): runs the understanding guides on an unsettled idea or a draft Spec, in order, and ends on a numbered recap in which each settled answer has its source or is marked unconfirmed, and each skipped guide has its reason.
- [spec](pages/spec.md): writes what was agreed as a Spec, each decision naming where it was agreed and the rest listed as open, shows it to you whole once, and saves it only on your yes; an agreed Spec is amended only on your yes, keeping every Check number.
- [survey](pages/survey.md): plans an effort too big for one session as a Survey of Questions answered one per session, each fixed line naming its source or marked unconfirmed, a decision that is yours waiting for your answer, every unanswered Question resting on a new or replaced answer judged again with a reason, and the Survey called clear only after it is read again.
- [tickets](pages/tickets.md): turns an agreed Spec into Tickets with their blockers, shows every Check word for word beside the Ticket that holds it before anything is published, and after an amendment judges each open Ticket against the Spec.

## Around the loop

Commands used beside the loop: sorting the tracker, looking back, passing work on, upkeep, checking a project's setup, and asking which skill fits.

- [ask](pages/ask.md): says which installed skill or command fits your situation by reading the skills' own files on disk, quotes the line behind every claim about a skill, calls a skill missing only after looking for it there, and ends by naming what to type, starting nothing.
- [debrief](pages/debrief.md): reads a finished session's own record for what went wrong, quotes the moment behind every finding and drops any it cannot quote, checks again whether fixes from earlier debriefs held, and saves a fix as a Ticket only on your yes for it.
- [relay](pages/relay.md): leaves work in flight as a note in which each claim about where it stands is marked checked, with what showed it and when, or assumed, and on pickup checks every checked claim again before any work, reports each change first, and stops for you when one no longer holds.
- [setup](pages/setup.md): looks over a project for everything the Kit uses, marking each part present, missing or broken with the output or line that showed it, quotes on a rerun each recorded answer that no longer matches the project, and on your yes records the tracker and creates the missing status labels, reading them back; it is never required.
- [sort](pages/sort.md): lists the tracker items that need a decision, those other people filed and those whose status no longer matches what happened, then for each one you pick reads every comment, quotes the one that changes the call, tries a report's steps, shows the evidence for a drifted status and the status it should be, and changes nothing until you say yes for that item.
- [upkeep](pages/upkeep.md): lists the structure that makes changes hard, each candidate citing the commits that changed it together or the fixes made in it, drops any candidate the history does not bear out, says plainly that the code needs nothing when none is left, and stops for your pick.

## Settle it

When what is wanted, what a word means or which rule holds is still open.

- [challenge-goal](pages/challenge-goal.md): tests whether a request is the right problem, checking each claim it rests on against the project, and answers proceed, change or drop.
- [define-terms](pages/define-terms.md): settles what a project word means and records it in the glossary, after showing every place the project already uses the word differently and asking you to confirm.
- [interview](pages/interview.md): asks you in rounds until each decision in a plan is settled or listed as open, each question with a recommendation and its ground or the word preference, quoting answers that clash and never turning "I don't know" into a decision.
- [record-choice](pages/record-choice.md): decides whether a settled choice deserves a decision record, and writes one in which every reason is yours or a file's and a missing reason is asked for.
- [stress-rules](pages/stress-rules.md): tests rules and states by setting every state against every event, each cell citing a rule, a line of code or "nobody decided", and turns each undecided cell into a question it does not answer.

## Find out

When a decision waits on a fact: how the code works, why it is so, what a source says, or what trying it shows.

- [follow-code](pages/follow-code.md): traces how existing code runs now, marking each step read (with its line) or inferred, and listing where the path could not be followed.
- [prototype-idea](pages/prototype-idea.md): builds throwaway code to answer one question by trying it, and lists what it faked and what stays open because of that.
- [research-sources](pages/research-sources.md): answers a question about an outside library, API or standard from its sources, quoting the passage behind each claim and checking it against the version your project uses.
- [search-history](pages/search-history.md): finds why code or a choice is the way it is, checks each stated reason against its commit's diff, and says whether it still holds today.

## Shape it

When the form is in question: of one part, of the whole, or of how it copes when running.

- [architecture](pages/architecture.md): shapes a change to the parts of a system, naming the parts, who owns which data and the contracts, and citing every current reader and writer of each owned item with what becomes of it.
- [compare-designs](pages/compare-designs.md): makes clearly different options for a contested choice, says what separates each pair, checks what each option claims about the project before scoring, and picks on criteria stated first.
- [module-design](pages/module-design.md): proposes the interface of one part and rewrites every real caller against it, saying what each must still know about the part's insides, then names where checks can meet the part without reaching inside.
- [system-design](pages/system-design.md): decides how a system copes with load, failure, consistency, security and cost, tracing each number to a file or the word assumed with its arithmetic and the value where the choice flips, and writing each answer to a failure as an action with its expected result.

## Make it

When work is cut up, tracked, written or repaired.

- [isolate-fault](pages/isolate-fault.md): reproduces a failure before changing anything, shows its cause from a line, log or run instead of a guess, checks a cause you suggested, and fixes it at the cause behind a regression test, or says no sound place for one exists.
- [lead-with-tests](pages/lead-with-tests.md): writes each behavior's test first at an agreed seam, quotes the failure it gave before the code existed for every Check or marks it untested with the reason, and counts a test that passed before the code as proving nothing.
- [manual-steps](pages/manual-steps.md): writes a script that walks you through the steps only a person can take, each step naming its source or marked unconfirmed, then after your run checks each result without seeing a secret and lists what it could not check.
- [slice-work](pages/slice-work.md): cuts work too big for one build into slices that each work end to end, puts every Check word for word in exactly one slice, lists the ones that fit none, and gives the order to build them in.
- [track-work](pages/track-work.md): saves, finds and updates Specs, Tickets, Build records, Surveys, Questions, waiting items, relay notes and debrief Tickets in local Markdown or GitHub Issues, reads each save back and quotes a mismatch, and writes nothing where your own edit sits on the part to change.
- [writing-guidance](pages/writing-guidance.md): writes, tests, cuts and clears for release a skill, a command or an agent doc.

## Prove it

Before anyone says a change works or is ready to merge.

- [check-reach](pages/check-reach.md): finds what a change could break outside its diff, names the one main risk with who depends on what and the line behind it, and shows proof that it does not happen, answering no when the proof is missing.
- [check-spec](pages/check-spec.md): judges a diff and its proof against its Spec, Ticket or stated goal, finds behavior missing or extra, and names each Check whose proof is missing, failed, empty, stale or on the wrong surface with its reason, answering no.
- [check-standards](pages/check-standards.md): judges a diff against the project's written standards, marking each rule that applies met, broken (with its line) or undecidable (with why), and saying that nothing was judged when no standards are written.
- [pr-body](pages/pr-body.md): writes the pull request body from the Build record and the diff, showing every Check's result with failures and not-run ones included, the main risk with its proof, and a merge over a no, and saying the change is unverified when there is no record.
- [verify-change](pages/verify-change.md): runs a changed behavior the way a user or caller meets it and gives each Check one of four results with what was done, expected and seen, keeps a Check that failed and then passed unchanged as failed until the cause is shown, and says nothing to run, with the reason, when a change cannot affect what anyone sees.

## Install

Always both, in this order, so that a skill since dropped or renamed does not linger:

```
npx skills remove jeio-dev/kaylodevkit -g -y
npx skills add jeio-dev/kaylodevkit@<tag> -g -a claude-code -s '*' -y
```

- **First install**: `remove` finds nothing and says so. If `add` fails, there is no Kit until it is run again.
- **Before v1.0.0**: leave out `@<tag>`; the copy is the tip of `main`. The v0.x tags belong to a different, earlier product (kept at the tag `archive/pre-restart`): do not install them.
- **Update**: the same two commands with the new tag, or none before v1.0.0. Never a bare `npx skills update -g`, which also updates skills from elsewhere.
- **Roll back**: the same with an older tag, or a full commit hash in its place where there is none.
- **When**: between builds. Open sessions may pick up new text partway.

## Release

An agent does every step but the yes.

1. Confirm that `main` passes `scripts/check` in CI, and that every changed skill passed all that [WRITING.md](WRITING.md) asks of it.
2. Pick the number from the changes since the last release, and draft the notes, which are the only changelog. Major: a skill is removed, renamed or used differently. Minor: a new skill or capability. Patch: wording and fixes. The first is v1.0.0.
3. Pause for the user's yes on both.
4. Tag `main`, push the tag and publish the GitHub release as Latest.
5. Install that tag; confirm that the lock file shows it and that the installed set equals `skills/`.
6. In a fresh session, confirm that every guide is listed with no description dropped, and that one command runs when typed.

If 5 or 6 fails, reinstall the release before (or, for the first, the commit before) and fix it in a patch. A published tag is never moved.
