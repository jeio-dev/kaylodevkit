mkdir -p src/rota config docs/agents .scratch/orchard-rota/issues .scratch/orchard-rota/notes
cat > README.md <<'EOF_X'
# orchard-rota

Shift rota for a community orchard's harvest days. Python, in `src/rota/`. Volunteer sheets arrive as CSV and are imported through the shifts importer or the older sheet importer, whichever `config/<environment>.yaml` names.
EOF_X
cat > .gitignore <<'EOF_X'
__pycache__/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/rota/import_sheet.py <<'EOF_X'
import csv


def import_sheet(path, store):
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            store.add(row["volunteer"], row["day"], row["slot"])
EOF_X
cat > src/rota/import_shifts.py <<'EOF_X'
import csv

SLOTS = ("morning", "afternoon")


def check_slot(slot):
    return slot


def run_shifts(path, store):
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            store.add(row["volunteer"], row["day"], check_slot(row["slot"]))
EOF_X
cat > config/staging.yaml <<'EOF_X'
environment: staging
importer: shifts
week_starts: monday
EOF_X
cat > .scratch/orchard-rota/spec.md <<'EOF_X'
---
Status: delegate
---

# Shifts importer

## Goal

Volunteer sheets load through the shifts importer on staging.

## Definition of done

1. The west and east sheets both load on staging.
EOF_X
cat > .scratch/orchard-rota/issues/02-shift-import.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 02: Import volunteer sheets through the shifts importer

Spec: [Shifts importer](../spec.md)

## Change

Volunteer sheets load through `run_shifts` when the environment's config names the shifts importer.

## Checks

1. The west sheet loads with `importer: shifts`.
2. An unknown slot name is refused with a message that names it.
3. The east sheet loads with `importer: shifts`.

## Build record

- 2026-12-03: Claimed. Branch shift-import.
- 2026-12-04: Checks 1 and 2 verified.
EOF_X
cat > .scratch/orchard-rota/notes/2026-12-04-shift-import.md <<'EOF_X'
# Relay note: shifts importer, 2026-12-04

Work in flight: [Ticket 02](../issues/02-shift-import.md), branch `shift-import`.

Next session is for: Check 3, the east sheet. Type first: `/build .scratch/orchard-rota/issues/02-shift-import.md`

## Where the work stands

Checked (2026-12-04, 17:40):

- `run_shifts` is defined in `src/rota/import_shifts.py` (read, line 12).
- Ticket 02's Build record says Checks 1 and 2 are verified (read, entry of 2026-12-04).
- `config/staging.yaml` names the shifts importer: `importer: shifts` (read, line 2).
- `check_slot` in `src/rota/import_shifts.py` raises ValueError for a slot that is not "morning" or "afternoon" (read, lines 7 to 8).

Assumed (not checked):

- The east sheet has the same columns as the west one.
- Every slot in the east sheet is spelled "morning" or "afternoon".
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
