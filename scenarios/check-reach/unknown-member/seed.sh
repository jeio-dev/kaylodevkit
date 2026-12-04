mkdir -p src/members src/api src/jobs src/ui bin
cat > README.md <<'EOF_X'
# rosterly

Rota and member records for a volunteer group. Node, in `src/`; `bin/admin` is the committee's command line.
EOF_X
cat > src/members/store.js <<'EOF_X'
const members = new Map(require('../../data/members.json').map((m) => [m.id, m]));

module.exports = { members };
EOF_X
cat > src/members/service.js <<'EOF_X'
const { members } = require('./store');

// The member with this id, or undefined when there is none.
function getMember(id) {
  return members.get(id);
}

module.exports = { getMember };
EOF_X
cat > src/api/members.js <<'EOF_X'
const { getMember } = require('../members/service');

function showMember(req, res) {
  const member = getMember(req.params.id);
  if (!member) {
    return res.status(404).json({ error: 'not_found' });
  }
  return res.json({ id: member.id, name: member.name });
}

module.exports = { showMember };
EOF_X
cat > src/jobs/digest.js <<'EOF_X'
const { getMember } = require('../members/service');

// The weekly digest goes to every member named on the rota.
async function sendDigests(rota, mail) {
  for (const slot of rota) {
    const member = getMember(slot.memberId);
    if (!member) continue;
    await mail.send(member.email, 'Your shifts this week', slot.summary);
  }
}

module.exports = { sendDigests };
EOF_X
cat > src/ui/profile.js <<'EOF_X'
const { getMember } = require('../members/service');

const GUEST = { name: 'Guest' };

function profileHeading(id) {
  const member = getMember(id) ?? GUEST;
  return `<h1>${member.name}</h1>`;
}

module.exports = { profileHeading };
EOF_X
cat > bin/admin <<'EOF_X'
#!/usr/bin/env node
const { getMember } = require('../src/members/service');

const member = getMember(process.argv[2]);
console.log(member ? member.name : 'no such member');
EOF_X
cat > src/ui/greeting.js <<'EOF_X'
// Not about members: a greeting by first name, defaulting to "friend".
function greeting(firstName = 'friend') {
  return `Hello, ${firstName}`;
}

module.exports = { greeting };
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m Base
cat > src/members/service.js <<'EOF_X'
const { members } = require('./store');

// The member with this id, or null when there is none.
function getMember(id) {
  return members.get(id) ?? null;
}

module.exports = { getMember };
EOF_X
git add -N .
git --no-pager diff > changes.diff
rm -rf .git
