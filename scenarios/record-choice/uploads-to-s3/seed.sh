mkdir -p docs/adr docs/incidents src
cat > README.md <<'EOF_X'
# filebox

Document sharing for accounting firms and their clients. Decisions are in `docs/adr/`, one numbered file each; incident write-ups in `docs/incidents/`.
EOF_X
cat > docs/adr/0001-use-postgres.md <<'EOF_X'
# 1. Use Postgres

Status: accepted, 2025-02-10

We store everything in Postgres, because the firm's IT team already runs it and backs it up.
EOF_X
cat > docs/adr/0002-uploads-through-app-server.md <<'EOF_X'
# 2. Uploads go through the app server

Status: accepted, 2025-03-04

Every uploaded file passes through the app server so that it is virus-scanned before it is stored. Clients' tax documents come from outside the firm, and our insurer requires the scan.
EOF_X
cat > docs/incidents/2026-10-31-uploads-down.md <<'EOF_X'
# 2026-10-31: uploads down for three hours

At month end, when clients send their statements, the app server's disk filled with partly uploaded files. Every upload failed until the temporary folder was cleared by hand.
EOF_X
cat > src/uploads.py <<'EOF_X'
from storage import s3_put
from scanning import scan


def handle_upload(request):
    path = request.save_to_temp()
    scan(path)  # raises if the file is infected
    return s3_put(path)
EOF_X
