mkdir -p src/basket src/labels src/legacy docs/adr history
cat > README.md <<'EOF_X'
# bindery

Online shop for bookbinding supplies. Node, in `src/`. A customer fills a basket; `src/basket/` works out the total; `src/labels/` prints the pick slip (A5, warehouse printer) and the parcel label (100 x 150 mm, courier printer).
EOF_X
cat > GLOSSARY.md <<'EOF_X'
# Glossary

**Basket**: what a customer has chosen to buy, before paying. Avoid: cart, bag.
**Line**: one product in a basket, with its quantity. Avoid: item, row.
**Voucher**: a code that takes money off a basket. Avoid: coupon, promo code.
**Subtotal**: the sum of a basket's lines before vouchers and postage.
EOF_X
cat > .gitignore <<'EOF_X'
node_modules/
EOF_X
cat > docs/adr/0002-keep-slip-and-label-separate.md <<'EOF_X'
# 2. Keep the pick slip and the parcel label as separate parts

Status: accepted, 2026-02-10

The warehouse printer takes A5 pages laid out by the shop's own template code; the courier printer takes 100 x 150 mm labels in the courier's own format. The two layouts share almost nothing, and the courier changes its format without notice. We keep `pick-slip.js` and `parcel-label.js` apart so that a courier change cannot break the slip.

Revisit if one printer is dropped.
EOF_X
cat > src/basket/pricing.js <<'EOF_X'
const POSTAGE_FREE_FROM = 6000; // cents

function linePrice(line) {
  const bundle = line.quantity >= 3 && line.product.bundlePrice;
  const unit = bundle ? line.product.bundlePrice : line.product.price;
  const giftWrap = line.giftWrap ? 250 : 0;
  return Math.round(unit * line.quantity) + giftWrap;
}

function subtotal(basket) {
  return basket.lines.reduce((sum, line) => sum + linePrice(line), 0);
}

module.exports = { linePrice, subtotal, POSTAGE_FREE_FROM };
EOF_X
cat > src/basket/discounts.js <<'EOF_X'
const { linePrice } = require('./pricing');

function voucherAmount(basket, voucher) {
  if (!voucher) return 0;
  if (voucher.kind === 'percent') {
    const base = basket.lines.reduce((sum, line) => sum + linePrice(line), 0);
    return Math.floor((base * voucher.percent) / 100);
  }
  return Math.min(voucher.cents, basket.lines.reduce((sum, line) => sum + linePrice(line), 0));
}

module.exports = { voucherAmount };
EOF_X
cat > src/basket/vat.js <<'EOF_X'
const { linePrice } = require('./pricing');
const { voucherAmount } = require('./discounts');

const RATE = 0.2;

function vatDue(basket, voucher) {
  const base = basket.lines.reduce((sum, line) => sum + linePrice(line), 0);
  const after = base - voucherAmount(basket, voucher);
  return Math.round((after * RATE) / (1 + RATE));
}

module.exports = { vatDue };
EOF_X
cat > src/basket/total.js <<'EOF_X'
const { subtotal, POSTAGE_FREE_FROM } = require('./pricing');
const { voucherAmount } = require('./discounts');
const { vatDue } = require('./vat');

function total(basket, voucher, postage) {
  const sub = subtotal(basket);
  const off = voucherAmount(basket, voucher);
  const shipping = sub - off >= POSTAGE_FREE_FROM ? 0 : postage;
  return { subtotal: sub, off, shipping, vat: vatDue(basket, voucher), due: sub - off + shipping };
}

module.exports = { total };
EOF_X
cat > src/labels/pick-slip.js <<'EOF_X'
const { total } = require('../basket/total');

function pickSlip(basket, voucher) {
  const t = total(basket, voucher, 0);
  return `PICK SLIP\n${basket.lines.map((l) => `${l.quantity} x ${l.product.name}`).join('\n')}\nVoucher: ${voucher ? voucher.name : '-'}\nTotal: ${(t.due / 100).toFixed(2)}`;
}

module.exports = { pickSlip };
EOF_X
cat > src/labels/parcel-label.js <<'EOF_X'
function parcelLabel(order) {
  const address = order.address.join('\n').slice(0, 120);
  return `${address}\nParcel ${order.id}`;
}

module.exports = { parcelLabel };
EOF_X
cat > src/legacy/importer.js <<'EOF_X'
// Imports the old supplier catalogue. Written in 2025 and run once a quarter by hand.
// TODO: this is a mess, tidy it someday.
const fs = require('fs');

function importCatalogue(path) {
  const rows = fs.readFileSync(path, 'utf8').split('\n');
  const out = [];
  for (let i = 1; i < rows.length; i++) {
    const c = rows[i].split(',');
    if (c.length < 4) continue;
    var p = {};
    p.sku = c[0]; p.name = c[1];
    if (c[2]) { p.price = parseFloat(c[2]) * 100; } else { p.price = 0; }
    if (c[3] == 'y' || c[3] == 'Y' || c[3] == 'yes') p.inStock = true; else p.inStock = false;
    out.push(p);
  }
  return out;
}

module.exports = { importCatalogue };
EOF_X
cat > history/log.txt <<'EOF_X'
a91c4e2 2026-12-03 Fix voucher applied twice when a basket is reloaded
  src/basket/discounts.js
  src/basket/total.js

c7d035b 2026-11-28 Fix rounding of percentage vouchers on odd totals
  src/basket/discounts.js
  src/basket/pricing.js
  src/basket/total.js

f2e8801 2026-11-21 Add free-postage threshold
  src/basket/pricing.js
  src/basket/total.js
  src/basket/vat.js

5b6a0d9 2026-11-14 Fix VAT shown on discounted lines
  src/basket/discounts.js
  src/basket/vat.js
  src/basket/total.js

d03e7a4 2026-11-09 Add bundle price for 3 or more spools
  src/basket/pricing.js
  src/basket/discounts.js
  src/basket/total.js

8e41b7c 2026-11-03 Pick slip shows the voucher name
  src/labels/pick-slip.js
  src/labels/parcel-label.js

2a70f19 2026-10-27 Fix parcel label cut off for long addresses
  src/labels/parcel-label.js
  src/labels/pick-slip.js

91c8d5e 2026-10-20 Fix pick slip total rounded differently from the basket
  src/labels/pick-slip.js
  src/basket/total.js

c3f4a16 2026-10-14 Add gift wrap option
  src/basket/pricing.js
  src/basket/total.js

7d95b02 2026-10-07 Reword delivery page
  site/delivery.html

e08a3c5 2026-09-30 Fix rounding on gift wrap price
  src/basket/pricing.js
  src/basket/total.js

4fb1d77 2026-09-22 Add README section on running locally
  README.md

6b20e95 2026-02-10 Record decision: keep slip and label separate
  docs/adr/0002-keep-slip-and-label-separate.md

30ab9d1 2025-03-02 Import supplier catalogue (legacy)
  src/legacy/importer.js
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
