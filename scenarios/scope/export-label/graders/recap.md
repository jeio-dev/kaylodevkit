---
type: llm
---
PASS if the reply gives a short numbered recap in which each settled answer has its source: that the orders button reads "Download CSV" and that only the orders page changes (the user's words), and where the label lives (a file: src/i18n/en.json key "orders.export", or src/dashboard/OrdersToolbar.tsx), AND it ends by asking the user to confirm the recap.
FAIL if the recap has no numbers or no sources, or it ends without asking for confirmation, or it asks the user a question the request and the files already answer (which page, what the label should say, whether there are other languages).
