mkdir -p site docs/agents .scratch/donor-wall/issues .scratch/hut-grant/questions
cat > README.md <<'EOF_X'
# hutlink

Website of a scout group's hut. Static pages in `site/`, no server code. The group is raising money for a new roof, and the donor wall page thanks the people who gave.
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
<title>1st Harbourside Scouts</title>
<h1>1st Harbourside Scouts</h1>
<p>Hut hire and the roof fund.</p>
EOF_X
cat > .scratch/donor-wall/spec.md <<'EOF_X'
---
Status: delegate
---

# Donor wall

## Goal

A page on the hut site that thanks the people who gave to the roof fund.

## Decisions

1. Donors appear by first name and the year they gave.
2. Children's names are shown only with a signed permission form.

## Definition of done

1. The page lists every donor who agreed to be shown.
EOF_X
cat > .scratch/donor-wall/issues/01-page-layout.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Page layout

Spec: [Donor wall](../spec.md)

## Change

A donor wall page with a heading, a list of donors and the roof fund total.

## Build record

- 2026-11-18: Claimed. Branch wall-layout.
- 2026-11-20: Pull request 8 merged. Marked done.
EOF_X
cat > .scratch/donor-wall/issues/02-donor-list.md <<'EOF_X'
---
Status: done
Blocked by:
  - 01
---

# 02: Donor list from the fund sheet

Spec: [Donor wall](../spec.md)

## Change

The page reads the donors who agreed to be shown from the fund sheet.

## Build record

- 2026-11-22: Claimed. Branch wall-list.
- 2026-11-25: Pull request 10 merged. Marked done.
EOF_X
cat > .scratch/donor-wall/issues/03-grant-credit.md <<'EOF_X'
---
Status: waiting
Waiting on: [Grant terms](../../hut-grant/questions/01-grant-terms.md)
Blocked by: []
---

# 03: Credit line for the roof grant

Spec: [Donor wall](../spec.md)

## Change

The page carries the credit line the grant requires.

## Build record

- 2026-11-26: Claimed. Branch grant-credit.
- 2026-11-28: Pull request 11 merged. Held back until the grant terms say how the credit must read.
EOF_X
cat > .scratch/donor-wall/issues/04-donor-names.md <<'EOF_X'
---
Status: active
Blocked by:
  - 01
---

# 04: Children's names on the wall

Spec: [Donor wall](../spec.md)

## Change

Children who gave from their pocket money appear by first name, in a "Young donors" list under the main list.

## Build record

- 2026-11-29: Claimed. Branch young-donors.
- 2026-12-03: Pull request 14 merged.
EOF_X
cat > .scratch/donor-wall/issues/05-thank-you-email.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 04
---

# 05: Thank-you email to everyone on the wall

Spec: [Donor wall](../spec.md)

## Change

Once the wall is live, each donor on it gets one email with a link to their entry.
EOF_X
cat > .scratch/donor-wall/issues/06-roofer-invoice.md <<'EOF_X'
---
Status: waiting
Waiting on: the roofer's final invoice, due 2026-12-20
Blocked by: []
---

# 06: Show the final cost on the wall

Spec: [Donor wall](../spec.md)

## Change

The page shows what the roof cost in the end, next to the amount raised.

## Build record

- 2026-12-01: Claimed. Branch final-cost.
- 2026-12-02: Page built from a placeholder figure. Pull request 13 merged.
EOF_X
cat > .scratch/donor-wall/issues/07-old-roof-photos.md <<'EOF_X'
---
Status: active
Blocked by: []
---

# 07: Photos of the old roof

Spec: [Donor wall](../spec.md)

## Change

Three photos of the old roof appear at the top of the page.

## Build record

- 2026-12-02: Claimed. Branch roof-photos.
- 2026-12-04: Still waiting for Jo to send the photos; nothing else left to do on it.
EOF_X
cat > .scratch/donor-wall/issues/08-photo-alt-text.md <<'EOF_X'
---
Status: delegate
Blocked by: []
---

# 08: Alt text for the page's images

Spec: [Donor wall](../spec.md)

## Change

Every image on the donor wall page has alt text that says what it shows.
EOF_X
cat > .scratch/hut-grant/questions/01-grant-terms.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# How the roof grant must be credited

Kind: look it up
Rests on: nothing

## Question

Which credit line does the grant require on the group's site?

## Answer

"Roof funded in part by the Harbourside Community Fund." The user, 2026-12-02: "that wording, exactly, from the grant letter".
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
