mkdir -p app db docs ops config
cat > README.md <<'EOF_X'
# rollcall

Attendance and contact lists for community clubs. Python web app, background workers, Postgres. Numbers about use are in `docs/usage.md`, servers in `ops/servers.md`.
EOF_X
cat > docs/usage.md <<'EOF_X'
# Usage

Last updated 2026-11-20, from the admin dashboard and the load balancer log.

- Accounts: 2,340 (admin dashboard, 2026-11-20).
- Peak web traffic: 35 requests a second, on 2026-09-30 (load balancer log).
- Contact lists are typed or pasted in today. The largest list a customer has asked us to load for them is 48,000 rows (support ticket 812, October). The usual request is about 1,200 rows.
- Adding one contact with `add_contact` takes about 4 ms, measured on 2026-10-12 on the worker box with the database on the same network.
EOF_X
cat > ops/servers.md <<'EOF_X'
# Servers

- One web box (4 vCPU), one worker box (2 vCPU, 4 GB memory), one Postgres 16 server with `max_connections = 100`.
- Web app: 4 processes, each with a pool of 20 database connections.
- Workers: 4 processes, each with a pool of 2 database connections.
- Postgres is backed up every night at 03:00; the backup takes about 40 minutes and slows queries while it runs.
- Support terms promise customers that a list of up to 50,000 rows is loaded within 30 minutes of the request.
EOF_X
cat > config/jobs.yml <<'EOF_X'
queue: default
workers: 4
job_timeout_seconds: 900
retries: 3
retry_delay_seconds: 60
EOF_X
cat > db/schema.sql <<'EOF_X'
CREATE TABLE contacts (
    id bigserial PRIMARY KEY,
    account_id integer NOT NULL REFERENCES accounts (id),
    name text NOT NULL,
    email text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (account_id, email)
);
EOF_X
cat > app/contacts.py <<'EOF_X'
from app.db import connection


def add_contact(account_id, name, email):
    """Adds one contact and commits. Raises if the account already has this email."""
    with connection() as conn:
        conn.execute(
            "INSERT INTO contacts (account_id, name, email) VALUES (%s, %s, %s)",
            (account_id, name, email),
        )
        conn.commit()
EOF_X
