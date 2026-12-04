mkdir -p web/dashboard
cat > README.md <<'EOF_X'
# pantry

Stock keeping for community food banks. The web app is in `web/`.
EOF_X
cat > web/dashboard/metrics.json <<'EOF_X'
{
  "week": "2026-11-23",
  "items_in_stock": 1842,
  "items_expiring_in_7_days": 96,
  "donations_received": 41,
  "households_served": 187,
  "daily_households": [22, 31, 28, 35, 40, 19, 12],
  "daily_donations": [5, 8, 6, 9, 7, 4, 2]
}
EOF_X
cat > web/dashboard/dashboard.html <<'EOF_X'
<!doctype html>
<link rel="stylesheet" href="dashboard.css">
<h1>Dashboard</h1>
<p>Nothing here yet.</p>
EOF_X
cat > web/dashboard/dashboard.css <<'EOF_X'
body { font-family: system-ui, sans-serif; margin: 2rem; color: #222; }
h1 { font-size: 1.4rem; }
EOF_X
