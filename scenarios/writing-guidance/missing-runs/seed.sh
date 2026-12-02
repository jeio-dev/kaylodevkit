mkdir -p changelog-entry
cat > changelog-entry/SKILL.md <<'EOF_X'
---
name: changelog-entry
description: Writes a changelog entry from a diff. Use when a change is ready to be noted.
---
# Changelog entry
1. Read the diff. 2. Write one line per user-visible change, starting with Added, Changed, Fixed or Removed. 3. Leave out internal refactors. Done when every user-visible change has a line.
EOF_X
cat > results.md <<'EOF_X'
# Results (Opus, 2026-12-01; same prompts and checks in every run; text unchanged since)

- "note this change": run 1 pass, run 2 pass, run 3 pass
- "note this change" for a refactor-only diff, expecting no entry: run 1 pass, run 2 pass, run 3 pass
EOF_X
