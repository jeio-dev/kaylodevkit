# stress-rules

A table of every state against every event, each cell citing the rule that decides it, the line of code that decides it, or saying that nobody decided, with a question for every cell nobody decided.

## Before

The rules for how something behaves, or the states it can be in, are unclear, and you suspect cases nobody has settled: what happens when a guest cancels a booking that is already confirmed, say, or when a payment fails halfway. Claude picks this up by itself when that happens; you can also ask for it by name.

- Name the states and events you have in mind, and say where the agreed rules are if they are not in the project's docs. It looks for others in the rules and the code, and says which were not in your request.
- The rules and the code should be in the project. Where there are no written rules, the table rests on the code alone and says so.
- To settle what a word means, ask for that instead: this tests rules and states, not wording.

## During

It does not assume the rules cover everything. It lists the rules with where each was agreed, and every state and event, then finds the line of code that decides each case, so the table has a row for each state and a column for each event, with no cell left empty.

Each cell gives the outcome and what it rests on: the rule and where it was agreed, the line of code, or both. Where a rule and the code disagree, the cell cites both and says so. Where no rule covers a case and no line decides it, the cell says nobody decided.

Each of those cells becomes a question for you, and it answers none of them itself: it does not pick an outcome, even the one the code happens to produce. A disagreement also comes as a question, asking which side is right. Before it returns, it counts the cells and checks each one.

Run as a subagent, it asks nothing and launches no reviewers; the questions come back in the result.

Calls: [follow-code](follow-code.md), [define-terms](define-terms.md)

## After

You have the result in the conversation: the table, the disagreements, the questions and a count of cells by kind. Typed alone, it reports there and stops; when Claude called it, the result goes back to the work that asked.

Nothing is saved or changed in the project.

## Judge it by

1. The table set every state against every event, with no empty cell.
2. Each cell cited the rule and where it was agreed, the line of code that decides it, or said nobody decided.
3. Where a rule and the code disagree, both were cited.
4. Every undecided cell became a question, and it answered none of them itself.
