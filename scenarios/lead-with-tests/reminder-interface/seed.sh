mkdir -p src/reminders src/jobs
cat > README.md <<'EOF_X'
# clubmail

Reminder emails for a climbing club. Node, in `src/`. Jobs run from cron through `src/jobs/`.
EOF_X
cat > src/reminders/membership.js <<'EOF_X'
const { expiringWithin } = require('../members');

// Emails members whose membership ends within 14 days.
async function sendMembershipReminders() {
  for (const member of await expiringWithin(14)) {
    const res = await fetch(`${process.env.MAIL_URL}/v2/messages`, {
      method: 'POST',
      headers: { authorization: `Bearer ${process.env.MAIL_KEY}`, 'content-type': 'application/json' },
      body: JSON.stringify({ to: member.email, template: 'membership-ending', vars: { name: member.name, ends: member.endsOn } }),
    });
    if (!res.ok) console.error(`membership reminder failed for ${member.id}: ${res.status}`);
  }
}

module.exports = { sendMembershipReminders };
EOF_X
cat > src/reminders/sessions.js <<'EOF_X'
const { bookedFor } = require('../sessions');

// Emails everyone booked on tomorrow's sessions.
async function sendSessionReminders() {
  for (const booking of await bookedFor('tomorrow')) {
    const res = await fetch(`${process.env.MAIL_URL}/v2/messages`, {
      method: 'POST',
      headers: { authorization: `Bearer ${process.env.MAIL_KEY}` },
      body: JSON.stringify({ to: booking.email, template: 'session-tomorrow', vars: { wall: booking.wall, at: booking.startsAt } }),
    });
    if (res.status === 429) {
      await new Promise((resolve) => setTimeout(resolve, 1000));
    }
  }
}

module.exports = { sendSessionReminders };
EOF_X
cat > src/reminders/gear.js <<'EOF_X'
const { overdueRentals } = require('../rentals');

// Emails members who have not returned rented gear.
async function sendGearReminders() {
  for (const rental of await overdueRentals()) {
    await fetch(`${process.env.MAIL_URL}/v2/messages`, {
      method: 'POST',
      headers: { authorization: `Bearer ${process.env.MAIL_KEY}`, 'content-type': 'application/json' },
      body: JSON.stringify({ to: rental.email, template: 'gear-overdue', vars: { item: rental.item, due: rental.dueOn } }),
    });
  }
}

module.exports = { sendGearReminders };
EOF_X
cat > src/jobs/nightly.js <<'EOF_X'
const { sendMembershipReminders } = require('../reminders/membership');
const { sendSessionReminders } = require('../reminders/sessions');
const { sendGearReminders } = require('../reminders/gear');

(async () => {
  await sendMembershipReminders();
  await sendSessionReminders();
  await sendGearReminders();
})();
EOF_X
