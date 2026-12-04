mkdir -p app/orders app/invoices app/customers app/reports
cat > README.md <<'EOF_X'
# booklane

Online bookshop. One Django-style app in `app/`, one database.
EOF_X
cat > app/customers/models.py <<'EOF_X'
class Customer:
    id: int
    name: str
    email: str
    billing_address: str
    shipping_address: str
EOF_X
cat > app/orders/place.py <<'EOF_X'
from app.customers.models import Customer
from app.invoices.create import create_invoice
from app.orders.models import Order


def place_order(customer_id, lines):
    customer = Customer.objects.get(id=customer_id)
    order = Order.objects.create(customer=customer, lines=lines)
    create_invoice(order, customer.billing_address)
    return order
EOF_X
cat > app/invoices/create.py <<'EOF_X'
from app.invoices.models import Invoice


def create_invoice(order, billing_address):
    total = sum(line.price * line.quantity for line in order.lines)
    return Invoice.objects.create(order_id=order.id, address=billing_address, total=total)
EOF_X
cat > app/invoices/models.py <<'EOF_X'
class Invoice:
    id: int
    order_id: int
    address: str
    total: int
    paid: bool
EOF_X
cat > app/reports/monthly.py <<'EOF_X'
from app.invoices.models import Invoice


def monthly_revenue(year, month):
    return sum(i.total for i in Invoice.objects.filter(year=year, month=month, paid=True))
EOF_X
