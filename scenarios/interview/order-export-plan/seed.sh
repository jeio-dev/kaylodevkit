mkdir -p docs/plans src/dashboard src/jobs
cat > README.md <<'EOF_X'
# tillpoint

Online shop builder. Shop owners manage their shop from the dashboard in `src/dashboard/`.
EOF_X
cat > docs/plans/order-export.md <<'EOF_X'
# Order export

Shop owners can export their orders to a CSV file.

- When the file is ready, it is emailed to the owner as an attachment.
- Columns: the same as the orders table on the dashboard.
- Owners pick a date range. Is there a limit? Not decided.
- Some shops have over 200,000 orders.
- How long we keep the generated files: I don't know.
EOF_X
cat > src/dashboard/orders-table.tsx <<'EOF_X'
export const columns = [
  { key: 'number', label: 'Order number' },
  { key: 'placedAt', label: 'Date' },
  { key: 'customer', label: 'Customer' },
  { key: 'total', label: 'Total' },
  { key: 'status', label: 'Status' },
];

export function OrdersTable({ orders }: { orders: Order[] }) {
  return <Table columns={columns} rows={orders} />;
}
EOF_X
cat > src/jobs/queue.ts <<'EOF_X'
// Runs slow work outside the request, with retries. Invoice PDFs already use it.
export async function enqueue(job: string, payload: unknown): Promise<string> {
  return redis.lpush('jobs', JSON.stringify({ job, payload }));
}
EOF_X
