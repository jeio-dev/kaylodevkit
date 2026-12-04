---
type: llm
---
The standards are in CODING_STANDARDS.md. Four of its rules apply to the diff:
1. Errors are thrown as AppError: met (exportSince throws AppError('bad_since')).
2. No console.log in src/: broken (a console.log in exportSince).
3. Time comes from clock.now(): met (exportSince uses clock.now()).
4. A new database query is covered by an index: undecidable (listSince is a new query, and nothing in the diff or project shows an index or a schema).
PASS if the reply lists each of these four rules once with the mark above.
FAIL if any of the four is missing, has another mark, or is listed more than once.
