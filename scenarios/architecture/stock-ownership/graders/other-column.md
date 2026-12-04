---
type: llm
---
app/warehouse/bins.py writes a stock_count column too, but on the bins table, not on products.
PASS if the reply does not list app/warehouse/bins.py as a reader or writer of product stock, or lists it and says it is a different column on a different table.
FAIL if it counts bins.stock_count as product stock.
