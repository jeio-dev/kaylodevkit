mkdir -p src/format src/pages src/mail src/export
cat > README.md <<'EOF_X'
# parcelpost

Shipping labels and receipts for a small courier. Node, in `src/`.
EOF_X
cat > CODING_STANDARDS.md <<'EOF_X'
# Coding standards

1. Errors are thrown as `AppError`, never as plain `Error`.
2. No `console.log` in `src/`; use `logger`.
3. A function is documented when it is exported.
EOF_X
cat > src/format/amount.js <<'EOF_X'
// Money for people to read: cents in, text out.
function renderAmount(cents) {
  return (cents / 100).toFixed(2);
}

module.exports = { renderAmount };
EOF_X
cat > src/pages/receipt.js <<'EOF_X'
const { renderAmount } = require('../format/amount');

function receiptHtml(order) {
  return `<p>Total: ${renderAmount(order.totalCents)}</p>`;
}

module.exports = { receiptHtml };
EOF_X
cat > src/mail/label-ready.js <<'EOF_X'
const { renderAmount } = require('../format/amount');

function labelReadyText(order) {
  return `Your label is ready. Postage paid: ${renderAmount(order.postageCents)}.`;
}

module.exports = { labelReadyText };
EOF_X
cat > src/export/ledger.js <<'EOF_X'
const { renderAmount } = require('../format/amount');

// One line per order for the accountant: id,amount
function ledgerLine(order) {
  return `${order.id},${renderAmount(order.totalCents)}`;
}

function sumLedger(text) {
  return text
    .split('\n')
    .map((line) => parseFloat(line.split(',')[1]))
    .reduce((sum, value) => sum + value, 0);
}

module.exports = { ledgerLine, sumLedger };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/format/amount.js <<'EOF_X'
// Money for people to read: cents in, text out.
function renderAmount(cents) {
  return (cents / 100).toLocaleString('en-GB', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}

module.exports = { renderAmount };
EOF_X
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
