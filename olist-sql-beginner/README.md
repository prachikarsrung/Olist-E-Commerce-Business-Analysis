# Olist E-Commerce SQL Project (Beginner Friendly)

A beginner SQL project that answers real business questions using the **Olist Brazilian E-Commerce** dataset
(about 99,000 orders from 2016 to 2018). You only need basic SQL: `SELECT`, `WHERE`, `GROUP BY`, `JOIN` and `CASE`.

## What you will learn
| Level | Folder | Skills | Queries |
|---|---|---|---|
| 1 | `sql/level1_basics` | SELECT, WHERE, ORDER BY, LIMIT, COUNT, LIKE | Q01-Q05 |
| 2 | `sql/level2_grouping` | GROUP BY, SUM, AVG, MIN, MAX, HAVING | Q06-Q11 |
| 3 | `sql/level3_joins` | INNER JOIN, LEFT JOIN, aliases, multi-table joins | Q12-Q16 |
| 4 | `sql/level4_business_questions` | CASE WHEN, subquery, date maths | Q17-Q22 |

Every query file starts with the **question**, the **concepts used**, and a small tip.

## Project at a glance
| Result | Value |
|---|---|
| Total orders | 99,441 (96,478 delivered) |
| Revenue from delivered orders | about R$ 13.2 million |
| Credit card share of payment value | about 78% |
| Late deliveries | 8.1% of delivered orders |
| Average review: on time vs late | 4.29 vs 2.57 |
| Customers who ordered more than once | 2,801 (about 3%) |
| Average delivery time | 12.6 days |

**Main insight:** late delivery cuts the average review score from 4.29 to 2.57.

## Folder structure
```
olist-sql-beginner/
|-- README.md
|-- data/                 put the 9 downloaded CSV files here
|-- schema/create_tables.sql
|-- scripts/
|   |-- load_data.py      loads CSV files into a SQLite database
|   `-- run_queries.py    runs all 22 queries and saves results
|-- sql/                  the 22 queries, grouped by level
|-- results/              output of each query (CSV)
`-- docs/                 BRD deck, data dictionary, SQL cheat sheet
```

## How to run
1. Download the dataset from Kaggle: *Brazilian E-Commerce Public Dataset by Olist*. Put the 9 CSV files in `data/`.
2. Install Python 3 (nothing else is needed).
3. Open a terminal in this folder and run:
```bash
python scripts/load_data.py       # creates olist.db
python scripts/run_queries.py     # runs all queries
python scripts/run_queries.py q19 # run just one query
```
You can also open `olist.db` in **DB Browser for SQLite** (free) and paste any query from `sql/`.

## Documents
- `docs/Olist_BRD_Beginner.pptx` - Business Requirements Document and project documentation
- `docs/data_dictionary.md` - what each table and column means
- `docs/sql_cheatsheet.md` - quick revision of the SQL used here

## Tools
SQL (SQLite) | Python 3 (loading only) | GitHub

## License
Code: MIT. Dataset: CC BY-NC-SA 4.0 (Olist, via Kaggle).
