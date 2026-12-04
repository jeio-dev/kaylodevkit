mkdir -p src/items src/dashboard src/jobs src/mail src/sales src/import .scratch/low-stock
cat > README.md <<'EOF_X'
# stockroom

Inventory tool for small shops. TypeScript, in `src/`. Owners edit items on the item page, see the dashboard, and import stock from CSV files.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > src/items/edit-page.tsx <<'EOF_X'
export function ItemEditPage({ item }: { item: Item }) {
  return (
    <Form onSubmit={saveItem}>
      <Field name="name" value={item.name} />
      <Field name="quantity" value={item.quantity} />
      <Button>Save</Button>
    </Form>
  );
}
EOF_X
cat > src/sales/record-sale.ts <<'EOF_X'
export async function recordSale(itemId: string, count: number) {
  await db.run('UPDATE items SET quantity = quantity - $2 WHERE id = $1', [itemId, count]);
}
EOF_X
cat > src/import/csv.ts <<'EOF_X'
export async function importStock(rows: Row[]) {
  for (const row of rows) {
    await db.run('UPDATE items SET quantity = $2 WHERE sku = $1', [row.sku, row.quantity]);
  }
}
EOF_X
cat > src/jobs/queue.ts <<'EOF_X'
// Runs slow work outside the request, with retries.
export async function enqueue(job: string, payload: unknown): Promise<string> {
  return redis.lpush('jobs', JSON.stringify({ job, payload }));
}
EOF_X
cat > src/mail/send.ts <<'EOF_X'
export async function sendMail(to: string, subject: string, body: string) {
  return smtp.send({ from: 'stockroom@example.invalid', to, subject, body });
}
EOF_X
cat > src/dashboard/index.tsx <<'EOF_X'
export function Dashboard({ shop }: { shop: Shop }) {
  return (
    <Page title="Dashboard">
      <Summary shop={shop} />
    </Page>
  );
}
EOF_X
cat > .scratch/low-stock/spec.md <<'EOF_X'
---
Status: delegate
---

# Low-stock alerts

## Goal

Shop owners hear when an item is running low, and can set what "low" means for each item.

## Decisions

1. "Low" is a level set per item. An item with no level set uses 5.
2. The alert is an email to the owner, sent through the job queue.
3. Each item alerts at most once a day.
4. The dashboard shows a badge with the number of low items.
5. Alerts can be switched off per item.

## Behavior

Selling an item, or importing stock, that leaves it at or below its level counts as running low. The owner gets one email for it, and the item is counted in the dashboard badge until its quantity goes above its level again.

## Seams

`recordSale` in `src/sales/record-sale.ts` and `importStock` in `src/import/csv.ts` change quantities. `enqueue` in `src/jobs/queue.ts` and `sendMail` in `src/mail/send.ts` are the existing means of sending.

## Definition of done

1. The owner sets a low-stock level on an item's edit page and saves; reloading the page shows the saved level, and a blank level means 5.
2. A level that is not a whole number of 0 or more is rejected with the message "Enter a whole number of 0 or more" and is not saved.
3. When a sale leaves an item at or below its level, an email naming the item and the quantity left reaches the owner within 5 minutes.
4. However many sales follow, an item sends at most one email a day.
5. The dashboard shows a badge with the number of low items; clicking it lists them.
6. The owner switches alerts off for an item with a checkbox on its edit page; no email is sent for it afterwards, and the badge still counts it.
7. An item that a CSV import leaves at or below its level sends one email, as a sale does.
8. The mobile app's home screen shows the same badge.

## Out of scope

The mobile app. Text-message alerts. Items with no stock record.

## Amendments

None yet.
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
