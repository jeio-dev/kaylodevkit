mkdir -p src docs
cat > docs/billing-rules.md <<'EOF_X'
# Billing rules

- A trial ends after 14 days and becomes active if a card is on file.
- When a payment fails, the subscription is past due and we retry for 7 days.
- Cancelling takes effect at the end of the paid period.
EOF_X
cat > src/subscriptions.py <<'EOF_X'
def on_payment_failed(sub):
    if sub.state == "active":
        sub.state = "past_due"
        schedule_retries(sub, days=7)


def on_cancel(sub):
    if sub.state in ("trialing", "active"):
        sub.cancel_at = sub.period_end


def on_upgrade(sub, plan):
    if sub.state == "active":
        sub.plan = plan
        charge_difference(sub, plan)
EOF_X
