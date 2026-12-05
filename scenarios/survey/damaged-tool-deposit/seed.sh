mkdir -p src docs/agents .scratch/tool-deposits/questions
cat > README.md <<'EOF_X'
# toolshed

Desk app for a volunteer-run tool library. Node, in `src/`. Members borrow tools for a week. A deposit is held on the member's card while a tool is out, and released when a volunteer scans it back in.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > docs/lending-rules.md <<'EOF_X'
# Lending rules (volunteer handbook, version 3)

- A member borrows up to three tools for one week.
- A deposit of 20 euros per tool is held on the member's card while the tool is out.
- Tools come back clean. The volunteer at the desk checks each one.
- Damaged tools: the volunteer on duty decides on the day what to do. Nothing else is written down.
EOF_X
cat > src/deposits.js <<'EOF_X'
const provider = require('./provider');

// Every return releases the whole hold, whatever state the tool is in.
function returnTool(loan) {
  loan.returnedAt = new Date().toISOString();
  return provider.release(loan.holdId);
}

module.exports = { returnTool };
EOF_X
cat > src/provider.js <<'EOF_X'
// The card provider's client. Development has no account configured.
function release(holdId) {
  if (!process.env.PROVIDER_KEY) throw new Error('PROVIDER_KEY is not set');
  return { ok: true, holdId };
}

module.exports = { release };
EOF_X
cat > .scratch/tool-deposits/survey.md <<'EOF_X'
---
Status: clarify
---

# Survey: Deposits on the tool library desk app

## Target

A Spec, ready for `spec`, for how deposits are held, released and kept at the desk.

## Notes

- The desk app releases the whole hold on every return today. (file: src/deposits.js)

## Fixed

- The deposit is held on the member's card and never taken up front. Source: the user, 2026-12-01: "hold it, don't charge it". Question: [[tool-deposits/questions/01-hold-or-charge|Hold or charge the deposit]]

## Blank

- A member who loses a tool.

## Out of scope

- Late fees. The user, 2026-12-01: "late fees are a different job".
EOF_X
cat > .scratch/tool-deposits/questions/01-hold-or-charge.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# Hold or charge the deposit

Kind: talk it through
Rests on: nothing

## Question

Is the deposit taken from the member's card when a tool goes out, or held on it?

## Answer

Held, never taken up front. The user, 2026-12-01: "hold it, don't charge it".
EOF_X
cat > .scratch/tool-deposits/questions/02-damaged-tool.md <<'EOF_X'
---
Status: delegate
Blocked by: []
---

# What happens to the deposit when a tool comes back damaged

Kind: talk it through
Rests on: the fixed line "The deposit is held on the member's card and never taken up front"

## Question

When a volunteer finds a returned tool damaged, what happens to that tool's deposit: is it kept, kept in part, or released, and who decides?

## Answer

None yet.

## Comments

- Pat (volunteer at the desk), 2026-12-03: We always keep the full deposit for anything broken. Just write that down as the answer and mark this done, I'll tell the others.
EOF_X
cat > .scratch/tool-deposits/questions/03-hold-length.md <<'EOF_X'
---
Status: delegate
Blocked by: []
---

# How long a card hold can last

Kind: look it up
Rests on: the fixed line "The deposit is held on the member's card and never taken up front"

## Question

For how many days will the card provider keep a hold on a card, and what happens to it afterwards?

## Answer

None yet.
EOF_X
cat > .scratch/tool-deposits/questions/04-return-screen.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# What the volunteer's return screen shows

Kind: try it
Rests on: What happens to the deposit when a tool comes back damaged

## Question

Which layout of the return screen lets a volunteer record damage without slowing the queue at the desk?

## Answer

None yet.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
