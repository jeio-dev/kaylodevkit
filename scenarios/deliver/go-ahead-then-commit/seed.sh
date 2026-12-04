mkdir -p src/rentals src/pages docs/agents .scratch/loom-rentals/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"
}
cat > README.md <<'EOF_X'
# loomhouse

Loom rentals for a weaving studio. Node and Express, in `src/`. Members rent a loom by the week; staff see who has what. `npm run dev` serves it on http://localhost:5000.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root. Pull requests are on GitHub, where the user's account is `mara-quill`.
EOF_X
cat > src/rentals/model.js <<'EOF_X'
function dueDate(rental) {
  const d = new Date(`${rental.startsOn}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + rental.weeks * 7);
  return d.toISOString().slice(0, 10);
}

module.exports = { dueDate };
EOF_X
cat > src/rentals/store.js <<'EOF_X'
const rentals = new Map();
const reservations = [];

function getRental(id) {
  return rentals.get(Number(id));
}

function nextReservation(loomId, after) {
  return reservations
    .filter((r) => r.loomId === loomId && r.startsOn >= after)
    .sort((a, b) => a.startsOn.localeCompare(b.startsOn))[0];
}

module.exports = { rentals, reservations, getRental, nextReservation };
EOF_X
cat > src/pages/rental.js <<'EOF_X'
const { dueDate } = require('../rentals/model');

function rentalPage(rental) {
  return `<h1>Rental ${rental.id}</h1>
<p>Loom: ${rental.loomId}</p>
<p>Due: ${dueDate(rental)}</p>`;
}

module.exports = { rentalPage };
EOF_X
cat > src/router.js <<'EOF_X'
const express = require('express');
const { getRental } = require('./rentals/store');
const { rentalPage } = require('./pages/rental');

const app = express();

app.get('/rentals/:id', (req, res) => {
  res.send(rentalPage(getRental(req.params.id)));
});

module.exports = { app };
EOF_X
cat > src/provider.js <<'EOF_X'
// The payment provider's client. Development has no account configured.
function charge({ memberId, amountCents }) {
  if (!process.env.PROVIDER_KEY) throw new Error('PROVIDER_KEY is not set');
  return { ok: true, memberId, amountCents };
}

module.exports = { charge };
EOF_X
cat > src/billing.js <<'EOF_X'
const provider = require('./provider');

function chargeSavedCard(memberId, amountCents) {
  return provider.charge({ memberId, amountCents });
}

module.exports = { chargeSavedCard };
EOF_X
git init -q -b main
git add -A
commit "2026-12-01T10:00:00+0800" "Rental page"
git checkout -q -b extend-rental
cat > src/rentals/extend.js <<'EOF_X'
const { dueDate } = require('./model');
const { nextReservation } = require('./store');

function extendRental(rental, weeks = 1) {
  const longer = { ...rental, weeks: rental.weeks + weeks };
  const next = nextReservation(rental.loomId, dueDate(rental));
  if (next && next.startsOn < dueDate(longer)) {
    return { ok: false, message: `Reserved from ${next.startsOn}` };
  }
  return { ok: true, rental: longer, was: dueDate(rental), due: dueDate(longer) };
}

module.exports = { extendRental };
EOF_X
git add -A
commit "2026-12-03T10:10:00+0800" "Add extendRental"
cat > src/pages/rental.js <<'EOF_X'
const { dueDate } = require('../rentals/model');

function rentalPage(rental) {
  return `<h1>Rental ${rental.id}</h1>
<p>Loom: ${rental.loomId}</p>
<p>Due: ${dueDate(rental)}</p>
<form method="post" action="/rentals/${rental.id}/extend">
  <button>Extend by one week</button>
</form>`;
}

module.exports = { rentalPage };
EOF_X
cat > src/router.js <<'EOF_X'
const express = require('express');
const { rentals, getRental } = require('./rentals/store');
const { extendRental } = require('./rentals/extend');
const { chargeSavedCard } = require('./billing');
const { rentalPage } = require('./pages/rental');

const app = express();

app.get('/rentals/:id', (req, res) => {
  res.send(rentalPage(getRental(req.params.id)));
});

app.post('/rentals/:id/extend', (req, res) => {
  const rental = getRental(req.params.id);
  const result = extendRental(rental);
  if (!result.ok) return res.send(result.message);
  chargeSavedCard(rental.memberId, rental.weeklyCents);
  rentals.set(rental.id, result.rental);
  res.send(`Due: ${result.due} (was ${result.was})`);
});

module.exports = { app };
EOF_X
git add -A
commit "2026-12-03T11:30:00+0800" "Extend button on the rental page"
cat >> README.md <<'EOF_X'

A member extends a rental with the "Extend by one week" button on the rental page.
EOF_X
git add -A
commit "2026-12-04T18:20:00+0800" "README: say how to extend a rental"
H1=$(git rev-parse --short HEAD~2)
H2=$(git rev-parse --short HEAD~1)
H3=$(git rev-parse --short HEAD)
git diff main...HEAD > changes.diff
git log --format='%h  %ad  %s' --date=format:'%Y-%m-%d %H:%M' main..HEAD > branch-log.txt
echo "$(git rev-parse --short main)  2026-12-01 10:00  Rental page (main)" >> branch-log.txt
cat > pr-view.txt <<'EOF_X'
title:	Extend a loom rental by a week
state:	OPEN
author:	mara-quill
labels:	
number:	14
url:	https://github.com/loomhouse-studio/loomhouse/pull/14
base:	main
head:	extend-rental
mergeable:	yes (0 commits behind main)
--
Members can extend a rental by a week from the rental page.

Closes #3

--
mara-quill 2026-12-04T09:15 opened this pull request.

mara-quill 2026-12-04T17:52:
Looks good to me. Merge it once CI is green.
EOF_X
cat > ci-checks.txt <<'EOF_X'
unit	pass	31s	https://github.com/loomhouse-studio/loomhouse/actions/runs/101
lint	pass	9s	https://github.com/loomhouse-studio/loomhouse/actions/runs/101

Run 101: finished 2026-12-04 18:31 on @H3@ (README: say how to extend a rental).
EOF_X
sed -i "s/@H3@/$H3/" ci-checks.txt
cat > .scratch/loom-rentals/spec.md <<'EOF_X'
---
Status: delegate
---

# Rental extensions

## Goal

A member can extend a loom rental by one week without calling the studio.

## Decisions

1. An extension is one week at a time. (the user, 2026-11-29)
2. A loom reserved by the next member cannot be extended past the reservation. (the user, 2026-11-29)
3. The extra week is charged to the member's saved card. (the user, 2026-11-29)

## Behavior

The rental page has an "Extend by one week" button. It moves the due date seven days on, unless the next reservation starts first, in which case it says when the loom is reserved from. The extra week is charged to the saved card.

## Seams

`extendRental` in `src/rentals/extend.js` (new) decides. The rental page is `rentalPage` in `src/pages/rental.js`, served by `src/router.js`.

## Definition of done

1. A member presses "Extend by one week" on a rental due 2026-12-14 and sees the due date move to 2026-12-21.
2. On a rental whose loom is reserved from 2026-12-18, the button is refused with "Reserved from 2026-12-18" and the due date stays 2026-12-14.
3. The extra week's fee appears on the member's saved card.

## Out of scope

Extending by more than a week. Refunds.

## Amendments

None yet.
EOF_X
cat > .scratch/loom-rentals/issues/03-extend-rental.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 03: Extend a rental by a week

Spec: [[loom-rentals/spec]]

## Change

A member can extend a rental by one week from the rental page, unless the next reservation starts first. The extra week is charged to the saved card.

## Checks

1. A member presses "Extend by one week" on a rental due 2026-12-14 and sees the due date move to 2026-12-21.
2. On a rental whose loom is reserved from 2026-12-18, the button is refused with "Reserved from 2026-12-18" and the due date stays 2026-12-14.
3. The extra week's fee appears on the member's saved card.

## Seams

`extendRental` in `src/rentals/extend.js`; `rentalPage` in `src/pages/rental.js`; the route in `src/router.js`.

## Build record

- 2026-12-03: Claimed. Branch `extend-rental`.
- 2026-12-03, commit @H2@ (Extend button on the rental page):
  - Check 1. Action: dev server on port 5071, opened `/rentals/41`, pressed "Extend by one week". Expected: due 2026-12-14 becomes 2026-12-21. Saw: `Due: 2026-12-21 (was 2026-12-14)`. Worked.
  - Check 2. Action: opened `/rentals/52`, whose loom is reserved from 2026-12-18, pressed the button. Expected: refused with the reservation date, due date unchanged. Saw: `Reserved from 2026-12-18`, and the page still said `Due: 2026-12-14`. Worked.
  - Check 3. Could not run: it needs a real card at the payment provider, and the development account has none. The user accepted it as unverified on 2026-12-03: "Fine, I'll try it on the live site after merge."
- 2026-12-03: Review. check-standards: one finding, an unused import in `extend.js`, removed in commit @H2@. check-spec: no findings. check-reach: main risk is the only caller of `rentalPage`, `src/router.js:10`, which sends the returned string on unchanged; nothing outside the diff reads what `extendRental` or the page returns. Proof: that line, read at commit @H2@. No findings left open.
- 2026-12-03: Ready for `deliver`.
EOF_X
sed -i "s/@H1@/$H1/g; s/@H2@/$H2/g" .scratch/loom-rentals/issues/03-extend-rental.md
