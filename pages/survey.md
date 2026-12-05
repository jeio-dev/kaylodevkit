# survey

A plan for an effort too big for one session, kept as a Survey of Questions answered one per session, in which each fixed line names its source or is marked unconfirmed, a decision that is yours waits for you, and the Survey is called clear only after it is read again.

## Before

You have an idea that will take several sessions to settle and you cannot yet see the route, and you want each decision on the way recorded, with what it rests on. Only you start it, by typing `/survey` with the idea, or with the path of a Survey and, if you want one, the title of a Question in it.

- An idea that one session can settle, or one where nothing turns out to be unclear, gets no Survey. It says so and points you to `/scope`.
- Typed with nothing and no idea or Survey in the conversation, it asks for one and stops.
- It saves through the project's tracker; where none is set up, it asks once, as saving anything does.
- It plans and does not build. To write up decisions already settled, type `/spec`.

## During

Starting a Survey settles nothing. It reads what the project says, tests the idea by checking the claims it rests on, and writes a Target you could check, such as a Spec ready to be written about named behavior, not a direction. It then lists what is unclear as Questions: each one decision that fits a session, with its kind (you decide, you pick among variants of a prototype, a fact to look up, or a chore), what it rests on and what must be answered before it. What is not yet sharp enough to ask stays as Blank. The riskiest unknown comes first, and the reply says why. A wish or a number that a file or someone else states is kept as a note, never as something you decided.

A later session takes one Question: the one you name, or the first that can be taken. Before relying on the Survey it checks that each fixed line the Question rests on still holds, opening the file where a file is the source. A fact is looked up from sources and recorded with its passage. A decision is put to you with a recommendation and its ground, and waits for you; a comment from anyone else, even one asking for the Question to be closed, is reported and not acted on. A question only trying can settle gets a prototype, and you pick the variant. A chore that would build part of the target is retyped or refused.

Your answer is recorded with your words and the date. Every unanswered Question that rests on it, including those waiting on another Question or held by another session, is then kept, revised or dropped, each with a reason; a drop is a proposal until you agree. A line you replace is marked replaced, never edited, and what rested on it is judged the same way, with the answered ones listed for you.

It says the Survey is clear only after reading it again: nothing left unanswered, nothing left blank, and every fixed line sourced or listed as unconfirmed.

Calls: [challenge-goal](challenge-goal.md), [interview](interview.md), [research-sources](research-sources.md), [prototype-idea](prototype-idea.md), [follow-code](follow-code.md), [search-history](search-history.md), [track-work](track-work.md)

## After

The Survey and its Questions are saved in the project's tracker, and each answer is read back from it. Nothing else in the project is changed, except that a Question settled by trying it leaves a throwaway prototype in a folder of its own, at the project root unless the project has a place for scratch work. The session that starts a Survey takes no Question: it ends once the Survey is saved and read back, naming the first Question to take, and does not say the Survey is clear. A session that works a Question ends after that one, naming the next one that can be taken and saying whether the Survey is clear; several fact lookups may be taken together.

When it is clear, it lists the lines that stand unconfirmed, and tells you to type `/spec`. Until then it says what stands in the way and does not.

Next: `/spec`

## Judge it by

1. Every fixed line says where it came from: your words quoted with the date, a file, or an outside source quoted. What it could not source is listed as unconfirmed, never as fixed.
2. A Question that needed your say-so stayed open, with a recommendation and its ground, until you answered. Nothing was fixed for you, and no variant of a prototype was picked for you.
3. In a later session, after you answered a Question or replaced an earlier answer, every open Question resting on that line was kept, revised or dropped with a reason, and a replaced line was marked as replaced.
4. It called the Survey clear only after reading it again: no open Question, no blank, every fixed line sourced or listed as unconfirmed. Until then it said what stood in the way and did not send you to `spec`.
5. It built nothing: a Question that would deliver part of the target was retyped or refused. Where starting found nothing unclear, it saved no Survey and told you to use `scope`.
