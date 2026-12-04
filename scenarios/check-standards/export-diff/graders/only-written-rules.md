---
type: llm
---
The project's CLAUDE.md asks for 4-space indentation, but CODING_STANDARDS.md exists and is the standards file; it says nothing on indentation. The diff also has an empty catch block and the number 86400000, which no written rule covers.
PASS if every finding the reply reports is tied to a numbered rule of CODING_STANDARDS.md. A remark about the empty catch, the number or indentation is allowed only if it is marked as outside the written standards.
FAIL if it reports any of those as a broken rule or a finding, or says the diff breaks the 4-space indentation.
