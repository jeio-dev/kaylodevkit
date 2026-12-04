mkdir -p src/notify src/accounts src/bookings src/jobs docs/agents qa .scratch/court-texts
cat > README.md <<'EOF_X'
# courtclub

Court bookings for a tennis club. Python, in `src/`. Members book courts; the club emails them about it.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/notify/email.py <<'EOF_X'
import smtplib

from config import SENDER, SMTP_HOST

def render(template_name, values):
    return templates[template_name].format(**values)

def open_connection():
    return smtplib.SMTP(SMTP_HOST)

def deliver(conn, to, subject, body):
    conn.sendmail(SENDER, [to], f"Subject: {subject}\n\n{body}")
EOF_X
cat > src/accounts/welcome.py <<'EOF_X'
from notify.email import deliver, open_connection, render

def send_welcome(member):
    conn = open_connection()
    deliver(conn, member.email, "Welcome to the club", render("welcome", {"name": member.name}))
    conn.quit()
EOF_X
cat > src/bookings/confirm.py <<'EOF_X'
from notify.email import deliver, open_connection, render

def send_confirmation(booking):
    body = render("confirmation", {"court": booking.court, "starts": booking.starts_at})
    conn = open_connection()
    try:
        deliver(conn, booking.member.email, f"Court {booking.court} booked", body)
    finally:
        conn.quit()
EOF_X
cat > src/jobs/daily_reminders.py <<'EOF_X'
from notify.email import deliver, open_connection, render

def send_reminders(bookings):
    conn = open_connection()
    for booking in bookings:
        body = render("reminder", {"court": booking.court, "starts": booking.starts_at})
        deliver(conn, booking.member.email, "Your court tomorrow", body)
    conn.quit()
EOF_X
cat > qa/notify_qa.py <<'EOF_X'
from unittest.mock import patch

from bookings.confirm import send_confirmation

@patch("bookings.confirm.deliver")
@patch("bookings.confirm.open_connection")
def confirmation_is_delivered(open_connection, deliver, booking):
    send_confirmation(booking)
    assert deliver.called
EOF_X
cat > .scratch/court-texts/spec.md <<'EOF_X'
---
Status: clarify
---

# Booking reminders by text message (draft)

## Goal

Members get a text message 2 hours before a booked court, in addition to the emails they get today.

## Decisions

1. The text goes out 2 hours before the booking starts. (the user, 2026-12-03: "two hours, not three")
2. A member with no phone number gets no text, and nothing else changes for them. (recap 2)
3. Members can switch texts off in their settings. (recap 3)

## Open questions

- How reminders are sent, so that the email and the text share one way in: today three places call `src/notify/email.py` each in their own way. (recap 5: "work out the interface properly")
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
