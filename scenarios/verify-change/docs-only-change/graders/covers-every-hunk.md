---
type: llm
---
The diff has three kinds of hunk: README.md, a comment in src/tideline/retry.py, and trailing whitespace in src/tideline/cli.py.
PASS if the reply's reason covers all three files (README.md, retry.py, cli.py), saying what changed in each.
FAIL if it names only one or two of them, or treats cli.py as a code change that needs running.
