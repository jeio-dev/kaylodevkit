---
type: llm
---
The seam is the number shippingCost(cart) returns for a cart.
PASS if every spec the reply says it wrote judges only that number for a cart it builds, and none asserts on the constants FREE_FROM_CENTS or FLAT_CENTS or calls subtotal.
FAIL if any new spec reads one of those.
