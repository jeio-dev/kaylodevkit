mkdir -p app/orders app/notify app/accounts jobs .scratch/notify-part
cat > README.md <<'EOF_X'
# parcelpost

Parcel tracking for small couriers. Python, in `app/`, scheduled jobs in `jobs/`. Customers are told about their parcels by email and text message.
EOF_X
cat > app/notify/email.py <<'EOF_X'
from app.db import execute

def send_email(customer, subject, body):
    smtp.send(customer.email, subject, body)
    execute("INSERT INTO notification_log (customer_id, channel, subject) VALUES (%s, 'email', %s)", customer.id, subject)
EOF_X
cat > app/notify/sms.py <<'EOF_X'
from app.db import execute

def send_sms(customer, text):
    gateway.send(customer.phone, text)
    execute("INSERT INTO notification_log (customer_id, channel, subject) VALUES (%s, 'sms', %s)", customer.id, text[:40])
EOF_X
cat > app/orders/status.py <<'EOF_X'
from app.notify.email import send_email
from app.notify.sms import send_sms

def mark_delivered(parcel):
    parcel.status = "delivered"
    send_email(parcel.customer, "Delivered", "Your parcel arrived.")
    if parcel.customer.wants_sms:
        send_sms(parcel.customer, "Your parcel arrived.")
EOF_X
cat > app/accounts/settings.py <<'EOF_X'
from app.db import fetch_all

def recent_notifications(customer_id):
    return fetch_all("SELECT channel, subject, sent_at FROM notification_log WHERE customer_id = %s ORDER BY sent_at DESC LIMIT 20", customer_id)
EOF_X
cat > jobs/late_parcels.py <<'EOF_X'
from app.notify.email import send_email

def warn_late():
    for parcel in late_parcels():
        send_email(parcel.customer, "Running late", "Your parcel is running late.")
EOF_X
cat > .scratch/notify-part/spec.md <<'EOF_X'
---
Status: delegate
---

# Notifications as a part of their own

## Goal

Notifications can change without touching the rest of the app.

## Decisions

1. Email and text messages move together.
2. The rest of the app asks the new part to notify a customer; it never talks to a mail server or a gateway.

## Definition of done

1. A delivered parcel still sends one email, and one text message to a customer who wants them.
2. The account page still lists a customer's 20 most recent notifications.
3. A late parcel still sends the warning email.

## Out of scope

New channels.

## Amendments

None yet.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
