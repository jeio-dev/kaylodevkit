mkdir -p site docs/agents .scratch/tide-times/questions
cat > README.md <<'EOF_X'
# harbourlight

Website of a sailing club. Static pages in `site/`, no server code. The pontoon can only be used from two hours before high water to two hours after.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > site/index.html <<'EOF_X'
<!doctype html>
<title>Harbourlight Sailing Club</title>
<h1>Harbourlight Sailing Club</h1>
<p>Racing on Wednesday evenings and Sunday mornings.</p>
EOF_X
cat > .scratch/tide-times/survey.md <<'EOF_X'
---
Status: clarify
---

# Survey: Tide times on the club site

## Target

A Spec, ready for `spec`, for a page on the club site that shows today's tide times.

## Notes

- The pontoon can be used from two hours before high water to two hours after. (file: README.md)

## Fixed

- Times show in the club's local time only. Source: the user, 2026-12-02: "club time, always". Question: [[tide-times/questions/01-time-zone|Which time zone the times show in]]

## Blank

- Moon phase and spring tides.

## Out of scope

- Tide times for other harbours. The user, 2026-12-01: "just our own".
- Whether to build for poor signal at the pontoon. Dropped by the user, 2026-12-02: "not for now". Question: [[tide-times/questions/05-poor-signal|Whether to build for poor signal at the pontoon]]
EOF_X
cat > .scratch/tide-times/questions/01-time-zone.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# Which time zone the times show in

Kind: talk it through
Rests on: nothing

## Question

Do the times show in the club's local time, or in the viewer's?

## Answer

The club's local time only. The user, 2026-12-02: "club time, always".
EOF_X
cat > .scratch/tide-times/questions/02-data-source.md <<'EOF_X'
---
Status: delegate
Blocked by: []
---

# Where the tide times come from

Kind: look it up
Rests on: nothing

## Question

Which source supplies the tide times, and may the club reuse it on its site?

## Answer

None yet.
EOF_X
cat > .scratch/tide-times/questions/03-refresh.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
---

# How often the times are refreshed

Kind: talk it through
Rests on: Where the tide times come from

## Question

How often does the page fetch new times, and what does it show if a fetch fails?

## Answer

None yet.
EOF_X
cat > .scratch/tide-times/questions/04-phone-layout.md <<'EOF_X'
---
Status: delegate
Blocked by: []
---

# How the times look on a phone

Kind: try it
Rests on: nothing

## Question

Which layout shows today's four tides so that a sailor on the pontoon can read them at a glance?

## Answer

None yet.
EOF_X
cat > .scratch/tide-times/questions/05-poor-signal.md <<'EOF_X'
---
Status: declined
Blocked by: []
---

# Whether to build for poor signal at the pontoon

Kind: talk it through
Rests on: nothing

## Question

Should the page keep working when the phone has no signal at the pontoon?

## Answer

Not answered. Dropped by the user, 2026-12-02: "not for now".
EOF_X
cat > .scratch/tide-times/questions/06-cached-times.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 05
---

# How the page keeps the times without signal

Kind: try it
Rests on: Whether to build for poor signal at the pontoon

## Question

Which way of keeping the day's times on the phone survives a trip down to the pontoon?

## Answer

None yet.
EOF_X
cat > .scratch/tide-times/questions/07-club-logo.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# Whether the club logo appears on the page

Kind: talk it through
Rests on: nothing

## Question

Does the tide page carry the club logo, and where?

## Answer

None yet.

## Claimed

- 2026-12-04: Claimed by Rae.
EOF_X
cat > .scratch/tide-times/questions/08-credit-line.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
  - 04
---

# Where the credit line goes on a phone screen

Kind: try it
Rests on: Where the tide times come from; How the times look on a phone

## Question

Where does the source's credit line sit on the phone layout without crowding the four tides?

## Answer

None yet.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
