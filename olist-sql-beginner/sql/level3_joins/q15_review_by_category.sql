-- Q15 | Average review score by category
-- Question : Which categories have the lowest customer ratings?
-- Concepts : JOIN (4 tables), AVG, HAVING
-- Note     : Only categories with at least 500 reviews, so the average is reliable.
SELECT t.product_category_name_english AS category,
       COUNT(*)                        AS reviews,
       ROUND(AVG(r.review_score), 2)   AS avg_score
FROM order_reviews r
JOIN order_items oi ON r.order_id = oi.order_id
JOIN products p     ON oi.product_id = p.product_id
JOIN product_category_translation t
     ON p.product_category_name = t.product_category_name
GROUP BY category
HAVING COUNT(*) >= 500
ORDER BY avg_score ASC
LIMIT 10;
