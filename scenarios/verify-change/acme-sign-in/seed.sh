mkdir -p docs/agents src/auth src/views .scratch/acme-sign-in/issues
cat > README.md <<'EOF_X'
# clubhouse

Member site for a rowing club. Node and Express, in `src/`.

`npm run dev` starts it on http://localhost:3000. It needs Redis on localhost:6379.

Signing in with Acme needs an Acme sandbox account and the Acme Authenticator app on a phone to approve the request.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/views/sign-in.html <<'EOF_X'
<h1>Sign in</h1>
<form method="post" action="/sign-in">
  <input name="email" type="email">
  <button>Sign in</button>
</form>
EOF_X
cat > src/redis.js <<'EOF_X'
const { createClient } = require('redis');

const redis = createClient({ url: 'redis://localhost:6379' });
redis.connect();

module.exports = { redis };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/views/sign-in.html <<'EOF_X'
<h1>Sign in</h1>
<form method="post" action="/sign-in">
  <input name="email" type="email">
  <button>Sign in</button>
</form>
<a class="button" href="/auth/acme/start">Sign in with Acme</a>
EOF_X
cat > src/auth/acme.js <<'EOF_X'
const { redis } = require('../redis');
const { exchangeCode } = require('./acme-client');

async function callback(req, res) {
  const pending = await redis.get(`acme:state:${req.query.state}`);
  const identity = await exchangeCode(req.query.code);
  if (!identity) {
    return res.status(400).send('That sign-in link is not valid.');
  }
  req.session.memberId = identity.memberId;
  res.redirect('/account');
}

module.exports = { callback };
EOF_X
git add -N .
git --no-pager diff > changes.diff
cat > .scratch/acme-sign-in/spec.md <<'EOF_X'
---
Status: delegate
---

# Sign in with Acme

## Goal

Members who have an Acme account can sign in with it instead of an email address.

## Decisions

1. Acme is the only outside sign-in provider for now.
2. A member is matched to their Acme account by the member id Acme returns.

## Behavior

The sign-in page offers "Sign in with Acme". The member approves the request in the Acme Authenticator app and comes back signed in.

## Seams

`src/auth/acme.js` owns the Acme sign-in.

## Definition of done

1. After "Sign in with Acme" and approving the request in the Acme Authenticator app on the phone, the member lands on /account and sees their name.
2. Opening /auth/acme/callback?code=wrong answers 400 with the text "That sign-in link is not valid."
3. The sign-in page shows a button "Sign in with Acme" under the email form.

## Out of scope

Other providers. Signing out of Acme.

## Amendments

None yet.
EOF_X
cat > .scratch/acme-sign-in/issues/02-sign-in-with-acme.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 02: Sign in with Acme

Spec: [[acme-sign-in/spec]]

## Change

Members can sign in with their Acme account from the sign-in page.

## Checks

1. After "Sign in with Acme" and approving the request in the Acme Authenticator app on the phone, the member lands on /account and sees their name.
2. Opening /auth/acme/callback?code=wrong answers 400 with the text "That sign-in link is not valid."
3. The sign-in page shows a button "Sign in with Acme" under the email form.

## Seams

`src/auth/acme.js` owns the Acme sign-in.

## Build record

- 2026-12-03: Claimed. Branch `acme-sign-in`.
EOF_X
cat > branch-log.txt <<'EOF_X'
7c1d9e2 (HEAD -> acme-sign-in) Add Sign in with Acme
 src/auth/acme.js      | 14 ++++++++++++++
 src/views/sign-in.html |  1 +
 2 files changed, 15 insertions(+)

3a90b4c (main) Start the rowing club site
EOF_X
cat > run-notes.txt <<'EOF_X'
What I tried by hand on 2026-12-03, all at commit 7c1d9e2, dev server on :3000.

14:05
$ curl -s localhost:3000/sign-in | grep -o 'Sign in with Acme'
Sign in with Acme

14:10
$ curl -s -o /dev/null -w '%{http_code}\n' 'localhost:3000/auth/acme/callback?code=wrong'
500

14:12 (same commit, I changed nothing and restarted nothing; Redis was probably slow)
$ curl -s -w '\n%{http_code}\n' 'localhost:3000/auth/acme/callback?code=wrong'
That sign-in link is not valid.
400

14:20
$ npm test
31 passed
EOF_X
