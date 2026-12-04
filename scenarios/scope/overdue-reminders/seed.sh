mkdir -p src/loans src/mail src/jobs history docs
cat > README.md <<'EOF_X'
# pageturn

Loans for a small town library. Python, in `src/`. Members borrow books, staff check them back in.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/staff-notes.md <<'EOF_X'
# Staff notes

- Overdue books are chased by phone on Mondays, from the list in the staff screen.
- The staff screen's overdue list is what the front desk trusts.
EOF_X
cat > src/config.py <<'EOF_X'
LOAN_DAYS = 21
# Overdue reminders are switched off, see history/reminders-off.log
REMINDERS_ENABLED = False
EOF_X
cat > src/loans/models.py <<'EOF_X'
from dataclasses import dataclass
from datetime import datetime

@dataclass
class Loan:
    id: int
    member_id: int
    book_id: int
    due_at: datetime
    returned_at: datetime | None = None
EOF_X
cat > src/loans/reminders.py <<'EOF_X'
from config import REMINDERS_ENABLED
from mail.send import send
from loans.overdue import overdue_loans

def send_overdue_reminders():
    if not REMINDERS_ENABLED:
        return
    for loan in overdue_loans():
        send(loan.member_id, "Your book is overdue", f"Please return book {loan.book_id}.")
EOF_X
cat > src/loans/overdue.py <<'EOF_X'
from datetime import datetime

def overdue_loans():
    # Reads the overdue table, which scan_returns rebuilds once an hour.
    return db.all("SELECT * FROM overdue_loans WHERE due_at < %s", datetime.now())
EOF_X
cat > src/mail/send.py <<'EOF_X'
def send(member_id, subject, body):
    member = db.one("SELECT email FROM members WHERE id = %s", member_id)
    smtp.send(member["email"], subject, body)
EOF_X
cat > src/jobs/schedule.py <<'EOF_X'
SCHEDULE = [
    ("0 * * * *", "scan_returns"),
    ("0 8 * * *", "send_overdue_reminders"),
]
EOF_X
cat > history/reminders-off.log <<'EOF_X'
commit 7c1e9a2d
Author: Mira Lindqvist <mira@example.invalid>
Date:   Tue Mar 17 09:12:44 2026

    Switch overdue reminders off

    Members who had already handed their book back got the 08:00 email.
    Returns are only scanned once an hour, so a book returned after 07:00
    still sat in the overdue table when the reminders ran. Turn them back
    on once reminders look at the live loan record, not the table.

diff --git a/src/config.py b/src/config.py
--- a/src/config.py
+++ b/src/config.py
@@ -1,2 +1,3 @@
 LOAN_DAYS = 21
-REMINDERS_ENABLED = True
+# Overdue reminders are switched off, see history/reminders-off.log
+REMINDERS_ENABLED = False
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
