---
name: slice-work
description: Cuts work that is too big for one build into slices that each work end to end, puts every Check in exactly one slice and lists the ones that fit none. Use when work needs more than one build, or a build is under way and has outgrown its Ticket; not for dividing a system into parts.
---

# Slice work

Work: $ARGUMENTS

Work cut by layer ("the database", then "the screens") cannot be checked until every layer exists. Cut it instead into slices that each reach the user's surface and can be shown alone, and then prove that the cut covers the work: a plan that reads well can still drop a Check, reword one, or hide a slice that waits on another. Only the project's files and what you can read or run are evidence.

What comes in is one of: a Spec with numbered Checks; a Ticket whose build is partway through; or a description with no Checks. If nothing came with this and the conversation holds no work, return a result saying so, with nothing cut.

## 1. Take the Checks as written

Read the Spec or Ticket, the README, any glossary and any decision records for the area. Copy every Check with its number, exactly as written. Note the Spec's Out of scope and Decisions: step 4 needs them.

With a description only, write the Checks first: numbered, each an action through the real surface and its expected result, each marked as inferred. These are what the rest accounts for. Do not wait for the user to confirm them; if one depends on a choice that is the user's, put the choice in the result as an open question.

Ends when the Checks are listed with their numbers and their original words.

## 2. Decide whether to cut

Look at what the work touches in the code before judging its size; for a build under way, judge what is left. Work fits one build when one person who has not seen this conversation could finish it in one sitting, in one branch, and a reviewer could read the whole change as one pull request.

If it fits, return it as one slice holding every Check, say that it was not cut and why, and stop. Cutting a small piece of work only makes more to track. Do not cut for the sake of it.

Ends when the work is either one slice and the result is written, or too big, with the reason.

## 3. Find the paths

For each Check, find what a user does and sees, and the places in the project that the path crosses, whatever spelling the code uses. Note what two Checks share: a stored value, a page, a job that more than one needs. Note any place the change must reach many callers at once, such as renaming a column or retyping a shared name.

Ends when each Check has its path and the shared pieces are named.

## 4. Cut

Make slices from the paths:

- A slice delivers something a person can try through the real surface (a page, a message, a command, a report), however narrow. Ask of each: what could I show when this is done? A slice with no answer is a layer in disguise; join it to the slice that uses it.
- Build one thin path through everything it touches first, then widen it with later slices. That order for slices is from *The Pragmatic Programmer*.
- A slice owns the Checks it is graded on. A Check that only another slice's work can meet does not belong to this one, and neither does one that the slice cannot show.
- A slice fits one build, one branch and one pull request. One that does not is cut again. Slices too small to show alone, or that exist only to be a step, are joined to a neighbor.
- Preparation that makes the change easier, such as reshaping code, removing what is dead, or setting up what every later slice uses, comes first. It is a slice of its own only if it can be proved alone: behavior unchanged, the project's existing checks still passing.
- A change that must reach many callers at once cannot be thin. Add the new form beside the old, move the callers in batches sized by how far each reaches, then remove the old form after the last batch. A batch that cannot pass alone shares one branch and one pull request with the others, and its slice says so and where the last green point is. Anything else keeps its own.

Ends when every path is in a slice, each slice can be said in one line of what the user can then do, and none is a layer.

## 5. Place every Check

Put each Check in exactly one slice, copied word for word from step 1, with its number. Do not shorten it, merge it with another, or rephrase it into a slice title.

A Check that fits no slice is not dropped and not squeezed into one. List it apart, word for word, with the reason and who can settle it. Typical reasons:

- it contradicts the Spec's Out of scope or a Decision;
- only work the Spec does not include could meet it;
- no surface can show it;
- it already holds before any work, which you confirm by looking.

Do not decide for the user which side gives way, and do not edit the Spec.

Ends when every Check is in one slice or in the list of the unplaced.

## 6. Order the slices

For each slice, write the slices that must land before it, and only those. A slice is blocked by another only if it cannot be shown without that slice's work; liking an order, or the other being nearby, is not a block. Test each block by asking whether the slice could be shown with the other absent. The first slice has none. A slice with none can start at once.

Put preparation first. Among slices free to start, put the one with the largest unknown earlier. Check that there is no cycle.

Ends when every slice has its list, and a build order exists that respects them.

## 7. Work partway through

Only when a build is already under way. Read what exists: the branch's changes, test output, any Build record, and the Ticket's Checks. For each Check say whether it is met, not met, or not shown, with the evidence for the first: a line, an output, a thing run. Work written but never run is not shown.

Then find the first slice that works end to end now, or with the least left to do. The Checks it meets stay in it. The Checks that are not its own move to later slices; place them as in step 5. If no slice works yet, say so and name the smallest finish that would make one.

Ends when each Check is met, stays in the first working slice, or moves, and the later slices are cut by steps 4 to 6.

## 8. Recheck

Do not trust the cut. Count the Checks: placed once plus unplaced must equal the total from step 1. Set each placed Check against its original and fix any that differ. Find every blocker again by the test in step 6, and each "shown by" line by asking whether it could be run. Fix what fails.

Write the result in the format in [result.md](result.md).

## Limits

- Read only. Change no file, create none, and save nothing, not even the result.
- The slices are described by what the user gets, not by files or code lines.
- Typed alone, report the result in the conversation and stop. Do not start building.
- Called by another skill, hand the result back to it.
- In a fresh subagent, ask the user nothing and launch no reviewers. Return an open question in the result.
