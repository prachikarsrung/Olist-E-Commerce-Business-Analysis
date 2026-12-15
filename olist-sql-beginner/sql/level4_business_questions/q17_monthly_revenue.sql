-- Q17 | Monthly revenue trend
-- Question : How much revenue did we make each month (delivered orders only)?
-- Concepts : JOIN, SUBSTR, SUM, GROUP BY
SELECT SUBSTR(o.order_purchase_timestamp, 1, 7) AS month,
       COUNT(DISTINCT o.order_id)               AS orders,
       ROUND(SUM(oi.price), 2)                  AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;
