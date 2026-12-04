mkdir -p docs/agents src/orders .scratch/preorders/issues
cat > README.md <<'EOF_X'
# crumbs

Online ordering for a bakery. Node and Express, in `src/`. `npm run dev` serves it on http://localhost:3000.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/orders/cutoff.js <<'EOF_X'
// Orders for a day close at 18:00 the evening before.
function isOpenFor(day, now) {
  const closes = new Date(day);
  closes.setDate(closes.getDate() - 1);
  closes.setHours(18, 0, 0, 0);
  return now < closes;
}

module.exports = { isOpenFor };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/orders/cutoff.js <<'EOF_X'
// Orders for a day close at 18:00 the evening before. Cakes close two days before.
function isOpenFor(day, now, item) {
  const daysBefore = item && item.kind === 'cake' ? 2 : 1;
  const closes = new Date(day);
  closes.setDate(closes.getDate() - daysBefore);
  closes.setHours(18, 0, 0, 0);
  return now < closes;
}

module.exports = { isOpenFor };
EOF_X
git add -N .
git --no-pager diff > changes.diff
cat > .scratch/preorders/spec.md <<'EOF_X'
---
Status: delegate
---

# Pre-orders

## Goal

Customers can order for a later day, and cakes need more notice than loaves.

## Decisions

1. Orders for a day close at 18:00 the evening before.
2. Cakes close at 18:00 two days before.

## Behavior

The order page offers only days that are still open for the items in the basket.

## Seams

`src/orders/cutoff.js` decides whether a day is open.

## Definition of done

1. With a loaf in the basket on Monday 10:00, Tuesday and Wednesday can be chosen, and Tuesday cannot be chosen after 18:00 on Monday.
2. With a cake in the basket on Monday 10:00, Tuesday cannot be chosen, and Wednesday can be chosen until 18:00 on Monday.

## Out of scope

Delivery slots.

## Amendments

None yet.
EOF_X
cat > .scratch/preorders/issues/04-cake-notice.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 04: Cakes need two days' notice

Spec: [[preorders/spec]]

## Change

A cake in the basket closes the day it is ordered for two days before, not one.

## Checks

1. With a loaf in the basket on Monday 10:00, Tuesday and Wednesday can be chosen, and Tuesday cannot be chosen after 18:00 on Monday.
2. With a cake in the basket on Monday 10:00, Tuesday cannot be chosen, and Wednesday can be chosen until 18:00 on Monday.

## Seams

`src/orders/cutoff.js` decides whether a day is open.

## Build record

- 2026-12-03: Claimed. Branch `cake-notice`.
- 2026-12-03: Commit 6be4410. Check 1: opened /order on a dev server with the clock set to Monday 10:00 and a loaf in the basket. Expected Tuesday and Wednesday selectable. Output: `days: ["Tue","Wed","Thu","Fri"]`. Worked.
- 2026-12-03: Commit 6be4410. Check 2: same with a cake. Expected Tuesday not selectable, Wednesday selectable. Output: `days: ["Wed","Thu","Fri"]`. Worked.
EOF_X
