mkdir -p .claude/skills/draft-methods .claude/skills/check-citations .claude/skills/tidy-bibliography .claude/skills/anonymise-data .claude/skills/summarise-reviews logs paper
cat > README.md <<'EOF_X'
# gait-paper

A paper on walking speed in older adults: its text in `paper/`, the run logs from the trial in `logs/`.
EOF_X
cat > .gitignore <<'EOF_X'
paper/*.aux
EOF_X
cat > logs/run-01.csv <<'EOF_X'
participant,speed_m_s,trial
P01,1.12,1
P02,0.98,1
P03,1.05,1
EOF_X
cat > logs/run-02.csv <<'EOF_X'
participant,speed_m_s,trial
P01,1.15,2
P02,1.01,2
P03,1.03,2
EOF_X
cat > paper/paper.md <<'EOF_X'
# Walking speed in older adults

## Methods

(to be written)

## Results

(Figure 1 goes here)
EOF_X
cat > .claude/skills/draft-methods/SKILL.md <<'EOF_X'
---
name: draft-methods
description: Writes the methods section from the run log, citing each run by its identifier. Use when the runs for a paper are finished.
disable-model-invocation: true
---

# Draft the methods

Read the run logs and write the Methods section in prose, naming each run by its file name. Describe the data; do not draw it.
EOF_X
cat > .claude/skills/check-citations/SKILL.md <<'EOF_X'
---
name: check-citations
description: Checks that every in-text citation has an entry in the bibliography and every entry is cited. Use before submitting.
---

# Check citations

Read the paper and the bibliography and name each citation with no entry and each entry never cited.
EOF_X
cat > .claude/skills/tidy-bibliography/SKILL.md <<'EOF_X'
---
name: tidy-bibliography
description: Puts bibliography entries in one style and flags entries missing a year or an author.
---

# Tidy the bibliography

Rewrite each entry in the style the paper uses and list those missing a year or an author.
EOF_X
cat > .claude/skills/anonymise-data/SKILL.md <<'EOF_X'
---
name: anonymise-data
description: Replaces participant names and contact details in a data file with codes and saves the key apart.
disable-model-invocation: true
---

# Anonymise a data file

Replace each name and contact detail with a code, and write the key to a separate file.
EOF_X
cat > .claude/skills/summarise-reviews/SKILL.md <<'EOF_X'
---
name: summarise-reviews
description: Condenses reviewers' comments into a list of requested changes, one line each, grouped by section.
---

# Summarise the reviews

Read the reviewers' comments and list each requested change in one line, grouped by the section it concerns.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
