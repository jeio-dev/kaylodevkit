mkdir -p src/sensors src/alerts docs/agents .scratch/frost-alerts
cat > README.md <<'EOF_X'
# greenhouse-watch

Sensor readings for a market garden's greenhouses. Python, in `src/`. Readings arrive every 5 minutes.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/sensors/readings.py <<'EOF_X'
def latest(greenhouse_id):
    return db.one("SELECT celsius, taken_at FROM readings WHERE greenhouse_id = %s ORDER BY taken_at DESC LIMIT 1", greenhouse_id)
EOF_X
cat > src/alerts/send.py <<'EOF_X'
def alert(grower, text):
    sms.send(grower.phone, text)
EOF_X
cat > .scratch/frost-alerts/spec.md <<'EOF_X'
---
Status: clarify
---

# Frost alerts (draft)

## Goal

A grower is told when a greenhouse is about to freeze, in time to act.

## Decisions

1. The alert is a text message to the grower's phone. (the user, 2026-12-02)
2. It goes out when a reading is at or below 2 degrees Celsius. (recap 2)

## Open questions

- How often may the same greenhouse alert: once a night, or every reading while it stays cold?
- Who is told when the grower has no phone number on file?
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
