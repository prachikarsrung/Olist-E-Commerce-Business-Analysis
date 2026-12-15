# SQL Cheat Sheet (what this project uses)

| Need | Syntax | Example query |
|---|---|---|
| See all columns | `SELECT * FROM t LIMIT 10;` | Q01 |
| Count rows | `COUNT(*)` | Q02, Q03 |
| Filter rows | `WHERE col = 'x' AND col2 > 5` | Q03 |
| Text pattern | `WHERE col LIKE '2018%'` | Q05 |
| Sort | `ORDER BY col DESC` | Q04 |
| Group and total | `GROUP BY col` + `SUM()`, `COUNT()`, `AVG()` | Q06-Q10 |
| Filter after grouping | `HAVING COUNT(*) > 5000` | Q11 |
| Join tables | `JOIN b ON a.id = b.id` | Q12-Q15 |
| Keep unmatched rows | `LEFT JOIN ... WHERE b.id IS NULL` | Q16 |
| If / else | `CASE WHEN cond THEN 'A' ELSE 'B' END` | Q18, Q19, Q21 |
| Query inside a query | `FROM (SELECT ...)` | Q20 |
| Date difference | `JULIANDAY(date2) - JULIANDAY(date1)` | Q22 |

## Order of writing a query
`SELECT` -> `FROM` -> `JOIN` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `ORDER BY` -> `LIMIT`

## WHERE vs HAVING
- `WHERE` filters rows **before** grouping.
- `HAVING` filters groups **after** grouping.

## Practice ideas (try yourself)
1. Count orders per payment type for delivered orders only.
2. Find the 5 cities with the most sellers.
3. Find average freight value per customer state.
4. List categories with average price above 150.
