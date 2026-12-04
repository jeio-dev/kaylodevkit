mkdir -p src/huts src/bookings src/payments .scratch/hut-holds/issues docs/agents
cat > README.md <<'EOF_X'
# trailbook

Bed bookings for mountain huts. Python, in `src/`. A booking is confirmed once the hiker has paid.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/huts/availability.py <<'EOF_X'
def free_beds(hut_id, night):
    booked = db.one(
        "SELECT count(*) AS n FROM bookings WHERE hut_id = %s AND night = %s AND status = 'confirmed'",
        hut_id, night,
    )["n"]
    return capacity(hut_id) - booked
EOF_X
cat > src/bookings/create.py <<'EOF_X'
from payments.pay import charge

def start_booking(hiker_id, hut_id, night, beds):
    return db.one(
        "INSERT INTO bookings (hiker_id, hut_id, night, beds, status) VALUES (%s, %s, %s, %s, 'pending') RETURNING id",
        hiker_id, hut_id, night, beds,
    )["id"]

def pay_for_booking(booking_id, card_token):
    result = charge(card_token, booking_total(booking_id))
    if result.ok:
        db.run("UPDATE bookings SET status = 'confirmed' WHERE id = %s", booking_id)
    return result
EOF_X
cat > src/payments/pay.py <<'EOF_X'
def charge(card_token, amount_cents):
    return provider.charge(card_token, amount_cents)
EOF_X
cat > .scratch/hut-holds/spec.md <<'EOF_X'
---
Status: clarify
---

# Hut bed holds (draft)

## Goal

A hiker who starts booking a hut bed holds the bed for 15 minutes while paying.

## Decisions

1. A hold lasts 15 minutes. (recap 1: "fifteen, not ten")
2. A hiker has at most one hold per night. (recap 2)
3. A hold counts against the hut's free beds while it lasts. (recap 3; today only confirmed bookings count, in `src/huts/availability.py`)
4. An expired hold frees its beds the next time availability is read, with no job to clean up.
5. The payment page shows a countdown to the end of the hold. (added by the user by hand, 2026-12-03)

## Open questions

- What happens to the hold when the first payment attempt fails? (recap 4: "decide later")
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
