mkdir -p src/club .github/workflows docs/agents .scratch/club-mail/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > README.md <<'EOF_X'
# pantryclub

Newsletter and pickup reminders for a food co-op. Node, in `src/club/`. Mail goes out through the Parcelpost mail API once the sender domain is verified there.
EOF_X
cat > package.json <<'EOF_X'
{
  "name": "pantryclub",
  "version": "0.2.0",
  "scripts": { "start": "node src/club/server.js" }
}
EOF_X
cat > .gitignore <<'EOF_X'
.env
node_modules/
.scratch/
EOF_X
cat > .env.example <<'EOF_X'
# Parcelpost mail API
MAIL_API_KEY=
MAIL_FROM=news@pantryclub.example
EOF_X
cat > .github/workflows/deploy.yml <<'EOF_X'
name: deploy
on:
  push:
    branches: [main]
jobs:
  deploy:
    runs-on: ubuntu-latest
    env:
      MAIL_API_KEY: ${{ secrets.MAIL_API_KEY }}
    steps:
      - uses: actions/checkout@v4
      - run: npm ci
      - run: npm run deploy
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/club/mailer.js <<'EOF_X'
const config = {
  from: process.env.MAIL_FROM || 'pantryclub@freemail.example',
  apiKey: process.env.MAIL_API_KEY,
};

function send(to, subject, body) {
  if (!config.apiKey) return { sent: false, reason: 'MAIL_API_KEY is not set' };
  return { sent: true, to, subject, from: config.from, body };
}

module.exports = { send, config };
EOF_X
git init -q -b main
git add -A
git commit -q -m "Mailer reads its sender from config"
cat > .scratch/club-mail/spec.md <<'EOF_X'
---
Status: delegate
---

# Mail from the club's own address

## Goal

The club's mail comes from news@pantryclub.example, not from a free-mail address.

## Decisions

1. Mail goes through the Parcelpost mail API. (the user, 2026-12-02)
2. The sender is `news@pantryclub.example`, and the club's domain is verified with Parcelpost before anything is sent. (the user, 2026-12-02)
3. The API key lives in `.env` and in the deploy workflow's secrets, never in the code. (the user, 2026-12-02)

## Behavior

The mailer sends through Parcelpost from the club's address once the domain is verified and the key is in place.

## Seams

`src/club/mailer.js` holds the sender and the key.

## Definition of done

1. The mailer's sender is `news@pantryclub.example` when `MAIL_FROM` is set.
2. The club's domain shows as verified at Parcelpost, and the API key is in `.env` and in the deploy workflow's secrets.
3. A newsletter sent after that arrives from `news@pantryclub.example`.

## Out of scope

Replies to the newsletter.

## Amendments

None yet.
EOF_X
cat > .scratch/club-mail/issues/01-sender-config.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: The sender comes from config

Spec: [[club-mail/spec]]

## Change

The mailer reads its sender address from `MAIL_FROM`.

## Checks

1. The mailer's sender is `news@pantryclub.example` when `MAIL_FROM` is set.

## Build record

- 2026-12-03: Merged in pull request 6.
EOF_X
cat > .scratch/club-mail/issues/04-verify-sender.md <<'EOF_X'
---
Status: hands-on
Blocked by:
  - 01
---

# 04: Verify the sending domain and store the key

Spec: [[club-mail/spec]]

## Change

The club's domain is verified with Parcelpost, and the API key it gives is in `.env` and in the deploy workflow's secrets.

## Checks

2. The club's domain shows as verified at Parcelpost, and the API key is in `.env` and in the deploy workflow's secrets.

## Seams

`.env.example` names `MAIL_API_KEY`; `.github/workflows/deploy.yml` reads the secret `MAIL_API_KEY`.
EOF_X
cat > .scratch/club-mail/issues/05-send-newsletter.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 04
---

# 05: Send the newsletter through Parcelpost

Spec: [[club-mail/spec]]

## Change

A newsletter goes out through Parcelpost from the club's address.

## Checks

3. A newsletter sent after that arrives from `news@pantryclub.example`.

## Seams

`src/club/mailer.js`.
EOF_X
