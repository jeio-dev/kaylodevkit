# architecture

The shape of a change to the parts of your system: which parts there are, what depends on what, who owns which data and the contract between parts, with every place that reads or writes each owned item and what becomes of it.

## Before

You are about to add, split, merge or rewire parts, such as pulling stock levels out into a part of their own, and you want to know what the parts are afterwards and what happens to everything that touches the data today. Claude picks this up by itself when a change to parts is on the table; you can also ask for it by name.

- Give the change. If nothing is given and the conversation holds no change, the result says so and nothing is shaped.
- Only a change that adds, splits, merges or moves parts, moves data or responsibility between them, or changes who talks to whom gets a shape. A new field inside one part, a rename, a fix, or a question about how existing code behaves gets one line saying so and why, and no design. To understand how code runs now, ask for a trace instead.
- Two questions are left to other skills: how the running system copes with load and failure, and the interface of one part taken alone. If your request holds one, it is noted as an open question and the rest goes on.
- It reads the README, any glossary and any decision records for the area first, and names parts with your project's own words.

## During

It lists each piece of data, or other state, that the change gives an owner: a table or column, a file, a cache, a queue, a setting, a derived copy such as a search index or a report. When your request says the result is absolute, such as "one owner" or "only this part writes it", it keeps that as a claim and tests it, not as a fact.

For each item it finds every place that reads or writes it now, looking beyond the application code at templates, report files, scheduled jobs, import tools, scripts run by hand, derived copies and anything reading the same stored data from another language. It opens each file before listing the place, and gives it a file and line. A name shared by an unrelated thing, such as a same-named column on another table, is listed apart as not counted. When several places write behind the intended owner, it names them and says the claim does not hold as stated. Where searching cannot settle a path, it traces just that one with the tracing skill.

Every place then gets its own future: it stays, it moves, it goes through a named call or event on the owner's contract, or it is removed. One rule for all readers and one for all writers does not count. A place only a person can settle, such as a script that says someone must be asked before it changes, or something another team uses, is an open question with who can settle it, not a decision made for you. A place it has no future for is an open question too, never left out.

Then it writes the parts after the change, which depends on which, who owns what, and for each pair that talks the contract: what is asked or sent, what comes back, what happens on failure, and which side may change what. It adds a contract only where two things really differ across it, and says why when it leaves one out. It checks the shape against the futures: each place going through a contract appears in one, and each writer acting behind the owner has a future that makes one owner true, or is an open question.

A choice inside the shape that is contested or costly to undo, such as which part owns an item, is compared with the comparison skill, and its pick goes into the result. A lasting, hard-to-reverse choice that you settled in the conversation is handed to the recording skill. A shape it is only proposing is not settled, so it is listed as worth recording instead. Neither is called twice for the same question.

Before it writes the result it opens again the places the shape depends on most, and fixes any whose line does not say what it claims.

Calls: [follow-code](follow-code.md), [compare-designs](compare-designs.md), [record-choice](record-choice.md)

## After

You have the result in the conversation: the change as one sentence, the parts after it, each owned item with a table of its places (file and line, read or write, what it does now, its future), what was not counted, the contracts, the dependencies, any contested choices with their pick, the choices worth recording, and the open questions. Typed alone, it reports there and stops; when another skill called it, the result goes back to that work.

It asks you nothing when run in a fresh subagent and launches no reviewers; open questions come back in the result. It does not build the shape or give code.

Nothing in your project is changed and nothing is saved, apart from the decision record that the recording skill writes for a choice you had settled.

## Judge it by

1. For each piece of data it gives an owner, it lists every current reader and writer found in your project, each with its file and line.
2. Each of those has a stated future (stays, moves, goes through a contract, or is removed); one it could not settle is an open question for you, not left out.
3. It names the parts, which depends on which, who owns what, and the contract between each pair that talks.
4. A change that adds, splits or rewires no part was told so and got no design.
5. Nothing in your code was changed; a decision record came only from `record-choice`.
