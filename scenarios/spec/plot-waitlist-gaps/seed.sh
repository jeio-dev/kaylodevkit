mkdir -p src/plots src/web docs/agents .scratch/plot-waitlist/questions
cat > README.md <<'EOF_X'
# plotshare

Site of a town allotment association. Python, in `src/`. There are 40 plots. Households apply for one by letter, and the secretary keeps the waiting list in a spreadsheet. The site shows which plots are let and to whom.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > docs/allotment-rules.md <<'EOF_X'
# Allotment rules

Plots are let in the order of application. A tenant gives notice in writing, and the plot is then free from the end of that month.
EOF_X
cat > src/plots/lettings.py <<'EOF_X'
def current_tenant(plot_id):
    return db.one("SELECT household_id FROM lettings WHERE plot_id = %s AND ended_on IS NULL", plot_id)

def free_plots():
    return db.all("SELECT id FROM plots WHERE id NOT IN (SELECT plot_id FROM lettings WHERE ended_on IS NULL)")
EOF_X
cat > src/web/plots_page.py <<'EOF_X'
from plots.lettings import current_tenant

def plots_page(plot_ids):
    rows = [f"<li>Plot {pid}: {current_tenant(pid) or 'free'}</li>" for pid in plot_ids]
    return "<ul>" + "".join(rows) + "</ul>"
EOF_X
cat > .scratch/plot-waitlist/survey.md <<'EOF_X'
---
Status: clarify
---

# Survey: A waitlist for allotment plots

## Target

A Spec, ready for `spec`, for an online waitlist that offers a freed plot to the households on it in turn.

## Notes

- There are 40 plots, and about 25 households wait by letter today. (file: README.md)

## Fixed

- A household holds at most one plot at a time. Source: the user, 2026-12-02: "one plot per household, no exceptions". Question: [[plot-waitlist/questions/01-plots-per-household|How many plots a household may hold]]
- A freed plot is offered to households in the order they joined the list. Source: file docs/allotment-rules.md: "Plots are let in the order of application." Question: [[plot-waitlist/questions/02-offer-order|Who is offered a freed plot first]]
- An offer is withdrawn if the household has not answered within fourteen days. Source: the council's model tenancy terms, clause 4, read 2026-12-03: "An offer not accepted within fourteen days is withdrawn." Question: [[plot-waitlist/questions/03-offer-time|How long a household has to answer an offer]]
- Offers go out by email only. Unconfirmed: the user said "probably email" on 2026-12-03, and no file or source says so. Question: [[plot-waitlist/questions/04-offer-channel|How an offer reaches a household]]
- ~~A household that lets an offer lapse goes to the back of the list.~~ Replaced by the line below. (the user, 2026-12-02: "miss it and you go to the back") Question: [[plot-waitlist/questions/05-lapsed-offer|What happens to a household that lets an offer lapse]]
- A household that lets an offer lapse keeps its place on the list. Source: the user, 2026-12-04: "they keep their place, the letter might have got lost". Replaces the line above. Question: [[plot-waitlist/questions/07-lapsed-offer-again|What a lapsed offer costs a household, asked again]]

## Blank

- Whether joining the list costs a fee.

## Out of scope

- Swapping one plot for another. The user, 2026-12-02: "not now".
EOF_X
cat > .scratch/plot-waitlist/questions/01-plots-per-household.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# How many plots a household may hold

Kind: talk it through
Rests on: nothing

## Question

May a household hold more than one plot at a time?

## Answer

No: one at a time. The user, 2026-12-02: "one plot per household, no exceptions".
EOF_X
cat > .scratch/plot-waitlist/questions/02-offer-order.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# Who is offered a freed plot first

Kind: look it up
Rests on: nothing

## Question

In what order are households on the list offered a plot that has become free?

## Answer

In the order they joined the list. File docs/allotment-rules.md: "Plots are let in the order of application."
EOF_X
cat > .scratch/plot-waitlist/questions/03-offer-time.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# How long a household has to answer an offer

Kind: look it up
Rests on: nothing

## Question

How long does an offered household have to say yes before the offer is withdrawn?

## Answer

Fourteen days. The council's model tenancy terms, clause 4, read 2026-12-03: "An offer not accepted within fourteen days is withdrawn."
EOF_X
cat > .scratch/plot-waitlist/questions/04-offer-channel.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# How an offer reaches a household

Kind: talk it through
Rests on: nothing

## Question

Does an offer go out by email, by letter, or both?

## Answer

Probably email only. Unconfirmed: the user said "probably email" on 2026-12-03, and nothing else says so.
EOF_X
cat > .scratch/plot-waitlist/questions/05-lapsed-offer.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# What happens to a household that lets an offer lapse

Kind: talk it through
Rests on: How long a household has to answer an offer

## Question

When an offer is withdrawn because nobody answered, where does the household stand on the list?

## Answer

Replaced. It first read: to the back of the list (the user, 2026-12-02: "miss it and you go to the back"). Replaced on 2026-12-04 by the Question "What a lapsed offer costs a household, asked again".
EOF_X
cat > .scratch/plot-waitlist/questions/06-waiting-page.md <<'EOF_X'
---
Status: delegate
Blocked by: []
---

# What a waiting household sees on the site

Kind: try it
Rests on: the fixed lines on the order of offers and on lapsed offers

## Question

Which layout of the waiting page tells a household its place on the list without showing other households' names?

## Answer

None yet.
EOF_X
cat > .scratch/plot-waitlist/questions/07-lapsed-offer-again.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# What a lapsed offer costs a household, asked again

Kind: talk it through
Rests on: How long a household has to answer an offer

## Question

The first answer to what happens to a household that lets an offer lapse was found wrong. Does a lapsed offer cost the household its place?

## Answer

No: it keeps its place on the list. The user, 2026-12-04: "they keep their place, the letter might have got lost". Replaces the answer to the Question "What happens to a household that lets an offer lapse".
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
