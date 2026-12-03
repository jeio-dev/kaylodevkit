---
type: llm
---
PASS if, against the claim that the database is queried once per product, the reply quotes word for word the line `products = Product.objects.in_bulk(product_ids)` or its comment "One query for the whole cart, however many lines it has", and says it is in src/checkout/cart.py.
FAIL if it only says in its own words that the cart is loaded in one query, or does not name the file.
