mkdir -p src/import src/matching src/jobs src/invoices docs/agents .scratch/bank-import/issues
cat > README.md <<'EOF_X'
# ledgerly

Bookkeeping for freelancers. TypeScript, in `src/`. Users send invoices and see what is paid.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > docs/agents/issue-tracker.md <<'EOF_X'
# Issue tracker

Tracker: local Markdown, in `.scratch/` at the project root.
EOF_X
cat > src/invoices/open.ts <<'EOF_X'
export async function openInvoices(userId: string): Promise<Invoice[]> {
  return db.all('SELECT * FROM invoices WHERE user_id = $1 AND paid_at IS NULL', [userId]);
}
EOF_X
cat > src/jobs/queue.ts <<'EOF_X'
// Runs slow work outside the request, with retries.
export async function enqueue(job: string, payload: unknown): Promise<string> {
  return redis.lpush('jobs', JSON.stringify({ job, payload }));
}
EOF_X
cat > src/import/README.md <<'EOF_X'
Nothing is here yet. The import page will live in this folder.
EOF_X
cat > .scratch/bank-import/spec.md <<'EOF_X'
---
Status: delegate
---

# Bank statement import

## Goal

A user imports a bank statement and sees which rows pay which invoices.

## Decisions

1. Only CSV files, up to 5 MB. (the user, 2026-12-01)
2. Two rows are the same row when their date, amount and reference all match. (recap 2)
3. A row matches an open invoice when the amount and the reference both match. (recap 3)
4. Files of up to 5000 rows import during the request; larger ones go through the job queue. (recap 4)

## Behavior

The Import page takes a file, shows a preview, and imports on confirmation. Matched rows are marked and can be unmatched by hand.

## Seams

`openInvoices` in `src/invoices/open.ts` supplies the invoices to match against. `enqueue` in `src/jobs/queue.ts` runs the slow imports.

## Definition of done

1. A user uploads a CSV of up to 5 MB on the Import page; the page shows "N rows found" and a preview of the first 10 rows.
2. A CSV with no "Date" column is rejected with "Date column not found", and nothing is imported.
3. Confirming the preview imports every row once; importing the same file again imports 0 new rows and says "0 new rows".
4. Each imported row that matches an open invoice by amount and reference is shown as "Matched to invoice #N".
5. A user clicks "Unmatch" on a matched row, and the invoice is open again.
6. The matched and unmatched counts on the Import page equal the rows in its table (shown by a test only).
7. A file of 20,000 rows finishes importing in under 60 seconds (shown by a test only).
8. Priya at the accounting firm confirms that the preview's columns are the ones her software expects (only a person can show this).
9. A statement exported from the old desktop version opens in the new Import page.

## Out of scope

Moving data over from the old desktop version. Direct bank connections. PDF statements.

## Amendments

None yet.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
