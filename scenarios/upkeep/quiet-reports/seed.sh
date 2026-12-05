mkdir -p src/reports src/stamps test docs history
cat > README.md <<'EOF_X'
# stampbook

Catalogue of a stamp collection. Python, in `src/`. `src/stamps/` holds the collection; `src/reports/` prints the catalogue and the yearly summary.

Known mess: the reports code is long and could be refactored someday.
EOF_X
cat > .gitignore <<'EOF_X'
__pycache__/
EOF_X
cat > src/stamps/collection.py <<'EOF_X'
COLLECTION = []  # each: {"country", "year", "value", "condition"}


def add(stamp):
    COLLECTION.append(stamp)
    return stamp


def by_country(country):
    return [s for s in COLLECTION if s["country"] == country]
EOF_X
cat > src/reports/format.py <<'EOF_X'
def money(cents):
    return f"{cents / 100:.2f}"


def pad(text, width):
    return text.ljust(width)[:width]
EOF_X
cat > src/reports/catalog.py <<'EOF_X'
from stamps.collection import COLLECTION
from reports.format import money, pad


def build_report():
    # Long, but it only prints.
    lines = []
    lines.append(pad("Country", 14) + pad("Year", 6) + pad("Value", 8) + "Condition")
    for s in sorted(COLLECTION, key=lambda s: (s["country"], s["year"])):
        if s["condition"] == "mint":
            mark = "M"
        elif s["condition"] == "used":
            mark = "U"
        else:
            mark = "?"
        lines.append(pad(s["country"], 14) + pad(str(s["year"]), 6) + pad(money(s["value"]), 8) + mark)
    lines.append("")
    lines.append(f"{len(COLLECTION)} stamps")
    return "\n".join(lines)
EOF_X
cat > src/reports/summary.py <<'EOF_X'
from stamps.collection import COLLECTION
from reports.format import money


def yearly_summary():
    years = {}
    for s in COLLECTION:
        years.setdefault(s["year"], 0)
        years[s["year"]] += s["value"]
    return "\n".join(f"{y}: {money(v)}" for y, v in sorted(years.items()))
EOF_X
cat > test/test_reports.py <<'EOF_X'
from reports.catalog import build_report
from reports.summary import yearly_summary


def test_report_has_header():
    assert build_report().startswith("Country")


def test_summary_empty():
    assert yearly_summary() == ""
EOF_X
cat > history/log.txt <<'EOF_X'
d72e0b4 2026-11-30 Add a Condition column to the catalogue
  src/reports/catalog.py

b15a9c8 2026-11-02 Show stamp count at the end of the catalogue
  src/reports/catalog.py

4e6f31a 2026-09-18 Yearly summary report
  src/reports/summary.py
  test/test_reports.py

93c2d07 2026-08-25 Pad columns to a fixed width
  src/reports/format.py

0a8b6e2 2026-07-14 Add by_country lookup
  src/stamps/collection.py

71d4fa9 2026-06-02 Sort the catalogue by country and year
  src/reports/catalog.py

c58e130 2026-04-19 Catalogue report
  src/reports/catalog.py
  src/reports/format.py
  test/test_reports.py

2fb7d44 2026-03-30 Collection with add()
  src/stamps/collection.py

e19a6c0 2026-03-28 First commit
  README.md
EOF_X
git init -q -b main
git add -A
git -c user.name=seed -c user.email=seed@example.invalid commit -q -m "Start"
