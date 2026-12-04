# slice-work

Work that is too big for one build, cut into slices that each work end to end, with every Check of your Spec placed word for word in exactly one slice, the ones that fit none listed apart, and the order to build them in.

## Before

Your work is too big for one build, for example a Spec with eight Checks that spans a settings page, an email and a dashboard, or a build is partway through and has outgrown its Ticket, and you want it cut into pieces you can build and check one at a time. Claude picks this up by itself when work needs more than one build; you can also ask for it by name.

- Give the Spec or the Ticket. With only a description, it first writes the Checks it infers from it, marked as inferred, and slices against those.
- If nothing is given and the conversation holds no work, the result says so and nothing is cut.
- Work that already fits one build comes back as one slice holding every Check, with the reason it was not cut.
- To divide a system into parts, or to decide who owns which data, ask for that instead: slices cut work in time, not a system in space.

## During

It looks at what the work touches in your project before judging its size. It then finds the path of each Check, meaning what a person does and sees and the places in the code it crosses, and notes what Checks share.

It cuts so that each slice gives something you could try through the real surface, however narrow, and is not a layer such as "the database" or "the screens". A slice that you could not show anything from is joined to the one that uses it. Each fits one build, one branch and one pull request. Preparation that makes the change easier goes first, as a slice of its own only if it can be proved alone. A change that must reach many callers at once is cut as the new form beside the old, callers moved in batches, and the old form removed last; batches that cannot pass alone share one branch and one pull request, and the slice says so.

It puts each Check in exactly one slice, copied word for word with its number. A Check that fits no slice is listed apart with the reason and who can settle it, such as one that contradicts the Spec's Out of scope; it is not dropped or squeezed into a slice, and it does not decide for you which side gives way.

Each slice names the slices that must land before it, and only those: another slice blocks it only if it cannot be shown without that slice's work. Among slices free to start, the one with the bigger unknown goes earlier.

When a build is already under way, it reads the branch's changes, test output and any build record, and says for each Check whether it is met, not met or not shown, and gives the evidence for each met Check. It then names the first slice that works end to end, which Checks stay in it and which move to later slices. If no slice works yet, it says so and names the smallest finish that would make one.

Before it writes the result it counts the Checks, sets each placed one against its original, and tests each blocker again. It asks you nothing: an open question comes back in its result.

## After

You get the result in the conversation: the slices in the order to build them, each with its Checks, how it is shown to work, what must land before it and its size; the Checks placed in no slice, with reasons; the count that shows nothing was lost; and, for work under way, which Checks are met and which move. Typed alone, it reports there and stops; when another skill called it, the result goes back to that work.

Nothing in your project is created or changed, the slices are not saved anywhere, and nothing is built.

## Judge it by

1. Every Check of the Spec sits in exactly one slice, word for word; a Check that fits no slice is listed apart with the reason, not dropped and not squeezed into one.
2. Each slice works end to end, can be shown on its own, and fits one build, one branch and one pull request; none is only a layer such as "the database" or "the screens".
3. Each slice names the slices that must land before it, and only those.
4. Work that already fits one build came back as one slice, with no cut made for the sake of it, and nothing was saved anywhere.
5. Typed in the middle of a build, it said which Checks the work so far meets, which stay in the first working slice and which move; when no slice works yet, it said so.
