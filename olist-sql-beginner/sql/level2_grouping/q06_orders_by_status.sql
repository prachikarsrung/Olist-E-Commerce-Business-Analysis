-- Q06 | Orders by status
-- Question : How many orders are in each status (delivered, shipped, canceled...)?
-- Concepts : GROUP BY, COUNT, ORDER BY
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
