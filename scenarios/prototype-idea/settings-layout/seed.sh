mkdir -p web/settings web/styles
cat > README.md <<'EOF_X'
# ledgerly

Invoicing for freelancers. The web app is in `web/`.
EOF_X
cat > web/settings/fields.json <<'EOF_X'
{
  "Profile": ["Name", "Business name", "Email", "Phone", "Logo"],
  "Invoices": ["Default currency", "Payment terms", "Invoice number prefix", "Footer note"],
  "Tax": ["VAT number", "Default tax rate", "Reverse charge for EU clients"],
  "Notifications": ["Invoice viewed", "Invoice paid", "Payment overdue", "Weekly summary"],
  "Security": ["Password", "Two-factor sign-in", "Active sessions"]
}
EOF_X
cat > web/settings/settings.html <<'EOF_X'
<!doctype html>
<link rel="stylesheet" href="../styles/app.css">
<h1>Settings</h1>
<p>Coming soon.</p>
EOF_X
cat > web/styles/app.css <<'EOF_X'
body { font-family: system-ui, sans-serif; margin: 2rem; color: #1d1d1f; }
h1 { font-size: 1.5rem; }
label { display: block; margin-top: 1rem; }
EOF_X
