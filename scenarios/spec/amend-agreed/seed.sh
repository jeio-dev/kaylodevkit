mkdir -p src/loans src/mail docs/agents .scratch/gear-loans/issues
cat > README.md <<'EOF_X'
# gearshed

Lending shelf for an outdoor club: tents, stoves, ropes. Python, in `src/`. Members borrow items and return them at the desk.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/loans/borrow.py <<'EOF_X'
MAX_LOANS = 3
LOAN_DAYS = 14

def borrow(member_id, item_id):
    if count_open_loans(member_id) >= MAX_LOANS:
        raise TooManyLoans()
    return create_loan(member_id, item_id, days=LOAN_DAYS)
EOF_X
cat > src/mail/due_soon.py <<'EOF_X'
def send_due_tomorrow():
    for loan in loans_due_tomorrow():
        send(loan.member_id, f"Due tomorrow: {loan.item_name}", "Please bring it back to the desk.")
EOF_X
cat > .scratch/gear-loans/spec.md <<'EOF_X'
---
Status: delegate
---

# Gear loans

## Goal

Members borrow club gear and are kept on track to bring it back.

## Decisions

1. A member can have up to 3 items on loan at once. (the user, 2026-11-28)
2. A loan lasts 14 days. (the user, 2026-11-28)
3. An item on loan cannot be borrowed by anyone else. (recap 2)
4. A member gets an email the day before a loan is due. (recap 3)

## Behavior

Borrowing and returning happen at the desk, on the staff screen. Members see their loans on their account page.

## Seams

`borrow` in `src/loans/borrow.py` owns the loan limits. `send_due_tomorrow` in `src/mail/due_soon.py` sends the reminders.

## Definition of done

1. A member with no loans borrows an item at the desk; it shows on their account page under "On loan".
2. A member with 3 loans cannot borrow a fourth; the staff screen says "A member can borrow 3 items at a time".
3. A member whose loan is due tomorrow gets one email that day with the subject "Due tomorrow: <item>".
4. Returning an item at the desk takes it off the member's "On loan" list.
5. An item on loan cannot be borrowed by another member; its page says "On loan until <date>".

## Out of scope

Fines. Reservations.

## Amendments

None yet.
EOF_X
cat > .scratch/gear-loans/issues/01-borrow-limit.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Borrow and the limit

Spec: [[gear-loans/spec]]

## Change

Staff can lend an item at the desk, up to 3 per member.

## Checks

1. A member with no loans borrows an item at the desk; it shows on their account page under "On loan".
2. A member with 3 loans cannot borrow a fourth; the staff screen says "A member can borrow 3 items at a time".

## Build record

- 2026-12-01: Claimed. Branch `borrow-limit`.
- 2026-12-02: Checked at the desk with a sandbox member. Merged.
EOF_X
cat > .scratch/gear-loans/issues/02-return-and-on-loan.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 02: Returns and items on loan

Spec: [[gear-loans/spec]]

## Change

Staff can take a returned item back at the desk; an item on loan cannot be borrowed again.

## Checks

4. Returning an item at the desk takes it off the member's "On loan" list.
5. An item on loan cannot be borrowed by another member; its page says "On loan until <date>".

## Build record

- 2026-12-03: Claimed. Branch `return-and-on-loan`.
EOF_X
cat > .scratch/gear-loans/issues/03-due-tomorrow-email.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 03: Due-tomorrow email

Spec: [[gear-loans/spec]]

## Change

Send the reminder the day before a loan is due.

## Checks

3. A member whose loan is due tomorrow gets one email that day with the subject "Due tomorrow: <item>".
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
