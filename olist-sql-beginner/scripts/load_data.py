#!/usr/bin/env python3
"""Load the 9 Olist CSV files into a local SQLite database (olist.db).

Usage:  python scripts/load_data.py [--data-dir data] [--db olist.db]
"""
import argparse, csv, sqlite3, sys
from pathlib import Path

FILES = {  # csv file -> (table, columns are taken from the CSV header)
    "olist_customers_dataset.csv": "customers",
    "olist_orders_dataset.csv": "orders",
    "olist_order_items_dataset.csv": "order_items",
    "olist_order_payments_dataset.csv": "order_payments",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_products_dataset.csv": "products",
    "olist_sellers_dataset.csv": "sellers",
    "product_category_name_translation.csv": "product_category_translation",
    "olist_geolocation_dataset.csv": "geolocation",
}

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", default="data")
    ap.add_argument("--db", default="olist.db")
    a = ap.parse_args()
    root = Path(__file__).resolve().parents[1]
    data_dir = (root / a.data_dir) if not Path(a.data_dir).is_absolute() else Path(a.data_dir)
    con = sqlite3.connect(root / a.db)
    con.executescript((root / "schema" / "create_tables.sql").read_text())
    for fname, table in FILES.items():
        path = data_dir / fname
        if not path.exists():
            sys.exit(f"Missing {path} - download the dataset first (see README).")
        with open(path, newline="", encoding="utf-8-sig") as f:
            r = csv.reader(f)
            header = next(r)
            rows = ([None if v == "" else v for v in row] for row in r)
            ph = ",".join("?" * len(header))
            con.executemany(f"INSERT INTO {table} ({','.join(header)}) VALUES ({ph})", rows)
        n = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
        print(f"loaded {table:<30} {n:>10,} rows")
    con.commit(); con.close()

if __name__ == "__main__":
    main()
