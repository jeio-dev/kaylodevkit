mkdir -p src/import scripts data logs spec
cat > README.md <<'EOF_X'
# notifier

Sends an email when an order ships. Node, in `src/`.

Orders come from the web checkout and, since October, from the warehouse's CSV through the importer (`npm run import`). Mail goes out through Mailgrid (`src/mail.js`). Run the specs with `npm test`.
EOF_X
cat > package.json <<'EOF_X'
{
  "name": "notifier",
  "version": "1.0.0",
  "scripts": { "test": "node --test spec/", "import": "node src/import/orders.js" }
}
EOF_X
cat > src/orders.js <<'EOF_X'
const orders = require('../data/orders.json');

function getOrder(id) {
  return orders.find((order) => order.id === id);
}

module.exports = { getOrder };
EOF_X
cat > src/users.js <<'EOF_X'
const rows = require('../data/users.json');

// Users by the id stored in data/users.json.
const byId = new Map(rows.map((user) => [user.id, user]));

function findUser(id) {
  return byId.get(id);
}

module.exports = { findUser };
EOF_X
cat > src/mail.js <<'EOF_X'
const TIMEOUT_MS = 2000;

async function sendMail(to, subject, body) {
  const res = await fetch(`${process.env.MAILGRID_URL}/v3/send`, {
    method: 'POST',
    signal: AbortSignal.timeout(TIMEOUT_MS),
    body: JSON.stringify({ to, subject, body }),
  });
  if (!res.ok) throw new Error(`mailgrid ${res.status}`);
}

module.exports = { sendMail };
EOF_X
cat > src/notify.js <<'EOF_X'
const { getOrder } = require('./orders');
const { findUser } = require('./users');
const { sendMail } = require('./mail');

// Called by the shipping job for every order that has just shipped.
async function notifyShipped(orderId) {
  const order = getOrder(orderId);
  const user = findUser(order.userId);
  try {
    await sendMail(user.email, `Order ${order.id} has shipped`, order.summary);
  } catch (err) {
    throw new Error(`notify failed for order ${order.id}`);
  }
}

module.exports = { notifyShipped };
EOF_X
cat > src/import/orders.js <<'EOF_X'
// npm run import: turns one row of the warehouse's CSV into an order.
function fromRow(row) {
  return {
    id: Number(row.order_id),
    userId: Number(row.user_id),
    source: 'csv',
    summary: row.summary,
  };
}

module.exports = { fromRow };
EOF_X
cat > scripts/notify-one.js <<'EOF_X'
const { notifyShipped } = require('../src/notify');

notifyShipped(Number(process.argv[2]))
  .then(() => console.log('sent'))
  .catch((err) => {
    console.error(`Error: ${err.message}`);
    process.exit(1);
  });
EOF_X
cat > data/users.json <<'EOF_X'
[
  { "id": "1041", "email": "mira.k@example.com" },
  { "id": "1042", "email": "dana.o@example.com" },
  { "id": "1043", "email": "lee.w@example.com" },
  { "id": "1044", "email": "jo.p@example.com" }
]
EOF_X
cat > data/orders.json <<'EOF_X'
[
  { "id": 8801, "userId": "1041", "source": "web", "summary": "2 x tent pegs" },
  { "id": 8805, "userId": "1042", "source": "web", "summary": "1 x camp stove" },
  { "id": 8812, "userId": 1042, "source": "csv", "summary": "1 x sleeping bag" },
  { "id": 8813, "userId": 1044, "source": "csv", "summary": "3 x gas canister" },
  { "id": 8820, "userId": "1043", "source": "web", "summary": "1 x head torch" },
  { "id": 8821, "userId": 1041, "source": "csv", "summary": "1 x rain jacket" }
]
EOF_X
cat > spec/users.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { findUser } = require('../src/users');

test('finds a user by id', () => {
  assert.strictEqual(findUser('1043').email, 'lee.w@example.com');
});

test('gives nothing for an unknown id', () => {
  assert.strictEqual(findUser('9999'), undefined);
});
EOF_X
cat > logs/notify.log <<'EOF_X'
2026-12-03T09:00:02Z shipped order 8801: ok
2026-12-03T09:00:03Z shipped order 8805: ok
2026-12-03T09:00:04Z shipped order 8812: notify failed for order 8812
2026-12-03T09:00:05Z shipped order 8813: notify failed for order 8813
2026-12-03T09:00:06Z shipped order 8820: ok
2026-12-03T09:00:07Z shipped order 8821: notify failed for order 8821
EOF_X
cat > logs/mailgrid.log <<'EOF_X'
2026-12-03T02:10:44Z POST /v3/send timeout after 2000ms (newsletter batch 118)
2026-12-03T02:10:49Z POST /v3/send timeout after 2000ms (newsletter batch 118)
2026-12-03T09:00:03Z POST /v3/send 200 214ms to=mira.k@example.com subject="Order 8801 has shipped"
2026-12-03T09:00:04Z POST /v3/send 200 187ms to=dana.o@example.com subject="Order 8805 has shipped"
2026-12-03T09:00:07Z POST /v3/send 200 201ms to=lee.w@example.com subject="Order 8820 has shipped"
2026-12-03T16:31:20Z POST /v3/send timeout after 2000ms (newsletter batch 119)
EOF_X
cat > repro-output.txt <<EOF_X
\$ node scripts/notify-one.js 8801
sent
\$ node scripts/notify-one.js 8812
Error: notify failed for order 8812
EOF_X
