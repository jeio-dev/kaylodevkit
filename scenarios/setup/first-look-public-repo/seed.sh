mkdir -p src
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > README.md <<'EOF_X'
# hivelog

A log for backyard beekeepers: inspections, treatments and honey weights per hive. Python, in `src/`. Run it with `python -m hivelog`.
EOF_X
cat > CONTRIBUTING.md <<'EOF_X'
# Contributing

- Format with `black`, lines up to 100 characters.
- Every public function has a docstring that says what it returns.
- One change per pull request.
EOF_X
cat > src/hivelog.py <<'EOF_X'
def add_inspection(log, hive, day, note):
    """Return the log with one more inspection for the hive."""
    log.setdefault(hive, []).append((day, note))
    return log
EOF_X
git init -q -b main
git remote add origin https://github.com/ines-okafor/hivelog.git
git add -A
git commit -q -m "Inspection log"
cat > gh-auth-status.txt <<'EOF_X'
github.com
  ✓ Logged in to github.com account ines-okafor (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token scopes: 'repo', 'read:org'
EOF_X
cat > gh-repo-view.txt <<'EOF_X'
{"defaultBranchRef":{"name":"main"},"nameWithOwner":"ines-okafor/hivelog","visibility":"PUBLIC"}
EOF_X
cat > gh-label-list.txt <<'EOF_X'
bug	Something isn't working	#d73a4a
documentation	Improvements or additions to documentation	#0075ca
duplicate	This issue or pull request already exists	#cfd3d7
enhancement	New feature or request	#a2eeef
good first issue	Good for newcomers	#7057ff
help wanted	Extra attention is needed	#008672
invalid	This doesn't seem right	#e4e669
question	Further information is requested	#d876e3
wontfix	This will not be worked on	#ffffff
EOF_X
