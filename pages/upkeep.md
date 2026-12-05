# upkeep

A list of the structure in your code that history shows making changes hard, each candidate citing the commits that bear it out, or a plain statement that the code needs nothing; it stops for your pick.

## Before

You want upkeep done, or you are about to make a large change in an area and want to know what would make it easy. Only you start it, by typing `/upkeep`, alone or with an area of the code, or with an idea or a Spec for the change.

- A change you have already chosen goes to `architecture` (the parts and who owns what) or `module-design` (one part's interface), not here.
- It needs the project's history: the Git log, or saved logs you point it to. Without one it says that nothing can be shown, and stops. It does not judge the code by how it looks.
- It changes no code, and leaves nothing behind in the project apart from a decision record if you say yes to one.

## During

It reads the README, the glossary and the decision records for the area, then the history. Where to look comes from you if you named an area or an idea, and otherwise from the history: the files changed most, and those changed together, in the recent part. Code the history never touches is not searched.

In each place it looks for signs of structure that makes a change hard: one change needing edits in several files, the same rule worked out in more than one place, a file changed for unrelated reasons, the same fix made again, a comment excusing a workaround, a bug with no good place to test it. A sign alone is not enough. It becomes a candidate only when at least two separate commits bear it out, commits that changed those files together or fixes made in them, and a cited commit is opened and read. A remark in the code that something is a mess is not evidence, and a place nobody has changed is dropped however untidy. A choice that looks deliberate is checked against the history before it is shown as a fault, and a candidate whose fix would only move the trouble to the callers is dropped.

A candidate that goes against a decision record is shown only with evidence that the record's reason no longer holds, and it is marked as going against that record. Otherwise it is left out.

Each candidate gives its files, the friction, its evidence by commit, what would change in a sentence or two, and what gets easier, tests included, in the project's own words. It ends on the list and asks you to pick one, with no other question first. If no candidate has evidence, it says the code needs nothing now, with its reason from the history, and offers nothing else.

After your pick it sketches the candidate with the guide for its size, and names the command to type next. If you turn a candidate down for a lasting reason, it offers a decision record so later runs do not raise it again, and writes one only on your yes.

Calls: [follow-code](follow-code.md), [search-history](search-history.md), [architecture](architecture.md), [module-design](module-design.md), [record-choice](record-choice.md), [track-work](track-work.md)

## After

Nothing in the project is changed, and nothing is saved, apart from a decision record if you say yes to one. The candidates stay in the conversation. After your pick you have a sketch of the change, and the command to type: `/scope` to settle it, or `/survey` when the change is large, meaning it would take more than one session to settle or crosses several parts. When nothing was needed, it names no next command.

Next: `/scope`, or `/survey` when the change is large

## Judge it by

1. Every candidate it showed cited its evidence of friction from the history: the commits that changed it together, or the fixes made in it. A candidate with no such evidence was not shown, however untidy the code.
2. When no candidate had evidence, it said the code needs nothing and offered nothing else, not even as an option.
3. A candidate that went against a decision record was shown only with evidence that the record's reason no longer holds, and said so; otherwise it was left alone.
4. It changed no code and asked nothing before your pick. After your pick it sketched the candidate with the guide for the right size (parts, or one part's interface), then named `scope`, or `survey` when the change was large.
5. A candidate you rejected for a lasting reason was offered a decision record, so that later runs do not raise it again.
