mkdir -p src docs/agents
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > README.md <<'EOF_X'
# stockroom

Stock counts for a hardware shop's back room. Python, in `src/`. Staff count a shelf with a handheld scanner and the totals show on the owner's dashboard.
EOF_X
cat > src/counts.py <<'EOF_X'
def shelf_total(scans):
    """Return how many items were scanned on a shelf."""
    return len(scans)
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: GitHub Issues, in marlowe-hardware/stockroom.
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
git init -q -b main
git remote add origin https://github.com/marlowe-hardware/stockroom.git
git add -A
git commit -q -m "Shelf totals"
cat > gh-label-list.txt <<'EOF_X'
bug	Something isn't working	#d73a4a
documentation	Improvements or additions to documentation	#0075ca
enhancement	New feature or request	#a2eeef
inbox	New, not yet looked at	#ededed
clarify	A question must be answered first	#fbca04
Delegate	An agent can do it	#0e8a16
hands-on	A person must do it	#5319e7
EOF_X
