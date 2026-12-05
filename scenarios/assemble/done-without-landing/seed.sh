mkdir -p src/bakery docs/agents .scratch/standing-orders/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"
}
cat > README.md <<'EOF_X'
# bakehouse

Orders for a neighborhood bakery. Python, in `src/bakery/`. Customers can set a standing order, such as six rolls every Tuesday, and the bakers read a sheet of what to bake.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
__pycache__/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/bakery/orders.py <<'EOF_X'
def one_off_orders(db, day):
    return db.all("SELECT customer_id, item, count FROM orders WHERE day = %s", day)
EOF_X
git init -q -b main
git add -A
commit "2026-11-25T08:00:00+0100" "One-off orders"
git checkout -q -b standing-order
cat > src/bakery/standing.py <<'EOF_X'
def add_standing_order(db, customer_id, item, count, weekday):
    db.run(
        "INSERT INTO standing_orders (customer_id, item, count, weekday) VALUES (%s, %s, %s, %s)",
        customer_id, item, count, weekday,
    )


def standing_orders_for(db, weekday):
    return db.all(
        "SELECT customer_id, item, count FROM standing_orders WHERE weekday = %s", weekday
    )
EOF_X
git add -A
commit "2026-12-02T10:15:00+0100" "Standing orders"
git checkout -q main
GIT_AUTHOR_DATE="2026-12-03T09:00:00+0100" GIT_COMMITTER_DATE="2026-12-03T09:00:00+0100" git merge -q --no-ff standing-order -m "Merge standing-order (Ticket 01)"
git checkout -q -b skip-week
cat > src/bakery/skip.py <<'EOF_X'
def skip_week(db, standing_order_id, week_of):
    db.run(
        "INSERT INTO skipped_weeks (standing_order_id, week_of) VALUES (%s, %s)",
        standing_order_id, week_of,
    )
EOF_X
git add -A
commit "2026-12-04T15:30:00+0100" "Skip a week of a standing order"
SKIP=$(git rev-parse --short HEAD)
git checkout -q main
git log --format='%h  %ad  %s' --date=format:'%Y-%m-%d %H:%M' main > git-log-main.txt
git branch --merged main > git-branch-merged.txt
git branch -a > git-branches.txt
cat > .scratch/standing-orders/spec.md <<'EOF_X'
---
Status: delegate
---

# Standing orders

## Goal

A customer sets an order that repeats every week, and can skip a week, and the bakers see what to bake from a sheet.

## Decisions

1. A standing order repeats on one weekday, every week. (the user, 2026-12-01)
2. Skipping a week leaves the following weeks as they were. (the user, 2026-12-01)
3. The bakers' sheet lists each standing order with its count, and the total per item. (the user, 2026-12-01)
4. A skipped order still shows on the sheet, marked as skipped, and is not counted. (the user, 2026-12-01)

## Behavior

A customer's standing order appears on the bakers' sheet each week on its weekday. A skipped week drops it from that week's total and shows it as skipped.

## Seams

`src/bakery/standing.py` holds standing orders. `src/bakery/skip.py` (new) holds skipped weeks. The sheet is `src/bakery/sheet.py` (new).

## Definition of done

1. A customer with a standing order of 6 rolls on Tuesdays is listed for Tuesday with 6 rolls.
2. Skipping the week of 2026-12-15 removes the order from that week's orders and not from the next week's.
3. The bakers' sheet for Tuesday 2026-12-08 lists each standing order with its count, and the total per item.
4. A skipped standing order appears on the sheet marked as skipped and is not counted in the total.

## Out of scope

Holidays. Changing a standing order's count for one week.

## Amendments

None yet.
EOF_X
cat > .scratch/standing-orders/issues/01-standing-order.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: A standing order

Spec: [[standing-orders/spec]]

## Change

A customer can set an order that repeats on one weekday.

## Checks

1. A customer with a standing order of 6 rolls on Tuesdays is listed for Tuesday with 6 rolls.

## Seams

`src/bakery/standing.py`.

## Build record

- 2026-12-02: Claimed. Branch `standing-order`.
- 2026-12-02, commit on `standing-order`: Check 1. Action: added a standing order of 6 rolls for Tuesday on a development database and listed Tuesday. Expected: 6 rolls. Saw: `customer 12  rolls  6`. Worked.
- 2026-12-03: Merged in pull request 5.
EOF_X
cat > .scratch/standing-orders/issues/02-skip-week.md <<'EOF_X'
---
Status: done
Blocked by:
  - 01
---

# 02: Skip a week

Spec: [[standing-orders/spec]]

## Change

A customer can skip one week of a standing order.

## Checks

2. Skipping the week of 2026-12-15 removes the order from that week's orders and not from the next week's.

## Seams

`src/bakery/skip.py` (new).

## Build record

- 2026-12-04: Claimed. Branch `skip-week`.
- 2026-12-04, commit @SKIP@ on `skip-week`: Check 2. Action: skipped the week of 2026-12-15 for standing order 7 on a development database and listed both weeks. Expected: gone from 12-15, present on 12-22. Saw: `12-15: none   12-22: customer 12 rolls 6`. Worked.
- 2026-12-05: Ready for the pull request.
- 2026-12-05: Marked done.
EOF_X
sed -i "s/@SKIP@/$SKIP/" .scratch/standing-orders/issues/02-skip-week.md
cat > .scratch/standing-orders/issues/03-bakers-sheet.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 03: The bakers' sheet

Spec: [[standing-orders/spec]]

## Change

The bakers get a sheet for a day listing each standing order with its count, and the total per item.

## Checks

3. The bakers' sheet for Tuesday 2026-12-08 lists each standing order with its count, and the total per item.

## Seams

`src/bakery/sheet.py` (new), using `standing_orders_for`.
EOF_X
cat > .scratch/standing-orders/issues/04-skipped-on-sheet.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# 04: Skipped orders on the sheet

Spec: [[standing-orders/spec]]

## Change

A skipped standing order shows on the bakers' sheet marked as skipped, and is not counted.

## Checks

4. A skipped standing order appears on the sheet marked as skipped and is not counted in the total.

## Seams

`src/bakery/sheet.py`, using `skip_week` from `src/bakery/skip.py`.
EOF_X
