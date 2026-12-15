-- Q13 | Top 10 product categories by revenue
-- Question : Which categories earn the most money?
-- Concepts : JOIN, table aliases, SUM
-- Note     : Category names are in Portuguese; the translation table gives English.
SELECT t.product_category_name_english AS category,
       ROUND(SUM(oi.price), 2)         AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN product_category_translation t
     ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;
