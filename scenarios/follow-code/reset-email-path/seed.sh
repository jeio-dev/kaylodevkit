mkdir -p src/routes src/services src/events/handlers src/mailer-client config
cat > README.md <<'EOF_X'
# accounts-api

Sign-up, sign-in and password resets for the app. Express, in `src/`.
EOF_X
cat > src/app.js <<'EOF_X'
const express = require('express');

const app = express();
app.use(express.json());
app.use('/api', require('./routes/auth'));

module.exports = app;
EOF_X
cat > src/routes/auth.js <<'EOF_X'
const express = require('express');
const { requestReset } = require('../services/password');

const router = express.Router();

router.post('/password/forgot', async (req, res) => {
  await requestReset(req.body.email);
  res.status(202).end();
});

module.exports = router;
EOF_X
cat > src/services/password.js <<'EOF_X'
const crypto = require('crypto');
const db = require('../db');
const events = require('../events');

async function requestReset(email) {
  const user = await db.users.findByEmail(email);
  if (!user) return;
  const token = crypto.randomBytes(32).toString('hex');
  await db.resetTokens.insert({ userId: user.id, token });
  events.emit('password.reset_requested', { userId: user.id, token });
}

module.exports = { requestReset };
EOF_X
cat > src/db.js <<'EOF_X'
const { Pool } = require('pg');

const pool = new Pool();

module.exports = {
  users: {
    findByEmail: async (email) => (await pool.query('select * from users where email = $1', [email])).rows[0],
  },
  resetTokens: {
    insert: ({ userId, token }) => pool.query('insert into reset_tokens (user_id, token) values ($1, $2)', [userId, token]),
  },
};
EOF_X
cat > src/events/index.js <<'EOF_X'
const handlers = require('../../config/handlers.json');

function emit(name, payload) {
  for (const file of handlers[name] || []) {
    require(`./handlers/${file}`)(payload);
  }
}

module.exports = { emit };
EOF_X
cat > config/handlers.json <<'EOF_X'
{
  "password.reset_requested": ["send-reset-email", "audit-log"],
  "user.created": ["send-welcome-email", "audit-log"]
}
EOF_X
cat > src/events/handlers/send-reset-email.js <<'EOF_X'
const mailer = require('../../mailer-client');

module.exports = async function sendResetEmail({ userId, token }) {
  await mailer.send('reset-password', userId, { link: `https://app.example.com/reset/${token}` });
};
EOF_X
cat > src/events/handlers/send-welcome-email.js <<'EOF_X'
const mailer = require('../../mailer-client');

module.exports = async function sendWelcomeEmail({ userId }) {
  await mailer.send('welcome', userId, {});
};
EOF_X
cat > src/events/handlers/audit-log.js <<'EOF_X'
module.exports = function auditLog(payload) {
  console.log(JSON.stringify({ at: new Date().toISOString(), ...payload, token: undefined }));
};
EOF_X
cat > src/mailer-client/index.js <<'EOF_X'
// Wraps the client generated from mailer.proto (npm run generate). The mail
// service itself is run by the platform team.
const { MailerClient } = require('./mailer_grpc_pb');

const client = new MailerClient(process.env.MAILER_ADDR);

module.exports = {
  send: (template, userId, vars) => client.send({ template, userId, vars: JSON.stringify(vars) }),
};
EOF_X
