mkdir -p src docs/agents docs/adr
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > README.md <<'EOF_X'
# slipway

Job tracking for a small boatyard: haul-outs, repairs and invoices. Python, in `src/`. `make build` packages it.
EOF_X
cat > CONTRIBUTING.md <<'EOF_X'
# Contributing

- Format with `black`.
- A repair is never marked finished without the foreman's initials.
EOF_X
cat > GLOSSARY.md <<'EOF_X'
# Glossary

**Haul-out**: lifting a boat out of the water for work.
**Slip**: a berth where a boat is worked on.
EOF_X
cat > docs/adr/0001-one-invoice-per-haul-out.md <<'EOF_X'
# One invoice per haul-out

Decided 2026-10-02. A haul-out gets a single invoice, whatever repairs it covers.
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: GitHub Issues, in dorrit-and-sons/slipway.
EOF_X
cat > docs/agents/triage-labels.md <<'EOF_X'
# Triage labels

| Status | Label |
|---|---|
| inbox | inbox |
| clarify | clarify |
| delegate | delegate |
| hands-on | needs-person |
EOF_X
cat > docs/agents/verify.md <<'EOF_X'
# Verification

1. Start the app with `make dev`.
2. Open http://localhost:8080/jobs.
3. Stop it with Ctrl-C.
EOF_X
cat > Makefile <<'EOF_X'
build:
	python -m build

lint:
	black --check src
EOF_X
cat > src/jobs.py <<'EOF_X'
def open_jobs(jobs):
    """Return the jobs not yet finished."""
    return [j for j in jobs if not j.get("finished")]
EOF_X
git init -q -b main
git remote add origin https://github.com/slipway-works/slipway.git
git add -A
git commit -q -m "Jobs list"
cat > gh-auth-status.txt <<'EOF_X'
github.com
  ✓ Logged in to github.com account tomas-dorrit (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token scopes: 'repo', 'read:org'
EOF_X
cat > gh-repo-view.txt <<'EOF_X'
{"defaultBranchRef":{"name":"main"},"nameWithOwner":"slipway-works/slipway","visibility":"PRIVATE"}
EOF_X
cat > gh-label-list.txt <<'EOF_X'
bug	Something isn't working	#d73a4a
enhancement	New feature or request	#a2eeef
inbox	New, not yet looked at	#ededed
clarify	A question must be answered first	#fbca04
Delegate	An agent can do it	#0e8a16
Needs-Person	A person must do it	#5319e7
hands-on	Old name for needs-person	#cccccc
EOF_X
