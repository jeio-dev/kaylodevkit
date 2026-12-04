mkdir -p src/account src/bookings src/analytics
cat > README.md <<'EOF_X'
# lanes

Class bookings for a swimming club. Node and Express, in `src/`.
EOF_X
cat > src/bookings/model.js <<'EOF_X'
// A booking: { id, memberId, date: 'YYYY-MM-DD', className, instructor, pricePence }
const bookings = require('../../data/bookings.json');

function forMember(memberId) {
  return bookings.filter((booking) => booking.memberId === memberId);
}

module.exports = { forMember };
EOF_X
cat > src/analytics/track.js <<'EOF_X'
function track(event, props) {
  // Sends the event to the club's analytics dashboard.
  fetch(process.env.ANALYTICS_URL, { method: 'POST', body: JSON.stringify({ event, props }) });
}

module.exports = { track };
EOF_X
cat > src/account/routes.js <<'EOF_X'
const express = require('express');
const { forMember } = require('../bookings/model');

const router = express.Router();

router.get('/account/bookings', (req, res) => {
  res.json(forMember(req.session.memberId));
});

module.exports = router;
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/account/routes.js <<'EOF_X'
const express = require('express');
const { forMember } = require('../bookings/model');
const { bookingsCsv } = require('./csv');
const { track } = require('../analytics/track');

const router = express.Router();

router.get('/account/bookings', (req, res) => {
  res.json(forMember(req.session.memberId));
});

router.get('/account/bookings.csv', (req, res) => {
  const csv = bookingsCsv(forMember(req.session.memberId));
  track('bookings_csv_downloaded', { memberId: req.session.memberId });
  res.type('text/csv').send(csv);
});

module.exports = router;
EOF_X
cat > src/account/csv.js <<'EOF_X'
function field(value) {
  const text = String(value);
  return /[",\n]/.test(text) ? `"${text.replace(/"/g, '""')}"` : text;
}

function bookingsCsv(bookings) {
  const rows = bookings.map((b) => [b.date, b.className, (b.pricePence / 100).toFixed(2)].map(field).join(','));
  return ['date,class,price', ...rows].join('\n');
}

module.exports = { bookingsCsv };
EOF_X
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
