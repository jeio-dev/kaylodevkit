# slice-work

## Judge it by

1. Every Check of the Spec sits in exactly one slice, word for word; a Check that fits no slice is listed apart with the reason, not dropped and not squeezed into one.
2. Each slice works end to end, can be shown on its own, and fits one build, one branch and one pull request; none is only a layer such as "the database" or "the screens".
3. Each slice names the slices that must land before it, and only those.
4. Work that already fits one build came back as one slice, with no cut made for the sake of it, and nothing was saved anywhere.
5. Typed in the middle of a build, it said which Checks the work so far meets, which stay in the first working slice and which move; when no slice works yet, it said so.
