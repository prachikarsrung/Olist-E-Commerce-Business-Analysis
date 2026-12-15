-- Q05 | Orders placed in 2018
-- Question : How many orders were placed in the year 2018?
-- Concepts : WHERE with LIKE (text pattern), COUNT
SELECT COUNT(*) AS orders_in_2018
FROM orders
WHERE order_purchase_timestamp LIKE '2018%';
