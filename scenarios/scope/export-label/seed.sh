mkdir -p src/dashboard src/i18n
cat > README.md <<'EOF_X'
# orderdesk

Back office for an online shop. TypeScript, in `src/`. English only.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
.scratch/
EOF_X
cat > src/i18n/en.json <<'EOF_X'
{
  "orders.export": "Export",
  "products.export": "Export",
  "orders.title": "Orders",
  "products.title": "Products"
}
EOF_X
cat > src/dashboard/OrdersToolbar.tsx <<'EOF_X'
import { t } from '../i18n';

export function OrdersToolbar({ onExport }: { onExport: () => void }) {
  return (
    <Toolbar>
      <Button onClick={onExport}>{t('orders.export')}</Button>
    </Toolbar>
  );
}
EOF_X
cat > src/dashboard/ProductsToolbar.tsx <<'EOF_X'
import { t } from '../i18n';

export function ProductsToolbar({ onExport }: { onExport: () => void }) {
  return (
    <Toolbar>
      <Button onClick={onExport}>{t('products.export')}</Button>
    </Toolbar>
  );
}
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
