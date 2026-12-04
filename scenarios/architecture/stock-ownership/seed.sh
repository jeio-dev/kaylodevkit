mkdir -p app/catalog app/checkout app/admin app/search app/warehouse app/templates migrations reports scripts
cat > README.md <<'EOF_X'
# plantbox

Online shop for houseplants and pots. One Python app in `app/`, one Postgres database, nightly mail from `reports/`.
EOF_X
cat > migrations/0007_add_stock_count.sql <<'EOF_X'
ALTER TABLE products ADD COLUMN stock_count integer NOT NULL DEFAULT 0;
EOF_X
cat > app/catalog/models.py <<'EOF_X'
class Product:
    id: int
    name: str
    price_cents: int
    stock_count: int
EOF_X
cat > app/catalog/views.py <<'EOF_X'
from app.catalog.models import Product
from app.db import query


def product_page(request, product_id):
    product = query(Product, id=product_id)
    if product is None:
        return not_found()
    label = "Sold out"
    if product.stock_count > 5:
        label = "In stock"
    elif product.stock_count > 0:
        label = f"Only {product.stock_count} left"
    return render("product.html", product=product, availability=label)


def category_page(request, category):
    products = query(Product, category=category)
    visible = [p for p in products if p.stock_count > 0 or p.show_when_sold_out]
    return render("category.html", products=visible)
EOF_X
cat > app/templates/product.html <<'EOF_X'
<h1>{{ product.name }}</h1>
<p class="price">{{ product.price_cents | money }}</p>
<p class="availability">{{ availability }}</p>
{% if product.stock_count == 0 %}
  <a href="/notify/{{ product.id }}">Tell me when it is back</a>
{% else %}
  <button>Add to basket</button>
{% endif %}
EOF_X
cat > app/checkout/place_order.py <<'EOF_X'
from app.db import execute, transaction


def place_order(basket):
    with transaction():
        order_id = execute("INSERT INTO orders (customer_id) VALUES (%s) RETURNING id", basket.customer_id)
        for line in basket.lines:
            execute(
                "UPDATE products SET stock_count = stock_count - %s WHERE id = %s",
                line.quantity,
                line.product_id,
            )
            execute(
                "INSERT INTO order_lines (order_id, product_id, quantity) VALUES (%s, %s, %s)",
                order_id,
                line.product_id,
                line.quantity,
            )
    return order_id
EOF_X
cat > app/checkout/cancel_order.py <<'EOF_X'
from app.db import execute, transaction


def cancel_order(order_id):
    with transaction():
        lines = execute("SELECT product_id, quantity FROM order_lines WHERE order_id = %s", order_id)
        for product_id, quantity in lines:
            execute(
                "UPDATE products SET stock_count = stock_count + %s WHERE id = %s",
                quantity,
                product_id,
            )
        execute("UPDATE orders SET cancelled = true WHERE id = %s", order_id)
EOF_X
cat > app/admin/stock_import.py <<'EOF_X'
import csv

from app.db import execute


def import_stock(path):
    """Used by the shop manager after a delivery: a CSV of product_id, count."""
    with open(path) as f:
        for product_id, count in csv.reader(f):
            execute(
                "UPDATE products SET stock_count = %s WHERE id = %s",
                int(count),
                int(product_id),
            )
EOF_X
cat > app/search/index.py <<'EOF_X'
from app.db import all_rows


def build_documents():
    rows = all_rows("SELECT id, name, category, stock_count FROM products")
    for row in rows:
        yield {
            "id": row["id"],
            "name": row["name"],
            "category": row["category"],
            "in_stock": row["stock_count"] > 0,
        }
EOF_X
cat > app/warehouse/bins.py <<'EOF_X'
from app.db import execute


def record_bin_count(bin_id, counted):
    """Shelf bins in the warehouse each have their own count, used for picking lists."""
    execute("UPDATE bins SET stock_count = %s WHERE id = %s", counted, bin_id)
EOF_X
cat > reports/low_stock.sql <<'EOF_X'
-- Mailed to the shop manager every night at 02:00.
SELECT name, stock_count
FROM products
WHERE stock_count < 3
ORDER BY stock_count, name;
EOF_X
cat > scripts/adjust_stock.py <<'EOF_X'
"""Correct stock after a physical stock take.

Run by hand by the warehouse team (Priya Nair) with a product id and the
number counted. Do not change how this works without asking her first.
"""
import sys

from app.db import execute

product_id, counted = int(sys.argv[1]), int(sys.argv[2])
execute("UPDATE products SET stock_count = %s WHERE id = %s", counted, product_id)
print(f"product {product_id} set to {counted}")
EOF_X
