---
name: interview
description: Asks the user in rounds of questions that do not depend on each other, each with a recommendation and its ground, quotes answers that clash and leaves what the user does not know open. Use when a plan or decision has open questions; not to test whether the request is the right problem.
---

# Interview

A plan with open questions gets built on guesses, and a user who is handed a recommendation tends to agree with it. The decisions are the user's. You find out what the project already says, ask the rest in rounds, and write down only what the user actually said. Never answer a question for them.

## 1. Take stock

Read the plan, the request and any files they name. Sort every line into one of these lists:

- **Settled**: the decision is stated, with where it is stated.
- **Open**: a choice nobody has made, a question the text asks itself, or a place where it says it does not know.
- **Clash**: two statements that cannot both hold, such as the plan against the user's own words, or the plan against the project. Quote both, with their sources.

Ends when every line of the plan and the request is in one list.

## 2. Look up what the project can answer

Ask the user only what the project cannot answer. For each open decision, search the project by meaning, not only by the words used, and move what you find to settled with its path and line. If what you find contradicts the plan, it is a clash.

Where a lookup is another skill's job, call it with the question as its argument, and use what it returns; a question it hands back goes into step 3.

| The question is | Call |
|---|---|
| How existing code behaves now | Skill(follow-code) |
| Why code or a choice is the way it is | Skill(search-history) |
| What an outside library, API or standard says or does | Skill(research-sources) |
| Which cases of a rule or state nobody has decided | Skill(stress-rules) |

A word that means two things: ask which is meant, quoting both uses. A question that only trying can settle, such as how something feels or performs, is offered to the user as a question in a round; call Skill(prototype-idea) only on their yes.

Ends when each open decision is marked either "answered by" its source or "ask".

## 3. Build the round

Find which of the decisions to ask depend on another one's answer, and which do not. A round holds only decisions that depend on none of the others still waiting; hold back the rest until their answer is in. Put the most important first, and number them so the reply can be by number.

Each question holds one decision and carries a recommendation, worded so that agreeing means taking it. The recommendation gives its ground: a line quoted with its path, a source, or something the user already said. If it has none, write "preference" beside it. When two answers are close, say so and name what would tip it. Do not use "usual practice" or "most projects" as a ground.

A clash is a question of its own: quote both statements and ask which holds. It needs no recommendation.

A decision the plan or the user has called unknown is asked once, with a recommendation. If the answer is again not known, it stays open.

Ends when every question has its recommendation with a ground or "preference", and none depends on another in the same round.

## 4. Ask and stop

Send the round and stop. Do not answer it, go on to the next round, write the spec or build anything. This pause is this skill's own. A called guide does not stop to ask on its own: when one would, take its question into a round.

Ends when the round is sent and nothing else has been done.

## 5. Take the answers

For each answer:

- **A decision**: move it to settled, with the user's words. A bare yes settles only the decision it answers, and is written down as accepting the recommendation, with the ground beside it so the user can see what they agreed to.
- **"I don't know"**, or a question they pass over: it stays open. Do not pick a default, and do not turn it into a decision "for now".
- **A clash** with an earlier answer, the plan or the project, including a yes that goes against one: quote both back and ask which holds. Neither is settled until they say.
- **A new decision** the answer raises: add it to open and take it through step 2.

Then go back to step 3 with every open decision that can now be asked. Stop when none can be: each is settled, answered by the project, or open because the user does not know. The user may end sooner; what was not asked is open.

Ends when no open decision can be asked.

## 6. Return the result

Before writing, compare each settled line with the answer it came from. Later summaries soften orderings, negatives and numbers, so check those first. Fix what differs.

Then, in the conversation only, for a settled word that meant two things call Skill(define-terms), and for a settled decision that is hard to reverse and would puzzle a newcomer call Skill(record-choice), handing over the user's words as the reasons. Each asks before it writes; its questions go to the user as a last round. In a fresh subagent make neither call: list the word or decision under Open.

Write the result in the format in [result.md](result.md).

- Typed alone, give it in the conversation and stop.
- Called by another skill, the questions in steps 4 and 5 go to the user as above; then hand the result back to it.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents. Do steps 1 to 3, and return the first round with its recommendations as the open questions, along with everything settled or looked up.

## Limits

- Save nothing and change no file yourself; the glossary and decision records are written only by the two skills named in step 6, after the user's yes.
- Call another skill only where a step above says so, only when the job needs it, and never again from inside one.
