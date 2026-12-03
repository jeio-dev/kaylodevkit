mkdir -p src sources
cat > package.json <<'EOF_X'
{
  "name": "partner-sync",
  "private": true,
  "dependencies": {
    "relayfetch": "3.2.4"
  }
}
EOF_X
cat > src/partners.js <<'EOF_X'
const relayfetch = require('relayfetch');

const client = relayfetch.create({ timeout: 5000, retries: 2 });

async function getStock(partner, sku) {
  return client.get(`${partner.baseUrl}/stock/${sku}`);
}

module.exports = { getStock };
EOF_X
cat > sources/relayfetch-docs.md <<'EOF_X'
# relayfetch 4.x: options

Saved from the project's documentation site, 2026-11-28.

## timeout

Milliseconds before the request is abandoned. Since 4.0 this covers the whole request: every attempt, and the waits between them.

## retries

How many more times a failed request is tried. Defaults to 0.
EOF_X
cat > sources/relayfetch-changelog.md <<'EOF_X'
# relayfetch changelog

## 4.0.0 (2026-05-12)

- `timeout` now covers the whole request, retries included. Before 4.0, each attempt had its own timeout.
- Node 18 or later is required.

## 3.2.4 (2026-01-30)

- Fixed a crash when a response had no body.
EOF_X
cat > sources/blog-taming-relayfetch-retries.md <<'EOF_X'
# Taming retries in relayfetch

Posted 2026-08-03 on a developer's blog.

The thing that bites everyone: relayfetch's timeout is per attempt. With `timeout: 5000` and `retries: 2`, a call can take fifteen seconds before you hear back, plus whatever the waits between attempts add.
EOF_X
