mkdir -p config src
cat > config/default.json <<'EOF_X'
{ "payments": { "baseUrl": "https://pay.example.com", "timeoutMs": 30000 } }
EOF_X
cat > config/production.json <<'EOF_X'
{ "payments": { "timeoutMs": 10000 } }
EOF_X
cat > src/payments.js <<'EOF_X'
const config = require('./config');

const timeoutMs = Number(process.env.PAYMENTS_TIMEOUT_MS) || config.payments.timeoutMs;

async function charge(order) {
  return fetch(`${config.payments.baseUrl}/charges`, {
    method: 'POST',
    body: JSON.stringify(order),
    signal: AbortSignal.timeout(timeoutMs),
  });
}

module.exports = { charge };
EOF_X
cat > src/config.js <<'EOF_X'
const base = require('../config/default.json');
const env = process.env.NODE_ENV === 'production' ? require('../config/production.json') : {};

module.exports = { ...base, ...env };
EOF_X
