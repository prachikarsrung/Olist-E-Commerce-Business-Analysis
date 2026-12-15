-- Q07 | Orders per month
-- Question : How many orders were placed in each month?
-- Concepts : SUBSTR (take part of text), GROUP BY, ORDER BY
-- Tip      : SUBSTR(text, 1, 7) keeps the first 7 characters, e.g. '2018-03'
SELECT SUBSTR(order_purchase_timestamp, 1, 7) AS month,
       COUNT(*)                               AS total_orders
FROM orders
GROUP BY month
ORDER BY month;
