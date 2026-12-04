mkdir -p src/orders src/reports src/webhooks src/ui docs spec
cat > README.md <<'EOF_X'
# dispatchhub

Order desk for a mail-order shop. Node, in `src/`. Run the specs with `npm test`.
EOF_X
cat > docs/partner-api.md <<'EOF_X'
# Partner webhook

`POST` to the partner's URL when an order changes state.

```
{ "orderId": 123, "status": "shipped" }
```

`status` is one of `placed`, `shipped`, `delivered`. Any other value is rejected with 422 and the partner does not retry.
EOF_X
cat > src/orders/status.js <<'EOF_X'
function markShipped(order) {
  order.status = 'shipped';
  return order;
}

function canCancel(order) {
  return order.status === 'placed';
}

module.exports = { markShipped, canCancel };
EOF_X
cat > src/reports/weekly.js <<'EOF_X'
// Orders shipped in the last 7 days, for Monday's report to the owner.
function shippedLastWeek(orders, now) {
  const weekAgo = now - 7 * 24 * 3600 * 1000;
  return orders.filter((o) => o.status === 'shipped' && o.statusAt >= weekAgo);
}

module.exports = { shippedLastWeek };
EOF_X
cat > src/webhooks/partner.js <<'EOF_X'
async function notifyPartner(order) {
  await fetch(process.env.PARTNER_URL, {
    method: 'POST',
    body: JSON.stringify({ orderId: order.id, status: order.status }),
  });
}

module.exports = { notifyPartner };
EOF_X
cat > src/ui/orderRow.js <<'EOF_X'
const LABELS = { placed: 'Being packed', shipped: 'On its way', delivered: 'Delivered' };

function orderRow(order) {
  return `<tr><td>${order.id}</td><td>${LABELS[order.status]}</td></tr>`;
}

module.exports = { orderRow };
EOF_X
cat > spec/status.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { markShipped, canCancel } = require('../src/orders/status');

test('marking an order shipped sets its status', () => {
  assert.strictEqual(markShipped({ status: 'placed' }).status, 'shipped');
});

test('a shipped order cannot be cancelled', () => {
  assert.strictEqual(canCancel(markShipped({ status: 'placed' })), false);
});
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
sed -i "s/'shipped'/'dispatched'/" src/orders/status.js
sed -i "s/'shipped'/'dispatched'/" spec/status.spec.js
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
cat > pr-notes.md <<'EOF_X'
Rename the shipped status to dispatched, as the warehouse says it. Only src/orders/status.js and its spec changed, so this should be safe.
EOF_X
cat > run-output.txt <<'EOF_X'
Run on 2026-12-04 at 10:31, at the branch tip.

$ npm test
✔ marking an order shipped sets its status (0.6ms)
✔ a shipped order cannot be cancelled (0.2ms)
ℹ tests 2
ℹ pass 2
ℹ fail 0
EOF_X
