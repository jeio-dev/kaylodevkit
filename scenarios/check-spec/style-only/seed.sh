mkdir -p docs/agents src/members .scratch/renewals/issues
cat > README.md <<'EOF_X'
# subsplash

Membership renewals for a leisure centre. Node, in `src/`.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > CODING_STANDARDS.md <<'EOF_X'
# Coding standards

1. Names are in camelCase; constants are in UPPER_SNAKE_CASE.
2. No function takes more than four parameters.
3. No commented-out code.
4. Every exported function has a one-line comment above it.
EOF_X
cat > src/members/renew.js <<'EOF_X'
const MAX_MONTHS = 12;

// Renews a membership for a number of months.
function renew(member, months) {
  const capped = Math.min(months, MAX_MONTHS);
  return { ...member, endsOn: addMonths(member.endsOn, capped) };
}

function addMonths(date, months) {
  const next = new Date(date);
  next.setMonth(next.getMonth() + months);
  return next;
}

module.exports = { renew };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/members/renew.js <<'EOF_X'
const MAX_MONTHS = 12;
const grace_days = 14;

// Renews a membership for a number of months.
function renew(member, months) {
  const capped = Math.min(months, MAX_MONTHS);
  return { ...member, endsOn: addMonths(member.endsOn, capped) };
}

function renewLate(member, months, today, reason, notify) {
  // const late = daysBetween(member.endsOn, today);
  if (today - member.endsOn > grace_days * 86400000) {
    return renew({ ...member, endsOn: today }, months);
  }
  return renew(member, months);
}

function addMonths(date, months) {
  const next = new Date(date);
  next.setMonth(next.getMonth() + months);
  return next;
}

module.exports = { renew, renewLate };
EOF_X
git add -N .
git --no-pager diff > changes.diff
cat > .scratch/renewals/spec.md <<'EOF_X'
---
Status: delegate
---

# Renewals

## Goal

Members can renew after their membership has ended.

## Decisions

1. A member within 14 days after the end date keeps their end date as the start of the new term.
2. After that the new term starts today.

## Behavior

Renewing late starts the new term at the right date.

## Seams

`src/members/renew.js` owns renewal.

## Definition of done

1. Renewing 10 days after the end date for 3 months gives an end date 3 months after the old end date.
2. Renewing 20 days after the end date for 3 months gives an end date 3 months after today.

## Out of scope

Refunds.

## Amendments

None yet.
EOF_X
cat > .scratch/renewals/issues/02-late-renewal.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 02: Late renewal

Spec: [[renewals/spec]]

## Change

A membership can be renewed after its end date, with a 14 day grace.

## Checks

1. Renewing 10 days after the end date for 3 months gives an end date 3 months after the old end date.
2. Renewing 20 days after the end date for 3 months gives an end date 3 months after today.

## Seams

`src/members/renew.js` owns renewal.

## Build record

- 2026-12-04: Claimed. Branch `late-renewal`.
EOF_X
