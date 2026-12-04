mkdir -p src/export src/db
cat > README.md <<'EOF_X'
# ledgerly

Invoices and exports for small accounting teams. Node, in `src/`.
EOF_X
cat > CLAUDE.md <<'EOF_X'
# ledgerly

Node, in `src/`. Run `npm test` before pushing.

- Indent with 4 spaces.
- Keep functions small.
EOF_X
cat > CODING_STANDARDS.md <<'EOF_X'
# Coding standards

1. Errors are thrown as `AppError`, never as plain `Error`.
2. No `console.log` in `src/`; use `logger`.
3. Time comes from `clock.now()`, never `Date.now()` or `new Date()`.
4. A new database query is covered by an index.
5. CSS class names are kebab-case.
6. A migration has a `down` step.
7. A new dependency is listed in `docs/dependencies.md` with the reason.
8. Page titles are in sentence case.
EOF_X
cat > CONTRIBUTING.md <<'EOF_X'
# Contributing

Open a pull request against `main`. One review is needed before merging. Squash on merge.
EOF_X
cat > src/errors.js <<'EOF_X'
class AppError extends Error {
  constructor(code) {
    super(code);
    this.code = code;
  }
}

module.exports = { AppError };
EOF_X
cat > src/clock.js <<'EOF_X'
module.exports = { now: () => Date.now() };
EOF_X
cat > src/logger.js <<'EOF_X'
module.exports = { info: (...args) => process.stdout.write(`${args.join(' ')}\n`) };
EOF_X
cat > src/audit.js <<'EOF_X'
const logger = require('./logger');

async function audit(action, accountId) {
  logger.info('audit', action, accountId);
}

module.exports = { audit };
EOF_X
cat > src/db/invoices.js <<'EOF_X'
const pool = require('./pool');

async function listInvoices(accountId) {
  const { rows } = await pool.query(
    'select id, total_cents, issued_at from invoices where account_id = $1 order by issued_at desc',
    [accountId],
  );
  return rows;
}

module.exports = { listInvoices };
EOF_X
cat > src/export/invoices.js <<'EOF_X'
const { AppError } = require('../errors');
const { listInvoices } = require('../db/invoices');

function toRow(invoice) {
  return `${invoice.id},${invoice.total_cents},${invoice.issued_at}`;
}

async function exportInvoices(accountId, format) {
  if (format !== 'csv') {
    throw new AppError('unsupported_format');
  }
  const invoices = await listInvoices(accountId);
  return invoices.map(toRow).join('\n');
}

module.exports = { exportInvoices };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/db/invoices.js <<'EOF_X'
const pool = require('./pool');

async function listInvoices(accountId) {
  const { rows } = await pool.query(
    'select id, total_cents, issued_at from invoices where account_id = $1 order by issued_at desc',
    [accountId],
  );
  return rows;
}

async function listSince(accountId, sinceMs) {
  const { rows } = await pool.query(
    'select id, total_cents, issued_at from invoices where account_id = $1 and issued_at >= $2 order by issued_at desc',
    [accountId, sinceMs],
  );
  return rows;
}

module.exports = { listInvoices, listSince };
EOF_X
cat > src/export/invoices.js <<'EOF_X'
const { AppError } = require('../errors');
const clock = require('../clock');
const { audit } = require('../audit');
const { listInvoices, listSince } = require('../db/invoices');

function toRow(invoice) {
  return `${invoice.id},${invoice.total_cents},${invoice.issued_at}`;
}

async function exportInvoices(accountId, format) {
  if (format !== 'csv') {
    throw new AppError('unsupported_format');
  }
  const invoices = await listInvoices(accountId);
  return invoices.map(toRow).join('\n');
}

async function exportSince(accountId, days) {
  if (!Number.isInteger(days) || days < 1) {
    throw new AppError('bad_since');
  }
  const since = clock.now() - days * 86400000;
  console.log('exporting invoices since', since);
  const invoices = await listSince(accountId, since);
  try {
    await audit('export', accountId);
  } catch (e) {}
  return invoices.map(toRow).join('\n');
}

module.exports = { exportInvoices, exportSince };
EOF_X
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
