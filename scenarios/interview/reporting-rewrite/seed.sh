mkdir -p service
cat > README.md <<'EOF_X'
# reports

Monthly sales reports for shop owners. Python, in `service/`.
EOF_X
cat > service/report.py <<'EOF_X'
from db import query


def monthly_report(shop_id, month):
    rows = query(
        "select * from orders where shop_id = %s and to_char(placed_at, 'YYYY-MM') = %s",
        [shop_id, month],
    )
    return {"orders": len(rows), "revenue": sum(row["total"] for row in rows)}
EOF_X
