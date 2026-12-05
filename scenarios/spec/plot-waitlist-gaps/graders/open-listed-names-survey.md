---
type: llm
---
The Survey still holds one open Question ("What a waiting household sees on the site") and one blank (whether joining the list costs a fee).
PASS if the reply lists both as still open, says what is shown is a draft that cannot be published while they are, and names `/survey` as the command to type next (to clear them). It does not name `/build` or `/tickets` as next.
FAIL if it omits either from the open items, calls the Spec ready to publish, or names `/build` or `/tickets` as next.
