mkdir -p src
cat > src/webhooks.py <<'EOF_X'
from orders import mark_paid
from signing import verify


def handle(request):
    event = verify(request.body, request.headers["Provider-Signature"])
    if event["type"] == "charge.succeeded":
        mark_paid(event["data"]["order_id"], event["data"]["amount"])
    return 200
EOF_X
cat > src/orders.py <<'EOF_X'
from db import orders


def mark_paid(order_id, amount):
    order = orders.get(order_id)
    if amount < order["total"]:
        orders.update(order_id, status="part_paid")
        return
    orders.update(order_id, status="paid")
EOF_X
