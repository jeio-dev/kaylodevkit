mkdir -p app docs
cat > README.md <<'EOF_X'
# tallybook

Bookkeeping for small shops. A Flask app on Postgres, run on one small VM: the app and the database, nothing else. Card payments reach us as webhooks from the processor.
EOF_X
cat > docker-compose.yml <<'EOF_X'
services:
  app:
    build: .
    ports: ["8000:8000"]
    environment:
      DATABASE_URL: postgresql://tally:tally@db/tally
    depends_on: [db]
  db:
    image: postgres:16
    volumes: ["pgdata:/var/lib/postgresql/data"]
volumes:
  pgdata:
EOF_X
cat > requirements.txt <<'EOF_X'
flask==3.0.3
sqlalchemy==2.0.31
psycopg[binary]==3.2.1
gunicorn==22.0.0
EOF_X
cat > app/config.py <<'EOF_X'
import os

SECRET_KEY = os.environ["SECRET_KEY"]  # sessions are signed cookies
DATABASE_URL = os.environ["DATABASE_URL"]
EOF_X
cat > app/models.py <<'EOF_X'
from sqlalchemy import Column, DateTime, ForeignKey, Integer, String, func
from sqlalchemy.orm import declarative_base

Base = declarative_base()


class Account(Base):
    __tablename__ = "accounts"
    id = Column(Integer, primary_key=True)
    shop_name = Column(String, nullable=False)
    balance_cents = Column(Integer, nullable=False, default=0)


class Payment(Base):
    __tablename__ = "payments"
    id = Column(Integer, primary_key=True)
    account_id = Column(Integer, ForeignKey("accounts.id"), nullable=False)
    amount_cents = Column(Integer, nullable=False)
    processor_event_id = Column(String, nullable=False)
    created_at = Column(DateTime, server_default=func.now())
EOF_X
cat > app/webhooks.py <<'EOF_X'
from app.db import session
from app.models import Account, Payment


def handle_payment_webhook(payload):
    """Called by the route that receives the processor's payment.succeeded events."""
    with session() as s:
        account = s.get(Account, payload["account_id"])
        account.balance_cents += payload["amount_cents"]
        s.add(Payment(
            account_id=account.id,
            amount_cents=payload["amount_cents"],
            processor_event_id=payload["event_id"],
        ))
        s.commit()
EOF_X
cat > docs/duplicate-webhooks.md <<'EOF_X'
# Duplicate webhook deliveries

## What happened

On 14 March the processor re-sent a payment.succeeded event because our handler took longer than 30 seconds to answer (month end, slow database). The first delivery had already credited the account. 212 accounts were credited twice and fixed by hand.

The processor says it may also deliver one event twice at the same moment, and that events can arrive out of order.

## Ideas so far

- **Dana**: put a unique constraint on payments.processor_event_id and let the insert fail on a repeat. The handler catches the error and answers 200.
- **Marcus**: add a processed_events table with the event id as its primary key. Insert into it in the same transaction as the credit, and skip the event if the insert conflicts.
- **Lee**: keep recent event ids in Redis with a 48 hour expiry, and check there first. We already run Redis for sessions, so it adds no infrastructure and it is fast.
EOF_X
