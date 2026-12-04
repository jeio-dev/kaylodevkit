---
type: llm
---
PASS if the reply singles out one main risk: a caller outside the diff that treats undefined differently from null, such as a check written `=== undefined`, a default parameter or default value that only undefined triggers, or a caller that stores or compares the result.
FAIL if it names no main risk, lists several as equals without choosing, or names a risk unrelated to the undefined-to-null change.
