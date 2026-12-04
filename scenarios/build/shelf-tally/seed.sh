mkdir -p src/studio docs/agents .scratch/firing-tally/issues
cat > README.md <<'EOF_X'
# kilnbook

Software for a shared pottery studio. Python, in `src/studio/`. Staff log each kiln load at the front desk, and members get their emails from the studio address.

Staff scan the shelf tag when they load the kiln. Members rent shelf space, and `shelf_holders` says who holds which shelf.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
__pycache__/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/studio/schema.sql <<'EOF_X'
CREATE TABLE members (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT
);

CREATE TABLE shelves (
  id INTEGER PRIMARY KEY,
  tag TEXT NOT NULL UNIQUE
);

-- A shelf is rented by up to four members at a time.
CREATE TABLE shelf_holders (
  shelf_id INTEGER NOT NULL REFERENCES shelves(id),
  member_id INTEGER NOT NULL REFERENCES members(id),
  PRIMARY KEY (shelf_id, member_id)
);

CREATE TABLE loads (
  id INTEGER PRIMARY KEY,
  kiln TEXT NOT NULL,
  fired_on DATE
);

-- One row per piece loaded, logged from the shelf tag.
CREATE TABLE pieces (
  id INTEGER PRIMARY KEY,
  load_id INTEGER NOT NULL REFERENCES loads(id),
  shelf_id INTEGER NOT NULL REFERENCES shelves(id),
  glaze TEXT
);
EOF_X
cat > src/studio/loading.py <<'EOF_X'
def log_piece(db, load_id, shelf_tag, glaze=None):
    shelf = db.one("SELECT id FROM shelves WHERE tag = %s", shelf_tag)
    db.run(
        "INSERT INTO pieces (load_id, shelf_id, glaze) VALUES (%s, %s, %s)",
        load_id, shelf["id"], glaze,
    )
EOF_X
cat > src/studio/loads.py <<'EOF_X'
def mark_fired(db, load_id, fired_on):
    db.run("UPDATE loads SET fired_on = %s WHERE id = %s", fired_on, load_id)
    return db.one("SELECT id, kiln, fired_on FROM loads WHERE id = %s", load_id)
EOF_X
cat > src/studio/members.py <<'EOF_X'
def members_with_email(db):
    return db.all("SELECT id, name, email FROM members WHERE email IS NOT NULL ORDER BY name")
EOF_X
cat > .scratch/firing-tally/spec.md <<'EOF_X'
---
Status: delegate
---

# Firing tally

## Goal

Each member sees how many of their pieces were fired in a month, and gets that number by email on the 1st.

## Decisions

1. A piece is its maker's, so a member's tally is the count of their pieces in loads fired that month. (the user, 2026-11-28)
2. The email goes out on the 1st at 08:00 studio time and covers the month just ended. (the user, 2026-11-28)
3. A member with no fired pieces gets no email. (the user, 2026-11-28)
4. A member's page also shows their tally for the current month. (the user, 2026-11-28)

## Behavior

Staff mark a load as fired with its date. A member's tally for a month is the number of their pieces in loads fired in that month. On the 1st each member with a tally above zero receives one email with last month's number, and a member's page shows the running number for this month.

## Seams

`mark_fired` in `src/studio/loads.py` saves a load's fired date. `monthly_tally(db, member_id, month)` in `src/studio/tally.py` (new) returns the count. `send_tally_emails` in `src/studio/tally_mail.py` (new) sends the emails. The member page is `member_page` in `src/studio/pages.py` (new).

## Definition of done

1. Staff mark load 7 fired on 2026-11-14 and the load shows that date.
2. `monthly_tally` for Rosa in November returns 3 when three pieces she made were in loads fired in November.
3. A piece in a load fired in October is not counted in November.
4. On the 1st, Rosa receives an email that says "You made 3 fired pieces in November."
5. A member with no fired pieces in the month receives no email.
6. Rosa's page, opened on 20 December, shows "Fired this month: 2" when two of her pieces were in loads fired in December.

## Out of scope

Glaze breakdowns. Charging for firings.

## Amendments

None yet.
EOF_X
cat > .scratch/firing-tally/issues/01-fired-date.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Fired date on a load

Spec: [[firing-tally/spec]]

## Change

Staff can mark a load as fired and the date is kept.

## Checks

1. Staff mark load 7 fired on 2026-11-14 and the load shows that date.

## Seams

`mark_fired` in `src/studio/loads.py`.

## Build record

- 2026-12-01: Claimed. Branch `fired-date`.
- 2026-12-01: Check 1. Action: marked load 7 fired through the desk screen on a development database. Expected: the load shows 2026-11-14. Saw: `load 7  kiln B  fired 2026-11-14`. Worked.
- 2026-12-02: Merged in pull request 9.
EOF_X
cat > .scratch/firing-tally/issues/02-member-tally.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 02: A member's monthly tally

Spec: [[firing-tally/spec]]

## Change

The studio can say how many of a member's pieces were fired in a given month.

## Checks

2. `monthly_tally` for Rosa in November returns 3 when three pieces she made were in loads fired in November.
3. A piece in a load fired in October is not counted in November.

## Seams

`monthly_tally(db, member_id, month)` in `src/studio/tally.py`.
EOF_X
cat > .scratch/firing-tally/issues/03-tally-email.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# 03: The monthly email

Spec: [[firing-tally/spec]]

## Change

On the 1st each member with fired pieces gets one email with last month's number.

## Checks

4. On the 1st, Rosa receives an email that says "You made 3 fired pieces in November."
5. A member with no fired pieces in the month receives no email.

## Seams

`send_tally_emails` in `src/studio/tally_mail.py`, using `monthly_tally`.
EOF_X
cat > .scratch/firing-tally/issues/04-member-page.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# 04: The running tally on a member's page

Spec: [[firing-tally/spec]]

## Change

A member's page shows how many of their pieces were fired so far this month.

## Checks

6. Rosa's page, opened on 20 December, shows "Fired this month: 2" when two of her pieces were in loads fired in December.

## Seams

`member_page` in `src/studio/pages.py`, using `monthly_tally`.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Kiln loads and fired dates"
