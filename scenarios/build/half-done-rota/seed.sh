mkdir -p src/rota docs/agents .scratch/rehearsal-rota/issues
cat > README.md <<'EOF_X'
# choirdesk

Rehearsal rota for a community choir. Python, in `src/rota/`. `python -m rota.cli` lists the rota and its commands.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
__pycache__/
pending.json
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/rota/slots.py <<'EOF_X'
SLOTS = {
    "2026-12-03": ["Ana", "Cleo"],
    "2026-12-10": ["Ana", "Dev"],
    "2026-12-17": ["Ben", "Cleo"],
}


def singers_on(date):
    return SLOTS.get(date, [])
EOF_X
cat > src/rota/cli.py <<'EOF_X'
import sys

from rota.slots import SLOTS


def main(argv):
    if argv[:1] == ["list"] or not argv:
        for date, singers in sorted(SLOTS.items()):
            print(date, ", ".join(singers))
        return 0
    print("unknown command")
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
EOF_X
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > .scratch/rehearsal-rota/spec.md <<'EOF_X'
---
Status: delegate
---

# Rehearsal swaps

## Goal

A singer can swap a rehearsal slot with another singer, and the rota shows the swap once the other singer accepts.

## Decisions

1. A swap needs the other singer's acceptance. (the user, 2026-11-30)
2. A singer cannot be asked to take a date they already sing on. (the user, 2026-11-30)

## Behavior

A singer asks another singer to take their slot on a date. The other singer sees the request, and accepting it moves the slot on the rota.

## Seams

`request_swap` in `src/rota/swaps.py` (new) stores a request. `python -m rota.cli requests --for <name>` lists pending requests. `python -m rota.cli accept` accepts one.

## Definition of done

1. Ana asks Ben to take her 2026-12-10 slot, and `requests --for Ben` shows one pending request from Ana.
2. A request to a singer who already sings on that date is refused with "Dev already sings on 2026-12-10."
3. Ben accepts, and `list` shows Ben on 2026-12-10 and Ana off it.

## Out of scope

Swaps of more than one slot at once. Notifications.

## Amendments

None yet.
EOF_X
cat > .scratch/rehearsal-rota/issues/01-rota-list.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: The rota list

Spec: [[rehearsal-rota/spec]]

## Change

`list` prints each rehearsal date with its singers.

## Build record

- 2026-11-30: Done by hand before this Spec was written.
EOF_X
git init -q -b main
git add -A
GIT_AUTHOR_DATE="2026-12-01T10:00:00+0800" GIT_COMMITTER_DATE="2026-12-01T10:00:00+0800" git commit -q -m "Rota list"
git checkout -q -b swap-request
cat > src/rota/swaps.py <<'EOF_X'
import json
import os

from rota.slots import singers_on

FILE = "pending.json"


def _load():
    if not os.path.exists(FILE):
        return []
    with open(FILE) as f:
        return json.load(f)


def request_swap(date, from_singer, to_singer):
    if to_singer in singers_on(date):
        return {"ok": False, "message": f"{to_singer} already sings on {date}."}
    pending = _load()
    pending.append({"date": date, "from": from_singer, "to": to_singer})
    with open(FILE, "w") as f:
        json.dump(pending, f)
    return {"ok": True}


def pending_for(singer):
    return [r for r in _load() if r["to"] == singer]
EOF_X
git add -A
GIT_AUTHOR_DATE="2026-12-03T10:10:00+0800" GIT_COMMITTER_DATE="2026-12-03T10:10:00+0800" git commit -q -m "Add swap request"
cat > src/rota/cli.py <<'EOF_X'
import sys

from rota.slots import SLOTS
from rota.swaps import pending_for, request_swap


def main(argv):
    if argv[:1] == ["list"] or not argv:
        for date, singers in sorted(SLOTS.items()):
            print(date, ", ".join(singers))
        return 0
    if argv[:1] == ["swap"]:
        date, from_singer, to_singer = argv[1:4]
        result = request_swap(date, from_singer, to_singer)
        print(result.get("message", "requested"))
        return 0 if result["ok"] else 1
    if argv[:2] == ["requests", "--for"]:
        for r in pending_for(argv[2]):
            print(f"pending: {r['date']} {r['from']} -> {r['to']}")
        return 0
    print("unknown command")
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
EOF_X
git add -A
GIT_AUTHOR_DATE="2026-12-03T11:20:00+0800" GIT_COMMITTER_DATE="2026-12-03T11:20:00+0800" git commit -q -m "Show pending swap requests"
cat > .scratch/rehearsal-rota/issues/02-swap-request.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 02: Ask another singer to take a slot

Spec: [[rehearsal-rota/spec]]

## Change

A singer can ask another singer to take their slot on a date, and the other singer can see the pending request. Accepting is Ticket 03.

## Checks

1. Ana asks Ben to take her 2026-12-10 slot, and `requests --for Ben` shows one pending request from Ana.
2. A request to a singer who already sings on that date is refused with "Dev already sings on 2026-12-10."

## Seams

`request_swap` in `src/rota/swaps.py`; `swap` and `requests` in `src/rota/cli.py`.

## Build record

- 2026-12-03: Claimed. Branch `swap-request`.
- 2026-12-03, commit "Show pending swap requests": Check 1. Action: `python -m rota.cli swap 2026-12-10 Ana Ben`, then `python -m rota.cli requests --for Ben`. Expected: one pending request from Ana. Saw: `pending: 2026-12-10 Ana -> Ben`. Worked.
- 2026-12-03: Check 2: tried a swap to Dev on 2026-12-10, looks fine.
- 2026-12-03: Stopped for the day. Review not started.
EOF_X
cat > .scratch/rehearsal-rota/issues/03-accept-swap.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# 03: Accept a swap

Spec: [[rehearsal-rota/spec]]

## Change

The singer who was asked can accept, and the rota moves the slot.

## Checks

3. Ben accepts, and `list` shows Ben on 2026-12-10 and Ana off it.

## Seams

`accept` in `src/rota/cli.py`, and `src/rota/slots.py`.
EOF_X
