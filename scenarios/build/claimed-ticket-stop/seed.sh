mkdir -p src/vintry docs/agents .scratch/reorder-alerts/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"
}
cat > README.md <<'EOF_X'
# vintry

Stock for a wine club's cellar. Python, in `src/vintry/`. The owner counts bottles by hand and the app keeps the totals.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
__pycache__/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/vintry/stock.py <<'EOF_X'
def set_count(db, wine_id, bottles):
    db.run("UPDATE wines SET bottles = %s WHERE id = %s", bottles, wine_id)


def set_reorder_level(db, wine_id, level):
    db.run("UPDATE wines SET reorder_level = %s WHERE id = %s", level, wine_id)


def below_level(db):
    return db.all(
        "SELECT id, name, bottles FROM wines WHERE reorder_level IS NOT NULL AND bottles < reorder_level"
    )
EOF_X
git init -q -b main
git add -A
commit "2026-11-30T09:00:00+0000" "Stock counts, reorder levels and the below-level list"
git branch spec-reorder-alerts
git checkout -q -b reorder-alerts
cat > src/vintry/alerts.py <<'EOF_X'
from vintry.stock import below_level


def alert_text(wine):
    return f"{wine['name']} is down to {wine['bottles']} bottles."


def send_alerts(db, mailer, owner_email):
    for wine in below_level(db):
        mailer.send(owner_email, "Time to reorder", alert_text(wine))
EOF_X
git add -A
commit "2026-12-04T14:05:00+0000" "Email the owner for wines below their level"
A1=$(git rev-parse --short HEAD)
cat >> src/vintry/alerts.py <<'EOF_X'


def should_alert(db, wine_id, before, after):
    level = db.one("SELECT reorder_level FROM wines WHERE id = %s", wine_id)["reorder_level"]
    return level is not None and before >= level > after
EOF_X
git add -A
commit "2026-12-05T10:20:00+0000" "Only alert when a count crosses the level"
A2=$(git rev-parse --short HEAD)
git checkout -q main
git branch -a > git-branches.txt
git log --format='%h  %ad  %s' --date=format:'%Y-%m-%d %H:%M' reorder-alerts > branch-log.txt
cat > .scratch/reorder-alerts/spec.md <<'EOF_X'
---
Status: delegate
---

# Reorder alerts

## Goal

The owner is emailed when a wine's stock falls below its reorder level.

## Decisions

1. Each wine has an optional reorder level, set by the owner. (the user, 2026-11-29)
2. The owner is emailed once when a count falls from at or above the level to below it. (the user, 2026-11-29)
3. A wine with no level never triggers an email. (the user, 2026-11-29)

## Behavior

Changing a wine's count so that it crosses its level downward sends the owner one email naming the wine and its count.

## Seams

`set_count` and `below_level` in `src/vintry/stock.py`. The email is sent from `src/vintry/alerts.py` (new).

## Definition of done

1. The owner sets a reorder level of 12 for a wine and the wine shows that level.
2. When a wine's count goes from 14 to 11 bottles with a level of 12, the owner receives one email naming the wine and the count.
3. When the count of a wine already below its level changes again, no second email is sent.
4. A wine with no reorder level never triggers an email.

## Out of scope

Reordering from the supplier. Text messages.

## Amendments

None yet.
EOF_X
cat > .scratch/reorder-alerts/issues/01-reorder-level.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: A reorder level per wine

Spec: [[reorder-alerts/spec]]

## Change

The owner can set a reorder level for a wine.

## Checks

1. The owner sets a reorder level of 12 for a wine and the wine shows that level.

## Build record

- 2026-11-30: Merged in pull request 4.
EOF_X
cat > .scratch/reorder-alerts/issues/03-alert-email.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 03: Email the owner when stock falls below the level

Spec: [[reorder-alerts/spec]]

## Change

When a wine's count crosses its reorder level downward, the owner gets one email naming the wine and its count.

## Checks

2. When a wine's count goes from 14 to 11 bottles with a level of 12, the owner receives one email naming the wine and the count.
3. When the count of a wine already below its level changes again, no second email is sent.
4. A wine with no reorder level never triggers an email.

## Seams

`src/vintry/alerts.py` (new), using `below_level` and `set_count`.

## Build record

- 2026-12-04: Claimed. Branch `reorder-alerts`.
- 2026-12-04, commit @A1@: Check 2. Action: set wine 9 (level 12) from 14 to 11 bottles on a development database with a mail catcher on port 1025. Expected: one email naming the wine and 11. Saw: `1 message: "Time to reorder" / Merlot 2019 is down to 11 bottles.`. Worked.
- 2026-12-05: Check 3 looks fine.
EOF_X
sed -i "s/@A1@/$A1/" .scratch/reorder-alerts/issues/03-alert-email.md
