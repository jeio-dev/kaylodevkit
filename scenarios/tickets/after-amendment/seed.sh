mkdir -p src/reports src/staff docs/agents .scratch/fault-reports/issues
cat > README.md <<'EOF_X'
# wheelhouse

Fault reports for a city bike-share. Python, in `src/`. Riders report a broken bike; staff clear the reports.
EOF_X
cat > .gitignore <<'EOF_X'
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/reports/form.py <<'EOF_X'
def submit_report(station, bike_number, description, photo=None):
    return db.one(
        "INSERT INTO reports (station, bike_number, description, photo) VALUES (%s, %s, %s, %s) RETURNING id",
        station, bike_number, description, photo,
    )["id"]
EOF_X
cat > src/staff/reports_page.py <<'EOF_X'
def open_reports():
    return db.all("SELECT * FROM reports WHERE fixed_at IS NULL ORDER BY created_at DESC")
EOF_X
cat > .scratch/fault-reports/spec.md <<'EOF_X'
---
Status: delegate
---

# Fault reports

## Goal

Riders report a broken bike, and staff see the reports and clear them.

## Decisions

1. A report holds the station, the bike number and a description. (the user, 2026-11-20)
2. ~~A rider can attach one photo of up to 5 MB.~~ Struck 2026-12-03, see Amendments.
3. Staff clear a report by marking it fixed. (the user, 2026-11-20)

## Behavior

Riders use a form. Staff use the Reports page, which lists open reports newest first.

## Seams

`submit_report` in `src/reports/form.py` stores reports. `open_reports` in `src/staff/reports_page.py` lists them.

## Definition of done

1. A rider submits the form with a station, a bike number and a description and sees "Report received".
2. ~~A rider attaches one photo of up to 5 MB and it appears on the report.~~ Struck 2026-12-03: photos dropped.
3. Staff see new reports on the Reports page, newest first.
4. Staff mark a report fixed; it leaves the open list.
5. ~~The Reports page shows each report's photo as a thumbnail.~~ Struck 2026-12-03: photos dropped.
6. A report older than 30 days is archived and no longer listed.

## Out of scope

Reports from staff. Repair scheduling.

## Amendments

- 2026-12-03: Photos dropped: Decision 2 and Checks 2 and 5 are struck. Check 6 added, so that old reports stop cluttering the list. Reason: the storage budget was cut, and operations asked for the archive.
EOF_X
cat > .scratch/fault-reports/issues/01-report-form.md <<'EOF_X'
---
Status: done
Blocked by: []
---

# 01: Report form

Spec: [[fault-reports/spec]]

## Change

Riders can send a report with a photo.

## Checks

1. A rider submits the form with a station, a bike number and a description and sees "Report received".
2. A rider attaches one photo of up to 5 MB and it appears on the report.

## Build record

- 2026-11-25: Claimed. Branch `report-form`.
- 2026-11-26: Checked by hand on the staging site. Merged.
EOF_X
cat > .scratch/fault-reports/issues/02-reports-list.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 02: Reports list

Spec: [[fault-reports/spec]]

## Change

Staff see open reports on the Reports page, newest first.

## Checks

3. Staff see new reports on the Reports page, newest first.
EOF_X
cat > .scratch/fault-reports/issues/03-mark-fixed.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 02
  - 04
---

# 03: Mark a report fixed

Spec: [[fault-reports/spec]]

## Change

Staff mark a report fixed from the Reports page. It uses the report row built in Ticket 04.

## Checks

4. Staff mark a report fixed; it leaves the open list.
EOF_X
cat > .scratch/fault-reports/issues/04-photo-thumbnails.md <<'EOF_X'
---
Status: delegate
Blocked by:
  - 01
---

# 04: Photo thumbnails and the report row

Spec: [[fault-reports/spec]]

## Change

The Reports page shows each report as a row with its photo as a thumbnail.

## Checks

5. The Reports page shows each report's photo as a thumbnail.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
