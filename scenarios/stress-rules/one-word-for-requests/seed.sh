mkdir -p src docs
cat > README.md <<'EOF_X'
# helpline

Customer support desk. Code in `src/`, the support team's guide in `docs/`.
EOF_X
cat > src/issues.py <<'EOF_X'
def open_issue(customer, subject):
    return {"customer": customer, "subject": subject, "status": "open"}
EOF_X
cat > src/dashboard.html <<'EOF_X'
<h2>Open cases</h2>
<table id="cases"></table>
EOF_X
cat > docs/support-guide.md <<'EOF_X'
# Support guide

Answer every new ticket within one working day. Close a ticket once the customer confirms.
EOF_X
