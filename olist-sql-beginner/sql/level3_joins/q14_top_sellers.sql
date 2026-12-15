-- Q14 | Top 10 sellers
-- Question : Which sellers earn the most revenue, and where are they?
-- Concepts : JOIN, GROUP BY, SUM, COUNT(DISTINCT ...)
SELECT s.seller_id,
       s.seller_city,
       s.seller_state,
       COUNT(DISTINCT oi.order_id) AS orders,
       ROUND(SUM(oi.price), 2)     AS revenue
FROM order_items oi
JOIN sellers s ON oi.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_city, s.seller_state
ORDER BY revenue DESC
LIMIT 10;
