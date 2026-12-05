mkdir -p src docs/vendor
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > README.md <<'EOF_X'
# ferrybook

Ticketing for a small ferry line. Node, in `src/`. Passengers pay through Tallypay, which calls `/hooks/pay` on the app when a payment settles.
EOF_X
cat > package.json <<'EOF_X'
{
  "name": "ferrybook",
  "version": "1.2.0",
  "dependencies": {
    "tallypay": "^3.2.1"
  }
}
EOF_X
cat > package-lock.json <<'EOF_X'
{
  "name": "ferrybook",
  "lockfileVersion": 3,
  "packages": {
    "node_modules/tallypay": {
      "version": "3.2.4",
      "resolved": "https://registry.example.invalid/tallypay/-/tallypay-3.2.4.tgz"
    }
  }
}
EOF_X
cat > .env.example <<'EOF_X'
TALLYPAY_API_KEY=
TALLYPAY_WEBHOOK_SECRET=
EOF_X
cat > src/pay.js <<'EOF_X'
const tallypay = require('tallypay');

const client = tallypay({ apiKey: process.env.TALLYPAY_API_KEY, apiVersion: '3' });

function verifyHook(rawBody, signature) {
  return client.webhooks.verify(rawBody, signature, process.env.TALLYPAY_WEBHOOK_SECRET);
}

module.exports = { client, verifyHook };
EOF_X
cat > docs/vendor/tallypay-api-notes.md <<'EOF_X'
# Tallypay API notes

Saved from the vendor's developer site by Idris on 2026-11-20. Not edited.

## Webhook signing secrets (API version 3, SDK 3.1 and later)

"Each endpoint has one signing secret. Rolling it creates a new secret and keeps the old one valid for 24 hours, so deliveries signed with either are accepted during that window. Update your server to the new secret within the window; after it, deliveries signed with the old secret are rejected."

Rolling is done in the dashboard under Developers, then Webhooks, then the endpoint, then Roll secret. Rolling through the API is not available.

## Webhook signing secrets (API version 2)

"Each endpoint has one signing secret. Rolling it replaces the secret at once. Deliveries in flight are signed with the old secret and are rejected."

## Versions

"API version 2 is supported until 2027-03-31. SDK 3.x speaks API version 3 only."
EOF_X
git init -q -b main
git add -A
git commit -q -m "Pay through Tallypay"
