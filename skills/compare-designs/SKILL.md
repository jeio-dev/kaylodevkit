---
name: compare-designs
description: Makes clearly different options for a contested choice, checks what each option claims about the project before scoring, and picks on criteria stated first. Use when a choice is contested or costly to undo, and the first idea should not simply win; not for a choice that is easy to reverse.
---

# Compare designs

The first idea seldom turns out the strongest, and a pick among lookalikes is no pick. Make options that really differ, test what each one takes for granted, then choose against criteria written before any option existed. Only the project's own files and what you can read or run are evidence; a claim that sounds likely is not.

Skip it when the choice is easy to undo and nobody disputes it: say so in one line and stop. Skip it too when the real question is whether the request is the right one, which is another skill's job.

## 1. State the criteria

Write down what the pick must satisfy, before any option is made:

- Take the user's requirements as given, in their words. Add a requirement only if the project makes it obvious (a deadline, a limit, a rule in a doc), and say where it came from.
- Keep to three to six. Make each one something you can score by reading: "survives a crash between two writes", not "robust".
- Mark each as a must (an option failing it is out) or a preference (it counts, but can be traded).
- If none were given and none can be read from the project, write the likeliest set, mark each as assumed, and list the missing ones as open questions in the result. Do not ask.

List ideas already on the table (in the request, in project docs or notes) with their source. They are candidates, not conclusions.

Ends when the criteria are written, each marked must or preference, and the ideas on the table are listed.

## 2. Make the options

Make three options, or four when the choice is very costly to undo. Each is made by its own fresh subagent, using the brief in [brief.md](brief.md), so that none sees another's work.

- Give every maker the same problem and the musts, and a different lead: a technique, a constraint to optimise (smallest change, most flexible, least new to run) or an idea from the table to develop faithfully. The lead is what makes the options differ; do not leave it to chance.
- Each maker returns its option in the fixed shape in the brief, with what it takes for granted about the project or the outside world listed apart.
- If a maker returns nothing usable, go on with the rest and say so in the result.
- If you cannot start subagents, make each option yourself one after another, working from its lead alone and not looking back at the earlier ones, and say that you did.

Ends when each option exists in full, with its assumptions listed.

## 3. Say what separates each pair

For every pair of options, write what separates them in terms someone could check: where the record lives, what is locked or what fails when two things race, what happens after a crash, who must change what. Two lists of pros and cons are not a difference, and neither is a label like "different approach".

When two options turn out to be one technique with different names or details, they are alike:

- Say that they are, and what they share.
- Replace one with an option built on a different technique, made by a new fresh subagent whose brief names the shared technique as ruled out. Tell the reader which option was replaced and why.
- Compare the replacement with every option left, in the same way. Replace once per pair: if the new one is also alike, keep the pair as a single option and say so.

Ends when every pair of remaining options has a stated difference, and each replacement is named with its reason.

## 4. Check what the options claim

Before any scoring, take every item listed as assumed, by each option and by the ideas on the table, and check it:

- **About the project**: read it where it would be written (configuration, run files, dependency lists, docs, the code itself). Search by meaning, not only by the claim's words.
- **About the outside world**: use what the project holds (vendored docs, lock files, pinned versions). Where it holds nothing, mark the claim unchecked and say what would settle it.

Mark each one **holds**, **false** or **unchecked**, with the path and line, or the places looked. For a false claim, show the line that contradicts it, word for word, and then score the option as the claim being absent: if the option needed it to meet a criterion, it fails that criterion. A claim cannot be checked by asking the option's maker again.

Ends when every assumed item carries a mark, and each false one has the line that shows it.

## 5. Run something only if it settles a difference

If a difference from step 3, or a claim marked unchecked, would be settled by running or looking at something, and weighing on paper would not, call Skill(prototype-idea) with that one question. The folder it writes is the only thing this skill may leave behind; name it in the result as throwaway. Otherwise call nothing. A matter of taste is not settled by running: leave it to the user.

Ends when either one question was handed over and its answer read, or the result says nothing needed running.

## 6. Score and pick

Read each option in full. Score each against each criterion in turn, as meets, partly or fails with a reason, not by overall feel. Any option failing a must is out, whatever else it offers.

- Name one pick, and say what it gives up and which finding would change it.
- If the choice between two survivors depends on which preference matters more, and the user never ranked them, say so: still give the lean, and hand the decision to the user.
- If the options should be combined, say how; the merging itself is the caller's work.

Ends when the result names one pick among the options it scored, and says who takes the decision next.

## The result

Write it in the format in [result.md](result.md) and return it.

- Change nothing and save nothing. The one exception is a prototype's throwaway folder from step 5.
- Ask the user nothing. Open questions go in the result.
- In a fresh subagent, launch no reviewers. The option makers and a replacement maker are not reviewers.
- Typed alone, report the result in the conversation and stop. Do not build the pick.
- Called by another skill, hand the result back to it. Hand it to the user only when the result says the decision is theirs.
