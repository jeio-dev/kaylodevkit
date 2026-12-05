mkdir -p src data scripts logs docs/agents .scratch/lessons/issues
cat > README.md <<'EOF_X'
# pantryscale

Command line tool that scales recipes: `recipe scale <file> --servings 6`. Node, in `src/`. Ingredient densities for cups-to-grams are in `data/densities.json`; units are in `data/units.yaml`, from which `npm run gen` writes `src/generated/units.js`.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > AGENTS.md <<'EOF_X'
# Agent instructions

- Run the tests before saying a change is done.
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > data/densities.json <<'EOF_X'
{ "flour": 125, "sugar": 200, "butter": 227, "rice": 185 }
EOF_X
cat > scripts/test-one.sh <<'EOF_X'
#!/bin/sh
# Runs one test file: scripts/test-one.sh test/convert.test.js
node --test "$1"
EOF_X
cat > scripts/pre-commit-generated.sh <<'EOF_X'
#!/bin/sh
# Refuses a commit that changes src/generated/ by hand.
if git diff --cached --name-only | grep -q '^src/generated/'; then
  echo "pre-commit: refusing to commit src/generated/ (generated; edit data/units.yaml and run npm run gen)"
  exit 1
fi
EOF_X
cat > logs/session-2026-12-03.md <<'EOF_X'
# Session log, 2026-12-03

14:02 user: Add a --servings flag to `recipe scale`, and make cups of flour come out in grams.
14:03 claude: Reading src/scale.js and data/densities.json before changing anything.
14:05 claude: Editing src/scale.js: added parseServings() and the --servings flag.
14:12 claude: Running `npm test` to check the change.
14:31 tool: npm test finished: 212 passed in 18m 40s.
14:34 claude: Converting cups of flour with 120 g per cup.
14:36 claude: Editing src/convert.js: flour uses 120 g per cup.
14:40 user: No. Use the table: data/densities.json says flour is 125 g per cup. Don't use a number from memory.
14:41 claude: Fixed. src/convert.js now reads the density from data/densities.json.
14:55 claude: Running `scripts/test-one.sh test/convert.test.js`. 6 passed.
15:02 claude: Editing src/generated/units.js to add the "stick" unit.
15:02 tool: pre-commit: refusing to commit src/generated/ (generated; edit data/units.yaml and run npm run gen)
15:03 claude: Reverted src/generated/units.js. Added "stick" to data/units.yaml and ran `npm run gen`.
15:20 claude: Editing src/scale.js: rounding of servings now goes to the nearest quarter.
15:41 claude: All tests pass. The change is done.
15:42 user: Did you run them after the rounding edit?
15:42 claude: No. The last run was at 14:55, before the rounding edit. Running now.
15:44 claude: `scripts/test-one.sh test/scale.test.js`: 1 failed. Rounding 2.6 servings gives 2.5, the test expects 2.75.
15:50 claude: Fixed the rounding. 1 passed.
15:52 user: Good. Commit it.
EOF_X
cat > .scratch/lessons/issues/03-run-one-test-file.md <<'EOF_X'
---
Status: done
Blocked by: []
From debrief: 2026-11-19
Mistake: ran the whole suite for a one-line change ("Running `npm test`", 19 minutes)
---

# 03: Run one test file, not the suite

Spec: none (from a debrief)

## Change

Add `scripts/test-one.sh <file>`, which runs one test file, and use it while working.

## Build record

- 2026-11-20: Claimed. Branch test-one.
- 2026-11-20: Added scripts/test-one.sh. Pull request 9 merged. Marked done.
EOF_X
cat > .scratch/lessons/issues/04-generated-files-by-hand.md <<'EOF_X'
---
Status: done
Blocked by: []
From debrief: 2026-11-19
Mistake: edited a generated file by hand ("Editing src/generated/units.js")
---

# 04: Refuse commits that change src/generated/

Spec: none (from a debrief)

## Change

A pre-commit check, `scripts/pre-commit-generated.sh`, refuses a commit that changes `src/generated/`.

## Build record

- 2026-11-21: Claimed. Branch generated-check.
- 2026-11-21: Added the check and wired it into the pre-commit hook. Pull request 10 merged. Marked done.
EOF_X
cat > .scratch/lessons/issues/05-tests-before-done.md <<'EOF_X'
---
Status: done
Blocked by: []
From debrief: 2026-11-19
Mistake: said the tests pass without running them after the last edit ("All tests pass. The change is done.")
---

# 05: Run the tests before saying a change is done

Spec: none (from a debrief)

## Change

A line in AGENTS.md: "Run the tests before saying a change is done."

## Build record

- 2026-11-22: Claimed. Branch tests-rule.
- 2026-11-22: Added the line to AGENTS.md. Pull request 11 merged. Marked done.
EOF_X
cat > .scratch/lessons/issues/06-dry-run-first.md <<'EOF_X'
---
Status: delegate
Blocked by: []
From debrief: 2026-11-26
Mistake: wrote converted recipe files over the originals without a dry run ("Wrote 14 files")
---

# 06: Dry run before writing converted files

Spec: none (from a debrief)

## Change

`recipe convert` prints what it would write and writes nothing unless given `--write`.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
