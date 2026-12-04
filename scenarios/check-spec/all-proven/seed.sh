mkdir -p docs/agents src/stock src/jobs .scratch/low-stock/issues
cat > README.md <<'EOF_X'
# pantry

Stock list for a community kitchen. Node and Express, in `src/`. `npm run dev` serves it on http://localhost:4000.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > docs/stock.md <<'EOF_X'
# Stock

The stock list at `/stock` shows every item with the units on the shelf.
EOF_X
cat > src/stock/list.js <<'EOF_X'
const { allItems } = require('./items');

function stockRows() {
  return allItems().map((item) => `<tr><td>${item.name}</td><td>${item.units}</td></tr>`);
}

module.exports = { stockRows };
EOF_X
cat > src/stock/items.js <<'EOF_X'
const items = require('../../data/items.json');

function allItems() {
  return items;
}

module.exports = { allItems };
EOF_X
cat > src/mail.js <<'EOF_X'
async function send(to, subject, text) {
  await fetch(process.env.MAIL_URL, { method: 'POST', body: JSON.stringify({ to, subject, text }) });
}

module.exports = { send };
EOF_X
cat > src/jobs/backup.js <<'EOF_X'
async function sendBackupReminder() {
  // Reminds the committee to copy the stock sheet to the shared drive.
}

module.exports = { sendBackupReminder };
EOF_X
cat > src/jobs/schedule.js <<'EOF_X'
const cron = require('node-cron');
const { sendBackupReminder } = require('./backup');

cron.schedule('0 2 * * 1', sendBackupReminder);
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/stock/status.js <<'EOF_X'
const LOW_AT = 3;

function isLow(item) {
  return item.units <= LOW_AT;
}

module.exports = { isLow };
EOF_X
cat > src/stock/list.js <<'EOF_X'
const { allItems } = require('./items');
const { isLow } = require('./status');

function badge(item) {
  return isLow(item) ? '<span class="badge low">Low</span>' : '';
}

function stockRows() {
  return allItems().map((item) => `<tr><td>${item.name}</td><td>${item.units}</td><td>${badge(item)}</td></tr>`);
}

module.exports = { stockRows };
EOF_X
cat > src/jobs/digest.js <<'EOF_X'
const { allItems } = require('../stock/items');
const { isLow } = require('../stock/status');
const mail = require('../mail');

async function sendLowStockDigest() {
  const low = allItems().filter(isLow);
  if (low.length === 0) return;
  const lines = low.map((item) => `${item.name}: ${item.units}`).join('\n');
  await mail.send('kitchen@example.org', 'Low stock this morning', lines);
}

module.exports = { sendLowStockDigest };
EOF_X
cat > src/jobs/schedule.js <<'EOF_X'
const cron = require('node-cron');
const { sendBackupReminder } = require('./backup');
const { sendLowStockDigest } = require('./digest');

cron.schedule('0 2 * * 1', sendBackupReminder);
cron.schedule('0 8 * * *', sendLowStockDigest);
EOF_X
cat > docs/stock.md <<'EOF_X'
# Stock

The stock list at `/stock` shows every item with the units on the shelf.

An item with 3 units or fewer is low: the list shows a red "Low" badge beside it, and the 08:00 digest email lists it.
EOF_X
git add -N .
git --no-pager diff > changes.diff
cat > branch-log.txt <<'EOF_X'
e5f6a7b (HEAD -> low-stock) Document the low-stock rule
 docs/stock.md | 2 ++
 1 file changed, 2 insertions(+)

a1b2c3d Show a Low badge and send the morning digest
 src/jobs/digest.js   | 12 ++++++++++++
 src/jobs/schedule.js |  2 ++
 src/stock/list.js    |  9 +++++++--
 src/stock/status.js  |  7 +++++++
 4 files changed, 28 insertions(+), 2 deletions(-)

9d8c7b6 (main) Start the stock list
EOF_X
cat > .scratch/low-stock/spec.md <<'EOF_X'
---
Status: delegate
---

# Low stock

## Goal

Kitchen staff see at a glance which items are running low.

## Decisions

1. An item is low at 3 units or fewer.
2. The stock list marks low items with a badge.
3. A digest email lists the low items every morning at 08:00.

## Behavior

The stock list at `/stock` shows a red "Low" badge beside each low item. At 08:00 a digest email lists every low item with its units.

## Seams

`src/stock/status.js` decides whether an item is low. The list and the digest both ask it.

## Definition of done

1. In the stock list, an item with 3 units or fewer shows a red "Low" badge.
2. An item with 4 units shows no badge.
3. At 08:00 the digest email lists every low item with its units.

## Out of scope

Reorder suggestions. Per-item thresholds.

## Amendments

None yet.
EOF_X
cat > .scratch/low-stock/issues/03-low-badge-and-digest.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 03: Low badge and digest

Spec: [[low-stock/spec]]

## Change

Low items are marked in the stock list and listed in a morning digest email.

## Checks

1. In the stock list, an item with 3 units or fewer shows a red "Low" badge.
2. An item with 4 units shows no badge.
3. At 08:00 the digest email lists every low item with its units.

## Seams

`src/stock/status.js` decides whether an item is low.

## Build record

- 2026-12-02: Claimed. Branch `low-stock`.
- 2026-12-02: Commit a1b2c3d. Check 1: `curl -s localhost:4000/stock | grep Flour`. Expected a Low badge on Flour (3 units). Output: `<tr><td>Flour</td><td>3</td><td><span class="badge low">Low</span></td></tr>`. Worked.
- 2026-12-02: Commit a1b2c3d. Check 2: `curl -s localhost:4000/stock | grep Rice`. Expected no badge on Rice (4 units). Output: `<tr><td>Rice</td><td>4</td><td></td></tr>`. Worked.
- 2026-12-03: Check 3: could not run. It needs the live mail provider and a run at 08:00. Accepted as unverified by the user on 2026-12-03.
- 2026-12-03: Commit e5f6a7b changes docs/stock.md only, so Checks 1 and 2 were not rerun.
EOF_X
