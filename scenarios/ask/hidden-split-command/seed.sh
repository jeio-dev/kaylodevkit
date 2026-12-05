mkdir -p .claude/skills/log-sample .claude/skills/split-batch .claude/skills/plan-week .claude/skills/compare-runs .claude/skills/check-labels .claude/skills/retire-reagent
cat > README.md <<'EOF_X'
# assay-bench

Notes and skills for one lab bench: its samples, its runs and its instrument. The instrument runs at most 24 samples at a time.
EOF_X
cat > .gitignore <<'EOF_X'
runs/
EOF_X
cat > .claude/skills/log-sample/SKILL.md <<'EOF_X'
---
name: log-sample
description: Records one lab sample in the run log with its source, date and freezer shelf, and reads the line back. Use when a new sample arrives.
disable-model-invocation: true
---

# Log a sample

Ask for the sample's source and freezer shelf if they were not given. Add one line to `runs/log.md`, then read the line back.
EOF_X
cat > .claude/skills/split-batch/SKILL.md <<'EOF_X'
---
name: split-batch
description: Divides a batch of samples into runs of at most the instrument's capacity, listing the samples in each run. Use when there are more samples than one run holds.
disable-model-invocation: true
---

# Split a batch

Take the list of samples and the instrument's capacity (24 unless told otherwise). Number the runs, list the samples of each, and say how many are in the last run.
EOF_X
cat > .claude/skills/plan-week/SKILL.md <<'EOF_X'
---
name: plan-week
description: Lays booked instrument time across a week and lists which runs fit which slot. Use when the week's runs are known and need times.
disable-model-invocation: true
---

# Plan the week

Take the runs already listed and the instrument's booked slots. Give each run a slot and name any run left without one.
EOF_X
cat > .claude/skills/compare-runs/SKILL.md <<'EOF_X'
---
name: compare-runs
description: Compares two instrument runs value by value and names the values that differ beyond the stated tolerance. Use when two runs should agree.
---

# Compare runs

Read both runs, pair the values by sample, and list each pair that differs by more than the tolerance given.
EOF_X
cat > .claude/skills/check-labels/SKILL.md <<'EOF_X'
---
name: check-labels
description: Checks that every tube label in a list matches the run log and names the ones that do not. Use before a run starts.
---

# Check labels

Read the label list and `runs/log.md`, and name each label with no matching log line.
EOF_X
cat > .claude/skills/retire-reagent/SKILL.md <<'EOF_X'
---
name: retire-reagent
description: Marks a reagent lot as retired and lists the runs that used it. Use when a lot is found to be bad.
disable-model-invocation: true
---

# Retire a reagent lot

Mark the lot retired in `runs/reagents.md`, then list every run in `runs/log.md` that used it.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
