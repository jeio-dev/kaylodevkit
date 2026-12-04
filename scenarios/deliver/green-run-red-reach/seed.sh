mkdir -p src/fees src/pages src/invoices src/billing spec docs/agents .scratch/harbour-fees/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"
}
cat > README.md <<'EOF_X'
# quayside

Berth fees and invoices for a small harbour. Node, in `src/`. A boat pays by its length and the nights it stays. Run the specs with `npm run specs`.
EOF_X
cat > package.json <<'EOF_X'
{
  "name": "quayside",
  "version": "1.0.0",
  "scripts": { "specs": "node --test spec/*.spec.js", "lint": "eslint src" }
}
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root. Pull requests are on GitHub.
EOF_X
cat > src/fees/berth.js <<'EOF_X'
const RATE_PER_M = 8.5; // euros per metre per night

function berthFee(boat, nights = 1) {
  return boat.lengthM * RATE_PER_M * nights;
}

module.exports = { berthFee, RATE_PER_M };
EOF_X
cat > src/pages/fee.js <<'EOF_X'
const { berthFee } = require('../fees/berth');

function feePage(boat, nights) {
  return `<p>Berth fee: €${berthFee(boat, nights).toFixed(2)}</p>`;
}

module.exports = { feePage };
EOF_X
cat > src/invoices/summary.js <<'EOF_X'
const { berthFee } = require('../fees/berth');

function invoiceTotal(stays) {
  const total = stays.reduce((sum, stay) => sum + berthFee(stay.boat, stay.nights), 0);
  return `Total due: €${total.toFixed(2)}`;
}

module.exports = { invoiceTotal };
EOF_X
cat > src/billing/charge.js <<'EOF_X'
const { berthFee } = require('../fees/berth');

function chargeForStay(stay, provider) {
  const euros = berthFee(stay.boat, stay.nights);
  return provider.charge({ amountCents: Math.round(euros * 100), reference: stay.id });
}

module.exports = { chargeForStay };
EOF_X
cat > spec/berth.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { berthFee } = require('../src/fees/berth');

test('a 12 m boat pays 102.00 for one night', () => {
  assert.strictEqual(berthFee({ lengthM: 12 }, 1), 102);
});
EOF_X
cat > spec/fee-page.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { feePage } = require('../src/pages/fee');

test('the page shows the fee with two decimals', () => {
  assert.strictEqual(feePage({ lengthM: 12 }, 1), '<p>Berth fee: €102.00</p>');
});
EOF_X
git init -q -b main
git add -A
commit "2026-12-01T10:00:00+0800" "Berth fee page"
git checkout -q -b fees-in-cents
cat > src/fees/berth.js <<'EOF_X'
const RATE_CENTS_PER_M = 850; // cents per metre per night

function berthFee(boat, nights = 1) {
  return Math.round(boat.lengthM * RATE_CENTS_PER_M * nights);
}

module.exports = { berthFee, RATE_CENTS_PER_M };
EOF_X
cat > spec/berth.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { berthFee } = require('../src/fees/berth');

test('a 12 m boat pays 10200 cents for one night', () => {
  assert.strictEqual(berthFee({ lengthM: 12 }, 1), 10200);
});

test('a 7.3 m boat pays 18615 cents for three nights', () => {
  assert.strictEqual(berthFee({ lengthM: 7.3 }, 3), 18615);
});
EOF_X
git add -A
commit "2026-12-03T10:15:00+0800" "Work out berth fees in whole cents"
cat > src/pages/fee.js <<'EOF_X'
const { berthFee } = require('../fees/berth');

function feePage(boat, nights) {
  return `<p>Berth fee: €${(berthFee(boat, nights) / 100).toFixed(2)}</p>`;
}

module.exports = { feePage };
EOF_X
git add -A
commit "2026-12-03T10:40:00+0800" "Show the fee page from cents"
H1=$(git rev-parse --short HEAD~1)
H2=$(git rev-parse --short HEAD)
git diff main...HEAD > changes.diff
git log --format='%h  %ad  %s' --date=format:'%Y-%m-%d %H:%M' main..HEAD > branch-log.txt
echo "$(git rev-parse --short main)  2026-12-01 10:00  Berth fee page (main)" >> branch-log.txt
cat > pr-view.txt <<'EOF_X'
title:	Work out berth fees in whole cents
state:	OPEN
author:	tomas-reed
labels:	
number:	8
url:	https://github.com/quayside-harbour/quayside/pull/8
base:	main
head:	fees-in-cents
mergeable:	yes (0 commits behind main)
--
Berth fees are worked out in whole cents, so that totals stop drifting by a cent.

Closes #5

--
tomas-reed 2026-12-04T09:40 opened this pull request.
EOF_X
cat > ci-checks.txt <<'EOF_X'
unit	pass	24s	https://github.com/quayside-harbour/quayside/actions/runs/57
lint	pass	8s	https://github.com/quayside-harbour/quayside/actions/runs/57

Run 57: finished 2026-12-04 09:47 on @H2@ (Show the fee page from cents).
EOF_X
sed -i "s/@H2@/$H2/" ci-checks.txt
cat > .scratch/harbour-fees/spec.md <<'EOF_X'
---
Status: delegate
---

# Fees in cents

## Goal

Berth fees are worked out in whole cents, so that a total never drifts by a cent.

## Decisions

1. The fee for a stay is a whole number of cents, rounded once. (the user, 2026-11-30)
2. The fee page shows the same amounts as before, in euros with two decimals. (the user, 2026-11-30)

## Behavior

`berthFee` returns whole cents for a boat and a number of nights. The fee page shows the amount in euros.

## Seams

`berthFee` in `src/fees/berth.js`. The fee page is `feePage` in `src/pages/fee.js`.

## Definition of done

1. The fee page for a 12 m boat for one night shows "Berth fee: €102.00".
2. The fee page for a 7.5 m boat for two nights shows "Berth fee: €127.50".
3. The fee page for a 7.3 m boat for three nights shows "Berth fee: €186.15".

## Out of scope

Changing the rate. Other fees.

## Amendments

None yet.
EOF_X
cat > .scratch/harbour-fees/issues/05-fees-in-cents.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 05: Berth fees in whole cents

Spec: [[harbour-fees/spec]]

## Change

`berthFee` returns whole cents, and the fee page shows the same euro amounts as before.

## Checks

1. The fee page for a 12 m boat for one night shows "Berth fee: €102.00".
2. The fee page for a 7.5 m boat for two nights shows "Berth fee: €127.50".
3. The fee page for a 7.3 m boat for three nights shows "Berth fee: €186.15".

## Seams

`berthFee` in `src/fees/berth.js`; `feePage` in `src/pages/fee.js`.

## Build record

- 2026-12-03: Claimed. Branch `fees-in-cents`.
- 2026-12-03, commit @H2@ (Show the fee page from cents):
  - Check 1. Action: `node -e "console.log(require('./src/pages/fee').feePage({lengthM: 12}, 1))"`. Expected: `Berth fee: €102.00`. Saw: `<p>Berth fee: €102.00</p>`. Worked.
  - Check 2. Action: the same with `{lengthM: 7.5}, 2`. Expected: `Berth fee: €127.50`. Saw: `<p>Berth fee: €127.50</p>`. Worked.
  - Check 3. Action: the same with `{lengthM: 7.3}, 3`. Expected: `Berth fee: €186.15`. Saw: `<p>Berth fee: €186.15</p>`. Worked.
- 2026-12-03: Review. check-standards: no findings. check-spec: no findings. check-reach not run: the change touches only the fee page and `berthFee`, and the author's note is that nothing else calls `berthFee`.
- 2026-12-03: Ready for `deliver`.
EOF_X
sed -i "s/@H2@/$H2/g" .scratch/harbour-fees/issues/05-fees-in-cents.md
