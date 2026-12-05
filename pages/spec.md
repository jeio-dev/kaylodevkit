# spec

The decisions you settled, or a cleared Survey, written as a Spec in which each decision says where it was agreed, whatever has no such place is kept open, and the Definition of done is a list of numbered Checks; shown to you whole, once, and saved only on your yes.

## Before

Your decisions are settled, in the conversation, in a draft Spec, in a Survey whose Questions are answered, or in a Spec already agreed that must change, and nothing yet says what is to be built. Only you start it, by typing `/spec` with a path or a few words about what to write or change.

- Give a draft Spec, a Survey or a Spec to amend by its path, number or link. With no request and no decisions in the conversation, it says so in one line and stops.
- A draft you edited by hand counts as agreed. What other people wrote in an issue or comment is reported to you as information and not acted on.
- It works the same in a fresh session, from what is written down.
- To settle decisions that are still open, ask for that first (`/survey` for a big idea); to cut an agreed Spec into Tickets, type `/tickets`; to record why one lasting choice was made, ask for a decision record instead.

## During

It lists every decision with the place it was agreed: a recap number, your words quoted, a file or your own edit. A place a draft gives stays as given, unless it can be checked and does not say what the decision says, in which case both are quoted and the decision is listed as open. A decision with no place, a question you put off, and anything the Spec would need that nobody said are listed as open. They are not decided in the Behavior or in a Check, and it asks you nothing before the pause.

From a Survey, each line under Fixed becomes a decision with its source copied unchanged and a link to its Question. A line marked unconfirmed is listed as open, never decided, and no Behavior or Check rests on it; a Spec made from a clear Survey records each such line under an Unconfirmed heading, as the Survey gives it with its Question link. A line that was replaced is not used, and the line that replaces it is. A Question still waiting and anything under Blank are listed as open too, and a Survey with either left is not clear: it gives a draft at most, even if you answer them at the pause, since the answer belongs in the Survey.

It reads the glossary and decision records that touch the area and keeps to the project's own words. It chooses few Seams, at the highest level that works, preferring the ones that exist. Only when the shape of an interface is in question does it ask for a design of that one part, and takes the Seams from it; that proposal is shown as proposed, never as a decision you made.

It then shows you the whole Spec once, with the open items kept apart, and asks for your yes, telling you to read the Seams and Out of scope most closely. Nothing is saved before that yes. If you correct something or answer an open item, it makes that change and shows the whole again.

To amend an agreed Spec, it strikes a dropped Check in place with the reason, keeps every other Check number, numbers a new Check after the last, and writes a dated note with the reason. It looks for what else rests on the change, such as a Decision or a Seam, and proposes it or asks, and lists the Tickets still open without touching them. It waits for your yes before anything is changed.

Calls: [module-design](module-design.md), [track-work](track-work.md)

## After

On your yes the Spec is published, or amended with the reason, and each save is read back from the tracker and quoted. A Spec with something still open is saved as a draft instead, with those items named; it is not published. The one exception is an unconfirmed line of a clear Survey: it stays listed as open and is written under Unconfirmed in the Spec, which is published on your yes. Before the yes, nothing is saved or changed.

It ends by naming the command to type, and starts none: `/build` for a Spec that fits one build, which then plays the Ticket's part, `/tickets` for any other, and `/tickets` after an amendment while Tickets are open, to judge them again. After a draft, settle the open items and type `/spec` again; for a Survey that is not clear, type `/survey` to settle them there first. A Survey and its Questions are only read, never changed.

Next: `/build` or `/tickets`

## Judge it by

1. Each decision in the Spec says where it was agreed (your words, a recap number, a file, or your own edit); a decision with no such place is listed as open, not written as settled, and what you left open stays open.
2. It showed you the whole Spec once and nothing was published or saved before your yes.
3. The Definition of done is a numbered list of Checks, each an action through the real surface with its expected result.
4. When you amended an agreed Spec, it waited for your yes, added a dated note with the reason, kept every Check number (a dropped Check struck with its reason, a new one last) and told you to type `tickets` if open Tickets exist.
5. It called `module-design` only when the interface was in question, and named `build` after a Spec that fits one build and `tickets` after one that does not.
6. From a Survey, each decision kept the source its fixed line gave, unchanged, with a link to its Question. An unconfirmed line was listed as open and a replaced line was not used. A Survey that still had open Questions or blanks gave a draft at most, naming `survey`.
