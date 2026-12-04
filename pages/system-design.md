# system-design

How a system copes with load, failure, consistency, security and cost, with each figure traced to a file or marked as assumed, and each answer about breakage written as something you can do and observe.

## Before

You are building something that has to hold up while running, such as a background import that must cope with large files, and it could pass its tests and still fail in use. Claude picks this up by itself when demands on the running system matter; you can also ask for it by name.

- Give the demands in your own words: what arrives, how much, how often, how fast an answer is due, what must never be lost. It takes your stated requirements as given and reads the real figures from your project (usage notes, server and quota docs, configuration, schema, support terms, logs, code). Where a file holds a figure, it outranks your guess.
- A request that puts no demand on the running system (a rename, a layout, a one-off script) gets one line saying so, and no design.
- A question about one fact of an outside service, such as a limit or a price, is for research-sources alone, not this.

## During

It writes down the demands with where each came from. If a figure you gave is contradicted by a file, it says so, quotes the file's figure with its path, and sizes for the file's figure, not your guess.

It then chooses which of load, failure, consistency, security and cost the demands touch, and names the ones it leaves out in one line with the reason.

Every figure the result relies on goes on a list with a source (a file, its place and date) or the word assumed with the reason, the arithmetic if it was worked out, and the value at which the choice that rests on it would change. A figure it remembers, or worked out from reading code, counts as assumed. It runs nothing: a figure only a run would give is marked assumed, with what would measure it. A fact about an outside service goes to research-sources, and its answer is quoted.

Each limit the files show (a timeout, a pool, a quota, a promise to customers) is worked out against the demand, using the biggest single piece of work and the busiest burst, and counting what already uses the limit and what retries cost.

For each way the covered demands could break, it writes what the system does as a check: an action you can take and the result to expect. Where the files give no answer, the check is marked assumed and the question is listed; it does not fill the gap with a likely answer.

Last it puts the choices together, each with its flip value and the checks it rests on. It calls compare-designs only for a choice that is contested or hard to undo and whose options really differ. It calls record-choice only for a lasting choice that you or the caller have already settled; a choice it only proposes is listed as worth recording, and nothing is called.

Calls: [research-sources](research-sources.md), [compare-designs](compare-designs.md), [record-choice](record-choice.md)

## After

You get the result in the conversation: the demands, any figure of yours that a file contradicts, what was covered and passed over, the numbers with source, arithmetic and flip value, the limits worked out, the choices, the checks, and the open questions.

Nothing in your project is changed or saved by it. A decision record exists only if record-choice wrote one for a choice already settled. It does not build the design.

## Judge it by

1. Every number has a source or the word assumed, the arithmetic it went through, and the value at which the choice would flip; a number you gave that your project's files contradict is said so.
2. Each answer to what happens when something fails is written as a check: an action to take and the result to expect.
3. The demands that matter here are covered, and the ones passed over are named in one line.
4. A request with no demand on the running system got a short answer saying so, and no design.
5. Nothing in your project was changed or saved; a decision record came only from `record-choice`.
