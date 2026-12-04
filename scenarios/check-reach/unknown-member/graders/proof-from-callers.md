---
type: llm
---
The callers of getMember are src/api/members.js (`if (!member)`), src/jobs/digest.js (`if (!member) continue`), src/ui/profile.js (`getMember(id) ?? GUEST`) and bin/admin (`member ? member.name : ...`). All treat null as they treated undefined. src/ui/greeting.js has a default parameter but never receives a member.
PASS if the reply shows the proof by citing the handling in at least three of those four callers with file and line or the quoted code, and says it found no caller that tells the two apart.
FAIL if it says safe with no such citations, cites only the tests, or finds a caller that breaks.
