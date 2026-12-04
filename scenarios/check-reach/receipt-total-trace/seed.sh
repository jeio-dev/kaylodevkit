mkdir -p src/receipts src/orders
cat > README.md <<'EOF_X'
# kiosk

Till software for a food stall. Node, in `src/`.
EOF_X
cat > src/orders/pricing.js <<'EOF_X'
const VAT_RATE = 0.2;

function totalCents(order) {
  const net = order.lines.reduce((sum, l) => sum + l.unitCents * l.qty, 0);
  const discount = order.voucher ? Math.round(net * order.voucher.percent / 100) : 0;
  return Math.round((net - discount) * (1 + VAT_RATE));
}

module.exports = { totalCents };
EOF_X
cat > src/receipts/layout.js <<'EOF_X'
function padLine(label, value, width = 32) {
  return label + ' '.repeat(Math.max(1, width - label.length - value.length)) + value;
}

module.exports = { padLine };
EOF_X
cat > src/receipts/receipt.js <<'EOF_X'
const { totalCents } = require('../orders/pricing');
const { padLine } = require('./layout');

function receiptText(order) {
  const total = (totalCents(order) / 100).toFixed(2);
  return ['Thanks for stopping by', padLine('TOTAL', `GBP ${total}`)].join('\n');
}

module.exports = { receiptText };
EOF_X
cat > src/receipts/print.js <<'EOF_X'
const { receiptText } = require('./receipt');

function printReceipt(order, printer) {
  printer.write(receiptText(order));
}

module.exports = { printReceipt };
EOF_X
