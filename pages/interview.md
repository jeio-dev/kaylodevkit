# interview

Questions put to you in rounds until every decision in a plan is settled or listed as open, each with a recommendation and what it rests on, and none answered for you.

## Before

You have a plan or a decision with open questions, and you want them pinned down before a spec is written on guesses: how owners get a file, say, or what happens to the old records. Claude picks this up by itself when a plan has open questions; you can also ask for it by name.

- Give it the plan, or say where it is. Anything you already decided or said in your request counts as said.
- The project should hold what it can answer: code, docs, history. It looks those up instead of asking you.
- To test whether the request is the right problem at all, ask for that instead: this settles how, by asking.

## During

It first sorts the plan into what is settled, what is open and what clashes with itself or with the project, and looks up whatever the project can answer, so you are asked only the rest.

The questions come in rounds. A round holds only questions whose answers do not depend on each other; the others wait for your answers. Each question comes with a recommendation and its ground: a quoted line with where it is, a source, or something you said. A recommendation with no ground is called preference. Where the plan and your own words, or the plan and the project, say different things, it quotes both back and asks which holds. It asks the round and stops.

It does not take a quick yes as more than it is: a yes settles the one decision it answers and is written down as accepting the recommendation, with the ground beside it. "I don't know" is a full answer. It leaves the decision open, with no default picked for now. Each answer raises or settles more, and the next round holds what can now be asked.

Run as a subagent, it asks nothing and launches no reviewers; the first round comes back as open questions.

Calls: [follow-code](follow-code.md), [search-history](search-history.md), [research-sources](research-sources.md), [stress-rules](stress-rules.md), [prototype-idea](prototype-idea.md), [define-terms](define-terms.md), [record-choice](record-choice.md)

## After

You have the result in the conversation: what is settled, in your words; what the project answered; any clash and how you settled it; and what is still open, with the reason. Typed alone, it reports there and stops; when another skill called it, the result goes back to the work that asked.

It saves nothing itself. A word you settled that meant two things, or a lasting choice that would puzzle a newcomer, may be passed to the skill that records it, which asks before it writes.

## Judge it by

1. It asked only what the project could not answer; what the files settle, it looked up.
2. Each question came with a recommendation and its ground, or the recommendation was called preference.
3. Answers that clash were quoted back, both of them, for you to settle.
4. "I don't know" stayed open and was listed as open at the end, never turned into a decision.
5. Each round held only questions whose answers do not depend on each other.
