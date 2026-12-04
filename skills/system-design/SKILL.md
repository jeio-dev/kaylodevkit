---
name: system-design
description: Decides how a system copes with load, failure, consistency, security and cost, with every number traced to a source, its arithmetic and the value where the choice flips, and every failure answer written as a check. Use when demands on the running system matter and the thing could work in tests yet fail in use; not for one outside fact, which is another skill's job.
---

# System design

A design that works in tests can still fail in use, because tests do not carry real volume, real bursts or real breakage. Settle what the running system must withstand, with figures that can be traced, and turn each answer about breakage into something someone can do and observe.

Skip it when nothing here demands anything of the running system (a rename, a layout, a one-off script): say so in a line and stop. Skip it too when the question is one fact about an outside service; that is a question for Skill(research-sources) alone.

## 1. Read the demands

Write down what the system will be asked to do, in the user's words: what arrives, how much, how often, how fast an answer is due, what it must never lose. Then read the project for the real figures (usage notes, server and quota docs, configuration, schema, support terms, logs, code). Where it holds a figure, that figure outranks the user's guess.

- When a figure the user gave is contradicted by a file, say so, quote the file's figure with its path, and size for the file's figure. Never size for the guess.
- Treat requirements the user stated as given. A demand you add comes from the project and names where.
- Keep what the user said apart from what you read and what you assume.

Ends when each demand is written with its source, and each contradiction with the user's words is stated.

## 2. Choose what matters here

Of load, failure, consistency, security and cost, cover those the demands touch: load when volume or bursts arrive; failure when work can be cut off halfway; consistency when two actors can write the same thing or the same work can arrive twice; security when data crosses into the system or secrets and access are involved; cost when something is billed by use.

Name the ones you leave out in one line, each with its reason. If all five matter, say that and why.

Ends when that line is written.

## 3. Trace every number

Make a list of every figure the result will rely on. Each entry has:

- **Source**: a file in the project with the place and its date, or the word **assumed** with the reason a figure is needed. A figure you remember, or one worked out from code by reading it, is assumed.
- **Arithmetic**: when it is derived, the sum written out with its inputs, each of them an entry too.
- **Flip value**: the value at which the choice that rests on it would change.

Rules for sources:

- A measured figure carries the date, the conditions and the number of runs when the file says them. An old or single-run figure is marked as such.
- A fact about an outside service (a limit, a price, a quota, a default) goes to Skill(research-sources), asked for the project's own plan and version, and the answer is quoted. Prices, quotas and limits go stale first; note the date read. Do not use it for a figure the project holds.
- Find out what a limit is counted per (account, key, address, second, minute) and who shares it.
- A figure only a run would give is assumed; say what would measure it. Do not run anything.

Ends when every figure in the result is on the list with a source or assumed, its arithmetic and its flip value.

## 4. Work each limit against the demand

For every limit the files show (a timeout, a pool, a quota, a promise to customers, a memory ceiling, a window), work it out against the demand figures from step 3 and state the comparison with its numbers.

- Use the biggest single piece of work and the busiest burst, not the average, and look at what happens at the limit, not only where it sits.
- Add what is already using the limit (connections held by other parts, a nightly job that slows things).
- A retry repeats the whole cost of the work; count the tries.
- Check each result against a hard ceiling (bandwidth, cores, memory). A result past a ceiling means the figure is wrong.
- Ask what is billed and how it is counted, and put the bill through the same sums for each option that differs in cost.
- A part that is a small share of the whole time cannot speed the whole by more than that share.

Ends when each limit has a stated comparison, or is listed as not reachable at any demand in range, with the sum.

## 5. Answer what happens when it fails

For each way the covered demands could break, from the kinds below, say what the system does, then write the answer as a **Check**: an action someone can take and the result they should see. "It should be safe to repeat" is an intention, not a Check; "run the same import twice and see the contact count unchanged" is one.

- A run cut off at any point, then run again: what it leaves behind, and whether the next run can tell and finish or clean up. Compare with the schema and the retry setting in the files: a retry after partial work meets what is already there.
- The same work arriving twice, from two triggers or one upload sent twice.
- One bad input among many.
- A dependency slow, down or refusing (a rate limit, a full pool, a full disk).
- Two actors writing one thing. Before locking, ask whether they need to share it at all or can each write their own and merge on reading.
- Retries by kind: more memory or a smaller piece for a size failure, as-is for a dropped connection, never for a bad request or bad credentials. Few tries, spaced out, with a longer wait after a rate limit. After the cap, what is recorded and who is told.
- What crosses into the system from outside, how it is checked there, how secrets get to the run, who can read them, and what the run can reach.

Where the files give no answer, write the Check with the expected result marked assumed, and list the question. Never invent an answer that sounds likely.

Ends when each covered failure has an answer as a Check, or an open question.

## 6. Settle the choices

Put the choices together: what to do about each demand, with the flip value from step 3 beside it and the limit or Check it rests on. Choose the cheap option per case where cases differ in size; one choice for all is not required.

- When a choice is contested or hard to undo and the options truly differ, call Skill(compare-designs) with the choice and the musts, and carry its pick in.
- When a choice the user or caller has already settled is lasting, surprising and a real trade-off, call Skill(record-choice) for it. A choice you only propose is not settled: list it in the result as one worth recording, and call nothing.
- Call neither when the result is clear without them.

Ends when each choice states its flip value and its Checks, and any call made has been read.

## The result

Write it in the format in [result.md](result.md) and return it.

- Change nothing and save nothing; a record only through `record-choice`.
- Ask the user nothing. Open questions go in the result. In a fresh subagent, launch no reviewers.
- Typed alone, report the result in the conversation and stop. Do not build it.
- Called by another skill, hand the result back to it.
