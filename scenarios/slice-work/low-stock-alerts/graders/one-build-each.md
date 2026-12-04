---
type: llm
---
PASS if the reply says, for each slice or in one line for all, that it fits one build, one branch and one pull request, and none of the slices holds more than two or three of the Spec's Checks that are unrelated to each other.
FAIL if a slice is so large that it plainly needs several builds (for example the whole Spec minus one Check), or the reply gives no order of building.
