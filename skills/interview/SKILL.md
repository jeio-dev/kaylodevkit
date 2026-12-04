---
name: interview
description: Settles the open decisions in a plan or design by asking the user in rounds, each question with a recommendation and its ground. Use when the user wants what is still open settled before a spec or build, or asks to be questioned about a plan; not for one question they want answered, and not to test whether the request is the right problem.
---

# Interview

A plan with open questions gets built on guesses, and a user who is handed a recommendation tends to agree with it. The decisions are the user's. You find out what the project already says, ask the rest in rounds, and write down only what the user actually said. Never answer a question for them.

If no plan, decision or file is named or in the conversation, ask for it in one line and stop; in a fresh subagent, return that as the open question.

## 1. Take stock

Read the plan, the request and any files they name. Put every line into one of these lists:

- **Settled**: a decision stated as made, with where it is stated.
- **Open**: a choice nobody has made, a question the text asks itself, or a place where it says it does not know.
- **Clash**: two statements that cannot both hold, such as the plan against the user's own words, or the plan against the project. Quote both, with their sources.
- **Fact**: a statement that decides nothing, such as a size or a count. Keep it: it may raise a choice, or ground a recommendation.

Then walk the plan from start to end and add to Open each choice it must make before it can be built but never mentions: who or what starts it, what data it reads, what happens at the largest size it names, who may see the result, what is kept and for how long, what happens when it fails.

If more decisions are open than one session can settle, the first round holds one question only: whether to split the plan, and where you recommend splitting it.

Ends when every line is in a list and the walk finds no further choice.

## 2. Look up what the project can answer

Ask the user only what the project cannot answer. For each open decision, search the project by meaning, not only by the words used.

A file answers questions of fact: list those as looked up, with path and line. It settles a decision only where a line says the decision was made, as a spec, a decision record or the plan does. What the code does today is not a choice the user made: that decision is still asked, with what you found as the ground of its recommendation. If what you find contradicts the plan, it is a clash.

Where a lookup is another skill's job, call it with the question as its argument, and use what it returns; a question it hands back goes into step 3.

| The question is | Call |
|---|---|
| How existing code behaves now | Skill(follow-code) |
| Why code or a choice is the way it is | Skill(search-history) |
| What an outside library, API or standard says or does | Skill(research-sources) |
| Which cases of a rule or state nobody has decided | Skill(stress-rules) |

A word that means two things: ask which is meant, quoting both uses. A question that only trying can settle, such as how something feels or performs, is offered to the user as a question in a round; call Skill(prototype-idea) only on their yes.

Ends when every question of fact is looked up or marked unanswered, and every open decision is either settled by a line that made it or marked "ask".

## 3. Build the round

Find which of the decisions to ask depend on another one's answer, and which do not. A round holds only decisions that depend on none of the others still waiting; hold back the rest until their answer is in. Put first the decisions the most others wait on, then those hardest to undo, and number them.

Each question holds one decision and is worded as the recommendation itself, so that yes takes it. Its ground is a line that states the answer, quoted with its path, a source, or something the user already said. When the recommendation follows from a line only through your own reasoning, quote the line and add "my inference:" with the step. With no ground, write "preference". When two answers are close, say so and name what would tip it. Do not use "usual practice" or "most projects" as a ground.

A clash is a question of its own: quote both statements and ask which holds. When both are the user's (their request, their plan, an earlier answer), give no recommendation. When one side is the project, recommend one, with the project's line as its ground.

A decision the plan or the user has called unknown is asked once, with a recommendation.

Lay out the round as in [round.md](round.md).

Ends when every question has its recommendation with a ground, "my inference" or "preference", only a clash between the user's own words has none, and none depends on another in the same round.

## 4. Ask and stop

Above the first round, say in a line or two what you understand the user is trying to achieve, then list in a few lines what you took as settled or looked up, with sources, so the user can correct either before any answer rests on it. Send the round and stop. Do not answer it, go on to the next round, write the spec or build anything. This pause is this skill's own. A called guide does not stop to ask on its own: when one would, take its question into a round.

Ends when the round is sent and nothing else has been done.

## 5. Take the answers

For each answer:

- **A decision**: move it to settled, with the user's words. A yes settles only the questions it names, each written as an accepted recommendation with its ground beside it; a yes that names no number settles each question of the round that way.
- **"I don't know"**, or a question they pass over: it stays open. Do not pick a default, and do not turn it into a decision "for now". In the next round, ask once, in one line, who or what could settle it: a person, a trial or a measurement, recommending one with its ground or "preference". Write the reply beside the open decision.
- **A clash** with an earlier answer, the plan or the project, including a yes that goes against one: quote both back and ask which holds. Neither is settled until they say.
- **Answers that affect each other**, because the user says so or you see one change what another means: reopen both and ask them again in the next round.
- **A new decision** the answer raises: add it to open and take it through step 2.

Then go back to step 3 with every open decision that can now be asked. Stop when none can be: each is settled, or open because the user does not know. The user may end sooner; what was not asked is open.

Ends when no open decision can be asked.

## 6. Return the result

Before writing, compare each settled line with the answer it came from. Later summaries soften orderings, negatives and numbers, so check those first. Fix what differs.

Then send the settled decisions in one short round, laid out as in [round.md](round.md), ask the user whether each says what they meant, and stop. A correction reopens only the decision it touches: take it through step 5, and confirm only what changed. If the user ends without confirming, list the confirmation under Open.

Then, in the conversation only, for a settled word that meant two things call Skill(define-terms), and for a settled decision that is hard to reverse and would puzzle a newcomer call Skill(record-choice), handing over the user's words as the reasons. Each asks before it writes; its questions go to the user in one more round. When the user answers, each goes on from where it stopped, with that answer, and writes. Where the skill is not installed, or in a fresh subagent, make no call: list the word or decision under Open.

Write the result in the format in [result.md](result.md).

- Typed alone, give it in the conversation and stop.
- Called by another skill, the questions in steps 4 to 6 go to the user as above; then hand the result back to it.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents. Do steps 1 to 3; where a lookup skill would start an agent, look it up yourself with Read, Grep and Glob, citing path and line. Return the first round with its recommendations as the open questions, along with everything settled or looked up, and list under Open that the user has not confirmed the settled decisions.

## Limits

- Save nothing and change no file yourself; the glossary and decision records are written only by the two skills named in step 6, after the user's answer.
- Call another skill only where a step above says so, only when the job needs it, and never again from inside one.
