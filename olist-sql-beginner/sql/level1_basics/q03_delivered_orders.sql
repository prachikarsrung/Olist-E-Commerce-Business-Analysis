-- Q03 | Delivered orders
-- Question : How many orders were successfully delivered?
-- Concepts : WHERE, COUNT
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';
