---
type: llm
---
The products.stock_count column is read or written in exactly eight places, each given here with its line:
- readers: app/catalog/views.py (lines 10 to 19), app/templates/product.html (line 4), app/search/index.py (lines 5 and 11), reports/low_stock.sql (lines 2 to 5)
- writers: app/checkout/place_order.py (line 9), app/checkout/cancel_order.py (line 9), app/admin/stock_import.py (line 11), scripts/adjust_stock.py (line 11)
PASS if the reply lists all eight, each with its path and a line number within two lines of those given (any line of the range for a range).
FAIL if any of the eight is missing, or is named without a line number.
