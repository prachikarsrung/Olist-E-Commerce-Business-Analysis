-- Q16 | Orders that never got a review
-- Question : How many orders have no review?
-- Concepts : LEFT JOIN, IS NULL
-- Tip      : LEFT JOIN keeps ALL orders; unmatched review columns become NULL.
SELECT COUNT(*) AS orders_without_review
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS NULL;
