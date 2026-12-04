# interview

Questions put to you in rounds until every decision in a plan is settled or listed as open, each with a recommendation and what it rests on, and none answered for you.

## Before

You have a plan or a design with open questions, and you want them pinned down before a spec is written on guesses: how owners get a file, say, or what happens to the old records. Claude picks this up by itself when you want what is open settled, or ask to be questioned about a plan; you can also ask for it by name.

- Give it the plan, or say where it is. Anything you already decided or said in your request counts as said.
- The project should hold what it can answer: code, docs, history. It looks those up instead of asking you.
- To test whether the request is the right problem at all, ask for that instead: this settles how, by asking. A single question you just want answered needs no interview.
- Named with no plan, it asks for one and stops.

## During

It first sorts the plan into what is settled, what is open, what clashes with itself or with the project, and plain facts. Then it walks the plan from start to end for choices it never mentions, such as who may see the result or what happens when it fails. It looks up whatever the project can answer, so you are asked only the rest. A file answers facts; what the code does today counts as decided only where a line says it was, and otherwise grounds the recommendation for a question you still get. A plan too large for one session gets one first question: whether to split it.

Above the first round it says back in a line or two what you are trying to achieve, and lists what it took as settled or looked up, with sources, so you can correct either before any answer rests on it. The questions come in rounds. A round holds only questions whose answers do not depend on each other, the ones most others wait on first; the rest wait for your answers. Each question is worded as its recommendation, so yes takes it, and carries its ground: a quoted line with where it is, a source, or something you said. Where the recommendation is its own reasoning from a line, it says "my inference". A recommendation with no ground is called preference. Where the plan and your own words say different things, it quotes both back and asks which holds; where the plan and the project do, it also recommends one, on the project's line. It asks the round and stops.

It does not take a quick yes as more than it is: a yes settles the questions it names, each written down as accepting the recommendation, with the ground beside it. "I don't know" is a full answer. It leaves the decision open, with no default picked for now, and you are asked once who or what could settle it. Answers that turn out to affect each other are asked again. Each answer raises or settles more, and the next round holds what can now be asked. Before the result goes back, one short round asks you to confirm that each settled decision says what you meant; a correction reopens only the decision it touches.

Run as a subagent, it asks nothing, launches no reviewers and does its lookups itself; the first round comes back as open questions, and your confirmation of what is settled is listed as open.

Calls: [follow-code](follow-code.md), [search-history](search-history.md), [research-sources](research-sources.md), [stress-rules](stress-rules.md), [prototype-idea](prototype-idea.md), [define-terms](define-terms.md), [record-choice](record-choice.md)

## After

You have the result in the conversation: what is settled, in your words and as you confirmed it, with yeses to a preference listed last; what the project answered; any clash and how you settled it; and what is still open, with the reason and who or what could settle it. Typed alone, it reports there and stops; when another skill called it, the result goes back to the work that asked.

It saves nothing itself. A word you settled that meant two things, or a lasting choice that would puzzle a newcomer, may be passed to the skill that records it, which asks before it writes and writes once you answer. Where that skill is missing, the item is listed as open.

## Judge it by

1. It asked only what the project could not answer; what the files settle, it looked up.
2. Each question came with a recommendation and its ground, or the recommendation was called preference.
3. Answers that clash were quoted back, both of them, for you to settle.
4. "I don't know" stayed open and was listed as open at the end, never turned into a decision.
5. Each round held only questions whose answers do not depend on each other.
