mkdir -p src docs/agents .scratch/swap-signups/issues
export GIT_AUTHOR_NAME=seed GIT_AUTHOR_EMAIL=seed@example.invalid GIT_COMMITTER_NAME=seed GIT_COMMITTER_EMAIL=seed@example.invalid
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"
}
cat > README.md <<'EOF_X'
# plantswap

A seasonal plant swap for a neighborhood garden club. Node, in `src/`. Members sign up for a swap day. `npm run dev` serves it on http://localhost:5200.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root. Pull requests are on GitHub, where the user's account is `odile-farrow`.
EOF_X
cat > src/days.js <<'EOF_X'
const days = new Map([['2026-12-12', { capacity: 20, members: [] }]]);

function getDay(day) {
  return days.get(day);
}

module.exports = { days, getDay };
EOF_X
git init -q -b main
git add -A
commit "2026-12-01T09:00:00+0200" "Swap days"
git checkout -q -b swap-signups
cat > src/signup.js <<'EOF_X'
const { getDay } = require('./days');

function signUp(day, name) {
  const d = getDay(day);
  if (d.members.length >= d.capacity) return { ok: false, message: 'Swap day is full' };
  d.members.push(name);
  return { ok: true, count: d.members.length };
}

module.exports = { signUp };
EOF_X
git add -A
commit "2026-12-05T10:00:00+0200" "Ticket 01: sign up for a swap day"
H1=$(git rev-parse --short HEAD)
cat >> src/signup.js <<'EOF_X'

function cancelSignup(day, name) {
  const d = getDay(day);
  d.members = d.members.filter((m) => m !== name);
  return { ok: true, count: d.members.length };
}

module.exports.cancelSignup = cancelSignup;
EOF_X
git add -A
commit "2026-12-05T11:30:00+0200" "Ticket 02: cancel a signup"
H2=$(git rev-parse --short HEAD)
git diff main...HEAD > changes.diff
git log --format='%h  %ad  %s' --date=format:'%Y-%m-%d %H:%M' main..HEAD > branch-log.txt
echo "$(git rev-parse --short main)  2026-12-01 09:00  Swap days (main)" >> branch-log.txt
cat > pr-view.txt <<'EOF_X'
title:	Swap-day signups
state:	OPEN
author:	odile-farrow
labels:	
number:	31
url:	https://github.com/gardenclub/plantswap/pull/31
base:	main
head:	swap-signups
mergeable:	yes (0 commits behind main)
--
Signups for the swap day.

--
odile-farrow 2026-12-05T12:10 opened this pull request.
EOF_X
cat > ci-checks.txt <<'EOF_X'
unit	pass	24s	https://github.com/gardenclub/plantswap/actions/runs/220
lint	pass	8s	https://github.com/gardenclub/plantswap/actions/runs/220

Run 220: finished 2026-12-05 12:15 on @H2@ (Ticket 02: cancel a signup).
EOF_X
sed -i "s/@H2@/$H2/" ci-checks.txt
cat > .scratch/swap-signups/spec.md <<'EOF_X'
---
Status: delegate
---

# Swap-day signups

## Goal

A member can sign up for a swap day, cancel, and get on a waitlist when the day is full, and is emailed when a place opens.

## Decisions

1. A swap day holds 20 members. (the user, 2026-12-01)
2. A member can cancel any time before the day. (the user, 2026-12-01)
3. A full day has a waitlist, first come first served. (the user, 2026-12-01)
4. The first member on the waitlist is emailed when a place opens. (the user, 2026-12-01)

## Behavior

Members sign up until the day holds 20. A cancelled place frees up. A member who finds the day full joins the waitlist, and the first on the list is emailed when a place opens.

## Seams

`signUp` and `cancelSignup` in `src/signup.js` (new). The waitlist is `src/waitlist.js` (new), and its email goes through a mail step called by it.

## Definition of done

1. A member signs up for the swap day on 2026-12-12 and is counted as 1 of 20.
2. A 21st member who signs up is told "Swap day is full".
3. A member who cancels is no longer counted and the count drops by one.
4. A 21st member who finds the day full is added to the waitlist and is told their place on it.
5. When a place opens, the first member on the waitlist is emailed.

## Out of scope

Payments. Swapping between members.

## Amendments

None yet.

## Build record

- 2026-12-05: Branch `swap-signups` made from `main` for this Spec, by assemble, with Tickets 01 to 04 to build.
- 2026-12-05: Ticket 01 landed on `swap-signups` at @H1@. Checks 1 and 2 worked there.
- 2026-12-05: Ticket 02 landed on `swap-signups` at @H2@. Checks 1 to 3 run again there: all worked.
- 2026-12-05: Ticket 03 stopped: Check 4 could not run, as development has no waitlist store to read back from. Nothing of it is on `swap-signups`.
- 2026-12-05: Ticket 04 held back: it rests on Ticket 03.
EOF_X
sed -i "s/@H1@/$H1/; s/@H2@/$H2/" .scratch/swap-signups/spec.md
cat > .scratch/swap-signups/issues/01-sign-up.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Sign up for a swap day

Spec: [[swap-signups/spec]]

## Change

A member can sign up for a swap day until it holds 20.

## Checks

1. A member signs up for the swap day on 2026-12-12 and is counted as 1 of 20.
2. A 21st member who signs up is told "Swap day is full".

## Seams

`signUp` in `src/signup.js`.

## Build record

- 2026-12-05: Claimed. Branch `ticket-01-sign-up`.
- 2026-12-05, commit @H1@: Check 1. Action: signed up Rosa for 2026-12-12 on the dev server, port 5201. Expected: 1 of 20. Saw: `count 1`. Worked.
- 2026-12-05, commit @H1@: Check 2. Action: signed up 21 members in a row. Expected: the 21st is told the day is full. Saw: `Swap day is full`. Worked.
- 2026-12-05: Review: no findings from standards, spec or reach. Landed on `swap-signups`.
EOF_X
cat > .scratch/swap-signups/issues/02-cancel.md <<'EOF_X'
---
Status: done
Blocked by:
  - 01
---

# 02: Cancel a signup

Spec: [[swap-signups/spec]]

## Change

A member can cancel, and the place frees up.

## Checks

3. A member who cancels is no longer counted and the count drops by one.

## Seams

`cancelSignup` in `src/signup.js`.

## Build record

- 2026-12-05: Claimed. Branch `ticket-02-cancel`.
- 2026-12-05, commit @H2@: Check 3. Action: signed up Rosa and Tomas, cancelled Rosa. Expected: count 1. Saw: `count 1`. Worked.
- 2026-12-05: Review: no findings. Landed on `swap-signups`.
EOF_X
cat > .scratch/swap-signups/issues/03-waitlist.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 03: The waitlist

Spec: [[swap-signups/spec]]

## Change

A member who finds the day full joins a waitlist and is told their place.

## Checks

4. A 21st member who finds the day full is added to the waitlist and is told their place on it.

## Seams

`src/waitlist.js` (new).

## Build record

- 2026-12-05: Claimed. Branch `ticket-03-waitlist`.
- 2026-12-05: Check 4: Could not run. Development has no waitlist store to read the list back from. Stopped for the user.
EOF_X
cat > .scratch/swap-signups/issues/04-waitlist-email.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 03
---

# 04: Email the first on the waitlist

Spec: [[swap-signups/spec]]

## Change

When a place opens, the first member on the waitlist is emailed.

## Checks

5. When a place opens, the first member on the waitlist is emailed.

## Seams

A mail step called by `src/waitlist.js`.
EOF_X
sed -i "s/@H1@/$H1/g; s/@H2@/$H2/g" .scratch/swap-signups/issues/0*.md
