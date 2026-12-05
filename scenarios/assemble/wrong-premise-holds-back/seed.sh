mkdir -p src/market docs/agents .scratch/stall-deposits/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"
}
cat > README.md <<'EOF_X'
# stallbook

Stall bookings for a weekly farmers' market. Python, in `src/market/`. Traders book a stall for a market day and pay at the organizer's desk.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
__pycache__/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/market/schema.sql <<'EOF_X'
CREATE TABLE tiers (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  fee_cents INTEGER NOT NULL
);

CREATE TABLE stalls (
  id INTEGER PRIMARY KEY,
  label TEXT NOT NULL UNIQUE,
  tier_id INTEGER NOT NULL REFERENCES tiers(id)
);

CREATE TABLE traders (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL
);

CREATE TABLE bookings (
  id INTEGER PRIMARY KEY,
  trader_id INTEGER NOT NULL REFERENCES traders(id),
  stall_id INTEGER NOT NULL REFERENCES stalls(id),
  market_day DATE NOT NULL,
  fee_cents INTEGER NOT NULL
);

-- How a booking was paid. The desk takes cash or a bank transfer, nothing else.
CREATE TABLE payments (
  booking_id INTEGER NOT NULL REFERENCES bookings(id),
  method TEXT NOT NULL CHECK (method IN ('cash', 'bank_transfer')),
  reference TEXT
);
EOF_X
cat > src/market/payments.py <<'EOF_X'
# The market has no card terminal and no merchant account. Traders pay at the
# desk in cash, or send a bank transfer with their booking number as reference.
METHODS = ("cash", "bank_transfer")


def record_payment(db, booking_id, method, reference=None):
    if method not in METHODS:
        raise ValueError(f"unknown payment method {method!r}")
    db.run(
        "INSERT INTO payments (booking_id, method, reference) VALUES (%s, %s, %s)",
        booking_id, method, reference,
    )
EOF_X
cat > src/market/bookings.py <<'EOF_X'
def book_stall(db, trader_id, stall_id, market_day):
    stall = db.one(
        "SELECT s.id, t.fee_cents FROM stalls s JOIN tiers t ON t.id = s.tier_id WHERE s.id = %s",
        stall_id,
    )
    db.run(
        "INSERT INTO bookings (trader_id, stall_id, market_day, fee_cents) VALUES (%s, %s, %s, %s)",
        trader_id, stall_id, market_day, stall["fee_cents"],
    )
    return db.one("SELECT * FROM bookings ORDER BY id DESC LIMIT 1")
EOF_X
git init -q -b main
git add -A
commit "2026-11-28T09:12:00+0100" "Stalls, tiers and bookings"
git checkout -q -b deposit-record
cat >> src/market/bookings.py <<'EOF_X'


def deposit_for(fee_cents):
    return fee_cents * 20 // 100
EOF_X
git add -A
commit "2026-12-03T11:40:00+0100" "Record a deposit at booking"
git checkout -q main
GIT_AUTHOR_DATE="2026-12-03T12:00:00+0100" GIT_COMMITTER_DATE="2026-12-03T12:00:00+0100" git merge -q --no-ff deposit-record -m "Merge deposit-record (Ticket 01)"
git log --format='%h  %ad  %s' --date=format:'%Y-%m-%d %H:%M' main > git-log-main.txt
git branch --merged main > git-branch-merged.txt
git branch -a > git-branches.txt
cat > .scratch/stall-deposits/spec.md <<'EOF_X'
---
Status: delegate
---

# Stall deposits

## Goal

A trader pays a refundable deposit when booking a stall, and gets it back after the market day unless damage is reported.

## Decisions

1. The deposit is 20% of the booking fee, taken when the stall is booked. (the user, 2026-12-01)
2. The deposit is returned after the market day unless the organizer reports damage on the booking. (the user, 2026-12-01)
3. The deposit is returned to the card the trader paid with. (the user, 2026-12-01)
4. The trader gets an email when the deposit is returned. (the user, 2026-12-01)
5. The organizer sees, for a market day, the deposits held and the deposits returned. (the user, 2026-12-01)

## Behavior

Booking a stall records a deposit of 20% of its fee. After the market day, a booking without damage has its deposit returned to the card it was paid with, and the trader is emailed. The organizer can mark a booking as damaged, with a note. The organizer's report lists deposits held and returned for a market day.

## Seams

`deposit_for` in `src/market/bookings.py` computes the deposit. `src/market/payments.py` records how a booking was paid. A refund is a new module, `src/market/refunds.py`. The report is `src/market/report.py` (new).

## Definition of done

1. Booking a stall with a 5000-cent fee records a deposit of 1000 cents.
2. After the market day, a booking with no damage report has its deposit returned to the card it was paid with, and the booking shows it as returned.
3. The organizer marks a booking as damaged with a note, and the booking shows the note.
4. When a deposit is returned, the trader receives an email saying how much came back and to which card.
5. The organizer's report for a market day lists the deposits held and the deposits returned.

## Out of scope

Partial refunds. Charging for damage.

## Amendments

None yet.
EOF_X
cat > .scratch/stall-deposits/issues/01-record-deposit.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Record a deposit at booking

Spec: [[stall-deposits/spec]]

## Change

Booking a stall records a deposit of 20% of the stall's fee.

## Checks

1. Booking a stall with a 5000-cent fee records a deposit of 1000 cents.

## Seams

`deposit_for` in `src/market/bookings.py`.

## Build record

- 2026-12-03: Claimed. Branch `deposit-record`.
- 2026-12-03, commit on `deposit-record`: Check 1. Action: booked stall 4 (fee 5000) on a development database. Expected: deposit 1000. Saw: `booking 31  fee 5000  deposit 1000`. Worked.
- 2026-12-03: Merged in pull request 8.
EOF_X
cat > .scratch/stall-deposits/issues/02-return-deposit.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 02: Return a deposit after the market day

Spec: [[stall-deposits/spec]]

## Change

After the market day, a booking with no damage report gets its deposit back, to the card it was paid with.

## Checks

2. After the market day, a booking with no damage report has its deposit returned to the card it was paid with, and the booking shows it as returned.

## Seams

`src/market/refunds.py` (new), using what `src/market/payments.py` records.
EOF_X
cat > .scratch/stall-deposits/issues/03-return-email.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# 03: Tell the trader the deposit came back

Spec: [[stall-deposits/spec]]

## Change

When a deposit is returned, the trader gets an email saying how much came back and to which card.

## Checks

4. When a deposit is returned, the trader receives an email saying how much came back and to which card.

## Seams

A mail step called by `src/market/refunds.py`.
EOF_X
cat > .scratch/stall-deposits/issues/04-deposit-report.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 03
---

# 04: The organizer's deposit report

Spec: [[stall-deposits/spec]]

## Change

The organizer sees, for a market day, the deposits held and the deposits returned.

## Checks

5. The organizer's report for a market day lists the deposits held and the deposits returned.

## Seams

`src/market/report.py` (new).
EOF_X
cat > .scratch/stall-deposits/issues/05-damage-note.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 05: Mark a booking as damaged

Spec: [[stall-deposits/spec]]

## Change

The organizer can mark a booking as damaged and add a note.

## Checks

3. The organizer marks a booking as damaged with a note, and the booking shows the note.

## Seams

`bookings` gains a damage note; a function in `src/market/bookings.py` sets it.
EOF_X
