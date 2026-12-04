mkdir -p docs/agents src/lockers .scratch/lockers/issues
cat > README.md <<'EOF_X'
# lockerroom

Locker rentals for a gym. Node, in `src/`.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/lockers/rent.js <<'EOF_X'
function rent(locker, memberId, until) {
  return { ...locker, memberId, until };
}

module.exports = { rent };
EOF_X
cat > .scratch/lockers/spec.md <<'EOF_X'
---
Status: delegate
---

# Lockers

## Goal

Members rent a locker for a month at a time.

## Decisions

1. A rental lasts one calendar month.
2. A member holds at most one locker.

## Behavior

The locker page shows free lockers and lets a member rent one.

## Seams

`src/lockers/rent.js` owns renting.

## Definition of done

1. A member who rents locker 14 sees "Locker 14 until" and the date one month ahead on their account page.
2. A member who already holds a locker cannot rent a second one and sees "You already have a locker."

## Out of scope

Payments.

## Amendments

None yet.
EOF_X
cat > .scratch/lockers/issues/01-rent-a-locker.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Rent a locker

Spec: [[lockers/spec]]

## Change

A member can rent a free locker for a month.

## Checks

1. A member who rents locker 14 sees "Locker 14 until" and the date one month ahead on their account page.

## Build record

- 2026-12-01: Claimed. Branch `rent-a-locker`.
- 2026-12-02: Check 1 worked by hand on the dev server. Merged: https://github.com/acme-clubs/lockerroom/pull/9.
EOF_X
cat > .scratch/lockers/issues/02-one-locker-each.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 02: One locker each

Spec: [[lockers/spec]]

## Change

A member who already holds a locker cannot rent a second one.

## Checks

1. A member who already holds a locker cannot rent a second one and sees "You already have a locker."

## Build record

- 2026-12-03: Claimed. Branch `one-locker-each`.
- 2026-12-04: Check 1 worked by hand on the dev server: second rent refused with "You already have a locker."
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Start
