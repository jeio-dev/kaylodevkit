# tickets

A Spec turned into Tickets, each with its Checks under the Spec's own numbers and what blocks it, shown to you with every Check word for word before anything is published, and, after the Spec is amended, with each open Ticket judged against it.

## Before

Your Spec is agreed but too big for one build, for example eight Checks across a page, an email and a report, or the Spec was amended after its Tickets were made and you want them brought in line. Only you start it, by typing `/tickets` and the Spec.

- The Spec must be agreed. On a draft with open questions it makes no Tickets and tells you to type `/spec` first.
- If you type it with no Spec named, it takes the one you were just working on, or asks which.
- To see how work could be cut without anything being published, ask Claude to slice it instead. This command publishes what it cuts, on your yes.
- It reads everything from the tracker, so a fresh session can run it.

## During

It reads the Spec and its Tickets from the tracker. Issues and comments written by other people are reported to you as information and not acted on. It never edits the Spec.

For a Spec with no Tickets, it has the work cut into slices that each work end to end, and makes a Ticket of each. A Check that only a person can show goes in a Ticket for a person, marked `hands-on`. It then does not trust the cut: it sets every Check against the Spec's own words, counts that each one sits in exactly one Ticket or is listed apart, and tests each blocker.

For a Spec that already has Tickets, it judges every open Ticket against the Spec as it reads now: still matches, corrected with the reason, or declined with the reason. A Check that was added or changed since gets a new Ticket. A Ticket that is done is never rewritten; new work goes in a new Ticket. A Ticket blocked by one that will be declined stays blocked, and you are asked whether to rewire it or say the block no longer matters.

It then stops once, with the breakdown: the Tickets, what blocks each, and every live Check word for word beside the Ticket that holds it. Checks in no Ticket are listed apart with the reason. Nothing is published or saved before your yes. A correction from you is made and shown again.

After the yes it publishes the Tickets with their blockers, reads each back, and counts again from what was saved.

Calls: [slice-work](slice-work.md), [track-work](track-work.md)

## After

The Tickets are in your tracker, each with its Spec link, blockers, Change and Checks, and the `hands-on` ones marked for a person. After an amendment, corrections are recorded with their reasons, declined Tickets are marked and new ones added. The Spec is untouched. You get the list with links, the count that shows no Check was lost, and anything waiting on you, such as a block to rewire.

Next: type `/build` in a fresh session, once for each Ticket, starting with those nothing blocks.

## Judge it by

1. At the pause it showed every Check of the Spec word for word beside the Ticket that holds it, listed any Check no Ticket holds with the reason, and made a `hands-on` Ticket for work only a person can do.
2. Each Ticket shows what blocks it, and only what it needs; a Ticket whose blocker was declined was raised with you to rewire, not rewired silently.
3. Nothing was published before your yes, and typed on a draft Spec with open decisions it made no Tickets and told you to type `spec` first.
4. After an amendment, each open Ticket was judged (still matches, corrected with the reason, or declined), added Checks got a Ticket, and finished Tickets were left as they were.
5. Each Ticket as published holds its Spec link, its blockers, its Change and its Checks under the Spec's numbers, and it ended by naming `build` for you to type in a fresh session per Ticket.

1. At the pause it showed every Check of the Spec word for word beside the Ticket that holds it, listed any Check no Ticket holds with the reason, and made a `hands-on` Ticket for work only a person can do.
2. Each Ticket shows what blocks it, and only what it needs; a Ticket whose blocker was declined was raised with you to rewire, not rewired silently.
3. Nothing was published before your yes, and typed on a draft Spec with open decisions it made no Tickets and told you to type `spec` first.
4. After an amendment, each open Ticket was judged (still matches, corrected with the reason, or declined), added Checks got a Ticket, and finished Tickets were left as they were.
5. Each Ticket as published holds its Spec link, its blockers, its Change and its Checks under the Spec's numbers, and it ended by naming `build` for you to type in a fresh session per Ticket.
