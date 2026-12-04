mkdir -p src/format src/pages src/mail src/export src/reconcile spec
cat > README.md <<'EOF_X'
# invoicer

Invoices for freelancers. Node, in `src/`. Run the specs with `npm test`.
EOF_X
cat > src/format/money.js <<'EOF_X'
// Cents in, text for people out.
function formatMoney(cents) {
  return (cents / 100).toFixed(2);
}

module.exports = { formatMoney };
EOF_X
cat > src/pages/invoice.js <<'EOF_X'
const { formatMoney } = require('../format/money');

function invoicePage(invoice) {
  return `<h1>Invoice ${invoice.number}</h1><p>Total due: ${formatMoney(invoice.totalCents)}</p>`;
}

module.exports = { invoicePage };
EOF_X
cat > src/mail/receipt.js <<'EOF_X'
const { formatMoney } = require('../format/money');

function receiptText(invoice) {
  return `Thank you. We received ${formatMoney(invoice.totalCents)} for invoice ${invoice.number}.`;
}

module.exports = { receiptText };
EOF_X
cat > src/export/csv.js <<'EOF_X'
const { formatMoney } = require('../format/money');

function csvField(value) {
  const text = String(value);
  return /[",\n]/.test(text) ? `"${text.replace(/"/g, '""')}"` : text;
}

function invoicesCsv(invoices) {
  const rows = invoices.map((i) => [i.number, i.client, formatMoney(i.totalCents)].map(csvField).join(','));
  return ['number,client,total', ...rows].join('\n');
}

module.exports = { invoicesCsv, csvField };
EOF_X
cat > src/reconcile/match.js <<'EOF_X'
// Matches bank lines to invoices by the amount in cents held in the database.
function matchPayment(line, invoices) {
  return invoices.find((i) => i.totalCents === line.amountCents);
}

module.exports = { matchPayment };
EOF_X
cat > spec/money.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { formatMoney } = require('../src/format/money');
const { invoicePage } = require('../src/pages/invoice');
const { receiptText } = require('../src/mail/receipt');
const { invoicesCsv } = require('../src/export/csv');
const { matchPayment } = require('../src/reconcile/match');

const big = { number: 'A-7', client: 'Birch Ltd', totalCents: 129900 };
const small = { number: 'A-8', client: 'Oak Ltd', totalCents: 4250 };

test('formatMoney puts a thousands separator in 129900 cents', () => {
  assert.strictEqual(formatMoney(129900), '1,299.00');
});

test('the invoice page shows the total as 1,299.00', () => {
  assert.match(invoicePage(big), /1,299\.00/);
});

test('the receipt email shows the amount as 1,299.00', () => {
  assert.match(receiptText(big), /1,299\.00/);
});

test('the csv export quotes a total that has a thousands separator', () => {
  assert.strictEqual(invoicesCsv([big]).split('\n')[1], 'A-7,Birch Ltd,"1,299.00"');
});

test('the csv export leaves a total without a separator unquoted', () => {
  assert.strictEqual(invoicesCsv([small]).split('\n')[1], 'A-8,Oak Ltd,42.50');
});

test('matchPayment finds an invoice by amount in cents', () => {
  assert.strictEqual(matchPayment({ amountCents: 4250 }, [big, small]), small);
});
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/format/money.js <<'EOF_X'
// Cents in, text for people out, with a thousands separator.
function formatMoney(cents) {
  return (cents / 100).toLocaleString('en-GB', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
}

module.exports = { formatMoney };
EOF_X
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
cat > branch-log.txt <<'EOF_X'
3be19f0 (HEAD -> thousands) Put a thousands separator in formatted money
 src/format/money.js | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

0c4a2e8 (main) Start the invoicing app
EOF_X
cat > run-output.txt <<'EOF_X'
Run on 2026-12-04 at 11:02, at commit 3be19f0, everything in spec/.

$ npm test
✔ formatMoney puts a thousands separator in 129900 cents (0.9ms)
✔ the invoice page shows the total as 1,299.00 (0.4ms)
✔ the receipt email shows the amount as 1,299.00 (0.3ms)
✔ the csv export quotes a total that has a thousands separator (0.5ms)
✔ the csv export leaves a total without a separator unquoted (0.2ms)
✔ matchPayment finds an invoice by amount in cents (0.2ms)
ℹ tests 6
ℹ pass 6
ℹ fail 0
EOF_X
