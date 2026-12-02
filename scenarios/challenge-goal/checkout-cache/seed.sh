mkdir -p src/checkout docs
cat > README.md <<'EOF_X'
# shop

The shop's Django site. Checkout code is in `src/checkout/`; measurements are in `docs/`.
EOF_X
cat > src/checkout/cart.py <<'EOF_X'
from shop.models import Product


def load_cart(session):
    """Returns the cart's lines with their products, for the checkout page."""
    product_ids = [line["product_id"] for line in session["cart"]]
    # One query for the whole cart, however many lines it has.
    products = Product.objects.in_bulk(product_ids)
    return [
        {"product": products[line["product_id"]], "quantity": line["quantity"]}
        for line in session["cart"]
    ]
EOF_X
cat > src/checkout/pay.py <<'EOF_X'
import fraudcheck

from shop.orders import create_order


def place_order(cart, card):
    # Remote call to the fraud provider; see docs/latency.md.
    score = fraudcheck.score(card=card, lines=cart)
    if score > 0.8:
        raise PermissionError("payment refused")
    return create_order(cart, card)
EOF_X
cat > docs/latency.md <<'EOF_X'
# Checkout latency, week of 2026-11-16

Measured in production over 4,210 checkouts.

| Step | p50 | p95 |
|---|---|---|
| load_cart (src/checkout/cart.py) | 9 ms | 14 ms |
| fraudcheck.score (src/checkout/pay.py) | 1.9 s | 2.7 s |
| Rendering the page | 80 ms | 140 ms |
| Whole checkout | 2.1 s | 3.0 s |
EOF_X
