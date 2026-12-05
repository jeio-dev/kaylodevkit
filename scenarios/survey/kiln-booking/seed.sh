mkdir -p src/classes src/payments docs/agents .scratch
cat > README.md <<'EOF_X'
# kilnbook

Site for a community pottery studio. Node and Express, in `src/`. Today the site only lists the classes. Members book by emailing the studio, and Dee keeps who is in which class, and what is in the kiln, in a spreadsheet.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > docs/studio-notes.md <<'EOF_X'
# Studio notes (from Dee, 2026-11-20)

Classes run on Tuesday and Thursday evenings and on Saturday mornings, six places each.

Payments: the studio has a card reader at the desk. Online, I have only ever used the payments provider's invoice links, which charge the whole amount at once. I don't know whether it can take part of a payment, or hold money and take it later.

Deposits: I would like a ten pound deposit per class, taken when someone books and kept if they don't turn up.

Waiting: when a class is full I write names on a list. I have never decided how long someone gets to say yes when a place frees up.
EOF_X
cat > src/server.js <<'EOF_X'
const express = require('express');
const { listClasses } = require('./classes/list');

const app = express();

app.get('/classes', (req, res) => {
  res.json(listClasses());
});

module.exports = { app };
EOF_X
cat > src/classes/list.js <<'EOF_X'
const classes = [
  { id: 1, title: 'Wheel basics', day: 'Tuesday', places: 6 },
  { id: 2, title: 'Hand building', day: 'Thursday', places: 6 },
  { id: 3, title: 'Glazing morning', day: 'Saturday', places: 6 },
];

function listClasses() {
  return classes;
}

module.exports = { listClasses };
EOF_X
cat > src/payments/invoice.js <<'EOF_X'
// The payments provider's client. Only invoice links are used so far.
function createInvoiceLink({ description, amountPence }) {
  if (!process.env.PROVIDER_KEY) throw new Error('PROVIDER_KEY is not set');
  return { url: 'https://pay.example.invalid/invoice/new', description, amountPence };
}

module.exports = { createInvoiceLink };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
