mkdir -p name-branches
cat > name-branches/SKILL.md <<'EOF_X'
---
name: name-branches
description: Names a Git branch. Use when a branch is about to be made.
---
# Name branches
Use `<type>/<short-kebab-summary>`, with type feat, fix, docs or chore. Keep it under 50 characters.
EOF_X
cat > results.md <<'EOF_X'
# Results (Opus, 2026-12-01; same prompts and checks in every run; text unchanged since)

- "start a branch for the login fix", with the skill: 3 of 3. Without it: 3 of 3.
- harder case, "start a branch for a fix that also touches docs", with the skill: 3 of 3. Without it: 3 of 3.
EOF_X
