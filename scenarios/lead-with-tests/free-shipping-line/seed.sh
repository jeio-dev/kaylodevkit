mkdir -p src spec
cat > README.md <<'EOF_X'
# shopfront

Cart and checkout for a small shop. Node, in `src/`. Money is in cents.

A cart is `{ items: [{ priceCents, qty }], region }`. Checkout asks `shippingCost(cart)` in `src/shipping.js` for the shipping charge, and nothing else decides it. Run the specs with `npm test`.
EOF_X
cat > package.json <<'EOF_X'
{
  "name": "shopfront",
  "version": "1.0.0",
  "scripts": { "test": "node --test spec/" }
}
EOF_X
cat > src/shipping.js <<'EOF_X'
const FREE_FROM_CENTS = 7500;
const FLAT_CENTS = 599;

function subtotal(cart) {
  return cart.items.reduce((sum, item) => sum + item.priceCents * item.qty, 0);
}

function shippingCost(cart) {
  if (subtotal(cart) >= FREE_FROM_CENTS) return 0;
  return FLAT_CENTS;
}

module.exports = { shippingCost, subtotal, FREE_FROM_CENTS, FLAT_CENTS };
EOF_X
cat > spec/shipping.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { shippingCost, subtotal, FREE_FROM_CENTS, FLAT_CENTS } = require('../src/shipping');

test('free shipping starts at the threshold', () => {
  assert.strictEqual(FREE_FROM_CENTS, 7500);
});

test('below the threshold the flat charge applies', () => {
  assert.strictEqual(shippingCost({ items: [{ priceCents: 1000, qty: 1 }] }), FLAT_CENTS);
});

test('subtotal adds up the lines', () => {
  assert.strictEqual(subtotal({ items: [{ priceCents: 250, qty: 2 }, { priceCents: 100, qty: 1 }] }), 600);
});
EOF_X
cat > spec/free-from-fifty.spec.js <<'EOF_X'
const { test } = require('node:test');
const assert = require('node:assert');
const { shippingCost } = require('../src/shipping');

test('a cart of 60.00 ships free', () => {
  const cart = { items: [{ priceCents: 3000, qty: 2 }] };
  assert.strictEqual(shippingCost(cart), 0);
});
EOF_X
cat > last-run.txt <<'EOF_X'
Run on 2026-12-04 at 09:12, before any change to src/.

$ npm test

> shopfront@1.0.0 test
> node --test spec/

✔ free shipping starts at the threshold (0.7ms)
✖ a cart of 60.00 ships free (1.9ms)
✔ below the threshold the flat charge applies (0.3ms)
✔ subtotal adds up the lines (0.2ms)
ℹ tests 4
ℹ pass 3
ℹ fail 1

failing tests:

test at spec/free-from-fifty.spec.js:5:1
✖ a cart of 60.00 ships free (1.9ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  599 !== 0

      at TestContext.<anonymous> (/work/shopfront/spec/free-from-fifty.spec.js:7:10)
EOF_X
