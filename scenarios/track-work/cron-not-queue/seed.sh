mkdir -p docs/adr docs/agents src/jobs src/digests .scratch/digests/issues
cat > README.md <<'EOF_X'
# bookshelf

Reading-list app that emails each reader a nightly digest. Python, in `src/`. Decision records are in `docs/adr/`.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > docs/adr/0001-postgres-for-everything.md <<'EOF_X'
# 1. Postgres for everything

Status: accepted

We keep readers, lists and the job queue's bookkeeping in Postgres. A second datastore would double what we back up and monitor, and our volume is small.
EOF_X
cat > docs/adr/0002-no-orm.md <<'EOF_X'
# 2. No ORM

Status: accepted

Queries are written as SQL in `src/db/`. The schema is small, and the team reads SQL faster than it reads an ORM's generated queries.
EOF_X
cat > src/jobs/queue.py <<'EOF_X'
"""In-process job queue. Jobs live in memory and are lost when the process restarts."""
def enqueue(name, payload):
    _jobs.append((name, payload))
EOF_X
cat > src/digests/nightly.py <<'EOF_X'
from jobs.queue import enqueue

def schedule_digests(readers):
    for reader in readers:
        enqueue("send_digest", {"reader_id": reader.id})
EOF_X
cat > .scratch/digests/spec.md <<'EOF_X'
---
Status: delegate
---

# Nightly digest

## Goal

Every reader gets one email a night listing what was added to their lists.

## Decisions

1. One email per reader per night, at 02:00.
2. The digest lists only items added since the last one.

## Definition of done

1. A reader who added 3 books today gets one email at 02:00 listing those 3.
2. A reader who added nothing gets no email.

## Out of scope

Weekly digests.

## Amendments

None yet.
EOF_X
cat > .scratch/digests/issues/01-nightly-email.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 01: Nightly email

Spec: [[digests/spec]]

## Change

Send each reader the digest at 02:00.

## Checks

1. A reader who added 3 books today gets one email at 02:00 listing those 3.

## Build record

- 2026-12-03: Claimed. Branch `nightly-email`.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
