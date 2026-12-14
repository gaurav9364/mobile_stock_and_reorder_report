"""Export the SQLite stock_position view for Power BI. Run from the ZIP's extracted folder."""
import csv
from pathlib import Path
import sqlite3
from tempfile import NamedTemporaryFile

data_dir = Path(__file__).resolve().parent / "Data"
database = data_dir / "Mobile_Stock.db"
target = data_dir / "Stock_Position.csv"
query = """
SELECT store AS Store, model AS Model, opening_stock AS "Opening stock",
       received_units AS "Received units", units_sold AS "Units sold",
       remaining_stock AS "Remaining stock", reorder_level AS "Reorder level",
       target_stock AS "Target stock", status AS Status, suggested_units AS "Suggested units"
FROM stock_position
ORDER BY store, model
"""
with sqlite3.connect(database.as_uri() + "?mode=ro", uri=True) as connection:
    result = connection.execute(query)
    headers = [column[0] for column in result.description]
    rows = result.fetchall()

with NamedTemporaryFile(mode="w", encoding="utf-8", newline="", dir=data_dir, delete=False) as handle:
    pending = Path(handle.name)
    writer = csv.writer(handle)
    writer.writerow(headers)
    writer.writerows(rows)

try:
    pending.replace(target)
finally:
    pending.unlink(missing_ok=True)
print(f"Wrote {len(rows)} stock positions to {target}")
