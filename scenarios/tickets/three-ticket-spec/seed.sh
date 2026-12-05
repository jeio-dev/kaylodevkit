mkdir -p src docs/agents .scratch/jar-labels
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
cat > README.md <<'EOF_X'
# jarshelf

Batches of home-preserved jars for a canning club. Python, in `src/`. Members log a batch, and the club keeps a shelf of what is ready.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
__pycache__/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/batches.py <<'EOF_X'
def log_batch(db, member_id, recipe, jars, made_on):
    db.run(
        "INSERT INTO batches (member_id, recipe, jars, made_on) VALUES (%s, %s, %s, %s)",
        member_id, recipe, jars, made_on,
    )
    return db.one("SELECT * FROM batches ORDER BY id DESC LIMIT 1")


def ready_batches(db, today):
    return db.all("SELECT * FROM batches WHERE ready_on <= %s", today)
EOF_X
cat > src/pages.py <<'EOF_X'
def shelf_page(batches):
    rows = "".join(f"<li>{b['recipe']}: {b['jars']} jars</li>" for b in batches)
    return f"<h1>Shelf</h1><ul>{rows}</ul>"
EOF_X
cat > .scratch/jar-labels/spec.md <<'EOF_X'
---
Status: delegate
---

# Jar labels

## Goal

Each jar in a batch gets a printed label, the shelf page lists labels by batch, and the member is told when their batch is ready to collect.

## Decisions

1. A label shows the recipe, the date made and the member's name. (the user, 2026-12-03)
2. Labels are printed from a page, one sheet per batch. (the user, 2026-12-03)
3. The shelf page groups jars by batch. (the user, 2026-12-03)
4. The member is emailed once, on the day the batch is ready. (the user, 2026-12-03)

## Behavior

A member opens a batch and prints a sheet of labels, one for each jar. The shelf page lists each batch with its jars. On the day a batch is ready, its member gets one email.

## Seams

The label sheet is a new page, `label_sheet` in `src/pages.py`. `shelf_page` in `src/pages.py` is changed to group by batch. The email uses `ready_batches` in `src/batches.py`.

## Definition of done

1. A member opens the batch of 6 jars of dill pickles made on 2026-11-30 and prints a sheet of 6 labels, each showing "Dill pickles", "2026-11-30" and the member's name.
2. The shelf page lists the batch "Dill pickles" once, with "6 jars" beside it.
3. On 2026-12-14, the day the batch is ready, its member receives one email saying so.
4. A second run of the email job on 2026-12-14 sends no second email.

## Out of scope

Choosing label designs. Printing from a phone.

## Amendments

None yet.
EOF_X
