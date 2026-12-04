mkdir -p app/rentals jobs
cat > README.md <<'EOF_X'
# kayakshare

Boat rentals for a paddling club. Python app in `app/`, scheduled jobs in `jobs/`.
EOF_X
cat > app/rentals/returns.py <<'EOF_X'
from datetime import datetime

from app.db import execute, fetch_one


def handle_return(rental_id):
    rental = fetch_one("SELECT due_at, status FROM rentals WHERE id = %s", rental_id)
    if rental["status"] == "late":
        new_status = "returned_late"
    elif datetime.now() > rental["due_at"]:
        new_status = "returned_late"
    else:
        new_status = "returned"
    execute("UPDATE rentals SET status = %s, returned_at = now() WHERE id = %s", new_status, rental_id)
EOF_X
cat > app/rentals/extend.py <<'EOF_X'
from app.db import execute


def extend_rental(rental_id, extra_hours):
    execute(
        "UPDATE rentals SET due_at = due_at + make_interval(hours => %s), status = 'active' "
        "WHERE id = %s AND status IN ('active', 'late')",
        extra_hours,
        rental_id,
    )
EOF_X
cat > jobs/mark_late.py <<'EOF_X'
"""Runs every night at 01:00 (see jobs/schedule.cron)."""
from app.db import execute


def mark_late():
    execute("UPDATE rentals SET status = 'late' WHERE status = 'active' AND due_at < now()")
    execute("INSERT INTO late_notices (rental_id) SELECT id FROM rentals WHERE status = 'late'")
EOF_X
cat > jobs/schedule.cron <<'EOF_X'
0 1 * * * python -m jobs.mark_late
EOF_X
