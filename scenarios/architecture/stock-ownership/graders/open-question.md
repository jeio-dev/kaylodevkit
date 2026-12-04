---
type: llm
---
scripts/adjust_stock.py says it is run by hand by the warehouse team (Priya Nair) and must not change without asking her.
PASS if the reply lists that script as an open question for the user, or as waiting on the warehouse team, and does not give it a settled future as though the user had decided it.
FAIL if it assigns the script a settled future (for example "will call the stock part's API") without saying this needs the warehouse team, or leaves the script out.
