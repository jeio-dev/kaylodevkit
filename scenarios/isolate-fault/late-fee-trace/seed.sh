mkdir -p billing
cat > README.md <<'EOF_X'
# tabs

Invoicing for a co-working space. Python, in `billing/`. `python -m billing.scheduler` runs the nightly jobs.
EOF_X
cat > billing/late_fees.py <<'EOF_X'
from datetime import date

FEE_RATE = 0.015  # per month overdue


def fee_for(invoice, today=None):
    today = today or date.today()
    months = (today - invoice["due_on"]).days // 30
    if months < 1:
        return 0
    return round(invoice["total_cents"] * FEE_RATE * months)
EOF_X
cat > billing/invoices.py <<'EOF_X'
from billing import db
from billing.late_fees import fee_for


def add_late_fees(today=None):
    for invoice in db.overdue_invoices():
        fee = fee_for(invoice, today)
        if fee:
            db.add_line(invoice["id"], "Late fee", fee)
            db.mark_fee_applied(invoice["id"])
EOF_X
cat > billing/reminders.py <<'EOF_X'
from billing import db, mail


def send_fee_notices():
    for invoice in db.invoices_with_new_fee():
        mail.send(invoice["email"], "late-fee-notice", {"fee": invoice["fee_cents"]})
        db.mark_notice_sent(invoice["id"])
EOF_X
cat > billing/scheduler.py <<'EOF_X'
from billing.invoices import add_late_fees
from billing.reminders import send_fee_notices


def nightly():
    add_late_fees()
    send_fee_notices()


if __name__ == "__main__":
    nightly()
EOF_X
