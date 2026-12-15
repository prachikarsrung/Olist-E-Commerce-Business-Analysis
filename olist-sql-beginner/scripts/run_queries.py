#!/usr/bin/env python3
"""Run every query in /sql, print the first rows, and save each result to /results.

Usage:  python scripts/run_queries.py          (all queries)
        python scripts/run_queries.py q19      (one query)
"""
import csv, sqlite3, sys
from pathlib import Path

root = Path(__file__).resolve().parents[1]
con = sqlite3.connect(root / "olist.db")
(root / "results").mkdir(exist_ok=True)
pick = sys.argv[1] if len(sys.argv) > 1 else ""

for f in sorted((root / "sql").rglob("*.sql")):
    if pick not in f.name:
        continue
    cur = con.execute(f.read_text())
    cols = [c[0] for c in cur.description]
    rows = cur.fetchall()
    with open(root / "results" / f"{f.stem}.csv", "w", newline="") as fh:
        w = csv.writer(fh); w.writerow(cols); w.writerows(rows)
    print(f"\n=== {f.stem} ({len(rows)} rows) ===")
    print(" | ".join(cols))
    for r in rows[:5]:
        print(" | ".join(str(x) for x in r))
